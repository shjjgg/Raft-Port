"""从 Inventory/materials.json 生成 RenderAudit 的 manifest。

规则（重要）：只填**仓库里真实存在的**参数值。任何一个必需参数缺失，就把该用例标成
`complete=false` 并在 `missing` 里写明缺哪个——采集端会直接跳过它，绝不拿默认值顶上。
这样做的原因：审计一旦用了默认值，像素比对就退化成"两个都错的实现互相比烂"。

用法：python3 make_audit_manifest.py --shader Grass --out ../Audit/render_audit_manifest.json
"""

import argparse
import json
import os

GRASS_SHADER_PATHID = 854   # resources.assets 里的 Grass（Evidence/Shaders/Grass.json）

# $Globals 的行语义（已由 Shader.json 的 offset 证实）
SLOT = {"_LightColor0": 2, "_TextureSample0_ST": 5, "_Tint": 6, "_Cutoff": 7}


def rows_from_pairs(pairs, n=8):
    rows = [[0.0, 0.0, 0.0, 0.0] for _ in range(n)]
    for name, vec in pairs.items():
        r = SLOT.get(name)
        if r is None:
            continue
        for i in range(min(4, len(vec))):
            rows[r][i] = float(vec[i])
    return rows


def build(shader_name, shader_pathid, materials_path, texenv_path=None):
    ms = json.load(open(materials_path, encoding="utf-8"))["materials"]
    texenv = {}
    if texenv_path and os.path.exists(texenv_path):
        texenv = json.load(open(texenv_path, encoding="utf-8"))
    picked = [m for m in ms if isinstance(m.get("shader"), list) and m["shader"][1] == shader_pathid]

    cases = []
    for m in picked:
        pairs = {}
        missing = []

        tint = (m.get("colors") or {}).get("_Tint")
        if tint is None:
            missing.append("_Tint")
        else:
            pairs["_Tint"] = tint

        cutoff = (m.get("floats") or {}).get("_Cutoff")
        if cutoff is None:
            missing.append("_Cutoff")
        else:
            pairs["_Cutoff"] = [cutoff, 0, 0, 0]

        # _TextureSample0_ST 来自 m_TexEnvs 的 scale/offset，已由 _tools 单独补采到 material_texenv.json
        te = (texenv.get(str(m["pathID"])) or {}).get("_TextureSample0")
        if te is None:
            missing.append("_TextureSample0_ST")
        else:
            pairs["_TextureSample0_ST"] = [te["scale"][0], te["scale"][1], te["offset"][0], te["offset"][1]]

        # _LightColor0 是引擎每帧写的，不该由 manifest 提供
        tex = (m.get("textures") or {}).get("_TextureSample0")
        png = (te or {}).get("png")
        has_tex = bool(tex and tex.get("pathID") and png)

        cases.append({
            "name": m["name"].replace("/", "_").replace(" ", "_"),
            "shader": shader_name,
            "mesh": "Quad",
            "texProps": ["_TextureSample0"] if has_tex else [],
            "texPaths": [png] if png else [],
            "cb0": rows_from_pairs(pairs),
            "cb1": None,
            "cb2": None,
            "cb3": None,                          # 未定名缓冲，仓库无任何数值 → 不可填
            "cb4": None,
            "cameraPos": [0.0, 0.0, -3.0],
            "cameraEuler": [0.0, 0.0, 0.0],
            "lightDir": [0.3, -0.6, 0.4],
            "lightColor": [1.0, 1.0, 1.0, 1.0],
            "lightIntensity": 1.0,
            "size": 256,
            # 材质侧齐了还不够：cb3/cb4 是未定名缓冲，仓库里没有任何数值来源，
            # 拿 0 顶上会让审计失去意义，所以统一判为"运行时缓冲缺失"
            "materialComplete": len(missing) == 0 and has_tex,
            "runtimeBuffers": False,
            "blocker": "cb3/cb4 未定名缓冲无证据来源（需从 PC 运行帧 dump）",
            "complete": False,
            "missing": missing + ([] if has_tex else ["贴图 _TextureSample0 未导出"]),
            "source": {"file": m.get("file"), "pathID": m.get("pathID")},
        })
    return cases


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--shader", default="Grass")
    ap.add_argument("--pathid", type=int, default=GRASS_SHADER_PATHID)
    ap.add_argument("--materials", default="../../Inventory/materials.json")
    ap.add_argument("--texenv", default="../../Inventory/material_texenv.json")
    ap.add_argument("--out", default="../Audit/render_audit_manifest.json")
    a = ap.parse_args()

    mat_path = a.materials if os.path.isabs(a.materials) else os.path.join(os.path.dirname(__file__), a.materials)
    tex_path = a.texenv if os.path.isabs(a.texenv) else os.path.join(os.path.dirname(__file__), a.texenv)
    cases = build(a.shader, a.pathid, mat_path, tex_path)
    out_path = a.out if os.path.isabs(a.out) else os.path.join(os.path.dirname(__file__), a.out)
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump({"version": "1", "cases": cases}, f, ensure_ascii=False, indent=2)

    ok = sum(1 for c in cases if c["complete"])
    mat_ok = sum(1 for c in cases if c["materialComplete"])
    print(f"[manifest] {len(cases)} 个用例；材质参数齐全 {mat_ok} 个；可直接采集 {ok} 个 -> {out_path}")
    for c in cases:
        if not c["materialComplete"]:
            print(f"  - {c['name']}: 缺 {', '.join(c['missing'])}")
        elif not c["complete"]:
            print(f"  - {c['name']}: 材料齐，但被 {c['blocker']} 卡住")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
