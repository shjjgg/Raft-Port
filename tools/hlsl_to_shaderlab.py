"""把反编译出来的 HLSL 装配成 ShaderLab（第一版：只为"能被 Unity 编译"负责）。

不做的事（明确边界）：
- 不补 shader 里没有的语义、不拼 fallback、不猜 keyword 组合；
- 贴图真名没有证据前一律保留占位名（_t0/_t1…），在注释里标出来；
- `_pad` 是让反编译器不崩的垫底变量，装配时统一声明为 float4[64] 并以 DW 偏移访问，
  这样它与 cbuffer 的 packoffset 运算完全对齐，不需要逐个改类型。
"""
import argparse, json, re, sys
from pathlib import Path

TYPE_MAP = {0: "Float", 1: "Range", 2: "Float", 3: "Color", 4: "2D", 5: "3D", 6: "Cube"}


def strip_prologue(text):
    """去掉反编译器生成的前导声明，返回 (struct+main 部分)。"""
    idx = text.find("struct ")
    if idx < 0:
        idx = text.find("float4 main")
    return text[idx:] if idx >= 0 else text


def clean_body(body):
    body = re.sub(r"float _pad\[?\d*\]?\s*;\s*\n", "", body) if body.startswith("float _pad") else body
    # 引用 _pad 的下标按 cbuffer dword 偏移，统一 float4[64] 即可覆盖
    return body


def properties_block(props):
    lines = ["Properties", "{", '    _Color ("Main Color", Color) = (1,1,1,1)']
    for p in props:
        name, t = p["name"], int(p.get("type", 0))
        desc = (p.get("desc") or name).replace('"', "'")
        d = p.get("def") or [0, 0, 0, 0]
        if t == 4:
            tex = p.get("defTex") or "white"
            lines.append(f'    {name} ("{desc}", 2D) = "{tex}" {{}}')
        elif t == 3:
            lines.append(f'    {name} ("{desc}", Color) = ({d[0]:g},{d[1]:g},{d[2]:g},{d[3]:g})')
        elif t == 1:
            lines.append(f'    {name} ("{desc}", Range(0, 1)) = {d[0]:g}')
        else:
            lines.append(f'    {name} ("{desc}", Float) = {d[0]:g}')
    lines += ["}", ""]
    return "\n".join(lines)


