"""把 PoolManager 里 objectPrefab: {fileID: 0} 按 PC 的 PPtr 回填成 prefab 资产。

PC 侧 PoolManager 的每个 ObjectPool 都带 objectPrefab 的 (m_FileID, m_PathID)，
指向 sharedassetsN 里的 prefab 根节点。移植版生成场景时这些跨文件 PPtr 被写成 0，
于是 PoolManager.Awake 里每个 pool 都 "prefab was null"，
所有木板/茅草/塑料/桶/箱子/海鸥/鲨鱼全都不生成 —— 这就是「进关卡没有 3D 物体」的根因。

用法：python3 tools/apply_pool_refs.py level1 <dumpdir>
dumpdir 是 AssetStudio 带 --assembly-folder dump 出来的目录（文件名 `PoolManager @<pid>.txt`）。
"""
import re, json, glob, os, sys

level = sys.argv[1]
dumpdir = sys.argv[2]
scene = f'Assets/ScenesExport/{level}/{level}.unity'

# prefab 名 -> guid
pg = json.load(open('tools/prefab_guids.json'))

# 该关的 externals：m_FileID -> assets 文件名
import UnityPy
env = UnityPy.load(f'../Raft/Game/Raft_Data/{level}')
ext = []
try:
    for f in env.files.values():
        ext = [e.path.split('/')[-1] for e in f.externals]
        break
except Exception:
    pass
print('externals', ext)

def read_pools(p):
    s = open(p, encoding='utf-8', errors='replace').read().replace('\r', '')
    res = []
    for m in re.finditer(r'ObjectPool data\n\s+string name = (.*?)\n\s+SInt32 poolDuplicateIndex = (\d+)\n\s+PPtr<GameObject> objectPrefab\n\s+int m_FileID = (\d+)\n\s+SInt64 m_PathID = (\d+)', s):
        res.append({'name': m.group(1).strip().strip('"'), 'dup': int(m.group(2)),
                    'f': int(m.group(3)), 'p': int(m.group(4))})
    return res

dumps = glob.glob(os.path.join(dumpdir, 'PoolManager @*.txt'))
if not dumps:
    print('no PoolManager dump'); sys.exit(1)
pools = read_pools(dumps[0])
print('pools', len(pools), 'zero-fileid', sum(1 for x in pools if x['f'] == 0))

# 解析 GO 名：fileID -> assets 文件
gocache = {}
def go_name(f, pid):
    if f == 0 or not ext or f > len(ext):
        return None
    fn = ext[f - 1]
    if fn not in gocache:
        names = {}
        try:
            e = UnityPy.load(f'../Raft/Game/Raft_Data/{fn}')
            for o in e.objects:
                if o.type.name == 'GameObject':
                    try:
                        n = o.read_typetree().get('m_Name', '')
                        if n: names[o.path_id] = n
                    except Exception: pass
        except Exception as ex:
            print('load fail', fn, ex)
        gocache[fn] = names
    return gocache[fn].get(pid)

resolved = 0
miss = []
for x in pools:
    if x['f'] == 0:
        continue
    nm = go_name(x['f'], x['p'])
    g = pg.get(nm) if nm else None
    if g:
        x['guid'] = g; resolved += 1
    else:
        miss.append((x['name'], x['f'], x['p'], nm))
print('resolved', resolved, '/', len(pools), 'miss', len(miss))
for m in miss[:8]:
    print('  miss', m)

# 回填 YAML：按 name + duplicateIndex 定位
txt = open(scene, encoding='utf-8', errors='replace').read()
n = 0
for x in pools:
    if 'guid' not in x:
        continue
    pat = (r'(- name: ' + re.escape(x['name']) + r'\n    poolDuplicateIndex: ' + str(x['dup'])
           + r'\n    objectPrefab: )\{fileID: 0\}')
    new, cnt = re.subn(pat, r'\1{fileID: 100100000, guid: %s, type: 3}' % x['guid'], txt, count=1)
    if cnt:
        txt = new; n += 1
open(scene, 'w', encoding='utf-8').write(txt)
print('written', n)
