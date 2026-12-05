"""把反编译出的 HLSL 按「原始 SubShader/Pass 结构 + 原始渲染状态」装配成 ShaderLab。

与 hlsl_to_shaderlab.py（v1，单 pass、状态默认）的区别：
1. pass 数量、顺序、pass 名、pass tag、SubShader tag 全部取 Evidence/Shaders_STATE/<stem>.json；
2. Blend/ZWrite/ZTest/Cull/Offset/ZClip/AlphaToMask 逐项按序列化数值映射，映射表外的值不猜，
   写注释并保留 Unity 默认；
3. 每个 pass 取该 pass 的第一个 VS/PS 变体（基变体），keyword 组合写在注释里，不虚构 multi_compile。

用法：python3 tools/assemble_shader.py --stem GlassWater --name GlassWater
"""
import argparse, json, re, sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import decompile_batch as db
import hlsl_to_shaderlab as H

ROOT = Path(__file__).resolve().parent.parent
HLSL = ROOT / "Evidence/HLSL_all"
STATE = ROOT / "Evidence/Shaders_STATE"
META = ROOT.parent / "Raft/Evidence/Shaders"

BLEND = {0: "Zero", 1: "One", 2: "DstColor", 3: "SrcColor", 4: "OneMinusDstColor", 5: "SrcAlpha",
         6: "OneMinusSrcColor", 7: "DstAlpha", 8: "OneMinusDstAlpha", 9: "SrcAlphaSaturate",
         10: "OneMinusSrcAlpha"}
BLENDOP = {0: "Add", 1: "Sub", 2: "RevSub", 3: "Min", 4: "Max"}
ZTEST = {1: "Never", 2: "Less", 3: "Equal", 4: "LEqual", 5: "Greater", 6: "NotEqual", 7: "GEqual", 8: "Always"}
CULL = {0: "Off", 1: "Front", 2: "Back"}


def val(x, default=0):
    if isinstance(x, dict):
        return int(round(x.get("val", default)))
    if isinstance(x, (int, float)):
        return int(round(x))
    return default


def tags_list(t):
    """Unity 序列化 tag 结构 -> [(k, v)]"""
    if not t:
        return []
    if isinstance(t, dict):
        t = t.get("tags", [])
    return [(k, v) for k, v in t]


UNITY_BUILTIN = [
    "unity_ObjectToWorld", "unity_WorldToObject", "unity_MatrixVP", "unity_MatrixV",
    "unity_MatrixInvV", "unity_MatrixP", "unity_MatrixInvP", "unity_MatrixITMV",
    "unity_LightmapST", "unity_DynamicLightmapST",
    "unity_SHAr", "unity_SHAg", "unity_SHAb", "unity_SHBr", "unity_SHBg", "unity_SHBb",
    "unity_SHC", "unity_SpecCube0_HDR", "unity_SpecCube1_HDR", "unity_SpecCube0_BoxMin",
    "unity_SpecCube0_BoxMax", "unity_SpecCube0_ProbePosition", "unity_SpecCube1_BoxMin",
    "unity_SpecCube1_BoxMax", "unity_SpecCube1_ProbePosition",
    "glstate_matrix_projection", "glstate_matrix_modelview0", "glstate_lightmodel_ambient",
    "_LightMatrix0", "_WorldSpaceCameraPos", "_WorldSpaceLightPos0",
    "_ProjectionParams", "_ScreenParams", "_ZBufferParams", "_Time", "_SpecColor",
    # 缺这组会直接报 "redefinition of 'unity_XXX' at line N"：它们在
    # UnityShaderVariables.cginc 里已有定义，反编译产物又按 packoffset 声明一次
    "unity_WorldTransformParams", "unity_OcclusionMaskSelector", "unity_LightShadowBias",
    "unity_CameraToWorld", "unity_CameraInvProjection", "unity_WorldToCamera",
    "unity_CameraProjection", "unity_CameraWorldClipPlanes", "unity_SpecCube0", "unity_SpecCube1",
    "unity_AmbientSky", "unity_AmbientEquator", "unity_AmbientGround", "unity_LODFade",
    "unity_ShadowFadeCenterAndType", "unity_ShadowParams", "unity_ShadowSplitSpheres",
    "unity_ShadowSplitSqRadii", "unity_ShadowmapTexture", "unity_LightPosition",
    "unity_LightColor", "unity_LightAtten", "unity_SpotDirection", "unity_FogParams",
    "unity_FogColor", "unity_4LightPosX0", "unity_4LightPosY0", "unity_4LightPosZ0",
    "unity_4LightAtten0", "unity_LightIndices", "unity_StereoMatrixVP",
]
_BUILTIN_RE = "|".join(re.escape(n) for n in UNITY_BUILTIN)
_CB_RE = re.compile(r"(?ms)^[ \t]*cbuffer[ \t]+(\w+)(?:[ \t]*:[ \t]*register\([^)]*\))?[ \t]*\n?[ \t]*\{\n?(.*?)^[ \t]*\};[ \t]*\n?")
_DECL_RE = re.compile(
    r"(?m)^[ \t]*(?:row_major[ \t]+|column_major[ \t]+)?(?:float|half|int|uint|fixed)"
    r"(?:[1-4](?:x[1-4])?)?[ \t]+(?P<name>" + _BUILTIN_RE + r")[ \t]*(?::[ \t]*[^;\n]+)?;[ \t]*\n?"
)


_DECL_RE = re.compile(r"(?m)^(\s*)(float|half)([1-4]?)(\s+)(\w+)\s*;")
_SWZ_RE = re.compile(r"\b(\w+)\.([xyzw]{1,4})\b")


