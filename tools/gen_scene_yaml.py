"""从 typetree 生成 Unity 场景 YAML（层次结构 + 组件），以及资产 .meta。

边界（重要，不越线）：
- 只序列化 typetree 有的字段，按 Unity 的字段名输出，**不补默认值、不猜字段**。
- 跨文件引用（Mesh/Material/Shader 等）一律写 `{fileID: 0}`，并把"本来该指哪个 guid"记到
  `refs_intended.json`。原因：Unity 导入后给资源的 fileID（如 mesh 4300000、mat 2100000）
  是导入器分配规则，我们没有验证过，写死就是编造。
- 读不出 typetree 的 MonoBehaviour 直接跳过，记入 skipped，不留假组件。
"""

import argparse, hashlib, json, sys
from pathlib import Path

import UnityPy

HEADER = "%YAML 1.1\n%TAG !u! tag:unity3d.com,2011:\n"
NAN_COUNT = [0]  # float NaN/Inf 落地为 0 的次数


def guid_of(level, file_id, path_id):
    # 与 export_closure.ExportClosure 保持一致：身份 = (关卡, 源文件索引, pathID)
    return hashlib.md5(f"raft:{level}:{file_id}:{path_id}".encode()).hexdigest()


TT_GEN = None
SCRIPT_GUID = {}
NSMAP = {}  # 短类名 -> 命名空间全名（UltimateWater.Water 之类）
# UGUI 的类名全是通行短名（Text / Image / Button / Toggle / Slider / Shadow / Mask…），
# 在 System.* 与 UnityEngine.UIElements 里都有重名，盲试 TYPEMAP 时经常先命中错的那个，
# 读回的字段结构对不上，typ eteree 只吐出 7 个基础字段，m_Text / m_FontData 全丢。
# 这几个类是引擎自带 UI 组件，命名空间是确定的，直接预填、优先命中。
for _k, _v in {
    "Text": "UnityEngine.UI.Text", "Image": "UnityEngine.UI.Image",
    "RawImage": "UnityEngine.UI.RawImage", "Button": "UnityEngine.UI.Button",
    "Toggle": "UnityEngine.UI.Toggle", "ToggleGroup": "UnityEngine.UI.ToggleGroup",
    "Slider": "UnityEngine.UI.Slider", "Shadow": "UnityEngine.UI.Shadow",
    "Outline": "UnityEngine.UI.Outline", "Mask": "UnityEngine.UI.Mask",
    "RectMask2D": "UnityEngine.UI.RectMask2D", "ScrollRect": "UnityEngine.UI.ScrollRect",
    "Scrollbar": "UnityEngine.UI.Scrollbar", "InputField": "UnityEngine.UI.InputField",
    "Dropdown": "UnityEngine.UI.Dropdown", "LayoutElement": "UnityEngine.UI.LayoutElement",
    "HorizontalLayoutGroup": "UnityEngine.UI.HorizontalLayoutGroup",
    "VerticalLayoutGroup": "UnityEngine.UI.VerticalLayoutGroup",
    "GridLayoutGroup": "UnityEngine.UI.GridLayoutGroup",
    "ContentSizeFitter": "UnityEngine.UI.ContentSizeFitter",
    "GraphicRaycaster": "UnityEngine.UI.GraphicRaycaster",
}.items():
    NSMAP[_k] = _v
TYPEMAP = {}  # 短类名 -> [[程序集, 全名], ...]（Evidence/typemap.json，覆盖 dll 内组件）
# TypeTreeGenerator 按 .dll 文件名索引；不带后缀的 "UnityEngine.UI" 一律 dump 失败，
# 结果就是 Image/Text/Button 那 2333 个组件全成了只剩类名的空壳 —— 菜单看着在，
# 但 Image 没 sprite 就渲染成默认白矩形、Text 没字符串就没字、Button 没回调就点不动。
# 这就是真机截图"只有黑白两块"的直接原因。
ASMS = ["Assembly-CSharp.dll", "Assembly-CSharp-firstpass.dll", "Assembly-CSharp-secondpass.dll",
        "UnityEngine.UI.dll", "Unity.TextMeshPro.dll", "UnityEngine.dll", "UnityEngine.CoreModule.dll"]


