#!/usr/bin/env python3
"""
P3 资产清单 / 断连检查（离线，不依赖 Unity）。

用法:
  python3 asset_inventory.py <ExportedProject/Assets 目录> [--out inventory.csv]

做两件事:
1. 扫描所有 .meta，建立 GUID -> 相对路径 / 类型 索引；
2. 扫描 .mat / .scene / .prefab / .asset / .anim / .controller YAML 中的 guid: 引用，
   输出「被引用但索引里找不到」的断连 GUID（AssetRipper 导出后最常见的问题）。

类型取自文件所在目录（与 AssetRipper 导出约定一致），GUID 索引同时覆盖 .shader。
"""
import csv
import os
import re
import sys
from collections import defaultdict

GUID_RE = re.compile(r"guid:\s*([0-9a-fA-F]{32})")
META_GUID_RE = re.compile(r"^guid:\s*([0-9a-fA-F]{32})", re.MULTILINE)

ASSET_EXTS = {
    ".mat", ".scene", ".prefab", ".asset", ".anim", ".controller",
    ".overrideController", ".avatar", ".terrainlayer", ".navmeshdata",
}


def asset_type_from_dir(rel: str) -> str:
    top = rel.split(os.sep)[0]
    return top.rstrip("s") if len(top) > 3 else top


def main() -> int:
    root = sys.argv[1] if len(sys.argv) > 1 else "/home/user/arproj/ExportedProject/Assets"
    out_csv = None
    if "--out" in sys.argv:
        out_csv = sys.argv[sys.argv.index("--out") + 1]

    guid_index: dict[str, tuple[str, str]] = {}
    ext_count: dict[str, int] = defaultdict(int)
    scan_files: list[str] = []

    for dirpath, _dirs, files in os.walk(root):
        for name in files:
            path = os.path.join(dirpath, name)
            rel = os.path.relpath(path, root)
            ext = os.path.splitext(name)[1].lower()
            if name.endswith(".meta"):
                meta_path = path
                asset_path = path[:-5]
                if not os.path.exists(asset_path):
                    continue
                with open(meta_path, "r", encoding="utf-8", errors="replace") as f:
                    m = META_GUID_RE.search(f.read())
                if m:
                    guid_index[m.group(1).lower()] = (
                        os.path.relpath(asset_path, root),
                        asset_type_from_dir(rel),
                    )
            elif ext in ASSET_EXTS:
                scan_files.append(path)
            ext_count[ext] += 1

    # 扫描引用
    missing: dict[str, list[str]] = defaultdict(list)
    total_refs = 0
    for path in scan_files:
        try:
            with open(path, "r", encoding="utf-8", errors="replace") as f:
                text = f.read()
        except OSError:
            continue
        rel = os.path.relpath(path, root)
        for g in GUID_RE.findall(text):
            total_refs += 1
            g = g.lower()
            if g not in guid_index:
                missing[g].append(rel)

    print(f"扫描根目录: {root}")
    print(f"GUID 索引: {len(guid_index)} 个")
    print(f"待扫描 YAML: {len(scan_files)} 个, 引用条目 {total_refs} 条")
    print(f"断连 GUID: {len(missing)} 个")

    rows = []
    for guid, refs in sorted(missing.items(), key=lambda kv: -len(kv[1])):
        for r in sorted(set(refs)):
            rows.append((guid, r, len(set(refs))))

    if out_csv:
        with open(out_csv, "w", newline="", encoding="utf-8") as f:
            w = csv.writer(f)
            w.writerow(["missing_guid", "referenced_by", "ref_file_count"])
            w.writerows(rows)
        print(f"明细已写入: {out_csv}")

    # 断连最多的前 20 个被谁引用
    for guid, refs in list(sorted(missing.items(), key=lambda kv: -len(kv[1])))[:20]:
        print(f"  {guid}  <- {sorted(set(refs))[:3]}")

    return 0


if __name__ == "__main__":
    sys.exit(main())
