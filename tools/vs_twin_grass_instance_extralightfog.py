"""Grass_FORWARD_VS_InstancedExtraLightFog.hlsl（对齐 Grass.p0.14.asm）的独立数值孪生。

p0.14 = 每实例 cb5 矩阵栈 + 额外 4 盏点光 + 屏幕雾。
雾的基底是 clip.w（[87] r2.xxwx 的第 3 分量是 r2.w），不是 clip.z；o5.y 用乘过雾密度的 y。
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

    # [25..28]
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
    r0[:3] = r0[:3] * v7[0] * cb0[4][2] + v0[:3]

    # [38..41]
    w = r0[1] * cb5[idx + 1]
    w = cb5[idx + 0] * r0[0] + w
    w2 = cb5[idx + 2] * r0[2] + w
    r0 = w2.copy()
    full = w2 + cb5[idx + 3]
    # [42]
    r0[0] = cb5[idx + 3][0] * v0[3] + r0[0]
    r0[1] = cb5[idx + 3][1] * v0[3] + r0[1]
    r0[2] = cb5[idx + 3][2] * v0[3] + r0[2]

    # [43..47] VP → r2（保留整四分量给雾块）
    c = full[1] * cb3[18]
    c = cb3[17] * full[0] + c
    c = cb3[19] * full[2] + c
    clip = cb3[20] * full[3] + c
    o0 = clip.copy()

    # [48]
    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2], v3[1] * cb0[8][1] + cb0[8][3]])

    # [49..55]
    n = np.array([np.dot(v2[:3], cb5[idx + 4][:3]),
                  np.dot(v2[:3], cb5[idx + 5][:3]),
                  np.dot(v2[:3], cb5[idx + 6][:3])])
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    r1[:3] = n
    o2 = n.copy()
    o3 = r0[:3].copy()

    # [56..72] 额外光源
    dx = cb2[3] - r0[0]
    dy = cb2[4] - r0[1]
    dz = cb2[5] - r0[2]
    q4 = dy * n[1]
    s3 = dy * dy
    s3 = dx * dx + s3
    dd = dx * n[0] + q4
    dd = dz * n[2] + dd
    d2 = dz * dz + s3
    d2 = np.maximum(d2, np.full(4, 1e-06))
    invlen = np.full(4, 1.0 / np.sqrt(d2[0]))
    att = 1.0 / (d2 * cb2[6] + np.ones(4))
    cos = np.maximum(dd * invlen, np.zeros(4))
    contrib = att * cos

    # [73..76]
    extra = cb2[8][:3] * contrib[1]
    extra = cb2[7][:3] * contrib[0] + extra
    extra = cb2[9][:3] * contrib[2] + extra
    extra = cb2[10][:3] * contrib[3] + extra

    # [77..84] 球谐
    q = n[0] * n[0] - n[1] * n[1]
    shb = np.array([n[1] * n[0], n[2] * n[1], n[2] * n[2], n[0] * n[2]])
    sh = np.array([np.dot(cb2[42], shb), np.dot(cb2[43], shb), np.dot(cb2[44], shb)])
    sh = sh + cb2[45][:3] * q
    o4 = extra + sh

    # [85..89] 雾
    fy = clip[1] * cb1[5][0]
    o5 = np.array([clip[3] * 0.5 + clip[0] * 0.5,
                   clip[3] * 0.5 + fy * 0.5,
                   clip[2], clip[3]])

    o6 = np.array([float(inst)])

    if snap is not None:
        snap.update({"idx": idx, "clip": clip.copy(), "n": n.copy(), "cos": cos.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4, "o5": o5, "o6": o6}