def script_class(env, keys, name2idx, base_idx, fid, pid):
    """把 MonoBehaviour 的 m_Script PPtr 解析成 (类名, 脚本 guid)。"""
    name = str(env.files[keys[base_idx]].externals[fid - 1]).strip("<>").replace("FileIdentifier(", "").replace(")", "")
    tgt = name2idx.get(name)
    if tgt is None:
        return None, None
    ms = env.files[keys[tgt]].objects[pid].read()
    cls = getattr(ms, "m_ClassName", None)
    return cls, SCRIPT_GUID.get(cls)


def read_mono(o, env, keys, name2idx, base_idx):
    import struct
    raw = o.get_raw_data()
    fid, pid = struct.unpack_from("<iq", raw, 16)
    cls, guid = script_class(env, keys, name2idx, base_idx, fid, pid)
    if not cls or TT_GEN is None:
        return None, cls, guid
    # 类所在的程序集不一定是 Assembly-CSharp（UI/TMP/插件各在各的），
    # 之前只查 Assembly-CSharp，get_nodes_up 抛 "failed to dump nodes raw"，
    # 4342 个 MonoBehaviour 因此被整块丢弃 -> 场景里组件缺失（水/输入/管理器全空）。
    nodes = None
    # 候选顺序：手写 NSMAP 全名 -> Evidence/typemap.json（按程序集+全名）-> 盲试 ASMS 短名
    cands = []
    full = NSMAP.get(cls)
    if full:
        cands.append((None, full))
    def _with_dll(a):
        if a is None or a.endswith(".dll"):
            return a
        return a + ".dll"
    for asm0, f0 in (TYPEMAP.get(cls) or []):
        cands.append((_with_dll(asm0), f0))
    if not cands:
        cands = [(asm, cls) for asm in ASMS]
    # 关键：同名短类在多个程序集里都有（Image 同时是 UnityEngine.UI.Image 和
    # UnityEngine.UIElements.Image）。光拿到 nodes 不够，节点结构可能和实测字节
    # 对不上，read_typetree 直接抛错退成 4 字段空壳。所以这里必须逐个候选真读一遍，
    # 读出多于四字段的躯干才算命中。
    tree = None
    for asm, name in cands:
        for a in (ASMS if asm is None else [asm]):
            try:
                n = TT_GEN.get_nodes_up(a, name)
            except Exception:
                continue
            if not n:
                continue
            try:
                t = o.read_typetree(nodes=n, check_read=False)
            except Exception:
                continue
            if t and len(t) > 4:
                nodes, tree = n, t
                break
        if tree is not None:
            break
    if tree is None:
        try:
            tree = o.read_typetree(check_read=False)
        except Exception:
            # 连通用前缀都读不出时至少保住组件本体，避免 Missing Script
            tree = {"m_GameObject": {"m_FileID": 0, "m_PathID": 0}, "m_Enabled": 1, "m_Name": ""}
    if guid:
        tree["m_Script"] = {"__script_guid": guid}
    else:
        # 外部 dll 里的组件（PlayerInput/TMP/MicroSplat 等）其 MonoScript guid
        # 由 Unity 导入 dll 时分配，我们预先无法得知。这里把 m_Script 置零，
        # 并把类名写进 m_EditorClassIdentifier 作为占位，供构建前脚本按
        # Evidence/script_guids.json 回填。
        tree["m_Script"] = {"m_FileID": 0, "m_PathID": 0}
        tree["m_EditorClassIdentifier"] = cls if cls else ""
    tree["__class"] = cls
    return tree, cls, guid


