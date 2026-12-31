import sys, os, re, json, subprocess, shutil, time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gen_shaders_v3 as G
import shader_asm as SA
import translate_all as TA

BACKUP = G.BACKUP
meta = G.meta
env = dict(os.environ, LD_LIBRARY_PATH=os.environ.get('RAFT_DXC_LIB_DIR', '/home/user/tools/dxc22/lib/x64'))
DXC = os.environ.get('RAFT_DXC_BIN', '/home/user/tools/dxc22/bin/x64/dxc')

LM_MAP = {
    'FORWARDBASE': 'ForwardBase', 'FORWARDADD': 'ForwardAdd', 'SHADOWCASTER': 'ShadowCaster',
    'DEFERRED': 'Deferred', 'PREPASSBASE': 'PrepassBase', 'PREPASSLIGHT': 'PrepassLight',
    'META': 'Meta', 'VERTEX': 'Vertex', 'VERTEXLM': 'VertexLM', 'VERTEXLMRGBM': 'VertexLMRGBM',
    'PREPASSFINAL': 'PrepassFinal', 'SHADOWCOLLECTOR': 'ShadowCollector',
    'ALWAYS': 'Always', 'MOTIONVECTORS': 'MotionVectors', 'SCRIPTABLE_RENDER_PIPELINE': 'SRPDefaultUnlit',
}
orig_state_block = SA.state_block


def strip_comments(text):
    text = re.sub(r'/\*.*?\*/', lambda m: ' ' * len(m.group(0)), text, flags=re.S)
    text = re.sub(r'//[^\n]*', '', text)
    return text


def extract_props_clean(text):
    s = strip_comments(text)
    m = re.search(r'\bProperties\s*\{', s)
    if not m:
        return 'Properties\n    {\n    }'
    start = s.index('{', m.start(), m.end())
    depth = 0
    for i in range(start, len(s)):
        c = s[i]
        if c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0:
                return 'Properties\n' + s[start:i + 1]
    return 'Properties\n    {\n    }'


def get_lm_from_tags(tags_obj):
    try:
        items = tags_obj.tags if hasattr(tags_obj, 'tags') else tags_obj
        pairs = list(items.items()) if isinstance(items, dict) else list(items)
        for kv in pairs:
            try:
                k, v = kv[0], kv[1]
            except Exception:
                continue
            if str(k).upper() == 'LIGHTMODE' and str(v).strip():
                return str(v).strip()
    except Exception:
        pass
    return ''


VALID_EXACT_LM = {
    'ForwardBase', 'ForwardAdd', 'ShadowCaster', 'Deferred', 'Meta',
    'PrepassBase', 'PrepassLight', 'PrepassFinal', 'Vertex', 'VertexLM',
    'VertexLMRGBM', 'ShadowCollector', 'MotionVectors', 'Always', 'SRPDefaultUnlit',
}

def clean_state_block(st, light_mode, po=None):
    raw_lm = (light_mode or "").strip()
    tag_lm = get_lm_from_tags(po.m_Tags) if po is not None else ""
    use_lm = tag_lm or raw_lm
    lm_up = use_lm.upper()
    lm_val = LM_MAP.get(lm_up) or (use_lm if use_lm in VALID_EXACT_LM else "")
    txt = orig_state_block(st, "")
    lines = [ln for ln in txt.splitlines() if '"LightMode"' not in ln and ln.strip() != ""]
    if lm_val:
        lines.insert(0, '\t\t\tTags { "LightMode" = "%s" }' % lm_val)
    return "\n".join(lines)


TEST_ONLY_UNITY_PRELUDE = "\n".join([
    "float4 _ProjectionParams;",
    "float4 _Time;",
    "float4 _WorldSpaceLightPos0;",
    "float4 _SinTime;",
    "float4 unity_CameraWorldClipPlanes[6];",
    "float4x4 unity_MatrixVP;",
    "float4x4 unity_ObjectToWorld;",
    "float4x4 unity_WorldToObject;",
    "TextureCube unity_SpecCube0;",
    "TextureCube unity_SpecCube1;",
    "float4 unity_ShadowSplitSpheres[4];",
]) + "\n"


def validate_code(code):
    import tempfile
    fd, ftmp = tempfile.mkstemp(prefix='v3_check_', suffix='.hlsl')
    with os.fdopen(fd, 'w', encoding='utf-8') as fh:
        fh.write(TEST_ONLY_UNITY_PRELUDE + code)
    errs_all = []
    for en, prof in (('vert', 'vs_5_0'), ('frag', 'ps_5_0')):
        r = subprocess.run([DXC, '-T', prof, '-E', en, ftmp], env=env, capture_output=True, text=True, timeout=60)
        if r.returncode != 0:
            errs = [l for l in (r.stdout + r.stderr).splitlines() if 'error' in l.lower()]
            errs_all.append((en, errs))
    return (len(errs_all) == 0), errs_all


