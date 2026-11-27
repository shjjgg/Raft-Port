"""Extract Unity Shader DXBC subprograms + RDEF cbuffer layouts (evidence only)."""
import UnityPy, glob, os, json, struct, lz4.block

OUT = "Evidence/Shaders"
os.makedirs(OUT, exist_ok=True)


def dxbc_containers(raw):
    out = []
    i = 0
    while True:
        i = raw.find(b"DXBC", i)
        if i < 0:
            break
        try:
            total = struct.unpack_from("<I", raw, i + 24)[0]
            n = struct.unpack_from("<I", raw, i + 28)[0]
            if 0 < n < 16 and 32 <= total <= len(raw) - i + 1:
                end = i + total
                out.append(raw[i:end])
                i = end
                continue
        except Exception:
            pass
        i += 4
    return out


def chunks_of(dxbc):
    n = struct.unpack_from("<I", dxbc, 28)[0]
    offs = struct.unpack_from("<%dI" % n, dxbc, 32)
    res = {}
    for off in offs:
        fourcc = dxbc[off:off + 4].decode("ascii", "replace")
        size = struct.unpack_from("<I", dxbc, off + 4)[0]
        res[fourcc] = dxbc[off + 8: off + 8 + size]
    return res


RES_TYPES = ["cbuffer", "tbuffer", "texture", "sampler", "texture+sampler", "buffer", "raw buffer",
             "structured buffer", "byteaddress buffer", "uav", "raw uav", "structured uav", "byteaddress uav"]


def parse_rdef(d):
    """Return (cbuffers, resources). Offsets are relative to chunk start."""
    cb_count, cb_off = struct.unpack_from("<II", d, 0)[0], struct.unpack_from("<I", d, 4)[0]
    res_count, res_off = struct.unpack_from("<II", d, 8)[0], struct.unpack_from("<I", d, 12)[0]
    nstr = struct.unpack_from("<I", d, 24)[0]  # creator string offset
    cbs, res = [], []
    for i in range(cb_count):
        base = cb_off + i * 32
        name_off, member_count, member_off, cb_type = struct.unpack_from("<IIII", d, base)
        size, flags = struct.unpack_from("<II", d, base + 16)
        name = cstr(d, name_off)
        members = []
        for j in range(member_count):
            mb = member_off + j * 24
            mn, mt, moffset, msize, mflags = struct.unpack_from("<IIIII", d, mb)
            members.append({"name": cstr(d, mn), "offset": moffset, "size": msize, "type": cstr(d, mt)})
        cbs.append({"name": name, "size": size, "type": cb_type, "members": members})
    for i in range(res_count):
        base = res_off + i * 32
        name_off, rtype, ret_type, dim, samples, bind_point, bind_count, flags = struct.unpack_from("<IIIIIIII", d, base)
        res.append({"name": cstr(d, name_off), "type": RES_TYPES[rtype] if rtype < len(RES_TYPES) else rtype,
                    "bindPoint": bind_point, "bindCount": bind_count, "flags": flags,
                    "returnType": ret_type, "dim": dim})
    return cbs, res


def cstr(d, off):
    if off <= 0 or off >= len(d):
        return ""
    end = d.find(b"\x00", off)
    return d[off:end].decode("utf-8", "replace") if end > 0 else ""


def stage_guess(sig_chunks):
    for k in ("ISGN", "OSGN", "PCSG"):
        if k in sig_chunks:
            return {"ISGN": "vs-in", "OSGN": "vs-out/ps-in", "PCSG": "ps-in"}[k]
    if "OSG5" in sig_chunks:
        return "vs-out"
    if "OSGN" in sig_chunks:
        return "ps-out"
    return ""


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
                except Exception as e:
                    print("shader read fail", base, pid, repr(e)[:60])
                    continue
                blob = d.compressedBlob
                blob = bytes(blob) if not isinstance(blob, (bytes, bytearray)) else blob
                cl, dl = d.compressedLengths, d.decompressedLengths
                if isinstance(cl[0], list):
                    cl, dl = cl[0], dl[0]
                sub = []
                pos = 0
                for idx, (csz, dsz) in enumerate(zip(cl, dl)):
                    chunk = blob[pos:pos + csz]; pos += csz
                    if csz == 0:
                        continue
                    try:
                        raw = lz4.block.decompress(bytes(chunk), uncompressed_size=dsz)
                    except Exception:
                        continue
                    for k, dxbc in enumerate(dxbc_containers(raw)):
                        ch = chunks_of(dxbc)
                        cbs, res = ([], [])
                        if "RDEF" in ch:
                            try:
                                cbs, res = parse_rdef(ch["RDEF"])
                            except Exception as e:
                                cbs, res = [], []
                        entry = {"idx": f"{idx}.{k}", "size": len(dxbc),
                                 "sig": [x for x in ch if x in ("ISGN", "OSGN", "OSG5", "PCSG", "ISG1", "OSG1", "PSG1")],
                                 "shader_model": ch.get("SHEX", b"")[:4].hex() if "SHEX" in ch else None,
                                 "has_shex": "SHEX" in ch or "SHAB" in ch,
                                 "cbuffers": cbs, "resources": res}
                        sub.append(entry)
                key = name
                if key in seen:
                    seen[key] += 1
                    key = f"{name}#{seen[name]}"
                else:
                    seen[key] = 1
                safe = "".join(c if (c.isalnum() or c in "._-") else "_" for c in key)[:100]
                for e in sub:
                    # write raw dxbc
                    pass
                json.dump({"name": key, "file": base, "pathID": pid, "platforms": d.platforms,
                           "subprograms": sub}, open(f"{OUT}/{safe}.json", "w"), ensure_ascii=False, indent=1)
                rows.append({"name": key, "file": base, "pathID": pid, "platforms": d.platforms,
                             "subprograms": len(sub),
                             "cbuffers": sorted({cb["name"] for e in sub for cb in e["cbuffers"]})})
                print("shader", key, "subs", len(sub), flush=True)
    json.dump(rows, open("Evidence/shaders_summary.json", "w"), ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
