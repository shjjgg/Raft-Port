#!/usr/bin/env python3
"""Assemble a single offline full APK from a code APK + full data pack (OBB or render pack zip).

Fast path:
  - code APK entries are raw-copied (no recompression)
  - pack entries that are already DEFLATED (RaftRenderPack.zip) are raw-copied
  - pack entries that are STORED (raw OBB) are deflate-compressed in parallel threads
  - zipalign + apksigner with the fixed release key
"""
import argparse
import hashlib
import os
import re
import shutil
import subprocess
import sys
import time
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fastzip

COPY_CHUNK = 8 * 1024 * 1024
CODE_MANAGED_PREFIX = "assets/bin/Data/Managed/"
CODE_COUPLED_FILES = {
    "assets/bin/Data/RuntimeInitializeOnLoads.json",
    "assets/bin/Data/ScriptingAssemblies.json",
    "assets/bin/Data/boot.config",
}


def is_sig_junk(name: str) -> bool:
    u = name.upper()
    if u.startswith("META-INF/"):
        return u.endswith(".SF") or u.endswith(".RSA") or u.endswith(".DSA") or u.endswith(".EC") or u == "META-INF/MANIFEST.MF"
    return False


def is_code_prefix(name: str) -> bool:
    return name.startswith(CODE_MANAGED_PREFIX)


def is_code_file(name: str) -> bool:
    return name in CODE_COUPLED_FILES


def find_tool(name: str) -> str:
    p = shutil.which(name)
    if p:
        return p
    roots = [
        os.environ.get("ANDROID_HOME", ""),
        os.environ.get("ANDROID_SDK_ROOT", ""),
        "/usr/local/lib/android/sdk",
        "/opt/android-sdk",
        "/opt/unity/Editor/Data/PlaybackEngines/AndroidPlayer/SDK",
    ]
    found = []
    for r in roots:
        if not r:
            continue
        bt = os.path.join(r, "build-tools")
        if os.path.isdir(bt):
            for ver in sorted(os.listdir(bt)):
                cand = os.path.join(bt, ver, name)
                if os.path.isfile(cand) and os.access(cand, os.X_OK):
                    found.append(cand)
    if found:
        return sorted(found)[-1]
    raise RuntimeError(f"Tool {name} not found")


def run(cmd, **kw):
    print("+", " ".join(cmd), flush=True)
    return subprocess.run(cmd, check=True, **kw)


