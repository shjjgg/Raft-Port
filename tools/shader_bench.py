"""ShaderBench：对 Reconstructed/ 下每个重建 shader 跑统一的三级回归。

L1 编译：glslangValidator 按文件名后缀判 stage，编出 SPIR-V 才算存在。
L2 语义孪生：每个 HLSL **显式绑定**到它对应的 asm 与孪生模块（见 VARIANT_MAP），
        跑 1000 例随机输入逐位比对。绑定必须一对一，不允许拿同 shader 的其它变体顶替。
L3 像素审计：需要 manifest 用例且未被 cb3/cb4 阻塞，当前全部 not-run。

设计原则：没跑的级别记 `not-run`，绝不与 `pass` 混计——多 shader 批量回归最常见的假绿来源。

用法：python3 shader_bench.py [--cases 1000] [--out ../Audit/shader_bench.json]
"""

import argparse
import glob
import json
import os
import re
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))          # <repo>/tools
ROOT = os.path.abspath(os.path.join(HERE, ".."))           # <repo>
GLSLANG = os.environ.get("GLSLANG") or shutil.which("glslangValidator") or \
    os.path.join(HERE, "bin", "glslangValidator")
RECON = os.path.join(HERE, "..", "Assets", "Shaders", "Reconstructed")
TOOLS = HERE

