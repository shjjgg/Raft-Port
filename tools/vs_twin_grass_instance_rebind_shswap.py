"""Grass_FORWARD_VS_InstancedRebindShSwap.hlsl（对齐 Grass.p0.41 / p0.39）的数值孪生。

p0.39 与 p0.41 指令流逐 dword 相同。与 p0.9 的差别仅在输出槽位：o4 清零、球谐写到 o5.xyz。
"""

import numpy as np

import vs_twin_grass_instance_rebind as base


def run(inp, cb, tex, snap=None):
    out = base.run(inp, cb, tex, snap)
    return {
        "o0": out["o0"],
        "o1": out["o1"],
        "o2": out["o2"],
        "o3": out["o3"],
        "o4": np.zeros(4),                 # [56] mov o4.xyzw, (0,0,0,0)
        "o5": np.asarray(out["o4"])[:3],
        "o6": out["o6"],
    }
