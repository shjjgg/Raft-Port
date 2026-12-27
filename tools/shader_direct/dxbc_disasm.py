#!/usr/bin/env python3
"""P5 无 wine 直译：SM4/SM5 DXBC 反汇编器（纯 Python）。
用法: python3 dxbc_disasm.py <file.dxbc> [--asm]
输出：寄存器级伪汇编 + 由指令流反推的伪 HLSL 表达式（MOV/MUL/ADD/MAD/DIV/DP*/SAMPLE/TEX/LD/LUT 等）。
"""
import struct, sys

try:
    from sm4_tables import OPCODES, OPERAND_TYPES
except Exception:
    import os
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    from sm4_tables import OPCODES, OPERAND_TYPES

COMP = "xyzw"


def parse_chunks(data):
    n = struct.unpack_from("<I", data, 28)[0]
    offs = struct.unpack_from("<%dI" % n, data, 32)
    out = {}
    for o in offs:
        fc = data[o:o + 4].decode("latin1")
        sz = struct.unpack_from("<I", data, o + 4)[0]
        out[fc] = data[o + 8:o + 8 + sz]
    return out


def rdstr(buf, off):
    if off < 0 or off >= len(buf): return None
    e = buf.find(b"\0", off)
    return buf[off:e].decode("latin1", "replace")


def parse_rdef(b):
    cb_count, cb_off = struct.unpack_from("<II", b, 0)
    bind_count, bind_off = struct.unpack_from("<II", b, 8)
    minor, major, ptype, flags = struct.unpack_from("<IIII", b, 16)
    cbs = {}
    for i in range(cb_count):
        o = cb_off + i * 24
        name_off, var_cnt, var_off, size = struct.unpack_from("<IIII", b, o)
        cbs[rdstr(b, name_off)] = {"size": size}
    binds = []
    for i in range(bind_count):
        o = bind_off + i * 32
        name_off, btype, rtype, dim, nsamp, bind_pt, bind_cnt, bflags = struct.unpack_from("<IIIIIIII", b, o)
        binds.append({"name": rdstr(b, name_off), "type": btype, "bind": bind_pt, "count": bind_cnt})
    return cbs, binds


def parse_sig(b):
    count, off = struct.unpack_from("<II", b, 0)
    out = []
    for i in range(count):
        o = off + i * 24
        name_off, sem_idx, sysval, ctype, reg, mask, rw, stream = struct.unpack_from("<IIIIIBBB", b, o)
        out.append({"name": rdstr(b, name_off), "idx": sem_idx, "sys": sysval, "reg": reg, "mask": mask})
    return out


REG_PREFIX = {
    "TEMP": "r", "INPUT": "v", "OUTPUT": "o", "INDEXABLE_TEMP": "x",
    "TEMP_FLOAT": "r", "OUTPUT_DEPTH": "oDepth", "INPUT_THREAD_ID": "tid",
    "IMMEDIATE32": "imm", "IMMEDIATE64": "imm64", "SAMPLER": "s",
    "RESOURCE": "t", "CONSTANT_BUFFER": "cb", "IMMEDIATE_CONSTANT_BUFFER": "l",
    "NULL": "null",
}


class Op:
    def __init__(self, text, rtype, masked):
        self.text = text
        self.rtype = rtype
        self.masked = masked
        self.kind = "reg"      # reg | imm | icb | null
        self.base = None       # 寄存器基名，如 r0 / v1 / cb0[2] / o0 / oDepth
        self.sel4 = "xyzw"     # 4 通道选择（swizzle 或由 mask 推得）
        self.write = None      # mask 模式下有效通道序号列表；None 表示 4 通道
        self.idx = []          # 索引 dword
        self.imm = None        # 立即数 float 列表

    def __repr__(self):
        return self.text


