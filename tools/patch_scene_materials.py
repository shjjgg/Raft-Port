"""把导出材质回填进场景 YAML 的 MeshRenderer.m_Materials。

gen_scene_yaml 的通用 emitter 会把 m_Materials 的第一个 PPtr 漏在 key 前面一行，
这里先清掉这类孤立条目，再按 refs_intended.json 的 slot 顺序写正确的材质引用。
"""
import argparse, json, re
from pathlib import Path

ORPHAN = re.compile(r"^  - \{fileID: \d+, guid: [0-9a-f]{32}, type: \d+\}$")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--scene", default="Assets/ScenesExport/level2/level2.unity")
    ap.add_argument("--refs", default="Assets/ScenesExport/level2/refs_intended.json")
    ap.add_argument("--pptr-type", type=int, default=2)
    a = ap.parse_args()
    by_id = {}
    for r in json.loads(Path(a.refs).read_text(encoding="utf-8")):
        if r["type"] == "Material":
            by_id.setdefault(r["from"], []).append(r["to_guid"])
    lines = Path(a.scene).read_text(encoding="utf-8").splitlines()
    # 1) 清掉漏在 key 前的孤立条目
    cleaned, dropped = [], 0
    for idx, line in enumerate(lines):
        if ORPHAN.match(line) and idx + 1 < len(lines) and lines[idx + 1] == "  m_Materials:":
            dropped += 1
            continue
        cleaned.append(line)
    # 2) 按 refs 顺序回填
    out, i, n = [], 0, 0
    while i < len(cleaned):
        line = cleaned[i]
        out.append(line)
        m = re.match(r"--- !u!23 &(\d+)", line)
        cur = int(m.group(1)) if m else None
        if cur in by_id and line == "  m_Materials:":
            while i + 1 < len(cleaned) and cleaned[i + 1].lstrip().startswith("- "):
                i += 1
            for g in by_id[cur]:
                out.append("  - {fileID: 2100000, guid: %s, type: %d}" % (g, a.pptr_type))
            n += 1
        i += 1
    Path(a.scene).write_text("\n".join(out) + "\n", encoding="utf-8")
    print("[materials] orphan_dropped=%d patched=%d" % (dropped, n))


if __name__ == "__main__":
    main()
