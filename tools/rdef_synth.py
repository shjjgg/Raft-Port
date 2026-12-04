"""给 Unity 剥掉 RDEF 的 DXBC 补一个 RDEF chunk。

为什么需要：Unity 打包时把资源绑定信息挪到自己的 Shader 对象里，DXBC 里只剩 ISGN/OSGN/SHDR。
而 Linux 侧的 HlslDecompiler（dotnet, 无 wine）在 ReadShader 里依赖 RDEF 才能命名 cbuffer 变量，
缺 RDEF 直接 NullReferenceException。RDEF 只是绑定元数据，用 Unity 自己的 Shader 元数据合成，
不引入任何猜测：名字、字节偏移、维度、槽位全部来自 m_ConstantBuffers / m_ConstantBufferBindings。

RDEF 布局按 HlslDecompiler 的 DxbcReader 逐字段对齐（builder 与 parser 必须互证）。
"""
import json, struct, sys
from pathlib import Path

CB_DESC = 24
VAR_DESC = 24
BIND_DESC = 32
TYPE_DESC = 16
INPUT_CBUF = 0  # D3DShaderInputType.CBuffer（注意 Texture=2，写错会让 cbuffer 被当成贴图）


class Payload:
    def __init__(self):
        self.buf = bytearray(b"\0" * 48)  # header 占位，稍后回填
        self.strings = {}
        self._str_off = {}
        self.type_off = {}

    def align(self, n=4):
        while len(self.buf) % n:
            self.buf.append(0)

    def add_string(self, s):
        if s in self._str_off:
            return self._str_off[s]
        self.align()
        off = len(self.buf)
        self.buf += s.encode("utf-8") + b"\0"
        self._str_off[s] = off
        return off

    def add_type(self, type_code, dim, array_size, key, rows=1):
        if key in self.type_off:
            return self.type_off[key]
        self.align()
        off = len(self.buf)
        self.buf += struct.pack("<6HI", 2 if rows > 1 else (1 if (dim or 1) > 1 else 0),
                                type_code, rows, dim, array_size or 0, 0, 0)
        self.type_off[key] = off
        return off


