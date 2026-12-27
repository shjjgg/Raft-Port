#!/usr/bin/env python3
"""DXBC(SM4) → HLSL 直译 lifter（无 wine 路线第 2 步）。
把 dxbc_disasm 的结构化指令流提升为可编译的 HLSL 函数（寄存器级直译：r0..rN 为 float4，逐条语句保留原语义）。
用法:
  python3 lift_hlsl.py <shader名子串> [outdir]          # 解出该 shader 所有 DXBC 段并 lift + glslang 语法校验
  python3 lift_hlsl.py --dxbc <file.dxbc> [outdir]
"""
import os, sys, glob, subprocess

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dxbc_disasm as D

COMP = "xyzw"

HELPERS = r"""
float4 _bitand(float4 a, float4 b){ uint4 ua=asuint(a), ub=asuint(b); uint4 ah=ua>>1, bh=ub>>1; return asfloat(((ah+bh)-(ah^bh)) + (ua-(ah<<1))*(ub-(bh<<1))); }
float4 _bitor(float4 a, float4 b){ uint4 ua=asuint(a), ub=asuint(b); uint4 ah=ua>>1, bh=ub>>1; uint4 m=((ah+bh)-(ah^bh)) + (ua-(ah<<1))*(ub-(bh<<1)); return asfloat((ua^ub)+m); }
float4 _bitxor(float4 a, float4 b){ return asfloat(asuint(a) ^ asuint(b)); }
float4 _bitnot(float4 a){ return asfloat(asuint(a) ^ 0xFFFFFFFFu); }
int4 _toI(float4 x){ return (int4)((int)x.x, (int)x.y, (int)x.z, (int)x.w); }
float4 _fromI(int4 x){ return (float4)((float)x.x, (float)x.y, (float)x.z, (float)x.w); }
float4 _cmplt(float4 a, float4 b){ return asfloat((int4)(a.x<b.x?-1:0, a.y<b.y?-1:0, a.z<b.z?-1:0, a.w<b.w?-1:0)); }
float4 _cmpge(float4 a, float4 b){ return asfloat((int4)(a.x>=b.x?-1:0, a.y>=b.y?-1:0, a.z>=b.z?-1:0, a.w>=b.w?-1:0)); }
float4 _cmpgt(float4 a, float4 b){ return asfloat((int4)(a.x>b.x?-1:0, a.y>b.y?-1:0, a.z>b.z?-1:0, a.w>b.w?-1:0)); }
float4 _cmple(float4 a, float4 b){ return asfloat((int4)(a.x<=b.x?-1:0, a.y<=b.y?-1:0, a.z<=b.z?-1:0, a.w<=b.w?-1:0)); }
float4 _cmpeq(float4 a, float4 b){ return asfloat((int4)(a.x==b.x?-1:0, a.y==b.y?-1:0, a.z==b.z?-1:0, a.w==b.w?-1:0)); }
float4 _cmpne(float4 a, float4 b){ return asfloat((int4)(a.x!=b.x?-1:0, a.y!=b.y?-1:0, a.z!=b.z?-1:0, a.w!=b.w?-1:0)); }
float4 _icmplt(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return asfloat((int4)(x.x<y.x?-1:0, x.y<y.y?-1:0, x.z<y.z?-1:0, x.w<y.w?-1:0)); }
float4 _icmpge(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return asfloat((int4)(x.x>=y.x?-1:0, x.y>=y.y?-1:0, x.z>=y.z?-1:0, x.w>=y.w?-1:0)); }
float4 _icmpeq(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return asfloat((int4)(x.x==y.x?-1:0, x.y==y.y?-1:0, x.z==y.z?-1:0, x.w==y.w?-1:0)); }
float4 _icmpne(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return asfloat((int4)(x.x!=y.x?-1:0, x.y!=y.y?-1:0, x.z!=y.z?-1:0, x.w!=y.w?-1:0)); }
float4 _frc(float4 a){ return frac(a); }
float4 _movc(float4 c, float4 a, float4 b){ return float4(c.x!=0?a.x:b.x, c.y!=0?a.y:b.y, c.z!=0?a.z:b.z, c.w!=0?a.w:b.w); }
"""

