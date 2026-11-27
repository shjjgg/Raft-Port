"""Grass_FORWARD_VS_InstancedRebindFog.hlsl（对齐 Grass.p0.11.asm）的独立数值孪生。

要点（全部来自指令流）：
- cbuffer 重绑：O2W+法线在 cb4（<<3 索引），VP 在 cb2[17..20]，实例基址在 cb3[0].x。
- 球谐是**每实例** cb5，索引用未移位的实例号（rawIdx + 3..6），两实例行会重叠——原 shader 行为。
- [25] `imul null` 是死代码，不参与计算。
- 雾基底是 clip.w（[65] r0.xxwy 的第 3 分量），o5.y 的 y 已乘过雾密度。
"""

import numpy as np

from dxbcvm import sample_bilinear


def run(inp, cb, tex, snap=None):
    v0 = np.asarray(list(inp["v0"]) + [0, 0, 0, 0], dtype=np.float64)[:4]
    v2 = np.asarray(list(inp["v2"]) + [0, 0, 0], dtype=np.float64)[:4]
    v3 = np.asarray(list(inp["v3"]) + [0, 0], dtype=np.float64)[:4]
    v7 = np.asarray(list(inp["v7"]) + [0], dtype=np.float64)[:4]
    inst = int(round(inp.get("v8", [0.0])[0]))
    cb0, cb1, cb2, cb3, cb4, cb5 = (cb[i] for i in range(6))

    raw = inst + int(round(cb3[0][0]))         # 未移位实例号
    row = raw << 3                              # cb4 的行索引

    r0 = np.zeros(4)
    r1 = np.zeros(4)
    r2 = np.zeros(4)

    # [21][22]
    r0[1] = 0.0
    r0[3] = cb0[4][1] * cb1[0][1]
    r1[0] = float(raw)
    r1[1] = float(row)

    # [26..29] 世界 x/z（.x/.z 分量）
    y = v0[1] * cb4[row + 1][0]
    z = v0[1] * cb4[row + 1][2]
    y = cb4[row + 0][0] * v0[0] + y
    z = cb4[row + 0][2] * v0[0] + z
    y = cb4[row + 2][0] * v0[2] + y
    z = cb4[row + 2][2] * v0[2] + z
    y = cb4[row + 3][0] * v0[3] + y
    z = cb4[row + 3][2] * v0[3] + z
    r1[2] = y
    r1[3] = z

    # [30..32]
    r2[0] = y * cb0[4][0]
    r2[1] = z * cb0[4][0]
    r1[2] = y * cb0[4][0] + r0[3]
    r1[3] = z * cb0[4][0] + r0[3]
    r2[0] = r0[3] * 1.2 + r2[0]
    r2[1] = r0[3] * 1.2 + r2[1]

    # [33..36]
    s = sample_bilinear(tex[0], (r2[0], r2[1]))
    r0[2] = s[0]
    s = sample_bilinear(tex[0], (r1[2], r1[3]))
    r0[0] = s[0]

    # [37][38] 左结合：(r0 · v7) · windAmount + v0
    r0[:3] = r0[:3] * v7[0] * cb0[4][2] + v0[:3]

    # [39..42] 每实例 O2W
    w = r0[1] * cb4[row + 1]
    w = cb4[row + 0] * r0[0] + w
    w2 = cb4[row + 2] * r0[2] + w         # dest r0，源 r0.z 先读后写
    r0 = w2.copy()
    full = w2 + cb4[row + 3]
    o3 = np.array([cb4[row + 3][0] * v0[3] + r0[0],
                   cb4[row + 3][1] * v0[3] + r0[1],
                   cb4[row + 3][2] * v0[3] + r0[2]])

    # [44..47] VP 在 cb2[17..20]
    c = full[1] * cb2[18]
    c = cb2[17] * full[0] + c
    c = cb2[19] * full[2] + c
    clip = cb2[20] * full[3] + c
    o0 = clip.copy()

    # [48]
    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2], v3[1] * cb0[8][1] + cb0[8][3]])

    # [49..55]
    n = np.array([np.dot(v2[:3], cb4[row + 4][:3]),
                  np.dot(v2[:3], cb4[row + 5][:3]),
                  np.dot(v2[:3], cb4[row + 6][:3])])
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    r0[:3] = n
    o2 = n.copy()

    # [56..62] 每实例球谐（未移位索引）
    q = n[0] * n[0] - n[1] * n[1]
    shb = np.array([n[1] * n[0], n[2] * n[1], n[2] * n[2], n[0] * n[2]])
    o4 = np.array([np.dot(cb5[raw + 3], shb), np.dot(cb5[raw + 4], shb), np.dot(cb5[raw + 5], shb)])
    o4 = o4 + cb5[raw + 6][:3] * q

    # [64..67] 雾
    fy = clip[1] * cb1[5][0]
    o5 = np.array([clip[3] * 0.5 + clip[0] * 0.5,
                   clip[3] * 0.5 + fy * 0.5,
                   clip[2], clip[3]])
    o6 = np.array([float(inst)])

    if snap is not None:
        snap.update({"raw": raw, "row": row, "n": n.copy(), "clip": clip.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4, "o5": o5, "o6": o6}
