"""从 Unity Shader 资产直接读出每个 pass 的 VS/PS blobIndex，转成去重后的 k 序号。

Unity 2021 的 Shader 结构：
  m_ParsedForm.m_SubShaders[si].m_Passes[pi].prog{Vertex,Fragment}.m_PlayerSubPrograms[slot][vi].m_BlobIndex
去重后的唯一 blob 按 blobIndex 升序编号为 k，与 Evidence/Shaders/bin/{stem}.p0.{k}.dxbc 对应。

用法：python3 tools/passmap_from_unity.py <stem> [--shader-dir ...]
输出 JSON：{"passes":[{"V":k,"F":k,"G":k}, ...], "blob2k": {...}}
"""
import json, sys
from pathlib import Path
import UnityPy

DATA = Path("../Raft/Game/Raft_Data")
STEM = None


def find_shader(name):
    for fn in sorted(DATA.glob("*.assets")) + sorted(DATA.glob("level*")):
        try:
            env = UnityPy.load(str(fn))
        except Exception:
            continue
        for f in env.files.values():
            if not hasattr(f, "objects"):
                continue
            for pid, o in f.objects.items():
                if o.type.name != "Shader":
                    continue
                try:
                    tt = o.read_typetree()
                except Exception:
                    continue
                pf = tt.get("m_ParsedForm") or {}
                if (pf.get("m_Name") or "") == name:
                    return fn.name, pid, tt
    return None


def main():
    stem = sys.argv[1]
    meta = json.loads((Path("Evidence/Shaders") / (stem + ".json")).read_text(encoding="utf-8"))
    name = meta.get("name") or stem.replace("_", "/")
    hit = find_shader(name)
    if not hit:
        print(json.dumps({"error": "shader not found", "name": name}))
        return
    fn, pid, tt = hit
    pf = tt["m_ParsedForm"]
    ref = None
    for si, ss in enumerate(pf["m_SubShaders"]):
        for pi, pa in enumerate(ss["m_Passes"]):
            for sk, alias in (("progVertex", "V"), ("progFragment", "F"),
                              ("progGeometry", "G"), ("progHull", "H"), ("progDomain", "D")):
                sp = pa.get(sk)
                if not sp:
                    continue
                psp = sp.get("m_PlayerSubPrograms") or []
                slot = next((x for x in psp if x), None)
                if not slot:
                    continue
                for x in slot:
                    bi = x.get("m_BlobIndex")
                    if bi is not None:
                        if ref is None:
                            ref = si
                        if si == ref:
                            pass
    # 只在第一个 subshader 内工作（其余 subshader 用同一套 blob）
    ss = pf["m_SubShaders"][0]
    allidx = set()
    for pa in ss["m_Passes"]:
        for sk in ("progVertex", "progFragment", "progGeometry", "progHull", "progDomain"):
            sp = pa.get(sk)
            if not sp:
                continue
            slot = next((x for x in (sp.get("m_PlayerSubPrograms") or []) if x), None)
            if not slot:
                continue
            for x in slot:
                allidx.add(x.get("m_BlobIndex"))
    ks = sorted(i for i in allidx if i is not None)
    blob2k = {bi: i for i, bi in enumerate(ks)}

    passes = []
    for pa in ss["m_Passes"]:
        row = {}
        for sk, alias in (("progVertex", "V"), ("progFragment", "F"),
                          ("progGeometry", "G"), ("progHull", "H"), ("progDomain", "D")):
            sp = pa.get(sk)
            if not sp:
                continue
            slot = next((x for x in (sp.get("m_PlayerSubPrograms") or []) if x), None)
            if not slot:
                continue
            bi = slot[0].get("m_BlobIndex")
            if bi in blob2k:
                row[alias] = blob2k[bi]
        passes.append(row)

    out = {"file": fn, "pathID": pid, "name": name, "blobCount": len(ks),
           "blob2k": {str(k): v for k, v in blob2k.items()}, "passes": passes}
    print(json.dumps(out, ensure_ascii=False, indent=1))


main()
