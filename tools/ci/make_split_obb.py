#!/usr/bin/env python3
"""Split a built Unity Android APK into a small code APK + external OBB resource pack.

Safety properties:
- Only moves assets/bin/Data/* into the OBB. FMOD banks and other assets/ files stay in the APK
  because FMOD on Android may read banks by direct APK file offset.
- OBB entries are ZIP_STORED (uncompressed) and 4-byte aligned via zipalign so AssetManager can
  fd/mmap them directly.
- Stripped APK is re-aligned and re-signed with the fixed release keystore via apksigner,
  then verified against EXPECT_FP (pinned certificate SHA-256).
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


def is_sig_junk(name: str) -> bool:
    u = name.upper()
    if u.startswith("META-INF/"):
        return u.endswith(".SF") or u.endswith(".RSA") or u.endswith(".DSA") or u.endswith(".EC") or name == "META-INF/MANIFEST.MF"
    return False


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


def sha256_file(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(8 * 1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def stream_copy_entry(zin, zout, info, compress_type):
    zi = zipfile.ZipInfo(info.filename, date_time=(2024, 1, 1, 0, 0, 0))
    zi.compress_type = compress_type
    zi.external_attr = info.external_attr
    zi.create_system = info.create_system
    # Android's zipalign/libziparchive rejects local headers carrying forced ZIP64
    # extras, even when sizes fit in 32 bits. Only request ZIP64 for truly huge entries;
    # the central directory still switches to ZIP64 automatically when offsets need it.
    need_zip64 = info.file_size >= 0xFFFFFFFF
    with zin.open(info, "r") as src, zout.open(zi, mode="w", force_zip64=need_zip64) as dst:
        shutil.copyfileobj(src, dst, 8 * 1024 * 1024)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apk", default="build/AndroidSplit/RaftSplit.apk")
    ap.add_argument("--out-dir", default="dist/split")
    ap.add_argument("--ks", default="_ci_keys/raft.keystore")
    args = ap.parse_args()

    ks_pass = os.environ["KS_PASS"]
    k_pass = os.environ.get("K_PASS") or os.environ["KS_PASS"]
    alias = os.environ["K_ALIAS"]
    expect_fp = re.sub(r"[: \s]", "", os.environ.get("EXPECT_FP", "")).upper()

    os.makedirs(args.out_dir, exist_ok=True)
    work = "/tmp/split_work"
    shutil.rmtree(work, ignore_errors=True)
    os.makedirs(work, exist_ok=True)

    # 1. Read package name and versionCode from binary manifest via aapt (fallback known values)
    aapt = find_tool("aapt")
    pkg = "com.redbeet.raft.port"
    vc = "0"
    try:
        out = subprocess.check_output([aapt, "dump", "badging", args.apk], text=True, stderr=subprocess.STDOUT)
        m = re.search(r"package: name='([^']+)' versionCode='(\d+)'", out)
        if m:
            pkg, vc = m.group(1), m.group(2)
    except Exception as e:
        print("aapt badging failed, fallback:", e)
    print(f"Package={pkg} versionCode={vc}")

    import fastzip

    obb_raw = os.path.join(work, "obb_raw.obb")
    apk_raw = os.path.join(work, "apk_raw.apk")
    obb_count = 0
    data_bytes = 0
    data_zip_bytes = 0
    apk_names = set()

    # NOTE: Python's zipfile switches to ZIP64 EOCD once offsets exceed its internal
    # 2GB threshold (ZIP64_LIMIT = 2^31-1). Android's zipalign/libziparchive rejects
    # ZIP64 OBBs. Our fastzip writer emits a strictly standard ZIP32 archive (valid up
    # to 4GB) so the ~2.8GB OBB stays readable by zipalign and AssetManager.
    obb_w = fastzip.Writer(obb_raw)
    apk_w = fastzip.Writer(apk_raw)
    src_fd = os.open(args.apk, os.O_RDONLY)
    try:
        with zipfile.ZipFile(args.apk, "r", allowZip64=True) as zin:
            for info in zin.infolist():
                n = info.filename
                if info.is_dir() or is_sig_junk(n):
                    continue
                if n.startswith("assets/bin/Data/"):
                    with zin.open(info, "r") as src:
                        obb_w.add_stream(n, src, info.file_size, info.CRC, method=0, ext_attr=info.external_attr)
                    obb_count += 1
                    data_bytes += info.file_size
                    data_zip_bytes += info.compress_size
                else:
                    off, _m, _crc, _csz, _usz, ext_attr, _flag = fastzip.local_data_offset(zin, info)
                    apk_w.add_raw(src_fd, args.apk, off, info.compress_size, info.file_size,
                                  info.CRC, info.compress_type, n, ext_attr=ext_attr)
                    apk_names.add(n)
    finally:
        os.close(src_fd)

    print(f"Moved to OBB from APK: entries={obb_count} unc={data_bytes} orig_zip={data_zip_bytes}")

    if obb_count < 1000:
        import glob
        base_dir = os.path.dirname(os.path.abspath(args.apk))
        sib_obbs = [p for p in glob.glob(os.path.join(base_dir, "**", "*.obb"), recursive=True) if os.path.isfile(p)]
        print("Looking for sibling Unity OBB candidates:", sib_obbs)
        if not sib_obbs:
            obb_w.close(); apk_w.close()
            raise RuntimeError(f"Expected >1000 assets/bin/Data entries in APK or sibling OBB, got {obb_count} in APK")
        src_obb = max(sib_obbs, key=os.path.getsize)
        print("Merging Unity-emitted OBB:", src_obb)
        obb_fd = os.open(src_obb, os.O_RDONLY)
        try:
            with zipfile.ZipFile(src_obb, "r", allowZip64=True) as zo_src:
                for oi in zo_src.infolist():
                    on = oi.filename
                    if oi.is_dir() or is_sig_junk(on):
                        continue
                    if on.startswith("assets/bin/Data/"):
                        if oi.compress_type == 0:
                            off, _m, _crc, _csz, _usz, ext_attr, _flag = fastzip.local_data_offset(zo_src, oi)
                            obb_w.add_raw(obb_fd, src_obb, off, oi.compress_size, oi.file_size,
                                          oi.CRC, 0, on, ext_attr=ext_attr)
                        else:
                            with zo_src.open(oi, "r") as src:
                                obb_w.add_stream(on, src, oi.file_size, oi.CRC, method=0, ext_attr=oi.external_attr)
                        obb_count += 1
                        data_bytes += oi.file_size
                        data_zip_bytes += oi.compress_size
                    elif on.startswith("assets/") and on.endswith(".bank") and on not in apk_names:
                        with zo_src.open(oi, "r") as src:
                            payload = src.read()
                        apk_w.add_bytes(on, payload)
                        apk_names.add(on)
                        print("Copied bank from Unity OBB into APK:", on)
        finally:
            os.close(obb_fd)
        print(f"Total OBB after merging sibling OBB: entries={obb_count} unc={data_bytes}")

    obb_w.close()
    apk_w.close()
    if obb_count < 1000:
        raise RuntimeError(f"Expected >1000 assets/bin/Data entries in OBB, got {obb_count}")

    zipalign = find_tool("zipalign")
    apksigner = find_tool("apksigner")

    obb_aligned = os.path.join(work, "obb_aligned.obb")
    run([zipalign, "-f", "4", obb_raw, obb_aligned])
    run([zipalign, "-c", "4", obb_aligned])

    # Compute final aligned OBB hash and seal it into signed APK asset assets/obb_meta.txt
    obb_sha256 = sha256_file(obb_aligned)
    obb_size = os.path.getsize(obb_aligned)
    obb_name = f"main.{vc}.{pkg}.obb"
    meta_payload = f"{obb_name}\n{obb_sha256}\n{obb_size}\n".encode("utf-8")
    with zipfile.ZipFile(apk_raw, "a", compression=zipfile.ZIP_STORED, allowZip64=True) as za:
        zi = zipfile.ZipInfo("assets/obb_meta.txt", date_time=(2024, 1, 1, 0, 0, 0))
        zi.compress_type = zipfile.ZIP_STORED
        za.writestr(zi, meta_payload)
    print("Sealed obb_meta.txt sha256=", obb_sha256, "bytes=", obb_size)

    apk_aligned = os.path.join(work, "apk_aligned.apk")
    run([zipalign, "-f", "-p", "4", apk_raw, apk_aligned])
    run([zipalign, "-c", "-p", "4", apk_aligned])

    obb_out = os.path.join(args.out_dir, obb_name)
    apk_out = os.path.join(args.out_dir, "RaftCode.apk")
    shutil.move(obb_aligned, obb_out)

    run([
        apksigner, "sign",
        "--ks", args.ks,
        "--ks-key-alias", alias,
        "--ks-pass", f"pass:{ks_pass}",
        "--key-pass", f"pass:{k_pass}",
        "--min-sdk-version", "26",
        "--out", apk_out,
        apk_aligned,
    ])
    cert_out = subprocess.check_output([apksigner, "verify", "--verbose", "--print-certs", "--min-sdk-version", "26", apk_out], text=True)
    print(cert_out)
    m = re.search(r"certificate SHA-256 digest:\s*([0-9a-fA-F]{64})", cert_out, re.IGNORECASE)
    got = m.group(1).upper() if m else ""
    if expect_fp and got != expect_fp:
        raise RuntimeError(f"Re-signed APK cert mismatch: got {got} expected {expect_fp}")

    # Confirm data is gone from code APK and obb_meta.txt sealed inside matches
    with zipfile.ZipFile(apk_out, "r") as zc:
        remaining = [n for n in zc.namelist() if n.startswith("assets/bin/Data/")]
        if remaining:
            raise RuntimeError(f"Code APK still has {len(remaining)} assets/bin/Data entries")
        sealed = zc.read("assets/obb_meta.txt").decode("utf-8").strip().splitlines()
        if sealed[0] != obb_name or sealed[1] != obb_sha256:
            raise RuntimeError("Sealed obb_meta.txt mismatch in signed APK")

    sums = f"{sha256_file(apk_out)}  RaftCode.apk\n{obb_sha256}  {obb_name}\n"
    with open(os.path.join(args.out_dir, "SHA256SUMS.txt"), "w") as f:
        f.write(sums)

    guide = f"""Raft 小代码包 + 资源包（应用内自动检查 + 选择 OBB + 严格签名校验）
