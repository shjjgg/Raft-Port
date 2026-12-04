"""一次性扫描全部 assets，为 Assets/Shaders/Port 下所有 shader 生成精确 pass 映射。

输出 Evidence/passmaps/<stem>.json，避免逐个 shader 重复 load assets。
"""
import json, re
from pathlib import Path
import UnityPy

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT.parent / "Raft/Game/Raft_Data"
PORT = ROOT / "Assets/Shaders/Port"
OUT = ROOT / "Evidence/passmaps"
NAME_RE = re.compile(r'Shader\s+"([^"]+)"')
STAGES = (("progVertex", "V"), ("progFragment", "F"),
          ("progGeometry", "G"), ("progHull", "H"), ("progDomain", "D"))


def blobmap(tt):
    pf = tt.get("m_ParsedForm") or {}
    subs = pf.get("m_SubShaders") or []
    if not subs:
        return None
    ss = subs[0]
    idxs = set()
    for ss in subs:
        for pa in ss.get("m_Passes") or []:
            for sk, _ in STAGES:
                sp = pa.get(sk)
                if not sp:
                    continue
                slot = next((x for x in (sp.get("m_PlayerSubPrograms") or []) if x), None)
                if not slot:
                    continue
                for x in slot:
                    bi = x.get("m_BlobIndex")
                    if bi is not None:
                        idxs.add(bi)
    if not idxs:
        return None
    ks = sorted(idxs)
    b2k = {bi: i for i, bi in enumerate(ks)}
    passes = []
    for ss in subs:
        for pa in ss.get("m_Passes") or []:
            row = {}
            for sk, alias in STAGES:
                sp = pa.get(sk)
                if not sp:
                    continue
                slot = next((x for x in (sp.get("m_PlayerSubPrograms") or []) if x), None)
                if not slot:
                    continue
                bi = slot[0].get("m_BlobIndex")
                if bi in b2k:
                    row[alias] = b2k[bi]
            passes.append(row)
    return {"blobCount": len(ks), "passes": passes,
            "subCount": len(subs), "passCount": sum(len(x.get("m_Passes") or []) for x in subs)}


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    want = {}
    for f in PORT.glob("*.shader"):
        m = NAME_RE.search(f.read_text(encoding="utf-8", errors="ignore"))
        if m:
            want[m.group(1)] = f.stem
    print("wanted", len(want))
    found = {}
    files = sorted(DATA.glob("*.assets")) + sorted(DATA.glob("level[0-9]"))
    for fn in files:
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
                nm = ((tt.get("m_ParsedForm") or {}).get("m_Name") or "")
                if nm not in want or nm in found:
                    continue
                bm = blobmap(tt)
                if not bm:
                    continue
                bm.update({"name": nm, "file": fn.name, "pathID": pid})
                found[nm] = bm
                print(f"{want[nm]}: blobs={bm['blobCount']} passes={bm['passCount']} subs={bm['subCount']} <- {fn.name}")
    miss = [v for k, v in want.items() if k not in found]
    for nm, bm in found.items():
        (OUT / (want[nm] + ".json")).write_text(json.dumps(bm, ensure_ascii=False, indent=1), encoding="utf-8")
    print(json.dumps({"found": len(found), "missing": len(miss), "missing_stems": miss}, ensure_ascii=False))


main()
