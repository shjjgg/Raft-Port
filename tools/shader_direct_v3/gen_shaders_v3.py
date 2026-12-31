import sys, os, re, json, struct, subprocess, shutil, time

HERE = os.path.dirname(os.path.abspath(__file__))
REPO_ROOT = os.path.abspath(os.path.join(HERE, '..', '..'))
for _p in (HERE, os.path.join(REPO_ROOT, 'tools', 'shader_direct')):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import shader_asm as SA
import extract_dxbc as EX
import translate_all as TA
import parse_pbi as P

OUT_DIR = os.environ.get('RAFT_SHADER_OUT_DIR', os.path.join(REPO_ROOT, 'Assets', 'Shader'))
BACKUP = os.environ.get('RAFT_SHADER_BACKUP_DIR', '/tmp/shader_backup_before_v2')
WORK = os.environ.get('RAFT_SHADER_WORK', '/tmp/raft_dxbc_jobs')
_meta_path = os.path.join(WORK, 'meta.json')
if os.path.exists(_meta_path):
    with open(_meta_path, encoding='utf-8') as _mf:
        meta = json.load(_mf)['shaders']
else:
    meta = []
t0 = time.time()


def is_ident(s):
    return bool(s) and re.match(r'^[A-Za-z_]\w*$', s) is not None


# ---------------- shader file assignment (identical to write_all_shaders.py) ----------------
all_files = sorted(f for f in os.listdir(BACKUP) if f.endswith('.shader')) if os.path.isdir(BACKUP) else []
by_name = {}
for sh in meta:
    by_name.setdefault(sh['name'], []).append(sh)
file_to_sh_final = {}
for fn in all_files:
    matched = [sh for sh in meta if fn in [os.path.basename(x) for x in sh.get('repo_files', [sh['repo_file']])]]
    if len(matched) == 1:
        file_to_sh_final[os.path.join(OUT_DIR, fn)] = matched[0]
for nm, shs in by_name.items():
    if len(shs) > 1:
        flist = []
        for s in shs:
            for rf in s.get('repo_files', []):
                if rf not in flist:
                    flist.append(rf)
        for i, rf in enumerate(flist):
            file_to_sh_final[rf] = shs[min(i, len(shs) - 1)]


import pickle
try:
    _pk_p = os.path.join(HERE, 'builtin_cginc_layouts.pkl')
    if not os.path.exists(_pk_p):
        _pk_p = '/tmp/builtin_cginc_layouts.pkl'
    with open(_pk_p, 'rb') as _pkf:
        _raw_bl = pickle.load(_pkf)
except Exception:
    _raw_bl = {}
BUILTIN_LAYOUTS = {k: v for k, v in _raw_bl.items() if k and k != '$Globals'}

wanted_names = set(sh['name'] for sh in file_to_sh_final.values())
parsed_by_name = {}
if not isinstance(wanted_names, (set, frozenset, list)) or len(wanted_names) > 0:
    for name, d in EX.iter_shaders():
        if name in wanted_names and name not in parsed_by_name:
            parsed_by_name[name] = d
print('loaded parsed shaders: %d/%d in %.1fs' % (len(parsed_by_name), len(wanted_names), time.time() - t0), flush=True)


# ---------------- binary helpers ----------------
def shdr_prog_type(dxbc):
    if not dxbc or dxbc[:4] != b'DXBC':
        return -1
    n = struct.unpack_from('<I', dxbc, 28)[0]
    offs = struct.unpack_from('<%dI' % n, dxbc, 32)
    for o in offs:
        if dxbc[o:o + 4] in (b'SHDR', b'SHEX'):
            return (struct.unpack_from('<I', dxbc, o + 8)[0] >> 16) & 0xFFFF
    return -1


def param_tex_map(blob):
    out = {}
    pos, n = 0, len(blob)
    while pos + 4 <= n:
        slen = struct.unpack_from('<I', blob, pos)[0]
        if 2 <= slen <= 120 and pos + 4 + slen <= n:
            sbytes = blob[pos + 4:pos + 4 + slen]
            if all((65 <= b <= 90) or (97 <= b <= 122) or (48 <= b <= 57) or b == 95 for b in sbytes):
                pad_end = (pos + 4 + slen + 3) & ~3
                if pad_end + 16 <= n:
                    v0, v1, v2, v3 = struct.unpack_from('<4i', blob, pad_end)
                    if v0 == 0 and 0 <= v1 <= 31 and v3 in (2, 3, 4, 5, 6, 8, 10) and -1 <= v2 < 16:
                        out[v1] = (sbytes.decode('ascii'), v3)
                        pos = pad_end + 16
                        continue
        pos += 4
    return out


