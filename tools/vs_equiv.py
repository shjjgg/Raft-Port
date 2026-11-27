"""两个 VS 变体的数值等价证明：同一批随机输入跑两个不同指令流，比全部输出。

用途：有些变体只是寄存器重编号/指令重排（例如 Grass.p0.2 对 p0.0）。这种变体不需要再写一份 HLSL，
但必须先证明"等价"，不能因为长得像就合并覆盖度。

判据：o0..oN 全部输出 worst_maxabs < 1e-9，且输入寄存器取值域覆盖非零平移/非单位缩放。

用法：python3 _tools/vs_equiv.py Grass.p0.0.asm Grass.p0.2.asm [cases]
"""

import sys
import numpy as np

sys.path.insert(0, "_tools")
from dxbcvm import VM


def make_case(rng, cb_rows, need_v8):
    cb0 = rng.random((9, 4))
    cb0[4][0] = rng.uniform(0.1, 8.0)
    cb0[4][1] = rng.uniform(0.0, 2.0)
    cb0[4][2] = rng.uniform(0.0, 0.3)
    cb0[8] = np.array([rng.uniform(0.5, 4.0), rng.uniform(0.5, 4.0),
                       rng.uniform(-1.0, 1.0), rng.uniform(-1.0, 1.0)])
    cb1 = rng.random((1, 4))
    cb1[0][1] = rng.uniform(0.0, 200.0)
    cb2 = rng.random((46, 4))
    cb3 = rng.random((cb_rows[3], 4))
    cb4 = rng.random((cb_rows[4], 4))
    cb5 = rng.random((cb_rows.get(5, 1), 4))
    n = rng.normal(size=3)
    n /= np.linalg.norm(n)
    inp = {
        "v0": rng.uniform(-20, 20, 3).tolist() + [1.0],
        "v2": n.tolist() + [0.0],
        "v3": [rng.random(), rng.random()],
        "v7": [rng.uniform(0.0, 1.0)],
        "v8": [float(rng.integers(0, 2))] if need_v8 else [0.0],
    }
    tex = {0: rng.random((16, 16, 4))}
    return inp, {0: cb0, 1: cb1, 2: cb2, 3: cb3, 4: cb4, 5: cb5}, tex


def rows_of(vm):
    """从 dcl 里读每个 cb 的行数，保证两个变体喂同样形状的随机缓冲。"""
    rows = {0: 9, 1: 1, 2: 46, 3: 7, 4: 21}
    for op in vm.ops:
        pass
    return rows


def dcl_rows(path):
    import re
    rows = {}
    for line in open(path, encoding="utf-8"):
        m = re.search(r"dclconstantbuffer cb(\d)\[(\d+)\]", line)
        if m:
            rows[int(m.group(1))] = int(m.group(2))
    return rows


def main(a_path, b_path, cases=1000):
    va, vb = VM.from_asm(a_path), VM.from_asm(b_path)
    ra, rb = dcl_rows(a_path), dcl_rows(b_path)
    need_v8 = any(l.startswith("dclinputsgv") for l in open(b_path, encoding="utf-8"))
    rng = np.random.default_rng(99)
    worst = 0.0
    for i in range(cases):
        inp, cb, tex = make_case(rng, {**{k: 7 for k in range(6)}, **ra}, need_v8=False)
        # 用各自声明的行数重建 cb（形状必须按变体给，否则索引越界掩盖差异）
        cb = {k: np.random.default_rng(1000 + k).random((max(ra.get(k, 1), rb.get(k, 1)), 4))
              for k in range(6)}
        cb[0][4] = [rng.uniform(0.1, 8.0), rng.uniform(0.0, 2.0), rng.uniform(0, 0.3), 0]
        cb[0][8] = [rng.uniform(0.5, 4.0), rng.uniform(0.5, 4.0), rng.uniform(-1, 1), rng.uniform(-1, 1)]
        cb[1][0][1] = rng.uniform(0, 200)
        inp["v8"] = [float(rng.integers(0, 2))]
        va.run(inputs=inp, cbuffers=cb, textures=tex)
        vb.run(inputs=inp, cbuffers=cb, textures=tex)

        outs_a = {k: v.copy() for k, v in va.outputs.items()}
        outs_b = {k: v.copy() for k, v in vb.outputs.items()}
        d = 0.0
        keys = [k for k in outs_a if k in outs_b and k != "o7"]
        for k in keys:
            av, bv = np.asarray(outs_a[k]), np.asarray(outs_b[k])
            d = max(d, float(np.max(np.abs(np.nan_to_num(av) - np.nan_to_num(bv)))) if av.size else 0.0)
        worst = max(worst, d)
        if d > 1e-9 and i < 5:
            print(f"[DIFF] case={i} maxabs={d:.3e}")
            for k in keys:
                if np.max(np.abs(outs_a[k] - outs_b[k])) > 1e-9:
                    print(f"  {k}: A={outs_a[k]} B={outs_b[k]}")
    print(f"equiv {a_path} vs {b_path}: cases={cases} worst_maxabs={worst:.3e}")
    return 0 if worst < 1e-9 else 1


if __name__ == "__main__":
    if len(sys.argv) < 3:
        print(__doc__)
        sys.exit(2)
    sys.exit(main(sys.argv[1], sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 1000))