def fix_code_until_valid(code):
    for _ in range(8):
        ok, errs_both = validate_code(code)
        if ok:
            return code, True, []
        undecl, redefs, others = set(), set(), []
        for en, errs in errs_both:
            for e in errs:
                m = re.search(r"use of undeclared identifier '([^']+)'", e)
                if m:
                    undecl.add(m.group(1))
                    continue
                m2 = re.search(r"redefinition of '([^']+)'", e)
                if m2:
                    redefs.add(m2.group(1))
                    continue
                others.append(e)
        if redefs and not undecl:
            lines = code.splitlines()
            seen_r, kept, depth = set(), [], 0
            for ln in lines:
                if depth == 0:
                    m = re.match(r'^(?:float4x4|float4|float|int4|int|Texture\w+|Sampler\w+)\s+(\w+)\s*(?:\[|\s*;)', ln)
                    if m:
                        if m.group(1) in seen_r:
                            continue
                        seen_r.add(m.group(1))
                depth += ln.count('{') - ln.count('}')
                if depth < 0:
                    depth = 0
                kept.append(ln)
            code = '\n'.join(kept)
            continue
        if not undecl:
            return code, False, others[:3]
        adds = []
        for u in sorted(undecl):
            ismat = ('mul(%s,' % u) in code or u in ('unity_ObjectToWorld', 'unity_WorldToObject', 'unity_MatrixMVP', 'unity_MatrixVP', 'unity_MatrixV') or 'Matrix' in u
            istex = (u + '.Sample') in code or (u + '.Load') in code
            if istex:
                decl = ('TextureCube ' if ('Cube' in u or 'SpecCube' in u) else 'Texture2D ') + u + ';'
            elif u.startswith('sampler_') or u in ('s0', 'scmp0'):
                decl = 'SamplerState ' + u + ';'
            else:
                decl = ('float4x4 ' if ismat else 'float4 ') + u + ';'
            adds.append(decl)
        code = '\n'.join(adds) + '\n' + code
    ok, errs = validate_code(code)
    flat = [e for _, el in errs for e in el[:2]][:4]
    return code, ok, flat


