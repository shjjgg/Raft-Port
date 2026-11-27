"""Grass PS 交叉验证：原指令流（dxbcvm） vs HLSL 转写孪生（ps_twin_grass）。

两者是两条独立路径：VM 机械执行反汇编出的 181 条指令；twin 照 HLSL 文件逐句转写。
在同一批随机输入上输出必须一致，否则说明 HLSL 里有 mask / swizzle / 运算次序抄错。

用法：python3 _tools/ps_diff.py [cases]
"""

import sys
import numpy as np

sys.path.insert(0, "_tools")
from dxbcvm import VM
from ps_twin_grass import run as twin_run

ASM = "Evidence/disasm/Grass/Grass.p0.16.ps.asm"


def make_case(rng, use_zone, do_xform):
    tex = {i: rng.random((16, 16, 4)) for i in range(4)}
    cb0 = rng.random((8, 4))
    cb0[6] = rng.random(4)                      # _Tint
    cb0[7][0] = rng.random() * 1.0              # _Cutoff
    cb1 = rng.random((5, 4))
    cb2 = rng.random((47, 4))
    cb3 = rng.random((8, 4))
    cb4 = rng.random((7, 4))
    cb4[0][0] = 1.0 if use_zone else 0.0
    cb4[0][1] = 1.0 if do_xform else 0.0
    cb4[0][2] = rng.random()
    cb4[5][:3] = rng.uniform(0.1, 2.0, 3)
    cb3[2][3] = rng.uniform(-0.5, 2.0)
    cb3[6][3] = rng.uniform(-0.5, 2.0)
    cb3[1][3] = rng.uniform(0.0, 1.0)
    cb3[3][3] = rng.uniform(0.0, 1.0)
    cb3[7][3] = rng.uniform(0.0, 1.0)
    cb3[3][1] = rng.uniform(-2.0, 2.0)
    cb3[7][1] = rng.uniform(-2.0, 2.0)
    cb3[3][0] = rng.uniform(0.0, 1.0)
    cb3[7][0] = rng.uniform(0.0, 1.0)

    n = rng.normal(size=3)
    n /= np.linalg.norm(n)
    inp = {
        "v1": [rng.random(), rng.random(), 0, 0],
        "v2": [n[0], n[1], n[2], 0],
        "v3": rng.uniform(-5, 5, 3).tolist() + [0],
        "v4": rng.uniform(0.0, 0.8, 3).tolist() + [0],
    }
    return inp, {0: cb0, 1: cb1, 2: cb2, 3: cb3, 4: cb4}, tex


def main(cases=2000):
    vm = VM.from_asm(ASM)
    rng = np.random.default_rng(1234)
    worst = 0.0
    worst_case = None
    disc_mismatch = 0
    for i in range(cases):
        mode = i % 4
        use_zone, do_xform = (mode & 1) != 0, (mode & 2) != 0
        inp, cb, tex = make_case(rng, use_zone, do_xform)
        a, da = vm.run(inputs=inp, cbuffers=cb, textures=tex)
        b, db = twin_run(inp, cb, tex)
        if da != db:
            disc_mismatch += 1
        d = float(np.max(np.abs(np.nan_to_num(a) - np.nan_to_num(b))))
        if d > worst:
            worst, worst_case = d, (i, mode, a.copy(), b.copy())
        if d > 1e-9:
            print(f"[DIFF] case={i} mode={mode} maxabs={d:.3e}\n  asm ={a}\n  twin={b}")
            if i > 20:
                break
    print(f"cases={cases} worst_maxabs={worst:.3e} discard_mismatch={disc_mismatch}")
    if worst_case:
        print("worst case:", worst_case[0], "mode", worst_case[1])
        print("  asm ", worst_case[2])
        print("  twin", worst_case[3])
    return 0 if worst < 1e-9 else 1


if __name__ == "__main__":
    sys.exit(main(int(sys.argv[1]) if len(sys.argv) > 1 else 2000))
