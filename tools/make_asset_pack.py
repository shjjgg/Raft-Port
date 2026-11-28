"""把不入库的场景二进制（png/obj）与 3 个超大 .unity 打成分卷资产包，供 CI 注入。

规则：
  · 只收 .gitignore 明确排除的文件（png/obj 本体 + level29/30/34 的 .unity），
    以 .gitignore 为准源，避免"库里有、包里也有"的口径漂移；
  · 用 tar 流 + split 分卷，单卷默认 1.9GB —— GitHub Release 单文件上限 2GB；
  · 输出 AssetPack/ + manifest（逐卷 sha256、字节数、包含文件数）。

CI 侧：下载全部分卷 → cat 合并 → tar -x 到仓库根，就补齐了二进制。

用法：python3 tools/make_asset_pack.py [--vol-size 1900M] [--dry-run]
"""
import argparse
import hashlib
import json
import os
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "AssetPack"
MANIFEST = ROOT / "Evidence/asset_pack.json"

# 与 .gitignore 保持一致的口径
EXCLUDE_DIRS = ("Textures", "Meshes")
EXCLUDE_EXT = (".png", ".obj")
BIG_SCENES = ["Assets/ScenesExport/level29/level29.unity",
              "Assets/ScenesExport/level30/level30.unity",
              "Assets/ScenesExport/level34/level34.unity"]


def collect(levels=None, big=True) -> list[str]:
    files = []
    scenes = ROOT / "Assets/ScenesExport"
    want = set(levels) if levels else None
    for level in sorted(scenes.iterdir()):
        if not level.is_dir():
            continue
        if want is not None and level.name not in want:
            continue
        for dirpath, _, fs in os.walk(level):
            for f in fs:
                p = Path(dirpath) / f
                if p.suffix.lower() in EXCLUDE_EXT:
                    files.append(str(p.relative_to(ROOT)))
    if big:
        for s in BIG_SCENES:
            if (ROOT / s).exists():
                files.append(s)
    return sorted(files)


def sha256(p: Path) -> str:
    h = hashlib.sha256()
    with p.open("rb") as f:
        for c in iter(lambda: f.read(1 << 20), b""):
            h.update(c)
    return h.hexdigest()


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--vol-size", default="1900M")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()

    files = collect()
    total = sum((ROOT / f).stat().st_size for f in files)
    print(f"files={len(files)} bytes={total} ({total / 1e9:.2f} GB)")
    if a.dry_run:
        print("\n".join(files[:10]))
        return

    OUT.mkdir(exist_ok=True)
    for old in OUT.glob("scenes-pack-*.tar.*"):
        old.unlink()

    listfile = OUT / "filelist.txt"
    listfile.write_text("\n".join(files) + "\n", encoding="utf-8")

    base = OUT / "scenes-pack.tar"
    # -T 用绝对相对混一不行，tar 用 -C ROOT 相对路径
    r = subprocess.run(["tar", "-cf", str(base), "-C", str(ROOT), "-T", str(listfile)],
                       check=True)
    size = base.stat().st_size
    print(f"tar bytes={size} ({size / 1e9:.2f} GB)")

    subprocess.run(["split", "-b", a.vol_size, "-d", "-a", "2", str(base), str(OUT / "scenes-pack.tar.part")],
                   check=True)
    base.unlink()
    listfile.unlink()

    vols = []
    for p in sorted(OUT.glob("scenes-pack.tar.part*")):
        vols.append({"name": p.name, "bytes": p.stat().st_size, "sha256": sha256(p)})
        print(f"  {p.name} {p.stat().st_size / 1e9:.2f} GB")

    MANIFEST.write_text(json.dumps({
        "note": "png/obj 本体与 level29/30/34 大场景；CI 下载分卷 cat 合并后 tar -x 到仓库根",
        "files": len(files), "raw_bytes": size, "volumes": vols,
        "restore_hint": "cat AssetPack/scenes-pack.tar.part* | tar -xf - -C .",
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"manifest={MANIFEST}")


if __name__ == "__main__":
    main()
