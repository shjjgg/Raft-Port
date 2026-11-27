"""DXBC shader VM — 执行我们自己反汇编出的文本 asm，作为重建 HLSL 的数值基准。

为什么要有它：HLSL 重建是"人读指令流再手写"，只能靠像素比对发现抄错。没有 GPU、没有 Unity license
时，唯一的严格办法是把原指令流真正跑起来，拿到与重建实现可逐位比较的数值。

输入是 Evidence/disasm 下的 .asm（本仓 dxbc_disasm.py 的输出格式），不是二进制再解析一遍——
文本 asm 已经是自校验过的（每条长度字段与实际消费一致），反向解析它相当于做了次 round-trip 校验。

用法：
    vm = VM.from_asm(path, textures={0: img, 1: img, ...})
    out = vm.run(inputs={"v1": [u, v, 0, 0], "v2": [nx, ny, nz, 0], ...},
                 cbuffers={0: cb0, 1: cb1, 2: cb2, 3: cb3, 4: cb4})
"""

import re
import numpy as np

SWZ = {"x": 0, "y": 1, "z": 2, "w": 3}

TOKEN_RE = re.compile(r"^\s*(\d+)\s+(.*?)\s*$")
COMMENT_RE = re.compile(r";.*$")


def _fill(vals):
    """立即数补足到 4 分量：DXBC 里 (0.5) 等价于 (0.5,0.5,0.5,0.5)。"""
    if len(vals) == 0:
        return np.zeros(4, dtype=np.float64)
    if len(vals) == 1:
        return np.full(4, vals[0], dtype=np.float64)
    out = np.zeros(4, dtype=np.float64)
    out[: len(vals)] = vals
    return out


def split_top(text):
    """按顶层逗号切分，不切开立即数括号里的逗号。"""
    out, depth, cur = [], 0, ""
    for ch in text:
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
        if ch == "," and depth == 0:
            out.append(cur)
            cur = ""
        else:
            cur += ch
    out.append(cur)
    return [x.strip() for x in out if x.strip() != ""]


def parse_operand(tok, vm):
    tok = tok.strip()
    if not tok:
        raise ValueError("empty operand")
    neg = False
    absolute = False
    while True:
        if tok.startswith("-"):
            neg = not neg
            tok = tok[1:]
        elif tok.startswith("abs"):
            absolute = True
            tok = tok[3:]
        elif tok.startswith("|"):
            absolute = True
            tok = tok[1:].rstrip("|")
        else:
            break

    if tok.startswith("("):
        inner = tok.strip("()")
        vals = [float(x) for x in inner.split(",")] if inner else []
        val = _fill(vals)
        if absolute:
            val = np.abs(val)
        return -val if neg else val

    m = re.match(r"cb(\d)\[r(\d+)\.([xyzw])(?:\+(\d+))?\](\.[xyzw]{1,4})?", tok)
    if m:
        # cb5[r1.x+3]：动态索引 = 该寄存器分量的整数值 + 立即偏移（DXBC 相对寻址）
        base = vm.regs[f"r{m.group(2)}"][SWZ[m.group(3)]]
        row = vm.cbuffers[int(m.group(1))][int(round(float(base))) + int(m.group(4) or 0)]
        swz = m.group(5)[1:] if m.group(5) else "xyzw"
    else:
        m = re.match(r"cb(\d)\[(\d+)\](\.[xyzw]{1,4})?", tok)
        if m:
            row = vm.cbuffers[int(m.group(1))][int(m.group(2))]
            swz = m.group(3)[1:] if m.group(3) else "xyzw"
        else:
            m = re.match(r"(\w+)(\.[xyzw]{1,4})?", tok)
            if not m:
                raise ValueError(f"bad operand {tok!r}")
            name, swzpart = m.group(1), m.group(2)
            swz = swzpart[1:] if swzpart else "xyzw"
            if re.fullmatch(r"r\d+", name):
                row = vm.regs[name]
            elif re.fullmatch(r"v\d+", name):
                row = vm.inputs[name]
            elif re.fullmatch(r"o\d+", name):
                row = vm.outputs[name]
            else:
                raise ValueError(f"unknown register {name!r}")

    idx = [SWZ[c] for c in swz]
    val = row[idx].astype(np.float64)
    if len(val) < 4:  # 目标 4 分量时按 DXBC 规则复制最后一位
        pad = np.full(4 - len(val), val[-1])
        val = np.concatenate([val, pad])
    if absolute:
        val = np.abs(val)
    return -val if neg else val


