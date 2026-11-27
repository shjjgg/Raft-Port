import struct, sys, os, json, glob

COMP = {0: "unknown", 1: "uint32", 2: "sint32", 3: "float32"}
PROG = {0: "pixel", 1: "vertex", 2: "geometry", 3: "hull", 4: "domain", 6: "compute"}
SYSV = {0:"undefined",1:"POS",2:"SV_Position",3:"CLIPDST",4:"CULL",5:"RTINDEX",6:"VPID",7:"DEPTH",8:"SAMPLEINDEX",9:"ShadingRate",10:"COVERAGE"}

def chunks(b):
    if b[:4] != b"DXBC": return {}
    # 头：magic(4) + checksum(16) + unknown(4) + totalSize(4) + chunkCount(4) = 32
    total, n = struct.unpack_from("<II", b, 24)
    offs = struct.unpack_from("<%dI" % n, b, 32)
    out = {}
    for o in offs:
        fourcc = b[o:o+4].decode("latin1")
        size, = struct.unpack_from("<I", b, o+4)
        out.setdefault(fourcc, []).append(b[o+8:o+8+size])
    return out

def sig(data):
    """签名段：count(4) + 保留(4)，随后每元素 24 字节，语义名以段起点为基准偏移。"""
    if not data or len(data) < 8: return []
    cnt, = struct.unpack_from("<I", data, 0)
    eles = []
    for i in range(cnt):
        base = 8 + i*24
        if base+24 > len(data): break
        nameoff, idx, sysval, comp, reg = struct.unpack_from("<IIIII", data, base)
        mask, rw = data[base+20], data[base+21]
        # 名字以 chunk 起点为基准
        end = data.find(b"\0", nameoff if nameoff < len(data) else 0)
        name = data[nameoff:end].decode("latin1", "replace") if 0 < nameoff < len(data) and end > 0 else "?"
        eles.append({"sem": name, "idx": idx, "sysval": SYSV.get(sysval & 0xFF, sysval & 0xFF),
                     "comp": COMP.get(comp & 0xFF, comp & 0xFF), "reg": reg,
                     "mask": mask, "rw": rw})
    return eles

def one(path):
    b = open(path, "rb").read()
    ch = chunks(b)
    info = {"file": os.path.basename(path), "size": len(b), "chunks": sorted(ch.keys())}
    for bytechunk in ("SHEX", "SHDR"):
      if bytechunk in ch:
        tok, = struct.unpack_from("<I", ch[bytechunk][0], 0)
        info["program_type"] = PROG.get((tok >> 16) & 0xFFFF, (tok >> 16) & 0xFFFF)
        info["major"] = (tok >> 4) & 0xF
        info["minor"] = tok & 0xF
        break
    for k in ("ISGN", "OSGN", "OSG5", "PSGN"):
        if k in ch:
            info[k] = sig(ch[k][0])
    return info

if __name__ == "__main__":
    pat = sys.argv[1]
    for f in sorted(glob.glob(pat))[:int(sys.argv[2]) if len(sys.argv) > 2 else 10]:
        i = one(f)
        print(json.dumps(i, ensure_ascii=False))
