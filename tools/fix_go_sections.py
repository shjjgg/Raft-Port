"""批量把场景 YAML 里 --- !u!1 (GameObject) 段重写成 Unity 2021 的标准序列化格式。

原因：gen_scene_yaml.py 用 UnityPy 读 GameObject 时拿到的是 UnityPy 内置的
简化/老版本字段集（m_Component / m_Layer / m_Name / m_Tag / m_IsActive），
缺 serializedVersion 和 m_TagString。Unity 2021 导入这种段时按老版本布局解析，
m_Name 读成空 —— 结果是 APK 里 7031 个 GameObject 的 m_Name 全是空串
（已用 UnityPy 直接读 assets/bin/Data/level0.split* 证实：empty=7031/7031）。

名字全空会连带毁掉：按名找按钮、按名补 sprite、I2 的 GameObject name 本地化、
以及一切 gameObject.name 的原版逻辑。所以必须从 YAML 层修。
"""
import re, sys, os, json

_TAGS = None
_BUILTIN = {1: 'Respawn', 2: 'Finish', 3: 'EditorOnly', 4: 'MainCamera',
            5: 'Player', 6: 'GameController'}


def tags():
    global _TAGS
    if _TAGS is None:
        p = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'pc_tags.json')
        try:
            _TAGS = json.load(open(p, encoding='utf-8'))
        except Exception:
            _TAGS = []
    return _TAGS


def tag_name(raw):
    """Unity GameObject.m_Tag：0=Untagged，1..6 内置，>=20000 为自定义 tag
    （值 = 20000 + TagManager.tags 索引）。"""
    try:
        n = int(str(raw).strip())
    except Exception:
        return 'Untagged'
    if n == 0:
        return 'Untagged'
    if n >= 20000:
        t = tags()
        i = n - 20000
        return t[i] if 0 <= i < len(t) else 'Untagged'
    return _BUILTIN.get(n, 'Untagged')


SPECIAL = set(':#{}[],&*!|>%@`\'"\\')

def yaml_str(s):
    if s == '':
        return "''"
    if any(c in SPECIAL for c in s) or s.strip() != s or s.startswith('- ') or s.startswith('? '):
        return "'" + s.replace("'", "''") + "'"
    return s

def fix(path):
    txt = open(path, encoding='utf-8', errors='replace').read()
    out = []
    fixed = 0
    pat = re.compile(r'(?m)^--- !u!1 &(\d+)\nGameObject:\n')
    pos = 0
    for m in pat.finditer(txt):
        fid = m.group(1)
        start_body = m.end()
        nxt = txt.find('\n--- !u!', start_body)
        end_body = nxt if nxt != -1 else len(txt)
        body = txt[start_body:end_body]
        # 已经是新格式就跳过
        if 'serializedVersion:' in body and 'm_TagString:' in body:
            continue
        comps = re.findall(r'm_Component:.*?(?=\n  \w)', body, re.S)
        comp_lines = re.findall(r'- component: \{fileID: (\d+)\}', body)
        layer = re.search(r'm_Layer:\s*(-?\d+)', body)
        name = re.search(r'm_Name:(.*)', body)
        tag = re.search(r'm_Tag:(.*)', body)
        active = re.search(r'm_IsActive:\s*(\d+)', body)
        layer_v = layer.group(1) if layer else '0'
        name_raw = name.group(1).strip() if name else "''"
        if name_raw.startswith("'") and name_raw.endswith("'"):
            name_v = name_raw
        else:
            name_v = yaml_str(name_raw)
        active_v = active.group(1) if active else '1'
        lines = [
            f'--- !u!1 &{fid}',
            'GameObject:',
            '  m_ObjectHideFlags: 0',
            '  m_CorrespondingSourceObject: {fileID: 0}',
            '  m_PrefabInstance: {fileID: 0}',
            '  m_PrefabAsset: {fileID: 0}',
            '  serializedVersion: 6',
            '  m_Component:',
        ]
        for c in comp_lines:
            lines.append(f'  - component: {{fileID: {c}}}')
        lines += [
            f'  m_Layer: {layer_v}',
            f'  m_Name: {name_v}',
            "  m_TagString: " + yaml_str(tag_name(tag.group(1))) if tag else '  m_TagString: Untagged',
            '  m_Icon: {fileID: 0}',
            '  m_NavMeshLayer: 0',
            '  m_StaticEditorFlags: 0',
            f'  m_IsActive: {active_v}',
        ]
        new = '\n'.join(lines) + '\n'
        out.append(txt[pos:m.start()])
        out.append(new)
        pos = end_body
        fixed += 1
    out.append(txt[pos:])
    res = ''.join(out)
    open(path, 'w', encoding='utf-8').write(res)
    return fixed

if __name__ == '__main__':
    for p in sys.argv[1:]:
        n = fix(p)
        print(f'{p}: fixed {n} GameObject sections')
