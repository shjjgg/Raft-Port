"""抽取每个 shader 的 SubShader / Pass 完整渲染状态与 tag（装配 ShaderLab 的唯一依据）。

只读序列化数据，不改资产。输出 Evidence/Shaders_STATE/<stem>.json：
{
  name, pathID,
  subshaders: [{tags, passes: [{name, tags, lod, state(原样), stages:[...]}]}],
  keywords: {...}
}
state 原样保留 Unity 反序列化的 dict，避免二次解释。
"""
import json, os, sys
from pathlib import Path
import UnityPy

DATA = Path(os.environ.get("DATA", "../Raft/Game/Raft_Data"))
OUT = Path(os.environ.get("OUT", "Evidence/Shaders_STATE"))
OUT.mkdir(parents=True, exist_ok=True)


def safe(name):
    return "".join(ch if ch.isalnum() or ch in "._-" else "_" for ch in name)


def main():
    env = None
    for f in sorted(DATA.glob("*.assets") , key=lambda p: p.name):
        pass
    # 与 shader_dump 同源：遍历 resources.assets / sharedassets 找 Shader
    env = UnityPy.load(str(DATA))
    rows = []
    for obj in env.objects:
        if obj.type.name != "Shader":
            continue
        try:
            d = obj.read_typetree()
        except Exception as e:
            print("[skip-read]", obj.path_id, e)
            continue
        name = d.get("m_ParsedForm", {}).get("m_Name") or d.get("m_Name")
        if not name:
            continue
        stem = safe(name)
        subs = []
        for sh in (d.get("m_ParsedForm", {}).get("m_SubShaders") or []):
            passes = []
            for pa in (sh.get("m_Passes") or []):
                st = pa.get("m_State") or {}
                passes.append({
                    "name": st.get("m_Name") or pa.get("m_Name") or "",
                    "tags": pa.get("m_Tags", {}),
                    "lod": pa.get("m_LOD", 0),
                    "state": st,
                    "stage_flags": {
                        "vs": bool(pa.get("progVertex")) if "progVertex" in pa else None,
                    },
                })
            subs.append({"tags": sh.get("m_Tags", {}), "lod": sh.get("m_LOD", 0), "passes": passes})
        rec = {"name": name, "pathID": obj.path_id, "subshaders": subs,
               "properties": [{"name": p.get("m_Name"), "type": p.get("m_Type"),
                               "flags": p.get("m_Flags"), "def": p.get("m_DefValue"),
                               "desc": p.get("m_Description")} for p in (d.get("m_ParsedForm", {}).get("m_PropInfo", {}).get("m_Props") or [])]}
        (OUT / f"{stem}.json").write_text(json.dumps(rec, ensure_ascii=False, indent=1), encoding="utf-8")
        rows.append({"name": name, "stem": stem, "passes": sum(len(s["passes"]) for s in subs),
                     "subs": len(subs)})
        print(f"[state] {name} subs={len(subs)} passes={rows[-1]['passes']}", flush=True)
    (Path("Evidence") / "shader_state_index.json").write_text(json.dumps(rows, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"[state] done {len(rows)} shaders")


if __name__ == "__main__":
    main()
