"""按 guid 把 AssetRipper 导出资产连同依赖闭包拉进 Assets/RaftNative/。

用法：python3 tools/pull_assets.py <guid1> <guid2> ... [--add guidfile.json]
递归跟随 YAML 里的 guid 引用（prefab -> mesh/material -> texture）。
"""
import sys, os, re, json, shutil, glob

AR = '/home/user/arproj/ExportedProject/Assets'
DST = 'Assets/RaftNative'
KEEP = {'prefab': 'Prefab', 'mat': 'Material', 'asset': None, 'png': 'Texture2D', 'ttf': 'Font', 'otf': 'Font',
        'shader': 'Shader', 'controller': None, 'anim': None, 'overrideController': None, 'physicMaterial': None}

# guid -> 源文件
if os.path.exists('/home/user/RaftWork/ar_index.json'):
    idx = json.load(open('/home/user/RaftWork/ar_index.json'))
else:
    idx = {}
    metas = glob.glob(AR + '/**/*.meta', recursive=True)
    print('scanning', len(metas))
    for m in metas:
        try:
            t = open(m, encoding='utf-8', errors='replace').read()
        except Exception:
            continue
        g = re.search(r'guid: ([0-9a-f]{32})', t)
        if g:
            idx[g.group(1)] = m[:-5]
    json.dump(idx, open('/home/user/RaftWork/ar_index.json', 'w'), ensure_ascii=False)
print('index', len(idx))

seeds = [a for a in sys.argv[1:] if not a.startswith('--')]
if '--add' in sys.argv:
    jf = sys.argv[sys.argv.index('--add') + 1]
    seeds += list(json.load(open(jf)))

seen = set(seeds)
queue = list(seeds)
copied = 0
size = 0
tailless = set()
while queue:
    g = queue.pop(0)
    src = idx.get(g)
    if not src or not os.path.exists(src):
        tailless.add(g); continue
    rel = os.path.relpath(src, AR)
    top = rel.split('/')[0]
    sub = KEEP.get(top) or 'Asset'
    if KEEP.get(top) is None and top in KEEP:
        sub = top[0].upper() + top[1:]
    out = os.path.join(DST, sub, os.path.basename(src))
    if not os.path.exists(os.path.join(DST, sub)):
        os.makedirs(os.path.join(DST, sub), exist_ok=True)
    if not os.path.exists(out):
        shutil.copy2(src, out)
        shutil.copy2(src + '.meta', out + '.meta')
        copied += 1
        size += os.path.getsize(src)
    if src.endswith(('.prefab', '.mat', '.asset', '.shader')):
        try:
            txt = open(src, encoding='utf-8', errors='replace').read()
        except Exception:
            continue
        for gg in re.findall(r'guid: ([0-9a-f]{32})', txt):
            if gg not in seen:
                seen.add(gg)
                queue.append(gg)
print('copied', copied, 'bytes', size, 'missing guid', len(tailless))
open('/home/user/RaftWork/pull_missing.json', 'w').write(json.dumps(sorted(tailless)))
