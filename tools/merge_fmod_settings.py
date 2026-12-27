#!/usr/bin/env python3
"""FMODUnity Settings 运行时用 Resources.LoadAll<Platform>("FMODStudioSettings") 取平台列表
（要求平台对象是 FMODStudioSettings.asset 的子资产，同一文件多文档）。
AssetRipper 把子资产拆成了 FMODStudioSettingsPlatform*.asset 独立文件，运行时变成 0 个平台
→ FindCurrentPlatform() 返回 null → RuntimeManager.Initialize() NRE。
本脚本把 15 个平台文档合并回 FMODStudioSettings.asset，并把 Android 平台(2fea…)启用、关闭 LiveUpdate。"""
import re, os, glob, sys
RES = 'Assets/Resources'
MAIN = os.path.join(RES, 'FMODStudioSettings.asset')
main = open(MAIN, encoding='utf-8').read()
# 1) guid -> platform file
g2f = {}
for meta in glob.glob(os.path.join(RES, 'FMODStudioSettingsPlatform*.asset.meta')):
    g = re.search(r'guid:\s*([0-9a-f]{32})', open(meta).read()).group(1)
    g2f[g] = meta[:-5]
# 2) Platforms: refs in main
m = re.search(r'^(  Platforms:\n)((?:  - \{fileID: \d+, guid: [0-9a-f]{32}, type: 2\}\n)+)', main, re.M)
assert m, 'Platforms refs not found'
refs = re.findall(r'guid: ([0-9a-f]{32})', m.group(2))
assert len(refs) == 15, len(refs)
new_refs = ''
docs = []
for i, g in enumerate(refs):
    pf = g2f[g]
    body = open(pf, encoding='utf-8').read()
    # take from '--- !u!114 &11400000' to end
    idx = body.index('--- !u!114 &11400000')
    doc = body[idx:]
    doc = doc.replace('--- !u!114 &11400000', '--- !u!114 &%d' % (11400001 + i), 1)
    if 'identifier: 2fea114e74ecf3c4f920e1d5cc1c4c40' in doc:
        # Android: 启用平台；关闭 LiveUpdate；显式 AUTODETECT 输出
        doc = re.sub(r'(?m)^  active: 0$', '  active: 1', doc, count=1)
        doc = re.sub(r'(?ms)(    LiveUpdate:\n      Value: )\d+(\n      HasValue: )\d+', r'\g<1>0\g<2>1', doc, count=1)
        doc = re.sub(r'(?m)^  OutputTypeName:.*$', '  OutputTypeName: AUTODETECT', doc, count=1)
        print('Android platform -> fileID', 11400001 + i)
    new_refs += '  - {fileID: %d}\n' % (11400001 + i)
    docs.append(doc.rstrip('\n') + '\n')
out = main[:m.start()] + m.group(1) + new_refs + main[m.end():]
if not out.endswith('\n'): out += '\n'
out += ''.join(docs)
open(MAIN, 'w', encoding='utf-8').write(out)
# 3) remove split platform assets
for pf in g2f.values():
    for p in (pf, pf + '.meta'):
        os.remove(p)
print('merged', len(docs), 'platforms into', MAIN)
