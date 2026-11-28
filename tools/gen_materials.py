"""由导出的材质 JSON 生成 .mat（1:1 取 m_SavedProperties，不造值）。

边界：
- 只用 m_TexEnvs / m_Ints / m_Floats / m_Colors 里已有条目，缺的属性不补；
- 贴图按 pathid 后缀匹配同目录 Textures/*_<pathid>.png，匹配不到就写 {fileID: 0}
  （场景里这些材质原本就引用了闭包外的贴图时，这里会诚实地空着，不塞默认图）；
- 只处理已经装配出 ShaderLab 的 shader（BlockPaint / Vegetation），其余报 skipped。
"""
import argparse, hashlib, json, re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SHADERS = {"BlockPaint": "BlockPaint", "Vegetation": "Vegetation"}

_fb = ROOT / "Inventory/shader_fallback.json"
FALLBACK = {}
if _fb.exists():
    FALLBACK = {k: v for k, v in json.loads(_fb.read_text(encoding="utf-8")).items()
                if not k.startswith("_")}


def scan_port_shaders():
    """Assets/Shaders/Port 下已装配的 shader：stem -> stem（按最长前缀匹配原始 shader 名）。"""
    d = Path(__file__).resolve().parent.parent / "Assets/Shaders/Port"
    return {p.stem: p.stem for p in d.glob("*.shader")}