================================================================

只需下载两个文件到手机（放在“下载/Download”文件夹即可，不用手动搬进 Android 目录）：
1. RaftCode.apk ({os.path.getsize(apk_out)} 字节) -> 直接安装（与单包同一固定签名，可覆盖安装）
2. {obb_name} ({os.path.getsize(obb_out)} 字节) -> 留在任意你找得到的下载目录

【使用方法】
1. 安装并打开 Raft（首次启动会先进入蓝色“RAFT 离线资源包校验”界面）。
2. 应用自动检查本地是否已有校验通过的 OBB；没有的话会【自动弹出系统文件选择窗口】，
   你在窗口里找到刚下载的 {obb_name} 点一下即可。
3. 应用会复制该文件并核对 SHA-256（期望值封装在已签名的 APK 内部，防篡改）：
   - 校验通过：自动进入游戏；以后启动直接秒进，不用再选。
   - 校验失败（选错文件/没下完）：明确提示并拒绝启动游戏。

【可选：提前手动放置 OBB 免首次选择】
也可以用电脑 ADB 或支持访问 Android/obb 的文件管理器把文件放到：
  /sdcard/Android/obb/{pkg}/{obb_name}
进入游戏时应用也会自动识别并校验这个位置的文件。

【以后修 bug 更新】
只要 OBB 哈希没变（没改资源/场景/Shader），只需覆盖安装新的 RaftCode.apk，OBB 完全不用重下、重选！
若某次更新改动了资源，本说明和 SHA256SUMS.txt 会写明新的 OBB SHA-256，应用会提示重新选择一次新版 OBB。

SHA256:
{sums}"""
    with open(os.path.join(args.out_dir, "安装说明.txt"), "w", encoding="utf-8") as f:
        f.write(guide)
    with open(os.path.join(args.out_dir, "README_INSTALL.txt"), "w", encoding="utf-8") as f:
        f.write(guide)

    print("SPLIT_DONE")
    print(sums)
    print("apk_bytes =", os.path.getsize(apk_out), "obb_bytes =", os.path.getsize(obb_out))


if __name__ == "__main__":
    main()