BIN = {"add": "+", "mul": "*", "div": "/"}
UN = {"sqrt": "sqrt", "rsq": "rsqrt", "exp": "exp", "log": "log", "abs": "abs", "saturate": "saturate",
      "round_ne": "round", "round_ni": "round", "round_pi": "ceil", "round_z": "trunc", "frc": "_frc"}
CMP = {"lt": "_cmplt", "ge": "_cmpge", "gt": "_cmpgt", "le": "_cmple", "eq": "_cmpeq", "ne": "_cmpne"}
ICMP = {"ilt": "_icmplt", "ige": "_icmpge", "ieq": "_icmpeq", "ine": "_icmpne"}
BIT = {"and": "_bitand", "or": "_bitor", "xor": "_bitxor"}


class Lifter:
    def __init__(self, ptype, instrs, out_names):
        self.ptype = ptype
        self.instrs = instrs
        self.out_names = out_names
        self.lines = []
        self.unknown = []
        self.tmp = 0
        self.temps = 0
        self.cb_max = {}
        self.tex = set()
        self.outs = {}
        self.uses_depth = any("SV_Depth" in n for n in out_names)

    # ---------- 读取 ----------
    def sx(self, op):
        expr = self._sx_raw(op)
        if isinstance(expr, str) and (len(expr) > 160 or expr.count("(") > 16):
            t = "_sx%d" % self.tmp
            self.tmp += 1
            self.lines.append("float4 %s = %s;" % (t, expr))
            return t
        return expr

    def _sx_raw(self, op):
        if op.kind == "imm":
            raw = op.raw
            vals = ["asfloat(0x%08xu)" % r for r in raw]
            if len(vals) == 1:
                v = vals[0]
                return "float4(%s, %s, %s, %s)" % (v, v, v, v)
            return "float4(%s)" % ", ".join(vals[:4])
        if op.kind == "icb":
            idx = op.idx[0]
            if isinstance(idx, str):
                inner = idx.strip("[]")
                if "." in inner:
                    b, sw = inner.split(".")
                    inner = "%s.%s" % (b, sw[0])
                return "icb[(int)(%s)]" % inner
            return "icb[%d]" % idx
        if op.kind == "null" or op.base in (None, "null"):
            return "float4(0,0,0,0)"
        s = op.sel4
        if op.base.startswith("cb") and "[" in op.base:
            slot = int(op.base[2:].split("[")[0])
            inner = op.base.split("[", 1)[1][:-1]
            if inner.isdigit():
                reg = int(inner)
                self.cb_max[slot] = max(self.cb_max.get(slot, 0), reg + 1)
            else:
                self.cb_max[slot] = max(self.cb_max.get(slot, 0), 48)
                # 动态 cb 下标：计算 HLSL 整数下标表达式
                import re as _re
                parts = inner.split("+")
                expr_parts = []
                for pp in parts:
                    pp = pp.strip()
                    if pp.isdigit() or (pp.startswith("-") and pp[1:].isdigit()):
                        expr_parts.append(pp)
                    else:
                        swz = pp.split(".")[1] if "." in pp else "x"
                        expr_parts.append("(int)(%s.%s)" % (pp.split(".")[0], swz[0]))
                dyn = "cb%d[%s]" % (slot, "+".join(expr_parts))
                return "%s.%s" % (dyn, s) if s != "xyzw" else dyn
        if op.base.startswith("t") and op.base[1:].isdigit():
            self.tex.add(int(op.base[1:]))
        s = op.sel4
        if s == "xyzw":
            return op.base
        return "%s.%s" % (op.base, s)

    def ix(self, op):
        """整数域操作数：立即数按原始 int 当数值（float 域存放）。"""
        if op.kind == "imm":
            raw = op.raw
            vals = ["%.1f" % float(r if r < 0x80000000 else r - 0x100000000) for r in raw]
            if len(vals) == 1:
                return "float4(%s, %s, %s, %s)" % (vals[0],) * 1 if False else "float4(%s, %s, %s, %s)" % ((vals[0],) * 4)
            return "float4(%s)" % ", ".join(vals[:4])
        return self.sx(op)

    # ---------- 写入 ----------
    def wlanes(self, dst):
        if dst.base == "oDepth":
            return [("oDepth", None)]
        if dst.write is not None:
            return [(COMP[c], i) for i, c in enumerate(dst.write)]
        if dst.sel4 == "xyzw":
            return [(COMP[c], c) for c in range(4)]
        seen = []
        out = []
        for i, ch in enumerate(dst.sel4):
            if ch not in seen:
                seen.append(ch)
                out.append((ch, i))
        return out

    def assign(self, dst, expr):
        if dst.base in (None, "null") or (dst.text and dst.text.startswith("null")):
            return
        w = self.wlanes(dst)
        if dst.base == "oDepth":
            self.lines.append("oDepth = (%s).x;" % expr)
            return
        if w == [(COMP[c], c) for c in range(4)]:
            self.lines.append("%s = %s;" % (dst.base, expr))
            return
        t = "_t%d" % self.tmp
        self.tmp += 1
        self.lines.append("float4 %s = %s;" % (t, expr))
        for ch, lane in w:
            self.lines.append("%s.%s = %s.%s;" % (dst.base, ch, t, COMP[lane]))

    # ---------- 指令 ----------
    def lift(self):
        for it in self.instrs:
            if isinstance(it, str):
                continue
            name, ops = it
            self.emit(name, ops)
        return self.lines

    def emit(self, name, ops):
        name = name.lower()
        if name == "dcl_temps":
            self.temps = max(self.temps, len(ops) if ops else 0)
            return
        if name == "DCL_OUTPUT":
            for o in ops:
                self.outs[o.base] = True
            return
        if name.startswith("dcl_"):
            return
        if name == "nop":
            return
        if name == "ret":
            self.lines.append("return %s;" % ("oDepth" if self.uses_depth and "o0" not in self.outs else "o0"))
            return
        if name == "if":
            self.lines.append("if ((%s).x != 0) {" % self.sx(ops[0]))
            return
        if name == "else":
            self.lines.append("} else {")
            return
        if name == "endif":
            self.lines.append("}")
            return
        if name == "loop":
            self.lines.append("while (true) {")
            return
        if name == "endloop":
            self.lines.append("}")
            return
        if name == "breakc":
            self.lines.append("if ((%s).x != 0) break;" % self.sx(ops[0]))
            return
        if name == "break":
            self.lines.append("break;")
            return
        if name == "continue":
            self.lines.append("continue;")
            return
        if name == "continuec":
            self.lines.append("if ((%s).x != 0) continue;" % self.sx(ops[0]))
            return
        if name == "discard":
            self.lines.append("discard;")
            return
        if name == "mov":
            self.assign(ops[0], self.sx(ops[1]))
            return
        if name in BIN:
            a, b = self.sx(ops[1]), self.sx(ops[2])
            self.assign(ops[0], "(%s %s %s)" % (a, BIN[name], b))
            return
        if name == "mad":
            self.assign(ops[0], "mad(%s, %s, %s)" % (self.sx(ops[1]), self.sx(ops[2]), self.sx(ops[3])))
            return
        if name in ("min", "max"):
            self.assign(ops[0], "%s(%s, %s)" % (name.lower(), self.sx(ops[1]), self.sx(ops[2])))
            return
        if name in UN:
            self.assign(ops[0], "%s(%s)" % (UN[name], self.sx(ops[1])))
            return
        if name == "neg":
            self.assign(ops[0], "(-(%s))" % self.sx(ops[1]))
            return
        if name == "rcp":
            self.assign(ops[0], "(1.0 / (%s))" % self.sx(ops[1]))
            return
        if name in CMP:
            self.assign(ops[0], "%s(%s, %s)" % (CMP[name], self.sx(ops[1]), self.sx(ops[2])))
            return
        if name in ICMP:
            self.assign(ops[0], "%s(%s, %s)" % (ICMP[name], self.ix(ops[1]), self.ix(ops[2])))
            return
        if name in BIT:
            self.assign(ops[0], "%s(%s, %s)" % (BIT[name], self.sx(ops[1]), self.sx(ops[2])))
            return
        if name == "not":
            self.assign(ops[0], "_bitnot(%s)" % self.sx(ops[1]))
            return
        if name in ("iadd", "isub", "imul", "imad"):
            a, b = self.ix(ops[1]), self.ix(ops[2])
            if name == "imad":
                c = self.ix(ops[3])
                self.assign(ops[0], "_fromI(_toI(%s) * _toI(%s) + _toI(%s))" % (a, b, c))
            elif name == "iadd":
                self.assign(ops[0], "_fromI(_toI(%s) + _toI(%s))" % (a, b))
            elif name == "isub":
                self.assign(ops[0], "_fromI(_toI(%s) - _toI(%s))" % (a, b))
            else:
                self.assign(ops[0], "_fromI(_toI(%s) * _toI(%s))" % (a, b))
            return
        if name == "ftoi":
            self.assign(ops[0], "_fromI(_toI(%s))" % self.sx(ops[1]))
            return
        if name in ("itof", "utof"):
            self.assign(ops[0], self.sx(ops[1]))
            return
        if name in ("dp2", "dp3", "dp4"):
            n = int(name[2])
            a, b = self.sx(ops[1]), self.sx(ops[2])
            terms = ["(%s.%s * %s.%s)" % (a, COMP[k], b, COMP[k]) for k in range(n)]
            s = "(" + " + ".join(terms) + ")"
            self.assign(ops[0], "float4(%s, %s, %s, %s)" % (s, s, s, s))
            return
        if name == "movc":
            self.assign(ops[0], "_movc(%s, %s, %s)" % (self.sx(ops[1]), self.sx(ops[2]), self.sx(ops[3])))
            return
        if name == "sincos":
            d0, d1, src = ops[0], ops[1], ops[2]
            s = self.sx(src)
            w0 = self.wlanes(d0)
            w1 = self.wlanes(d1)
            for (ch, lane), (ch1, lane1) in zip(w0, w1):
                t = "_sc%d" % self.tmp
                self.tmp += 1
                self.lines.append("float %s_s, %s_c;" % (t, t))
                self.lines.append("sincos((%s).%s, %s_s, %s_c);" % (s, COMP[lane], t, t))
                if d0.base not in (None, "null") and not str(d0.text).startswith("null"):
                    self.lines.append("%s.%s = %s_s;" % (d0.base, ch, t))
                if d1.base not in (None, "null") and not str(d1.text).startswith("null"):
                    self.lines.append("%s.%s = %s_c;" % (d1.base, ch1, t))
            return
        if name in ("deriv_rtx", "ddx"):
            self.assign(ops[0], "ddx(%s)" % self.sx(ops[1]))
            return
        if name in ("deriv_rty", "ddy"):
            self.assign(ops[0], "ddy(%s)" % self.sx(ops[1]))
            return
        if name in ("deriv_rtx_coarse", "ddx_coarse"):
            self.assign(ops[0], "ddx(%s)" % self.sx(ops[1]))
            return
        if name in ("sample_c_lz", "sample_c"):
            res = ops[2].base if ops[2].base else "t0"
            ti = int(res[1:]) if res[1:].isdigit() else 0
            self.tex.add(ti)
            self.assign(ops[0], "tex2D(_T%d, (%s).xy)" % (ti, self.sx(ops[1])))
            return
        if name == "ishl":
            a, b = self.ix(ops[1]), self.ix(ops[2])
            self.assign(ops[0], "_fromI(_toI(%s) << (_toI(%s) & 31))" % (a, b))
            return
        if name == "ftou":
            self.assign(ops[0], "_fromI(max(_toI(%s), 0))" % self.sx(ops[1]))
            return
        if name in ("sample", "sample_l", "sample_b", "sample_d"):
            res = ops[2].base
            ti = int(res[1:]) if res[1:].isdigit() else 0
            self.tex.add(ti)
            coord = self.sx(ops[1])
            self.assign(ops[0], "tex2D(_T%d, (%s).xy)" % (ti, coord))
            return
        if name == "ld":
            res = ops[2].base
            ti = int(res[1:]) if res[1:].isdigit() else 0
            self.tex.add(ti)
            coord = self.sx(ops[1])
            self.assign(ops[0], "_T%d.Load(int3((int2)((%s).xy), 0))" % (ti, coord))
            return
        self.unknown.append("%s %s" % (name, ", ".join(o.text for o in ops)))


