"""Minimal Unity typetree reader (LE, 2021.3 layout) for evidence dumps."""
import struct

ALIGN = 0x4000


class R:
    def __init__(self, data):
        self.d = data
        self.p = 0

    def i32(self):
        v = struct.unpack_from("<i", self.d, self.p)[0]; self.p += 4; return v

    def i64(self):
        v = struct.unpack_from("<q", self.d, self.p)[0]; self.p += 8; return v

    def u8(self):
        v = self.d[self.p]; self.p += 1; return v

    def u32(self):
        v = struct.unpack_from("<I", self.d, self.p)[0]; self.p += 4; return v

    def f32(self):
        v = struct.unpack_from("<f", self.d, self.p)[0]; self.p += 4; return v

    def align(self, n=4):
        self.p = (self.p + n - 1) // n * n


def _str(r):
    n = r.i32()
    if n < 0 or n > 1_000_000:
        raise ValueError(f"bad string len {n}")
    s = r.d[r.p:r.p + n].decode("utf-8", "replace")
    r.p += n
    r.align()
    return s


def read_pptr(r):
    fid = r.i32()
    pid = r.i64()
    return {"fileID": fid, "pathID": pid}


def read_value(node, r, depth=0):
    t = node.m_Type
    name = node.m_Name
    kids = node.m_Children or []
    if depth > 8:
        raise ValueError("depth")

    if t == "string":
        v = _str(r)
    elif t.startswith("PPtr<"):
        v = read_pptr(r)
    elif t == "SInt64" or t == "UInt64":
        v = r.i64()
    elif t in ("SInt32", "int", "UInt32", "unsigned int", "FileSize"):
        v = r.i32()
    elif t in ("SInt16", "UInt16", "short", "unsigned short"):
        v = struct.unpack_from("<h", r.d, r.p)[0]; r.p += 2
    elif t in ("UInt8", "SInt8", "bool", "char"):
        v = r.u8()
    elif t in ("float", "double"):
        v = r.f32() if t == "float" else struct.unpack_from("<d", r.d, r.p)[0]
        r.p += 4 if t == "float" else 8
    elif t == "Array" or t.startswith("vector") or (kids and kids[0].m_Name == "Array"):
        # Array node: children[0]=Array{size,data}, or vector{Array}
        if kids and kids[0].m_Type == "Array":
            arr = kids[0]
            size_node = arr.m_Children[0]
            data_node = arr.m_Children[1]
            n = read_value(size_node, r, depth + 1)
            v = [read_value(data_node, r, depth + 1) for _ in range(n)]
        else:
            v = [read_value(kids[0], r, depth + 1)]
    elif not kids:
        # unknown leaf -> cannot know size
        raise ValueError(f"unknown leaf type {t} ({name})")
    else:
        v = read_children(kids, r, depth + 1)

    if node.m_MetaFlag & ALIGN:
        r.align(4)
    return v


def read_children(kids, r, depth=0):
    out = {}
    for k in kids:
        out[k.m_Name] = read_value(k, r, depth)
    return out