def pick_candidates(chunks, pr, want_pt):
    candidates = []
    subs = pr.m_PlayerSubPrograms
    pbi_grid = pr.m_ParameterBlobIndices
    for gi in range(len(subs)):
        row = subs[gi]
        if not row:
            continue
        for ki in range(len(row)):
            sp = row[ki]
            if sp is None:
                continue
            bi = int(sp.m_BlobIndex)
            if bi < 0 or bi >= len(chunks):
                continue
            dxb = TA.entry_dxbc(chunks[bi])
            if shdr_prog_type(dxb) != want_pt:
                continue
            pbi = int(pbi_grid[gi][ki]) if gi < len(pbi_grid) and ki < len(pbi_grid[gi]) else -1
            tmap = param_tex_map(chunks[pbi]) if (0 <= pbi < len(chunks)) else {}
            kw_n = len(sp.m_KeywordIndices or [])
            score = (1000 if tmap else 0) - kw_n
            candidates.append((score, gi, ki, bi, dxb, tmap, pbi))
    candidates.sort(key=lambda x: x[0], reverse=True)
    return candidates


def greedy_cbs(b):
    p = 24
    out = []
    while p + 4 <= len(b):
        try:
            cb, p3 = P.parse_cbuffer(b, p)
            if not (cb['name'].startswith('$') or is_ident(cb['name'])):
                break
            for pr in cb['params']:
                if not is_ident(pr['name']):
                    raise ValueError('bad pname')
            out.append(cb)
            p = p3
        except Exception:
            break
    return out, p