def parse_dest(tok, vm):
    m = re.match(r"(\w+)(?:\[(\d+)\])?(\.[xyzw]{1,4})?", tok.strip())
    if not m:
        raise ValueError(f"bad dest {tok!r}")
    name, index, swz = m.group(1), m.group(2), m.group(3)
    mask = [SWZ[c] for c in (swz[1:] if swz else "xyzw")]
    if name == "null":
        return None, mask          # 目的操作数被丢弃（编译器常留 imul null 之类的死代码）
    if re.fullmatch(r"r\d+", name):
        row = vm.regs[name]
    elif re.fullmatch(r"o\d+", name):
        row = vm.outputs[name]
    else:
        raise ValueError(f"unknown dest {name!r}")
    return row, mask


def store(dest, mask, val):
    """写目的寄存器；dest 为 None（null 目的）时整条指令不落地，但源仍被求值。"""
    if dest is None:
        return
    for comp in mask:
        dest[comp] = val[comp]


def sample_bilinear(tex, uv):
    """点采样=双线性、边界 clamp。原地与 twin 实现共用同一套采样，避免把采样差异算进 shader 差异。"""
    h, w = tex.shape[:2]
    x = min(max(uv[0], 0.0), 1.0) * (w - 1)
    y = min(max(uv[1], 0.0), 1.0) * (h - 1)
    x0, y0 = int(np.floor(x)), int(np.floor(y))
    x1, y1 = min(x0 + 1, w - 1), min(y0 + 1, h - 1)
    fx, fy = x - x0, y - y0
    top = tex[y0, x0] * (1 - fx) + tex[y0, x1] * fx
    bot = tex[y1, x0] * (1 - fx) + tex[y1, x1] * fx
    return top * (1 - fy) + bot * fy


