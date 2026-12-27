#!/usr/bin/env python3
"""打印原版 Shader 的 m_ParsedForm 摘要（SubShader/Pass/State/Keywords/Props），并切出 DXBC。
用法: python3 dump_parsed.py <名字子串> [--dxbc outdir]
"""
import os, sys, glob, struct, lz4.block, UnityPy

DATA = "/home/user/RaftRes2/extract/Raft/Raft_Data"

def find(pat):
    for f in sorted(glob.glob(DATA + "/*.assets")):
        env = UnityPy.load(f)
        for o in env.objects:
            if o.type.name != "Shader":
                continue
            try:
                d = o.read()
                nm = d.m_ParsedForm.m_Name
            except Exception:
                continue
            if pat.lower() in nm.lower():
                yield os.path.basename(f), nm, d

def dxbc_chunks(raw):
    out = []; i = 0
    while True:
        j = raw.find(b"DXBC", i)
        if j < 0: break
        if j + 32 <= len(raw):
            total = struct.unpack_from("<I", raw, j + 24)[0]
            if 64 <= total <= len(raw) - j:
                out.append(raw[j:j + total]); i = j + total; continue
        i = j + 4
    return out

def decompress(d):
    blob = bytes(d.compressedBlob); out = b""
    for offs, clens, dlens in zip(d.offsets, d.compressedLengths, d.decompressedLengths):
        for o, c, dl in zip(offs, clens, dlens):
            out += lz4.block.decompress(blob[o:o + c], uncompressed_size=dl)
    return out

if __name__ == "__main__":
    pat = sys.argv[1]
    outdir = None
    if "--dxbc" in sys.argv:
        outdir = sys.argv[sys.argv.index("--dxbc") + 1]
        os.makedirs(outdir, exist_ok=True)
    for f, nm, d in find(pat):
        pf = d.m_ParsedForm
        print("FILE", f, "NAME", nm, "platforms", list(d.platforms))
        print(" props", [(p.m_Name, p.m_Type) for p in pf.m_PropInfo.m_Props][:40])
        print(" keywords", list(pf.m_KeywordNames))
        print(" subshaders", len(pf.m_SubShaders), "deps", pf.m_Dependencies, "customEditor", pf.m_CustomEditorName)
        for si, ss in enumerate(pf.m_SubShaders):
            print("  SS", si, "tags", ss.m_Tags.tags, "LOD", ss.m_LOD, "passes", len(ss.m_Passes))
            for pi, p in enumerate(ss.m_Passes):
                st = p.m_State
                g = lambda v: getattr(v, "val", v)
                print("   pass", pi, "name", repr(st.m_Name), "tags", st.m_Tags.tags,
                      "gpid", st.gpuProgramID, "cull", g(st.culling), "ztest", g(st.zTest), "zwrite", g(st.zWrite),
                      "blend", (g(st.rtBlend0.srcBlend), g(st.rtBlend0.destBlend), g(st.rtBlend0.blendOp), g(st.rtBlend0.colMask)),
                      "lighting", st.lighting, "fog", st.fogMode)
        raw = decompress(d)
        chunks = dxbc_chunks(raw)
        print(" blob raw", len(raw), "dxbc", len(chunks))
        if outdir:
            base = nm.replace("/", "_").replace(" ", "_").replace("(", "").replace(")", "")
            for k, ch in enumerate(chunks):
                open(os.path.join(outdir, "%s__%d.dxbc" % (base, k)), "wb").write(ch)
            print("  ->", outdir, base + "__*.dxbc")
