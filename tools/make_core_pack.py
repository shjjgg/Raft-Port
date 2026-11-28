"""core 资产包：只打 level0/1/2 用到的 png/obj（几 MB）。

用途：CI 验证启动链路时不要注入 8.56G 全量资产。全量注入会让 Unity 导入
12175 个资产，实测在 GitHub runner 上会挂死（构建 28 分钟无结论、cancel 无响应）。

用法：python3 tools/make_core_pack.py [--levels level0 level1 level2]
"""
import argparse, hashlib, json, subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "AssetPack"
MANIFEST = ROOT / "Evidence/core_pack.json"
EXT = (".png", ".obj")


def collect(levels):
    files = []
    for lv in levels:
        d = ROOT / "Assets/ScenesExport" / lv
        if not d.is_dir():
            continue
        for p in d.rglob("*"):
            if p.is_file() and p.suffix.lower() in EXT:
                files.append(str(p.relative_to(ROOT)))
                # meta 必须跟本体同包同入：仓库里不再跟踪它们，
                # 否则 CI 只注入部分资产时，其余关卡的 meta 会变成"找不到本体"的孤儿，
                # Unity 会逐个重扫 → 导入线程挂死。
                mp = str(p.relative_to(ROOT)) + ".meta"
                if (ROOT / mp).exists():
                    files.append(mp)
    return sorted(files)


def sha256(p):
    h = hashlib.sha256()
    with p.open("rb") as f:
        for c in iter(lambda: f.read(1 << 20), b""):
            h.update(c)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--levels", nargs="*", default=["level0", "level1", "level2"])
    a = ap.parse_args()
    files = collect(a.levels)
    total = sum((ROOT / f).stat().st_size for f in files)
    print(f"files={len(files)} bytes={total} ({total / 1e6:.1f} MB)")
    if not files:
        return
    OUT.mkdir(exist_ok=True)
    tarball = OUT / "core-pack.tar"
    if tarball.exists():
        tarball.unlink()
    listfile = OUT / "core-filelist.txt"
    listfile.write_text("\n".join(files) + "\n", encoding="utf-8")
    subprocess.run(["tar", "-cf", str(tarball), "-C", str(ROOT), "-T", str(listfile)], check=True)
    listfile.unlink()
    size = tarball.stat().st_size
    MANIFEST.write_text(json.dumps({
        "note": "core 场景集（level0/1/2）的 png/obj，用于验证启动链路",
        "levels": a.levels, "files": len(files), "bytes": size,
        "sha256": sha256(tarball), "name": tarball.name,
    }, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[core-pack] {tarball} {size / 1e6:.1f} MB -> {MANIFEST}")


if __name__ == "__main__":
    main()
