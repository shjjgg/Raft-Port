"""Grass_FORWARD_VS_Fog.hlsl 的孪生：p0.0 数学 + 屏幕雾坐标块（[57..60]）。

与 p0.0 的关键差别：裁剪坐标落在 r0（asm [40] dest 是 r0、[41] mov o0），雾块读的是 r0 而不是局部中间量。
"""

import numpy as np

from dxbcvm import sample_bilinear


def run(inp, cb, tex, snap=None):
    v0 = np.asarray(list(inp["v0"]) + [0, 0, 0, 0], dtype=np.float64)[:4]
    v2 = np.asarray(list(inp["v2"]) + [0, 0, 0], dtype=np.float64)[:4]
    v3 = np.asarray(list(inp["v3"]) + [0, 0], dtype=np.float64)[:4]
    v7 = np.asarray(list(inp["v7"]) + [0], dtype=np.float64)[:4]
    cb0, cb1, cb2, cb3, cb4 = (cb[i] for i in range(5))

    r0 = np.zeros(4)
    r1 = np.zeros(4)

    r0[0] = v0[1] * cb3[1][0]
    r0[1] = v0[1] * cb3[1][2]
    r0[0] = cb3[0][0] * v0[0] + r0[0]
    r0[1] = cb3[0][2] * v0[0] + r0[1]
    r0[0] = cb3[2][0] * v0[2] + r0[0]
    r0[1] = cb3[2][2] * v0[2] + r0[1]
    r0[0] = cb3[3][0] * v0[3] + r0[0]
    r0[1] = cb3[3][2] * v0[3] + r0[1]

    r0[2] = r0[0] * cb0[4][0]
    r0[3] = r0[1] * cb0[4][0]
    r1[0] = cb0[4][1] * cb1[0][1]
    r0[2] = r1[0] * 1.2 + r0[2]
    r0[3] = r1[0] * 1.2 + r0[3]
    r0[0] = r0[0] * cb0[4][0] + r1[0]
    r0[1] = r0[1] * cb0[4][0] + r1[0]

    r1 = sample_bilinear(tex[0], (r0[0], r0[1])).copy()
    r0b = sample_bilinear(tex[0], (r0[2], r0[3])).copy()
    r1[2] = r0b[0]
    r1[1] = 0.0

    d = r1[:3] * v7[0]
    p = d * cb0[4][2] + v0[:3]

    r1 = p[1] * cb3[1] + p[0] * cb3[0]
    r0 = p[2] * cb3[2] + r1
    r1 = r0 + cb3[3]
    o3 = cb3[3][:3] * v0[3] + r0[:3]

    # [37..41] 裁剪坐标落在 r0，再 mov 到 o0
    r0 = r1[1] * cb4[18] + cb4[17] * r1[0]
    r0 = r1[2] * cb4[19] + r0
    r0 = r1[3] * cb4[20] + r0
    o0 = r0.copy()

    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2], v3[1] * cb0[8][1] + cb0[8][3]])

    n = np.array([np.dot(v2[:3], cb3[4][:3]),
                  np.dot(v2[:3], cb3[5][:3]),
                  np.dot(v2[:3], cb3[6][:3])])
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    o2 = n.copy()

    w = n[0] * n[0] - n[1] * n[1]
    shb = np.array([n[1] * n[0], n[2] * n[1], n[2] * n[2], n[0] * n[2]])
    o4 = np.array([np.dot(cb2[42], shb),
                   np.dot(cb2[43], shb),
                   np.dot(cb2[44], shb)]) + cb2[45][:3] * w

    # [57..60] 雾：r0 已经是裁剪坐标
    r0[1] = r0[1] * cb1[5][0]
    r1x = r0[0] * 0.5
    r1z = r0[3] * 0.5
    r1w = r0[1] * 0.5
    o5 = np.array([r1z + r1x, r1z + r1w, r0[2], r0[3]])

    if snap is not None:
        snap.update({"clip": r0.copy(), "r1": r1.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4, "o5": o5}