def _swz_need(body):
    """统计每个标识符被 swizzle 访问到的最大分量下标（1..4）。"""
    need = {}
    for m in _SWZ_RE.finditer(body):
        nm, swz = m.group(1), m.group(2)
        if "w" in swz:
            n = 4
        elif "z" in swz:
            n = 3
        elif "y" in swz:
            n = 2
        else:
            n = 1
        if n > need.get(nm, 1):
            need[nm] = n
    return need


def _rhs_need(body):
    """被赋值为 Sample / floatN(...) 的变量，声明分量必须够大，否则 "cannot implicitly convert"。"""
    need = {}
    for m in re.finditer(r"(?m)^\s*(?:float[1-4]?|half[1-4]?)\s+(\w+)\s*=\s*([^;]{0,120});", body):
        nm, rhs = m.group(1), m.group(2)
        n = 1
        if re.search(r"\.Sample|\.Load|float4\s*\(|_pad_cb\d|_uCB\d", rhs):
            n = 4
        elif "float3(" in rhs:
            n = 3
        elif "float2(" in rhs:
            n = 2
        if n > need.get(nm, 1):
            need[nm] = n
    # 先声明后赋值的（float t5; ... t5 = Sample）也要覆盖
    for m in re.finditer(r"(?m)^\s*(?:float[1-4]?|half[1-4]?)\s+(\w+)\s*;", body):
        nm = m.group(1)
        if nm in need:
            continue
        for a in re.finditer(rf"\b{re.escape(nm)}\s*=\s*([^;]{{0,120}});", body):
            rhs = a.group(1)
            n = 1
            if re.search(r"\.Sample|\.Load|float4\s*\(|_pad_cb\d|_uCB\d", rhs):
                n = 4
            elif "float3(" in rhs:
                n = 3
            elif "float2(" in rhs:
                n = 2
            if n > need.get(nm, 1):
                need[nm] = n
    return need


def _decl_map(text):
    d = {}
    for m in re.finditer(r"(?m)^[ \t]*(?:float|half)([1-4]?)(?:x[1-4])?[ \t]+(\w+)[ \t]*[;=]", text):
        n = int(m.group(1) or 1)
        if n > d.get(m.group(2), 0):
            d[m.group(2)] = n
    return d


def _member_types(text):
    d = {}
    for bm in re.finditer(r"(?ms)struct\s+\w+\s*\{(.*?)\};", text):
        for mm in re.finditer(r"(?:float|half)([1-4]?)\s+(\w+)\s*(?::\s*\w+)?\s*;", bm.group(1)):
            d[mm.group(2)] = int(mm.group(1) or 1)
    return d


_SWZ = {"x":1,"y":1,"z":1,"w":1,"r":1,"g":1,"b":1,"a":1}


def _atom_vlen(a, dm, mem):
    """单个原子的分量数：先认 swizzle 的实际长度，再看变量声明，未知返 0。"""
    a = a.strip()
    while a.startswith("(") and a.endswith(")"):
        a = a[1:-1].strip()
    m = re.search(r"\.([xyzwrgba]{1,4})$", a)
    if m and all(c in "xyzwrgba" for c in m.group(1)):
        return len(m.group(1))   # X.SampleGrad(...).wyx 是 3
    m = re.match(r"([A-Za-z_]\w*(?:\[\d+\])?)\.([xyzwrgba]+)$", a)
    if m:
        return len(m.group(2))   # .xyzz 是 4，即便变量本身是 float3
    m = re.match(r"(?:i|o|IN|OUT)\.(\w+)$", a)
    if m and m.group(1) in mem:
        return mem[m.group(1)]
    m = re.match(r"(?:float|half)([1-4])\s*\(", a)
    if m:
        return int(m.group(1))
    m = re.match(r"([A-Za-z_]\w*)\.Sample", a)
    if m:
        return 4
    # 函数调用：exp2 / normalize / lerp / min 这类逐分量函数，宽度取实参最大
    m = re.match(r"[A-Za-z_]\w+\s*\(", a)
    if m and a.endswith(")"):
        inner = a[a.index("(") + 1:-1]
        parts = _split_args(inner)
        vals = [_expr_vlen(x, dm, mem) for x in parts]
        return max(vals) if vals else 4
    m = re.fullmatch(r"[A-Za-z_]\w*", a)
    if m:
        n = m.group(0)
        if n in mem:
            return mem[n]
        if n in dm:
            return dm[n]
        return 0
    return 0


def _expr_vlen(expr, dm, mem):
    """判断表达式分量数。全部原子已知时才给值，否则返回 4（判大不判小）。

    关键：swizzle 必须按字面长度算。t7 声明是 float3，但 t7.xyzz 是 float4，
    早期版本按声明返回 3，于是 float4(t7.xyzz * t7.yzzx) 被再补一个 0，
    变成 5 参构造 —— Grass L127 / Mountains L152 的新报错就是这么来的。
    """
    e = expr.strip()
    while e.startswith("(") and e.endswith(")"):
        e = e[1:-1].strip()
    # 顶层三元/选择表达式：只看 then/else 两支
    if "?" in e and ":" in e:
        q = e.find("?")
        rest = e[q + 1:]
        c = rest.find(":")
        if c < 0:
            return 4
        t, f = rest[:c], rest[c + 1:]
        x, y = _expr_vlen(t, dm, mem), _expr_vlen(f, dm, mem)
        return max(x, y)
    # 顶层二元 + - * /（按优先级从低到高，找最外层最后一次切分）
    for ops in (("+", "-"), ("*", "/")):
        depth = 0
        cut = -1
        for i, ch in enumerate(e):
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
            elif depth == 0 and ch in ops and i > 0:
                cut = i
        if cut > 0:
            x = _expr_vlen(e[:cut], dm, mem)
            y = _expr_vlen(e[cut + 1:], dm, mem)
            if x == 0 or y == 0:
                return 4
            return max(x, y)
    n = _atom_vlen(e, dm, mem)
    return n if n else 4


