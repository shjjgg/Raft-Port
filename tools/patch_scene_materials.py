"""把导出材质回填进场景 YAML 的 MeshRenderer.m_Materials（按 refs_intended 的槽序）。"""
import argparse, json, re
from pathlib import Path

ITEM = r"  - \{fileID: \d+(?:, guid: [0-9a-f]{32}, type: \d+)?\}\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--scene", default="Assets/ScenesExport/level2/level2.unity")
    ap.add_argument("--refs", default="Assets/ScenesExport/level2/refs_intended.json")
    ap.add_argument("--pptr-type", type=int, default=2)
    a = ap.parse_args()
    by = {}
    for r in json.loads(Path(a.refs).read_text(encoding="utf-8")):
        if r["type"] == "Material":
            by.setdefault(r["from"], []).append(r["to_guid"])
    text = Path(a.scene).read_text(encoding="utf-8")

    def fix(m):
        oid, body = int(m.group(1)), m.group(2)
        if oid not in by:
            return m.group(0)
        items = "".join("  - {fileID: 2100000, guid: %s, type: %d}\n" % (g, a.pptr_type) for g in by[oid])
        body = re.sub(r"(?m)^" + ITEM + r"(?=  m_Materials:)", "", body, count=1)
        body = re.sub(r"(?m)^  m_Materials:\n(?:" + ITEM + r")*", "  m_Materials:\n" + items, body, count=1)
        return "--- !u!23 &%d%s" % (oid, body)

    pat = re.compile(r"--- !u!23 &(\d+)(.*?)(?=\n--- !u!|\Z)", re.S)
    new, n = pat.subn(fix, text)
    Path(a.scene).write_text(new, encoding="utf-8")
    print("[materials] blocks=%d refs=%d" % (n, len(by)))


if __name__ == "__main__":
    main()
