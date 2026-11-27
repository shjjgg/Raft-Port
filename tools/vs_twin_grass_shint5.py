"""Grass_FORWARD_VS_SHInT5.hlsl 的孪生：数学与 p0.0 完全相同，只是球谐搬到 o5.xyz、o4 置零。

直接复用 p0.0 孪生再换槽位——因为 HLSL 就是这么派生的，两条路径仍然独立于 asm。
"""

import numpy as np

from vs_twin_grass import run as _base


def run(inp, cb, tex, snap=None):
    o = _base(inp, cb, tex, snap)
    o5 = np.zeros(4)
    o5[:3] = o["o4"][:3]
    o["o4"] = np.zeros(4)
    o["o5"] = o5
    return o