def _split_args(s):
    parts, cur, d = [], [], 0
    for ch in s:
        if ch in "([{":
            d += 1
        elif ch in ")]}":
            d -= 1
        if ch == "," and d == 0:
            parts.append("".join(cur))
            cur = []
        else:
            cur.append(ch)
    parts.append("".join(cur))
    return parts


def fix_numeric_ctor(text, dm=None):
    """floatN(...) 实参分量和超过 N 时按 xyzw 顺序截断。

    只有全部实参都能判出分量数时才动手；任一实参未知直接跳过，
    避免 r81 那种把合法 float2(a, b) 全砸掉的误伤。
    """
    mem = _member_types(text)
    out, i, n = [], 0, len(text)
    pat = re.compile(r"\b(float|half)([1-4])\s*\(")
    while True:
        m = pat.search(text, i)
        if not m:
            out.append(text[i:])
            break
        start = m.end() - 1
        d, j = 0, start
        while j < n:
            if text[j] == "(":
                d += 1
            elif text[j] == ")":
                d -= 1
                if d == 0:
                    break
            j += 1
        if d != 0:
            out.append(text[i:m.end()])
            i = m.end()
            continue
        N = int(m.group(2))
        parts = _split_args(text[start + 1:j])
        if len(parts) < 2:
            out.append(text[i:j + 1])
            i = j + 1
            continue
        lens = []
        for x in parts:
            # 实参未知时按 0 标记，只要有一个 0 就整体放弃这条
            a = _atom_vlen(x, dm or {}, mem)
            if a == 0:
                lens = None
                break
            lens.append(a)
        if lens is None or sum(lens) <= N:
            out.append(text[i:j + 1])
            i = j + 1
            continue
        newparts, acc = [], 0
        for x, L in zip(parts, lens):
            if acc >= N:
                break
            rem = N - acc
            if L <= rem:
                newparts.append(x.strip())
                acc += L
            else:
                newparts.append(x.strip() + "." + "xyzw"[:rem])
                acc = N
        out.append(text[i:m.start()] + "%s%d(" % (m.group(1), N) + ",".join(newparts) + ")")
        i = j + 1
    return "".join(out)


def fix_if_scalar(text, dm, mem=None):
    """if (floatN expr) 补 .x 变标量。

    HyenaBoss L449 报 if statement conditional expressions must evaluate
    to a scalar：反编译把 float3 比较直接塞进 if，Unity 不接受向量条件。
    """
    if mem is None:
        mem = _member_types(text)
    out, pos = [], 0
    for m in re.finditer(r"\bif\s*\(", text):
        d, j = 0, m.end() - 1
        while j < len(text):
            if text[j] == "(":
                d += 1
            elif text[j] == ")":
                d -= 1
                if d == 0:
                    break
            j += 1
        if d != 0:
            continue
        cond = text[m.end():j]
        if re.search(r"(==|!=|>=|<=|>|<|&&|\|\|)", cond):
            continue          # 比较/逻辑表达式本身是标量
        n = _expr_vlen(cond, dm, mem)
        if n <= 1:
            continue
        out.append(text[pos:m.end()])
        out.append(cond.strip() + ".x")
        pos = j
    out.append(text[pos:])
    return "".join(out)


def fix_tex_elem(text):
    """Texture2DArray<floatN> 去掉尖括号。

    反编译器保留单分量元素类型，但 MicroSplat 的 _t4 实际是 float4 的
    Texture2DArray，写成 <float> 后 SampleGrad 返回 float，
    紧跟 .wyxz 立刻 invalid subscript。
    """
    return re.sub(r"\b(Texture(?:2D|3D|Cube)(?:Array)?)<float[1-4]?>\s+",
                  lambda m: m.group(1) + " ", text)


def fix_cbarr(text, prologue):
    """cbuffer 数组被当标量取分量时补 [0]。

    _pad_cb3 声明是 float4 _pad_cb3[64]，反编译却写出 _pad_cb3.x，
    对数组取 swizzle 直接 invalid subscript 'x'。只替换紧跟 . 的裸名。
    """
    names = re.findall(r"(?m)^[ \t]*float4[ \t]+(\w+)\[", prologue)
    for n in names:
        text = re.sub(r"\b%s\." % re.escape(n), n + "[0].", text)
    text = re.sub(r"\b(_pad_cb\d+)\.", r"\1[0].", text)
    return text


def _decl_at(text, name, pos):
    """取 pos 之前最近一次对 name 的声明宽度。

    同一 pass 里反编译器会复用同名 temp（vs 里 t9 是 float3、
    ps 里 t9 是 float4），全局 dm 只能留后写的那份，
    于是 t19 = t9 这种跨段赋值会按错的宽度判定。
    """
    w = None
    pat = r"(?m)^[ \t]*(?:float|half)([1-4]?)(?:x[1-4])?[ \t]+%s[ \t]*[;=]" % re.escape(name)
    for m in re.finditer(pat, text[:pos]):
        w = int(m.group(1) or 1)
    return w


