"""从 PC 包导出 ComputeShader 的 DXBC 内核字节码。

UnityPy 的 ComputeShader typetree 只有 m_Name/variants，拿不到 m_CompiledCompute，
但原始对象字节里直接含 DXBC 块。按 DXBC 头 offset24 的 dwTotalSize 逐块切分即可。

输出 Evidence/Compute/<name>@<pid>.k<idx>.dxbc 与 index.json（记录 kernel 名）。
"""
import json, struct, hashlib
from pathlib import Path
import UnityPy

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT.parent / "Raft/Game/Raft_Data"
OUT = ROOT / "Evidence/Compute"


def cut_dxbc(raw):
    out, i = [], 0
    while True:
        i = raw.find(b"DXBC", i)
        if i < 0:
            break
        if i + 28 > len(raw):
            break
        size = struct.unpack_from("<I", raw, i + 24)[0]
        if size <= 0 or i + size > len(raw):
            i += 4
            continue
        out.append(raw[i:i + size])
        i += size
    return out


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    index = []
    files = sorted(DATA.glob("*.assets")) + sorted(DATA.glob("level*"))
    for fn in files:
        try:
            env = UnityPy.load(str(fn))
        except Exception:
            continue
        for f in env.files.values():
            if not hasattr(f, "objects"):
                continue
            for pid, o in f.objects.items():
                if o.type.name != "ComputeShader":
                    continue
                try:
                    tt = o.read_typetree()
                    name = tt.get("m_Name") or f"cs_{pid}"
                    kern = [k.get("name") for v in (tt.get("variants") or [])
                            for k in (v.get("kernels") or [])]
                except Exception:
                    name, kern = f"cs_{pid}", []
                try:
                    raw = o.get_raw_data()
                except Exception:
                    continue
                blobs = cut_dxbc(raw)
                tags = []
                for i, b in enumerate(blobs):
                    kn = kern[i] if i < len(kern) else f"k{i}"
                    safe = "".join(c if c.isalnum() else "_" for c in kn)
                    fp = OUT / f"{name}@{pid}.k{i}_{safe}.dxbc"
                    fp.write_bytes(b)
                    tags.append({"i": i, "kernel": kn, "file": fp.name, "size": len(b)})
                index.append({"name": name, "file": fn.name, "pid": pid, "kernels": kern, "blobs": tags})
                print(f"{name}@{pid} blobs={len(blobs)} kernels={len(kern)} <- {fn.name}")
    (OUT / "index.json").write_text(json.dumps(index, ensure_ascii=False, indent=1), encoding="utf-8")
    print("total compute", len(index))


main()