def merge_variant_cb_info(pr, p, chunks, pbi):
    cb_defs = {}
    slot_cb = {}
    cp = pr.m_CommonParameters
    nm_ = TA.name_lookup(p)
    # hardware slots resolved from blob hints + body matching
    for cb in cp.m_ConstantBuffers:
        cname = nm_(cb.m_NameIndex)
        d = cb_defs.setdefault(cname, {})
        bsize = getattr(cb, 'm_Size', 0) or 0
        d['_byteSize'] = max(d.get('_byteSize', 0), bsize)
        for v in cb.m_VectorParams:
            pn = nm_(v.m_NameIndex)
            if not is_ident(pn):
                continue
            asz = int(getattr(v, 'm_ArraySize', 0) or 0)
            cnt = asz if asz > 1 else 1
            cols = int(v.m_Dim) or 1
            off = int(v.m_Index)
            mtype = int(getattr(v, 'm_Type', 0) or 0)
            if cols < 1 or cols > 4 or off < 0:
                continue
            d[(pn, off)] = {'name': pn, 'off': off, 'rows': 1, 'cols': cols, 'asz': cnt, 'is_mat': False, 'mtype': mtype, 'nbytes': 16 * cnt if cnt > 1 else 4 * cols}
        for m in cb.m_MatrixParams:
            mn = nm_(m.m_NameIndex)
            if not is_ident(mn):
                continue
            asz = int(getattr(m, 'm_ArraySize', 0) or 0)
            cnt = asz if asz > 1 else 1
            off = int(m.m_Index)
            d[(mn, off)] = {'name': mn, 'off': off, 'rows': 4, 'cols': 4, 'asz': cnt, 'is_mat': True, 'mtype': 0, 'nbytes': 64 * cnt}
    # Also top-level cp.m_VectorParams / m_MatrixParams if non-empty
    for v in cp.m_VectorParams:
        pn = nm_(v.m_NameIndex)
        if is_ident(pn):
            cb_defs.setdefault('$Globals', {}).setdefault((pn, int(v.m_Index)), {'name': pn, 'off': int(v.m_Index), 'rows': 1, 'cols': int(v.m_Dim) or 1, 'asz': max(1, int(v.m_ArraySize or 0)), 'is_mat': False, 'mtype': int(v.m_Type or 0), 'nbytes': 4 * (int(v.m_Dim) or 1)})

    if 0 <= pbi < len(chunks):
        b = chunks[pbi]
        if len(b) >= 28 and b[:4] == P.MAGIC:
            cb_blob, endp = greedy_cbs(b)
            cb_names = set(cb_defs.keys()) | set(c['name'] for c in cb_blob)
            for c in cb_blob:
                d = cb_defs.setdefault(c['name'], {})
                d['_byteSize'] = max(d.get('_byteSize', 0), c['byteSize'])
                for x in c['params']:
                    key = (x['name'], x['off'])
                    if key not in d:
                        d[key] = {'name': x['name'], 'off': x['off'], 'rows': x['rows'], 'cols': x['cols'], 'asz': x['asz'], 'is_mat': x['rows'] > 1, 'mtype': 0, 'nbytes': x['bytes']}
            if endp + 4 <= len(b):
                bc = struct.unpack_from('<i', b, endp)[0]
                q = endp + 4
                if 0 <= bc <= 64:
                    good = []
                    for _ in range(bc):
                        try:
                            nm, q2 = P.rstr(b, q)
                        except Exception:
                            break
                        if nm not in cb_names or q2 + 12 > len(b):
                            break
                        vals = struct.unpack_from('<3i', b, q2)
                        q = q2 + 12
                        good.append((nm, vals))
                    for nm, vals in good:
                        slot = int(vals[1])
                        if 0 <= slot < 16:
                            slot_cb.setdefault(slot, nm)
            # common m_Index is list ordinal, not hardware cb slot: do not set slot_cb from it
    # merge global Unity built-in engine constant layouts into gaps only (never override variant)
    for cname, bld in BUILTIN_LAYOUTS.items():
        if not cname.startswith('Unity'):
            continue
        d = cb_defs.setdefault(cname, {})
        d['_byteSize'] = max(d.get('_byteSize', 0), bld.get('_byteSize', 0))
        existing = [v for k, v in list(d.items()) if isinstance(k, tuple)]
        for k, p in bld.items():
            if not isinstance(k, tuple):
                continue
            key = (p['name'], p['off'])
            if key in d:
                continue
            span_p = 64 if p['is_mat'] else max(4, p['nbytes'])
            # check byte overlap at p's first 16B block with existing non-array params
            overlap = False
            for e in existing:
                span_e = 64 * e['asz'] if e['is_mat'] else max(4, e['nbytes'])
                if not (p['off'] + min(span_p, 16) <= e['off'] or p['off'] >= e['off'] + min(span_e, 16 * max(1, e['asz']))):
                    overlap = True
                    break
            if not overlap:
                d[key] = p
    return cb_defs, slot_cb


# ---------------- code emission ----------------
TEXTURE_KIND_BY_CODE = {2: 'Texture2D', 3: 'Texture2DArray', 4: 'Texture2D', 5: 'Texture2DArray', 6: 'Texture3D', 8: 'TextureCube', 10: 'Texture2DArray'}

# Variables Unity's shader prelude injects automatically on relevant backends (must not be redeclared).
UNITY_BUILTIN_GLOBALS = frozenset({
    '_ProjectionParams',
    '_Time',
    '_WorldSpaceLightPos0',
    'unity_CameraWorldClipPlanes',
    'unity_MatrixVP',
    'unity_ObjectToWorld',
    'unity_SpecCube0',
    'unity_SpecCube1',
    'unity_WorldToObject',
    '_SinTime',
})
# Per-name HLSL #if conditions for built-ins that Unity injects only on specific backends / variants.
BUILTIN_GUARD_CONDITIONS = {
    'glstate_lightmodel_ambient': '!defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)',
    'glstate_matrix_projection': '!defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)',
    'unity_AmbientSky': '!defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)',
    'unity_ShadowSplitSpheres': 'defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)',
}


def parse_prop_dims(props_block):
    dims = {}
    for m in re.finditer(r'(\w+)\s*\(\s*"[^"]*"\s*,\s*(2D|Cube|3D|2DArray)\s*\)', props_block):
        dims[m.group(1)] = {'2D': 'Texture2D', 'Cube': 'TextureCube', '3D': 'Texture3D', '2DArray': 'Texture2DArray'}[m.group(2)]
    return dims


