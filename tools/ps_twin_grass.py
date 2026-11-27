"""Grass_FORWARD_PS.hlsl 的独立数值孪生实现（numpy 标量版）。

用途：与 dxbcvm 执行原指令流的结果逐位比对，检出 HLSL 手抄时的 mask / swizzle / 嵌套错误。
这份代码是照 HLSL 文件逐句转写的，不是照 asm 转写——两条独立路径，才构成交叉验证。

约定：寄存器 r0..r9 一律用长度为 4 的 float64 数组，分量下标 0..3 对应 x..w。
采样统一走 dxbcvm.sample_bilinear，保证"采样器差异"不被算成"shader 差异"。
"""

import numpy as np

from dxbcvm import sample_bilinear

LOD_T1 = 6.0

_S = {}


def _snap(snap, idx, lcls):
    if snap is None:
        return
    _S.update({f"r{i}": np.array(lcls.get(f"r{i}", np.zeros(4)), dtype=np.float64) for i in range(12)})
    snap[idx] = dict(_S)


def run(inp, cb, tex, snap=None):
    """inp: {'v1','v2','v3','v4'}; cb: {0..4}; tex: {0..3}。返回 (rgba, discarded)。"""
    v1 = np.asarray(list(inp["v1"]) + [0, 0, 0], dtype=np.float64)[:4]
    v2 = np.asarray(list(inp["v2"]) + [0, 0, 0], dtype=np.float64)[:4]
    v3 = np.asarray(list(inp["v3"]) + [0, 0, 0], dtype=np.float64)[:4]
    v4 = np.asarray(list(inp["v4"]) + [0, 0, 0], dtype=np.float64)[:4]
    cb0, cb1, cb2, cb3, cb4 = (cb[i] for i in range(5))

    r0 = np.zeros(4); r1 = np.zeros(4); r2 = np.zeros(4); r3 = np.zeros(4); r4 = np.zeros(4)
    r5 = np.zeros(4); r6 = np.zeros(4); r7 = np.zeros(4); r8 = np.zeros(4); r9 = np.zeros(4)
    old = np.zeros(3)
    discarded = False

    def sat(x):
        return np.clip(x, 0.0, 1.0)

    # [18..21]
    r0[:3] = cb1[4][:3] - v3[:3]
    r0[3] = float(np.dot(r0[:3], r0[:3]))
    r0[3] = 1.0 / np.sqrt(r0[3])
    r1[:3] = r0[:3] * r0[3]
    _snap(snap, 21, locals())

    # [22..23]
    r2 = sample_bilinear(tex[0], (v1[0] * cb0[5][0] + cb0[5][2], v1[1] * cb0[5][1] + cb0[5][3]))

    # [24..27]
    r2[:3] = r2[:3] * cb0[6][:3]
    r1[3] = r2[3] - cb0[7][0]
    if r1[3] < 0:
        discarded = True
    _snap(snap, 27, locals())

    use_zone = cb4[0][0] == 1
    if use_zone:
        do_xform = cb4[0][1] == 1
        p = (v3[1] * cb4[2][:3] + v3[0] * cb4[1][:3] + v3[2] * cb4[3][:3] + cb4[4][:3])
        r3[:3] = p if do_xform else v3[:3]
        r3[:3] = r3[:3] - cb4[6][:3]
        old[:] = r3[:3]
        r3[1] = old[0] * cb4[5][0]
        r3[2] = old[1] * cb4[5][1]
        r3[3] = old[2] * cb4[5][2]
        r2[3] = r3[1] * 0.25 + 0.75
        r3[1] = cb4[0][2] * 0.5 + 0.75
        r3[0] = max(r2[3], r3[1])
        r3 = sample_bilinear(tex[3], (r3[0], r3[2]))
    else:
        r3[:] = 1.0

    # [45]
    r2[3] = sat(float(np.dot(r3, cb2[46])))

    # [46..48]
    r3[0] = float(np.dot(-r1[:3], v2[:3]))
    r3[0] = r3[0] + r3[0]
    r3[:3] = -(r3[0] * v2[:3]) - r1[:3]

    # [49]
    r4[:3] = r2[3] * cb0[2][:3]
    _snap(snap, 49, locals())

    # [50..80]
    if use_zone:
        d2f = cb4[0][1] == 1
        q = (v3[1] * cb4[2][:3] + v3[0] * cb4[1][:3] + v3[2] * cb4[3][:3] + cb4[4][:3])
        r5[:3] = q if d2f else v3[:3]
        r5[:3] = r5[:3] - cb4[6][:3]
        old[:] = r5[:3]
        r5[1] = old[0] * cb4[5][0]
        r5[2] = old[1] * cb4[5][1]
        r5[3] = old[2] * cb4[5][2]
        r1[3] = r5[1] * 0.25
        r2[3] = cb4[0][2] * 0.5
        r3[3] = -cb4[0][2] * 0.5 + 0.25
        r1[3] = max(r1[3], r2[3])
        r5[0] = min(r3[3], r1[3])

        uvq = (r5[0], r5[2])
        r6 = sat(sample_bilinear(tex[3], uvq))
        r7 = sat(sample_bilinear(tex[3], (uvq[0] + 0.25, uvq[1])))
        r5[:3] = (uvq[0] + 0.5, uvq[1], r5[3])
        r5 = sat(sample_bilinear(tex[3], (r5[0], r5[1])))

        r8[:3] = v2[:3]
        r8[3] = 1.0
        r6[0] = float(np.dot(r6, r8))
        r6[1] = float(np.dot(r7, r8))
        r6[2] = float(np.dot(r5, r8))
    else:
        r5[:3] = v2[:3]
        r5[3] = 1.0
        r6[0] = float(np.dot(cb2[39], r5))
        r6[1] = float(np.dot(cb2[40], r5))
        r6[2] = float(np.dot(cb2[41], r5))

    # [81..82]
    r5[:3] = r6[:3] + v4[:3]
    r5[:3] = np.maximum(r5[:3], 0.0)
    _snap(snap, 82, locals())

    # [83..100]
    if cb3[2][3] > 0:
        ln = 1.0 / np.sqrt(float(np.dot(r3[:3], r3[:3])))
        d = ln * r3[:3]
        a = (cb3[0][:3] - v3[:3]) / d
        c = (cb3[1][:3] - v3[:3]) / d
        tsel = np.where(d > 0, a, c)
        tmin = min(tsel[1], tsel[0])
        tmin = min(tsel[2], tmin)
        r7[:3] = v3[:3] - cb3[2][:3]
        r6[:3] = d * tmin + r7[:3]
    else:
        r6[:3] = r3[:3]

    _snap(snap, 100, locals())
    # [101]
    r6 = sat(sample_bilinear(tex[1], (r6[0], r6[1])))

    # [102..108]
    r1[3] = r6[3] - 1.0
    r1[3] = cb3[3][3] * r1[3] + 1.0
    r1[3] = np.log(r1[3])
    r1[3] = r1[3] * cb3[3][1]
    r1[3] = np.exp(r1[3])
    r1[3] = r1[3] * cb3[3][0]
    r7[:3] = r6[:3] * r1[3]

    # [109..137]
    if cb3[1][3] < 0.99999:
        if cb3[6][3] > 0:
            ln2 = 1.0 / np.sqrt(float(np.dot(r3[:3], r3[:3])))
            d2 = ln2 * r3[:3]
            a2 = (cb3[4][:3] - v3[:3]) / d2
            c2 = (cb3[5][:3] - v3[:3]) / d2
            tsel2 = np.where(d2 > 0, a2, c2)
            tmin2 = min(tsel2[1], tsel2[0])
            tmin2 = min(tsel2[2], tmin2)
            r9[:3] = v3[:3] - cb3[6][:3]
            r3[:3] = d2 * tmin2 + r9[:3]

        r3 = sat(sample_bilinear(tex[2], (r3[0], r3[1])))

        r2[3] = r3[3] - 1.0
        r2[3] = cb3[7][3] * r2[3] + 1.0
        r2[3] = np.log(r2[3])
        r2[3] = r2[3] * cb3[7][1]
        r2[3] = np.exp(r2[3])
        r2[3] = r2[3] * cb3[7][0]
        r3[:3] = r3[:3] * r2[3]

        r6[:3] = r1[3] * r6[:3] - r3[:3]
        r7[:3] = cb3[1][3] * r6[:3] + r3[:3]

    # [138..140]
    r1[3] = 1.0 / np.sqrt(float(np.dot(v2[:3], v2[:3])))
    r3[:3] = r1[3] * v2[:3]
    _snap(snap, 140, locals())

    # [141]
    r2[:3] = r2[:3] * 0.96

    # [142..146]
    r0[:3] = r0[:3] * r0[3] + cb2[0][:3]
    r0[3] = float(np.dot(r0[:3], r0[:3]))
    r0[3] = max(r0[3], 0.001)
    r0[3] = 1.0 / np.sqrt(r0[3])
    r0[:3] = r0[3] * r0[:3]
    _snap(snap, 146, locals())

    # [147..151]
    r0[3] = float(np.dot(r3[:3], r1[:3]))
    r1[0] = sat(float(np.dot(r3[:3], cb2[0][:3])))
    r0[0] = sat(float(np.dot(cb2[0][:3], r0[:3])))
    r0[1] = 2.0 * r0[0] * r0[0] - 0.5
    _snap(snap, 151, locals())
    _snap(snap, 147, locals())

    # [152..156]
    r0[2] = 1.0 - r1[0]
    r1[1] = r0[2] * r0[2]
    r1[1] = r1[1] * r1[1]
    r0[2] = r0[2] * r1[1]
    r0[2] = r0[1] * r0[2] + 1.0
    _snap(snap, 156, locals())

    # [157..162]
    r1[1] = 1.0 - abs(r0[3])
    r1[2] = r1[1] * r1[1]
    r1[2] = r1[2] * r1[2]
    r1[1] = r1[1] * r1[2]
    r0[1] = r0[1] * r1[1] + 1.0
    r0[1] = r0[1] * r0[2]
    _snap(snap, 162, locals())

    # [163..166]
    r0[2] = abs(r0[3]) + r1[0]
    r0[2] = r0[2] + 1e-05
    r0[2] = 0.5 / r0[2]
    r0[2] = r0[2] * 1.0
    _snap(snap, 166, locals())

    # [167]
    r0[1] = r1[0] * r0[1]
    r0[2] = r1[0] * r0[2]
    _snap(snap, 167, locals())

    # [168..169]
    r1[0] = r4[0] * r0[1] + r5[0]
    r1[2] = r4[1] * r0[1] + r5[1]
    r1[3] = r4[2] * r0[1] + r5[2]
    zo = r0[2]
    r0[1] = r4[0] * zo
    r0[2] = r4[1] * zo
    r0[3] = r4[2] * zo
    _snap(snap, 169, locals())

    # [170..174]
    r0[0] = 1.0 - r0[0]
    r2[3] = r0[0] * r0[0]
    r2[3] = r2[3] * r2[3]
    r0[0] = r0[0] * r2[3]
    r0[0] = r0[0] * 0.96 + 0.04
    _snap(snap, 174, locals())

    # [175..176]
    r0[:3] = r0[0] * np.array([r0[1], r0[2], r0[3]])
    r0[:3] = r2[:3] * np.array([r1[0], r1[2], r1[3]]) + r0[:3]
    _snap(snap, 176, locals())

    # [177..179]
    add = np.array([r7[0] * 0.5, r7[1] * 0.5, r7[2] * 0.5])
    wadd = r1[1] * 2.23517e-08 + 0.04
    r0[:3] = add * wadd + r0[:3]

    r0[3] = 1.0
    return r0, discarded
