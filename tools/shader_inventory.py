"""全量 shader 清单：shader 名存在 m_ParsedForm.m_Name（顶层 m_Name 恒为空），这个必须记住。"""
import json, sys
from pathlib import Path
import UnityPy

BUILTIN_PREFIX = ("Standard", "Unlit/", "Legacy Shaders/", "Sprites/", "UI/", "TextMeshPro/",
                  "Particles/", "Skybox/", "Hidden/", "Mobile/", "Nature/", "FX/", "Legacy/",
                  "VertexLit", "Tantamount/", "Bognesc/", "UltimateWater/Internal")


def main():
    data = Path("Game/Raft_Data")
    names = {}
    for p in sorted(data.iterdir()):
        if p.suffix in (".resS", ".meta") or p.name.endswith(".resS"):
            continue
        if p.is_dir():
            continue
        try:
            env = UnityPy.load(str(p))
        except Exception:
            continue
        for f in env.files.values():
            if not hasattr(f, "objects"):
                continue
            for pid in f.objects.keys():
                o = f.objects[pid]
                if o.type.name != "Shader":
                    continue
                try:
                    pf = o.read_typetree().get("m_ParsedForm", {})
                except Exception:
                    continue
                n = pf.get("m_Name") or "<unnamed>"
                names.setdefault(n, {"name": n, "props": len(pf.get("m_PropInfo", {}).get("m_Props", [])),
                                     "file": p.name, "path_id": pid})
    out = sorted(names.values(), key=lambda x: x["name"])
    custom = [x for x in out if not x["name"].startswith(BUILTIN_PREFIX)]
    Path("Inventory").mkdir(exist_ok=True)
    Path("Inventory/shader_inventory.json").write_text(json.dumps({"all": out, "custom": custom}, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"[shader_inventory] 全部 {len(out)} 个（同名去重），自定义 {len(custom)} 个")
    for x in custom[:14]:
        print(f"   {x['name']:48s} props={x['props']}")


if __name__ == "__main__":
    sys.exit(main())
