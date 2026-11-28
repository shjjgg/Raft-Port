"""按 shader 名字批量反编译 DXBC 到 HLSL（pass/pass-stage 严格按序列顺序对齐）。

与 decompile_batch.py 的差别：
1. 读 Evidence/Shaders/bin/<safe>.p0.<k>.dxbc（全量 16889 个 blob 都在这里）；
2. 不再默认用 passes[0] 的 stage 元数据，而是按 blob 序列的 F→V 跳变划分 pass，
   每个 blob 用它所属 pass 的 stage 元数据合成 RDEF（cbuffer 布局才对得上）；
3. 支持断点续跑（已存在的 .hlsl 跳过）。

用法：python3 tools/decompile_all.py Skin_AmplifyDissolve SailPaint ...
      python3 tools/decompile_all.py --all
"""
import json, os, sys, subprocess, time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import decompile_batch as db

ROOT = Path(__file__).resolve().parent.parent
DATA_META = ROOT.parent / "Raft/Evidence/Shaders"
BIN = DATA_META / "bin"
OUT = ROOT / "Evidence/HLSL_all"
ROWS = ROOT / "Evidence/hlsl_all.json"
OUT.mkdir(parents=True, exist_ok=True)


def meta_for(safe):
    for p in DATA_META.glob("*.json"):
        if p.stem == safe:
            try:
                return json.loads(p.read_text(encoding="utf-8"))
            except Exception:
                return None
    return None


def plan_passes(files):
    """返回 [(file, stage, pass_idx)]；F→V 跳变即换 pass。"""
    out, cur_pass, prev = [], 0, None
    for f in files:
        st = db.stage_of(f)
        if prev == "Fragment" and st == "Vertex":
            cur_pass += 1
        out.append((f, st, cur_pass))
        prev = st
    return out


def decompile(safe, limit_passes=None):
    meta_path = None
    for p in DATA_META.glob("*.json"):
        if p.stem == safe:
            meta_path = p
            break
    if meta_path is None:
        print(f"[skip] no meta for {safe}")
        return []
    meta = json.loads(meta_path.read_text(encoding="utf-8"))
    passes = [pa for s in meta["subshaders"] for pa in s["passes"]]
    files = sorted(BIN.glob(f"{safe}.p*.dxbc"),
                   key=lambda p: (int(p.stem.split(".")[1][1:]), int(p.stem.split(".")[-1]))
                   if p.stem.split(".")[1].startswith("p") else (0, 0))
    if not files:
        print(f"[skip] no blobs for {safe}")
        return []
    rows = []
    for f, st, pi in plan_passes(files):
        if limit_passes is not None and pi >= limit_passes:
            continue
        out = OUT / (f.stem + f".{st}.hlsl")
        if out.exists() and out.stat().st_size > 0:
            rows.append({"blob": f.name, "pass": pi, "stage": st, "ok": True, "cached": True})
            continue
        stage_meta = (passes[min(pi, len(passes) - 1)].get("stages") or {}).get(st)
        if not stage_meta:
            rows.append({"blob": f.name, "pass": pi, "stage": st, "ok": False, "why": "no stage meta"})
            continue
        tmpm = Path("/tmp") / f"{f.stem}.addmeta.json"
        tmpm.write_text(json.dumps(stage_meta), encoding="utf-8")
        rdef = Path("/tmp") / f"{f.stem}.rdef.dxbc"
        subprocess.run([sys.executable, str(ROOT / "tools/rdef_synth.py"), str(tmpm), str(f), str(rdef),
                        str(db.STAGE_CODE[st])], check=True, capture_output=True)
        env = dict(os.environ, DOTNET_ROLL_FORWARD="LatestMajor")
        r = subprocess.run([db.DOTNET, db.DEC, str(rdef)], capture_output=True, text=True, env=env, timeout=180)
        ok = r.returncode == 0 and "main(" in r.stdout
        if ok:
            out.write_text(r.stdout, encoding="utf-8")
        tail = (r.stdout.strip().splitlines() or ["<empty>"])[-1][:140]
        rows.append({"blob": f.name, "pass": pi, "stage": st, "ok": ok, "lines": r.stdout.count("\n"),
                     "err": "" if ok else tail})
        print(f"[{safe}] p{pi} {f.stem} {st} ok={ok}", flush=True)
    return rows


def main(argv):
    if argv[:1] == ["--all"]:
        names = sorted({p.stem for p in DATA_META.glob("*.json")})
    else:
        names = argv
    summary = json.loads(ROWS.read_text(encoding="utf-8")) if ROWS.exists() else {}
    t0 = time.time()
    for n in names:
        print(f"[all] {n} start", flush=True)
        rows = decompile(n)
        summary[n] = {"rows": len(rows), "ok": sum(1 for r in rows if r["ok"]),
                      "fail": sum(1 for r in rows if not r["ok"])}
        ROWS.write_text(json.dumps(summary, ensure_ascii=False, indent=1), encoding="utf-8")
        print(f"[all] {n} -> {summary[n]} 累计 {time.time()-t0:.0f}s", flush=True)


if __name__ == "__main__":
    main(sys.argv[1:])
