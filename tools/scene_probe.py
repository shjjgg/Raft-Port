"""场景体量探测：逐个 level 文件统计对象类型与外部依赖闭包规模。

用途：决定"先闭哪个场景"。判据不是文件大小，而是**闭包里 Mesh/Material/Texture 的数量** ——
这些才要落到 Assets/ 里成为真实资产；GameObject/Transform 只是 YAML 行。
"""

import argparse, collections, json, os, sys
from pathlib import Path

import UnityPy


def probe(path):
    env = UnityPy.load(path)
    counts = collections.Counter()
    externals = []
    for f in env.files.values():
        for e in getattr(f, "externals", []) or []:
            externals.append(str(e))
    for o in env.objects:
        counts[o.type.name] += 1
    return counts, externals


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default="Game/Raft_Data")
    ap.add_argument("--out", default="Inventory/scene_probe.json")
    ap.add_argument("--levels", default="")
    a = ap.parse_args()
    data = Path(a.data)
    if a.levels:
        files = [data / l.strip() for l in a.levels.split(",") if l.strip()]
    else:
        files = sorted([p for p in data.iterdir() if p.name.startswith("level") and p.suffix == ""],
                       key=lambda p: int("".join(c for c in p.name if c.isdigit()) or 0))
    rows = []
    for p in files:
        if not p.exists():
            continue
        counts, externals = probe(str(p))
        row = {"level": p.name, "size_mb": round(p.stat().st_size / 1e6, 1),
               "objects": sum(counts.values()),
               "mesh": counts.get("Mesh", 0), "material": counts.get("Material", 0),
               "texture": counts.get("Texture2D", 0), "go": counts.get("GameObject", 0),
               "mb": counts.get("MonoBehaviour", 0), "externals": len(externals),
               "types": dict(counts.most_common(12))}
        rows.append(row)
        print("%-8s %6.1fMB obj=%-6d mesh=%-4d mat=%-4d tex=%-4d go=%-5d ext=%d" % (
            row["level"], row["size_mb"], row["objects"], row["mesh"], row["material"],
            row["texture"], row["go"], row["externals"]), flush=True)
    out = Path(a.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(rows, ensure_ascii=False, indent=2), encoding="utf-8")
    print("[scene_probe] ->", out)


if __name__ == "__main__":
    sys.exit(main())
