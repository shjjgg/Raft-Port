"""把 ShaderLab 的 HLSLPROGRAM 段抽出来，用 glslang 的 HLSL 前端做语法/连接检查。
注意：glslang 只保证语法与入口可达，Unity 的贴图/采样器配对、cbuffer 布局仍以真编译为准。
"""
import re, subprocess, sys, tempfile
from pathlib import Path
GLSLANG = "glslangValidator"

def passes(text):
    out = []
    for m in re.finditer(r"(?ms)HLSLPROGRAM(.*?)ENDHLSL", text):
        body = "\n".join(l[8:] if l.startswith("        ") else l for l in m.group(1).splitlines())
        out.append(body)
    return out

def check(body, stage, tmpdir):
    f = Path(tmpdir) / f"{stage}.hlsl"
    f.write_text(body, encoding="utf-8")
    entry = "vert" if stage == "vert" else "frag"
    r = subprocess.run([GLSLANG, "-D", "-V", "-S", stage, "-e", entry, str(f)], capture_output=True, text=True)
    return r.returncode == 0, (r.stdout + r.stderr).strip()

def main():
    ok_all = True
    for f in sys.argv[1:]:
        text = Path(f).read_text(encoding="utf-8")
        res = []
        for i, body in enumerate(passes(text)):
            with tempfile.TemporaryDirectory() as td:
                for st in ("vert", "frag"):
                    ok, err = check(body, st, td)
                    res.append((i, st, ok, err))
                    if not ok:
                        ok_all = False
        print(f"== {f}")
        for i, st, ok, err in res:
            if not ok:
                print(f"  pass{i} {st} FAIL: " + " | ".join([l for l in err.splitlines() if "ERROR" in l][:3]))
            else:
                print(f"  pass{i} {st} ok")
    sys.exit(0 if ok_all else 1)

main()