def pad_decl_init(text, dm, mem=None):
    """声明 float4 变量时右值是窄表达式，整式包 float4(..., 0)。

    Grass 的 float4 t24 = ... 与 t19 = t9 交替出现，前者是「声明+初始化」，
    pad_wide_assign 的正则只认裸赋值，所以这一类会漏。
    """
    if mem is None:
        mem = _member_types(text)
    out, pos = [], 0
    for m in re.finditer(r"(?m)^([ \t]*)(?:float|half)4[ \t]+(\w+)[ \t]*=[ \t]*([^;]+);", text):
        ind, nm, expr = m.group(1), m.group(2), m.group(3)
        if re.match(r"\s*float4\s*\(", expr):
            continue
        src = expr.strip()
        if re.fullmatch(r"[A-Za-z_]\w*", src) and _decl_at(text, src, m.start()):
            n = _decl_at(text, src, m.start())
        else:
            n = _expr_vlen(expr, dm, mem)
        if n >= 4:
            continue
        out.append(text[pos:m.start()])
        out.append("%sfloat4 %s = float4(%s, %s);" % (
            ind, nm, expr.strip(), "0" if n == 3 else "0, 0"))
        pos = m.end()
    out.append(text[pos:])
    return "".join(out)


def pad_wide_assign(text, dm, mem=None):
    """把「声明 float4、右值却是 float2/float3 表达式」的赋值整体补足。

    比 pad_narrow_assign 更强：不要求右值以 floatN( 构造开头，
    只要按结构体成员/变量类型推断出右值是窄的，就整式包 float4(..., 0)。
    mem 必须包含 prologue 里的 struct 定义（PS_IN/VS_OUT 都在那儿），
    否则 i.texcoord2 这类成员查不到类型会退回 4，整段逻辑失效。
    """
    if mem is None:
        mem = _member_types(text)
    out, pos = [], 0
    for m in re.finditer(r"(?m)^([ \t]*)(\w+)[ \t]*=[ \t]*([^;]+);", text):
        ind, nm, expr = m.group(1), m.group(2), m.group(3)
        if (_decl_at(text, nm, m.start()) if _decl_at(text, nm, m.start()) else dm.get(nm)) != 4:
            continue
        if re.match(r"\s*float4\s*\(", expr):
            continue
        src = expr.strip()
        if re.fullmatch(r"[A-Za-z_]\w*", src) and _decl_at(text, src, m.start()):
            n = _decl_at(text, src, m.start())
        else:
            n = _expr_vlen(expr, dm, mem)
        if n >= 4:
            continue
        out.append(text[pos:m.start()])
        out.append("%s%s = float4(%s, %s);" % (
            ind, nm, expr.strip(), "0" if n == 3 else "0, 0"))
        pos = m.end()
    out.append(text[pos:])
    return "".join(out)


def pad_narrow_assign(text, dm):
    """声明为 float4 的变量，若整条右值表达式是窄类型，在整式外面补足缺省分量。

    HlslDecompiler 把同一 temp register 在不同分支里当不同维度用，Shader 只能
    有一个声明类型。统一按 float4 后，窄分支的赋值会报
    "cannot implicitly convert from 'const float3' to 'float4'"。
    注意必须连同整条表达式一起包（`X = float3(a) - b + c` 要变成
    `X = float4(float3(a) - b + c, 0)`），只包构造函数会得到 `float4 - float3`。
    """
    out, pos = [], 0
    for m in re.finditer(r"\b(\w+)\s*=\s*(float[23])\s*\(", text):
        nm, ctor = m.group(1), m.group(2)
        if dm.get(nm) != 4:
            continue
        depth, j = 0, m.end() - 1
        while j < len(text):
            ch = text[j]
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
            elif ch == ";" and depth <= 0:
                break
            j += 1
        if j >= len(text):
            continue
        expr = text[m.start(2):j]
        out.append(text[pos:m.start()])
        out.append("%s = float4(%s, %s)" % (nm, expr, "0" if ctor == "float3" else "0, 0"))
        pos = j
    out.append(text[pos:])
    res = "".join(out)
    # 分支间直接互抄（else 分支 `X = Y;`，Y 是 float3）同样要补足
    out2, pos2 = [], 0
    for m in re.finditer(r"\b(\w+)\s*=\s*(\w+)\s*;", res):
        nm, src = m.group(1), m.group(2)
        if dm.get(nm) == 4 and dm.get(src) in (2, 3):
            out2.append(res[pos2:m.start()])
            out2.append("%s = float4(%s, %s);" % (nm, src, "0" if dm[src] == 3 else "0, 0"))
            pos2 = m.end()
    out2.append(res[pos2:])
    return "".join(out2)


def widen_decls(text, body):
    """HlslDecompiler 会把 cbuffer 成员按首次使用推断成分量不足的标量类型，
    导致后续 `x.y` 报 invalid subscript / 维度不匹配。这里按实际 swizzle 用法把声明补齐。"""
    need = _swz_need(body)
    for k, v in _rhs_need(body).items():
        if v > need.get(k, 1):
            need[k] = v

    def rep(m):
        ind, base, sz, sp2, nm = m.groups()
        cur = int(sz) if sz else 1
        want = max(cur, need.get(nm, cur))
        if want <= cur:
            return m.group(0)
        return "%s%s%s%s%s;" % (ind, base, ("" if want == 1 else str(want)), sp2, nm)

    return _DECL_RE.sub(rep, text)


