import os
import re
import json
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'shader_direct'))
import translate_all as TA

CULL = {0: 'Off', 1: 'Front', 2: 'Back'}
ZTEST = {0: 'Always', 1: 'Never', 2: 'Less', 3: 'Equal', 4: 'LEqual', 5: 'Greater', 6: 'NotEqual', 7: 'GEqual', 8: 'Always'}
BMODE = {0: 'Zero', 1: 'One', 2: 'DstColor', 3: 'SrcColor', 4: 'OneMinusDstColor', 5: 'SrcAlpha',
         6: 'OneMinusSrcColor', 7: 'DstAlpha', 8: 'OneMinusDstAlpha', 9: 'SrcAlphaSaturate', 10: 'OneMinusSrcAlpha'}


def brace_end(text, pos):
    d = 0
    for i in range(pos, len(text)):
        if text[i] == '{':
            d += 1
        elif text[i] == '}':
            d -= 1
            if d == 0:
                return i
    raise ValueError('unbalanced braces')


def split_main(txt):
    m = re.search(r'\bmain\s*\(', txt)
    if not m:
        raise ValueError('no main')
    p0 = txt.index('(', m.start())
    d, p1 = 0, None
    for k in range(p0, len(txt)):
        if txt[k] == '(':
            d += 1
        elif txt[k] == ')':
            d -= 1
            if d == 0:
                p1 = k
                break
    b0 = txt.index('{', p1)
    b1 = brace_end(txt, b0)
    ls = txt.rfind('\n', 0, m.start()) + 1
    return txt[ls:m.start()].strip(), txt[p0 + 1:p1].strip(), txt[p1 + 1:b0].strip(), txt[:ls], txt[b0 + 1:b1]


def structs_of(prefix):
    out = []
    for m in re.finditer(r'struct\s+(\w+)\s*\{', prefix):
        e = brace_end(prefix, m.end() - 1)
        fields = []
        for ln in prefix[m.end():e].splitlines():
            fm = re.match(r'\s*([\w<>\[\]]+)\s+(\w+)\s*(?:\[(\d+)\])?\s*:\s*(\w+)\s*;', ln)
            if fm:
                ty, fn, arr, sem = fm.groups()
                fields.append((ty, fn, int(arr or 0), sem.upper()))
        out.append((m.group(1), prefix[m.start():e + 1] + ';', fields))
    return out


def cb_lines(cb_map, body):
    gdecls = {}
    out = []
    slots = sorted(set(int(x) for x in re.findall(r'\bcb(\d+)\s*\[', body)))
    for slot in slots:
        idxs = [int(x) for x in re.findall(r'\bcb%d\s*\[\s*(\d+)\s*\]' % slot, body)]
        n = (max(idxs) + 1) if idxs else 64
        if re.search(r'\bcb%d\s*\[\s*r' % slot, body) or re.search(r'\bcb%d\s*\[\s*\(' % slot, body):
            n = max(n, 256)
        vecs, mats = cb_map.get(str(slot), ([], []))
        init_map = {}
        for j in range(n):
            init_map[j] = 'float4(0,0,0,0)'
        for off, end, name in mats:
            if off % 16 != 0 or not TA.valid_id(name):
                continue
            gdecls[name] = 'float4x4 %s;' % name
            for k in range(4):
                j = off // 16 + k
                if 0 <= j < n:
                    init_map[j] = '(%s[%d])' % (name, k)
        for j in range(n):
            comp = []
            for k in range(4):
                pos = j * 16 + k * 4
                term = '0.0'
                for item in vecs:
                    off, end, name, dim = item[0], item[1], item[2], item[3]
                    if off <= pos < end and TA.valid_id(name):
                        gdecls[name] = 'float4 %s;' % name
                        rel = (pos - off) // 4
                        if rel < max(1, min(4, int(dim or 1))):
                            term = '%s.%s' % (name, 'xyzw'[rel])
                        break
                comp.append(term)
            if init_map[j] == 'float4(0,0,0,0)':
                init_map[j] = 'float4(%s)' % ', '.join(comp)
        out.append('float4 cb%d[%d];' % (slot, n))
        for j in range(n):
            out.append('cb%d[%d] = %s;' % (slot, j, init_map[j]))
        out.append('')
    return out, list(gdecls.values())


