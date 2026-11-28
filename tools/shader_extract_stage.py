"""按 pass/stage 精确切分 Unity shader 变体（不再靠"猜哪个 blob 是 VS"）。

依据是 Shader 对象自身的数据结构：
  ParsedForm.m_SubShaders[si].m_Passes[pi].prog{Vertex,Fragment}.m_PlayerSubPrograms[platform]
每个平台是一组 SerializedSubProgram，各自带 m_ProgramCode{m_Offset, m_CompressedLength, m_DecompressedLength}。
平台索引由 `platforms` 给出（4 = d3d11）。偏移是相对该平台解压后整段流的绝对偏移。
"""
import json, os, sys
from pathlib import Path
import UnityPy, lz4.block

DATA = Path(os.environ.get("DATA", "../Raft/Game/Raft_Data"))
OUT = Path(os.environ.get("OUT", "Evidence/Stages"))
TARGETS = ("BlockPaint", "Vegetation")
STAGES = ("progVertex", "progFragment", "progGeometry", "progHull", "progDomain")


def platform_stream(shader, idx=0):
    """返回 (平台索引, 解压后的整段二进制)。

    坑：m_PlayerSubPrograms 的数组下标不是 platforms 列表的序号 —— platforms 里只有 [4]，
    但真正有数据的是 m_PlayerSubPrograms[3]，所以索引必须由「哪个槽非空」反推，不能按标签算。
    """
    cl = shader.compressedLengths[idx]
    dl = shader.decompressedLengths[idx]
    if isinstance(cl, int):
        cl, dl = [cl], [dl]
    blob = bytes(shader.compressedBlob or b"")
    pos, out = 0, bytearray()
    for csz, dsz in zip(cl, dl):
        chunk = blob[pos:pos + csz]
        pos += csz
        if csz <= 0:
            continue
        out += lz4.block.decompress(chunk, uncompressed_size=dsz)
    return idx, bytes(out)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    report = []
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
                s = o.read()
                pf = s.m_ParsedForm
                name = (getattr(pf, "m_Name", "") or "").strip()
                print("seen",repr(name)) if name in ("BlockPaint","Vegetation") else None
                if name not in TARGETS:
                    continue
                psp_all = [getattr(getattr(pa, sk, None), "m_PlayerSubPrograms", None) for pa in (pf.m_SubShaders[0].m_Passes[0],) for sk in STAGES]
                slots = [x for x in (psp_all[0] or [])]
                pidx = next((i for i, x in enumerate(slots) if x), 0)
                stream = platform_stream(s, 0)[1]  # 只有一个平台 blob；psp 槽位另算
                for si, ss in enumerate(pf.m_SubShaders or []):
                    for pi, pa in enumerate(ss.m_Passes or []):
                        for sk in STAGES:
                            sp = getattr(pa, sk, None)
                            if sp is None:
                                continue
                            psp = sp.m_PlayerSubPrograms
                            if not psp or pidx >= len(psp) or not psp[pidx]:
                                continue
                            for vi, sub in enumerate(psp[pidx] or []):
                                pc = sub.m_ProgramCode
                                off, clen, dlen = pc.m_Offset, pc.m_CompressedLength, pc.m_DecompressedLength
                                raw = stream[off:off + dlen]
                                if raw[:4] != b"DXBC":
                                    report.append({"shader": name, "stage": sk, "pass": pi, "variant": vi,
                                                   "ok": False, "why": "not DXBC"})
                                    continue
                                fp = OUT / f"{name}_{sk}_p{pi}_v{vi}.dxbc"
                                fp.write_bytes(raw)
                                report.append({"shader": name, "stage": sk, "pass": pi, "variant": vi,
                                               "ok": True, "size": len(raw), "file": fp.name})
    (OUT / "stage_report.json").write_text(json.dumps(report, ensure_ascii=False, indent=1), encoding="utf-8")
    ok = [r for r in report if r["ok"]]
    import collections
    print(f"[stage_extract] ok={len(ok)} total={len(report)}")
    print(collections.Counter((r["shader"], r["stage"]) for r in ok))


main()
