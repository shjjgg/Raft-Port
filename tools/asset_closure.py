#!/usr/bin/env python3
"""
资产闭包分析：给定入口资产（.unity / .prefab），沿 YAML 内 guid 引用做传递闭包，
输出按类型聚合的体积，用于 P3「core + level0/1」bundle 切分与体积预估。

用法:
  python3 asset_closure.py <Assets 目录> <入口文件相对路径> [<入口2> ...]
"""
import os
import re
import sys
from collections import defaultdict

GUID_RE = re.compile(r"guid:\s*([0-9a-fA-F]{32})")
META_GUID_RE = re.compile(r"^guid:\s*([0-9a-fA-F]{32})", re.MULTILINE)
SKIP_DIRS = {"Scripts", "Plugins"}


def build_index(root: str):
    guid2rel = {}
    for dirpath, dirs, files in os.walk(root):
        dirs[:] = [d for d in dirs if os.path.relpath(os.path.join(dirpath, d), root).split(os.sep)[0] not in SKIP_DIRS]
        for name in files:
            if not name.endswith(".meta"):
                continue
            meta = os.path.join(dirpath, name)
            asset = meta[:-5]
            if not os.path.exists(asset):
                continue
            with open(meta, "r", encoding="utf-8", errors="replace") as f:
                m = META_GUID_RE.search(f.read())
            if m:
                guid2rel.setdefault(m.group(1).lower(), os.path.relpath(asset, root))
    return guid2rel


def scan_guids(path: str):
    try:
        with open(path, "r", encoding="utf-8", errors="replace") as f:
            return set(g.lower() for g in GUID_RE.findall(f.read()))
    except OSError:
        return set()


def main() -> int:
    root = sys.argv[1]
    entries = sys.argv[2:]
    guid2rel = build_index(root)
    print(f"GUID 索引 {len(guid2rel)} 个")

    seen = set()
    queue = []
    for e in entries:
        p = os.path.join(root, e)
        seen.add(p)
        queue.append(p)

    while queue:
        cur = queue.pop()
        if os.path.splitext(cur)[1].lower() not in (".unity", ".prefab", ".mat", ".asset", ".controller", ".anim", ".overridecontroller"):
            continue
        for g in scan_guids(cur):
            rel = guid2rel.get(g)
            if rel is None:
                continue
            p = os.path.join(root, rel)
            if p not in seen and os.path.exists(p):
                seen.add(p)
                queue.append(p)

    by_type = defaultdict(lambda: [0, 0])
    total = 0
    for p in seen:
        sz = os.path.getsize(p)
        total += sz
        rel = os.path.relpath(p, root)
        top = rel.split(os.sep)[0]
        by_type[top][0] += 1
        by_type[top][1] += sz

    print(f"闭包文件数 {len(seen)}，原始体积 {total/1024/1024:.1f} MB")
    for t, (n, sz) in sorted(by_type.items(), key=lambda kv: -kv[1][1])[:20]:
        print(f"  {t:<14} {n:>6} 个  {sz/1024/1024:>8.1f} MB")

    with open("/tmp/closure_files.txt", "w", encoding="utf-8") as f:
        for p in sorted(seen):
            f.write(os.path.relpath(p, root) + "\n")
    print("文件清单: /tmp/closure_files.txt")
    return 0


if __name__ == "__main__":
    sys.exit(main())