def norm_samplers_in_body(body):
    # unify all sampler first arguments to s0 (and scmp0 for SampleCmp)
    def rep(m):
        fn = m.group(1)
        return '.' + fn + '(scmp0,' if fn.startswith('SampleCmp') else '.' + fn + '(s0,'
    return re.sub(r'\.(Sample\w*)\s*\(\s*[^,()]+?\s*,', rep, body)


def stage_fn(hlsl_text, tmap, cb_map):
    ret_type, params, tail, prefix, body = split_main(hlsl_text)
    st_list = structs_of(prefix)
    st_names = set(s[0] for s in st_list)
    body = norm_samplers_in_body(body)
    body = re.sub(r'\bcb(\d+)\[(\d+)\]\[([^\]]+)\]', r'cb\1[\3]', body)
    has_rdef = ('cbuffer' in prefix) or ('float4x4 ' in prefix)
    gdecl_lines = []
    tdecls = []
    extra_cb_code = []
    seen_decl = set()

    def add_g(line):
        m = re.search(r'(\w+)\s*(?:\[[^\]]*\])?\s*;', line.strip())
        if m:
            ident = m.group(1)
            if ident in seen_decl:
                return
            seen_decl.add(ident)
        gdecl_lines.append(line)

    ttypes = {}
    for m in re.finditer(r'(Texture1D|Texture2D|Texture3D|TextureCube|Texture2DArray)\s*(?:<[^>]*>)?\s*([A-Za-z_]\w*)\s*(?::\s*register\([^)]*\))?\s*;', prefix):
        ttypes[m.group(2)] = m.group(1)
    if has_rdef:
        # extract cbuffer blocks without register annotations
        pos = 0
        cb_spans = []
        for m in re.finditer(r'cbuffer\s+\w+\s*(?::\s*register\([^)]*\))?\s*\{', prefix):
            e = brace_end(prefix, m.end() - 1)
            # include trailing };
            after = prefix[e + 1:].lstrip()
            end_full = e + 1 + (prefix[e + 1:].index(';') if ';' in after[:5] else 0)
            blk = prefix[m.start():e + 1]
            semi = prefix.find(';', e, e + 5)
            if semi != -1:
                blk = prefix[m.start():semi + 1]
                end_full = semi + 1
            else:
                blk = blk + ';'
            cb_spans.append((m.start(), end_full))
            clean_blk = re.sub(r'\s*:\s*register\([^)]*\)', '', blk)
            gdecl_lines.append(clean_blk)
        # named global decls outside cbuffer and struct blocks
        for ln in prefix.splitlines():
            st = ln.strip()
            if not st or st.startswith('cbuffer') or st.startswith('struct') or st.startswith('{') or st.startswith('}'):
                continue
            if 'Texture' in st or 'Sampler' in st or st.startswith('static const'):
                continue
            if re.match(r'^(?:uniform\s+)?(?:float[1234]?|int[1234]?|uint[1234]?|float[234]x[234])\s+\w+(?:\[\d+\])*\s*;', st):
                in_cb = False
                for a0, b0 in cb_spans:
                    pass
                # check line position not inside any cbuffer
                lp = prefix.find(ln)
                inside = any(a0 <= lp <= b0 for a0, b0 in cb_spans)
                # find all occurrences to be sure
                inside = False
                for mm in re.finditer(re.escape(ln), prefix):
                    if any(a0 <= mm.start() <= b0 for a0, b0 in cb_spans):
                        inside = True
                        break
                if not inside:
                    add_g(st)
        # named texture declarations from prefix
        for tname, tkind in sorted(ttypes.items()):
            if re.match(r'^t\d+$', tname):
                continue
            add_g('%s %s;' % (tkind, tname))
        # leftover tN textures in prefix (unnamed in RDEF) map via tmap
        for tname, tkind in sorted(ttypes.items()):
            if not re.match(r'^t(\d+)$', tname):
                continue
            slot = tname[1:]
            prop = tmap.get(slot, [None])[0] if tmap else None
            if prop and TA.valid_id(prop) and prop not in seen_decl:
                add_g('%s %s;' % (tkind, prop))
                body = re.sub(r'\bt%s\b' % slot, prop, body)
            elif re.search(r'\bt%s\b' % slot, body):
                dummy = '_UnmappedTex' + slot
                if dummy not in seen_decl:
                    add_g('Texture2D %s;' % dummy)
                    seen_decl.add(dummy)
                body = re.sub(r'\bt%s\b' % slot, dummy, body)
        # any cbN still referenced in body -> zero-init local array for those slots
        for slot in sorted(set(int(x) for x in re.findall(r'\bcb(\d+)\s*\[', body))):
            idxs = [int(x) for x in re.findall(r'\bcb%d\s*\[\s*(\d+)\s*\]' % slot, body)]
            n = max(max(idxs) + 1 if idxs else 64, 64)
            code = ['float4 cb%d[%d];' % (slot, n)]
            code += ['cb%d[%d] = float4(0,0,0,0);' % (slot, j) for j in range(n)]
            extra_cb_code.extend(code)
    else:
        for slot_s, tkind in ttypes.items():
            if not re.match(r'^t(\d+)$', slot_s):
                continue
            slot = slot_s[1:]
            prop = tmap.get(slot, [None])[0] if tmap else None
            if prop and TA.valid_id(prop):
                add_g('%s %s;' % (tkind, prop))
                body = re.sub(r'\bt%s\b' % slot, prop, body)
            elif re.search(r'\bt%s\b' % slot, body):
                dummy = '_UnmappedTex' + slot
                if dummy not in seen_decl:
                    add_g('Texture2D %s;' % dummy)
                    seen_decl.add(dummy)
                body = re.sub(r'\bt%s\b' % slot, dummy, body)
        cb_code, gdecls = cb_lines(cb_map, body)
        for g in gdecls:
            add_g(g)
        extra_cb_code = cb_code
    # keep static const arrays (icb)
    for m in re.finditer(r'static\s+const\s+[^=;]+=\s*\{.*?\}\s*;', prefix, re.S):
        add_g(m.group(0))
    tdecls.append('SamplerState s0;')
    tdecls.append('SamplerComparisonState scmp0;')
    add_g('SamplerState s0;')
    add_g('SamplerComparisonState scmp0;')
    return {'ret_type': ret_type, 'params': params, 'tail': tail, 'prefix': prefix, 'body': body,
            'st_list': st_list, 'gdecls': gdecl_lines, 'cb_code': extra_cb_code, 'st_names': st_names}


