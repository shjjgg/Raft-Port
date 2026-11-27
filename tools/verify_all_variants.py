"""对 Grass 的 29 个 VS 变体逐个跑"asm vs 孪生"数值比对，输出每变体结论。

覆盖矩阵只说明"哪份 HLSL 声称覆盖哪个变体"，本脚本是**逐个变体真的跑一遍**，
避免出现"映射写了但程序其实不同"（p0.27 与 p0.24 这类同名不同码的情况必须实际验证）。
"""

import glob
import json
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# asm 文件名 -> 孪生模块（与 shader_bench.py 的 VARIANT_MAP 同源，但这里是逐变体）
TWIN = {
    "Grass.p0.0": "vs_twin_grass", "Grass.p0.1": "vs_twin_grass",
    "Grass.p0.2": "vs_twin_grass_fog", "Grass.p0.3": "vs_twin_grass_fog",
    "Grass.p0.4": "vs_twin_grass_extralight", "Grass.p0.5": "vs_twin_grass_extralight",
    "Grass.p0.6": "vs_twin_grass_extralightfog", "Grass.p0.7": "vs_twin_grass_extralightfog",
    "Grass.p0.8": "vs_twin_grass_instanced", "Grass.p0.9": "vs_twin_grass_instance_rebind",
    "Grass.p0.10": "vs_twin_grass_instancedfog", "Grass.p0.11": "vs_twin_grass_instance_rebind_fog",
    "Grass.p0.12": "vs_twin_grass_instance_extralight", "Grass.p0.13": "vs_twin_grass_instance_extralight_perinstsh",
    "Grass.p0.14": "vs_twin_grass_instance_extralightfog", "Grass.p0.15": "vs_twin_grass_instance_extralight_perinstsh_fog",
    "Grass.p0.24": "vs_twin_grass_objectmatrix_cb2", "Grass.p0.27": "vs_twin_grass_objectmatrix_cb2",
    "Grass.p0.25": "vs_twin_grass_objectmatrix_cb2_no_o4", "Grass.p0.26": "vs_twin_grass_objectmatrix_cb2_o4w",
    "Grass.p0.28": "vs_twin_grass_objectmatrix_cb2_o1zw",
    "Grass.p0.34": "vs_twin_grass_shint5", "Grass.p0.35": "vs_twin_grass_shint5",
    "Grass.p0.36": "vs_twin_grass_shint5", "Grass.p0.37": "vs_twin_grass_shint5",
    "Grass.p0.38": "vs_twin_grass_instanced_shswap", "Grass.p0.40": "vs_twin_grass_instanced_shswap",
    "Grass.p0.39": "vs_twin_grass_instance_rebind_shswap", "Grass.p0.41": "vs_twin_grass_instance_rebind_shswap",
}


def main(cases=200):
    rows, bad = [], []
    for asm in sorted(glob.glob(os.path.join("Evidence", "disasm", "Grass", "Grass.p0.*.asm"))):
        key = os.path.basename(asm)[:-4]
        with open(asm, encoding="utf-8") as fh:
            head = fh.readline()
        if "program_type=0" in head or key.endswith(".annotated"):
            continue  # PS 变体与注释副本不计入 VS 覆盖
        twin = TWIN.get(key)
        if twin is None:
            rows.append({"variant": key, "status": "no-twin", "diff": None})
            bad.append(key)
            continue
        p = subprocess.run([sys.executable, os.path.join(os.path.dirname(os.path.abspath(__file__)), "vs_diff_generic.py"), asm, twin, str(cases)],
                           capture_output=True, text=True, cwd=ROOT)
        m = re.search(r"worst_maxabs=([0-9.e+-]+)", p.stdout)
        val = float(m.group(1)) if m else None
        ok = p.returncode == 0 and val == 0.0
        rows.append({"variant": key, "twin": twin, "status": "pass" if ok else "fail", "diff": val})
        if not ok:
            bad.append(key)
    out = os.path.join("Inventory", "grass_vs_variant_verify.json")
    json.dump({"cases": cases, "total": len(rows), "failed": bad, "rows": rows},
              open(out, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
    for r in rows:
        print("%-14s %-8s %s" % (r["variant"], r["status"], "" if r["diff"] is None else "%.1e" % r["diff"]))
    print("[verify] total=%d failed=%d -> %s" % (len(rows), len(bad), out))
    return 0 if not bad else 1


if __name__ == "__main__":
    raise SystemExit(main(int(sys.argv[1]) if len(sys.argv) > 1 else 200))
