"""Raft evidence extraction: global asset name index + UI prefab hierarchy dump."""
import glob, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import UnityPy
from UnityPy.helpers.TypeTreeGenerator import TypeTreeGenerator
from ttread import R, read_pptr, read_children, _str

DATA = "Game/Raft_Data"


def asset_files():
    out = []
    for p in sorted(glob.glob(f"{DATA}/*.assets")) + sorted(glob.glob(f"{DATA}/level*")):
        if p.endswith(".resS"):
            continue
        out.append(p)
    return out


def build_index():
    idx = {}
    for p in asset_files():
        try:
            env = UnityPy.load(p)
        except Exception as e:
            print("skip", p, e, flush=True)
            continue
        base = os.path.basename(p)
        for f in env.files.values():
            ext = [e.path if hasattr(e, "path") else str(e) for e in getattr(f, "externals", [])]
            idx.setdefault("_externals", {})[base] = ext
            for pid, o in f.objects.items():
                t = o.type.name
                if t in ("Sprite", "Font", "Material", "Shader", "Mesh", "Texture2D", "AudioClip", "TextAsset", "AnimatorController", "AnimationClip"):
                    try:
                        d = o.read()
                        nm = getattr(d, "m_Name", None)
                        if nm is None:
                            nm = getattr(d, "name", None)
                    except Exception:
                        nm = None
                    idx.setdefault(t, {})[f"{base}:{pid}"] = nm
        print("indexed", base, flush=True)
    os.makedirs("Inventory", exist_ok=True)
    json.dump(idx, open("Inventory/asset_name_index.json", "w"), ensure_ascii=False)
    print("index done", {k: len(v) for k, v in idx.items()}, flush=True)


def script_map():
    env = UnityPy.load(f"{DATA}/globalgamemanagers.assets")
    g = list(env.files.values())[0]
    m = {}
    for pid, o in g.objects.items():
        if o.type.name == "MonoScript":
            d = o.read()
            m[pid] = {"assembly": d.m_AssemblyName, "ns": d.m_Namespace, "class": d.m_ClassName}
    return m


def _vec(v):
    if v is None:
        return None
    if hasattr(v, "x"):
        return [round(float(v.x), 4), round(float(v.y), 4)] + ([round(float(v.z), 4)] if hasattr(v, "z") else [])
    try:
        return [float(x) for x in v]
    except Exception:
        return str(v)


