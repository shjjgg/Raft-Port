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


def stream_copy_entry(zin, zout, info, compress_type):
    zi = zipfile.ZipInfo(info.filename, date_time=(2024, 1, 1, 0, 0, 0))
    zi.compress_type = compress_type
    zi.external_attr = info.external_attr
    zi.create_system = info.create_system
    with zin.open(info, "r") as src, zout.open(zi, mode="w", force_zip64=True) as dst:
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

    obb_raw = os.path.join(work, "obb_raw.obb")
    apk_raw = os.path.join(work, "apk_raw.apk")
    obb_count = 0
    data_bytes = 0
    data_zip_bytes = 0

    with zipfile.ZipFile(args.apk, "r", allowZip64=True) as zin, \
         zipfile.ZipFile(obb_raw, "w", compression=zipfile.ZIP_STORED, allowZip64=True) as zo, \
         zipfile.ZipFile(apk_raw, "w", allowZip64=True) as za:
        for info in zin.infolist():
            n = info.filename
            if info.is_dir() or is_sig_junk(n):
                continue
            if n.startswith("assets/bin/Data/"):
                stream_copy_entry(zin, zo, info, zipfile.ZIP_STORED)
                obb_count += 1
                data_bytes += info.file_size
                data_zip_bytes += info.compress_size
            else:
                stream_copy_entry(zin, za, info, info.compress_type)

    print(f"Moved to OBB: entries={obb_count} unc={data_bytes} orig_zip={data_zip_bytes}")
    if obb_count < 1000:
        raise RuntimeError(f"Expected >1000 assets/bin/Data entries in OBB, got {obb_count}")

    zipalign = find_tool("zipalign")
    apksigner = find_tool("apksigner")

    obb_aligned = os.path.join(work, "obb_aligned.obb")
    run([zipalign, "-f", "4", obb_raw, obb_aligned])
    run([zipalign, "-c", "4", obb_aligned])

    apk_aligned = os.path.join(work, "apk_aligned.apk")
    run([zipalign, "-f", "-p", "4", apk_raw, apk_aligned])
    run([zipalign, "-c", "-p", "4", apk_aligned])

    obb_name = f"main.{vc}.{pkg}.obb"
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
    cert_out = subprocess.check_output([apksigner, "verify", "--verbose", "--print-certs", apk_out], text=True)
    print(cert_out)
    m = re.search(r"Signer #1 certificate SHA-256 digest:\s*([0-9a-fA-F]+)", cert_out)
    got = m.group(1).upper() if m else ""
    if expect_fp and got != expect_fp:
        raise RuntimeError(f"Re-signed APK cert mismatch: got {got} expected {expect_fp}")

    # Confirm data is gone from code APK
    with zipfile.ZipFile(apk_out, "r") as zc:
        remaining = [n for n in zc.namelist() if n.startswith("assets/bin/Data/")]
        if remaining:
            raise RuntimeError(f"Code APK still has {len(remaining)} assets/bin/Data entries")

    def sha256(p):
        h = hashlib.sha256()
        with open(p, "rb") as f:
            for chunk in iter(lambda: f.read(8 * 1024 * 1024), b""):
                h.update(chunk)
        return h.hexdigest()

    sums = f"{sha256(apk_out)}  RaftCode.apk\n{sha256(obb_out)}  {obb_name}\n"
    with open(os.path.join(args.out_dir, "SHA256SUMS.txt"), "w") as f:
        f.write(sums)

    guide = f"""Raft 小代码包 + 固定资源包（本地离线运行，不联网下载资源）
====================================================

两个文件都需要（只需放置一次 OBB，以后更新代码只需重装 RaftCode.apk）：
1. RaftCode.apk  ({os.path.getsize(apk_out)} 字节)  -> 直接安装（与单包同一固定签名，可覆盖安装）
2. {obb_name}  ({os.path.getsize(obb_out)} 字节)  -> 放到手机本地目录（必须先放好再启动游戏）：

【放置目录（首选）】
内部存储/Android/obb/{pkg}/{obb_name}
（完整绝对路径：/sdcard/Android/obb/{pkg}/{obb_name}）

【放置方法 A：手机文件管理器】
- 若系统自带“文件”不允许进入 Android/obb，请用 MT管理器 / ZArchiver / FV文件管理器，
  在内部存储下新建 Android/obb/{pkg}/ 文件夹，把 {obb_name} 复制进去（文件名不要改！）。
【放置方法 B：电脑 ADB（最稳，无权限限制）】
  adb shell mkdir -p /sdcard/Android/obb/{pkg}
  adb push {obb_name} /sdcard/Android/obb/{pkg}/{obb_name}

【以后修 bug 更新代码】
只需下载新的 RaftCode.apk 覆盖安装即可，OBB 不用动、不用重下！
若日后游戏更新涉及资源/场景/Shader 改动，会同步更新 OBB 版本（指南和 SHA256 会注明）。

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
