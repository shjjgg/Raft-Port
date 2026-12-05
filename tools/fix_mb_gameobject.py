"""从 PC 原始 SerializedFile 回填场景 YAML 里 m_GameObject: {fileID: 0} 的 MonoBehaviour。

gen_scene_yaml 对第三方脚本（AzureSky / UltimateWater / I2 等）的 MonoBehaviour
读 typetree 会失败或只读到部分字段，导出的段里 m_GameObject 变成 0 —— 这种
"孤儿组件"Unity 加载时不会实例化，于是引用它的字段（SkyManager.skyController
之类）全是 null，每帧 NRE 刷屏。

PC 侧 SerializedFile 自带 typetree，用 UnityPy read_typetree 能直接取到正确的
m_GameObject pathID，按 pathID 对回移植 YAML 即可。
"""
import os, re, sys, UnityPy


def build_map(data, level):
    f = os.path.join(data, level)
    if not os.path.exists(f):
        f = os.path.join(data, level + '.assets')
    env = UnityPy.load(f)
    maps = {}
    failed = 0
    for o in env.objects:
        if o.type.name != 'MonoBehaviour':
            continue
        try:
            t = o.read_typetree()
        except Exception:
            failed += 1
            continue
        go = t.get('m_GameObject') or {}
        pid = go.get('m_PathID', 0) or go.get('m_PathId', 0) or 0
        if pid:
            maps[o.path_id] = pid
    return maps, failed


def apply(scene, maps):
    txt = open(scene, encoding='utf-8', errors='replace').read()
    fixed = 0
    miss = 0
    def repl(m):
        nonlocal fixed, miss
        fid = int(m.group(1))
        if fid in maps:
            fixed += 1
            return '  m_GameObject: {fileID: %d}' % maps[fid]
        miss += 1
        return m.group(0)
    txt = re.sub(r'(?m)^  m_GameObject: \{fileID: 0\}', lambda m: m.group(0), txt)  # noop keep signature
    out = []
    pos = 0
    for m in re.finditer(r'(?m)^--- !u!114 &(\d+)\n', txt):
        start = m.start()
        nxt = txt.find('\n--- !u!', m.end())
        end = nxt if nxt != -1 else len(txt)
        blk = txt[start:end]
        if 'm_GameObject: {fileID: 0}' in blk:
            fid = int(m.group(1))
            if fid in maps:
                blk = blk.replace('m_GameObject: {fileID: 0}', 'm_GameObject: {fileID: %d}' % maps[fid], 1)
                fixed += 1
            else:
                miss += 1
        out.append(txt[pos:start])
        out.append(blk)
        pos = end
    out.append(txt[pos:])
    open(scene, 'w', encoding='utf-8').write(''.join(out))
    return fixed, miss


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument('--data', required=True)
    ap.add_argument('--level', required=True)
    ap.add_argument('--scene', required=True)
    a = ap.parse_args()
    maps, failed = build_map(a.data, a.level)
    fixed, miss = apply(a.scene, maps)
    print(f'[mb_gameobject] level={a.level} pc_map={len(maps)} typetree_failed={failed} '
          f'fixed={fixed} still_orphan={miss}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