def dedupe_scalar_decls(text):
    """同一 pass 拼了多个变体时会出现同名重复声明 -> redefinition。同名标量只保留分量最大的那次。"""
    seen = {}
    lines = text.split("\n")
    for i, ln in enumerate(lines):
        m = re.match(r"^(\s*)(float|half)([1-4]?)(\s+)(\w+)\s*;$", ln)
        if not m:
            continue
        nm = m.group(5)
        n = int(m.group(3)) if m.group(3) else 1
        if nm in seen:
            pi, pn = seen[nm]
            if n > pn:
                lines[pi] = ""
                seen[nm] = (i, n)
            else:
                lines[i] = ""
        else:
            seen[nm] = (i, n)
    return "\n".join(lines)


def strip_builtin_decls(text):
    """剥离反编译产物自带的 Unity 内置 uniform 声明。

    这些值由 UnityCG.cginc / UnityShaderVariables.cginc 在 UnityPerDraw/PerCamera 等
    常量缓冲里提供，Vulkan 后端会正确填充；重复声明会直接 redefinition 报错。
    """
    lifts = []

    def _cb(m):
        name = m.group(1)
        body = _DECL_RE.sub("", m.group(2))
        # 反编译把整个常量区当数组用（如 `icb[(uint)..]`），cbuffer 名本身也要占位
        if re.search(r"\b%s\s*\[" % re.escape(name), text):
            lifts.append("float4 %s[64];" % name)
        # 块内非内置成员提升为全局 float4：塞回 UnityPerDraw 这类内置 UBO 会撞布局，
        # 而材质属性（含 _XXX_ST 的 tiling/offset）由 Unity 按名字自动绑定。
        for mm in re.finditer(r"(?m)^[ \t]*(?:float|half|int|uint|fixed)[1-4]?(?:x[1-4])?[ \t]+(\w+)(\s*\[[^\]]*\])?[^;\n]*;", body):
            # 数组型成员（反编译常见 `float4 icb[8]`，代码按 icb[(uint)..] 索引）要保留数组形态
            lifts.append("float4 %s[64];" % mm.group(1) if mm.group(2) else "float4 %s;" % mm.group(1))
        return ""

    stripped = _DECL_RE.sub("", _CB_RE.sub(_cb, text))
    # 提升项与块外已有声明去重（重复声明同样是 redefinition）
    keep = []
    for ln in lifts:
        nm = re.search(r"float4[ \t]+(\w+)", ln).group(1)
        if re.search(r"(?m)^[ \t]*(?:float|half|int|uint|fixed)[1-4]?(?:x[1-4])?[ \t]+%s\b" % re.escape(nm), stripped):
            continue
        if ln in keep:
            continue
        keep.append(ln)
    return ("\n".join(keep) + "\n" if keep else "") + stripped


def fix_vertex_semantics(vs):
    """顶点入口的返回语义必须是 SV_Position；反编译把 VS 的 SV_Position 原样写成 SV_Target。"""
    m = re.search(r"(?m)^[ \t]*([\w<>]+)[ \t]+vert[ \t]*\([^)]*\)[ \t]*:[ \t]*SV_Target\d*", vs)
    if m:
        vs = vs[:m.start()] + re.sub(r"SV_Target\d*", "SV_Position", vs[m.start():m.end()]) + vs[m.end():]
    return vs