class VM:
    def __init__(self, ops):
        self.ops = ops
        self.regs = {}
        self.inputs = {}
        self.outputs = {}
        self.cbuffers = {}
        self.textures = {}
        self.samplers = {}
        self.discarded = False

    @classmethod
    def from_asm(cls, path):
        ops = []
        for line in open(path, encoding="utf-8"):
            line = COMMENT_RE.sub("", line)
            m = TOKEN_RE.match(line)
            if not m:
                continue
            idx, text = int(m.group(1)), m.group(2).strip()
            if not text:
                continue
            parts = split_top(text)
            ophead = parts[0].split()
            opname, sat = ophead[0], "sat" in ophead[1:]
            ctl = opname in ("if", "else", "endif", "ret", "discard")
            ops.append({"idx": idx, "op": opname, "sat": sat,
                        "dest": None if ctl else parts[0].split()[-1],
                        "srcs": parts[0].split()[1:] if ctl else parts[1:]})
        return cls(ops)

    def _reset(self):
        for i in range(12):
            self.regs[f"r{i}"] = np.zeros(4)
        for i in range(1, 5):
            self.inputs[f"v{i}"] = np.zeros(4)
        self.outputs = {f"o{i}": np.zeros(4) for i in range(8)}  # VS 侧 o0..o5 都要能写
        self.discarded = False

    def run(self, inputs=None, cbuffers=None, textures=None, samplers=None, trace_idx=None):
        self._reset()
        if inputs:
            for k, v in inputs.items():
                arr = np.zeros(4)
                arr[: len(v)] = v
                self.inputs[k] = arr
        if cbuffers:
            for k, v in cbuffers.items():
                self.cbuffers[k] = np.asarray(v, dtype=np.float64)
        self.textures = textures or {}
        self.samplers = samplers or {}

        active_stack = []
        for op in self.ops:
            name = op["op"]
            active = all(active_stack) if active_stack else True

            if name in ("dclconstantbuffer", "dclsampler", "dclresource", "dclinputps",
                        "dcloutput", "dcltemps", "dclinput", "dcltemptemps",
                        "dcloutputsiv", "dclinputsiv", "dcloutputsgv", "dclresource_structured",
                        "dclinputsgv", "dclinputsiv"):
                continue
            if name == "if":
                cond = parse_operand(op["srcs"][0], self)[0] != 0
                active_stack.append(cond and active)
                continue
            if name == "else":
                outer = all(active_stack[:-1]) if len(active_stack) > 1 else True
                active_stack[-1] = (not active_stack[-1]) and outer
                continue
            if name == "endif":
                active_stack.pop()
                continue
            if name == "ret":
                break
            if not active:
                continue

            if name == "discard":
                cond = parse_operand(op["srcs"][0], self)[0] != 0
                if cond:
                    self.discarded = True
                continue

            dest, mask = parse_dest(op["dest"], self)

            if name in ("sample", "samplel", "ld"):
                coord = parse_operand(op["srcs"][0], self)
                res = op["srcs"][1]
                texid = int(re.search(r"t(\d+)", res).group(1))
                val = self._sample(texid, (coord[0], coord[1]))
                if op["sat"]:
                    val = np.clip(val, 0.0, 1.0)
                store(dest, mask, val)
                if trace_idx is not None and op["idx"] in trace_idx:
                    trace_idx[op["idx"]] = {k: v.copy() for k, v in self.regs.items()}
                continue

            srcs = [parse_operand(s, self) for s in op["srcs"]]

            if name == "add":
                val = srcs[0] + srcs[1]
            elif name == "mul":
                val = srcs[0] * srcs[1]
            elif name == "mad":
                val = srcs[0] * srcs[1] + srcs[2]
            elif name == "min":
                val = np.minimum(srcs[0], srcs[1])
            elif name == "max":
                val = np.maximum(srcs[0], srcs[1])
            elif name == "mov":
                val = srcs[0].copy()
            elif name == "movc":
                # DXBC movc 是逐分量的：src0 第 i 个分量为真才取 src1 的第 i 个分量
                val = np.where(srcs[0] != 0, srcs[1], srcs[2])
            elif name == "eq":
                val = np.where(srcs[0] == srcs[1], 1.0, 0.0)
            elif name == "lt":
                val = np.where(srcs[0] < srcs[1], 1.0, 0.0)
            elif name == "dp2":
                val = np.full(4, srcs[0][0] * srcs[1][0] + srcs[0][1] * srcs[1][1])
            elif name == "dp3":
                val = np.full(4, float(np.dot(srcs[0][:3], srcs[1][:3])))
            elif name == "dp4":
                val = np.full(4, float(np.dot(srcs[0], srcs[1])))
            elif name == "iadd":
                val = np.full(4, float(int(round(srcs[0][0])) + int(round(srcs[1][0]))))
            elif name == "ishl":
                val = np.full(4, float(int(round(srcs[0][0])) << int(round(srcs[1][0]))))
            elif name == "imul":
                val = np.full(4, float(int(round(srcs[0][0])) * int(round(srcs[1][0]))))
            elif name == "rsq":
                val = np.full(4, 1.0 / np.sqrt(srcs[0][0]) if srcs[0][0] > 0 else np.inf)
            elif name == "div":
                with np.errstate(divide="ignore", invalid="ignore"):
                    val = np.where(srcs[1] != 0, srcs[0] / srcs[1], np.inf)
            elif name == "log":
                val = np.full(4, np.log(srcs[0][0]) if srcs[0][0] > 0 else -np.inf)
            elif name == "exp":
                val = np.full(4, np.exp(srcs[0][0]))
            else:
                raise NotImplementedError(f"opcode {name} at idx {op['idx']}")

            if op["sat"]:
                val = np.clip(val, 0.0, 1.0)
            store(dest, mask, val)
            if trace_idx is not None and op["idx"] in trace_idx:
                trace_idx[op["idx"]] = {k: v.copy() for k, v in self.regs.items()}
        return self.outputs["o0"], self.discarded

    def _sample(self, texid, uv):
        tex = self.textures.get(texid)
        if tex is None:
            return np.array([1.0, 1.0, 1.0, 1.0])
        return sample_bilinear(tex, uv)
