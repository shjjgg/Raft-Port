import json, re, sys

path = sys.argv[1] if len(sys.argv) > 1 else 'Assets/ScenesExport/level1/level1.unity'
d = json.load(open('tools/l1_ext_map.json'))
res = d['resolved']

by_comp = {}
for compID, field, ttype, fid, pid, name, kind, guid, main in res:
    by_comp.setdefault(str(compID), []).append((field, guid, int(main), kind))

parts = re.split(r'(?m)^--- ', open(path, encoding='utf-8', errors='replace').read())
out = [parts[0]]
n_field = 0
n_zero = 0

for part in parts[1:]:
    head = part.split('\n', 1)[0]
    m = re.match(r'!u!(\d+) &(\d+)', head)
    if not m:
        out.append(part); continue
    pid = m.group(2)
    fields = by_comp.get(pid)
    if not fields:
        out.append(part); continue
    for field, guid, main, kind in fields:
        pat = re.compile(r'(?m)^(  ' + re.escape(field) + r': )\{fileID: 0\}$')
        if pat.search(part):
            t = 3 if kind in ('Texture2D', 'Sprite', 'Font') else 2
            part = pat.sub(lambda mm: f'{mm.group(1)}{{fileID: {main}, guid: {guid}, type: {t}}}', part, count=1)
            n_zero += 1
    out.append(part)

open(path, 'w', encoding='utf-8').write('--- '.join(out))
print('filled', n_zero)
