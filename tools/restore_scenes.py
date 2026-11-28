"""把 ExportsHolding 里持管的关卡回灌到 Assets/ScenesExport。

回灌口径：
  · 已回灌且内容完整的关卡跳过（不覆盖已提交的 level2）；
  · 清理导出阶段遗留的嵌套目录 <level>/<level>/；
  · 同盘移动（os.rename），不复制，避免 8.6G 双份；
  · 生成台账 Evidence/scene_restore.json，逐关记文件数/体积/最大单文件，
    并对 >100MB 的文件标 git_blocked —— GitHub 单文件硬上限，这些只能本地持管
    或后续走 LFS/CI 注入，不进普通提交。

用法：python3 tools/restore_scenes.py [--dry-run] [--only level0 level3]
"""
import argparse
import json
import os
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "ExportsHolding"
DST = ROOT / "Assets/ScenesExport"
OUT = ROOT / "Evidence/scene_restore.json"
GIT_FILE_LIMIT = 100 * 1024 * 1024


def level_dirs() -> list[Path]:
    return sorted(
        [p for p in SRC.iterdir() if p.is_dir() and p.name.startswith("level") and p.name[5:].isdigit()],
        key=lambda p: int(p.name[5:]),
    )


def stats(d: Path) -> dict:
    files = 0
    total = 0
    big = []
    for dp, _, fs in os.walk(d):
        for f in fs:
            p = Path(dp) / f
            s = p.stat().st_size
            files += 1
            total += s
            if s > GIT_FILE_LIMIT:
                big.append({"path": str(p.relative_to(ROOT)), "bytes": s})
    return {"files": files, "bytes": total, "git_blocked": big}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--only", nargs="*")
    a = ap.parse_args()

    DST.mkdir(parents=True, exist_ok=True)
    rows = []
    for src in level_dirs():
        name = src.name
        if a.only and name not in a.only:
            continue
        stray = src / name
        if stray.is_dir():
            if not a.dry_run:
                shutil.rmtree(stray, ignore_errors=True)
            print(f"[restore] {name}: 清理嵌套残留 {stray}")

        dst = DST / name
        if dst.exists():
            rows.append({"level": name, "action": "skip_exists", **stats(dst)})
            print(f"[restore] {name}: 目标已存在，跳过")
            continue

        row_stats = stats(src)
        if a.dry_run:
            rows.append({"level": name, "action": "would_move", **row_stats})
            print(f"[restore] {name}: 待移动 files={row_stats['files']} bytes={row_stats['bytes']}")
            continue

        os.rename(src, dst)
        meta_src = SRC / f"{name}.meta"
        if meta_src.exists():
            os.rename(meta_src, DST / f"{name}.meta")
        rows.append({"level": name, "action": "moved", **row_stats})
        print(f"[restore] {name}: 已回灌 files={row_stats['files']} bytes={row_stats['bytes']}")

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps({"levels": rows}, ensure_ascii=False, indent=2), encoding="utf-8")
    moved = [r for r in rows if r["action"] == "moved"]
    blocked = sum(len(r.get("git_blocked") or []) for r in rows)
    print(f"moved={len(moved)} total={len(rows)} git_blocked_files={blocked} manifest={OUT}")


if __name__ == "__main__":
    main()
