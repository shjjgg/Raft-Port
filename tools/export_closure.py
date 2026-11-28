"""把一个 level 的依赖闭包导出成 Unity 可导入的原始资产（Mesh / Texture2D / Material 属性）。

关键坑（已实测）：typetree 里的 `m_FileID` 是**相对该对象所在文件**的 externals 索引，
不是全局文件索引。fid==0 表示同文件，fid>0 表示该文件 externals[fid-1]。
按全局索引解释会把贴图指到场景文件自身，导出结果静默为空 —— 第一版就是这么错的。
"""

import argparse, collections, hashlib, json, sys
from pathlib import Path

import UnityPy


def guid_of(level, file_id, path_id):
    """资产身份 = (关卡, 源文件索引, pathID)。

    pathID 只在单个 SerializedFile 内唯一；材质不仅来自 level 本身，还来自
    sharedassets0/2/... 多个外部文件，只用 pathID 会让不同材质拿到同一 guid
    （实测 1898 个材质只有 210 个唯一 guid，Unity 导入时逐组重分配 → 构建卡死）。
    """
    return hashlib.md5(f"raft:{level}:{file_id}:{path_id}".encode()).hexdigest()


MESH_META = """fileFormatVersion: 2
guid: %s
ModelImporter:
  serializedVersion: 26
  fileIDToRecycleName: {}
  globalScale: 1
  meshCompression: 0
  isReadable: 0
  importNormals: 1
  importTangents: 0
  swapUVChannels: 0
  generateSecondaryUV: 0
  useFileUnits: 1
  optimizeMesh: 1
  bakeAxisConversion: 0
  keepQuads: 0
  importBlendShapes: 0
  animations: []
  materials:
    importMaterials: 0
    materialName: 0
    materialSearch: 0
"""

TEX_META = """fileFormatVersion: 2
guid: %s
TextureImporter:
  internalIDToNameTable: []
  externalObjects: {}
  serializedVersion: 11
  mipmaps:
    mipMapMode: 0
    enableMipMap: %d
    sRGBTexture: %d
  isReadable: 0
  streamingMipmaps: 0
  alphaTest: 0
  textureType: 0
  textureShape: 1
  compressionQuality: 50
  wrapMode: %d
  filterMode: %d
  aniso: %d
  maxTextureSize: 2048
  spriteMode: 0
"""


def write_meta(path, guid, kind, tx=None):
    """给 obj/png 补 .meta。缺 meta 时 Unity 会自建随机 guid，场景引用直接悬空。"""
    mp = Path(str(path) + ".meta")
    if kind == "mesh":
        mp.write_text(MESH_META % guid, encoding="utf-8")
        return
    mip, srgb, wrap, filt, aniso = 1, 1, 0, 1, 1
    if tx is not None:
        ts = getattr(tx, "m_TextureSettings", None) or {}
        try:
            mip = int(bool(getattr(tx, "m_MipMap", True)))
        except Exception:
            pass
        try:
            srgb = 1 if not getattr(tx, "m_ColorSpace", 1) else 0
        except Exception:
            pass
        # m_TextureSettings 是 UnityPy 的 GLTextureSettings 对象，不是 dict：
        # 之前用 ts.get(...) 会抛 AttributeError，被外层 except 吞掉，
        # 结果是 png 存下来了、meta 一个都没写 —— 整个资产的贴图引用全悬空。
        wrap = int(getattr(ts, "m_WrapU", 0) or 0)
        filt = int(getattr(ts, "m_FilterMode", 1) or 1)
        aniso = int(getattr(ts, "m_Aniso", 1) or 1)
    mp.write_text(TEX_META % (guid, mip, srgb, wrap, filt, aniso), encoding="utf-8")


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
        closure.append((fid, pid, o))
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
    for fid, pid, o in closure:
        t = o.type.name
        counts[t] += 1
        rec = {"path_id": pid, "file_id": fid, "type": t, "guid": guid_of(a.level, fid, pid)}
        if t == "Mesh":
            m = o.read()
            name = (m.m_Name or f"mesh_{pid}").replace("/", "_")
            fn = f"{name}_{fid}_{pid}.obj"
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
            write_meta(root / "Meshes" / fn, rec["guid"], "mesh")
            rec.update(name=name, file=fn, verts=len(m.m_VertexData.m_VertexCount and [0] * m.m_VertexData.m_VertexCount) if hasattr(m, "m_VertexData") else None)
        elif t == "Texture2D":
            tx = o.read()
            name = (tx.m_Name or f"tex_{pid}").replace("/", "_")
            fn = f"{name}_{fid}_{pid}.png"
            try:
                (tx.image if hasattr(tx, "image") else tx.get_image()).save(root / "Textures" / fn)
                write_meta(root / "Textures" / fn, rec["guid"], "texture", tx)
                rec.update(name=name, file=fn, w=tx.m_Width, h=tx.m_Height)
            except Exception as e:
                rec["error"] = str(e)
        elif t == "Material":
            tree = o.read_typetree()
            name = (tree.get("m_Name") or f"mat_{pid}").replace("/", "_")
            fn = f"{name}_{fid}_{pid}.json"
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
