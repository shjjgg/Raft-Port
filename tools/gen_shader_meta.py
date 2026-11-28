"""给 Assets/Shaders/Port 下缺 .meta 的 shader 生成 meta（guid 规则与 gen_materials.py 一致）。

guid = md5("raft:shader:" + 原始 shader 名)。Port 里文件名安全化后的 stem 与原始名一一对应，
调用方用 --key 指定原始名（带斜杠的名字必须显式给，不能拿 stem 顶替，否则材质引用对不上）。

用法：python3 tools/gen_shader_meta.py                    # 全部缺 meta，key 取文件名
      python3 tools/gen_shader_meta.py --map name.json    # {文件名stem: 原始shader名}
      python3 tools/gen_shader_meta.py --only Grass DrinkingGlass
"""
import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PORT = ROOT / "Assets/Shaders/Port"

META_TMPL = """fileFormatVersion: 2
guid: {guid}
ShaderImporter:
  externalObjects: {{}}
  defaultTextures: []
  nonModifiableTextures: []
  preprocessorOverride: 0
  userData: 
  assetBundleName: 
  assetBundleVariant: 
"""


def guid_of(name: str) -> str:
    return hashlib.md5(("raft:shader:" + name).encode()).hexdigest()


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--map", help="JSON：{文件stem: 原始shader名}")
    ap.add_argument("--only", nargs="*", help="只处理这些 stem")
    ap.add_argument("--force", action="store_true", help="已有 meta 也重写")
    a = ap.parse_args()

    name_map = json.loads(Path(a.map).read_text(encoding="utf-8")) if a.map else {}
    written = skipped = 0
    for sh in sorted(PORT.glob("*.shader")):
        stem = sh.stem
        if a.only and stem not in a.only:
            continue
        meta = sh.with_suffix(".shader.meta")
        if meta.exists() and not a.force:
            skipped += 1
            continue
        key = name_map.get(stem, stem)
        meta.write_text(META_TMPL.format(guid=guid_of(key)), encoding="utf-8")
        written += 1
        print(f"[meta] {stem} key={key} guid={guid_of(key)}")
    print(f"written={written} skipped={skipped}")


if __name__ == "__main__":
    main()