def prepare(raw_vs, raw_ps, props=None):
    """返回 (prologue, vs_body, ps_body)。逻辑与 hlsl_to_shaderlab 保持一致。"""
    pat = r"(?m)^\s*(?:[\w<>]+|[^\s]+)\s+main\s*\("
    mv = re.search(pat, raw_vs)
    mp = re.search(pat, raw_ps)
    vs_pro, vs_src = (raw_vs[:mv.start()], raw_vs[mv.start():]) if mv else (raw_vs, "")
    ps_pro, ps_src = (raw_ps[:mp.start()], raw_ps[mp.start():]) if mp else (raw_ps, "")
    ps_cb = {}
    for cm in re.finditer(r"(?ms)^\s*cbuffer\s+(\w+).*?^\s*\};", ps_pro):
        ps_cb[cm.group(1)] = cm.group(0)
    ps_pro = re.sub(r"(?ms)^\s*cbuffer .*?^\s*\};", "", ps_pro)
    extra = []
    for line in ps_pro.splitlines():
        mm = re.match(r"\s*(?:Texture[123]D|TextureCube|Texture2DMS|SamplerState|SamplerComparisonState|Buffer)\s*<?[\w,]*>?\s*(\w+)", line)
        if not mm:
            continue
        if re.search(r"\b%s\b" % re.escape(mm.group(1)), vs_pro):
            continue
        extra.append(line)
    for name, blk in ps_cb.items():
        if not re.search(r"\bcbuffer\s+%s\b" % name, vs_pro):
            extra.append(blk)
    # PS 独有的静态常量表（`static const float4 icb[16] = {...};`）必须带过来，
    # 否则代码里的 icb[...] 全变成 undeclared identifier
    for sm in re.finditer(r"(?ms)^[ \t]*static\s+const\s+.*?\};", ps_pro):
        if sm.group(0).strip() and sm.group(0) not in vs_pro:
            extra.append(sm.group(0))
    for sm in re.finditer(r"(?ms)^\s*struct\s+(\w+)\s*\{.*?^\};", ps_pro):
        if not re.search(r"\bstruct\s+%s\b" % sm.group(1), vs_pro):
            extra.append(sm.group(0))
    prologue = vs_pro + ("\n" + "\n".join(extra) if extra else "")
    prologue = re.sub(r"(Texture[123]D|TextureCube)<float>", r"\1", prologue)
    prologue = re.sub(r"(?m)^(\s*)float(\s+_Time\b)", r"\1float4\2", prologue)
    prologue = re.sub(r"(?m)^(\s*)float(\s+_Time\b)", r"\1float4\2", prologue)
    prologue = re.sub(r"(?m)^\s*float[234]? _pad(?:_cb\d+)?\[\d+\](?:\s*:\s*packoffset\([^)]*\))?;\s*$\n?", "", prologue)
    pairs = re.findall(r"(\w+)\.Sample\w*\(\s*_s(\d+)", vs_src + ps_src)
    tex_sampler = {}
    for tex, sidx in pairs:
        tex_sampler.setdefault(tex, set()).add(sidx)
    prologue = re.sub(r"(?m)^\s*SamplerState\s+_s\d+;\s*$\n?", "", prologue)
    for tex in tex_sampler:
        prologue += "\nSamplerState sampler_%s;" % tex.lstrip("_")

    def fix_sample(m):
        tex, suffix = m.group(1), m.group(2)
        return "%s.Sample%s(sampler_%s" % (tex, suffix, tex.lstrip("_"))

    vs = re.sub(r"(\w+)\.Sample(\w*)\(\s*_s(\d+)", fix_sample, vs_src)
    ps = re.sub(r"(\w+)\.Sample(\w*)\(\s*_s(\d+)", fix_sample, ps_src)
    # cube/3D 采样入口只接受 3 分量坐标；按调用点把第 2 个参数包成 (...)​.xyz，不改别的语义
    dims = {}
    for tm in re.finditer(r"(?m)^\s*(Texture(2D|Cube|3D))(?:<[^>]*>)?\s*(\w+)\s*;", prologue):
        dims[tm.group(3)] = tm.group(2)

    def split_args(s_, i0, i1):
        depth, parts, cur = 0, [], i0
        for j in range(i0, i1):
            ch = s_[j]
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
            elif ch == "," and depth == 0:
                parts.append((cur, j)); cur = j + 1
        parts.append((cur, i1))
        return parts

    def fix_cube3d(body):
        out, pos = [], 0
        for m2 in re.finditer(r"(\w+)\.(Sample(?:Lod|Level|Grad)?)\(\s*sampler_\1", body):
            tex = m2.group(1)
            if dims.get(tex) not in ("Cube", "3D"):
                continue
            lp = body.index("(", m2.start())
            depth, j = 0, lp
            while j < len(body):
                if body[j] == "(":
                    depth += 1
                elif body[j] == ")":
                    depth -= 1
                    if depth == 0:
                        break
                j += 1
            parts = split_args(body, lp + 1, j)
            if len(parts) < 2:
                continue
            a, b = parts[1]
            out.append(body[pos:b])
            out.append("(")
            pos = b
            out.append(body[b:j])
            out.append(").xyz")
            pos = j
        out.append(body[pos:])
        return "".join(out)

    vs = fix_cube3d(vs)
    ps = fix_cube3d(ps)

    # 材质属性表里有、但反编译前导段没声明的：按属性类型补全局声明（类型取 shader 自己的 m_PropInfo）
    PTYPE = {4: "Texture2D", 5: "Texture3D", 6: "TextureCube"}
    declared = set(re.findall(r"(?m)^\s*(?:float[1-4](?:x[1-4])?|half[1-4]?|Texture[123]D(?:<[^>]*>)?|TextureCube(?:<[^>]*>)?|SamplerState|int|uint)\s+(\w+)", prologue))
    for pr in (props or []):
        nm, ty = pr.get("name"), int(pr.get("type", 0) or 0)
        if not nm or nm in declared:
            continue
        if not re.search(rf"\b{re.escape(nm)}\b", vs + ps):
            continue
        if ty in PTYPE:
            prologue += f"\n{PTYPE[ty]} {nm};"
            if f"sampler_{nm.lstrip('_')}" not in prologue:
                prologue += f"\nSamplerState sampler_{nm.lstrip('_')};"
        elif ty == 3:
            prologue += f"\nfloat4 {nm};"
        else:
            prologue += f"\nfloat {nm};"
    # m_PropInfo 里没有、但反编译体在用的 `_Xxx`：可能是 cginc 里的全局开关，先按标量声明（不赋常量值）
    for nm in sorted(set(re.findall(r"\b_[A-Za-z]\w*\b", vs + ps))):
        if re.match(r"_(pad|uCB|t\d|s\d)", nm) or nm in declared:
            continue
        if re.search(rf"(?m)^\s*[^/]\b{nm}\s*;", prologue) or re.search(rf"sampler_{nm.lstrip('_')}", prologue):
            continue
        prologue += f"\nfloat {nm};"
    # Unity 内置变量（引擎每帧提供，类型按 Unity 文档固定），缺声明时补
    # Unity 内置 uniform（unity_ObjectToWorld / unity_ProbeVolumeParams / _Time ...）
    # 由 UnityCG.cginc 在 UnityPerDraw 等常量缓冲里提供，Vulkan 后端会正确填充；
    # 反编译产物自带同名声明，必须剥离，否则 redefinition 直接编译失败。
    prologue = strip_builtin_decls(prologue)
    vs = H.clean_body(re.sub(r"\bmain\s*\(", "vert(", vs, count=1))
    ps = H.clean_body(re.sub(r"\bmain\s*\(", "frag(", ps, count=1))
    vs = fix_vertex_semantics(vs)
    body = vs + "\n" + ps
    prologue = widen_decls(prologue, body)
    prologue = dedupe_scalar_decls(prologue)
    # widen 会把反编译残留的 `float _Time;` 抬成 float4，与 UnityCG.cginc 撞名，
    # 所以剥离内置声明必须放在类型提升之后再跑一次。
    prologue = strip_builtin_decls(prologue)
    # strip 会把 cginc 里其实没有的那几个也剥掉（unity_ProbeVolume*、_LightColor0、
    # _MainTex_TexelSize、Azure 自带开关），这些必须补回，否则 undeclared。
    CGINC_PROVIDED = {
        "_Time", "_SinTime", "_CosTime", "_DeltaTime", "_ProjectionParams", "_ScreenParams",
        "_ZBufferParams", "_WorldSpaceCameraPos", "_WorldSpaceLightPos0", "_LightDir",
        "_LightColor", "_LightPositionRange", "_LightProjectionParams", "_LightAsQuad",
        "_CameraPosition", "_CameraDirection", "_CameraUp", "_ScreenSize",
    }
    for nm in sorted(set(re.findall(r"\b(?:unity_\w+|_[A-Z]\w*)\b", body))):
        if re.search(r"(?m)^\s*(?:float|half|int|uint|fixed)[1-4]?(?:x[1-4])?\s+%s\s*;" % re.escape(nm), prologue):
            continue
        if nm.startswith("unity_") and not re.match(r"unity_ProbeVolume", nm):
            continue  # 其余 unity_* 由 UnityCG.cginc 提供
        if nm in CGINC_PROVIDED:
            continue
        prologue += "\nfloat4 %s;" % nm
    vs = widen_decls(vs, body)
    ps = widen_decls(ps, body)
    dm = _decl_map(prologue + "\n" + vs + "\n" + ps)
    prologue = fix_cbarr(fix_tex_elem(prologue), prologue)
    mem = _member_types(prologue + "\n" + vs + "\n" + ps)
    # fix_numeric_ctor 仍然过判（25 -> 55），整条规则停用
    # vs = fix_numeric_ctor(vs, dm)
    # ps = fix_numeric_ctor(ps, dm)
    vs = fix_tex_elem(vs)
    ps = fix_tex_elem(ps)
    vs = fix_cbarr(vs, prologue)
    ps = fix_cbarr(ps, prologue)
    vs = fix_if_scalar(vs, dm, mem)
    ps = fix_if_scalar(ps, dm, mem)
    vs = pad_narrow_assign(vs, dm)
    ps = pad_narrow_assign(ps, dm)
    mem = _member_types(prologue + "\n" + vs + "\n" + ps)
    vs = pad_wide_assign(vs, dm, mem)
    ps = pad_wide_assign(ps, dm, mem)
    vs = pad_decl_init(vs, dm, mem)
    ps = pad_decl_init(ps, dm, mem)
    return prologue, vs, ps