def sha256_file(p: str) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(COPY_CHUNK), b""):
            h.update(chunk)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--code-apk", default="dist/split/RaftCode.apk")
    ap.add_argument("--obb", required=True, help="OBB or RaftRenderPack.zip")
    ap.add_argument("--ks", default="_ci_keys/raft.keystore")
    ap.add_argument("--expect-fp", default="")
    ap.add_argument("--out-dir", default="dist/full")
    ap.add_argument("--compress-level", type=int, default=6)
    ap.add_argument("--workers", type=int, default=4)
    args = ap.parse_args()
    t0 = time.time()

    if not os.path.isfile(args.code_apk):
        raise RuntimeError("code APK missing: " + args.code_apk)
    if not os.path.isfile(args.obb):
        raise RuntimeError("pack missing: " + args.obb)

    ks_pass = os.environ["KS_PASS"]
    k_pass = os.environ.get("K_PASS") or ks_pass
    alias = os.environ["K_ALIAS"]
    expect_fp = re.sub(r"[: \s]", "", args.expect_fp or os.environ.get("EXPECT_FP", "")).upper()

    os.makedirs(args.out_dir, exist_ok=True)
    work = "/tmp/assemble_full_work"
    shutil.rmtree(work, ignore_errors=True)
    os.makedirs(work, exist_ok=True)
    raw_apk = os.path.join(work, "full_raw.apk")

    with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc:
        code_names = set(zc.namelist())
    code_only = "assets/bin/Data/Managed/Metadata/global-metadata.dat" in code_names
    with zipfile.ZipFile(args.obb, "r", allowZip64=True) as zo:
        pack_names = set(zo.namelist())
        pack_methods = {i.filename: i.compress_type for i in zo.infolist() if not i.is_dir()}
        pack_is_render = any(m == zipfile.ZIP_DEFLATED for m in pack_methods.values())
    print("ASSEMBLE_MODE", "code-only+render-pack" if code_only else "split-code+full-pack",
          "packType=" + ("render-pack(deflated)" if pack_is_render else "obb(stored)"))

    code_meta_sha = ""
    pack_gm_sha = ""
    if code_only:
        with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc:
            code_meta_sha = hashlib.sha256(zc.read("assets/bin/Data/Managed/Metadata/global-metadata.dat")).hexdigest()
        if "assets/bin/Data/globalgamemanagers" not in pack_names:
            raise RuntimeError("Data pack missing assets/bin/Data/globalgamemanagers")
        with zipfile.ZipFile(args.obb, "r", allowZip64=True) as zo:
            pack_gm_sha = hashlib.sha256(zo.read("assets/bin/Data/globalgamemanagers")).hexdigest()
    else:
        with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc:
            if "assets/obb_meta.txt" in code_names:
                lines = zc.read("assets/obb_meta.txt").decode("utf-8").strip().splitlines()
                if len(lines) >= 3:
                    meta_name, meta_sha, meta_size = lines[0].strip(), lines[1].strip().lower(), int(lines[2].strip())
                    if os.path.basename(args.obb) == meta_name or args.obb.endswith(".obb"):
                        if args.obb.endswith(".obb"):
                            if os.path.getsize(args.obb) != meta_size:
                                raise RuntimeError(f"OBB size mismatch: {os.path.getsize(args.obb)} != sealed {meta_size}")
                            got_sha = sha256_file(args.obb).lower()
                            if got_sha != meta_sha:
                                raise RuntimeError(f"OBB sha256 mismatch: {got_sha} != sealed {meta_sha}")
                            print("OBB sealed metadata verified:", meta_name, meta_sha)
                    elif args.obb.endswith("RaftRenderPack.zip"):
                        print("Using separate render pack zip; obb_meta sealed values not applicable")

    data_count = 0
    data_unc = 0
    kept_code_data = set()
    skipped_pack_data = 0
    seen = set()

    fd_code = os.open(args.code_apk, os.O_RDONLY)
    fd_pack = os.open(args.obb, os.O_RDONLY)
    try:
        with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc, \
             zipfile.ZipFile(args.obb, "r", allowZip64=True) as zo:
            w = fastzip.Writer(raw_apk)
            try:
                # ---- code APK entries (raw copy) ----
                for info in zc.infolist():
                    n = info.filename
                    if info.is_dir() or is_sig_junk(n):
                        continue
                    if n.startswith("assets/bin/Data/"):
                        if code_only and (is_code_prefix(n) or is_code_file(n)):
                            pass
                        else:
                            continue
                    if n in seen:
                        raise RuntimeError("duplicate entry from code APK: " + n)
                    seen.add(n)
                    off, method, crc, csize, usize, ext, flags = fastzip.local_data_offset(zc, info)
                    if method not in (0, 8):
                        raise RuntimeError(f"unsupported method {method} for {n}")
                    w.add_raw(fd_code, args.code_apk, off, csize, usize, crc, method, n, ext)
                    if n.startswith("assets/bin/Data/"):
                        kept_code_data.add(n)
                        data_count += 1
                        data_unc += usize

                # ---- pack entries ----
                raw_pack = []
                compress_pack = []
                for info in zo.infolist():
                    n = info.filename
                    if info.is_dir() or is_sig_junk(n):
                        continue
                    if not n.startswith("assets/bin/Data/"):
                        continue
                    if code_only and (is_code_prefix(n) or (is_code_file(n) and n in kept_code_data)):
                        skipped_pack_data += 1
                        continue
                    if n in seen:
                        raise RuntimeError("duplicate entry from pack: " + n)
                    seen.add(n)
                    off, method, crc, csize, usize, ext, flags = fastzip.local_data_offset(zo, info)
                    if method == 8:
                        raw_pack.append((n, off, csize, usize, crc, ext))
                    elif method == 0:
                        compress_pack.append({"name": n, "offset": off, "size": usize, "ext_attr": ext})
                        data_unc += usize
                    else:
                        raise RuntimeError(f"unsupported pack method {method} for {n}")
                for n, off, csize, usize, crc, ext in raw_pack:
                    w.add_raw(fd_pack, args.obb, off, csize, usize, crc, 8, n, ext)
                    data_count += 1
                    data_unc += usize
                if compress_pack:
                    for i, (n, crc, usize, comp, ext) in enumerate(
                            fastzip.compress_entries_parallel(fd_pack, compress_pack, level=args.compress_level,
                                                              workers=args.workers)):
                        w.add_deflated(n, crc, usize, comp, ext)
                        data_count += 1
                        if (i + 1) % 1000 == 0:
                            print(f"  compressed pack {i + 1}/{len(compress_pack)}", flush=True)
            finally:
                w.close()
    finally:
        os.close(fd_code)
        os.close(fd_pack)

    print(f"Assembled Data entries={data_count} unc={data_unc} keptCodeData={len(kept_code_data)} "
          f"skippedPackCodeData={skipped_pack_data} rawZip={time.time() - t0:.1f}s", flush=True)
    if data_count < 1000:
        raise RuntimeError(f"Expected >1000 assets/bin/Data entries from pack, got {data_count}")
    if code_only and "assets/bin/Data/Managed/Metadata/global-metadata.dat" not in kept_code_data:
        raise RuntimeError("Code-only APK had no Managed/Metadata/global-metadata.dat kept")

    zipalign = find_tool("zipalign")
    apksigner = find_tool("apksigner")
    aligned = os.path.join(work, "full_aligned.apk")
    run([zipalign, "-f", "-p", "4", raw_apk, aligned])
    run([zipalign, "-c", "-p", "4", aligned])

    out_apk = os.path.join(args.out_dir, "RaftOfflineFull.apk")
    run([
        apksigner, "sign",
        "--ks", args.ks,
        "--ks-key-alias", alias,
        "--ks-pass", f"pass:{ks_pass}",
        "--key-pass", f"pass:{k_pass}",
        "--min-sdk-version", "26",
        "--out", out_apk,
        aligned,
    ])
    cert_out = subprocess.check_output([apksigner, "verify", "--verbose", "--print-certs", "--min-sdk-version", "26", out_apk], text=True)
    print(cert_out)
    m = re.search(r"certificate SHA-256 digest:\s*([0-9a-fA-F]{64})", cert_out, re.IGNORECASE)
    got = m.group(1).upper() if m else ""
    if expect_fp and got != expect_fp:
        raise RuntimeError(f"Assembled APK cert mismatch: got {got} expected {expect_fp}")

    with zipfile.ZipFile(out_apk, "r") as zc:
        names = zc.namelist()
        dup = len(names) - len(set(names))
        dat = [n for n in names if n.startswith("assets/bin/Data/")]
        if dup:
            raise RuntimeError(f"Duplicate zip entries in assembled APK: {dup}")
        if len(dat) != data_count:
            raise RuntimeError(f"Assembled APK Data entries {len(dat)} != {data_count}")
        if "lib/arm64-v8a/libil2cpp.so" not in set(names):
            raise RuntimeError("Assembled APK missing libil2cpp.so")
        if code_only:
            got_meta = hashlib.sha256(zc.read("assets/bin/Data/Managed/Metadata/global-metadata.dat")).hexdigest()
            got_gm = hashlib.sha256(zc.read("assets/bin/Data/globalgamemanagers")).hexdigest()
            if got_meta != code_meta_sha:
                raise RuntimeError("Assembled APK global-metadata.dat is not from code-only APK")
            if got_gm != pack_gm_sha:
                raise RuntimeError("Assembled APK globalgamemanagers is not from render pack")
            print("Code-only metadata pinned; render-pack globalgamemanagers pinned")
    size = os.path.getsize(out_apk)
    print(f"ASSEMBLE_FULL_DONE apk={out_apk} bytes={size} dataEntries={data_count} total={time.time() - t0:.1f}s")
    with open(os.path.join(args.out_dir, "SHA256SUMS.txt"), "w") as f:
        f.write(f"{sha256_file(out_apk)}  RaftOfflineFull.apk\n")


if __name__ == "__main__":
    main()
