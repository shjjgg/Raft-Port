"""Grass VS 变体覆盖矩阵：把 29 个 VS 变体按"指令主体"归并，标出各自需要什么能力，
以及当前 Reconstructed/ 里哪份 HLSL 能覆盖它。

动机：p0.0 重建完成不等于"Grass VS 完成"。p0.0 与 p0.1 是同一份代码，
其余 27 个变体在实例化、常量布局、输出槽位上各不相同。不列这张表就会误报覆盖度。

用法：python3 _tools/vs_variant_matrix.py [--shader Grass] [--out ../Inventory/grass_vs_variants.json]
"""

import argparse
import collections
import glob
import hashlib
import json
import os
import re

DISASM = "Evidence/disasm"


def instrs(path):
    out = []
    for line in open(path, encoding="utf-8"):
        m = re.match(r"\s*(\d+)\s+(.*)$", line)
        if not m:
            continue
        out.append(re.sub(r"\s+", " ", m.group(2).split(";")[0].strip()))
    return out


def features(body):
    """按实际出现过的指令/寄存器判定变体需要什么能力。判据是字符串，不是猜测。"""
    f = set()
    text = "\n".join(body)
    if "dcloutputsiv" in text or any(i.startswith("iadd") for i in body) or "v8." in text:
        f.add("instancing")          # v8 = 实例 ID，ishl/imul 是 2 的幂展开
    if "cb5[" in text:
        f.add("per_instance_cb5")
    if any(re.search(r"mul r\d+\.\w+, v0\.yyyy, cb2\[1\]", i) for i in body):
        f.add("object_matrix_in_cb2")      # p0.24 类：对象矩阵整段搬到 cb2[0..3]
    if any(re.search(r"add r\d+\.\w+, -r0\.\w+, cb2\[[3-5]\]", i) for i in body):
        f.add("extra_light_cb2_row3_10")   # p0.4 类：额外一盏灯，用 cb2[3..5] 算点到点距离
    if any("cb2[6]" in i for i in body) and any("div r" in i for i in body):
        f.add("atten_1_over_1_plus_kd2")   # 衰减式 1/(1+cb2[6]*d²)，[61]/[62]
    if any("cb0[8].xxxx" in i for i in body):
        f.add("wind_tiling_in_cb0_row8")
    if any(i.startswith("mov o4.xyzw") for i in body) or any(i.startswith("mad o5.xyz") for i in body):
        f.add("sh_slot_swapped")
    if "cb1[5].x" in text:
        f.add("fog_block")                 # [57..60] 屏幕雾，吃 cb1[5].x 与裁剪坐标
    if "cb4[0].x" in text:
        f.add("reads_cb4_row0")
    return sorted(f)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--shader", default="Grass")
    ap.add_argument("--out", default="../Inventory/grass_vs_variants.json")
    a = ap.parse_args()

    files = [f for f in glob.glob(os.path.join(DISASM, a.shader, "*.asm"))
             if re.search(r"p0\.\d+\.asm$", f)]
    files.sort(key=lambda p: int(re.search(r"p0\.(\d+)\.asm", p).group(1)))

    vs = [(f, instrs(f)) for f in files]
    vs = [(f, i) for f, i in vs if any(x.startswith("dcloutputsiv") for x in i)]

    groups = collections.defaultdict(list)
    for f, ins in vs:
        body = tuple(i for i in ins if not i.startswith("dcl"))
        groups[hashlib.sha1("\n".join(body).encode()).hexdigest()[:8]].append((f, ins, body))

    recon = sorted(os.path.basename(p) for p in glob.glob("AndroidPort/Assets/Shaders/Reconstructed/*_VS.hlsl"))
    # 已重建的变体 -> 对应 HLSL 文件（覆盖关系必须逐变体核对，不能看"有 HLSL"就算覆盖）
    covered = {
        "Grass.p0.0.asm": "Grass_FORWARD_VS.hlsl",
        "Grass.p0.8.asm": "Grass_FORWARD_VS_Instanced.hlsl",
        "Grass.p0.34.asm": "Grass_FORWARD_VS_SHInT5.hlsl",
        "Grass.p0.2.asm": "Grass_FORWARD_VS_Fog.hlsl",
        "Grass.p0.4.asm": "Grass_FORWARD_VS_ExtraLight.hlsl",
        "Grass.p0.6.asm": "Grass_FORWARD_VS_ExtraLightFog.hlsl",
        "Grass.p0.10.asm": "Grass_FORWARD_VS_InstancedFog.hlsl",
        "Grass.p0.9.asm": "Grass_FORWARD_VS_InstancedRebind.hlsl",
        "Grass.p0.11.asm": "Grass_FORWARD_VS_InstancedRebindFog.hlsl",
        "Grass.p0.38.asm": "Grass_FORWARD_VS_InstancedShSwap.hlsl",
        "Grass.p0.40.asm": "Grass_FORWARD_VS_InstancedShSwap.hlsl",
        "Grass.p0.39.asm": "Grass_FORWARD_VS_InstancedRebindShSwap.hlsl",
        "Grass.p0.41.asm": "Grass_FORWARD_VS_InstancedRebindShSwap.hlsl",
        "Grass.p0.24.asm": "Grass_FORWARD_VS_ObjectMatrixInCB2.hlsl",
        "Grass.p0.27.asm": "Grass_FORWARD_VS_ObjectMatrixInCB2.hlsl",
        "Grass.p0.25.asm": "Grass_FORWARD_VS_ObjectMatrixInCB2NoO4.hlsl",
        "Grass.p0.26.asm": "Grass_FORWARD_VS_ObjectMatrixInCB2O4W.hlsl",
        "Grass.p0.28.asm": "Grass_FORWARD_VS_ObjectMatrixInCB2O1ZW.hlsl",
        "Grass.p0.12.asm": "Grass_FORWARD_VS_InstancedExtraLight.hlsl",
        "Grass.p0.13.asm": "Grass_FORWARD_VS_InstancedExtraLightPerInstSH.hlsl",
        "Grass.p0.14.asm": "Grass_FORWARD_VS_InstancedExtraLightFog.hlsl",
        "Grass.p0.15.asm": "Grass_FORWARD_VS_InstancedExtraLightPerInstSHFog.hlsl",
    }
    def body_hash(f):
        b = tuple(i for i in instrs(os.path.join(DISASM, a.shader, f)) if not i.startswith("dcl"))
        return hashlib.sha1("\n".join(b).encode()).hexdigest()[:8]
    covered_hashes = {body_hash(f): h for f, h in covered.items()}

    rows = []
    for h, items in sorted(groups.items(), key=lambda kv: int(re.search(r"p0\.(\d+)\.asm", kv[1][0][0]).group(1))):
        body = items[0][2]
        rows.append({
            "body": h,
            "variants": [x[0].split("/")[-1] for x in items],
            "variant_count": len(items),
            "instr_count": len(body),
            "features": features(body),
            "reconstructed": covered_hashes.get(h, ""),
        })

    covered = sum(r["variant_count"] for r in rows if r["reconstructed"])
    rep = {
        "shader": a.shader,
        "vs_variants": len(vs),
        "distinct_bodies": len(groups),
        "covered_by": recon,
        "covered_hlsl": covered,
        "covered_variants": covered,
        "coverage": f"{covered}/{len(vs)}",
        "rows": rows,
    }
    out = a.out if os.path.isabs(a.out) else os.path.join(os.path.dirname(__file__), a.out)
    os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
    json.dump(rep, open(out, "w", encoding="utf-8"), ensure_ascii=False, indent=2)

    print(f"[{a.shader} VS] 变体 {len(vs)} 个，归并为 {len(groups)} 类指令主体；"
          f"现有重建覆盖 {covered}/{len(vs)}")
    for r in rows:
        mark = "✔" if r["reconstructed"] else " "
        print(f" {mark} {r['body']} n={r['variant_count']:<2} instr={r['instr_count']:<3} "
              f"{','.join(r['features']) or 'base'}"
              + (f"  <- {r['reconstructed']}" if r["reconstructed"] else ""))
        print(f"     {', '.join(r['variants'])}")
    print(f"-> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
