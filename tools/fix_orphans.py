"""把 m_GameObject: {fileID: 0} 的孤儿组件，按宿主 GO 的 m_Component 列表反填回去。"""
import re, sys, json

def fix(path):
    txt = open(path, encoding='utf-8', errors='replace').read()
    parts = re.split(r'(?m)^--- ', txt)

    # GO id -> 组件 id 列表
    go_comps = {}
    for part in parts[1:]:
        head = part.split('\n', 1)[0]
        m = re.match(r'!u!1 &(\d+)', head)
        if m:
            go_comps[m.group(1)] = re.findall(r'component: \{fileID: (\d+)\}', part)

    # 组件 id -> 宿主 GO
    owner = {}
    for go, comps in go_comps.items():
        for c in comps:
            owner[c] = go

    out = [parts[0]]
    n = 0
    for part in parts[1:]:
        head = part.split('\n', 1)[0]
        m = re.match(r'!u!(\d+) &(\d+)', head)
        if m and m.group(1) != '1':
            cid = m.group(2)
            if re.search(r'(?m)^  m_GameObject: \{fileID: 0\}', part) and cid in owner:
                part = re.sub(r'(?m)^  m_GameObject: \{fileID: 0\}',
                              f'  m_GameObject: {{fileID: {owner[cid]}}}', part, count=1)
                n += 1
        out.append(part)
    open(path, 'w', encoding='utf-8').write('--- '.join(out))
    return n

if __name__ == '__main__':
    for p in sys.argv[1:]:
        print(p, 'orphans fixed', fix(p))
