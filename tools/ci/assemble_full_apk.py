#!/usr/bin/env python3
"""Assemble a single offline full APK from split code APK + OBB resource pack.

This is the fast packaging path: Unity builds the split code APK + OBB once, then this
tool assembles the single full APK without running Unity again.

Inputs:
  --code-apk  dist/split/RaftCode.apk (signed split code APK, no assets/bin/Data)
  --obb       dist/split/main.<versionCode>.<package>.obb (ZIP_STORED data entries)
Output:
  --out-dir   dist/full/RaftOfflineFull.apk (zipaligned, fixed-key signed) + SHA256SUMS.txt
"""
import argparse
import hashlib
import os
import re
import shutil
import subprocess
import sys
import zipfile

SIG_JUNK = ("META-INF/MANIFEST.MF",)
COPY_CHUNK = 8 * 1024 * 1024
FIXED_DATE = (2024, 1, 1, 0, 0, 0)
CODE_MANAGED_PREFIX = "assets/bin/Data/Managed/"
CODE_COUPLED_FILES = {
    "assets/bin/Data/RuntimeInitializeOnLoads.json",
    "assets/bin/Data/ScriptingAssemblies.json",
    "assets/bin/Data/boot.config",
}


def is_sig_junk(name: str) -> bool:
    u = name.upper()
    if u.startswith("META-INF/"):
        return u.endswith(".SF") or u.endswith(".RSA") or u.endswith(".DSA") or u.endswith(".EC") or name == "META-INF/MANIFEST.MF"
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