# HLSL -> (asm, twin 模块, 用哪个 diff 脚本)
VARIANT_MAP = {
    "Grass_FORWARD_VS.hlsl": ("Grass.p0.0.asm", "vs_twin_grass", "vs_diff_generic"),
    "Grass_FORWARD_VS_Instanced.hlsl": ("Grass.p0.8.asm", "vs_twin_grass_instanced", "vs_diff_generic"),
    "Grass_FORWARD_VS_SHInT5.hlsl": ("Grass.p0.34.asm", "vs_twin_grass_shint5", "vs_diff_generic"),
    "Grass_FORWARD_VS_Fog.hlsl": ("Grass.p0.2.asm", "vs_twin_grass_fog", "vs_diff_generic"),
    "Grass_FORWARD_VS_ExtraLight.hlsl": ("Grass.p0.4.asm", "vs_twin_grass_extralight", "vs_diff_generic"),
    "Grass_FORWARD_VS_ExtraLightFog.hlsl": ("Grass.p0.6.asm", "vs_twin_grass_extralightfog", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedFog.hlsl": ("Grass.p0.10.asm", "vs_twin_grass_instancedfog", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedRebind.hlsl": ("Grass.p0.9.asm", "vs_twin_grass_instance_rebind", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedExtraLight.hlsl": ("Grass.p0.12.asm", "vs_twin_grass_instance_extralight", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedExtraLightPerInstSH.hlsl": ("Grass.p0.13.asm", "vs_twin_grass_instance_extralight_perinstsh", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedExtraLightFog.hlsl": ("Grass.p0.14.asm", "vs_twin_grass_instance_extralightfog", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedExtraLightPerInstSHFog.hlsl": ("Grass.p0.15.asm", "vs_twin_grass_instance_extralight_perinstsh_fog", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedRebindFog.hlsl": ("Grass.p0.11.asm", "vs_twin_grass_instance_rebind_fog", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedShSwap.hlsl": ("Grass.p0.40.asm", "vs_twin_grass_instanced_shswap", "vs_diff_generic"),
    "Grass_FORWARD_VS_InstancedRebindShSwap.hlsl": ("Grass.p0.41.asm", "vs_twin_grass_instance_rebind_shswap", "vs_diff_generic"),
    "Grass_FORWARD_VS_ObjectMatrixInCB2.hlsl": ("Grass.p0.24.asm", "vs_twin_grass_objectmatrix_cb2", "vs_diff_generic"),
    "Grass_FORWARD_VS_ObjectMatrixInCB2NoO4.hlsl": ("Grass.p0.25.asm", "vs_twin_grass_objectmatrix_cb2_no_o4", "vs_diff_generic"),
    "Grass_FORWARD_VS_ObjectMatrixInCB2O4W.hlsl": ("Grass.p0.26.asm", "vs_twin_grass_objectmatrix_cb2_o4w", "vs_diff_generic"),
    "Grass_FORWARD_VS_ObjectMatrixInCB2O1ZW.hlsl": ("Grass.p0.28.asm", "vs_twin_grass_objectmatrix_cb2_o1zw", "vs_diff_generic"),
    "Grass_FORWARD_PS.hlsl": (None, None, "ps_diff"),
}


def stage_of(path):
    """同时接受 Grass_FORWARD_VS.hlsl 与 Grass_FORWARD_VS_Instanced.hlsl 两种命名。"""
    m = re.search(r"_(vs|ps|cs)(?:_|\.hlsl$)", os.path.basename(path).lower())
    return {"vs": "vert", "ps": "frag", "cs": "comp"}[m.group(1)] if m else None


def compile_one(path, stage):
    cmd = [GLSLANG, "-D", "-S", stage, "-e", "main", "-V", "--hlsl-iomap", path, "-o", os.devnull]
    p = subprocess.run(cmd, capture_output=True, text=True)
    return p.returncode == 0, (p.stdout + p.stderr).strip()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cases", type=int, default=1000)
    ap.add_argument("--out", default=os.path.join(HERE, "..", "Audit", "shader_bench.json"))
    a = ap.parse_args()

    rows = []
    for f in sorted(glob.glob(os.path.join(RECON, "*.hlsl"))):
        base = os.path.basename(f)
        stage = stage_of(f)
        row = {"shader": base, "stage": stage}
        if stage is None:
            row["L1"] = {"level": "skipped", "detail": "文件名未带 _vs/_ps/_cs 后缀，stage 无法判定"}
            rows.append(row)
            continue

        ok, out = compile_one(f, stage)
        row["L1"] = {"level": "pass" if ok else "fail", "detail": out.splitlines()[0] if out else ""}

        spec = VARIANT_MAP.get(base)
        if spec is None:
            row["L2"] = {"level": "not-run", "detail": "未在 VARIANT_MAP 绑定 asm/孪生"}
        else:
            asm, twin, diff = spec
            if diff == "ps_diff":
                cmd = [sys.executable, os.path.join(TOOLS, "ps_diff.py"), str(a.cases)]
            else:
                cmd = [sys.executable, os.path.join(TOOLS, "vs_diff_generic.py"),
                       os.path.join("Evidence", "disasm", "Grass", asm), twin, str(a.cases)]
            p = subprocess.run(cmd, capture_output=True, text=True, cwd=ROOT)
            tail = p.stdout.strip().splitlines()[-1] if p.stdout.strip() else p.stderr.strip()
            row["L2"] = {"level": "pass" if p.returncode == 0 else "fail", "detail": tail}
            row["asm"] = asm

        row["L3"] = {"level": "not-run", "detail": "需 manifest 用例且未被 cb3/cb4 阻塞"}
        rows.append(row)

    l1 = sum(1 for r in rows if r["L1"]["level"] == "pass")
    l2 = sum(1 for r in rows if r.get("L2", {}).get("level") == "pass")
    rep = {"shaders": len(rows), "L1_pass": l1, "L2_pass": l2, "rows": rows}
    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    json.dump(rep, open(a.out, "w", encoding="utf-8"), ensure_ascii=False, indent=2)

    for r in rows:
        print("%-32s L1=%-6s L2=%-8s L3=%s" % (r["shader"], r["L1"]["level"],
                                                r.get("L2", {}).get("level", "-"),
                                                r.get("L3", {}).get("level", "-")))
    print(f"[bench] shaders={len(rows)} L1_pass={l1} L2_pass={l2} -> {a.out}")
    return 0 if l1 == len(rows) and l2 == len(rows) else 1


if __name__ == "__main__":
    raise SystemExit(main())
