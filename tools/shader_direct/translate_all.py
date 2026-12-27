#!/usr/bin/env python3
"""批量把剩余 DummyShaderTextExporter 占位 shader 直译为寄存器级 HLSL ShaderLab。
不使用 wine。每个 pass 直接提升原版 DXBC 指令流，保留原 SubShader 的 pass 数量与顺序，
失败的单个 pass 用安全采样 pass 占位以保持 passIndex 对齐。
"""
import os, sys, re, glob, json, tempfile, collections, shutil

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import extract_dxbc as EX
import dump_parsed as D
import dxbc_disasm as DX
import lift_hlsl as LH

SH_DIR = "/home/user/RaftPort/Assets/Shader"
COMP = "xyzw"
CULL = {0: "Off", 1: "Front", 2: "Back"}
ZTEST = {0: "Always", 1: "Never", 2: "Less", 3: "Equal", 4: "LEqual", 5: "Greater", 6: "NotEqual", 7: "GEqual", 8: "Always"}
BMODE = {0: "Zero", 1: "One", 2: "DstColor", 3: "SrcColor", 4: "OneMinusDstColor", 5: "SrcAlpha",
         6: "OneMinusSrcColor", 7: "DstAlpha", 8: "OneMinusDstAlpha", 9: "SrcAlphaSaturate", 10: "OneMinusSrcAlpha"}

UNITY_BUILTIN_VARS = set("""_Time _SinTime _CosTime unity_DeltaTime _ScreenParams _ProjectionParams _ZBufferParams
_WorldSpaceCameraPos unity_Scale unity_OrthoParams unity_AmbientSky unity_AmbientEquator unity_AmbientGround
unity_IndirectSpecColor unity_FogColor unity_FogDensity unity_FogStart unity_FogEnd 
unity_AmbientSky unity_LightColor unity_AmbientMode unity_StereoScale unity_StereoEyeIndex unity_ShadowColor""".split())
UNITY_BUILTIN_MATS = set("""unity_ObjectToWorld unity_WorldToObject unity_MatrixVP unity_MatrixV unity_MatrixInvV
unity_MatrixInvVP unity_MatrixMVP unity_WorldToCamera unity_CameraToWorld unity_CameraProjection
unity_CameraInvProjection unity_CameraWorldClipInfo unity_MatrixIT_MV unity_PrevMatrixMVP unity_PrevMatrixVP""".split())


def g(v):
    return getattr(v, "val", v)