def lift_chunk(path):
    data = open(path, "rb").read()
    ch = D.parse_chunks(data)
    shex = ch.get("SHDR") or ch.get("SHEX")
    ptype, ins = D.disasm_program(shex, None, None)
    outs = []
    if "OSGN" in ch:
        try:
            outs = [x["name"] for x in D.parse_sig(ch["OSGN"])]
        except Exception:
            outs = []
    lf = Lifter(ptype, ins, outs)
    import re
    for it in ins:
        if isinstance(it, str):
            if it.startswith("dcl_temps"):
                lf.temps = max(lf.temps, int(it.split()[1]))
            elif it.startswith("dcl_output"):
                m = re.search(r"dcl_output\w*\s+(o\w+)", it)
                if m:
                    lf.outs[m.group(1)] = True
    if not lf.outs:
        lf.outs["o0"] = True
    body = lf.lift()
    return ptype, lf, body, outs


def build_source(lf, body):
    decl = []
    for slot in sorted(lf.cb_max):
        decl.append("float4 cb%d[%d];" % (slot, lf.cb_max[slot]))
    for t in sorted(lf.tex):
        decl.append("sampler2D _T%d;" % t)
    decl.append("float4 icb[64];")
    head = []
    for k in range(0, 8):
        head.append("  float4 v%d = float4(0,0,0,0);" % k)
    for k in range(lf.temps if not lf.temps else max(lf.temps, 4)):
        head.append("  float4 r%d = float4(0,0,0,0);" % k)
    for o in sorted(lf.outs):
        if o.startswith("o") and o != "oDepth":
            head.append("  float4 %s = float4(0,0,0,0);" % o)
    head.append("  float oDepth = 0;")
    if lf.uses_depth:
        sig = "float main() : SV_Depth {"
    else:
        sig = "float4 main() : SV_Target {"
    src = "\n".join([HELPERS] + decl + [sig] + head + ["  " + l for l in body] + ["}"])
    return src


