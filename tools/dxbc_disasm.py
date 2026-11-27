"""最小 DXBC SM4 反汇编器：只解指令 token 与操作数 token，不猜测语义。
每条指令都必须满足 "消费 dwords == token 中的 length"，不满足则整条降级为 .raw，
避免解错后把噪声当证据。
"""
import struct, json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
OPS = {int(k): v for k, v in json.load(open(os.path.join(HERE, "ref/opcodes.json"))).items()}
OT = {int(k): v for k, v in json.load(open(os.path.join(HERE, "ref/operands.json"))).items()}
SWZ = "xyzw"
MASK = "xyzw"

COUNT = {  # 操作数个数（SM4）
    "ADD": 3, "AND": 3, "DIV": 3, "DP2": 3, "DP3": 3, "DP4": 3, "EQ": 3, "GE": 3, "LT": 3,
    "NE": 3, "MUL": 3, "MIN": 3, "MAX": 3, "OR": 3, "XOR": 3, "IADD": 3, "IMUL": 3,
    "ISHL": 3, "ISHR": 3, "UDIV": 3, "UMUL": 3, "USHR": 3, "ULT": 3, "UGE": 3,
    "IEQ": 3, "IGE": 3, "ILT": 3, "INE": 3, "IMAX": 3, "IMIN": 3, "UMAX": 3, "UMIN": 3,
    "IMUL": 3, "UMUL": 3, "ISHL": 3, "ISHR": 3, "USHR": 3, "IADD": 3, "UDIV": 3,
    "MOV": 2, "FRC": 2, "NOT": 2, "INEG": 2, "ITOF": 2, "FTOI": 2, "FTOU": 2, "UTOF": 2,
    "EXP": 2, "LOG": 2, "RSQ": 2, "RCP": 2, "SQRT": 2, "SINCOS": 2,
    "ROUND_NE": 2, "ROUND_NI": 2, "ROUND_PI": 2, "ROUND_Z": 2,
    "DERIV_RTX": 2, "DERIV_RTY": 2, "BREAKC": 1, "CONTINUEC": 1, "DISCARD": 1, "IF": 1,
    "MAD": 4, "MOVC": 4, "IMAD": 4, "UMAD": 4, "SAMPLE": 4, "SAMPLE_C": 4, "SAMPLE_C_LZ": 4,
    "SAMPLE_L": 4, "SAMPLE_D": 4, "SAMPLE_B": 4, "LD": 3, "LD_MS": 4, "RESINFO": 2, "BUFINFO": 2,
    "DCL_INPUT": 1, "DCL_OUTPUT": 1, "DCL_SAMPLER": 1, "DCL_RESOURCE": 1, "DCL_CONSTANT_BUFFER": 1,
    "DCL_INPUT_PS": 1, "DCL_TEMPS": 0, "DCL_GLOBAL_FLAGS": 0, "DCL_INDEXABLE_TEMP": 1, "DCL_INDEX_RANGE": 1,
    "DCL_INPUT_SGV": 1, "DCL_INPUT_SIV": 1, "DCL_INPUT_PS_SGV": 1, "DCL_INPUT_PS_SIV": 1,
    "DCL_OUTPUT_SGV": 1, "DCL_OUTPUT_SIV": 1,
    "CUSTOMDATA": 0, "RET": 0, "NOP": 0, "ELSE": 0, "ENDIF": 0, "LOOP": 0, "ENDLOOP": 0, "BREAK": 0,
    "CONTINUE": 0, "SWITCH": 0, "ENDSWITCH": 0, "CASE": 0, "DEFAULT": 0, "EMIT": 0, "CUT": 0,
}

class P:
    def __init__(self, dwords):
        self.d = dwords
        self.i = 0

    def u32(self):
        v = self.d[self.i]
        self.i += 1
        return v

INTEGER_OPS = {"ishl","ishr","iadd","imul","imad","iaddc","iand","ior","ixor","inot",
               "ubfe","ibfe","bfi","ilt","ige","ieq","ine","ineg","iadd3","umin","umax","imax","imin"}

