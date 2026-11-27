"""Grass_FORWARD_VS.hlsl 的独立数值孪生实现（numpy 版）。

照 HLSL 文件逐句转写，与 dxbcvm 机械执行原指令流形成两条独立路径。
输出 o0..o5 全部返回，任何一路 mask/swizzle/矩阵身份抄错都会在这里暴露。

约定：
- o3 是"原位置 p 的世界坐标"，o0 是"位移后顶点的裁剪坐标"——两者用的是不同矩阵栈，
  这是本 shader 最容易抄错的地方（早期版本就把 cb3/cb4 两套矩阵搞反了）。
- 采样统一走 dxbcvm.sample_bilinear，LOD 语义两边都不参与（见 Grass_FORWARD_VS.hlsl 的【待验证】）。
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

    # [18..21] 只取 O2W 的 .x / .z 分量做对象->世界 的 x/z 投影
    r0[0] = v0[1] * cb3[1][0]
    r0[1] = v0[1] * cb3[1][2]
    r0[0] = cb3[0][0] * v0[0] + r0[0]
    r0[1] = cb3[0][2] * v0[0] + r0[1]
    r0[0] = cb3[2][0] * v0[2] + r0[0]
    r0[1] = cb3[2][2] * v0[2] + r0[1]
    r0[0] = cb3[3][0] * v0[3] + r0[0]
    r0[1] = cb3[3][2] * v0[3] + r0[1]

    # [22] 世界 x/z × _WindTiling
    r0[2] = r0[0] * cb0[4][0]
    r0[3] = r0[1] * cb0[4][0]
    # [23] _TimeScale × _Time.y
    r1[0] = cb0[4][1] * cb1[0][1]
    # [24] 相位硬编码 1.2
    r0[2] = r1[0] * 1.2 + r0[2]
    r0[3] = r1[0] * 1.2 + r0[3]
    # [25]
    r0[0] = r0[0] * cb0[4][0] + r1[0]
    r0[1] = r0[1] * cb0[4][0] + r1[0]

    # [26]/[27] 同一张贴图采两次：一次用 (r0.x, r0.y)，一次用 (r0.z, r0.w)
    r1 = sample_bilinear(tex[0], (r0[0], r0[1])).copy()
    r0b = sample_bilinear(tex[0], (r0[2], r0[3])).copy()

    # [28] r1.z = r0.x   [29] r1.y = 0
    r1[2] = r0b[0]
    r1[1] = 0.0

    # [30] 顶点色放大（只乘 .x）  [31] 叠加位移量
    d = r1[:3] * v7[0]
    p = d * cb0[4][2] + v0[:3]

    # [32..35] r1 = O2W * p（含平移）；r0 = 不含平移的部分
    r1 = p[1] * cb3[1] + p[0] * cb3[0]
    r0 = p[2] * cb3[2] + r1
    r1 = r0 + cb3[3]

    # [36] o3 = O2W[3].xyz * v0.w + r0.xyz —— 注意用的是"位移后"的 partial，系数是原 v0.w
    o3 = cb3[3][:3] * v0[3] + r0[:3]

    # [37..40] o0 = VP * r1（cb4[17..20] 四行）
    o0 = r1[1] * cb4[18] + cb4[17] * r1[0]
    o0 = r1[2] * cb4[19] + o0
    o0 = r1[3] * cb4[20] + o0

    # [41] uv
    o1 = np.array([v3[0] * cb0[8][0] + cb0[8][2], v3[1] * cb0[8][1] + cb0[8][3]])

    # [42..44] 法线三行点乘
    n = np.array([np.dot(v2[:3], cb3[4][:3]),
                  np.dot(v2[:3], cb3[5][:3]),
                  np.dot(v2[:3], cb3[6][:3])])
    # [45..47] 归一化
    n = n * (1.0 / np.sqrt(np.dot(n, n)))
    o2 = n.copy()

    # [49..51] 球谐二次项
    w = n[0] * n[0] - n[1] * n[1]
    shb = np.array([n[1] * n[0], n[2] * n[1], n[2] * n[2], n[0] * n[2]])
    # [52..55]
    o4 = np.array([np.dot(cb2[42], shb),
                   np.dot(cb2[43], shb),
                   np.dot(cb2[44], shb)]) + cb2[45][:3] * w

    o5 = np.zeros(4)

    if snap is not None:
        snap.update({"r0": r0.copy(), "r1": r1.copy(), "p": p.copy()})

    return {"o0": o0, "o1": o1, "o2": o2, "o3": o3, "o4": o4, "o5": o5}
