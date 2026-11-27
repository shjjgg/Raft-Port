"""Grass_FORWARD_VS_Instanced.hlsl 的数值孪生（照 HLSL 逐句转写）。

与 p0.0 孪生的区别：O2W/法线来自 cb5 的每实例数组（步长 8 行），VP 来自 cb3[17..20]，
输出多一个 o6（实例ID 带出）。索引按整数位模式计算，与 asm 的 iadd/ishl 对齐。
"""

import numpy as np

from dxbcvm import sample_bilinear


def run(inp, cb, tex, snap=None):
    v0 = np.asarray(list(inp["v0"]) + [0, 0, 0, 0], dtype=np.float64)[:4]
    v2 = np.asarray(list(inp["v2"]) + [0, 0, 0], dtype=np.float64)[:4]
    v3 = np.asarray(list(inp["v3"]) + [0, 0], dtype=np.float64)[:4]
    v7 = np.asarray(list(inp["v7"]) + [0], dtype=np.float64)[:4]
    v8 = np.asarray(list(inp["v8"]) + [0], dtype=np.float64)[:4]
    cb0, cb1, cb2, cb3, cb4, cb5 = (cb[i] for i in range(6))

    # [21] r0.y = 0 ; [22] 时间
    r0 = np.zeros(4)
    r0[1] = 0.0
    r0[3] = cb0[4][1] * cb1[0][1]

    # [23]/[24] 索引（整数位模式）
    idx = (int(round(float(v8[0]))) + int(round(float(cb4[0][0]))) ) << 3

    r1 = np.zeros(4)
    r2 = np.zeros(4)

    # [25..28] 世界 x/z
    r1[1] = v0[1] * cb5[idx + 1][0]
    r1[2] = v0[1] * cb5[idx + 1][2]
    r1[1] = cb5[idx + 0][0] * v0[0] + r1[1]
    r1[2] = cb5[idx + 0][2] * v0[0] + r1[2]
    r1[1] = cb5[idx + 2][0] * v0[2] + r1[1]
    r1[2] = cb5[idx + 2][2] * v0[2] + r1[2]
    r1[1] = cb5[idx + 3][0] * v0[3] + r1[1]
    r1[2] = cb5[idx + 3][2] * v0[3] + r1[2]

    # [29..31]
    r2[0] = r1[1] * cb0[4][0]
    r2[1] = r1[2] * cb0[4][0]
    r1[1] = r1[1] * cb0[4][0] + r0[3]
    r1[2] = r1[2] * cb0[4][0] + r0[3]
    r2[0] = r0[3] * 1.2 + r2[0]
    r2[1] = r0[3] * 1.2 + r2[1]

    # [32] 采样（r2.xy）
    r2 = sample_bilinear(tex[0], (r2[0], r2[1])).copy()
    # [33]
    r0[2] = r2[0]
    # [34] 采样（r1.yz）
    r2 = sample_bilinear(tex[0], (r1[1], r1[2])).copy()
    # [35]
    r0[0] = r2[0]

    # [36..37] 顶点色与位移
    d = r0[:3] * v7[0]
    p = d * cb0[4][2] + v0[:3]

    # [38..41] O2W(每实例)
    r2 = p[1] * cb5[idx + 1]
    r2 = cb5[idx + 0] * p[0] + r2
    r0 = cb5[idx + 2] * p[2] + r2
    r2 = r0 + cb5[idx + 3]

    # [42] o3
    o3 = cb5[idx + 3][:3] * v0[3] + r0[:3]

    # [43..46] VP(cb3[17..20])
    o0 = r2[1] * cb3[18] + cb3[17] * r2[0]
    o0 = r2[2] * cb3[19] + o0
    o0 = r2[3] * cb3[20] + o0

    # [47] uv
    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2], v3[1] * cb0[8][1] + cb0[8][3]])

    # [48..53] 法线（每实例）
    n = np.array([np.dot(v2[:3], cb5[idx + 4][:3]),
                  np.dot(v2[:3], cb5[idx + 5][:3]),
                  np.dot(v2[:3], cb5[idx + 6][:3])])
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    o2 = n.copy()

    # [55..61] 球谐
    w = n[0] * n[0] - n[1] * n[1]
    shb = np.array([n[1] * n[0], n[2] * n[1], n[2] * n[2], n[0] * n[2]])
    o4 = np.array([np.dot(cb2[42], shb),
                   np.dot(cb2[43], shb),
                   np.dot(cb2[44], shb)]) + cb2[45][:3] * w

    o5 = np.zeros(4)
    o6 = np.array([float(v8[0]), 0.0, 0.0, 0.0])

    if snap is not None:
        snap.update({"idx": idx, "r0": r0.copy(), "r2": r2.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4, "o5": o5, "o6": o6}
