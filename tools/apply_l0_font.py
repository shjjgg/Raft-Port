import re, json, sys, glob, os

path = sys.argv[1] if len(sys.argv) > 1 else 'Assets/ScenesExport/level0/level0.unity'
txt = open(path, encoding='utf-8', errors='replace').read()

# font guid
fg = {}
for m in glob.glob('Assets/RaftNative/Font/*.meta'):
    t = open(m, encoding='utf-8', errors='replace').read()
    g = re.search(r'guid: ([0-9a-f]{32})', t)
    if g:
        fg[os.path.basename(m)[:-5].rsplit('.', 1)[0]] = g.group(1)
print('fonts', fg)

bypath = json.load(open('tools/path2font.json'))

parts = re.split(r'(?m)^--- ', txt)
go_name = {}
rt = {}
comp = {}      # mb id -> (go, script_guid)
go_comps = {}  # go -> [comp ids]

for part in parts[1:]:
    head = part.split('\n', 1)[0]
    m = re.match(r'!u!1 &(\d+)', head)
    if m:
        nm = re.search(r'(?m)^  m_Name: (.*)$', part)
        go_name[m.group(1)] = nm.group(1).strip() if nm else ''
        ids = re.findall(r'component: \{fileID: (\d+)\}', part)
        go_comps[m.group(1)] = ids
        continue
    m = re.match(r'!u!(?:224|4) &(\d+)', head)
    if m:
        g = re.search(r'(?m)^  m_GameObject: \{fileID: (\d+)\}', part)
        f = re.search(r'(?m)^  m_Father: \{fileID: (\d+)\}', part)
        rt[m.group(1)] = (g.group(1) if g else '0', f.group(1) if f else '0')
        continue

for part in parts[1:]:
    head = part.split('\n', 1)[0]
    m = re.match(r'!u!114 &(\d+)', head)
    if not m:
        continue
    mid = m.group(1)
    g = re.search(r'(?m)^  m_GameObject: \{fileID: (\d+)\}', part)
    s = re.search(r'(?m)^  m_Script: \{fileID: \d+, guid: ([0-9a-f]{32})', part)
    if g:
        comp[mid] = (g.group(1), s.group(1) if s else '')

# Text 的脚本 guid（UnityEngine.UI.Text）
TEXT_GUID = None
for mid, (g, sg) in comp.items():
    if 'm_Font' in (parts[1 + list(i for i, p in enumerate(parts[1:]) if p.startswith('!u!114 &' + mid))[0]] if False else ''):
        pass

def path_of_go(goid):
    # 找该 GO 的 transform
    tids = go_comps.get(goid, [])
    tpid = None
    for cid in tids:
        if cid in rt:
            tpid = cid
            break
    out, seen = [], set()
    while tpid and tpid not in seen:
        seen.add(tpid)
        gg, ff = rt.get(tpid, ('0', '0'))
        out.append(go_name.get(gg, '?'))
        tpid = ff if ff != '0' else None
    return '/'.join(reversed(out))

n_fix = 0
out_parts = [parts[0]]
for part in parts[1:]:
    head = part.split('\n', 1)[0]
    m = re.match(r'!u!114 &(\d+)', head)
    if m and '    m_Font:' in part:
        mid = m.group(1)
        go = comp.get(mid, (None, None))[0]
        if go:
            p = path_of_go(go)
            fn = bypath.get(p)
            if fn and fn in fg:
                new = re.sub(r'(?m)^    m_Font: [^\n]*$',
                             f'    m_Font: {{fileID: 12800000, guid: {fg[fn]}, type: 3}}', part, count=1)
                if new != part:
                    part = new
                    n_fix += 1
    out_parts.append(part)

open(path, 'w', encoding='utf-8').write('--- '.join(out_parts))
print('font fixed', n_fix)