def operand(p, ncomp_hint=None, int_imm=False):
    tok = p.u32()
    ext_flag = bool(tok & 0x80000000)   # 扩展操作数：基址字段仍可解，扩展修饰词待解
    ncomp = tok & 0x3            # 0=0,1=1comp,2=4comp,3=N
    sel = (tok >> 2) & 0x3        # 0=mask,1=swizzle,2=select1
    otype = (tok >> 12) & 0xFF
    idxdim = (tok >> 20) & 0x3   # 官方 mask 0x00300000 / shift 20（只有 2 bit）
    irep = [(tok >> 22) & 0x7, (tok >> 25) & 0x7, (tok >> 28) & 0x7]
    suffix = ""
    if ncomp == 2:
        if sel == 1:
            sw = [(tok >> 4) & 3, (tok >> 6) & 3, (tok >> 8) & 3, (tok >> 10) & 3]
            suffix = "." + "".join(SWZ[x] for x in sw)
        elif sel == 0:
            m = (tok >> 4) & 0xF
            suffix = "." + "".join(MASK[i] for i in range(4) if m & (1 << i))
        elif sel == 2:
            suffix = "." + SWZ[(tok >> 4) & 0x3]

    name = OT.get(otype, f"op{otype}")
    idx = []
    extra_imm = []
    if otype in (4, 5):  # IMMEDIATE32 / IMMEDIATE64
        n = 1 if ncomp == 1 else (2 if ncomp == 0 else 4)
        if otype == 4:
            for _ in range(n):
                extra_imm.append(p.u32())
            if int_imm:   # 整数指令的立即数是整数语义，按 float 打印会把 3 显示成 4.2e-45
                return f"({', '.join(str(x) for x in extra_imm)})"
            vals = [struct.unpack("<f", struct.pack("<I", x))[0] for x in extra_imm]
            return f"({', '.join(f'{v:g}' for v in vals)})"
        else:
            for _ in range(n*2): p.u32()
            return "(imm64)"
    ext_mod = ""
    if ext_flag:
        # 扩展操作数 token：bits0-5 = 类型（1=MODIFIER），bits6-9 = 修饰词
        et = p.u32()
        if (et & 0x3F) == 1:
            ext_mod = {0: "", 1: "-", 2: "abs", 3: "-abs"}.get((et >> 6) & 0xF, f"mod{(et >> 6) & 0xF}_")
    # 索引
    for k in range(idxdim):
        rep = irep[k]
        if rep == 0:
            idx.append(str(p.u32()))
        elif rep == 1:
            p.u32(); p.u32(); idx.append("imm64")
        elif rep == 2:
            idx.append(operand(p))
        elif rep == 3:
            # IMMEDIATE32_PLUS_RELATIVE：先 imm32，再跟相对寄存器操作数（gpu 侧即 cb[r + imm]）
            imm = p.u32()
            rel = operand(p)
            idx.append(f"{rel}+{imm}" if imm else rel)
        elif rep == 4:
            p.u32(); p.u32()
            idx.append(operand(p) + "+imm64")
        else:
            idx.append(str(p.u32()))
    regprefix = {"TEMP": "r", "INPUT": "v", "OUTPUT": "o", "INDEXABLE_TEMP": "x",
                 "SAMPLER": "s", "RESOURCE": "t", "UNORDERED_ACCESS_VIEW": "u",
                 "IMMEDIATE_CONSTANT_BUFFER": "l", "CONSTANT_BUFFER": "cb"}.get(name, name.lower())
    if name == "CONSTANT_BUFFER":
        s = f"cb{idx[0]}[{idx[1]}]" if len(idx) > 1 else f"cb{idx[0]}"
    elif name == "INPUT" and otype == 1:
        s = f"v{idx[0]}" if idx else "v?"
    elif name in ("TEMP", "OUTPUT", "SAMPLER", "RESOURCE", "UNORDERED_ACCESS_VIEW", "INDEXABLE_TEMP"):
        s = f"{regprefix}{idx[0]}" if idx else regprefix
    elif name == "IMMEDIATE_CONSTANT_BUFFER":
        s = f"l({idx[0]})" if idx else "l(?)"
    elif name == "NULL":
        s = "null"
    else:
        s = name.lower() + ("[" + "][".join(idx) + "]" if idx else "")
    return ext_mod + s + suffix

def disasm(data_dwords, major):
    p = P(data_dwords)
    ver = p.u32()
    length = p.u32()
    out = []
    notes = []
    while p.i < length:
        start = p.i
        tok = p.u32()
        opcode = tok & 0x7FF
        ilen = (tok >> 24) & 0x7F
        ext = (tok >> 31) & 1
        name = OPS.get(opcode, f"op{opcode}")
        sat = "sat " if (tok >> 13) & 1 else ""
        if ext:
            # SM5 extended opcode：未实现，跳到下一条（长度含 token 本身）
            p.i = start + ilen
            out.append(f"; .raw-sm5 {name} len={ilen}")
            notes.append("sm5_ext")
            continue
        n = COUNT.get(name)
        try:
            if n is None:
                raise ValueError("unknown operand count")
            ops = [operand(p, int_imm=(name.lower() in INTEGER_OPS)) for _ in range(n)]
            if p.i - start > ilen:
                raise ValueError(f"consumed {p.i-start} > len {ilen}")
            extra = []
            while p.i - start < ilen:     # 声明类指令尾部的语义/模式 dword
                extra.append(p.d[p.i]); p.i += 1
            line = f"{name.lower().replace('_','')} {sat}{', '.join(ops)}"
            if extra:
                line += "  ; extra=" + ",".join(str(x) for x in extra)
            out.append(line.strip())
        except Exception as e:
            p.i = start + ilen if ilen else start + 1
            dwords = data_dwords[start:p.i]
            out.append(f"; .raw {name} len={ilen} dwords={[hex(x) for x in dwords]}")
            notes.append(str(e))
    return out, notes, length

def load(path):
    b = open(path, "rb").read()
    n = struct.unpack_from("<I", b, 28)[0]
    offs = struct.unpack_from("<%dI" % n, b, 32)
    for o in offs:
        if b[o:o+4] in (b"SHDR", b"SHEX"):
            size = struct.unpack_from("<I", b, o+4)[0]
            raw = b[o+8:o+8+size]
            dwords = list(struct.unpack_from("<%dI" % (size//4), raw, 0))
            tok = dwords[0]
            return dwords, (tok >> 4) & 0xF, (tok >> 16) & 0xFFFF
    return None, None, None

if __name__ == "__main__":
    path = sys.argv[1]
    dw, major, ptype = load(path)
    print(f"# {os.path.basename(path)}  program_type={ptype} sm{major}.0 dwords={len(dw)}")
    if major != 4:
        print("# SM5 暂不解码")
        sys.exit(0)
    lines, notes, length = disasm(dw, major)
    for i, l in enumerate(lines):
        print(f"{i:4d}  {l}")
    raw = sum(1 for l in lines if l.startswith("; .raw"))
    print(f"# instructions={len(lines)} raw_fallback={raw} declared_len={length}")