def glslang(src, outspv):
    tmp = outspv + ".hlsl"
    open(tmp, "w").write(src)
    p = subprocess.run(["glslangValidator", "-D", "-V", "-S", "frag", "-e", "main", "-o", outspv, tmp],
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    return p.returncode, p.stdout.decode("latin1", "replace")


def run_batch(outdir="/tmp/lift_all"):
    import extract_dxbc as EX, re
    os.makedirs(outdir, exist_ok=True)
    needed = set()
    for f in glob.glob("/home/user/RaftPort/Assets/Shader/*.shader"):
        t = open(f, encoding="utf-8", errors="ignore").read()
        if "DummyShaderTextExporter" not in t:
            continue
        m = re.search(r'^Shader\s+"([^"]+)"', t, re.M)
        if m:
            needed.add(m.group(1))
    print("placeholders still needing translation:", len(needed))
    tot = ok = bad = unk_progs = 0
    fails = []
    unknown_ops = {}
    for name, d in EX.iter_shaders():
        if name not in needed:
            continue
        try:
            raw = EX.decompress(d)
        except Exception:
            continue
        chunks = EX.dxbc_chunks(raw)
        base = name.replace("/", "_").replace(" ", "_").replace("(", "").replace(")", "")[:80]
        for k, c in enumerate(chunks):
            tot += 1
            fn = os.path.join(outdir, "%s__%d.dxbc" % (base, k))
            open(fn, "wb").write(c)
            try:
                ptype, lf, body, outs = lift_chunk(fn)
                src = build_source(lf, body)
                rc, log = glslang(src, fn.replace(".dxbc", ".spv"))
            except Exception as e:
                rc, log, lf = 9, str(e), None
            for u in (lf.unknown if lf else []):
                op = u.split()[0]
                unknown_ops[op] = unknown_ops.get(op, 0) + 1
                unk_progs += 1
            if rc == 0:
                ok += 1
            else:
                bad += 1
                fails.append((base, k, (log or "").strip().splitlines()[:3]))
    print("TOTAL chunks=%d OK=%d FAIL=%d unknown_op_uses=%d" % (tot, ok, bad, unk_progs))
    print("unknown ops:", dict(sorted(unknown_ops.items(), key=lambda x: -x[1])[:20]))
    for b, k, lg in fails[:25]:
        print("FAIL", b, k, " | ".join(l.replace("ERROR: ", "") for l in lg)[:200])


def main():
    if len(sys.argv) > 1 and sys.argv[1] == "--all":
        run_batch(); return
    args = [a for a in sys.argv[1:]]
    outdir = "/tmp/lift_out"
    if args and args[0] == "--dxbc":
        files = [args[1]]
        args = args[2:]
    else:
        pat = args[0]
        outdir = args[1] if len(args) > 1 else outdir
        os.makedirs(outdir, exist_ok=True)
        files = None
        for f in sorted(glob.glob(os.path.join(D.DATA if hasattr(D, "DATA") else "/home/user/RaftRes2/extract/Raft/Raft_Data", "*.assets"))):
            pass
        # 复用 extract_dxbc 的遍历
        import extract_dxbc as EX
        for name, d in EX.iter_shaders():
            if pat.lower() in name.lower():
                raw = EX.decompress(d)
                chunks = EX.dxbc_chunks(raw)
                base = name.replace("/", "_").replace(" ", "_").replace("(", "").replace(")", "")
                files = []
                for k, c in enumerate(chunks):
                    fn = os.path.join(outdir, "%s__%d.dxbc" % (base, k))
                    open(fn, "wb").write(c)
                    files.append(fn)
                print("shader", name, "chunks", len(chunks))
                break
        if files is None:
            print("not found"); return
    os.makedirs(outdir, exist_ok=True)
    bad = 0
    for f in files:
        ptype, lf, body, outs = lift_chunk(f)
        src = build_source(lf, body)
        base = os.path.basename(f).replace(".dxbc", "")
        open(os.path.join(outdir, base + ".hlsl"), "w").write(src)
        rc, log = glslang(src, os.path.join(outdir, base + ".spv"))
        status = "OK" if rc == 0 else "COMPILE_FAIL"
        if rc != 0: bad += 1
        print("%-46s %-3s unknowns=%d %s" % (base, ptype, len(lf.unknown), status))
        for u in lf.unknown[:6]:
            print("      ?? %s" % u)
        if rc != 0:
            print("\n".join("      " + l for l in log.strip().splitlines()[:6]))
    print("done files=%d bad=%d" % (len(files), bad))


if __name__ == "__main__":
    main()