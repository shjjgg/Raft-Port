#!/usr/bin/env python3
"""P5 直译第 1 步（无 wine 路线）：从原版 PC Shader 的 LZ4 blob 中切出 DXBC 子程序。
用法: python3 extract_dxbc.py <shader名子串> [输出目录]
"""
import os, sys, struct, lz4.block, UnityPy

DATA = "/home/user/RaftRes2/extract/Raft/Raft_Data"
FILES = [os.path.join(DATA, "sharedassets0.assets"),
         os.path.join(DATA, "resources.assets")]


def iter_shaders():
    for f in FILES:
        env = UnityPy.load(f)
        for obj in env.objects:
            if obj.type.name != "Shader":
                continue
            d = obj.read()
            yield d.m_ParsedForm.m_Name, d


def dxbc_chunks(raw: bytes):
    """raw 为解压后的 blob：先按 DXBC 魔数扫描，再按 DXBC 头部里的总长度切块。"""
    out = []
    i = 0
    while True:
        j = raw.find(b"DXBC", i)
        if j < 0:
            break
        if j + 32 <= len(raw):
            total = struct.unpack_from("<I", raw, j + 24)[0]
            if 64 <= total <= len(raw) - j:
                out.append(raw[j:j + total])
                i = j + total
                continue
        i = j + 4
    return out


def decompress(d):
    blob = bytes(d.compressedBlob)
    offs = d.offsets[0] if d.offsets else [0]
    clens = d.compressedLengths[0] if d.compressedLengths else [len(blob)]
    dlens = d.decompressedLengths[0] if d.decompressedLengths else [0]
    out = b""
    for o, c, dl in zip(offs, clens, dlens):
        out += lz4.block.decompress(blob[o:o + c], uncompressed_size=dl)
    return out


def main():
    pat = sys.argv[1]
    outdir = sys.argv[2] if len(sys.argv) > 2 else "/tmp/dxbc_out"
    os.makedirs(outdir, exist_ok=True)
    for name, d in iter_shaders():
        if pat.lower() not in name.lower():
            continue
        raw = decompress(d)
        chunks = dxbc_chunks(raw)
        print(f"{name}: raw={len(raw)} dxbc_chunks={len(chunks)}")
        for k, ch in enumerate(chunks):
            stage = "ps" if "ps_5_0" in ch.decode("latin1", "ignore") or b"ps_5_0" in ch else "vs"
            fn = os.path.join(outdir, f"{name.replace('/','_').replace(' ','_')}__{k}.dxbc")
            open(fn, "wb").write(ch)
            print("   ", os.path.basename(fn), len(ch), ch[:4])


if __name__ == "__main__":
    main()
