"""场景依赖闭包统计：一个 level 真正需要哪些外部对象。

为什么必须先算闭包：场景文件里没有 Mesh/Material/Texture（实测 level0..level24 全是 0），
它们都在 sharedassets / resources 里。出包前必须知道"这个场景要拖多少资产进来"，
否则所谓"先闭一个场景"就是空话。
"""

import argparse, collections, json, sys
from pathlib import Path

import UnityPy


def walk_pptrs(node, out):
    if isinstance(node, dict):
        if "m_PathID" in node and "m_FileID" in node:
            fid, pid = node.get("m_FileID", 0), node.get("m_PathID", 0)
            if pid:
                out.append((fid, pid))
            return
        for v in node.values():
            walk_pptrs(v, out)
    elif isinstance(node, list):
        for v in node:
            walk_pptrs(v, out)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default="Game/Raft_Data")
    ap.add_argument("--level", default="level2")
    ap.add_argument("--out", default="")
    a = ap.parse_args()
    data = Path(a.data)
    base = data / a.level
    env0 = UnityPy.load(str(base))
    externals = []
    for f in env0.files.values():
        externals = [str(e) for e in getattr(f, "externals", []) or []]
    paths = [str(base)]
    for e in externals:
        name = e.strip("<>").replace("FileIdentifier(", "").replace(")", "")
        p = data / name
        if p.exists():
            paths.append(str(p))
    env = UnityPy.load(*paths)

    # 场景自身对象：定位 base 文件
    base_file = None
    for k, f in env.files.items():
        if Path(k).name == a.level:
            base_file = f
            break
    objs = base_file.objects
    own = {pid: objs[pid] for pid in (objs.keys() if hasattr(objs, "keys") else range(len(objs)))}

    counts = collections.Counter()
    seen = set()
    queue = list(own.values())
    depth = collections.Counter()
    while queue:
        o = queue.pop()
        if o.path_id in seen and o.asset_file is base_file:
            pass
        try:
            tree = o.read_typetree()
        except Exception:
            counts[o.type.name + "(unreadable)"] += 1
            continue
        refs = []
        walk_pptrs(tree, refs)
        for fid, pid in refs:
            try:
                tgt = list(env.files.values())[fid].objects[pid]
            except Exception:
                counts["missing"] += 1
                continue
            key = (list(env.files.keys())[fid], pid)
            if key in seen:
                continue
            seen.add(key)
            counts[tgt.type.name] += 1
            if tgt.type.name in ("GameObject", "Transform", "RectTransform", "MonoBehaviour"):
                queue.append(tgt)

    out = {"level": a.level, "externals": externals, "closure": dict(counts.most_common())}
    print(f"[closure] {a.level}: externals={len(externals)} 闭包对象 {sum(v for k, v in counts.items() if k != 'missing')}")
    for k, v in counts.most_common(14):
        print(f"   {k:24s} {v}")
    if a.out:
        Path(a.out).parent.mkdir(parents=True, exist_ok=True)
        Path(a.out).write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
        print("[closure] ->", a.out)


if __name__ == "__main__":
    sys.exit(main())
