"""Grass_FORWARD_VS_InstancedFog.hlsl（对齐 Grass.p0.10.asm）的独立数值孪生。

与 dxbcvm 机械执行原指令流互相印证。要点：
- 每实例矩阵栈在 cb5，索引 idx = (instID + cb4[0].x) << 3（整数位模式）。
- 裁剪坐标必须留在 r0 供雾块使用，不能像 p0.8 那样直接写 o0。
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

    idx = (inst + int(round(cb4[0][0]))) << 3

    r0 = np.zeros(4)
    r1 = np.zeros(4)
    r2 = np.zeros(4)

    # [21][22]
    r0[1] = 0.0
    r0[3] = cb0[4][1] * cb1[0][1]
    r1[0] = float(idx)

    # [25..28] 世界 x/z
    y = v0[1] * cb5[idx + 1][0]
    z = v0[1] * cb5[idx + 1][2]
    y = cb5[idx + 0][0] * v0[0] + y
    z = cb5[idx + 0][2] * v0[0] + z
    y = cb5[idx + 2][0] * v0[2] + y
    z = cb5[idx + 2][2] * v0[2] + z
    y = cb5[idx + 3][0] * v0[3] + y
    z = cb5[idx + 3][2] * v0[3] + z
    r1[1] = y
    r1[2] = z

    # [29..31]
    r2[0] = y * cb0[4][0]
    r2[1] = z * cb0[4][0]
    r1[1] = y * cb0[4][0] + r0[3]
    r1[2] = z * cb0[4][0] + r0[3]
    r2[0] = r0[3] * 1.2 + r2[0]
    r2[1] = r0[3] * 1.2 + r2[1]

    # [32..35]
    s = sample_bilinear(tex[0], (r2[0], r2[1]))
    r0[2] = s[0]
    s = sample_bilinear(tex[0], (r1[1], r1[2]))
    r0[0] = s[0]

    # [36][37]
    # 严格按 asm 左结合顺序：(r0 · v7) · windAmount + v0
    r0[:3] = r0[:3] * v7[0] * cb0[4][2] + v0[:3]

    # [38..41]
    w = r0[1] * cb5[idx + 1]
    w = cb5[idx + 0] * r0[0] + w
    w2 = cb5[idx + 2] * r0[2] + w
    r0 = w2.copy()
    full = w2 + cb5[idx + 3]
    o3 = np.array([cb5[idx + 3][0] * v0[3] + r0[0],
                   cb5[idx + 3][1] * v0[3] + r0[1],
                   cb5[idx + 3][2] * v0[3] + r0[2]])

    # [43..46] VP（cb3 17..20）
    c = full[1] * cb3[18]
    c = cb3[17] * full[0] + c
    c = cb3[19] * full[2] + c
    clip = cb3[20] * full[3] + c
    o0 = clip.copy()

    # [48]
    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2], v3[1] * cb0[8][1] + cb0[8][3]])

    # [49..55] 法线
    n = np.array([np.dot(v2[:3], cb5[idx + 4][:3]),
                  np.dot(v2[:3], cb5[idx + 5][:3]),
                  np.dot(v2[:3], cb5[idx + 6][:3])])
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    r1[:3] = n
    o2 = n.copy()

    # [56..62] 球谐
    q = n[0] * n[0] - n[1] * n[1]
    shb = np.array([n[1] * n[0], n[2] * n[1], n[2] * n[2], n[0] * n[2]])
    sh = np.array([np.dot(cb2[42], shb), np.dot(cb2[43], shb), np.dot(cb2[44], shb)])
    o4 = sh + cb2[45][:3] * q

    # [63..66] 雾
    cy = clip[1] * cb1[5][0]
    # [64] r0.xxwy → dest x←x, z←w, w←y（按位号取源分量，不是字节序）
    o5 = np.array([clip[3] * 0.5 + clip[0] * 0.5,
                   clip[3] * 0.5 + cy * 0.5,   # r0.y 已被 [63] 乘过雾密度
                   clip[2], clip[3]])

    o6 = np.array([float(inst)])

    if snap is not None:
        snap.update({"idx": idx, "clip": clip.copy(), "n": n.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4, "o5": o5, "o6": o6}
