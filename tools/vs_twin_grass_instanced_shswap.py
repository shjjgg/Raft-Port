"""Grass_FORWARD_VS_InstancedShSwap.hlsl（对齐 Grass.p0.40 / p0.38）的数值孪生。

两个变体的指令流逐 dword 相同，只是一个程序。与 p0.8 的差别仅在输出槽位：
o4 被清零、球谐改写到 o5.xyz。数学直接复用 p0.8 的孪生，避免两处实现漂移；
任何"槽位换错"都会在 o4/o5 的比对里立刻暴露。
"""

import numpy as np

import vs_twin_grass_instanced as base


def run(inp, cb, tex, snap=None):
    out = base.run(inp, cb, tex, snap)
    return {
        "o0": out["o0"],
        "o1": out["o1"],
        "o2": out["o2"],
        "o3": out["o3"],
        "o4": np.zeros(4),                 # [55] mov o4.xyzw, (0,0,0,0)
        "o5": np.asarray(out["o4"])[:3],   # 球谐搬到 o5.xyz
        "o6": out["o6"],
    }
