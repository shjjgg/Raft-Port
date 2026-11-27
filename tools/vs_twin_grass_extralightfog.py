"""Grass_FORWARD_VS_ExtraLightFog.hlsl（对齐 Grass.p0.6.asm）的独立数值孪生。

与 dxbcvm 机械执行原指令流互为对照。额外光源块的 4 盏灯是 float4 分量并行，
这里也必须整向量算，逐个循环会改变浮点累加顺序，掩盖真正的顺序错误。
雾块读的是完整裁剪坐标（r1），必须与 o0 同一份，不能另算。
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

    # [18..21]
    r0[0] = v0[1] * cb3[1][0]
    r0[1] = v0[1] * cb3[1][2]
    r0[0] = cb3[0][0] * v0[0] + r0[0]
    r0[1] = cb3[0][2] * v0[0] + r0[1]
    r0[0] = cb3[2][0] * v0[2] + r0[0]
    r0[1] = cb3[2][2] * v0[2] + r0[1]
    r0[0] = cb3[3][0] * v0[3] + r0[0]
    r0[1] = cb3[3][2] * v0[3] + r0[1]

    # [22..25]
    r0[2] = r0[0] * cb0[4][0]
    r0[3] = r0[1] * cb0[4][0]
    t = cb0[4][1] * cb1[0][1]
    r0[2] = t * 1.2 + r0[2]
    r0[3] = t * 1.2 + r0[3]
    r0[0] = r0[0] * cb0[4][0] + t
    r0[1] = r0[1] * cb0[4][0] + t

    # [26..29]
    s1 = sample_bilinear(tex[0], (r0[0], r0[1]))
    s2 = sample_bilinear(tex[0], (r0[2], r0[3]))
    crop = np.array([s1[0], 0.0, s2[0], 0.0])

    # [30][31]
    r0[:3] = crop[:3] * v7[0] * cb0[4][2] + v0[:3]

    # [32..36]
    w = r0[1] * cb3[1]
    w = cb3[0] * r0[0] + w
    w2 = cb3[2] * r0[2] + w        # dest r0.xyzw，源 r0.z 先读后写
    r0 = w2.copy()
    full = w2 + cb3[3]
    r0[0] = cb3[3][0] * v0[3] + r0[0]
    r0[1] = cb3[3][1] * v0[3] + r0[1]
    r0[2] = cb3[3][2] * v0[3] + r0[2]

    # [37..40]
    c = full[1] * cb4[18]
    c = cb4[17] * full[0] + c
    c = cb4[19] * full[2] + c
    clip = cb4[20] * full[3] + c      # 停留 r1，雾块要整四分量
    o0 = clip.copy()

    # [41]
    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2],
                   v3[1] * cb0[8][1] + cb0[8][3]])

    # [42..47]
    n = np.array([np.dot(v2[:3], cb3[4][:3]),
                  np.dot(v2[:3], cb3[5][:3]),
                  np.dot(v2[:3], cb3[6][:3])])
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    o2 = n.copy()
    o3 = r0[:3].copy()

    # [50..52] 每分量一盏灯的位移向量
    dx = cb2[3] - r0[0]
    dy = cb2[4] - r0[1]
    dz = cb2[5] - r0[2]
    # [53..57]
    r4 = dy * n[1]
    r3 = dy * dy
    r3 = dx * dx + r3
    dd = dx * n[0] + r4
    dd = dz * n[2] + dd             # dot(d,n)
    d2 = dz * dz + r3
    # [59][60]
    d2 = np.maximum(d2, np.full(4, 1e-06))
    # [60] rsq 是标量指令：只吃 d2.x，广播到 4 个分量（原 shader 让 4 盏灯共用一个 |d|）
    invlen = np.full(4, 1.0 / np.sqrt(d2[0]))
    # [61][62]
    att = 1.0 / (d2 * cb2[6] + np.ones(4))
    # [63..65]
    cos = np.maximum(dd * invlen, np.zeros(4))
    contrib = att * cos

    # [66..69]
    extra = cb2[8][:3] * contrib[1]
    extra = cb2[7][:3] * contrib[0] + extra
    extra = cb2[9][:3] * contrib[2] + extra
    extra = cb2[10][:3] * contrib[3] + extra

    # [70..72]
    q = n[0] * n[0] - n[1] * n[1]
    shb = np.array([n[1] * n[0], n[2] * n[1], n[2] * n[2], n[0] * n[2]])
    # [73..76]
    sh = np.array([np.dot(cb2[42], shb), np.dot(cb2[43], shb), np.dot(cb2[44], shb)])
    sh = sh + cb2[45][:3] * q
    # [77]
    o4 = extra + sh

    # [79..83] 雾块
    fx = clip[1] * cb1[5][0]
    fw = fx * 0.5
    ox = clip[0] * 0.5
    oz = clip[3] * 0.5
    o5 = np.array([oz + ox, oz + fw, clip[2], clip[3]])

    if snap is not None:
        snap.update({"r0": r0.copy(), "n": n.copy(), "extra": extra.copy(), "clip": clip.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4, "o5": o5}