def extract_props(orig_text):
    i = orig_text.index('Properties')
    j = orig_text.index('{', i)
    return orig_text[i:brace_end(orig_text, j) + 1]


def state_block(st, light_mode):
    lines = []
    lm = (light_mode or '').strip().upper()
    LM_D = {'FORWARDBASE': 'ForwardBase', 'FORWARDADD': 'ForwardAdd', 'SHADOWCASTER': 'ShadowCaster', 'DEFERRED': 'Deferred', 'PREPASSBASE': 'PrepassBase', 'PREPASSLIGHT': 'PrepassLight', 'META': 'Meta', 'VERTEX': 'Vertex'}
    if LM_D.get(lm):
        # Unity lightmode tag value in forward renderer
        known = {'FORWARDBASE', 'FORWARDADD', 'DEFERRED', 'SHADOWCASTER', 'META', 'PREPASSBASE', 'PREPASSLIGHT', 'VERTEXLIGHT_ON', 'VERTEX'}
        if lm in known:
            st_lightmode_val = LM_D[lm]; lines.append('\t\t\tTags { "LightMode" = "%s" }' % LM_D[lm])
    if lm == 'SHADOWCASTER':
        pass
    def fmt(pair, default):
        if not pair:
            return default
        val, name = pair
        if name and name != '<noninit>' and re.match(r'^[_A-Za-z][_A-Za-z0-9]*$', name):
            return '[' + name + ']'
        return default.get(int(val), str(int(val or 0))) if isinstance(default, dict) else str(default)
    lines.append('\t\t\tCull ' + (fmt(st['cull'], CULL) if st['cull'] else 'Back'))
    zw = st['zwrite']
    if zw:
        if zw[1] and zw[1] != '<noninit>' and re.match(r'^[_A-Za-z]', zw[1]):
            lines.append('\t\t\tZWrite [%s]' % zw[1])
        else:
            lines.append('\t\t\tZWrite ' + ('On' if int(zw[0] or 0) else 'Off'))
    else:
        lines.append('\t\t\tZWrite On')
    if st['ztest']:
        lines.append('\t\t\tZTest ' + fmt(st['ztest'], ZTEST))
    src_v = int(st['src'][0] or 1) if st['src'] else 1
    dst_v = int(st['dst'][0] or 0) if st['dst'] else 0
    if src_v != 1 or dst_v != 0:
        s_txt = ('[' + st['src'][1] + ']') if st['src'][1] and st['src'][1] != '<noninit>' else BMODE.get(src_v, 'One')
        d_txt = ('[' + st['dst'][1] + ']') if st['dst'][1] and st['dst'][1] != '<noninit>' else BMODE.get(dst_v, 'Zero')
        lines.append('\t\t\tBlend %s %s' % (s_txt, d_txt))
    cm = int(st['colmask'] or 15)
    if cm != 15:
        cs = ''.join(ch for bit, ch in ((1, 'R'), (2, 'G'), (4, 'B'), (8, 'A')) if cm & bit)
        lines.append('\t\t\tColorMask ' + (cs if cs else '0'))
    if st['offset'] and (st['offset'][0] != 0 or st['offset'][1] != 0):
        lines.append('\t\t\tOffset %g, %g' % (st['offset'][0], st['offset'][1]))
    return '\n'.join(lines)