def synth(stage_meta, path_id, shader_type):
    cbuffers = stage_meta.get("cbuffers") or []
    bindings = stage_meta.get("bindings") or []
    p = Payload()
    # 先在头部后面规划三张表的位置，再填字符串，最后回填 header
    cb_table_off = len(p.buf)
    p.buf += b"\0" * (CB_DESC * len(cbuffers))
    bind_table_off = len(p.buf)
    nbind = len(bindings) + 48
    p.buf += b"\0" * (BIND_DESC * nbind)

    slot_of = {b["name"]: b.get("slot", i) for i, b in enumerate(bindings)}

    var_blocks = []
    for i, cb in enumerate(cbuffers):
        vecs = list(cb.get("vectors") or [])
        mats = cb.get("matrices") or []
        total = int(cb.get("size", 0))
        mats_n = len(mats)
        sizes = [v.get("offset", 0) for v in vecs]
        unit = 16 if (sizes and max(sizes) >= int(cb.get("size", 0)) and int(cb.get("size", 0)) <= 4096 and max(sizes) < 64 * 1024) else 1
        p.align()
        var_off = len(p.buf)
        nvars = len(vecs) + len(mats) + 1
        p.buf += b"\0" * (VAR_DESC * nvars)
        name_off = p.add_string(cb["name"])
        struct.pack_into("<6I", p.buf, cb_table_off + i * CB_DESC,
                         name_off, nvars, var_off, total, 0, 0)
        for j, v in enumerate(vecs):
            dim = min(int(v.get("dim", 1) or 1), 4)
            start = int(v.get("offset", 0)) * unit
            size = dim * 4 * max(1, int(v.get("arraySize", 0) or 0))
            vn = p.add_string(v["name"])
            u_type = int(v.get("type", 0) or 0)
            tcode = 3 if u_type == 0 else (2 if u_type == 1 else 3)
            tn = p.add_type(tcode, dim, int(v.get("arraySize", 0) or 0), (v["name"], dim))
            struct.pack_into("<6I", p.buf, var_off + j * VAR_DESC, vn, start, size, 0, tn, 0)
        j = len(vecs)
        for m in mats:
            mstart = int(m.get("offset", 0)) * unit
            mn = p.add_string(m["name"])
            tn = p.add_type(3, 4, 0, (m["name"], 4, "m"), rows=4)
            struct.pack_into("<6I", p.buf, var_off + j * VAR_DESC, mn, mstart, 64, 0, tn, 0)
            j += 1
        # 垫底变量：覆盖整个 buffer，避免相对寻址读出「未声明偏移」时崩在 FindConstant
        pad = p.add_string(f"_pad_cb{i}")
        tn = p.add_type(3, 4, max(1, total // 16), (f"_pad{i}", total))
        struct.pack_into("<6I", p.buf, var_off + j * VAR_DESC, pad, 0, total, 0, tn, 0)
        var_blocks.append((p.buf[var_off:var_off + VAR_DESC * nvars], var_off))

    extra = []
    for i in range(16):
        extra.append((f"_s{i}", 3, 0, 3, i))   # Sampler  s{i}
        extra.append((f"_t{i}", 2, 0, 2, i))   # Texture2D t{i}
    # ComputeShader 的 UAV 走 u 寄存器；RDEF 里必须声明类型 4（UAV_RWTYPED）与维度，
    # 否则 HlslDecompiler 的 RegisterState.GetResourceDimensionSize 取不到维度会 NRE。
    for i in range(16):
        extra.append((f"_u{i}", 4, 0, 2, i))   # UAV RWTexture2D u{i}（dim 2）
    for i, b in enumerate(bindings):
        name_off = p.add_string(b["name"])
        btype = int(b.get("type", INPUT_CBUF))
        struct.pack_into("<8I", p.buf, bind_table_off + i * BIND_DESC,
                         name_off, btype, 0, max(0, int(b.get("dim", 0) or 0)), 0,
                         int(slot_of.get(b["name"], i)), 1, 0)
    for k, (nm, tcode, ret, dim, slot) in enumerate(extra):
        p.align()
        noff = p.add_string(nm)
        struct.pack_into("<8I", p.buf, bind_table_off + (len(bindings) + k) * BIND_DESC,
                         noff, tcode, ret, dim, 0, slot, 1, 0)

    creator_off = p.add_string("raft-rdef-synth")

    struct.pack_into("<4I", p.buf, 0, len(cbuffers), cb_table_off, nbind, bind_table_off)
    p.buf[16] = 0          # minor
    p.buf[17] = 5          # major（Unity PC 构建是 SM5）
    struct.pack_into("<H", p.buf, 18, shader_type)  # 0xFFFE=VS, 0xFFFF=PS
    struct.pack_into("<I", p.buf, 20, 0)            # flags
    struct.pack_into("<I", p.buf, 24, creator_off)
    p.buf[28:32] = b"RD11"
    struct.pack_into("<4I", p.buf, 32, 24, CB_DESC, BIND_DESC, VAR_DESC)
    return bytes(p.buf)


def rebuild_dxbc(src, rdef_payload):
    data = Path(src).read_bytes()
    n = struct.unpack_from("<I", data, 28)[0]
    offs = [struct.unpack_from("<I", data, 32 + 4 * i)[0] for i in range(n)]
    chunks = []
    for o in offs:
        fourcc = data[o:o + 4]
        size = struct.unpack_from("<I", data, o + 4)[0]
        chunks.append((fourcc, struct.pack("<I", size), data[o + 8:o + 8 + size]))
    chunks.insert(0, (b"RDEF", struct.pack("<I", len(rdef_payload)), rdef_payload))
    header_len = 32 + 4 * len(chunks)
    out = bytearray(b"DXBC" + data[4:28] + struct.pack("<I", len(chunks)) + b"\0" * (4 * len(chunks)))
    pos = header_len
    for i, (fourcc, sizeb, body) in enumerate(chunks):
        struct.pack_into("<I", out, 32 + 4 * i, pos)
        out += fourcc + sizeb + body
        pos = len(out)
    struct.pack_into("<I", out, 24, len(out))
    return bytes(out)


if __name__ == "__main__":
    meta_path, dxbc, out, stype = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
    meta = json.loads(Path(meta_path).read_text(encoding="utf-8"))
    payload = synth(meta, 0, stype)
    Path(out).write_bytes(rebuild_dxbc(dxbc, payload))
    print(f"[rdef_synth] {dxbc} -> {out} rdef_bytes={len(payload)}")