def plan(files):
    out, cp, prev = [], 0, None
    for f in files:
        st = db.stage_of(f)
        if prev == "Fragment" and st == "Vertex":
            cp += 1
        out.append((f, st, cp))
        prev = st
    return out


def pass_state_lines(st):
    """把序列化 state 映射成 ShaderLab 状态行；映射表外的值不猜。"""
    notes, lines = [], []
    zw = val(st.get("zWrite", {"val": 1}), 1)
    lines.append("        ZWrite %s" % ("On" if zw else "Off"))
    zt = val(st.get("zTest", {"val": 4}), 4)
    if zt in ZTEST:
        if ZTEST[zt] != "LEqual":
            lines.append("        ZTest %s" % ZTEST[zt])
    else:
        notes.append(f"// zTest={zt} 未在映射表内，保留默认 LEqual")
    cu = val(st.get("culling", {"val": 2}), 2)
    if cu in CULL:
        if CULL[cu] != "Back":
            lines.append("        Cull %s" % CULL[cu])
    else:
        notes.append(f"// culling={cu} 未在映射表内，保留默认 Back")
    zc = val(st.get("zClip", {"val": 1}), 1)
    if not zc:
        lines.append("        ZClip Off")
    off_f = val(st.get("offsetFactor", {"val": 0}), 0)
    off_u = val(st.get("offsetUnits", {"val": 0}), 0)
    if off_f or off_u:
        lines.append(f"        Offset {off_f}, {off_u}")
    a2m = val(st.get("alphaToMask", {"val": 0}), 0)
    if a2m:
        lines.append("        AlphaToMask On")
    rb = st.get("rtBlend0") or {}
    src = val(rb.get("srcBlend", {"val": 1}), 1)
    dst = val(rb.get("destBlend", {"val": 0}), 0)
    bop = val(rb.get("blendOp", {"val": 0}), 0)
    sa = val(rb.get("srcBlendAlpha", {"val": src}), src)
    da = val(rb.get("destBlendAlpha", {"val": dst}), dst)
    bopa = val(rb.get("blendOpAlpha", {"val": bop}), bop)
    if (src, dst) != (1, 0) or (sa, da) != (1, 0):
        if src in BLEND and dst in BLEND and bop in BLENDOP and sa in BLEND and da in BLEND and bopa in BLENDOP:
            if bop == 0 and bopa == 0 and (src, dst) == (sa, da):
                lines.append(f"        Blend {BLEND[src]} {BLEND[dst]}")
            elif bop == 0 and bopa == 0:
                lines.append(f"        Blend {BLEND[src]} {BLEND[dst]}, {BLEND[sa]} {BLEND[da]}")
            else:
                lines.append(f"        Blend {BLEND[src]} {BLEND[dst]}, {BLEND[sa]} {BLEND[da]}")
                lines.append(f"        BlendOp {BLENDOP[bop]}, {BLENDOP[bopa]}")
        else:
            notes.append(f"// blend src={src} dst={dst} op={bop} alpha=({sa},{da},{bopa}) 未在映射表内，保留默认")
    sep = st.get("rtSeparateBlend")
    if sep in (True, "true"):
        notes.append("// rtSeparateBlend=true：本 pass 各 RT 状态不同，仅使用 rtBlend0")
    return notes + lines


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--stem", required=True)
    ap.add_argument("--name", required=True, help="ShaderLab 名（默认前缀 Raft/Port/）")
    ap.add_argument("--fullname", default=None, help="完整 ShaderLab 名，给出时忽略 --name 与前缀")
    ap.add_argument("--out", required=True)
    ap.add_argument("--passmap", default=None,
                    help="精确 pass 映射 JSON（passmap_from_unity.py 输出）；给出时按 m_BlobIndex 逐 pass 装配，替代按 stage 跳变猜测")
    a = ap.parse_args()
    state = json.loads((STATE / f"{a.stem}.json").read_text(encoding="utf-8"))
    meta = None
    for p in META.glob("*.json"):
        if p.stem == a.stem:
            meta = json.loads(p.read_text(encoding="utf-8"))
            break
    props = (meta or {}).get("properties", [])
    bin_dir = ROOT.parent / "Raft/Evidence/Shaders/bin"
    blobs = sorted(bin_dir.glob(f"{a.stem}.p*.dxbc"), key=lambda p: int(p.stem.split(".")[-1]))
    order = plan(blobs)  # [(blob_path, stage, pass_idx)]
    by_key = {}
    for b, st, pi in order:
        hf = HLSL / f"{b.stem}.{st}.hlsl"
        if hf.exists():
            by_key.setdefault((pi, st), hf)

    if a.passmap:
        pm = json.loads(open(a.passmap, encoding="utf-8").read())
        by_key = {}
        for pi, row in enumerate(pm.get("passes") or []):
            for alias, stname in (("V", "Vertex"), ("F", "Fragment"), ("G", "Geometry")):
                k = row.get(alias)
                if k is None:
                    continue
                hf = HLSL / f"{a.stem}.p0.{k}.{stname}.hlsl"
                if hf.exists():
                    by_key[(pi, stname)] = hf

    body = [f'Shader "{a.fullname if a.fullname else ("Raft/Port/" + a.name)}"', "{", H.properties_block(props)]
    uniq = []
    for si, sub in enumerate(state["subshaders"]):
        tg = tags_list(sub.get("tags"))
        ren = dict(tg).get("RenderType")
        qq = dict(tg).get("QUEUE")
        uniq.append(f"// subshader {si} tags: {tg}")
        body += ["SubShader", "{"]
        tag_parts = []
        if ren:
            tag_parts.append(f'"RenderType"="{ren}"')
        if qq:
            tag_parts.append(f'"Queue"="{qq}"')
        if tag_parts:
            body.append("    Tags { " + " ".join(tag_parts) + " }")
        body.append(f"    LOD {sub.get('lod', 0) or 0}")
        produced = 0
        off = sum(len(x.get("passes", [])) for x in state["subshaders"][:si])
        for pi, pa in enumerate(sub.get("passes", [])):
            gi = off + pi
            vs_f = by_key.get((gi, "Vertex"))
            ps_f = by_key.get((gi, "Fragment"))
            if not vs_f or not ps_f:
                uniq.append(f"// subshader {si} pass {pi} ({pa.get('name')}) 缺 VS/PS 反编译产物，跳过")
                continue
            pro, vs, ps = prepare(vs_f.read_text(encoding="utf-8"), ps_f.read_text(encoding="utf-8"), props)
            body += ["    Pass", "    {"]
            pname = pa.get("name")
            ptag = tags_list(pa.get("tags"))
            tparts = []
            if pname:
                tparts.append(f'Name "{pname}"')
            keep = [(k, v) for k, v in ptag if k in ("RenderType", "LightMode", "LIGHTMODE", "BlendOp", "AlphaTest")]
            if keep:
                tparts.append("Tags { " + " ".join(f'"{k}"="{v}"' for k, v in keep) + " }")
            if tparts:
                body.append("        " + " ".join(tparts))
            for line in pass_state_lines(pa.get("state") or {}):
                body.append(line)
            body += ["        HLSLPROGRAM", "        #pragma vertex vert", "        #pragma fragment frag",
                     "        #pragma target 3.0",
                     '        #include "UnityCG.cginc"',
                     f"        // 变体来源: {vs_f.stem} + {ps_f.stem}"]
            pads = sorted(set(re.findall(r"_pad(?:_cb\d+)?", vs + ps)))
            for pad in pads:
                body.append(f"        float4 {pad}[64];")
            ph = sorted(set(re.findall(r"_uCB(\d+)_(\d+)", vs + ps)))
            for x, y in ph:
                v = f"_uCB{x}_{y}"
                if re.search(rf"{v}\s*[\[]", vs + ps):
                    body.append(f"        float4 {v}[64];")
                else:
                    body.append(f"        float4 {v};")
            body.append("        " + pro.replace("\n", "\n        "))
            body.append("        " + vs.replace("\n", "\n        "))
            body.append("        " + ps.replace("\n", "\n        "))
            body += ["        ENDHLSL", "    }"]
            produced += 1
        body.append("}")
        uniq.append(f"// subshader {si}: 装配 {produced}/{len(sub.get('passes', []))} 个 pass")
    body.append("}")
    text = "\n".join(uniq) + "\n" + "\n".join(body) + "\n"
    Path(a.out).parent.mkdir(parents=True, exist_ok=True)
    Path(a.out).write_text(text, encoding="utf-8")
    print(f"[assemble] {a.out} bytes={len(text)} subs={len(state['subshaders'])}")
    for u in uniq:
        print(u)


if __name__ == "__main__":
    main()