def main():
    t0 = time.time()
    out_written = total_passes = bad_passes = skipped = 0
    cb_total_regs = cb_named_regs = 0
    bad_details = []
    grabs_added = []
    from collections import Counter
    unnamed_cb = Counter()
    pass_counts = []
    backup_cur = '/tmp/shader_backup_v2_broken'
    os.makedirs(backup_cur, exist_ok=True)

    for repo_file, sh in sorted(G.file_to_sh_final.items()):
        fn = os.path.basename(repo_file)
        orig_text = open(os.path.join(BACKUP, fn)).read()
        orig_clean = strip_comments(orig_text)
        shader_hdr = re.search(r'\bShader\s+"([^"]+)"', orig_clean[:8000]).group(1)
        props = extract_props_clean(orig_text)
        prop_dims = G.parse_prop_dims(props)
        d = G.parsed_by_name.get(sh['name'])
        if d is None:
            continue
        TA._ENTRY_CACHE.clear()
        chunks = TA.extract_entries(d)
        p = d.m_ParsedForm

        lookup = {}
        for ssi, ss in enumerate(p.m_SubShaders):
            for pi, p_obj in enumerate(ss.m_Passes):
                for role, pr, want_pt in (('vs', p_obj.progVertex, 1), ('ps', p_obj.progFragment, 0)):
                    if pr is None:
                        continue
                    cands = G.pick_candidates(chunks, pr, want_pt)
                    if not cands:
                        continue
                    score, gi, ki, bi, dxb, tmap, pbi = cands[0]
                    nm__ = TA.name_lookup(p_obj)
                    for tp in pr.m_CommonParameters.m_TextureParams:
                        idx = int(tp.m_Index)
                        if idx not in tmap:
                            tmap[idx] = (nm__(tp.m_NameIndex), 4)
                    lookup[(role, ssi, pi, ki)] = (pbi, tmap, pr, p_obj)

        subs_text = []
        file_passes = 0
        for ssi, sub in enumerate(sh['subshaders']):
            pass_texts = []
            for pi, mp in enumerate(sub['passes']):
                vs_file = mp.get('vs_file') or ''
                ps_file = mp.get('ps_file') or ''
                if not vs_file or not ps_file or not os.path.exists(vs_file) or not os.path.exists(ps_file):
                    po_gp = None
                    try:
                        po_gp = p.m_SubShaders[ssi].m_Passes[pi]
                    except Exception:
                        po_gp = None
                    if po_gp is not None and int(po_gp.m_Type) == 2:
                        tex_name = (po_gp.m_TextureName or '').strip()
                        gtxt = ('GrabPass { "%s" }' % tex_name) if tex_name else 'GrabPass {}'
                        pass_texts.append('        ' + gtxt)
                        grabs_added.append(fn)
                    else:
                        skipped += 1
                    continue
                mv = re.search(r'_s(\d+)p(\d+)_vs_k(\d+)\.hlsl$', vs_file)
                mp_p = re.search(r'_s(\d+)p(\d+)_ps_k(\d+)\.hlsl$', ps_file)
                if not mv or not mp_p:
                    skipped += 1
                    continue
                kv = ('vs', int(mv.group(1)), int(mv.group(2)), int(mv.group(3)))
                kp = ('ps', int(mp_p.group(1)), int(mp_p.group(2)), int(mp_p.group(3)))
                if kv not in lookup or kp not in lookup:
                    skipped += 1
                    continue
                vs_pbi, vs_tmap, pr_v, p_v = lookup[kv]
                ps_pbi, ps_tmap, pr_p, p_p = lookup[kp]
                cb_v, slot_v = G.merge_variant_cb_info(pr_v, p_v, chunks, vs_pbi)
                cb_p, slot_p = G.merge_variant_cb_info(pr_p, p_p, chunks, ps_pbi)
                code, extra = G.assemble_pair_clean(
                    open(vs_file).read(), open(ps_file).read(), vs_tmap, ps_tmap,
                    (cb_v, slot_v), (cb_p, slot_p), prop_dims)
                for st in extra[0] + extra[1]:
                    cb_total_regs += len(st[6])
                    cb_named_regs += len(st[5])
                    nm_missing = len(st[6]) - len(st[5])
                    if nm_missing:
                        unnamed_cb[str(st[1])] += nm_missing
                code, ok, errs = fix_code_until_valid(code)
                if not ok:
                    bad_passes += 1
                    if len(bad_details) < 20:
                        ex_lines = []
                        for e in errs[:2]:
                            mlm = re.search(r'hlsl:(\d+):', e)
                            cl = code.splitlines()
                            if mlm:
                                lnno = int(mlm.group(1))
                                ex_lines.append(cl[lnno-1].strip()[:150] if lnno <= len(cl) else '?')
                        bad_details.append((fn, ssi, pi, errs[:2], ex_lines))
                    continue
                total_passes += 1
                st_blk = clean_state_block(mp.get('state') or {}, mp.get('light_mode') or '', p.m_SubShaders[ssi].m_Passes[pi] if ssi < len(p.m_SubShaders) and pi < len(p.m_SubShaders[ssi].m_Passes) else None)
                cg = '            CGPROGRAM\n            #pragma target 4.5\n            #pragma vertex vert\n            #pragma fragment frag\n' + code + '\n            ENDCG'
                pass_texts.append('        Pass\n        {\n' + st_blk + '\n' + cg + '\n        }')
                file_passes += 1
            if pass_texts:
                stags = [(k, v) for k, v in sub.get('tags', []) if str(k).upper() != 'LIGHTMODE']
                tag_str = 'Tags { ' + ' '.join('"%s" = "%s"' % (k, v) for k, v in stags) + ' }' if stags else ''
                try:
                    lod_val = int(sub.get('lod') or 200)
                except Exception:
                    lod_val = 200
                if lod_val <= 0:
                    lod_val = 200
                subs_text.append('    SubShader\n    {\n        ' + tag_str + '\n        LOD %d\n' % lod_val + '\n'.join(pass_texts) + '\n    }')
        if subs_text:
            present_props = set(m.group(1) for m in re.finditer(r'(\w+)\s*\(', props))
            adds = []
            all_sub = '\n'.join(subs_text)
            for m in re.finditer(r'\b(Texture2D|TextureCube|Texture2DArray|Texture3D)\s+(_\w+)\s*;', all_sub):
                kind, name = m.group(1), m.group(2)
                if name in present_props or name.startswith('_Unmapped'):
                    continue
                present_props.add(name)
                dt = {'Texture2D': '2D', 'TextureCube': 'Cube', 'Texture3D': '3D', 'Texture2DArray': '2DArray'}[kind]
                adds.append('        %s ("%s", %s) = "white" {}' % (name, name[1:], dt))
            props_final = props
            if adds:
                pos = props_final.rfind('}')
                props_final = props_final[:pos] + '\n' + '\n'.join(adds) + '\n    ' + props_final[pos:]
            if os.path.exists(repo_file) and not os.path.exists(os.path.join(backup_cur, fn)):
                shutil.copy2(repo_file, os.path.join(backup_cur, fn))
            out = 'Shader "%s"\n{\n    %s\n%s\n    Fallback Off\n}\n' % (shader_hdr, props_final, '\n'.join(subs_text))
            open(repo_file, 'w').write(out)
            out_written += 1
            pass_counts.append((fn, file_passes))

    print('V3 DONE files=%d passes=%d bad=%d skipped=%d time=%.1fs' % (out_written, total_passes, bad_passes, skipped, time.time() - t0), flush=True)
    print('CB named reg coverage: %d / %d (%.1f%%)' % (cb_named_regs, cb_total_regs, 100.0 * cb_named_regs / max(1, cb_total_regs)))
    print('pass counts min/avg/max:', (min(c for _, c in pass_counts) if pass_counts else 0, round(sum(c for _, c in pass_counts) / max(1, len(pass_counts)), 2), max(c for _, c in pass_counts) if pass_counts else 0))
    print('bad samples:', bad_details[:10])
    print('GrabPass added count:', len(grabs_added))
    print('unnamed refs by cbname top15:', unnamed_cb.most_common(15))


if __name__ == '__main__':
    main()