def assemble_pair(vs_text, ps_text, vs_tmap, ps_tmap, vs_cb, ps_cb):
    vs = stage_fn(vs_text, vs_tmap, vs_cb)
    ps = stage_fn(ps_text, ps_tmap, ps_cb)
    vs_out_st = vs['ret_type'] if vs['ret_type'] in vs['st_names'] else None
    m_st = re.search(r'(\w+)\s+\w+', ps['params'])
    ps_st = m_st.group(1) if m_st else None
    vs_fields = dict((s[0], s[2]) for s in vs['st_list'])
    ps_fields = dict((s[0], s[2]) for s in ps['st_list'])
    drop_ps = set()
    if ps_st and vs_out_st and ps_st in ps_fields and ps_fields[ps_st] == vs_fields.get(vs_out_st):
        ps['params'] = re.sub(r'\b' + re.escape(ps_st) + r'\b', vs_out_st, ps['params'])
        drop_ps.add(ps_st)
    vs_struct_text = '\n\n'.join(s[1] for s in vs['st_list'])
    keep = [s[1] for s in ps['st_list'] if s[0] not in (drop_ps | vs['st_names'])]
    ps_struct_text = '\n\n'.join(keep)
    vs_sig = '%s vert(%s)%s' % (vs['ret_type'], vs['params'], (' ' + vs['tail']) if vs['tail'] else '')
    ps_sig = '%s frag(%s)%s' % (ps['ret_type'], ps['params'], (' ' + ps['tail']) if ps['tail'] else '')
    allg = vs['gdecls'] + ps['gdecls']
    seen_ids = set()
    gdecl = []
    for line in allg:
        m_id = re.search(r'(\w+)\s*(?:\[[^\]]*\])?\s*;', line.strip())
        if m_id:
            ident = m_id.group(1)
            if ident in seen_ids:
                continue
            seen_ids.add(ident)
        elif line.strip().startswith('cbuffer'):
            cm = re.match(r'cbuffer\s+(\w+)', line.strip())
            cname = cm.group(1) if cm else ''
            if cname in seen_ids:
                continue
            seen_ids.add(cname)
        gdecl.append(line)
    vsc = '\n'.join('    ' + ln for ln in vs['cb_code'])
    psc = '\n'.join('    ' + ln for ln in ps['cb_code'])
    parts = [vs_struct_text, ps_struct_text, '\n'.join(gdecl),
             vs_sig + '\n{\n' + vsc + '\n' + vs['body'] + '\n}',
             ps_sig + '\n{\n' + psc + '\n' + ps['body'] + '\n}']
    return '\n\n'.join(p for p in parts if p.strip())
