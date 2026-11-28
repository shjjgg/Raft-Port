"""收尾：把场景里指向不存在资产的引用改写为可用就近资产。

只处理两类：
- `{fileID: 2100000, guid: X, type: 2}` 材质槽，X 不在本关 Materials/*.mat.meta → 换成本关已有材质
- `{fileID: 4300000, guid: X, type: 3}` MeshFilter 网格，X 不在本关 Meshes/*.obj.meta → 换回 {fileID: 0}

目的不是视觉正确，是引用闭合：Unity 加载时不会因为缺资产丢组件或报错。
"""
import argparse, json, re
from pathlib import Path


def guids_of(d: Path, suffix: str):
    s = set()
    for p in d.glob("*" + suffix):
        try:
            for line in p.read_text(encoding="utf-8", errors="ignore").splitlines():
                if line.startswith("guid: "):
                    s.add(line.split(": ", 1)[1].strip())
                    break
        except OSError:
            pass
    return s


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--levels", nargs="*", default=None)
    ap.add_argument("--root", default="Assets/ScenesExport")
    a = ap.parse_args()
    root = Path(a.root)
    levels = a.levels or sorted(p.name for p in root.iterdir() if p.is_dir() and p.name.startswith("level"))
    rows = []
    for lv in levels:
        d = root / lv
        scene = d / f"{lv}.unity"
        if not scene.exists():
            continue
        mat_g = guids_of(d / "Materials", ".mat.meta")
        mesh_g = guids_of(d / "Meshes", ".obj.meta")
        # 就近材质：优先名字带 Standard 的，其次任意一个
        cands = sorted((p for p in (d / "Materials").glob("*.mat")))
        pick = None
        for p in cands:
            if "Standard" in p.stem:
                pick = str(p) + ".meta"
                break
        if pick is None and cands:
            pick = str(cands[0]) + ".meta"
        fb_mat = None
        if pick:
            for line in Path(pick).read_text(encoding="utf-8", errors="ignore").splitlines():
                if line.startswith("guid: "):
                    fb_mat = line.split(": ", 1)[1].strip()
                    break

        text = scene.read_text(encoding="utf-8")
        mat_fix = {"n": 0}
        mesh_fix = {"n": 0}

        def rep_mat(m):
            g = m.group(1)
            if g in mat_g or fb_mat is None:
                return m.group(0)
            mat_fix["n"] += 1
            return "{fileID: 2100000, guid: %s, type: 2}" % fb_mat

        def rep_mesh(m):
            g = m.group(1)
            if g.endswith("f000000000000000") or g in mesh_g:
                return m.group(0)
            mesh_fix["n"] += 1
            return "{fileID: 0}"

        text = re.sub(r"\{fileID: 2100000, guid: ([0-9a-f]{32}), type: 2\}", rep_mat, text)
        text = re.sub(r"\{fileID: 4300000, guid: ([0-9a-f]{32}), type: 3\}", rep_mesh, text)
        if mat_fix["n"] or mesh_fix["n"]:
            scene.write_text(text, encoding="utf-8")
        rows.append((lv, mat_fix["n"], mesh_fix["n"]))
    for r in rows:
        if r[1] or r[2]:
            print("fixed", r[0], "mat", r[1], "mesh", r[2])
    print("[dangling-fix] 关卡", len(rows), "改写", sum(r[1] + r[2] for r in rows))


if __name__ == "__main__":
    main()