def guid_of(key: str) -> str:
    return hashlib.md5(key.encode()).hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dir", default="Assets/ScenesExport/level2")
    ap.add_argument("--map", default="Inventory/material_shader_map.json")
    a = ap.parse_args()
    d = Path(a.dir)
    texidx = {}
    for png in (d / "Textures").glob("*.png"):
        # 文件名是 {name}_{fid}_{pid}.png，材质里 m_Texture 的 m_PathID 是 pid，不是 fid。
        # 旧代码取 group(1)（fid），所有贴图都被同一个 fid 覆盖，材质按 pid 一律查不到
        # -> 生成的 .mat 里 m_Texture 全是 {fileID: 0}，纹理一个都不进包（APK 内 Texture2D 只有内置资源）。
        m2 = re.search(r"_(\d+)_(\d+)\.png$", png.name)
        m1 = re.search(r"_(\d+)\.png$", png.name)
        meta = Path(str(png) + ".meta")
        if not meta.exists():
            continue
        key = int(m2.group(2)) if m2 else (int(m1.group(1)) if m1 else None)
        if key is None:
            continue
        g = re.search(r"guid: (\w+)", meta.read_text(encoding="utf-8"))
        texidx[key] = (png.name, g.group(1) if g else None)

    shader_map = {}
    mp = Path(a.map)
    if mp.exists():
        for e in json.loads(mp.read_text(encoding="utf-8")):
            sh = (e.get("shader") or {}).get("name")
            if sh:
                shader_map[e["path_id"]] = sh
                shader_map[("name", e.get("material"))] = sh

    out_dir = d / "Materials"
    made, skipped, fellback = [], [], []
    for jf in sorted(out_dir.glob("*.json")):
        if jf.name.endswith(".meta"):
            continue
        mm = re.search(r"_(\d+)_(\d+)\.json$", jf.name)
        if mm:
            fid, pid = int(mm.group(1)), int(mm.group(2))
        else:
            # 旧命名 name_pid.json 没有来源维度，只能退化为 fid=0
            fid, pid = 0, int(re.search(r"_(\d+)\.json$", jf.name).group(1))
        level = d.name
        mat = json.loads(jf.read_text(encoding="utf-8"))
        shader = shader_map.get(pid) or shader_map.get(("name", mat["m_Name"]))
        pool = {**SHADERS, **scan_port_shaders()}
        key = None
        if shader:
            if shader in pool:
                key = shader
            else:
                key = max((k for k in pool if k in shader), key=lambda k: len(k), default=None)
        if shader == "Standard":
            key = "Standard"
        if not key and shader:
            # 未装配的 shader（引擎内置 / 第三方插件 / 反编译失败）按语义降级，
            # 目的是引用闭合：材质必须存在，否则 MeshRenderer 悬空、场景里就是紫块
            fb = FALLBACK.get(shader)
            if fb == "Standard":
                key = "Standard"
            elif fb and fb in pool:
                key = fb
            else:
                key = "Standard"
            fellback.append((jf.name, shader, key))
        if not key:
            skipped.append((jf.name, shader))
            continue
        if key == "Standard":
            # 内置 Standard：fileID 46 / guid 全 0 / type 0，这是 Unity 内置资源的固定写法
            sh_ref = "m_Shader: {fileID: 46, guid: 0000000000000000f000000000000000, type: 0}"
        else:
            sh_ref = f"m_Shader: {{fileID: 4800000, guid: {guid_of('raft:shader:' + key)}, type: 3}}"
        props = mat["props"]
        L = []
        L += ["%YAML 1.1", "%TAG !u! tag:unity3d.com,2011:",
              f"--- !u!21 &2100000", "Material:", "  serializedVersion: 6",
              "  m_ObjectHideFlags: 0",
              "  m_CorrespondingSourceObject: {fileID: 0}",
              "  m_PrefabInstance: {fileID: 0}", "  m_PrefabAsset: {fileID: 0}",
              f"  m_Name: {mat['m_Name']}"]
        # Unity 的 YAML 里不放注释行（自家 parser 对注释容错不可依赖），来源写进 docs
        L += [f"  {sh_ref}",
              "  m_ValidKeywords: []", "  m_InvalidKeywords: []",
              "  m_LightmapFlags: 4", "  m_EnableInstancingVariants: 0",
              "  m_DoubleSidedGI: 0", "  m_CustomRenderQueue: -1",
              "  stringTagMap: {}", "  disabledInstancing: 0",
              "  m_SavedProperties:", "    serializedVersion: 3", "    m_TexEnvs:"]
        for name, te in props.get("m_TexEnvs", []):
            tp = te["m_Texture"]["m_PathID"]
            ref = "{fileID: 0}"
            if tp and tp in texidx and texidx[tp][1]:
                ref = "{fileID: 2800000, guid: %s, type: 3}" % texidx[tp][1]
            L += [f"    - {name}:", f"        m_Texture: {ref}",
                  "        m_Scale: {x: %g, y: %g}" % (te["m_Scale"]["x"], te["m_Scale"]["y"]),
                  "        m_Offset: {x: %g, y: %g}" % (te["m_Offset"]["x"], te["m_Offset"]["y"])]
        L.append("    m_Ints:" + (" []" if not props.get("m_Ints") else ""))
        for name, v in props.get("m_Ints", []):
            L.append(f"    - {name}: {int(v)}")
        L.append("    m_Floats:" + (" []" if not props.get("m_Floats") else ""))
        for name, v in props.get("m_Floats", []):
            L.append(f"    - {name}: {float(v)!r}")
        L.append("    m_Colors:" + (" []" if not props.get("m_Colors") else ""))
        for name, c in props.get("m_Colors", []):
            L.append("    - %s: {r: %g, g: %g, b: %g, a: %g}" % (name, c["r"], c["g"], c["b"], c["a"]))
        np = out_dir / f"{mat['m_Name']}_{fid}_{pid}.mat"
        np.write_text("\n".join(L) + "\n", encoding="utf-8")
        meta = Path(str(np) + ".meta")
        # 始终重写：旧 meta 带着旧 guid 会与新场景引用对不上
        meta.write_text(f"fileFormatVersion: 2\nguid: {guid_of(f'raft:{level}:{fid}:{pid}')}\nNativeFormatImporter:\n  externalObjects: {{}}\n  mainObjectFileID: 2100000\n  userData: \n  assetBundleName: \n  assetBundleVariant: \n", encoding="utf-8")
        made.append((np.name, key, len(props.get("m_TexEnvs", []))))
    print("[materials] made", len(made), "skipped", len(skipped), "fellback", len(fellback))
    for s in skipped:
        print("  skip", s)
    for f in fellback:
        print("  fallback", f)


if __name__ == "__main__":
    main()
