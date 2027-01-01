#!/usr/bin/env python3
"""Fast packaging-layer smoke test. Runs WITHOUT Unity (target: < 60 seconds).

Covers the real Android build-tools path that previously only failed after a
~40 minute Unity build:
  - make_split_obb.py: APK Data -> OBB, Unity sibling OBB merge, ZIP32 OBB,
    zipalign, apksigner sign/verify + certificate fingerprint parsing.
  - make_render_pack.py: OBB -> deflated reusable render pack.
  - assemble_full_apk.py: split-code + raw OBB and code-only + render-pack,
    including code-coupled Data replacement/pinning.
"""
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))


def find_tool(name):
    p = shutil.which(name)
    if p:
        return p
    roots = [
        os.environ.get("ANDROID_HOME", ""),
        os.environ.get("ANDROID_SDK_ROOT", ""),
        "/usr/local/lib/android/sdk",
        "/opt/android-sdk",
    ]
    found = []
    for root in roots:
        if not root:
            continue
        bt = os.path.join(root, "build-tools")
        if os.path.isdir(bt):
            for ver in sorted(os.listdir(bt)):
                cand = os.path.join(bt, ver, name)
                if os.path.isfile(cand) and os.access(cand, os.X_OK):
                    found.append(cand)
    if found:
        return sorted(found)[-1]
    raise RuntimeError(f"tool not found: {name}")


def find_android_jar():
    for root in [
        os.environ.get("ANDROID_HOME", ""),
        os.environ.get("ANDROID_SDK_ROOT", ""),
        "/usr/local/lib/android/sdk",
        "/opt/android-sdk",
    ]:
        if not root:
            continue
        plat = os.path.join(root, "platforms")
        if os.path.isdir(plat):
            jars = []
            for ver in os.listdir(plat):
                j = os.path.join(plat, ver, "android.jar")
                if os.path.isfile(j):
                    jars.append(j)
            if jars:
                return sorted(jars)[-1]
    raise RuntimeError("android.jar not found")


def run(cmd, cwd, env=None, capture=False):
    print("+", " ".join(cmd), flush=True)
    kw = {"cwd": cwd, "check": True}
    if env:
        e = os.environ.copy()
        e.update(env)
        kw["env"] = e
    if capture:
        kw["stdout"] = subprocess.PIPE
        kw["stderr"] = subprocess.STDOUT
        kw["text"] = True
    return subprocess.run(cmd, **kw)


def make_base_apk(aapt, android_jar, manifest, out_apk, cwd):
    m = os.path.join(cwd, "AndroidManifest.xml")
    with open(m, "w", encoding="utf-8") as f:
        f.write(manifest)
    run([aapt, "package", "-f", "-M", m, "-I", android_jar, "-F", out_apk], cwd)


def add_entries(apk, entries):
    with zipfile.ZipFile(apk, "a", allowZip64=True) as z:
        for name, data, method in entries:
            zi = zipfile.ZipInfo(name, date_time=(2024, 1, 1, 0, 0, 0))
            zi.compress_type = method
            z.writestr(zi, data)


