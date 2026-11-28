"""按名字抽取指定 shader 的元数据 + 各平台 DXBC。

为什么要按名抽而不是全量 dump：全量 163 个 shader 的二进制会到几百 MB，
而当前卡点只涉及 BlockPaint / Vegetation 两个。先窄后宽。
"""
import json, os, sys, glob
from pathlib import Path
import UnityPy, lz4.block

TARGETS = sys.argv[1:] or ["BlockPaint", "Vegetation"]
DATA = Path(os.environ.get("DATA", "Game/Raft_Data"))
OUT = Path("Evidence/Shaders")


def dxbc_containers(raw):
    out, pos = [], 0
    while True:
        i = raw.find(b"DXBC", pos)
        if i < -1 or i == -1:
            break
        # 头部后面第 6 个 dword 是总长度（0x18 处）
        try:
            total = int.from_bytes(raw[i + 24:i + 28], "little")
        except Exception:
            total = 0
        if total <= 0 or i + total > len(raw):
            break
        out.append(raw[i:i + total])
        pos = i + total
    return out


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    rows = []
    for p in sorted(DATA.iterdir()):
        if p.is_dir() or p.name.endswith("resS"):
            continue
        try:
            env = UnityPy.load(str(p))
        except Exception:
            continue
        for f in env.files.values():
            if not hasattr(f, "objects"):
                continue
            for pid in f.objects.keys():
                o = f.objects[pid]
                if o.type.name != "Shader":
                    continue
                try:
                    t = o.read_typetree()
                except Exception:
                    continue
                pf = t.get("m_ParsedForm", {})
                name = pf.get("m_Name") or ""
                if name.strip() not in TARGETS and name not in TARGETS:
                    continue
                safe = name.strip().replace("/", "_").replace(" ", "_") or f"shader_{pid}"
                props = [{"name": x.get("m_Name"), "type": x.get("m_Type"), "flags": x.get("m_Flags"),
                          "def": x.get("m_DefValue")} for x in pf.get("m_PropInfo", {}).get("m_Props", [])]
                subs = []
                for si, s in enumerate(pf.get("m_SubShaders", [])):
                    for pj, pa in enumerate(s.get("m_Passes", [])):
                        st = {}
                        for stage, cp in (pa.get("m_Programs") or {}).items() if isinstance(pa.get("m_Programs"), dict) else []:
                            pass
                        progs = pa.get("m_Programs", {}) or {}
                        for sk in ("m_VertexProgram", "m_FragmentProgram", "m_GeometryProgram"):
                            if sk in progs:
                                c = progs[sk]
                                cbs = []
                                for cb in (getattr(c, "m_ConstantBuffers", []) or []):
                                    nm_i = getattr(cb, "m_NameIndex", 0)
                                    names = getattr(c, "m_NameIndices", {})
                                    cbs.append({"name": names.get(nm_i, f"<{nm_i}>"), "size": getattr(cb, "m_Size", 0)})
                                st[sk] = {"cbuffers": cbs}
                        subs.append({"subshader": si, "pass": pj, "stages": st})
                blob = t.get("compressedBlob") or b""
                cl = t.get("compressedLengths") or []
                dl = t.get("decompressedLengths") or []
                pos = 0
                bins = []
                for idx in range(len(cl)):
                    cl_i = cl[idx]; dl_i = dl[idx]
                    if isinstance(cl_i, int):
                        cl_i, dl_i = [cl_i], [dl_i]
                    stage_ids = []
                    for sj, (csz, dsz) in enumerate(zip(cl_i, dl_i)):
                        chunk = blob[pos:pos + csz]
                        pos += csz
                        if csz <= 0:
                            continue
                        try:
                            raw = lz4.block.decompress(bytes(chunk), uncompressed_size=dsz)
                        except Exception:
                            continue
                        dxs = dxbc_containers(raw)
                        for k, dx in enumerate(dxs):
                            (OUT / f"{safe}.p{idx}.s{sj}.{k}.dxbc").write_bytes(dx)
                            stage_ids.append(f"p{idx}.s{sj}.{k}")
                    bins.append({"platform_idx": idx, "dxbc": len(stage_ids)})
                meta = {"name": name, "file": p.name, "pathID": pid, "props": props, "passes": subs,
                        "platforms": list(t.get("platforms") or []), "binaries": bins}
                (OUT / f"{safe}.json").write_text(json.dumps(meta, ensure_ascii=False, indent=1), encoding="utf-8")
                rows.append({"name": name, "props": len(props), "dxbc": sum(b["dxbc"] for b in bins),
                             "platforms": len(bins), "file": p.name})
                print(f"[shader_extract] {name!r} props={len(props)} platforms={len(bins)} dxbc={sum(b['dxbc'] for b in bins)}", flush=True)
    (OUT / "extract_summary.json").write_text(json.dumps(rows, ensure_ascii=False, indent=1), encoding="utf-8")


main()