def valid_id(s):
    return bool(s and re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", s) and not s.startswith("cb"))


def sem_str(name, idx):
    if idx == 0 and name in ("POSITION", "NORMAL", "COLOR", "TANGENT", "SV_POSITION"):
        return name
    return "%s%d" % (name, idx)


def extract_props(orig_text):
    i = orig_text.index("Properties")
    j = orig_text.index("{", i)
    depth = 0
    for k in range(j, len(orig_text)):
        if orig_text[k] == "{":
            depth += 1
        elif orig_text[k] == "}":
            depth -= 1
            if depth == 0:
                return orig_text[i:k + 1]
    raise ValueError("props braces")


def pass_state_block(p):
    st = p.m_State
    lines = []
    cull = CULL.get(int(g(st.culling) or 0))
    zt = ZTEST.get(int(g(st.zTest) or 0))
    zw = int(g(st.zWrite) or 0)
    if cull: lines.append("\t\t\tCull " + cull)
    if zt: lines.append("\t\t\tZTest " + zt)
    lines.append("\t\t\tZWrite " + ("On" if zw else "Off"))
    lines.append("\t\t\tLighting Off")
    b0 = st.rtBlend0
    sb, db, op, cm = int(g(b0.srcBlend) or 0), int(g(b0.destBlend) or 0), int(g(b0.blendOp) or 0), int(g(b0.colMask) or 0)
    if sb != 1 or db != 0:
        sn, dn = BMODE.get(sb, "One"), BMODE.get(db, "Zero")
        lines.append("\t\t\tBlend %s %s" % (sn, dn))
    else:
        lines.append("\t\t\tBlend Off")
    cm_s = "".join(ch for bit, ch in ((8, "R"), (4, "G"), (2, "B"), (1, "A")) if cm & bit)
    if cm_s != "RGBA":
        lines.append("\t\t\tColorMask " + (cm_s if cm_s else "0"))
    return "\n".join(lines)


def name_lookup(p):
    idx = dict((n, i) for n, i in p.m_NameIndices)
    inv = dict((i, n) for n, i in p.m_NameIndices)
    # p.m_NameIndices is list of (name, index)? passinfo used: idx = {n:i for n,i in p.m_NameIndices}
    inv = dict((i, n) for n, i in p.m_NameIndices)
    return lambda i: inv.get(i, str(i))


def prog_meta(pr, nm_):
    cp = pr.m_CommonParameters
    tex = {}
    for t in cp.m_TextureParams:
        tex[t.m_Index] = nm_(t.m_NameIndex)
    slot_cbname = {}
    for b in cp.m_ConstantBufferBindings:
        slot_cbname[b.m_Index] = nm_(b.m_NameIndex)
    cbs_by_name = {}
    for cb in cp.m_ConstantBuffers:
        cbs_by_name[nm_(cb.m_NameIndex)] = cb
    slot_info = {}
    for slot, cname in slot_cbname.items():
        cb = cbs_by_name.get(cname)
        vecs, mats = [], []
        if cb is not None:
            for v in cb.m_VectorParams:
                dim = getattr(v, "m_Dim", 0) or 0
                asz = getattr(v, "m_ArraySize", 0) or 0
                if asz and asz > 1:
                    continue
                if dim < 1 or dim > 4:
                    dim = 1
                vecs.append((v.m_Index, v.m_Index + 4 * dim, nm_(v.m_NameIndex), dim))
            for m in cb.m_MatrixParams:
                mats.append((m.m_Index, m.m_Index + 64, nm_(m.m_NameIndex)))
        slot_info[slot] = (vecs, mats)
    return tex, slot_info


_ENTRY_CACHE = {}

def extract_entries(d):
    import lz4.block, struct as st
    if id(d) in _ENTRY_CACHE:
        return _ENTRY_CACHE[id(d)]
    out = []
    try:
        blob = bytes(d.compressedBlob)
        sub = b""
        offs = d.offsets[0] if d.offsets else []
        cls = d.compressedLengths[0] if d.compressedLengths else []
        dls = d.decompressedLengths[0] if d.decompressedLengths else []
        for o, c, dl in zip(offs, cls, dls):
            sub += lz4.block.decompress(blob[o:o + c], uncompressed_size=dl)
        n = st.unpack_from("<I", sub, 0)[0]
        if 0 < n < 200000 and 4 + n * 12 <= len(sub):
            first_off = st.unpack_from("<I", sub, 4)[0]
            if first_off == 4 + n * 12:
                for i in range(n):
                    off, sz, fl = st.unpack_from("<III", sub, 4 + i * 12)
                    if 0 <= off and off + sz <= len(sub):
                        out.append(sub[off:off + sz])
                    else:
                        out.append(b"")
        if not out:
            raise ValueError("no entry table")
        _ENTRY_CACHE[id(d)] = out
        return out
    except Exception:
        out = EX.dxbc_chunks(EX.decompress(d))
        _ENTRY_CACHE[id(d)] = out
        return out


def entry_dxbc(ent):
    if ent[:4] == b"DXBC":
        return ent
    cs = EX.dxbc_chunks(ent)
    return cs[0] if cs else None


def chunk_stage(dxbc_bytes):
    import struct as st
    try:
        ch = DX.parse_chunks(dxbc_bytes)
        shex = ch.get("SHDR") or ch.get("SHEX")
        if not shex:
            return None
        ver = st.unpack_from("<I", shex, 0)[0]
        major = (ver >> 16) & 0xFFFF
        return {0: "ps", 1: "vs", 2: "gs", 0xFFFE: "ps", 0xFFFD: "vs"}.get(major)
    except Exception:
        return None


def choose_subprog(pr, stage_prefix, entries):
    best = None
    dxc = {}
    for lst in (pr.m_PlayerSubPrograms or []):
        for sp in lst:
            bi = sp.m_BlobIndex
            if bi is None or bi < 0 or bi >= len(entries):
                continue
            if bi not in dxc:
                dxc[bi] = entry_dxbc(entries[bi])
            dxb = dxc[bi]
            if dxb is None:
                continue
            stg = chunk_stage(dxb)
            if stg != stage_prefix:
                continue
            kws = list(sp.m_KeywordIndices or [])
            nonzero = sum(1 for k in kws if k)
            key = (nonzero, bi)
            if best is None or key < best[0]:
                best = (key, bi, dxb)
    return best


def lift_program(data):
    fn = tempfile.mktemp(suffix=".dxbc")
    open(fn, "wb").write(data)
    try:
        ptype, lf, body, outs = LH.lift_chunk(fn)
    finally:
        try: os.remove(fn)
        except Exception: pass
    return ptype, lf, body, outs


def build_cb_init(slot, cb_max, slot_info, globals_decls, mat_decls, indent="    "):
    lines = []
    n = cb_max.get(slot, 0)
    if n == 0:
        return lines
    for j in range(n):
        lines.append("%scb%d[%d] = float4(0,0,0,0);" % (indent, slot, j))
    vecs, mats = slot_info.get(slot, ([], []))
    # matrices first (full-slot)
    mat_covered = set()
    for off, end, name in mats:
        if off % 16 != 0:
            continue
        if name not in UNITY_BUILTIN_MATS:
            mat_decls.add("float4x4 " + name + ";")
        for k in range(4):
            j = off // 16 + k
            if j < n:
                lines.append("%scb%d[%d] = colOf(%s, %d);" % (indent, slot, j, name, k))
                mat_covered.add(j)
    for j in range(n):
        if j in mat_covered:
            continue
        terms = []
        ok = True
        for k in range(4):
            pos = j * 16 + k * 4
            hit = None
            for off, end, name, dim in vecs:
                if off <= pos < end:
                    hit = (off, end, name, dim)
                    break
            if hit is None:
                terms.append("0.0")
                continue
            off, end, name, dim = hit
            if not valid_id(name):
                ok = False
                break
            size = end - off
            ctype = {4: "float", 8: "float2", 12: "float3", 16: "float4"}.get(size, "float4")
            if name not in UNITY_BUILTIN_VARS:
                globals_decls.add("%s %s;" % (ctype, name))
            rel = (pos - off) // 4
            if ctype == "float":
                terms.append(name)
            else:
                terms.append("%s.%s" % (name, COMP[min(rel, 3)]))
        if ok:
            lines.append("%scb%d[%d] = float4(%s);" % (indent, slot, j, ", ".join(terms)))
    return lines


def build_pass(p, ss, chunks, helpers_needed):
    # returns (pass_text, ok_real, fail_reasons)
    if p.progVertex is None or p.progFragment is None:
        return fallback_pass(p), False, ["no_vs_ps"]
    # geometry / tessellation check
    for attr in ("progGeometry", "progHull", "progDomain"):
        pr = getattr(p, attr, None)
        if pr is not None:
            try:
                if any(len(x) for x in (pr.m_PlayerSubPrograms or [])):
                    return fallback_pass(p), False, ["geom_tess"]
            except Exception:
                pass
    vb = choose_subprog(p.progVertex, "vs", chunks)
    pb = choose_subprog(p.progFragment, "ps", chunks)
    if not vb or not pb:
        return fallback_pass(p), False, ["missing_vs_or_ps"]
    try:
        _, vlf, vbody, vouts = lift_program(vb[2])
        _, plf, pbody, pouts = lift_program(pb[2])
    except Exception as e:
        return fallback_pass(p), False, ["lift_exc:" + (type(e).__name__ + ":" + str(e)[:50])]
    for lf, body in ((vlf, vbody), (plf, pbody)):
        if lf.unknown:
            return fallback_pass(p), False, ["unk:" + lf.unknown[0].split()[0]]
        joined = "\n".join(body)
        if "icb[" in joined:
            return fallback_pass(p), False, ["icb"]
        if ".Load(" in joined:
            return fallback_pass(p), False, ["Load"]
        if lf.uses_depth or "oDepth" in joined:
            return fallback_pass(p), False, ["depth_out"]

    # signatures
    vch = DX.parse_chunks(vb[2])
    pch = DX.parse_chunks(pb[2])
    try:
        visgn = DX.parse_sig(vch["ISGN"]) if "ISGN" in vch else []
        vosgn = DX.parse_sig(vch["OSGN"]) if "OSGN" in vch else []
        pisgn = DX.parse_sig(pch["ISGN"]) if "ISGN" in pch else []
        posgn = DX.parse_sig(pch["OSGN"]) if "OSGN" in pch else []
    except Exception:
        return fallback_pass(p), False, ["sig_parse"]
    v_non_sv = [x for x in vosgn if x["sys"] == 0 and x["name"] != "SV_POSITION"]
    vs_key = set((x["name"], x["idx"]) for x in v_non_sv)
    vmap = {(x["name"], x["idx"]): x for x in v_non_sv}
    ps_non_sv = [x for x in pisgn if x["sys"] == 0 and x["name"] != "SV_POSITION"]
    ps_keys = set((x["name"], x["idx"]) for x in ps_non_sv)
    if not ps_keys.issubset(vs_key):
        return fallback_pass(p), False, ["sig_mismatch"]
    for x in visgn:
        if x["reg"] > 16: return fallback_pass(p), False, ["reg_too_big"]
    for x in pisgn:
        if x["reg"] > 16: return fallback_pass(p), False, ["reg_too_big"]

    nm_ = name_lookup(p)
    vtex, vslots = prog_meta(p.progVertex, nm_)
    ptex, pslots = prog_meta(p.progFragment, nm_)

    cb_max = {}
    for s, n in list(vlf.cb_max.items()) + list(plf.cb_max.items()):
        cb_max[s] = max(cb_max.get(s, 0), n, 4)
    for s, n in cb_max.items():
        if s > 8 or n > 96:
            return fallback_pass(p), False, ["cb_slot_too_big"]
    tex_ids = sorted(set(vlf.tex) | set(plf.tex))
    tex_decl = {}
    for t in tex_ids:
        tn = ptex.get(t) or vtex.get(t)
        if tn and valid_id(tn) and not tn.startswith("_T"):
            tex_decl[t] = tn
        elif tn in UNITY_BUILTIN_VARS:
            tex_decl[t] = tn
        else:
            tex_decl[t] = "_UnboundT%d" % t

    # structs
    max_vreg = max([0] + [x["reg"] for x in visgn] + [x["reg"] for x in pisgn])
    lines = []
    lines.append("\t\t\tCGPROGRAM")
    lines.append("\t\t\t#pragma vertex vert")
    lines.append("\t\t\t#pragma fragment frag")
    lines.append("\t\t\t#pragma target 3.5")
    for t, tn in sorted(tex_decl.items()):
        if tn in UNITY_BUILTIN_VARS or tn.startswith("unity_"):
            lines.append("\t\t\tsampler2D _SafeTexForT%d;" % t)
            lines.append("\t\t\t#define _T%d _SafeTexForT%d" % (t, t))
        else:
            lines.append("\t\t\tsampler2D %s;" % tn)
            lines.append("\t\t\t#define _T%d %s" % (t, tn))
    # local register variables v0..N are declared inside functions, o registers too
    v_out_fields = []
    seen_r = set()
    for x in v_non_sv:
        if x["reg"] in seen_r: continue
        seen_r.add(x["reg"])
        sem = sem_str(x["name"], x["idx"])
        v_out_fields.append("\t\t\t\tfloat4 o%d : %s;" % (x["reg"], sem))
    lines.append("\t\t\tstruct v2f {")
    lines.append("\t\t\t\tfloat4 pos : SV_POSITION;")
    lines.extend(v_out_fields)
    lines.append("\t\t\t};")
    # input structs
    lines.append("\t\t\tstruct v_in {")
    for x in visgn:
        lines.append("\t\t\t\tfloat4 f%d : %s;" % (x["reg"], sem_str(x["name"], x["idx"])))
    if not visgn:
        lines.append("\t\t\t\tfloat4 f0 : POSITION;")
    lines.append("\t\t\t};")
    lines.append("\t\t\tstruct p_in {")
    lines.append("\t\t\t\tfloat4 pos : SV_POSITION;")
    used_ps_fields = set()
    for i, x in enumerate(ps_non_sv):
        vs_f = vmap[(x["name"], x["idx"])]
        lines.append("\t\t\t\tfloat4 p%d : %s;" % (x["reg"], sem_str(x["name"], x["idx"])))
        used_ps_fields.add(x["reg"])
    if not ps_non_sv:
        lines.append("\t\t\t\tfloat4 p0 : TEXCOORD0;")
    lines.append("\t\t\t};")

    # frag return
    outs_sorted = sorted(o for o in plf.outs.keys() if re.match(r"^o\d+$", o))
    multi = len(outs_sorted) > 1
    if multi:
        lines.append("\t\t\tstruct f_out {")
        for i, o in enumerate(outs_sorted):
            lines.append("\t\t\t\tfloat4 c%d : SV_Target%d;" % (i, i))
        lines.append("\t\t\t};")

    # globals for cb params (insert before structs: collected via dummy then prepend)
    globals_decls = set()
    v_init_lines = build_cb_init_all(vlf.cb_max, vslots, globals_decls)
    p_init_lines = build_cb_init_all(plf.cb_max, pslots, globals_decls)
    # insert global param decls after cb arrays (position: find line of first sampler or struct)
    gtxt = ["\t\t\t" + d for d in sorted(globals_decls)]
    # find insertion index after last float4 cb declaration
    ins_idx = 0
    for i, l in enumerate(lines):
        if l.strip().startswith("#pragma target"):
            ins_idx = i + 1
        elif i >= ins_idx and (l.strip().startswith("sampler2D") or l.strip().startswith("#define _T")):
            ins_idx = i + 1
    lines = lines[:ins_idx] + gtxt + lines[ins_idx:]

    def clean_body(body):
        out = []
        for l in body:
            st_l = l.strip()
            if st_l.startswith("return "):
                out.append("_retFlag = true; break;")
            elif st_l == "while (true) {":
                out.append("while (!(_retFlag)) {")
            else:
                out.append(l)
        return out
    vbody_c = clean_body(vbody)
    pbody_c = clean_body(pbody)
    # vertex shader
    lines.append("\t\t\tv2f vert(v_in input) {")
    lines.append("\t\t\t\tbool _retFlag = false;")
    for r in range(max_vreg + 1):
        lines.append("\t\t\t\tfloat4 v%d = float4(0,0,0,0);" % r)
    for k in range(max(vlf.temps, 4)):
        lines.append("\t\t\t\tfloat4 r%d = float4(0,0,0,0);" % k)
    v_oreg = sorted(set(list(vlf.outs.keys()) + ["o0"]))
    for o in v_oreg:
        if re.match(r"^o\d+$", o):
            lines.append("\t\t\t\tfloat4 %s = float4(0,0,0,0);" % o)
    lines.append("\t\t\t\tfloat oDepth = 0;")
    for s, n in sorted(cb_max.items()):
        lines.append("\t\t\t\tfloat4 cb%d[%d];" % (s, n))
    for x in visgn:
        lines.append("\t\t\t\tv%d = input.f%d;" % (x["reg"], x["reg"]))
    lines.extend("\t\t\t\t" + l for l in v_init_lines)
    lines.append("\t\t\t\tdo {")
    lines.extend("\t\t\t\t" + l for l in vbody_c)
    lines.append("\t\t\t\t} while (false);")
    pos_reg = 0
    for x in vosgn:
        if x["sys"] == 1 or x["name"] == "SV_POSITION":
            pos_reg = x["reg"]
    lines.append("\t\t\t\tv2f o;")
    lines.append("\t\t\t\to.pos = o%d;" % pos_reg)
    for x in v_non_sv:
        lines.append("\t\t\t\to.o%d = o%d;" % (x["reg"], x["reg"]))
    lines.append("\t\t\t\treturn o;")
    lines.append("\t\t\t}")

    # fragment shader
    lines.append("\t\t\t%s frag(p_in input)%s {" % ("f_out" if multi else "float4", "" if multi else " : SV_Target"))
    lines.append("\t\t\t\tbool _retFlag = false;")
    for r in range(max_vreg + 1):
        lines.append("\t\t\t\tfloat4 v%d = float4(0,0,0,0);" % r)
    for k in range(max(plf.temps, 4)):
        lines.append("\t\t\t\tfloat4 r%d = float4(0,0,0,0);" % k)
    for o in sorted(set(list(plf.outs.keys()) + ["o0"])):
        if re.match(r"^o\d+$", o):
            lines.append("\t\t\t\tfloat4 %s = float4(0,0,0,0);" % o)
    lines.append("\t\t\t\tfloat oDepth = 0;")
    for s, n in sorted(cb_max.items()):
        lines.append("\t\t\t\tfloat4 cb%d[%d];" % (s, n))
    for x in pisgn:
        if x["sys"] != 0 or x["name"] == "SV_POSITION":
            lines.append("\t\t\t\tv%d = input.pos;" % x["reg"])
        else:
            lines.append("\t\t\t\tv%d = input.p%d;" % (x["reg"], x["reg"]))
    lines.extend("\t\t\t\t" + l for l in p_init_lines)
    lines.append("\t\t\t\tdo {")
    lines.extend("\t\t\t\t" + l for l in pbody_c)
    lines.append("\t\t\t\t} while (false);")
    if multi:
        lines.append("\t\t\t\tf_out o;")
        for i, o in enumerate(outs_sorted):
            lines.append("\t\t\t\to.c%d = %s;" % (i, o))
        lines.append("\t\t\t\treturn o;")
    else:
        lines.append("\t\t\t\treturn o0;")
    lines.append("\t\t\t}")
    lines.append("\t\t\tENDCG")

    body = pass_state_block(p) + "\n" + "\n".join(lines)
    pnames = getattr(p, "m_Name", "") or ""
    hdr = "\t\tPass {\n"
    if pnames and re.match(r"^[A-Za-z0-9_ ]+$", pnames):
        # original pass name not necessary; keep blank
        pass
    txt = hdr + body + "\n\t\t}"
    return txt, True, []


def build_cb_init_all(cb_max, slot_info, globals_decls):
    lines = []
    for slot in sorted(cb_max.keys()):
        lines.extend(build_cb_init(slot, cb_max, slot_info, globals_decls, globals_decls))
    return lines


def fallback_pass(p):
    st = pass_state_block(p)
    return """\t\tPass {
%s
\t\t\tCGPROGRAM
\t\t\t#pragma vertex vert
\t\t\t#pragma fragment frag
\t\t\t#include "UnityCG.cginc"
\t\t\tsampler2D _MainTex;
\t\t\tstruct a2v { float4 vertex : POSITION; float2 uv : TEXCOORD0; };
\t\t\tstruct v2f { float4 pos : SV_POSITION; float2 uv : TEXCOORD0; };
\t\t\tv2f vert(a2v v) { v2f o; o.pos = UnityObjectToClipPos(v.vertex); o.uv = v.uv; return o; }
\t\t\tfloat4 frag(v2f i) : SV_Target { return tex2D(_MainTex, i.uv); }
\t\t\tENDCG
\t\t}""" % st


HEADER = """// 由 tools/shader_direct/translate_all.py 从原版 DXBC 无 wine 自动直译（寄存器级提升）。
CGINCLUDE
#include "UnityCG.cginc"
float4 colOf(float4x4 m, int c) { return float4(m[0][c], m[1][c], m[2][c], m[3][c]); }
%s
ENDCG
"""


def main():
    ph = {}
    for f in glob.glob(SH_DIR + "/*.shader"):
        t = open(f, encoding="utf-8", errors="ignore").read()
        if "DummyShaderTextExporter" in t:
            m = re.search(r'Shader\s+"([^"]+)"', t)
            if m:
                ph.setdefault(m.group(1), []).append((f, t))
    print("placeholder shader names:", len(ph))
    found = {}
    for name, d in EX.iter_shaders():
        if name in ph and name not in found:
            found[name] = d
    print("found in original assets:", len(found))

    stats = collections.Counter()
    fail_reasons = collections.Counter()
    results = {}  # filepath -> generated text

    for name, d in found.items():
        try:
            raw = EX.decompress(d)
            chunks = extract_entries(d)
            dxbc_list = chunks  # keep name; below build_pass converts
            pf = d.m_ParsedForm
            if not pf.m_SubShaders:
                stats["no_subshader"] += 1
                continue
            # choose first SubShader with passes; prefer most passes among non-deferred? use max passes SubShader
            ss = max(pf.m_SubShaders, key=lambda s: len(s.m_Passes or []))
            if not ss.m_Passes:
                stats["empty_passes"] += 1
                continue
            # find which pass index our renderer hits? all included in order
            passes_txt = []
            real_cnt = 0
            sh_reasons = []
            # resolve each entry to dxbc (None if none)
            dxbc_chunks_resolved = [entry_dxbc(e) for e in chunks]
            for p in ss.m_Passes:
                try:
                    txt, ok, reasons = build_pass(p, ss, chunks, None)
                except Exception as e:
                    import traceback
                    txt, ok, reasons = fallback_pass(p), False, ["exc:" + str(e)[:60]]
                passes_txt.append(txt)
                if ok:
                    real_cnt += 1
                for r in reasons:
                    fail_reasons[r if not r.startswith("lift_exc:") else r[:60]] += 1
                    sh_reasons.append(r)
            # tags
            tags_d = dict(ss.m_Tags.tags) if ss.m_Tags and ss.m_Tags.tags else {}
            tag_str = " ".join('"%s"="%s"' % (k, v) for k, v in tags_d.items() if k != "RenderType") if tags_d else ""
            rt = tags_d.get("RenderType", "Opaque") if tags_d else "Opaque"
            tags_all = 'Tags { "RenderType"="%s" %s }' % (rt, tag_str)
            shader_head_name = re.search(r'Shader\s+"[^"]+"', ph[name][0][1]).group(0)
            props_txt = extract_props(ph[name][0][1])
            lod = getattr(ss, "m_LOD", 100) or 100
            out = "%s {\n\t%s\n\t%s\n\tLOD %s\n\tCGINCLUDE\n\t#include \"UnityCG.cginc\"\n\tfloat4 colOf(float4x4 m, int c) { return float4(m[0][c], m[1][c], m[2][c], m[3][c]); }\n" % (
                shader_head_name, tags_all, props_txt.replace("\n", "\n\t"), lod)
            # HELPERS from lifter
            out += LH.HELPERS + "\n\tENDCG\n\n\tSubShader {\n"
            # Note: tags/props must be inside SubShader for Unity ShaderLab? Properties & Tags belong to SubShader (Properties top-level ok too, Tags top-level allowed? Unity ShaderLab Tags is SubShader-level!). Put Tags inside SubShader instead:
            out = "%s {\n\t%s\n" % (shader_head_name, props_txt)
            out += "\tSubShader {\n\t\t%s\n\t\tLOD %s\n" % (tags_all, lod)
            out += "\t\tCGINCLUDE\n\t\t\t#include \"UnityCG.cginc\"\n\t\t\tfloat4 colOf(float4x4 m, int c) { return float4(m[0][c], m[1][c], m[2][c], m[3][c]); }\n" + LH.HELPERS + "\n\t\tENDCG\n"
            out += "\n".join(passes_txt) + "\n\t}\n\tFallback Off\n}\n"
            for fp, _ in ph[name]:
                results[fp] = out
            stats["real_passes"] += real_cnt
            stats["total_passes"] += len(passes_txt)
            if real_cnt == len(passes_txt):
                stats["shader_all_real"] += 1
            elif real_cnt > 0:
                stats["shader_partial_real"] += 1
            else:
                stats["shader_zero_real"] += 1
        except Exception as e:
            import traceback
            stats["shader_exception"] += 1
            print("EXC shader", name, e)
            traceback.print_exc()

    if "--only" in sys.argv:
        onames = sys.argv[sys.argv.index("--only")+1:]
        results = {k: v for k, v in results.items() if any(o in os.path.basename(k) for o in onames)}
    if "--limit" in sys.argv:
        lim = int(sys.argv[sys.argv.index("--limit")+1])
        keys = sorted(results.keys())[:lim]
        results = {k: results[k] for k in keys}
    # write and verify via glslang
    os.makedirs("/tmp/gen_shaders", exist_ok=True)
    written = []
    for fp, txt in results.items():
        tmp = "/tmp/gen_shaders/" + os.path.basename(fp)
        open(tmp, "w", encoding="utf-8").write(txt)
        written.append((fp, tmp))

    import subprocess
    good = []
    bad_files = []
    # run chk_shader.py in batches
    for i in range(0, len(written), 15):
        batch = written[i:i + 15]
        paths = [b[1] for b in batch]
        r = subprocess.run(["python3", "/tmp/chk_shader.py"] + paths, capture_output=True, text=True, timeout=600)
        out = r.stdout
        okset = set(re.findall(r"^OK (.+?)\s*$", out, re.M))
        for fp, tmp in batch:
            if os.path.basename(tmp) in okset:
                good.append(fp)
                open(fp, "w", encoding="utf-8").write(open(tmp, encoding="utf-8").read())
            else:
                bad_files.append((fp, tmp))
    print("STATS", dict(stats))
    print("glslang passed shaders:", len(good), "failed:", len(bad_files))
    for fp, tmp in bad_files[:10]:
        print("BAD:", os.path.basename(fp))
    open("/tmp/translate_batch1.json", "w").write(json.dumps({
        "good": good, "bad": [b[0] for b in bad_files], "fail_reasons": dict(fail_reasons),
    }, ensure_ascii=False, indent=2))
    print("FAIL_REASONS_TOP", fail_reasons.most_common(20))


if __name__ == "__main__":
    main()