def build(name, props, vs, ps, prologue="", keywords=""):
    out = [f'Shader "Raft/Port/{name}"', "{", properties_block(props),
           "SubShader", "{", "    Tags { \"RenderType\"=\"Opaque\" }", "    LOD 200", "    Pass",
           "    {", "        HLSLPROGRAM",
           "        #pragma vertex vert", "        #pragma fragment frag"]
    if keywords:
        out.append(f"        // 原始 keyword: {keywords}")
    out.append("")
    out.append("        " + prologue.replace("\n", "\n        "))
    for pad in sorted(set(re.findall(r"_pad(?:_cb\d+)?", vs + ps))):
        out.append(f"        float4 {pad}[64];")
    ph = sorted(set(re.findall(r"_uCB(\d+)_(\d+)", vs + ps)))
    if ph:
        out.append("        // 未在 Unity 元数据覆盖到的常量：按 slot/dword 偏移占位，不猜名字")
        for a_, b_ in ph:
            out.append(f"        float4 _uCB{a_}_{b_};")
    out.append("        // ---- vertex ----")
    out.append("        " + "\n        ".join(vs.splitlines()))
    out.append("")
    out.append("        // ---- fragment ----")
    out.append("        " + "\n        ".join(ps.splitlines()))
    out += ["        ENDHLSL", "    }", "}", "}", ""]
    return "\n".join(out)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--meta", required=True)
    ap.add_argument("--vs", required=True)
    ap.add_argument("--ps", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--name", default="BlockPaint")
    a = ap.parse_args()
    meta = json.loads(Path(a.meta).read_text(encoding="utf-8"))
    raw_vs = Path(a.vs).read_text(encoding="utf-8")
    raw_ps = Path(a.ps).read_text(encoding="utf-8")
    pat = r"(?m)^\s*(?:[\w<>]+|[^\s]+)\s+main\s*\("
    mv = re.search(pat, raw_vs)
    mp = re.search(pat, raw_ps)
    vs_pro, vs_src = (raw_vs[:mv.start()], raw_vs[mv.start():]) if mv else (raw_vs, "")
    ps_pro, ps_src = (raw_ps[:mp.start()], raw_ps[mp.start():]) if mp else (raw_ps, "")
    # PS 前导段只补 VS 没有的声明（贴图/采样器），cbuffer 与同名全局一律跳过，避免重复定义
    # PS 独有的 cbuffer（同名块已在 VS 里）要保留，否则 unity_ProbeVolumeParams 之类会变成未声明
    ps_cb = {}
    for cm in re.finditer(r"(?ms)^\s*cbuffer\s+(\w+).*?^\s*\};", ps_pro):
        ps_cb[cm.group(1)] = cm.group(0)
    ps_pro = re.sub(r"(?ms)^\s*cbuffer .*?^\s*\};", "", ps_pro)
    extra = []
    for line in ps_pro.splitlines():
        mm = re.match(r"\s*(?:Texture[123]D|TextureCube|Texture2DMS|SamplerState|SamplerComparisonState|Buffer)\s*<?[\w,]*>?\s*(\w+)", line)
        if not mm:
            continue
        name = mm.group(1)
        if re.search(r"\b%s\b" % re.escape(name), vs_pro):
            continue
        extra.append(line)
    for name, blk in ps_cb.items():
        if not re.search(r"\bcbuffer\s+%s\b" % name, vs_pro):
            extra.append(blk)
    for sm in re.finditer(r"(?ms)^\s*struct\s+(\w+)\s*\{.*?^\};", ps_pro):
        if not re.search(r"\bstruct\s+%s\b" % sm.group(1), vs_pro):
            extra.append(sm.group(0))
    # Unity 元数据不含 SRV 返回类型，RDEF 里被填成 float；使用处出现 .xyw 说明是 float4 采样
    prologue = vs_pro + ("\n" + "\n".join(extra) if extra else "")
    prologue = re.sub(r"(Texture[123]D|TextureCube)<float>", r"\1", prologue)
    # Unity 的 _Time 是 float4（t/3600 等），反编译体按 .y 取；元数据里是标量，这里按内置语义复位
    prologue = re.sub(r"(?m)^(\s*)float(\s+_Time\b)", r"\1float4\2", prologue)
    # 垫底 pad 在 cbuffer 内按元数据长度声明，但反编译体按 dword 偏移索引会越界：
    # 把 pad 从 cbuffer 里摘出来，统一声明 float4[64] 覆盖整段常量区
    # 不论有没有 packoffset 注释，pad 一律从 cbuffer 里摘掉，后面统一在全局声明一次
    prologue = re.sub(r"(?m)^\s*float[234]? _pad(?:_cb\d+)?\[\d+\](?:\s*:\s*packoffset\([^)]*\))?;\s*$\n?", "", prologue)
    # Unity 要求 SamplerState 名字与贴图配对（sampler_<tex>），否则报 "Unrecognized sampler"
    # 配对关系只能从反编译体的采样指令反推：<tex>.Sample(_sN, ...)
    body_all = vs_src + ps_src
    pairs = re.findall(r"(\w+)\.Sample\w*\(\s*_s(\d+)", body_all)
    tex_sampler = {}
    for tex, sidx in pairs:
        tex_sampler.setdefault(tex, set()).add(sidx)
    def fix_sample(m):
        tex, suffix = m.group(1), m.group(2)
        return "%s.Sample%s(sampler_%s" % (tex, suffix, tex.lstrip("_"))
    vs_src = re.sub(r"(\w+)\.Sample(\w*)\(\s*_s(\d+)", fix_sample, vs_src)
    ps_src = re.sub(r"(\w+)\.Sample(\w*)\(\s*_s(\d+)", fix_sample, ps_src)
    prologue = re.sub(r"(?m)^\s*SamplerState\s+_s\d+;\s*$\n?", "", prologue)
    for tex in tex_sampler:
        prologue += "\n        SamplerState sampler_%s;" % tex.lstrip("_")
    vs = re.sub(r"\bmain\s*\(", "vert(", vs_src, count=1)
    ps = re.sub(r"\bmain\s*\(", "frag(", ps_src, count=1)
    vs = clean_body(vs)
    ps = clean_body(ps)
    text = build(a.name, meta.get("properties", []), vs, ps, prologue)
    Path(a.out).parent.mkdir(parents=True, exist_ok=True)
    Path(a.out).write_text(text, encoding="utf-8")
    print(f"[shaderlab] {a.out} bytes={len(text)} props={len(meta.get('properties', []))}")


if __name__ == "__main__":
    main()
