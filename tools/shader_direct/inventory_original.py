#!/usr/bin/env python3
"""P5 第一步：扫原版 PC Raft_Data 里的 Shader，名字取 m_ParsedForm.m_Name，列出 blob 大小。"""
import os, glob
import UnityPy

DATA = "/home/user/RaftRes2/extract/Raft/Raft_Data"
files = sorted(glob.glob(os.path.join(DATA, "sharedassets*.assets"))) + \
        [os.path.join(DATA, "resources.assets")]

by_name = {}
for f in files:
    if not os.path.exists(f): continue
    try: env = UnityPy.load(f)
    except Exception as e:
        print("LOAD_FAIL", os.path.basename(f), e); continue
    for obj in env.objects:
        if obj.type.name != "Shader": continue
        try:
            d = obj.read()
            pf = d.m_ParsedForm
            name = getattr(pf, "m_Name", "") or "(empty)"
            blob = d.compressedBlob or b""
            by_name.setdefault(name, []).append((os.path.basename(f), len(blob), d.platforms))
        except Exception as e:
            print("READ_FAIL", obj.path_id, e)

print("unique:", len(by_name), "total:", sum(len(v) for v in by_name.values()))
for name, occ in sorted(by_name.items()):
    b = max(x[1] for x in occ); pl = occ[0][2]
    print(f"{b:9d}  {str(pl):12s}  {name}")
