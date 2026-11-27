#!/usr/bin/env python3
"""把 ilspycmd 输出的 C# 10 file-scoped namespace 改写为 block 形式。

为什么必须改：Unity 2022.3 的脚本编译器固定在 C# 9（LANG_VERSION），
`namespace X;` 会直接报 CS8773，2397 个脚本里有 676 个文件这样写。
Unity 编辑器本身不读 csc.rsp 的 -langversion（改不了引擎的语言版本），所以只能在源码侧机械改写。

改写是纯语法包装，不碰任何语义：`namespace A.B;` → `namespace A.B {` + 文件末尾补 `}`。
幂等：已经是 block 形式的文件不会被重复处理。
"""

import argparse
import re
import sys
from pathlib import Path

FILE_SCOPED = re.compile(r"^(?P<indent>[ \t]*)namespace\s+(?P<ns>[A-Za-z0-9_.]+)\s*;\s*$", re.M)


def convert(path: Path) -> bool:
    text = path.read_text(encoding="utf-8-sig")
    m = FILE_SCOPED.search(text)
    if not m:
        return False
    head = text[: m.start()]
    ns = m.group("ns")
    body = text[m.end():].lstrip("\n")
    new = f"{head}namespace {ns}\n{{\n{body.rstrip()}\n}}\n"
    path.write_text(new, encoding="utf-8")
    return True


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("root", nargs="?", default="Assets/Scripts")
    ap.add_argument("--check", action="store_true", help="只统计，不改")
    a = ap.parse_args()
    root = Path(a.root)
    files = sorted(root.rglob("*.cs"))
    hit = [p for p in files if FILE_SCOPED.search(p.read_text(encoding="utf-8-sig", errors="ignore"))]
    if a.check:
        print(f"[fix-ns] 待改写 {len(hit)} / 总 {len(files)}")
        return 0 if not hit else 1
    changed = sum(1 for p in hit if convert(p))
    print(f"[fix-ns] 改写 {changed} 个文件（总 {len(files)}）")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
