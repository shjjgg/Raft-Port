"""材质 -> 实际 shader 名 的硬证据映射。

不能靠"猜这个材质用哪个重建 shader"：m_Shader 是 PPtr，按对象所在文件的 externals 解析后
能直接读到 Shader 对象的 m_Name（内部名，如 "Raft/Lit/Diffuse"）和 m_ParsedForm 的 property 列表。
"""

import argparse, json, sys
from pathlib import Path
import UnityPy


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default="Game/Raft_Data")
    ap.add_argument("--level", default="level2")
    ap.add_argument("--out", default="Inventory/material_shader_map.json")
    a = ap.parse_args()
    data = Path(a.data)
    base = data / a.level
    env0 = UnityPy.load(str(base))
    ext = []
    for f in env0.files.values():
        ext = [str(e).strip("<>").replace("FileIdentifier(", "").replace(")", "") for e in getattr(f, "externals", []) or []]
    paths = [str(base)] + [str(data / n) for n in ext if (data / n).exists()]
    env = UnityPy.load(*paths)
    keys = list(env.files.values())

    rows = []
    # 遍历所有 Material，包含闭包里 4 个
    for fi, f in enumerate(keys):
        exts = [str(e).strip("<>").replace("FileIdentifier(", "").replace(")", "") for e in getattr(f, "externals", []) or []]
        for pid in f.objects.keys():
            o = f.objects[pid]
            if o.type.name != "Material":
                continue
            tree = o.read_typetree()
            sh = tree.get("m_Shader", {})
            fid, spid = sh.get("m_FileID", 0), sh.get("m_PathID", 0)
            if fid == 0:
                tf = f
            else:
                name = exts[fid - 1] if fid - 1 < len(exts) else None
                tf = next((x for k, x in zip([Path(k).name for k in env.files], env.files.values()) if k == name), None)
            shader = None
            if tf is not None and spid in tf.objects:
                so = tf.objects[spid]
                if so.type.name == "Shader":
                    st = so.read_typetree()
                    props = st.get("m_ParsedForm", {}).get("m_PropInfo", {}).get("m_Props", [])
                    shader = {"name": st.get("m_ParsedForm", {}).get("m_Name") or st.get("m_Name"), "path_id": spid,
                              "props": [p.get("m_Name") for p in props][:24], "prop_count": len(props)}
            rows.append({"material": tree.get("m_Name"), "path_id": pid,
                         "shader": shader, "file": Path(list(env.files.keys())[fi]).name})
    Path(a.out).parent.mkdir(parents=True, exist_ok=True)
    Path(a.out).write_text(json.dumps(rows, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"[shader_map] {len(rows)} 材质")
    for r in rows[:12]:
        s = r["shader"] or {}
        print(f'  {r["material"]:28s} -> {s.get("name")}  props={s.get("prop_count")}')


if __name__ == "__main__":
    sys.exit(main())