def decode_operand(dw, i, dwords, ptype):
    """返回 (Op, next_index)。"""
    tok = dwords[i]
    i += 1
    num = tok & 3
    sel = (tok >> 2) & 3
    swz = None
    mask = None
    if num == 2:  # 4 components
        if sel == 0:
            mask = (tok >> 4) & 0xF
        elif sel == 1:
            swz = "".join(COMP[(tok >> (4 + 2 * k)) & 3] for k in range(4))
        else:
            c = (tok >> 4) & 3
            swz = COMP[c] * 4
            num = 1
    elif num == 0:
        num = 1 if sel == 2 else 0
    rtype = (tok >> 12) & 0xFF
    tname = OPERAND_TYPES.get(rtype, "T%d" % rtype)
    dim = (tok >> 20) & 3
    # extended operand token
    if tok & 0x80000000:
        i += 1  # skip extended token
    # index
    idx = []
    for d in range(dim):
        rep = (tok >> (22 + 3 * d)) & 7
        if rep in (0, 1):
            v = dwords[i]; i += 1
            if rep == 1:
                v |= dwords[i] << 32; i += 1
            idx.append(v)
        elif rep in (2, 3):
            # relative: extra operand
            rop, i = decode_operand(dwords[i], i, dwords, ptype)
            base = 0
            if rep == 3:
                base = dwords[i]; i += 1
            idx.append("[%s]" % rop.text if base == 0 else "[%s+%d]" % (rop.text, base))
    # immediate values
    vals = []
    raws = []
    if rtype == 4:  # IMMEDIATE32
        ncomp = {0: 1, 1: 1, 2: 4}.get(num, 1)
        for _ in range(ncomp):
            raw = dwords[i]; i += 1
            raws.append(raw)
            vals.append(struct.unpack("<f", struct.pack("<I", raw))[0])
    # rtype == 9 (IMMEDIATE_CONSTANT_BUFFER): 数据在 ICB 块里，操作数本身无额外 dword

    if rtype == 4:
        txt = "float4(%s)" % ", ".join("%g" % v for v in vals)
        op = Op(txt, tname, False); op.kind = "imm"; op.imm = vals; op.raw = raws
        return op, i
    if rtype == 9:
        op = Op("icb[%s]" % ",".join(str(x) for x in idx), tname, False)
        op.kind = "icb"; op.idx = idx
        return op, i
    if tname == "CONSTANT_BUFFER" and len(idx) == 2:
        cslot = idx[0] if isinstance(idx[0], int) else 0
        cidx = idx[1]
        if isinstance(cidx, int):
            base = "cb%d[%d]" % (cslot, cidx)
        else:
            inner = str(cidx)
            if inner.startswith("[") and inner.endswith("]"):
                inner = inner[1:-1]
            base = "cb%d[REL:%s]" % (cslot, inner)
    else:
        prefix = REG_PREFIX.get(tname, tname)
        base = prefix + "".join("[]" if False else (str(x) if isinstance(x, int) else x) for x in idx)
    write = None
    sel4 = "xyzw"
    if mask is not None:
        m = "".join(COMP[k] for k in range(4) if mask & (1 << k))
        txt = base + ("." + m if m and m != "xyzw" else "")
        if m:
            comps = [COMP.index(c) for c in m]
            write = comps
            sel4 = (m + m[-1] * 4)[:4]
    elif swz is not None:
        txt = base + "." + swz
        sel4 = swz
        if base == "oDepth" or tname == "OUTPUT_DEPTH":
            write = [0]
    else:
        txt = base
    op = Op(txt, tname, mask is not None)
    op.base = base; op.sel4 = sel4; op.write = write
    return op, i


# 输出操作数数量（第一个操作数之后是源）— 只列常用，缺省 1 dst + 其余 src
OP_SIG = {
    "MOV": (1, 1), "ADD": (1, 2), "MUL": (1, 2), "MAD": (1, 3), "DIV": (1, 2), "SUB": (1, 2),
    "DP2": (1, 2), "DP3": (1, 2), "DP4": (1, 2), "MIN": (1, 2), "MAX": (1, 2), "FRC": (1, 1),
    "EXP": (1, 1), "LOG": (1, 1), "SQRT": (1, 1), "RSQ": (1, 1), "RCP": (1, 1), "FTOI": (1, 1),
    "FTOU": (1, 1), "ITOF": (1, 1), "UTOF": (1, 1), "NEG": (1, 1), "ABS": (1, 1), "SATURATE": (1, 1),
    "SAMPLE": (1, 2), "SAMPLEB": (1, 2), "SAMPLEC": (1, 2), "SAMPLEL": (1, 2), "SAMPLE_D": (1, 2),
    "LD": (1, 2), "LDB": (1, 2), "LDC": (1, 2), "SGE": (1, 2), "SLT": (1, 2), "EQ": (1, 2),
    "NE": (1, 2), "AND": (1, 2), "OR": (1, 2), "XOR": (1, 2), "NOT": (1, 1),
    "DCL_INPUT": (0, 1), "DCL_OUTPUT": (0, 1), "DCL_OUTPUT_SIV": (0, 2), "DCL_TEMPS": (0, 1),
    "DCL_CONSTANT_BUFFER": (0, 1), "DCL_RESOURCE": (0, 1), "DCL_SAMPLER": (0, 1),
    "DCL_GLOBAL_FLAGS": (0, 1), "RET": (0, 0), "NOP": (0, 0), "DISCARD": (0, 1),
}