def copy_entry(zin, zout, info, compress_type):
    zi = zipfile.ZipInfo(info.filename, date_time=FIXED_DATE)
    zi.compress_type = compress_type
    zi.external_attr = info.external_attr
    zi.create_system = info.create_system
    with zin.open(info, "r") as src, zout.open(zi, mode="w", force_zip64=True) as dst:
        shutil.copyfileobj(src, dst, COPY_CHUNK)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--code-apk", default="dist/split/RaftCode.apk")
    ap.add_argument("--obb", required=True)
    ap.add_argument("--ks", default="_ci_keys/raft.keystore")
    ap.add_argument("--expect-fp", default="")
    ap.add_argument("--out-dir", default="dist/full")
    ap.add_argument("--compress-level", type=int, default=6)
    args = ap.parse_args()

    if not os.path.isfile(args.code_apk):
        raise RuntimeError("code APK missing: " + args.code_apk)
    if not os.path.isfile(args.obb):
        raise RuntimeError("OBB missing: " + args.obb)

    ks_pass = os.environ["KS_PASS"]
    k_pass = os.environ.get("K_PASS") or ks_pass
    alias = os.environ["K_ALIAS"]
    expect_fp = re.sub(r"[: \s]", "", args.expect_fp or os.environ.get("EXPECT_FP", "")).upper()

    os.makedirs(args.out_dir, exist_ok=True)
    work = "/tmp/assemble_full_work"
    shutil.rmtree(work, ignore_errors=True)
    os.makedirs(work, exist_ok=True)
    raw_apk = os.path.join(work, "full_raw.apk")

    # Detect code-only APK (contains its own IL2CPP metadata Data) vs split code APK (no Data).
    with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc:
        code_names = set(zc.namelist())
    code_only = "assets/bin/Data/Managed/Metadata/global-metadata.dat" in code_names
    print("ASSEMBLE_MODE", "code-only+render-pack" if code_only else "split-code+obb-same-build")
    code_meta_sha = ""
    pack_gm_sha = ""
    if code_only:
        with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc:
            code_meta_sha = hashlib.sha256(zc.read("assets/bin/Data/Managed/Metadata/global-metadata.dat")).hexdigest()
        with zipfile.ZipFile(args.obb, "r", allowZip64=True) as zo:
            if "assets/bin/Data/globalgamemanagers" not in zo.namelist():
                raise RuntimeError("Render pack OBB missing assets/bin/Data/globalgamemanagers")
            pack_gm_sha = hashlib.sha256(zo.read("assets/bin/Data/globalgamemanagers")).hexdigest()
    else:
        # Verify sealed obb_meta in split code APK matches the supplied OBB (integrity guard).
        with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc:
            if "assets/obb_meta.txt" in code_names:
                lines = zc.read("assets/obb_meta.txt").decode("utf-8").strip().splitlines()
                if len(lines) >= 3:
                    meta_name, meta_sha, meta_size = lines[0].strip(), lines[1].strip().lower(), int(lines[2].strip())
                    if os.path.basename(args.obb) != meta_name:
                        print(f"WARN OBB basename {os.path.basename(args.obb)} != sealed {meta_name}; verifying hash anyway")
                    if os.path.getsize(args.obb) != meta_size:
                        raise RuntimeError(f"OBB size mismatch: {os.path.getsize(args.obb)} != sealed {meta_size}")
                    got_sha = sha256_file(args.obb).lower()
                    if got_sha != meta_sha:
                        raise RuntimeError(f"OBB sha256 mismatch: {got_sha} != sealed {meta_sha}")
                    print("OBB sealed metadata verified:", meta_name, meta_sha)

    data_count = 0
    data_unc = 0
    kept_code_data = set()
    skipped_pack_data = 0
    with zipfile.ZipFile(args.code_apk, "r", allowZip64=True) as zc, \
         zipfile.ZipFile(args.obb, "r", allowZip64=True) as zo, \
         zipfile.ZipFile(raw_apk, "w", allowZip64=True, compression=zipfile.ZIP_DEFLATED,
                          compresslevel=args.compress_level) as zout:
        for info in zc.infolist():
            n = info.filename
            if info.is_dir() or is_sig_junk(n):
                continue
            if n.startswith("assets/bin/Data/"):
                if code_only and (is_code_prefix(n) or is_code_file(n)):
                    # Keep code-coupled data from the freshly built code-only APK.
                    copy_entry(zc, zout, info, info.compress_type)
                    kept_code_data.add(n)
                    data_count += 1
                    data_unc += info.file_size
                # Else drop minimal data from code APK; full data comes from render pack.
                continue
            copy_entry(zc, zout, info, info.compress_type)
        for info in zo.infolist():
            n = info.filename
            if info.is_dir() or is_sig_junk(n):
                continue
            if not n.startswith("assets/bin/Data/"):
                continue
            if code_only and (is_code_prefix(n) or (is_code_file(n) and n in kept_code_data)):
                skipped_pack_data += 1
                continue
            copy_entry(zo, zout, info, zipfile.ZIP_DEFLATED)
            data_count += 1
            data_unc += info.file_size
    print(f"Assembled Data entries={data_count} unc={data_unc} keptCodeData={len(kept_code_data)} skippedPackCodeData={skipped_pack_data}")
    if data_count < 1000:
        raise RuntimeError(f"Expected >1000 assets/bin/Data entries from OBB, got {data_count}")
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
    cert_out = subprocess.check_output([apksigner, "verify", "--verbose", "--print-certs", out_apk], text=True)
    print(cert_out)
    m = re.search(r"Signer #1 certificate SHA-256 digest:\s*([0-9a-fA-F]+)", cert_out)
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
                raise RuntimeError("Assembled APK globalgamemanagers is not from render pack OBB")
            print("Code-only metadata pinned; render-pack globalgamemanagers pinned")
    size = os.path.getsize(out_apk)
    print(f"ASSEMBLE_FULL_DONE apk={out_apk} bytes={size} dataEntries={data_count}")
    with open(os.path.join(args.out_dir, "SHA256SUMS.txt"), "w") as f:
        f.write(f"{sha256_file(out_apk)}  RaftOfflineFull.apk\n")


if __name__ == "__main__":
    main()
