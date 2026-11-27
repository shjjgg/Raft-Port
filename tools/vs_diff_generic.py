"""通用 VS 变体比对：任意 asm + 任意孪生模块，自动按 dcl 的行数构造随机 cbuffer。

用法：python3 _tools/vs_diff_generic.py <asm> <twin_module> [cases]
"""

import importlib
import re
import sys
import os
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dxbcvm import VM


def dcl_rows(path):
    """返回 (每 cbuffer 行数, 是否实例化, 实例基址所在 cbuffer 行)。

    基址行必须从汇编里认，不能写死成 cb4[0]：p0.8 的基址在 cb4[0].x，p0.9 却搬到 cb3[0].x，
    写死会让另一族变体的实例索引越界（本轮就是这么炸出 IndexError 的）。
    """
    rows = {0: 9, 1: 1, 2: 46, 3: 7, 4: 21}
    sgv = False
    base = None
    for line in open(path, encoding="utf-8"):
        m = re.search(r"dclconstantbuffer cb(\d)\[(\d+)\]", line)
        if m:
            rows[int(m.group(1))] = int(m.group(2))
        if "dclinputsgv" in line:
            sgv = True
        m = re.search(r"iadd r\d+\.\w+, v8\.x, cb(\d)\[(\d+)\]\.x", line)
        if m:
            base = (int(m.group(1)), int(m.group(2)))
    return rows, sgv, base


def main(asm, twin_name, cases=1000):
    twin = importlib.import_module(twin_name).run
    vm = VM.from_asm(asm)
    rows, sgv, base = dcl_rows(asm)
    import zlib
    rng = np.random.default_rng(zlib.crc32(os.path.basename(asm).encode()))  # 可复现：不用 hash()（受 PYTHONHASHSEED 影响）

    worst = 0.0
    for i in range(cases):
        cb = {k: rng.random((max(n, 1), 4)) for k, n in rows.items()}
        if 0 in cb:
            cb[0][4] = [rng.uniform(0.1, 8.0), rng.uniform(0.0, 2.0), rng.uniform(0.0, 0.3), 0]
            cb[0][8] = [rng.uniform(0.5, 4.0), rng.uniform(0.5, 4.0), rng.uniform(-1, 1), rng.uniform(-1, 1)]
        if 1 in cb:
            cb[1][0][1] = rng.uniform(0.0, 200.0)
            if cb[1].shape[0] > 5:
                cb[1][5][0] = rng.uniform(0.0, 1.0)
        if base is not None and base[0] in cb:
            cb[base[0]][base[1]][0] = 0.0   # 实例基址固定 0（位置来自 asm 的 iadd，不是写死的 cb4）

        n = rng.normal(size=3)
        n /= np.linalg.norm(n)
        inp = {
            "v0": rng.uniform(-20, 20, 3).tolist() + [1.0],
            "v2": n.tolist() + [0.0],
            "v3": [rng.random(), rng.random()],
            "v7": [rng.uniform(0.0, 1.0)],
            "v8": [float(i % 2)] if sgv else [0.0],
        }
        tex = {0: rng.random((16, 16, 4))}

        vm.run(inputs=inp, cbuffers=cb, textures=tex)
        a = {k: v.copy() for k, v in vm.outputs.items()}
        b = twin(inp, cb, tex)

        d = 0.0
        for k in b:
            if k not in a:
                continue
            av, bv = np.asarray(a[k]), np.asarray(b[k])
            m = min(len(av), len(bv))
            d = max(d, float(np.max(np.abs(np.nan_to_num(av[:m]) - np.nan_to_num(bv[:m]))) if m else 0.0))
        if d > 1e-9 and i < 8:
            print(f"[DIFF] case={i} maxabs={d:.3e}")
            for k in b:
                if k in a and np.max(np.abs(np.asarray(a[k])[:len(b[k])] - np.asarray(b[k]))) > 1e-9:
                    print(f"  {k} asm={np.asarray(a[k])} twin={np.asarray(b[k])}")
        worst = max(worst, d)

    print(f"{asm} vs {twin_name}: cases={cases} worst_maxabs={worst:.3e}")
    return 0 if worst < 1e-9 else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 1000))