def main():
    aapt = find_tool("aapt")
    android_jar = find_android_jar()
    keytool = shutil.which("keytool") or "keytool"
    zipalign = find_tool("zipalign")
    apksigner = find_tool("apksigner")

    work = tempfile.mkdtemp(prefix="raft_pack_smoke_")
    try:
        split_dir = os.path.join(work, "build", "AndroidSplit")
        code_dir = os.path.join(work, "build", "AndroidCode")
        key_dir = os.path.join(work, "_ci_keys")
        for d in (split_dir, code_dir, key_dir):
            os.makedirs(d, exist_ok=True)

        ks = os.path.join(key_dir, "raft.keystore")
        ks_pass = "smokepass123"
        alias = "raftsmoke"
        run([
            keytool, "-genkeypair", "-keystore", ks, "-storepass", ks_pass,
            "-keypass", ks_pass, "-alias", alias, "-keyalg", "RSA",
            "-keysize", "2048", "-validity", "3650", "-storetype", "PKCS12",
            "-dname", "CN=Raft Smoke, OU=CI, O=RaftPort, C=CN",
        ], work, capture=True)
        cert_text = run([keytool, "-list", "-v", "-keystore", ks, "-storepass", ks_pass,
                         "-alias", alias], work, capture=True).stdout
        m = re.search(r"SHA256:\s*([0-9A-Fa-f:]+)", cert_text)
        if not m:
            raise RuntimeError("keytool did not print SHA256 fingerprint")
        expect_fp = m.group(1).replace(":", "").upper()
        print("SMOKE_FP", expect_fp)

        manifest = (
            '<?xml version="1.0" encoding="utf-8"?>\n'
            '<manifest xmlns:android="http://schemas.android.com/apk/res/android" '
            'package="com.redbeet.raft.smoke" android:versionCode="10001" '
            'android:versionName="1.0">\n'
            '  <uses-sdk android:minSdkVersion="26" android:targetSdkVersion="33"/>\n'
            '  <application android:label="RaftSmoke"/>\n'
            '</manifest>\n'
        )

        # ---- synthetic split APK: 557 Data entries (same shape as real build) ----
        split_apk = os.path.join(split_dir, "RaftSplit.apk")
        make_base_apk(aapt, android_jar, manifest, split_apk, work)
        entries = [
            ("lib/arm64-v8a/libil2cpp.so", b"IL2CPP-SMOKE-" * 4000, zipfile.ZIP_DEFLATED),
            ("classes.dex", b"dex\nsmoke\n" * 1000, zipfile.ZIP_DEFLATED),
            ("assets/bin/Data/globalgamemanagers", b"APK-GM" * 100, zipfile.ZIP_DEFLATED),
        ]
        for i in range(557):
            entries.append((
                f"assets/bin/Data/sharedassets{i}.assets",
                (f"APK-DATA-{i}-" * 50).encode(),
                zipfile.ZIP_DEFLATED if i % 2 == 0 else zipfile.ZIP_STORED,
            ))
        add_entries(split_apk, entries)
        print("synthetic split APK entries:", len(entries))

        # ---- synthetic Unity sibling OBB: 4250 Data + banks + stale code Data ----
        sib_obb = os.path.join(split_dir, "RaftSplit.main.obb")
        obb_entries = []
        for i in range(4250):
            obb_entries.append((
                f"assets/bin/Data/level{i}.assets",
                (f"OBB-DATA-{i}-" * 30).encode(),
                zipfile.ZIP_STORED,
            ))
        obb_entries += [
            ("assets/bin/Data/Managed/Metadata/global-metadata.dat", b"PACK-STALE-METADATA", zipfile.ZIP_STORED),
            ("assets/bin/Data/Managed/Assembly-CSharp.dll", b"PACK-STALE-ASM", zipfile.ZIP_STORED),
            ("assets/bin/Data/globalgamemanagers", b"PACK-GM", zipfile.ZIP_STORED),
            ("assets/bin/Data/RuntimeInitializeOnLoads.json", b"PACK-STALE-RIOL", zipfile.ZIP_STORED),
            ("assets/bin/Data/ScriptingAssemblies.json", b"PACK-STALE-SA", zipfile.ZIP_STORED),
            ("assets/bin/Data/boot.config", b"PACK-STALE-BOOT", zipfile.ZIP_STORED),
            ("assets/MasterBank.bank", b"BANK-MASTER" * 20, zipfile.ZIP_STORED),
            ("assets/VO_smoke_english.bank", b"BANK-VO" * 20, zipfile.ZIP_STORED),
        ]
        with zipfile.ZipFile(sib_obb, "w", allowZip64=True) as z:
            for name, data, method in obb_entries:
                zi = zipfile.ZipInfo(name, date_time=(2024, 1, 1, 0, 0, 0))
                zi.compress_type = method
                z.writestr(zi, data)
        print("synthetic sibling OBB entries:", len(obb_entries))

        # ---- synthetic code-only APK ----
        code_apk = os.path.join(code_dir, "RaftCodeOnly.apk")
        make_base_apk(aapt, android_jar, manifest, code_apk, work)
        add_entries(code_apk, [
            ("lib/arm64-v8a/libil2cpp.so", b"CODE-IL2CPP-" * 4000, zipfile.ZIP_DEFLATED),
            ("classes.dex", b"dex\ncodeonly\n" * 1000, zipfile.ZIP_DEFLATED),
            ("assets/bin/Data/Managed/Metadata/global-metadata.dat", b"CODEONLY-METADATA", zipfile.ZIP_DEFLATED),
            ("assets/bin/Data/Managed/Assembly-CSharp.dll", b"CODEONLY-ASM", zipfile.ZIP_DEFLATED),
            ("assets/bin/Data/globalgamemanagers", b"CODEONLY-GM-DROP", zipfile.ZIP_DEFLATED),
            ("assets/bin/Data/RuntimeInitializeOnLoads.json", b"CODE-RIOL", zipfile.ZIP_DEFLATED),
            ("assets/bin/Data/ScriptingAssemblies.json", b"CODE-SA", zipfile.ZIP_DEFLATED),
            ("assets/bin/Data/boot.config", b"CODE-BOOT", zipfile.ZIP_DEFLATED),
        ])

        env = {
            "KS_PASS": ks_pass,
            "K_ALIAS": alias,
            "K_PASS": ks_pass,
            "EXPECT_FP": expect_fp,
        }

        # ---- 1. make_split_obb (APK Data + sibling OBB -> ZIP32 OBB + signed code APK) ----
        run([sys.executable, os.path.join(REPO, "tools/ci/make_split_obb.py"),
             "--apk", split_apk, "--out-dir", os.path.join(work, "dist/split"),
             "--ks", ks], work, env=env)
        obbs = [os.path.join(work, "dist/split", f) for f in os.listdir(os.path.join(work, "dist/split"))
                if f.endswith(".obb")]
        if len(obbs) != 1:
            raise RuntimeError(f"expected 1 OBB, got {obbs}")
        obb = obbs[0]
        code_split_apk = os.path.join(work, "dist/split/RaftCode.apk")
        run([zipalign, "-c", "4", obb], work)
        run([zipalign, "-c", "-p", "4", code_split_apk], work)
        with zipfile.ZipFile(obb) as z:
            if z.testzip() is not None:
                raise RuntimeError("OBB CRC check failed")
            if len(z.namelist()) < 4000:
                raise RuntimeError("OBB entry count too small")
            raw = open(obb, "rb").read()
            if b"PK\x06\x06" in raw[-200:]:
                raise RuntimeError("OBB unexpectedly uses ZIP64 EOCD")
        with zipfile.ZipFile(code_split_apk) as z:
            names = set(z.namelist())
            if any(n.startswith("assets/bin/Data/") for n in names):
                raise RuntimeError("split code APK still contains Data entries")
            if "assets/MasterBank.bank" not in names or "assets/VO_smoke_english.bank" not in names:
                raise RuntimeError("banks from sibling OBB were not copied into code APK")
            sealed = z.read("assets/obb_meta.txt").decode().splitlines()
            if sealed[0] != os.path.basename(obb) or sealed[1] != hashlib.sha256(raw).hexdigest():
                raise RuntimeError("obb_meta.txt does not match generated OBB")
        print("SMOKE_OK step1 make_split_obb + ZIP32 + zipalign + apksigner cert parse")

        # ---- 2. make_render_pack ----
        render_pack = os.path.join(work, "dist/render/RaftRenderPack.zip")
        run([sys.executable, os.path.join(REPO, "tools/ci/make_render_pack.py"),
             "--obb", obb, "--out", render_pack, "--workers", "2"], work)
        with zipfile.ZipFile(render_pack) as z:
            if z.testzip() is not None:
                raise RuntimeError("render pack CRC check failed")
        print("SMOKE_OK step2 make_render_pack")

        # ---- 3a. assemble split-code + raw OBB ----
        out1 = os.path.join(work, "dist/full_obb")
        run([sys.executable, os.path.join(REPO, "tools/ci/assemble_full_apk.py"),
             "--code-apk", code_split_apk, "--obb", obb, "--ks", ks,
             "--expect-fp", expect_fp, "--out-dir", out1, "--workers", "2"], work, env=env)
        apk1 = os.path.join(out1, "RaftOfflineFull.apk")
        run([zipalign, "-c", "-p", "4", apk1], work)
        run([apksigner, "verify", "--verbose", "--print-certs", apk1], work)
        with zipfile.ZipFile(apk1) as z:
            if z.testzip() is not None:
                raise RuntimeError("assembled APK1 CRC check failed")
            names = z.namelist()
            if len(names) != len(set(names)):
                raise RuntimeError("APK1 has duplicate entries")
            data = [n for n in names if n.startswith("assets/bin/Data/")]
            if len(data) < 4800:
                raise RuntimeError(f"APK1 Data entries too few: {len(data)}")
            if z.read("assets/bin/Data/sharedassets0.assets") != (b"APK-DATA-0-" * 50):
                raise RuntimeError("APK1 Data content mismatch")
            if "assets/MasterBank.bank" not in names or "lib/arm64-v8a/libil2cpp.so" not in names:
                raise RuntimeError("APK1 missing code/bank entry")
        print("SMOKE_OK step3a assemble split-code + raw OBB")

        # ---- 3b. assemble code-only + render pack ----
        out2 = os.path.join(work, "dist/full_code")
        run([sys.executable, os.path.join(REPO, "tools/ci/assemble_full_apk.py"),
             "--code-apk", code_apk, "--obb", render_pack, "--ks", ks,
             "--expect-fp", expect_fp, "--out-dir", out2, "--workers", "2"], work, env=env)
        apk2 = os.path.join(out2, "RaftOfflineFull.apk")
        run([zipalign, "-c", "-p", "4", apk2], work)
        run([apksigner, "verify", "--verbose", "--print-certs", apk2], work)
        with zipfile.ZipFile(apk2) as z:
            if z.testzip() is not None:
                raise RuntimeError("assembled APK2 CRC check failed")
            names = z.namelist()
            if len(names) != len(set(names)):
                raise RuntimeError("APK2 has duplicate entries")
            if z.read("assets/bin/Data/Managed/Metadata/global-metadata.dat") != b"CODEONLY-METADATA":
                raise RuntimeError("APK2 metadata not from code-only APK")
            if z.read("assets/bin/Data/globalgamemanagers") != b"PACK-GM":
                raise RuntimeError("APK2 globalgamemanagers not from render pack")
            if z.read("assets/bin/Data/RuntimeInitializeOnLoads.json") != b"CODE-RIOL":
                raise RuntimeError("APK2 RuntimeInitializeOnLoads not from code-only APK")
            if z.read("assets/bin/Data/ScriptingAssemblies.json") != b"CODE-SA":
                raise RuntimeError("APK2 ScriptingAssemblies not from code-only APK")
            if z.read("assets/bin/Data/boot.config") != b"CODE-BOOT":
                raise RuntimeError("APK2 boot.config not from code-only APK")
            if z.read("assets/bin/Data/Managed/Assembly-CSharp.dll") != b"CODEONLY-ASM":
                raise RuntimeError("APK2 Managed assembly not from code-only APK")
        print("SMOKE_OK step3b assemble code-only + render pack (metadata pinned)")

        print("PACKAGING_SMOKE_ALL_OK")
    finally:
        shutil.rmtree(work, ignore_errors=True)
        shutil.rmtree("/tmp/split_work", ignore_errors=True)
        shutil.rmtree("/tmp/assemble_full_work", ignore_errors=True)


if __name__ == "__main__":
    main()
