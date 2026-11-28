"""把一个 level 的依赖闭包导出成 Unity 可导入的原始资产（Mesh / Texture2D / Material 属性）。

关键坑（已实测）：typetree 里的 `m_FileID` 是**相对该对象所在文件**的 externals 索引，
不是全局文件索引。fid==0 表示同文件，fid>0 表示该文件 externals[fid-1]。
按全局索引解释会把贴图指到场景文件自身，导出结果静默为空 —— 第一版就是这么错的。
"""

import argparse, collections, hashlib, json, sys
from pathlib import Path

import UnityPy


def guid_of(path_id):
    return hashlib.md5(f"raft:{path_id}".encode()).hexdigest()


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


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default="Game/Raft_Data")
    ap.add_argument("--level", default="level2")
    ap.add_argument("--out", default="Assets/ScenesExport")
    a = ap.parse_args()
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
    file_externals = {}
    for i, k in enumerate(keys):
        exts = getattr(env.files[keys[i]], "externals", []) or []
        file_externals[i] = [str(e).strip("<>").replace("FileIdentifier(", "").replace(")", "") for e in exts]

    root = Path(a.out) / a.level
    for sub in ("Meshes", "Textures", "Materials"):
        (root / sub).mkdir(parents=True, exist_ok=True)

    closure, seen, queue = [], set(), [(base_idx, pid) for pid in env.files[keys[base_idx]].objects]
    while queue:
        fid, pid = queue.pop()
        if (fid, pid) in seen:
            continue
        seen.add((fid, pid))
        try:
            o = env.files[keys[fid]].objects[pid]
        except Exception:
            continue
        closure.append(o)
        try:
            tree = o.read_typetree()
        except Exception:
            continue
        refs = []
        walk_pptrs(tree, refs)
        for f2, p2 in refs:
            if f2 == 0:
                tgt_idx = fid
            else:
                name = file_externals[fid][f2 - 1] if f2 - 1 < len(file_externals[fid]) else None
                tgt_idx = name2idx.get(name)
                if tgt_idx is None:
                    continue
            if (tgt_idx, p2) not in seen:
                queue.append((tgt_idx, p2))

    manifest = {"level": a.level, "objects": [], "counts": {}}
    skipped_meshes = []
    counts = collections.Counter()
    for o in closure:
        t = o.type.name
        counts[t] += 1
        pid = o.path_id
        rec = {"path_id": pid, "type": t, "guid": guid_of(pid)}
        if t == "Mesh":
            m = o.read()
            name = (m.m_Name or f"mesh_{pid}").replace("/", "_")
            fn = f"{name}_{pid}.obj"
            try:
                obj_text = m.export()
            except Exception as e:
                obj_text = None
                print(f"  [mesh-skip] {fn} export raised {e}", flush=True)
            if not isinstance(obj_text, str):
                # UnityPy 对部分压缩布局的网格导不出 obj（返回 False）；按证据不足跳过，不编造顶点
                print(f"  [mesh-skip] {fn} export unsupported", flush=True)
                skipped_meshes.append(fn)
                continue
            (root / "Meshes" / fn).write_text(obj_text, encoding="utf-8")
            rec.update(name=name, file=fn, verts=len(m.m_VertexData.m_VertexCount and [0] * m.m_VertexData.m_VertexCount) if hasattr(m, "m_VertexData") else None)
        elif t == "Texture2D":
            tx = o.read()
            name = (tx.m_Name or f"tex_{pid}").replace("/", "_")
            fn = f"{name}_{pid}.png"
            try:
                (tx.image if hasattr(tx, "image") else tx.get_image()).save(root / "Textures" / fn)
                rec.update(name=name, file=fn, w=tx.m_Width, h=tx.m_Height)
            except Exception as e:
                rec["error"] = str(e)
        elif t == "Material":
            tree = o.read_typetree()
            name = (tree.get("m_Name") or f"mat_{pid}").replace("/", "_")
            fn = f"{name}_{pid}.json"
            rec.update(name=name, file=fn, shader_pid=tree.get("m_Shader", {}).get("m_PathID"))
            (root / "Materials" / fn).write_text(json.dumps(
                {"m_Name": name, "shader": tree.get("m_Shader"), "props": tree.get("m_SavedProperties")},
                ensure_ascii=False, indent=2), encoding="utf-8")
        manifest["objects"].append(rec)

    manifest["counts"] = dict(counts)
    manifest["skipped_meshes"] = skipped_meshes
    (root / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    if skipped_meshes:
        print(f"[export_closure] 无法导出网格 {len(skipped_meshes)} 个（已记录到 manifest）", flush=True)
    sz = sum(f.stat().st_size for f in root.rglob("*") if f.is_file())
    print(f"[export] {a.level}: {len(closure)} 对象 -> {root}  ({sz/1e6:.1f} MB)")
    for k, v in counts.most_common(12):
        print(f"   {k:20s} {v}")


if __name__ == "__main__":
    sys.exit(main())
