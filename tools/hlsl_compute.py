"""反编译 PC 包里的 ComputeShader 内核。

链路：ComputeShader 的 variants[k].kernels[i].variantMap[""].code（原始 DXBC）
      -> 用 kernel 的 constantBuffers/textures/inBuffers/outBuffers 合成 RDEF
      -> HlslDecompiler --stage 1(CS) -> HLSL
输出 Evidence/ComputeHLSL/<name>.k<i>.hlsl + index.json（含 kernel 名、numthreads）
"""
import json, struct, subprocess, sys, os
from pathlib import Path
import UnityPy

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT.parent / "Raft/Game/Raft_Data"
OUT = ROOT / "Evidence/ComputeHLSL"
TMP = Path("/home/user/RaftWork/cs_tmp")
DOTNET = "/home/user/tools/dotnet/dotnet"
DEC = "/home/user/hdc/bin/Release/net8.0/HlslDecompiler.dll"
CS_TYPE = 1  # D3D11 SHADER_TYPE_COMPUTE = 0x0001


def cb_meta(constantBuffers):
    """把 Unity ComputeShader 的 constantBuffers 转成 rdef_synth 需要的 cbuffers。"""
    out = []
    for cb in constantBuffers or []:
        vectors, matrices = [], []
        for p in cb.get("params") or []:
            rc = int(p.get("rowCount", 1) or 1)
            cc = int(p.get("colCount", 1) or 1)
            item = {"name": p.get("name"), "offset": int(p.get("offset", 0)),
                    "arraySize": int(p.get("arraySize", 0) or 0),
                    "type": int(p.get("type", 0) or 0)}
            if rc == 4 and cc == 4:
                matrices.append(item)
            else:
                item["dim"] = max(1, min(4, cc))
                vectors.append(item)
        out.append({"name": cb.get("name"), "size": int(cb.get("byteSize", 0)),
                    "vectors": vectors, "matrices": matrices})
    return out


def bindings_of(var):
    """声明 cbuffer 绑定（ComputeShader 的 constantBuffers 都在 b0 起始槽位）；
    texture/sampler/UAV 由 rdef_synth 的 extra 覆盖 t/s/u 槽位。"""
    b = []
    for i, x in enumerate(var.get("constantBuffers") or []):
        b.append({"name": x.get("name") or f"$Globals{i}", "slot": i, "type": 0, "dim": 0})
    for x in var.get("cbs") or []:
        b.append({"name": x.get("name"), "slot": int(x.get("bindPoint", 0) or 0),
                  "type": 0, "dim": 0})
    return b


def numthreads_of(dxbc_bytes):
    """从 SHDR 里扫 dcl_thread_group(_TG) 的三个立即数。"""
    i = dxbc_bytes.find(b"SHEX")
    if i < 0:
        return None
    j = dxbc_bytes.find(b"\x41\x0b", i)  # opcode dcl_thread_group = 0x0B41? 兜底
    if j < 0:
        return None
    return None


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    TMP.mkdir(parents=True, exist_ok=True)
    env_vars = dict(os.environ, DOTNET_ROLL_FORWARD="LatestMajor")
    index, rows = [], []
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
                tt = o.read_typetree()
                name = tt.get("m_Name") or f"cs_{pid}"
                for vi, var in enumerate(tt.get("variants") or []):
                    cbs = cb_meta(var.get("constantBuffers"))
                    for ki, kern in enumerate(var.get("kernels") or []):
                        vm = kern.get("variantMap") or []
                        if not vm:
                            continue
                        code = vm[0][1].get("code")
                        if not code:
                            continue
                        kname = kern.get("name") or f"k{ki}"
                        raw = bytes(code)
                        dxbc = TMP / f"{name}_{vi}_{ki}.dxbc"
                        dxbc.write_bytes(raw)
                        meta = {"cbuffers": cbs, "bindings": bindings_of(vm[0][1])}
                        mp = TMP / f"{name}_{vi}_{ki}.meta.json"
                        mp.write_text(json.dumps(meta), encoding="utf-8")
                        rdef = TMP / f"{name}_{vi}_{ki}.rdef.dxbc"
                        r = subprocess.run([sys.executable, str(ROOT / "tools/rdef_synth.py"),
                                            str(mp), str(dxbc), str(rdef), str(CS_TYPE)],
                                           capture_output=True, text=True)
                        if r.returncode != 0:
                            rows.append({"name": name, "kernel": kname, "ok": False, "why": "rdef " + r.stderr[-120:]})
                            print(f"[{name}::{kname}] rdef FAIL", flush=True)
                            continue
                        p = subprocess.run([DOTNET, DEC, str(rdef)], capture_output=True, text=True,
                                           env=env_vars, timeout=180)
                        ok = p.returncode == 0 and "{" in p.stdout
                        if ok:
                            (OUT / f"{name}.k{ki}.hlsl").write_text(p.stdout, encoding="utf-8")
                        rows.append({"name": name, "kernel": kname, "ok": ok,
                                     "lines": p.stdout.count("\n"),
                                     "why": "" if ok else (p.stderr.strip().splitlines() or ["?"])[-1][:140]})
                        print(f"[{name}::{kname}] ok={ok} lines={rows[-1]['lines']}", flush=True)
                index.append({"name": name, "pid": pid, "file": fn.name})
    (OUT / "index.json").write_text(json.dumps({"compute": index, "rows": rows}, ensure_ascii=False, indent=1), encoding="utf-8")
    ok = sum(1 for r in rows if r["ok"])
    print(f"TOTAL kernels={len(rows)} ok={ok}")


main()
