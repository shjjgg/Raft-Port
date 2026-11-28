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
    by, mesh = {}, {}
    for r in json.loads(Path(a.refs).read_text(encoding="utf-8")):
        if r["type"] == "Material":
            by.setdefault(r["from"], []).append(r["to_guid"])
        elif r["type"] == "Mesh":
            mesh[r["from"]] = r["to_guid"]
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

    # MeshFilter 的 m_Mesh：不补就是 {fileID: 0}，运行时整个场景没有网格
    def fix_mesh(m):
        oid = int(m.group(1))
        if oid not in mesh:
            return m.group(0)
        body = re.sub(r"(?m)^  m_Mesh: \{fileID: \d+\}$",
                      "  m_Mesh: {fileID: 4300000, guid: %s, type: 3}" % mesh[oid], m.group(2), count=1)
        return "--- !u!33 &%d%s" % (oid, body)

    mpat = re.compile(r"--- !u!33 &(\d+)(.*?)(?=\n--- !u!|\Z)", re.S)
    new, n2 = mpat.subn(fix_mesh, new)
    Path(a.scene).write_text(new, encoding="utf-8")
    print("[materials] mat_blocks=%d mat_refs=%d mesh_blocks=%d mesh_refs=%d"
          % (n, len(by), n2, len(mesh)))


if __name__ == "__main__":
    main()
