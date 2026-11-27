"""Grass VS 交叉验证：指令流（dxbcvm） vs HLSL 孪生（vs_twin_grass）。

覆盖：随机顶点位置/法线/uv/顶点色、随机 _WindTiling/_TimeScale/_WindAmount、
随机 O2W(cb3[0..3]) 与法线矩阵(cb3[4..6])、随机 VP(cb4[17..20])、随机球谐(cb2[42..45])。

不覆盖（显式声明，不算通过）：纹理 LOD 语义（两边都按 mip0 采样，见【待验证】）、
线性/透视插值与光栅化。

用法：python3 _tools/vs_diff_grass.py [cases]
"""

import sys
import numpy as np

sys.path.insert(0, "_tools")
from dxbcvm import VM
from vs_twin_grass import run as twin_run

ASM = "Evidence/disasm/Grass/Grass.p0.0.asm"
OUTS = ("o0", "o1", "o2", "o3", "o4", "o5")


def make_case(rng):
    cb0 = rng.random((9, 4))
    cb1 = rng.random((1, 4))
    cb1[0][1] = rng.uniform(0.0, 200.0)                 # _Time.y
    cb2 = rng.random((46, 4))
    cb3 = rng.random((7, 4))
    cb4 = rng.random((21, 4))
    cb0[4][0] = rng.uniform(0.1, 8.0)                   # _WindTiling
    cb0[4][1] = rng.uniform(0.0, 2.0)                   # _TimeScale
    cb0[4][2] = rng.uniform(0.0, 0.3)                   # _WindAmount
    cb0[8] = np.array([rng.uniform(0.5, 4.0), rng.uniform(0.5, 4.0),
                       rng.uniform(-1.0, 1.0), rng.uniform(-1.0, 1.0)])

    n = rng.normal(size=3)
    n /= np.linalg.norm(n)
    inp = {
        "v0": rng.uniform(-20, 20, 3).tolist() + [1.0],
        "v2": n.tolist() + [0.0],
        "v3": [rng.random(), rng.random()],
        "v7": [rng.uniform(0.0, 1.0)],
    }
    tex = {0: rng.random((16, 16, 4))}
    return inp, {0: cb0, 1: cb1, 2: cb2, 3: cb3, 4: cb4}, tex


def main(cases=1000):
    vm = VM.from_asm(ASM)
    rng = np.random.default_rng(2024)
    worst, worst_case = 0.0, None
    for i in range(cases):
        inp, cb, tex = make_case(rng)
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