def disasm_program(shex, sig_in, sig_out):
    dwords = list(struct.unpack_from("<%dI" % (len(shex) // 4), shex, 0))  # shex 为 chunk payload（size 已含）
    ver = dwords[0]
    major = (ver >> 16) & 0xFFFF
    # SM4: bits[31:16]=?, program type in 16..31; major=...
    ptype = {0: "ps", 1: "vs", 2: "gs", 0xFFFE: "ps", 0xFFFD: "vs"}.get(major, "sh%d" % major)
    minor = (ver >> 8) & 0xFF if (ver & 0xFF) == 0x40 else ver & 0xFF
    length = dwords[1]
    i = 2
    out = []
    temps_decl = None
    while i < min(len(dwords), 2 + length):
        tok = dwords[i]
        opcode = tok & 0x7FF
        name = OPCODES.get(opcode, "OP%d" % opcode)
        is_sm4 = major in (0, 1, 2)  # D3D10 SM4 uses length field
        ln = (tok >> 24) & 0x7F if is_sm4 else 0
        start = i
        i += 1
        if tok & 0x80000000:
            i += 1  # extended opcode token（saturate 等修饰）
        # 特殊指令
        if name == "CUSTOMDATA":
            # 立即常量表（ICB）：dwords[start] = 总长（含 token 本身），随后是 1 个 count/首值 dword + float4 数组
            n = dwords[i]
            i = start + n if n > 1 else i + 1
            out.append("; icb(immediate constant buffer) total=%d dwords" % n)
            continue
        if name == "DCL_TEMPS":
            temps_decl = dwords[i]; i += 1
            out.append("dcl_temps %d" % temps_decl)
            continue
        if name == "DCL_GLOBAL_FLAGS":
            i += 1
            out.append("dcl_globalFlags")
            continue
        if name == "DCL_CONSTANT_BUFFER":
            op, i = decode_operand(dwords[i], i, dwords, ptype)
            out.append("dcl_constantbuffer %s" % op.text)
            continue
        if name == "DCL_RESOURCE":
            op, i = decode_operand(dwords[i], i, dwords, ptype)
            # return type token (dimension|rettype) next
            rt = dwords[i]; i += 1
            out.append("dcl_resource %s (type=0x%x)" % (op.text, rt))
            continue
        if name == "DCL_SAMPLER":
            op, i = decode_operand(dwords[i], i, dwords, ptype)
            out.append("dcl_sampler %s" % op.text)
            continue
        if name == "DCL_INPUT":
            op, i = decode_operand(dwords[i], i, dwords, ptype)
            out.append("dcl_input %s" % op.text)
            continue
        if name == "DCL_OUTPUT":
            op, i = decode_operand(dwords[i], i, dwords, ptype)
            out.append("dcl_output %s" % op.text)
            continue
        if name == "DCL_OUTPUT_SIV":
            op, i = decode_operand(dwords[i], i, dwords, ptype)
            sv = dwords[i]; i += 1
            out.append("dcl_output_siv %s, systemvalue=%d" % (op.text, sv))
            continue
        if name.startswith("DCL_"):
            # 未知 DCL：丢弃剩余长度
            i = start + max(ln, 1)
            out.append("; %s (skipped)" % name)
            continue

        nops = OP_SIG.get(name)
        ops = []
        # 贪婪解码直到达到长度（SM4 有长度字段，可靠）
        if is_sm4 and ln > 0:
            end = start + ln
            while i < end:
                op, i = decode_operand(dwords[i], i, dwords, ptype)
                ops.append(op)
        else:
            cnt = (nops[0] + nops[1]) if nops else 0
            for _ in range(cnt):
                if i >= len(dwords): break
                op, i = decode_operand(dwords[i], i, dwords, ptype)
                ops.append(op)
        out.append((name, ops))
        if name in ("RET", "RETC"):
            # 后面可能有 padding
            pass
    return ptype, out


def fmt_instr(item):
    if isinstance(item, str):
        return item
    name, ops = item
    return "%s %s" % (name.lower(), ", ".join(o.text for o in ops))


def main():
    path = sys.argv[1]
    data = open(path, "rb").read()
    ch = parse_chunks(data)
    shex = ch.get("SHDR") or ch.get("SHEX")
    if shex is None:
        print("no SHDR/SHEX chunk in", path); return
    if "RDEF" in ch:
        cbs, binds = parse_rdef(ch["RDEF"])
        print("; cbs:", list(cbs.keys()))
        print("; binds:", [(b["name"], b["type"], b["bind"], b["count"]) for b in binds])
    if "ISGN" in ch:
        print("; in:", [(x["name"], x["idx"], x["reg"], hex(x["mask"])) for x in parse_sig(ch["ISGN"])])
    if "OSGN" in ch:
        print("; out:", [(x["name"], x["idx"], x["reg"], hex(x["mask"])) for x in parse_sig(ch["OSGN"])])
    ptype, ins = disasm_program(shex, None, None)
    print("; stage:", ptype)
    for it in ins:
        print("  " + fmt_instr(it))


if __name__ == "__main__":
    main()
