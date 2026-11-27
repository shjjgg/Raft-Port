"""Grass 实例化 VS 交叉验证：asm(dxbcvm) vs HLSL 孪生。

覆盖：实例 ID 0/1、cb4[0].x=0、cb5 15 行全随机（含 O2W 与法线行）、cb3 21 行（VP 在 17..20）。
不覆盖：cb4[0].x 非零（会索引到 cb5 之外，需真实实例基址语义）；LOD；插值。

用法：python3 _tools/vs_diff_grass_inst.py [cases]
"""

import sys
import numpy as np

sys.path.insert(0, "_tools")
from dxbcvm import VM
from vs_twin_grass_instanced import run as twin_run

ASM = "Evidence/disasm/Grass/Grass.p0.8.asm"
OUTS = ("o0", "o1", "o2", "o3", "o4", "o5", "o6")


def make_case(rng, inst):
    cb0 = rng.random((9, 4))
    cb0[4][0] = rng.uniform(0.1, 8.0)
    cb0[4][1] = rng.uniform(0.0, 2.0)
    cb0[4][2] = rng.uniform(0.0, 0.3)
    cb0[8] = np.array([rng.uniform(0.5, 4.0), rng.uniform(0.5, 4.0),
                       rng.uniform(-1.0, 1.0), rng.uniform(-1.0, 1.0)])
    cb1 = rng.random((1, 4))
    cb1[0][1] = rng.uniform(0.0, 200.0)
    cb2 = rng.random((46, 4))
    cb3 = rng.random((21, 4))
    cb4 = np.zeros((1, 4))          # 基址固定 0：非零会越出 cb5 的 15 行
    cb5 = rng.random((15, 4))

    n = rng.normal(size=3)
    n /= np.linalg.norm(n)
    inp = {
        "v0": rng.uniform(-20, 20, 3).tolist() + [1.0],
        "v2": n.tolist() + [0.0],
        "v3": [rng.random(), rng.random()],
        "v7": [rng.uniform(0.0, 1.0)],
        "v8": [float(inst)],
    }
    tex = {0: rng.random((16, 16, 4))}
    return inp, {0: cb0, 1: cb1, 2: cb2, 3: cb3, 4: cb4, 5: cb5}, tex


def main(cases=1000):
    vm = VM.from_asm(ASM)
    rng = np.random.default_rng(7)
    worst, worst_case = 0.0, None
    for i in range(cases):
        inp, cb, tex = make_case(rng, i % 2)
        vm.run(inputs=inp, cbuffers=cb, textures=tex)
        a = {k: v.copy() for k, v in vm.outputs.items()}
        b = twin_run(inp, cb, tex)
        d = 0.0
        for k in OUTS:
            av, bv = np.asarray(a[k]), np.asarray(b[k])
            n = min(len(av), len(bv))
            d = max(d, float(np.max(np.abs(np.nan_to_num(av[:n]) - np.nan_to_num(bv[:n])))) if n else 0.0)
        if d > worst:
            worst, worst_case = d, (i, a, b)
        if d > 1e-9:
            print(f"[DIFF] case={i} maxabs={d:.3e}")
            for k in OUTS:
                print(f"  {k} asm={np.asarray(a[k])} twin={np.asarray(b[k])}")
            if i > 20:
                break
    print(f"cases={cases} worst_maxabs={worst:.3e}")
    if worst_case and worst > 1e-9:
        print("worst case:", worst_case[0])
    return 0 if worst < 1e-9 else 1


if __name__ == "__main__":
    sys.exit(main(int(sys.argv[1]) if len(sys.argv) > 1 else 1000))
