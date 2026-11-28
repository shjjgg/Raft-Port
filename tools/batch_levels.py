"""批量导出全部 level 的场景资产（closure → obj/png/json → 场景 YAML → 材质 → 回填）。

用法：python3 tools/batch_levels.py [level0 level3 ...]  不给参数则跑 level0..level39。
每个 level 的产物落 Assets/ScenesExport/<level>/，进度写 logs/batch_levels.json。
"""
import json, os, shutil, subprocess, sys, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = "../Raft/Game/Raft_Data"
OUT = ROOT / "Assets/ScenesExport"  # 工具的 --out 都是父目录，内部再拼 <level>
LOGS = ROOT / "logs"
LOGS.mkdir(exist_ok=True)


def run(args, log):
    t0 = time.time()
    with open(log, "a", encoding="utf-8") as f:
        f.write("\n$ " + " ".join(str(a) for a in args) + "\n")
        r = subprocess.run(args, cwd=ROOT, stdout=f, stderr=subprocess.STDOUT, text=True)
    return r.returncode, round(time.time() - t0, 1)


def one(level):
    d = OUT / level
    d.mkdir(parents=True, exist_ok=True)
    log = LOGS / f"{level}.log"
    steps = {}
    code, sec = run([sys.executable, "tools/scene_closure.py", "--data", DATA, "--level", level], log)
    steps["closure"] = {"code": code, "s": sec}
    if code:
        return steps
    code, sec = run([sys.executable, "tools/export_closure.py", "--data", DATA, "--level", level, "--out", str(OUT)], log)
    steps["export"] = {"code": code, "s": sec}
    if code:
        return steps
    code, sec = run([sys.executable, "tools/gen_scene_yaml.py", "--data", DATA, "--level", level,
                     "--out", str(OUT), "--name", level, "--pptr-type", "3",
                     "--typetree-dir", "../Raft/Game/Raft_Data/Managed",
                     "--scripts", "Assets/Scripts/Assembly-CSharp"], log)
    steps["yaml"] = {"code": code, "s": sec}
    # 生成器把场景写进 <out>/<level>/，搬到 <out>/
    nested = d / level
    if nested.is_dir():
        for f in ("refs_intended.json", "scene_summary.json"):
            if (nested / f).exists():
                shutil.copy2(nested / f, d / f)
        if (nested / level).exists():
            shutil.copy2(nested / level, d / f"{level}.unity")
        shutil.rmtree(nested, ignore_errors=True)
    code, sec = run([sys.executable, "tools/gen_materials.py", "--dir", str(d)], log)
    steps["materials"] = {"code": code, "s": sec}
    code, sec = run([sys.executable, "tools/patch_scene_materials.py",
                     "--scene", str(d / f"{level}.unity"), "--refs", str(d / "refs_intended.json")], log)
    steps["patch"] = {"code": code, "s": sec}
    return steps


def main():
    levels = sys.argv[1:] or [f"level{i}" for i in range(40)]
    summary = {}
    sp = LOGS / "batch_levels.json"
    if sp.exists():
        summary = json.loads(sp.read_text(encoding="utf-8"))
    for lv in levels:
        print(f"[batch] {lv} start", flush=True)
        summary[lv] = one(lv)
        summary[lv]["done"] = all(v.get("code") == 0 for v in summary[lv].values())
        sp.write_text(json.dumps(summary, ensure_ascii=False, indent=1), encoding="utf-8")
        print(f"[batch] {lv} -> {summary[lv]}", flush=True)
    ok = sum(1 for v in summary.values() if v.get("done"))
    print(f"[batch] 完成 {ok}/{len(summary)}", flush=True)


if __name__ == "__main__":
    main()