def _comp_of_nonmat(p, pos):
    name, off = p['name'], p['off']
    if p['asz'] > 1:
        rel = pos - off
        e = rel // 16
        comp = 'xyzw'[(rel % 16) // 4]
        expr = '%s[%d].%s' % (name, e, comp)
    else:
        rel = (pos - off) // 4
        comp = 'xyzw'[min(3, max(0, rel))]
        expr = '%s.%s' % (name, comp)
    if p['mtype'] in (1, 2):
        return 'asfloat(%s)' % expr
    return expr


def reg_init_expr(B, nonmats, mats):
    # returns (float4_expr, [decl_lines], named_bool)
    non_cover = [p for p in nonmats if p['off'] <= B < p['off'] + max(4, p['nbytes']) and (B - p['off']) % 16 == 0 and B + 16 <= p['off'] + max(4, p['nbytes']) and not (p['asz'] > 1 and (B - p['off']) % 16 != 0)]
    # exact 16-byte aligned vector (or array element) starting at B:
    full_vec = None
    for p in non_cover:
        if p['asz'] == 1 and p['cols'] == 4 and p['off'] == B:
            full_vec = p
            break
        if p['asz'] > 1 and p['cols'] == 4 and (B - p['off']) % 16 == 0:
            full_vec = p
            break
    if full_vec is not None:
        base = full_vec['name'] if full_vec['asz'] <= 1 else '%s[%d]' % (full_vec['name'], (B - full_vec['off']) // 16)
        expr = base if full_vec['mtype'] not in (1, 2) else 'asfloat(%s)' % base
        return expr, [global_decl_for_param(full_vec)], True

    mat_col = None
    for p in mats:
        if p['off'] <= B < p['off'] + 64 * p['asz'] and (B - p['off']) % 16 == 0:
            mat_col = p
            break
    # if nonmats cover all 4 scalar positions, prefer scalar terms over matrix only if no matrix at exact column alignment
    # Actually matrix column (16B) and 4 scalars at same 16B describe the same bytes; prefer matrix column when aligned!
    if mat_col is not None:
        e = (B - mat_col['off']) // 64
        kcol = ((B - mat_col['off']) % 64) // 16
        base = mat_col['name'] if mat_col['asz'] <= 1 else '%s[%d]' % (mat_col['name'], e)
        return 'float4(%s[0][%d], %s[1][%d], %s[2][%d], %s[3][%d])' % (base, kcol, base, kcol, base, kcol, base, kcol), [global_decl_for_param(mat_col)], True

    comps = []
    decls = []
    named = 0
    for k in range(4):
        pos = B + 4 * k
        best = None
        for p in nonmats:
            span = max(4, p['nbytes'])
            if p['off'] <= pos < p['off'] + span:
                if best is None or p['off'] > best['off'] or (p['off'] == best['off'] and span < max(4, best['nbytes'])):
                    best = p
        if best is not None:
            named += 1
            comps.append(_comp_of_nonmat(best, pos))
            dl = global_decl_for_param(best)
            if dl not in decls:
                decls.append(dl)
        else:
            comps.append('0.0')
    return 'float4(%s)' % ', '.join(comps), decls, (named > 0)


def global_decl_for_param(p):
    name = p['name']
    arr = ('[%d]' % p['asz']) if p['asz'] > 1 else ''
    if p['is_mat']:
        return 'float4x4 %s%s;' % (name, arr)
    if p['mtype'] in (1, 2):
        return 'int4 %s%s;' % (name, arr)
    return 'float4 %s%s;' % (name, arr)



def _cb_params_slotmap(cparams, csz):
    slot_names = {}
    for k, p in cparams.items():
        if not isinstance(k, tuple):
            continue
        nm = p['name']
        off = int(p['off'])
        is_mat = bool(p.get('is_mat')) or int(p.get('rows', 1)) > 1
        asz = int(p.get('asz') or 1)
        span = (64 if is_mat else 16) * max(1, asz)
        end = min(span, csz - off) if csz else span
        for b in range(0, max(end, 16), 16):
            slot_names[(off + b) // 16] = nm
    return slot_names


def _cb_access_info(body, slot):
    max_idx = -1
    st_set = set()
    has_dyn = False
    flat_re = r'\bcb' + str(slot) + r'\s*\[\s*\d+\s*\]\s*\[[^\]]+\]'
    masked = re.sub(flat_re, '', body)
    for idx in re.findall(r'\bcb' + str(slot) + r'\s*\[\s*(\d+)\s*\]', masked):
        st_set.add(int(idx))
        max_idx = max(max_idx, int(idx))
    for m in re.finditer(r'\bcb' + str(slot) + r'\[\s*(\d+)\s*\]\s*\[\s*([^\]]+)\]', body):
        a = int(m.group(1))
        btxt = m.group(2).strip()
        if re.fullmatch(r'[0-3]', btxt):
            st_set.add(a)
            max_idx = max(max_idx, a)
        else:
            st_set.update((a, a + 1, a + 2, a + 3))
            max_idx = max(max_idx, a + 3)
    for m in re.finditer(r'\bcb' + str(slot) + r'\s*\[\s*([^\d\]][^\]]*)\]', masked):
        has_dyn = True
    return max_idx, st_set, has_dyn


def solve_slot_cb_from_body(body, cb_defs, blob_hints):
    cand = {}
    for cn, entry in cb_defs.items():
        csz = int(entry.get('_byteSize', 0) or 0) if isinstance(entry, dict) else 0
        cand[cn] = (csz, _cb_params_slotmap(entry if isinstance(entry, dict) else {}, csz))
    for bn, bd in BUILTIN_LAYOUTS.items():
        if bn not in cand:
            e = {k: v for k, v in bd.items() if isinstance(k, tuple)}
            cand[bn] = (int(bd['_byteSize']), _cb_params_slotmap(e, int(bd['_byteSize'])))
    slots = sorted(set(int(x) for x in re.findall(r'\bcb(\d+)\s*\[', body)))
    access = {s: _cb_access_info(body, s) for s in slots}
    assigned = {}
    used_cn = set()
    for s, cn in (blob_hints or {}).items():
        if s in access and cn in cand and cn not in used_cn:
            csz = cand[cn][0]
            mx = access[s][0]
            if csz > 0 and (mx < csz // 16 or access[s][2]):
                assigned[s] = cn
                used_cn.add(cn)
    pairs = []
    for s in slots:
        if s in assigned:
            continue
        mx, st, has_dyn = access[s]
        for cn, (csz, pm) in cand.items():
            if cn in used_cn or csz <= 0:
                continue
            nslot = csz // 16
            if mx >= nslot and not has_dyn:
                continue
            if mx >= nslot and has_dyn and mx > nslot + 8 and csz < 1024:
                continue
            hits = sum(1 for i in st if i in pm)
            frac = hits / max(len(st), 1)
            sc = frac * 100.0 + min(hits, 40) * 0.1
            if s == 0 and cn == '$Globals':
                sc += 2.0
            pairs.append((sc, s, cn))
    pairs.sort(key=lambda x: -x[0])
    for sc, s, cn in pairs:
        if sc < 10.0:
            continue
        if s in assigned or cn in used_cn:
            continue
        assigned[s] = cn
        used_cn.add(cn)
    return assigned


def stage_info(hlsl_text, tmap, cb_defs, slot_cb, prop_dims):
    m = re.search(r'\bmain\s*\(', hlsl_text)
    ret_type, params, tail, prefix, body = SA.split_main(hlsl_text)
    st_list = SA.structs_of(prefix)
    const_arrs = [x.group(0) for x in re.finditer(r'static\s+const\s+[^=;]+=\s*\{.*?\}\s*;', prefix, re.S)]
    pref_clean = re.sub(r'struct\s+\w+\s*\{.*?\}\s*;', '', prefix, flags=re.S)
    cb_inners = []
    for cm in re.finditer(r'cbuffer\s+[^\{]*\{', prefix):
        ce = SA.brace_end(prefix, cm.end() - 1)
        cb_inners.append(prefix[cm.end():ce])
    pref_scan = pref_clean + '\n' + '\n'.join(cb_inners)
    prefix_decls = {}
    ptypes = ('float4x4', 'float4', 'float3', 'float2', 'float', 'int4', 'int3', 'int2', 'int', 'uint4', 'uint', 'half4', 'half', 'bool4', 'bool')
    for dm in re.finditer(r'(?m)^\s*(' + '|'.join(ptypes) + r')\s+([A-Za-z_]\w*)\s*(?:\[\s*(\d+)\s*\])?\s*;', pref_scan):
        ty, nm, arr = dm.group(1), dm.group(2), dm.group(3)
        if nm.startswith('cb') and nm[2:].isdigit():
            continue
        prefix_decls[nm] = (ty, int(arr) if arr else 0)


    ttypes = {}
    for mm in re.finditer(r'(Texture1D|Texture2D|Texture3D|TextureCube|Texture2DArray)\s*(?:<[^>]*>)?\s*([A-Za-z_]\w*)\s*(?::\s*register\([^)]*\))?\s*;', prefix):
        ttypes[mm.group(2)] = mm.group(1)
    # local variable indices named tN declared in this HLSL stage
    local_tnums = set(int(m.group(1)) for m in re.finditer(r'\b(?:float\d?(?:x\d)?|int\d?|uint\d?|half\d?)\s+t(\d+)\b', hlsl_text))
    tex_map_slot = {}
    tex_decl = {}
    used_tslots = sorted(set(int(x) for x in re.findall(r'(?<![.\w])t(\d+)\s*\.\s*(?:Sample|Load|Gather|GetDimensions)', body)))
    for slot in used_tslots:
        entry = tmap.get(slot) if tmap else None
        if entry is None and tmap:
            entry = tmap.get(str(slot))
        prop = entry[0] if entry else None
        tcode = entry[1] if entry and len(entry) > 1 else 4
        if prop and is_ident(prop):
            kind = ttypes.get('t%d' % slot) or TEXTURE_KIND_BY_CODE.get(tcode, 'Texture2D')
            tex_decl[prop] = kind
        else:
            prop = '_UnmappedTex%d' % slot
            tex_decl[prop] = ttypes.get('t%d' % slot, 'Texture2D')
        tex_map_slot[slot] = prop

    def repl_tex_method(m):
        s = int(m.group(1))
        if s not in tex_map_slot:
            prop = '_UnmappedTex%d' % s
            tex_decl[prop] = 'Texture2D'
            tex_map_slot[s] = prop
        return tex_map_slot[s] + m.group(2)
    body = re.sub(r'(?<![.\w])t(\d+)\s*(\.\s*(?:Sample\w*|Load\w*|Gather\w*|GetDimensions)\b)', repl_tex_method, body)

    # leftover bare tN tokens that are textures (not local vars and not struct fields)
    leftover_slots = set(int(x) for x in re.findall(r'(?<![.\w])t(\d+)\b', body)) - local_tnums
    for slot in sorted(leftover_slots):
        prop = tex_map_slot.get(slot)
        if prop is None:
            entry = tmap.get(slot) if tmap else None
            if entry is None and tmap:
                entry = tmap.get(str(slot))
            nm2 = entry[0] if entry and is_ident(entry[0]) else '_UnmappedTex%d' % slot
            prop = nm2
            tex_map_slot[slot] = prop
        tcode_l = entry[1] if entry and len(entry) > 1 else 4
        # setdefault: NEVER downgrade an already-determined TextureCube/Texture3D back to Texture2D
        tex_decl.setdefault(prop, ttypes.get('t%d' % slot) or TEXTURE_KIND_BY_CODE.get(tcode_l, 'Texture2D'))
        body = re.sub(r'(?<![.\w])t%d\b' % slot, prop, body)

    cb_inits = []
    slot_stats = []
    decls_all = []
    def repl_cb2(m):
        sub = m.group(3).strip()
        if sub in ('0', '1', '2', '3'):
            return m.group(0)
        return 'cb%s[%s + (uint)(%s)]' % (m.group(1), m.group(2), sub)
    slot_cb = solve_slot_cb_from_body(body, cb_defs, slot_cb)
    body = re.sub(r'\bcb(\d+)\[(\d+)\]\[([^\]]+)\]', repl_cb2, body)
    has_dynamic_flat = set(int(x) for x in re.findall(r'\bcb(\d+)\[\d+\s*\+', body))
    cb_slots_used = sorted(set(int(x) for x in re.findall(r'\bcb(\d+)\s*\[', body)))
    for slot in cb_slots_used:
        s_matches = [int(x) for x in re.findall(r'\bcb%d\s*\[\s*(\d+)\s*\]' % slot, body)]
        dynamic_idx = bool(re.search(r'\bcb%d\s*\[\s*(?:[a-zA-Z_]\w*|\()' % slot, body))
        cbname = slot_cb.get(slot)
        cparams = cb_defs.get(cbname, {}) if cbname else {}
        all_p = [v for k, v in cparams.items() if isinstance(k, tuple)]
        nonmats = [p for p in all_p if not p['is_mat']]
        mats = [p for p in all_p if p['is_mat']]
        byte_size = int(cparams.get('_byteSize', 0) or 0)
        max_idx = max(s_matches) if s_matches else 0
        if dynamic_idx or slot in has_dynamic_flat:
            n = min(max(byte_size // 16, max_idx + 1, 64), 8192)
        else:
            n = max_idx + 1
        n = min(max(n, 1), 8192)
        covered = 0
        ref_set = set(s_matches)
        slot_named_flags = {}
        init_lines = ['float4 cb%d[%d];' % (slot, n)]
        for j in range(n):
            expr, decls, has_name = reg_init_expr(j * 16, nonmats, mats)
            if has_name:
                covered += 1
                for dl in decls:
                    if dl not in decls_all:
                        decls_all.append(dl)
            slot_named_flags[j] = has_name
            init_lines.append('cb%d[%d] = %s;' % (slot, j, expr))
        init_lines.append('')
        cb_inits.append('\n'.join(init_lines))
        slot_stats.append((slot, cbname, len(all_p), n, covered, [j for j in sorted(ref_set) if slot_named_flags.get(j)], sorted(ref_set)))

    cmp_count = 0
    for tv in list(tex_decl.keys()):
        if re.search(r'\b' + re.escape(tv) + r'\s*\.\s*SampleCmp', body):
            cmp_count += 1

    def repl_samp(m):
        tv, fn, samp = m.group(1), m.group(2), m.group(3)
        return '%s.%s(sampler_%s,' % (tv, fn, tv)
    body = re.sub(r'(\w+)\.(Sample\w*)\s*\(\s*([^,()]+)\s*,', repl_samp, body)

    sampler_globals = []
    for tv in sorted(tex_decl.keys()):
        is_cmp = bool(re.search(r'\b' + re.escape(tv) + r'\s*\.\s*SampleCmp', body))
        stype = 'SamplerComparisonState' if is_cmp else 'SamplerState'
        sampler_globals.append('%s sampler_%s;' % (stype, tv))

    return {
        'ret_type': ret_type, 'params': params, 'tail': tail, 'st_list': st_list,
        'const_arrs': const_arrs, 'tex_decl': tex_decl, 'param_decl_lines': decls_all,
        'sampler_globals': sampler_globals, 'cb_inits': cb_inits, 'body': body, 'slot_stats': slot_stats, 'prefix_decls': prefix_decls,
    }


def collect_param_decls(infos):
    pr_rank = {'int4': 1, 'float4': 2, 'float4x4': 3}
    by_name = {}
    prefix_d = {}
    for info in infos:
        for k, v in info.get('prefix_decls', {}).items():
            if k not in prefix_d or v[0] == 'float4x4':
                prefix_d[k] = v
    for info in infos:
        for ln in info['param_decl_lines']:
            m = re.match(r'^(float4x4|float4|int4)\s+(\w+)(?:\[(\d+)\])?;', ln)
            if not m:
                continue
            kind, nm, arr = m.group(1), m.group(2), m.group(3)
            if nm not in by_name or pr_rank[kind] > pr_rank[by_name[nm][0]]:
                by_name[nm] = (kind, int(arr or 0))
    out = []
    body_all = '\n'.join(x['body'] for x in infos)
    for nm, (kind, a) in by_name.items():
        # prefer exact prefix type if matrix or single-scalar float matching non-array
        if nm in prefix_d:
            pk, pa = prefix_d[nm]
            if pk == 'float4x4':
                out.append('float4x4 %s%s;' % (nm, ('[%d]' % pa) if pa > 1 else ''))
                continue
            if pk == 'float' and kind == 'float4' and pa == 0:
                out.append('float %s;' % nm)
                continue
            if pk == 'int4' and kind == 'int4':
                out.append('int4 %s;' % nm)
                continue
        out.append('%s %s%s;' % (kind, nm, ('[%d]' % a) if a > 1 else ''))
    declared_names = set(by_name.keys())
    # also names already in textures/samplers shouldn't duplicate
    for info in infos:
        for t in info['tex_decl']:
            declared_names.add(t)
    for nm, (pk, pa) in sorted(prefix_d.items()):
        if nm in declared_names:
            continue
        if not re.search(r'(?<![.\w])' + re.escape(nm) + r'\b', body_all):
            continue
        out.append('%s %s%s;' % (pk, nm, ('[%d]' % pa) if pa > 1 else ''))
        declared_names.add(nm)
    return out


def assemble_pair_clean(text_vs, text_ps, vs_tmap, ps_tmap, vs_cbinfo, ps_cbinfo, prop_dims):
    vs = stage_info(text_vs, vs_tmap, vs_cbinfo[0], vs_cbinfo[1], prop_dims)
    ps = stage_info(text_ps, ps_tmap, ps_cbinfo[0], ps_cbinfo[1], prop_dims)
    vs_st_names = set(s[0] for s in vs['st_list'])
    vs_out_st = vs['ret_type'] if vs['ret_type'] in vs_st_names else None
    m_st = re.search(r'(\w+)\s+\w+', ps['params'])
    ps_st = m_st.group(1) if m_st else None
    vs_fields = {s[0]: s[2] for s in vs['st_list']}
    ps_fields = {s[0]: s[2] for s in ps['st_list']}
    drop_ps = set()
    if ps_st and vs_out_st and ps_st in ps_fields and ps_fields[ps_st] == vs_fields.get(vs_out_st):
        ps['params'] = re.sub(r'\b' + re.escape(ps_st) + r'\b', vs_out_st, ps['params'])
        drop_ps.add(ps_st)
    parts = []
    seen_st = set()
    for nm, stxt, _ in vs['st_list'] + ps['st_list']:
        if nm in seen_st or nm in drop_ps:
            continue
        seen_st.add(nm)
        parts.append(stxt)
    tex_lines, seen_tex = [], set()
    for info in (vs, ps):
        for nm, kind in sorted(info['tex_decl'].items()):
            if nm not in seen_tex and nm not in UNITY_BUILTIN_GLOBALS:
                seen_tex.add(nm)
                tex_lines.append('%s %s;' % (kind, nm))
    if tex_lines:
        parts.append('\n'.join(tex_lines))
    samp_lines, seen_samp = [], set()
    for info in (vs, ps):
        for ln in info['sampler_globals']:
            nm = ln.split()[1].rstrip(';')
            if nm not in seen_samp:
                seen_samp.add(nm)
                samp_lines.append(ln)
    body_all = vs['body'] + '\n' + ps['body']
    if re.search(r'\bscmp0\b', body_all) and 'SamplerComparisonState scmp0;' not in samp_lines:
        samp_lines.append('SamplerComparisonState scmp0;')
    if re.search(r'\bs0\b', body_all) and 'SamplerState s0;' not in samp_lines:
        samp_lines.append('SamplerState s0;')
    if samp_lines:
        parts.append('\n'.join(samp_lines))
    pdecls = collect_param_decls([vs, ps])
    pdecl_out = []
    for _pl in pdecls:
        _m = re.match(r'^\w+\s+(\w+)\b', _pl.strip())
        _nm = _m.group(1) if _m else None
        if _nm in UNITY_BUILTIN_GLOBALS:
            continue
        guard = BUILTIN_GUARD_CONDITIONS.get(_nm)
        if guard is not None:
            pdecl_out.append('#if ' + guard)
            pdecl_out.append(_pl)
            pdecl_out.append('#endif')
        else:
            pdecl_out.append(_pl)
    if pdecl_out:
        parts.append('\n'.join(pdecl_out))
    ca, s_ca = [], set()
    for x in vs['const_arrs'] + ps['const_arrs']:
        if x not in s_ca:
            s_ca.add(x)
            ca.append(x)
    if ca:
        parts.append('\n\n'.join(ca))
    vs_cb_code = '\n'.join(vs['cb_inits'])
    ps_cb_code = '\n'.join(ps['cb_inits'])
    vs_sig = '%s vert(%s)%s' % (vs['ret_type'], vs['params'], (' ' + vs['tail']) if vs['tail'] else '')
    ps_sig = '%s frag(%s)%s' % (ps['ret_type'], ps['params'], (' ' + ps['tail']) if ps['tail'] else '')
    parts.append(vs_sig + '\n{\n' + vs_cb_code + '\n' + vs['body'] + '\n}')
    parts.append(ps_sig + '\n{\n' + ps_cb_code + '\n' + ps['body'] + '\n}')
    return '\n\n'.join(p for p in parts if p.strip()), (vs['slot_stats'], ps['slot_stats'])
