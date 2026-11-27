"""Grass_FORWARD_VS_ObjectMatrixInCB2O4W.hlsl（对齐 Grass.p0.26）的数值孪生。

与 p0.24 的唯一差别是四行加权按整四分量累加（o4.w 也被算出来）。
数学复用 p0.24 的孪生（对象矩阵/风/ST/法线一致），只重算 o4，避免两处实现漂移。
"""

import numpy as np

import vs_twin_grass_objectmatrix_cb2 as base


def run(inp, cb, tex, snap=None):
    s = {}
    out = base.run(inp, cb, tex, s)
    cb0 = cb[0]
    r0 = s["r0"]
    o4 = cb0[5] * r0[1]
    o4 = cb0[4] * r0[0] + o4
    o4 = cb0[6] * r0[2] + o4
    o4 = cb0[7] * r0[3] + o4
    out["o4"] = o4
    return out