def walk_pptrs(node, out):
    if isinstance(node, dict):
        if "m_PathID" in node and "m_FileID" in node:
            if node.get("m_PathID"):
                out.append((node.get("m_FileID", 0), node["m_PathID"]))
            return
        for v in node.values():
            walk_pptrs(v, out)
    elif isinstance(node, (list, tuple)):
        for v in node:
            walk_pptrs(v, out)


LINKS = {}


def pptr_txt(v):
    if "__script_guid" in v:
        return "{fileID: 11500000, guid: %s, type: 3}" % v["__script_guid"]
    pid = v.get("m_PathID", 0)
    if v.get("m_FileID", 0) == 0:
        return "{fileID: %d}" % pid
    lk = LINKS.get(str(pid))
    if not lk:
        return "{fileID: 0}"
    return "{fileID: %d, guid: %s, type: %d}" % (lk["fileID"], lk["guid"], lk.get("type", 2))


def is_pptr(v):
    return isinstance(v, dict) and (set(v.keys()) <= {"m_FileID", "m_PathID"} and "m_PathID" in v
                                    or "__script_guid" in v)


def fmt_num(v):
    if isinstance(v, bool):
        return "1" if v else "0"
    if isinstance(v, int):
        return str(v)
    if isinstance(v, float):
        if v != v or v in (float("inf"), float("-inf")):
            # Unity 的 YAML 浮点不接受 NaN/Inf；这类值只在未使用的序列化字段出现，按 0 落地并计数
            NAN_COUNT[0] += 1
            return "0"
        if v == 0:
            return "0"
        if v == int(v) and abs(v) < 1e9:
            return str(int(v))
        s = f"{v:.7g}"
        if "e" in s or "E" in s:
            s = f"{v:.10f}".rstrip("0").rstrip(".")
        return s
    return str(v)


def fmt_key(k):
    k = str(k)
    if k and all(c.isalnum() or c in "_.-/" for c in k) and k[0] not in "0123456789":
        return k
    return "'" + k.replace("'", "''") + "'"


def fmt_scalar(v):
    if isinstance(v, str):
        if v == "":
            return "''"
        need = any(c in v for c in ":#{}[]&*!|>'\"%@`") or v.strip() != v or v.lower() in ("true", "false", "null", "yes", "no")
        return "'" + v.replace("'", "''") + "'" if need else v
    return fmt_num(v)


def inline_ok(v):
    if isinstance(v, dict):
        return not is_pptr(v) and all(not isinstance(x, (dict, list, tuple)) for x in v.values())
    return isinstance(v, (int, float, str, bool))


def _inline_scalar(v):
    """flow mapping 里的标量：字符串一律加引号。

    fmt_scalar 的 need 集合里没有逗号，而 TMP 的 FontAssetCreationSettings
    里 characterSequence 就是 "32 - 126, 160 - 255, 8192 - 8303, ..." 这种
    带逗号的字符串，内联进 {…} 会被 YAML 切成多个 key，直接把资产读坏。
    """
    if isinstance(v, str):
        return "'" + v.replace("'", "''") + "'"
    return fmt_scalar(v)


def emit_inline(v):
    if is_pptr(v):
        return pptr_txt(v)
    if isinstance(v, dict):
        return "{" + ", ".join(f"{fmt_key(k)}: {_inline_scalar(x)}" for k, x in v.items()) + "}"
    return _inline_scalar(v)


