"""Grass_FORWARD_VS_ObjectMatrixInCB2NoO4.hlsl（对齐 Grass.p0.25）的独立数值孪生。

O2W+法线在 cb2[0..6]，**风在 cb0[4]**、ST 在 cb0[8]；没有 o4 的四行加权（o4 恒 0），没有 o5。
"""

import numpy as np

from dxbcvm import sample_bilinear


def run(inp, cb, tex, snap=None):
    v0 = np.asarray(list(inp["v0"]) + [0, 0, 0, 0], dtype=np.float64)[:4]
    v2 = np.asarray(list(inp["v2"]) + [0, 0, 0], dtype=np.float64)[:4]
    v3 = np.asarray(list(inp["v3"]) + [0, 0], dtype=np.float64)[:4]
    v7 = np.asarray(list(inp["v7"]) + [0], dtype=np.float64)[:4]
    cb0, cb1, cb2, cb3 = (cb[i] for i in range(4))

    r0 = np.zeros(4)
    r1 = np.zeros(4)
    r2 = np.zeros(4)

    # [17..20] 对象 x/z 投影
    r0[0] = v0[1] * cb2[1][0]
    r0[1] = v0[1] * cb2[1][2]
    r0[0] = cb2[0][0] * v0[0] + r0[0]
    r0[1] = cb2[0][2] * v0[0] + r0[1]
    r0[0] = cb2[2][0] * v0[2] + r0[0]
    r0[1] = cb2[2][2] * v0[2] + r0[1]
    r0[0] = cb2[3][0] * v0[3] + r0[0]
    r0[1] = cb2[3][2] * v0[3] + r0[1]

    # [21..24] 风相位（cb0[8]）
    # 风参数在 cb0[4]（不是 cb0[8]）
    r0[2] = r0[0] * cb0[4][0]
    r0[3] = r0[1] * cb0[4][0]
    t = cb0[4][1] * cb1[0][1]
    r0[2] = t * 1.2 + r0[2]
    r0[3] = t * 1.2 + r0[3]
    r0[0] = r0[0] * cb0[4][0] + t
    r0[1] = r0[1] * cb0[4][0] + t

    # [25..28]
    s1 = sample_bilinear(tex[0], (r0[0], r0[1]))
    s2 = sample_bilinear(tex[0], (r0[2], r0[3]))
    crop = np.array([s1[0], 0.0, s2[0], 0.0])

    # [29][30]
    r0[:3] = crop[:3] * v7[0] * cb0[4][2] + v0[:3]

    # [31..34]
    w = r0[1] * cb2[1]
    w = cb2[0] * r0[0] + w
    w2 = cb2[2] * r0[2] + w
    r0 = w2.copy()
    full = w2 + cb2[3]

    # [35..38]
    c = full[1] * cb3[18]
    c = cb3[17] * full[0] + c
    c = cb3[19] * full[2] + c
    o0 = cb3[20] * full[3] + c

    # [39] ST 在 cb0[12]
    # [39] ST 用 cb0[8]：乘 .x/.y，加 .z/.w
    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2], v3[1] * cb0[8][1] + cb0[8][3]])

    # [40..45] 法线（cb2[4..6]）
    n = np.array([np.dot(v2[:3], cb2[4][:3]),
                  np.dot(v2[:3], cb2[5][:3]),
                  np.dot(v2[:3], cb2[6][:3])])
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    o2 = n.copy()

    # [46] o3
    o3 = np.array([cb2[3][0] * v0[3] + r0[0],
                   cb2[3][1] * v0[3] + r0[1],
                   cb2[3][2] * v0[3] + r0[2]])

    # [46] mov o4.xyzw, 0
    o4 = np.zeros(4)

    if snap is not None:
        snap.update({"r0": r0.copy(), "n": n.copy(), "o4": o4.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4}
