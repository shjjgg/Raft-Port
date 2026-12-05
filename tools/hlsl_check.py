"""离线 HLSL 严格检查：把每个 .shader 的每个 pass 抽出来，用本地 dxc 以
-Werror=conversion 编译，复现 Unity 在 Android(Vulkan/GLES3) 上会报的
"cannot implicitly convert / implicit truncation" 类错误。

用法：python3 tools/hlsl_check.py [shader名片段...]
"""
import re, subprocess, sys, os, json, tempfile, pathlib

DXC = "/home/user/tools/dxc22/bin/x64/dxc"
LIB = "/home/user/tools/dxc22/lib/x64"
STUB = pathlib.Path("/home/user/hlslchk/UnityCG.cginc")
PORT = pathlib.Path("Assets/Shaders/Port")

PAD = """float4 _pad_cb0[64];float4 _pad_cb1[64];float4 _pad_cb2[64];float4 _pad_cb3[64];
float4 _pad_cb4[64];float4 _pad_cb5[64];float4 _pad_cb6[64];float4 _pad_cb7[64];
"""

def run_one(path):
    s = open(path, encoding="utf-8").read()
    out = []
    for m in re.finditer(r'HLSLPROGRAM(.*?)ENDHLSL', s, re.S):
        body = m.group(1)
        base = int(s[:m.start()].count("\n")) + 2   # HLSLPROGRAM 下一行起算
        ent = {}
        for e in re.findall(r'#pragma\s+(vertex|fragment|pixel)\s+([A-Za-z_0-9]+)', body):
            ent.setdefault(e[0], e[1])
        src = ('#define SHADER_API_D3D11 1\n#define UNITY_COMPILER_HLSL 1\n#define SHADER_TARGET 30\n'
               + body.replace('#include "UnityCG.cginc"', '#include "UnityCG.cginc"'))
        tmp = pathlib.Path(tempfile.mkdtemp())/"p.hlsl"
        tmp.write_text(src, encoding="utf-8")
        for stage, fn in serialise(ent):
            prof = "vs_5_0" if stage in ("vertex",) else "ps_5_0"
            r = subprocess.run([DXC, "-T", prof, "-E", fn, "-Werror=conversion", "-I", "/home/user/hlslchk",
                                str(tmp), "-Fo", "/dev/null"],
                               env={**os.environ, "LD_LIBRARY_PATH": LIB}, capture_output=True, text=True)
            for line in r.stderr.splitlines():
                mm = re.search(r'p\.hlsl:(\d+):(\d+): error: (.+?)\s+\[', line)
                if mm:
                    out.append({"file": path.name, "line": base + int(mm.group(1)) - 1,
                                "col": int(mm.group(2)), "stage": stage,
                                "msg": mm.group(3), "text": src.splitlines()[int(mm.group(1))-1].strip()})
    return out

def serialise(ent):
    out = []
    if "vertex" in ent: out.append(("vertex", ent["vertex"]))
    if "fragment" in ent: out.append(("fragment", ent["fragment"]))
    if "pixel" in ent: out.append(("fragment", ent["pixel"]))
    return out

def main():
    pats = sys.argv[1:]
    files = sorted(PORT.glob("*.shader"))
    if pats:
        files = [f for f in files if any(p in f.name for p in pats)]
    allerr = []
    for f in files:
        e = run_one(f)
        if e:
            allerr.extend(e)
            print(f"## {f.name}: {len(e)}")
    print(json.dumps(allerr, ensure_ascii=False, indent=1)[:4000] if allerr else "CLEAN")
    pathlib.Path("Evidence/hlsl_check.json").write_text(json.dumps(allerr, ensure_ascii=False, indent=1), encoding="utf-8")
    print("TOTAL", len(allerr))

main()