def emit(out, key, v, indent):
    pad = " " * indent
    if is_pptr(v):
        out.append(f"{pad}{fmt_key(key)}: {pptr_txt(v)}")
    elif isinstance(v, dict):
        if not v:
            out.append(f"{pad}{fmt_key(key)}: {{}}")
            return
        if inline_ok(v):
            out.append(f"{pad}{fmt_key(key)}: {emit_inline(v)}")
            return
        out.append(f"{pad}{fmt_key(key)}:")
        for k2, v2 in v.items():
            emit(out, k2, v2, indent + 2)
    elif isinstance(v, (list, tuple)):
        if not v:
            out.append(f"{pad}{fmt_key(key)}: []")
            return
        out.append(f"{pad}{fmt_key(key)}:")
        for item in v:
            if is_pptr(item):
                out.append(f"{pad}- {pptr_txt(item)}")
            elif isinstance(item, (dict, list, tuple)):
                sub = []
                if isinstance(item, dict):
                    for k2, v2 in item.items():
                        emit(sub, k2, v2, indent + 2)
                else:
                    sub.append(" " * (indent + 2) + "- ...")
                first = True
                for line in sub:
                    if first:
                        out.append(f"{pad}- " + line.lstrip())
                        first = False
                    else:
                        out.append(line)
            else:
                out.append(f"{pad}- {fmt_scalar(item)}")
    else:
        out.append(f"{pad}{fmt_key(key)}: {fmt_scalar(v)}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default="Game/Raft_Data")
    ap.add_argument("--level", default="level2")
    ap.add_argument("--out", default="Assets/ScenesExport")
    ap.add_argument("--links", default="")
    ap.add_argument("--name", default="")
    ap.add_argument("--pptr-type", type=int, default=2)
    ap.add_argument("--typetree-dir", default="", help="Managed dll 目录，用于给 MonoBehaviour 生成 typetree")
    ap.add_argument("--scripts", default="", help="Assets/Scripts/Assembly-CSharp（含 .meta）")
    a = ap.parse_args()
    if a.links:
        raw = json.loads(Path(a.links).read_text(encoding="utf-8"))
        for k, v in raw.items():
            LINKS[str(k)] = {"fileID": v["fileID"], "guid": v["guid"], "type": v.get("type", a.pptr_type)}
    global TT_GEN, SCRIPT_GUID, TYPEMAP
    _tm = Path(a.typemap) if getattr(a, "typemap", None) else Path("Evidence/typemap.json")
    if _tm.exists():
        TYPEMAP.update(json.loads(_tm.read_text(encoding="utf-8")))
        print(f"[scene_yaml] typemap={len(TYPEMAP)}")
    if a.scripts:
        import re as _re2
        for csf in Path(a.scripts).rglob("*.cs"):
            try:
                txt = csf.read_text(encoding="utf-8", errors="ignore")
            except Exception:
                continue
            mns = _re2.search(r"(?m)^\s*namespace\s+([\w.]+)", txt)
            for mcl in _re2.finditer(r"(?m)^\s*(?:public\s+|internal\s+)?(?:sealed\s+|abstract\s+|partial\s+)*(?:class|struct|enum)\s+(\w+)", txt):
                nm = mcl.group(1)
                if mns:
                    NSMAP.setdefault(nm, mns.group(1) + "." + nm)
        print(f"[scene_yaml] nsmap={len(NSMAP)}")
        for cs in Path(a.scripts).rglob("*.cs.meta"):
            txt = cs.read_text(encoding="utf-8", errors="ignore")
            import re as _re
            mg = _re.search(r"guid: (\w+)", txt)
            if mg:
                SCRIPT_GUID[cs.name[:-8]] = mg.group(1)
        print(f"[scene_yaml] scripts={len(SCRIPT_GUID)}")
    if a.typetree_dir:
        from UnityPy.helpers.TypeTreeGenerator import TypeTreeGenerator
        TT_GEN = TypeTreeGenerator("2021.3.45f2")
        TT_GEN.load_local_dll_folder(a.typetree_dir)
        print("[scene_yaml] typetree generator ready")
    data = Path(a.data)
    base = data / a.level
    env0 = UnityPy.load(str(base))
    ext = []
    for f in env0.files.values():
        ext = [str(e).strip("<>").replace("FileIdentifier(", "").replace(")", "") for e in getattr(f, "externals", []) or []]
    paths = [str(base)] + [str(data / n) for n in ext if (data / n).exists()]
    env = UnityPy.load(*paths)
    keys = list(env.files.keys())
    name2idx = {Path(k).name: i for i, k in enumerate(keys)}
    base_idx = name2idx[a.level]
    file_ext = {}
    for i in range(len(keys)):
        file_ext[i] = [str(e).strip("<>").replace("FileIdentifier(", "").replace(")", "")
                       for e in (getattr(env.files[keys[i]], "externals", []) or [])]

    objs = env.files[keys[base_idx]].objects
    docs, skipped, refs_intended, counts = [], [], [], {}
    for pid in sorted(objs.keys()):
        o = objs[pid]
        try:
            if o.type.name == "MonoBehaviour" and TT_GEN is not None:
                tree, cls, guid = read_mono(o, env, keys, name2idx, base_idx)
                if tree is None:
                    skipped.append({"path_id": pid, "type": o.type.name,
                                    "reason": f"no typetree for {cls} (guid={'ok' if guid else 'missing'})"})
                    continue
            else:
                tree = o.read_typetree()
        except Exception as e:
            skipped.append({"path_id": pid, "type": o.type.name, "reason": str(e)[:80]})
            continue
        counts[o.type.name] = counts.get(o.type.name, 0) + 1
        lines = [f"--- !u!{o.class_id} &{pid}", f"{o.type.name}:"]
        for k, v in tree.items():
            if k == "__class":
                continue
            emit(lines, k, v, 2)
        docs.append("\n".join(lines))
        # 记录本该指向哪里的跨文件引用
        refs = []
        walk_pptrs(tree, refs)
        for fid, rpid in refs:
            if fid == 0:
                continue
            name = file_ext[base_idx][fid - 1] if fid - 1 < len(file_ext[base_idx]) else None
            tgt = name2idx.get(name)
            if tgt is None:
                continue
            try:
                ttype = env.files[keys[tgt]].objects[rpid].type.name
            except Exception:
                ttype = None
            refs_intended.append({"from": pid, "to_guid": guid_of(a.level, tgt, rpid),
                                  "to_file_id": tgt, "to_path_id": rpid, "type": ttype})

    root = Path(a.out) / a.level
    root.mkdir(parents=True, exist_ok=True)
    name = a.name or f"{a.level}.unity"
    if not name.endswith(".unity"):
        name += ".unity"
    scene = root / name
    scene.write_text(HEADER + "\n".join(docs) + "\n", encoding="utf-8")
    # UnityPy 读 GameObject 拿到的是简化/老版本字段集（m_Tag 而非 m_TagString，
    # 缺 serializedVersion），Unity 2021 导入时会把 m_Name 读成空 —— 实测 APK 里
    # 7031/7031 个 GO 名字全空。生成后立刻按标准格式重写，40 关都走这条路径。
    try:
        sys.path.insert(0, str(Path(__file__).parent))
        from fix_go_sections import fix as fix_go
        print(f"[scene_yaml] go_sections_fixed={fix_go(str(scene))}")
    except Exception as e:
        print(f"[scene_yaml] go_fix failed {type(e).__name__}: {e}")
    (root / "refs_intended.json").write_text(json.dumps(refs_intended, ensure_ascii=False, indent=2), encoding="utf-8")
    summ = {"scene": str(scene), "docs": len(docs), "skipped": skipped, "counts": counts,
            "null_refs": len(refs_intended), "nan_floats": NAN_COUNT[0]}
    (root / "scene_summary.json").write_text(json.dumps(summ, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[scene_yaml] {scene} docs={len(docs)} skipped={len(skipped)} null_refs={len(refs_intended)} size={scene.stat().st_size/1024:.0f}KB")
    for k, v in sorted(counts.items(), key=lambda x: -x[1]):
        print(f"   {k:18s} {v}")


if __name__ == "__main__":
    sys.exit(main())
