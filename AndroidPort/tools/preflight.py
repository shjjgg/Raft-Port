#!/usr/bin/env python3
"""前置校验：在跑完整 Android 构建前拦住可静态发现的问题。

规则来自移植基线：
- 禁止 JIT/动态代码生成（Mono→IL2CPP AOT）
- 禁止复用 PC 编译后的 shader 变体二进制
- 缺少逆向证据的 shader 不得声称已移植
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SCRIPTS = os.path.join(ROOT, "Assets", "Scripts")
EVIDENCE = os.path.join(ROOT, "..", "Evidence")
ERRORS = []
WARNS = []


def fail(msg):
    ERRORS.append(msg)

BANNED = [
    (r"\bSystem\.Reflection\.Emit\b|\bDynamicMethod\b|\bExpression\.Compile\b", "禁止动态代码生成（IL2CPP 不可用）"),
    (r"\bAssembly\.Load\b", "禁止运行时加载程序集"),
    (r"\bMakeGenericType\b|\bMakeGenericMethod\b", "泛型需完整实例化，禁止运行时构造"),
    (r"\bdynamic\b", "IL2CPP 不支持 dynamic"),
    (r"\.InvokeMember\(", "反射调用需替换为硬编码查找"),
]


def strip_code(text):
    """去掉注释与字符串字面量，避免把注释里的 dynamic 当成关键字。"""
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    text = re.sub(r"//[^\n]*", "", text)
    text = re.sub(r'@?"(?:[^"\\]|\\.)*"', '""', text, flags=re.S)
    text = re.sub(r"'[^']*'", "''", text)
    return text


def scan_scripts():
    n = 0
    hits = {}
    for dirpath, _, files in os.walk(SCRIPTS):
        for f in files:
            if not f.endswith(".cs"):
                continue
            n += 1
            p = os.path.join(dirpath, f)
            try:
                t = strip_code(open(p, encoding="utf-8", errors="replace").read())
            except Exception:
                continue
            for pat, why in BANNED:
                for m in re.finditer(pat, t):
                    hits.setdefault(why, []).append(f"{os.path.relpath(p, ROOT)}:{t[:m.start()].count(chr(10)) + 1}")
    return n, hits


# 已解除的原生库（有替代实现）；其余出现在 DllImport 里即为构建/运行时阻塞
NATIVE_RESOLVED = {"steam_api64", "lz4unity", "PartyWin32", "PartyXboxLiveWin32"}  # 均已有替代实现
NATIVE_KNOWN = {
}


def head_is_native_pe(path):
    """PE 且无 CLR 数据目录 = 原生 DLL（.NET 程序集同样是 PE，不能只看 MZ）。"""
    import struct
    with open(path, "rb") as fh:
        raw = fh.read(0x200)
        if raw[:2] != b"MZ":
            return False
        e = struct.unpack_from("<I", raw, 0x3c)[0]
        fh.seek(e)
        h = fh.read(0x120)
    if h[:4] != b"PE\0\0":
        return False
    magic = struct.unpack_from("<H", h, 24)[0]
    dd = 24 + (112 if magic == 0x20b else 96) + 14 * 8
    rva, size = struct.unpack_from("<II", h, dd)
    return not (rva and size)


def check_native():
    """扫描 DllImport 的目标库，并确认 Assets 下没有误放 Windows 原生 DLL。"""
    libs = {}
    for dirpath, _, files in os.walk(SCRIPTS):
        for f in files:
            if not f.endswith(".cs"):
                continue
            t = open(os.path.join(dirpath, f), encoding="utf-8", errors="replace").read()
            for m in re.finditer(r'DllImport\("([^"]+)"', t):
                libs.setdefault(m.group(1), set()).add(f)
    for lib, files in sorted(libs.items()):
        if lib in NATIVE_RESOLVED:
            continue
        why = NATIVE_KNOWN.get(lib, "未知原生库，Android 无对应")
        fail(f"原生依赖 {lib}（{len(files)} 个文件）未解除：{why}")

    # 桩化后不应再有 extern 原生声明（桩实现是托管方法体）
    for dirpath, _, files in os.walk(SCRIPTS):
        for f in files:
            if not f.endswith(".cs"):
                continue
            t = open(os.path.join(dirpath, f), encoding="utf-8", errors="replace").read()
            if re.search(r"\bstatic\s+extern\s+", t):
                fail(f"残留 extern 原生声明：{f}（应按桩实现处理）")

    # Assets 中的 DLL 必须是 .NET 程序集，不能是 Windows PE 原生库
    for dirpath, _, files in os.walk(os.path.join(ROOT, "Assets")):
        for f in files:
            if f.endswith((".dll", ".so")):
                p = os.path.join(dirpath, f)
                if f.endswith(".so"):
                    continue
                if head_is_native_pe(p):
                    fail(f"Assets 内含 Windows 原生 DLL（无 CLR 头）：{os.path.relpath(p, ROOT)}")


def check_shaders():
    """PC 构建里 shader 只有 DXBC；没有 HLSL 源就不能算已移植。"""
    if not os.path.isdir(EVIDENCE):
        WARNS.append("未找到 Evidence 目录，shader 证据检查跳过")
        return 0
    js = os.path.join(EVIDENCE, "shaders_summary.json")
    if not os.path.exists(js):
        WARNS.append("shaders_summary.json 缺失")
        return 0
    rows = json.load(open(js))
    return len(rows)


def check_structure():
    must = ["ProjectSettings/ProjectVersion.txt", "Packages/manifest.json", "Assets/Editor/BuildScript.cs"]
    for m in must:
        if not os.path.exists(os.path.join(ROOT, m)):
            ERRORS.append(f"缺少必需文件: {m}")
    pv = os.path.join(ROOT, "ProjectSettings/ProjectVersion.txt")
    if os.path.exists(pv):
        txt = open(pv, encoding="utf-8").read()
        if "2021.3.45f2" not in txt:
            ERRORS.append("ProjectVersion 必须固定为 2021.3.45f2（与原版一致）")
    for f in ("steam_api64.dll", "steam_api.dll"):
        if not os.path.exists(os.path.join(ROOT, "Assets/Plugins", "Android", f)) and os.path.exists(
            os.path.join(ROOT, "..", "Game", f)
        ):
            WARNS.append(f"{f} 为 Windows 原生库，Android 需桩接（见 tools/STEAM_STUB.md）")


def main():
    n, hits = scan_scripts()
    shaders = check_shaders()
    check_native()
    check_structure()
    for why, locs in hits.items():
        ERRORS.append(f"{why}：{len(locs)} 处，例 {locs[:3]}")
    print(f"[preflight] C# 文件 {n}；原版 shader {shaders}（无 HLSL 源，均不得标记为已移植）")
    for w in WARNS:
        print(f"[warn] {w}")
    if ERRORS:
        for e in ERRORS:
            print(f"[error] {e}")
        sys.exit(1)
    stub = os.path.join(ROOT, "Assets/Plugins/com.rlabrecque.steamworks.net.dll")
    if not os.path.exists(stub):
        fail("缺少 Steam 桩程序集 Assets/Plugins/com.rlabrecque.steamworks.net.dll")
    print("[preflight] OK")


if __name__ == "__main__":
    main()