def ui_dump(path, smap, gen, idx):
    env = UnityPy.load(path)
    f = list(env.files.values())[0]
    base = os.path.basename(path)
    objs = f.objects

    def read_obj(pid):
        try:
            return objs[pid].read()
        except Exception:
            return None

    gos, trs, mbs = {}, {}, {}
    tree_errors = 0
    tree_err_log = []
    for pid, o in objs.items():
        t = o.type.name
        if t == "GameObject":
            d = read_obj(pid)
            if d:
                gos[pid] = {"name": d.m_Name, "components": [c.component.m_PathID for c in d.m_Component]}
        elif t in ("Transform", "RectTransform"):
            d = read_obj(pid)
            if d:
                trs[pid] = (t, d)
        elif t == "MonoBehaviour":
            raw = o.get_raw_data()
            r = R(raw)
            go = read_pptr(r); en = r.u8(); r.align(4); sc = read_pptr(r); nm = _str(r)
            mbs[pid] = {"raw": raw, "pos": r.p, "go": go["pathID"], "name": nm,
                        "script": smap.get(sc["pathID"]), "fileID": sc["fileID"]}

    out_nodes = {}
    for gid, g in gos.items():
        comps = []
        rect = None
        for cpid in g["components"]:
            if cpid in trs:
                t, d = trs[cpid]
                go_ptr = getattr(d, "m_GameObject", None)
                # find the transform belonging to this GameObject
                if t == "RectTransform":
                    rect = {k: _vec(getattr(d, k, None)) for k in ("m_AnchoredPosition", "m_SizeDelta", "m_AnchorMin", "m_AnchorMax", "m_Pivot")}
                    rect["m_LocalPosition"] = _vec(getattr(d, "m_LocalPosition", None))
            o2 = objs.get(cpid)
            if o2 is None:
                continue
            tn = o2.type.name
            item = {"type": tn, "pathID": cpid}
            if tn == "MonoBehaviour" and cpid in mbs:
                mb = mbs[cpid]
                sc = mb["script"] or {}
                item["script"] = sc.get("class")
                item["assembly"] = sc.get("assembly")
                nodes = None
                if sc.get("class"):
                    try:
                        full = f"{sc['ns']}.{sc['class']}" if sc.get("ns") else sc["class"]
                        nodes = gen.get_nodes_up(sc["assembly"], full)
                    except Exception:
                        nodes = None
                        tree_errors += 1
                        try:
                            tree_err_log.append(f"{sc.get('assembly')}|{sc.get('class')}|{repr(e)[:100]}")
                        except Exception:
                            pass
                if nodes:
                    try:
                        r = R(mb["raw"]); r.p = mb["pos"]
                        item["fields"] = read_children(nodes.m_Children[4:], r)
                    except Exception as e:
                        item["fields_error"] = str(e)[:80]
            comps.append(item)
        out_nodes[gid] = {"name": g["name"], "rect": rect, "components": comps}

    # hierarchy via Transform m_Father
    roots, kids = [], {}
    for pid, (t, d) in trs.items():
        go_ptr = getattr(d, "m_GameObject", None)
        go_id = go_ptr.m_PathID if go_ptr is not None else 0
        if go_id not in gos:
            continue
        father = getattr(d, "m_Father", None)
        fp = father.m_PathID if father is not None else 0
        if fp and fp in trs:
            kids.setdefault(fp, []).append(go_id)
        else:
            roots.append(go_id)

    def node(gid, depth=0):
        if depth > 40:
            return {"name": gos[gid]["name"]}
        d = dict(out_nodes.get(gid, {"name": gos[gid]["name"], "components": []}))
        ch = [node(c, depth + 1) for c in kids.get(gid, []) if c in gos]
        if ch:
            d["children"] = ch
        return d

    flat = []
    root_ids = [g for g in roots if g in gos]
    for gid, g in gos.items():
        e = dict(out_nodes.get(gid, {"name": g["name"], "components": []}))
        e["id"] = gid
        father = None
        for cpid in g["components"]:
            if cpid in trs:
                tr = trs[cpid][1]
                f = getattr(tr, "m_Father", None)
                father = f.m_PathID if f is not None else None
                break
        e["parent"] = father
        flat.append(e)

    res = {"file": base, "gameobject_count": len(gos), "roots": root_ids, "objects": flat,
           "monobehaviour_count": len(mbs), "tree_errors": tree_errors}
    if tree_err_log:
        res["tree_error_samples"] = tree_err_log[:20]
    outp = f"Inventory/ui_{base}.json"
    json.dump(res, open(outp, "w"), ensure_ascii=False)
    print("ui", base, "roots", len(root_ids), "gos", len(gos), "mb", len(mbs), "treeerr", tree_errors, flush=True)


def main():
    mode = sys.argv[1]
    os.chdir(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    if mode == "index":
        build_index()
        return
    smap = script_map()
    idx = json.load(open("Inventory/asset_name_index.json"))
    gen = TypeTreeGenerator("2021.3.45f2")
    gen.load_local_dll_folder(f"{DATA}/Managed")
    targets = sys.argv[2:]
    if not targets:
        targets = ["sharedassets0.assets", "sharedassets1.assets", "level0", "level1", "level24", "level25", "level30", "level35", "level36"]
    for t in targets:
        ui_dump(f"{DATA}/{t}", smap, gen, idx)


if __name__ == "__main__":
    main()
