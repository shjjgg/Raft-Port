"""Dump Unity shader serialized metadata (properties/cbuffer slots/states) + DXBC binaries."""
import UnityPy, glob, os, json, struct
import lz4.block
import shader_evidence as se

OUT = "Evidence/Shaders"
BIN = f"{OUT}/bin"
os.makedirs(BIN, exist_ok=True)

STAGES = ["Vertex", "Fragment", "Geometry", "Hull", "Domain"]


def params_of(cp, names):
    def nm(i):
        return names.get(i, f"<idx:{i}>")
    out = {"cbuffers": [], "bindings": [], "textures": [], "samplers": [], "vectors": [], "matrices": []}
    for b in (cp.m_ConstantBufferBindings or []):
        out["bindings"].append({"name": nm(b.m_NameIndex), "slot": b.m_Index, "arraySize": b.m_ArraySize})
    for cb in (cp.m_ConstantBuffers or []):
        e = {"name": nm(cb.m_NameIndex), "size": cb.m_Size, "partial": cb.m_IsPartialCB, "vectors": [], "matrices": []}
        for v in (cb.m_VectorParams or [])[:200]:
            e["vectors"].append({"name": nm(v.m_NameIndex), "offset": v.m_Index,
                                 "dim": getattr(v, "m_Dim", 1), "type": getattr(v, "m_Type", 0),
                                 "arraySize": getattr(v, "m_ArraySize", 0)})
        for m in (cb.m_MatrixParams or [])[:100]:
            e["matrices"].append({"name": nm(m.m_NameIndex), "offset": m.m_Index,
                                  "dim": getattr(m, "m_Dim", 4), "arraySize": getattr(m, "m_ArraySize", 0)})
        out["cbuffers"].append(e)
    for t in (cp.m_TextureParams or []):
        out["textures"].append({"name": nm(t.m_NameIndex), "slot": t.m_Binding, "dim": t.m_Dim,
                                "samplerSlot": t.m_SamplerBinding, "multiSampled": t.m_MultiSampled})
    for s in (cp.m_Samplers or []):
        out["samplers"].append({"name": nm(s.m_NameIndex), "slot": struct.unpack("<I", struct.pack("<i", getattr(s, "m_Binding", -1)))[0]})
    return out


def state_of(st):
    if st is None:
        return None
    keys = [a for a in dir(st) if not a.startswith("_")]
    d = {}
    for k in keys:
        try:
            v = getattr(st, k)
            if isinstance(v, (int, float, bool, str)):
                d[k] = v
            elif hasattr(v, "x"):
                d[k] = [round(float(v.x), 5), round(float(v.y), 5), round(float(v.z), 5), round(float(v.w), 5)] if hasattr(v, "w") else [round(float(v.x), 5), round(float(v.y), 5)]
            elif isinstance(v, list):
                d[k] = [x if isinstance(x, (int, float, bool, str)) else str(x) for x in v][:20]
        except Exception:
            pass
    return d


def main():
    rows = []
    seen = {}
    files = [p for p in glob.glob("Game/Raft_Data/*.assets") + glob.glob("Game/Raft_Data/level*") if not p.endswith(".resS")]
    for p in sorted(files):
        base = os.path.basename(p)
        env = UnityPy.load(p)
        for sf in env.files.values():
            for pid, o in sf.objects.items():
                if o.type.name != "Shader":
                    continue
                try:
                    d = o.read()
                    pf = d.m_ParsedForm
                    name = getattr(pf, "m_Name", "") or f"{base}_{pid}"
                    key = name
                    if key in seen:
                        seen[key] += 1
                        key = f"{name}#{seen[name]}"
                    else:
                        seen[key] = 1
                except Exception as e:
                    print("fail", base, pid, repr(e)[:80], flush=True)
                    continue
                props = []
                try:
                    for pr in (pf.m_PropInfo.m_Props or []):
                        props.append({"name": pr.m_Name, "type": pr.m_Type, "desc": pr.m_Description,
                                      "def": [pr.m_DefValue_0_, pr.m_DefValue_1_, pr.m_DefValue_2_, pr.m_DefValue_3_],
                                      "defTex": getattr(getattr(pr, "m_DefTexture", None), "m_DefaultName", None)})
                except Exception:
                    pass
                subs = []
                for ss in (pf.m_SubShaders or []):
                    tags = []
                    try:
                        tags = [(t.m_First, t.m_Second) for t in (ss.m_Tags.m_Tags or [])]
                    except Exception:
                        pass
                    passes = []
                    for ps in (ss.m_Passes or []):
                        names = {}
                        try:
                            names = {int(i): n for n, i in (ps.m_NameIndices or [])}
                        except Exception:
                            pass
                        pj = {"name": ps.m_Name, "type": ps.m_Type, "tags": tags,
                              "state": state_of(getattr(ps, "m_State", None)), "stages": {}}
                        for s in STAGES:
                            sp = getattr(ps, f"prog{s}", None)
                            if sp is None:
                                continue
                            try:
                                pj["stages"][s] = params_of(sp.m_CommonParameters, names)
                            except Exception as e:
                                pj["stages"][s] = {"error": str(e)[:60]}
                        passes.append(pj)
                    subs.append({"lod": ss.m_LOD, "passes": passes})
                # binaries
                safe = "".join(c if (c.isalnum() or c in "._-") else "_" for c in key)[:90]
                blob = bytes(d.compressedBlob) if not isinstance(d.compressedBlob, (bytes, bytearray)) else d.compressedBlob
                cl, dl = d.compressedLengths, d.decompressedLengths
                if isinstance(cl[0], list):
                    cl, dl = cl[0], dl[0]
                bins = []
                pos = 0
                skip = os.environ.get("SKIP_BIN") == "1"
                for idx, (csz, dsz) in enumerate(zip(cl, dl)):
                    chunk = blob[pos:pos + csz]; pos += csz
                    if csz <= 0:
                        continue
                    try:
                        raw = lz4.block.decompress(bytes(chunk), uncompressed_size=dsz)
                    except Exception:
                        continue
                    dxs = se.dxbc_containers(raw)
                    if not skip:
                        open(f"{BIN}/{safe}.p{idx}.bin", "wb").write(raw)
                    bins.append({"platform_idx": idx, "decompressed_size": len(raw), "dxbc_count": len(dxs)})
                    if not skip:
                        for k, dx in enumerate(dxs):
                            open(f"{BIN}/{safe}.p{idx}.{k}.dxbc", "wb").write(dx)
                json.dump({"name": key, "file": base, "pathID": pid, "platforms": list(d.platforms),
                           "properties": props, "subshaders": subs, "binaries": bins},
                          open(f"{OUT}/{safe}.json", "w"), ensure_ascii=False, indent=1)
                rows.append({"name": key, "file": base, "pathID": pid, "props": len(props),
                             "passes": sum(len(x["passes"]) for x in subs),
                             "cbuffers": sorted({cb["name"] for s in subs for pa in s["passes"] for st in pa["stages"].values() for cb in st.get("cbuffers", [])}),
                             "dxbc": sum(b["dxbc_count"] for b in bins)})
                print("shader", key, "props", len(props), "dxbc", sum(b["dxbc_count"] for b in bins), flush=True)
    json.dump(rows, open("Evidence/shaders_summary.json", "w"), ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
