"""把 PC 版 Raft 的 SerializedFile 打成一个 UnityFS 资产包。

目的不是替代 Unity 的构建管线，而是验证一件事：
同一版本（2021.3.45f2）PC 端序列化的资源，能不能被 Android IL2CPP 的
AssetBundle.LoadFromFile 原样读进来。如果能，场景/预制体/图集就不必
逐字段重建 YAML，直接走原版字节。
"""
import sys, os
import UnityPy
from UnityPy.streams import EndianBinaryReader
from UnityPy.files import SerializedFile, BundleFile
from UnityPy.enums import ArchiveFlags


ENGINE = "2021.3.45f2"


class RawNode:
    """bundle 里的一层文件。直接把 PC 端原始字节塞进去，一个字节都不重排，
    这样保真度是 100%，任何反序列化/再序列化的损耗都不会发生。"""
    flags = 4  # kSerializedFile

    def __init__(self, path):
        self.raw = open(path, "rb").read()
        self.size = len(self.raw)

    def save(self):
        return self.raw


def as_serialized(path, name):
    return RawNode(path)


def build(nodes, out_path):
    """nodes: [(name, SerializedFile)]"""
    b = object.__new__(BundleFile)
    b.signature = "UnityFS"
    b.version = 7                      # 2021.3 写入的是 7 + 16 字节对齐
    b.version_player = ENGINE
    b.version_engine = ENGINE
    b.files = dict(nodes)
    b.dataflags = ArchiveFlags(0x40)   # 目录信息紧跟头部，资产数据不压缩/不分块
    b._uses_block_alignment = True
    b._block_info_flags = 64
    data = b.save(packer="none")
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    open(out_path, "wb").write(data)
    return len(data)


if __name__ == "__main__":
    DATA = "../Raft/Game/Raft_Data"
    out = "Assets/StreamingAssets/porttest/level0.bundle"
    sf = as_serialized(os.path.join(DATA, "level0"), "level0")
    print("objects", len(list(sf.objects)) if hasattr(sf,'objects') else "?")
    size = build([("level0", sf)], out)
    print("bundle", out, size, "B")
