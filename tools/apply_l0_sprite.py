"""按 GameObject 名（剥 " (n)" 后缀）把 Image 的 m_Sprite 指回原版 sprite。
PC 侧 655 个 Image 的 sprite 名按 GO 名归一化后存 tools/go2sprite.json。"""
import re, json, glob, os, sys, collections

path = sys.argv[1]
g2s = json.load(open('tools/go2sprite.json'))

byname = collections.defaultdict(list)
for m in glob.glob('Assets/Resources/UISprites/*.png.meta'):
    t = open(m, encoding='utf-8', errors='replace').read()
    g = re.search(r'guid: ([0-9a-f]{32})', t)
    if g:
        byname[os.path.basename(m)[:-8]].append(g.group(1))
for m in glob.glob('Assets/RaftNative/Sprite/*.asset.meta'):
    t = open(m, encoding='utf-8', errors='replace').read()
    g = re.search(r'guid: ([0-9a-f]{32})', t)
    if g:
        byname[os.path.basename(m)[:-11]].append(g.group(1))

parts = re.split(r'(?m)^--- ', open(path, encoding='utf-8', errors='replace').read())
go = {}
for part in parts[1:]:
    h = part.split('\n', 1)[0]
    m = re.match(r'!u!1 &(\d+)', h)
    if m:
        nm = re.search(r'(?m)^  m_Name: (.*)$', part)
        go[m.group(1)] = (nm.group(1) if nm else '').strip()

out = [parts[0]]
n = 0
for part in parts[1:]:
    h = part.split('\n', 1)[0]
    m = re.match(r'!u!114 &(\d+)', h)
    if not m or '  m_Sprite: {fileID: 0}' not in part or '  m_Type:' not in part:
        out.append(part)
        continue
    gm = re.search(r'(?m)^  m_GameObject: \{fileID: (\d+)\}', part)
    name = go.get(gm.group(1)) if gm else None
    base = re.sub(r' \(\d+\)$', '', name) if name else None
    sp = g2s.get(base) if base else None
    cand = byname.get(sp) if sp else None
    if cand:
        part = re.sub(r'(?m)^  m_Sprite: \{fileID: 0\}$',
                      f'  m_Sprite: {{fileID: 21300000, guid: {cand[0]}, type: 3}}', part, count=1)
        n += 1
    out.append(part)
open(path, 'w', encoding='utf-8').write('--- '.join(out))
print('sprite by GO name filled', n)
