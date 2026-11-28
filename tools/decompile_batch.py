"""批量把 Unity 的 DXBC 反编译成 HLSL（Linux 原生，无 wine）。

流程：disasm 判阶段 → 用 Unity 自己的 cbuffer 元数据合成 RDEF → dotnet HlslDecompiler 反编译。
判阶段的依据是输入签名里有没有顶点输入寄存器，不靠猜措辞。
"""
import json, os, re, subprocess, sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
DOTNET = os.environ.get("DOTNET", "/home/user/dotnet10/dotnet")
DEC = os.environ.get("DEC", "/home/user/hdc/bin/Release/net8.0/HlslDecompiler.dll")
META_DIR = Path(os.environ.get("META_DIR", "../Raft/Evidence/Shaders"))
OUT = Path(os.environ.get("OUT", "Evidence/HLSL"))
STAGE_CODE = {"Vertex": 65534, "Fragment": 65535}


def _chunk(data, tag):
    n = int.from_bytes(data[28:32], "little")
    for i in range(n):
        off = int.from_bytes(data[32 + 4 * i:36 + 4 * i], "little")
        if data[off:off + 4] == tag:
            size = int.from_bytes(data[off + 4:off + 8], "little")
            return data[off + 8:off + 8 + size]
    return None


def input_semantics(data):
    """签名 chunk 里每个输入元素的语义名。判阶段只能靠这个，不能靠指令形态。"""
    ch = _chunk(data, b"ISGN")
    if not ch:
        return []
    out = []
    count = int.from_bytes(ch[0:4], "little")
    for i in range(count):
        e = 8 + i * 24
        name_off = int.from_bytes(ch[e:e + 4], "little")
        sysval = int.from_bytes(ch[e + 8:e + 12], "little")
        name = ch[name_off:name_off + 64].split(b"\0")[0].decode("ascii", "replace")
        out.append((name, sysval))
    return out


def stage_of(dxbc):
    data = Path(dxbc).read_bytes()
    sem = input_semantics(data)
    sysnames = {n for n, v in sem if v}
    if sysnames & {"SV_VertexID", "SV_InstanceID"}:
        return "Vertex"
    if "SV_Position" in sysnames:
        return "Fragment"
    # 没有系统值：顶点输入常见 POSITION/NORMAL/TANGENT，像素输入是 TEXCOORD/COLOR
    plain = {n for n, v in sem if not v}
    if plain & {"POSITION", "NORMAL", "TANGENT", "BINORMAL"}:
        return "Vertex"
    return "Fragment"


def main(names):
    OUT.mkdir(parents=True, exist_ok=True)
    rows = []
    for name in names:
        cand = [META_DIR / f"_{name.strip()}.json", META_DIR / f"_{name.strip().replace(' ', '_')}.json",
            META_DIR / f"{name.strip().replace(' ', '_')}.json"]
        mp_ = next((c for c in cand if c.exists()), None)
        if mp_ is None:
            print(f"[skip] no metadata for {name}"); continue
        meta = json.loads(mp_.read_text(encoding="utf-8"))
        pass_stages = meta["subshaders"][0]["passes"][0]["stages"]
        blobs = sorted((TOOLS / "..").resolve().glob(f"Evidence/Shaders/{name.strip().replace(' ','_')}.*.dxbc"))
        for b in blobs:
            stage = stage_of(b)
            stage_meta = pass_stages.get(stage) or {}
            if not stage_meta:
                rows.append({"blob": b.name, "stage": stage, "ok": False, "why": "no stage meta"})
                continue
            mp = Path("/tmp") / f"{b.stem}.meta.json"
            mp.write_text(json.dumps(stage_meta), encoding="utf-8")
            rdef = Path("/tmp") / f"{b.stem}.rdef.dxbc"
            subprocess.run([sys.executable, str(TOOLS / "rdef_synth.py"), str(mp), str(b), str(rdef),
                            str(STAGE_CODE[stage])], check=True, capture_output=True)
            env = dict(os.environ, DOTNET_ROLL_FORWARD="LatestMajor")
            r = subprocess.run([DOTNET, DEC, str(rdef)], capture_output=True, text=True, env=env, timeout=120)
            ok = r.returncode == 0 and "main(" in r.stdout
            out = OUT / (b.stem + ".hlsl")
            if ok:
                out.write_text(r.stdout, encoding="utf-8")
            rows.append({"blob": b.name, "stage": stage, "ok": ok,
                         "lines": r.stdout.count("\n"), "err": "" if ok else ((r.stdout.strip().splitlines() or ["<empty>"])[-1][:120])})
            print(f"[{name}] {b.name} {stage} ok={ok} lines={rows[-1]['lines']}", flush=True)
    Path("Evidence/hlsl_batch.json").write_text(json.dumps(rows, ensure_ascii=False, indent=1), encoding="utf-8")
    ok = sum(1 for r in rows if r["ok"])
    print(f"[decompile_batch] 成功 {ok}/{len(rows)}")


if __name__ == "__main__":
    main(sys.argv[1:] or ["BlockPaint", "Vegetation"])
