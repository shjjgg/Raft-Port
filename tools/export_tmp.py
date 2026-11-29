#!/usr/bin/env python3
"""
把 PC 包里那套标准 TMP 资源导出成仓库资产（r51/r52 两次证明
AssetDatabase.ImportPackage 在 GameCI batchmode 里不生效，改走直导）。

导出三件套：
  Assets/Resources/TMP/LiberationSans SDF Atlas.png   (Texture2D 1465)
  Assets/Resources/TMP/LiberationSans SDF.asset       (TMP_FontAsset, 40 字段全量)
  Assets/Resources/TMP/TMP Settings.asset             (TMP_Settings)

TMP 内部用 Resources.Load 的只有 TMP_Settings，字体由 m_defaultFontAsset
PPtr 静态引用，所以字体放 Resources 下也不会被重复加载。
"""
import hashlib, os, sys
import UnityPy
from UnityPy.helpers.TypeTreeGenerator import TypeTreeGenerator

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen_scene_yaml as G

DATA = "../Raft/Game/Raft_Data"
OUT = "Assets/Resources/TMP"

GUID_FONT  = "71c1514a6bd24e1e882cebbe1904ce04"   # TMP_FontAsset
GUID_SHEET = "ab2114bdc8544297b417dfefe9f1e410"   # TMP_StyleSheet
GUID_SPRITE= "84a92b25f83d49b9bc132d206b370281"   # TMP_SpriteAsset
GUID_SET   = "2705215ac5b84b70bacc50632be6e391"   # TMP_Settings

g = TypeTreeGenerator("2021.3.45f2"); g.load_local_dll_folder(DATA + "/Managed")

def md5s(s): return hashlib.md5(s.encode()).hexdigest()

G_ATLAS = md5s("raft:tmp:atlas:liberationsans")
G_FONT  = md5s("raft:tmp:font:liberationsans")
G_SET   = md5s("raft:tmp:settings")


def read(env_path, pid, cls):
    env = UnityPy.load(env_path)
    for o in env.objects:
        if o.path_id != pid:
            continue
        node = g.get_nodes_up("Unity.TextMeshPro", cls)
        return o.read_typetree(nodes=node, check_read=False)
    raise SystemExit("pid %d not found in %s" % (pid, env_path))


def mono_head(script_guid, name):
    return [
        ("m_ObjectHideFlags", 0),
        ("m_CorrespondingSourceObject", {"m_FileID": 0, "m_PathID": 0}),
        ("m_PrefabInstance", {"m_FileID": 0, "m_PathID": 0}),
        ("m_PrefabAsset", {"m_FileID": 0, "m_PathID": 0}),
        ("m_GameObject", {"m_FileID": 0, "m_PathID": 0}),
        ("m_Enabled", 1),
        ("m_EditorHideFlags", 0),
        ("m_Script", {"__script_guid": script_guid}),
        ("m_Name", name),
        ("m_EditorClassIdentifier", ""),
    ]


SEQ_LINKS = {"m_AtlasTextures"}


def write_mono(cls, docs_counter, out, tt, skip, script_guid, name, forced_links):
    """按 Unity 序列化顺序：头 → 其余字段（保持 typetree 的键顺序）"""
    out.append("%YAML 1.1")
    out.append("%TAG !u! tag:unity3d.com,2011:")
    out.append("--- !u!114 &%d" % docs_counter)
    # Unity 的资产 YAML 每个文档必须是 "--- !u!114 &id" + 类型名 + 缩进 2 的字段。
    # 少了 MonoBehaviour: 这一行 Unity 会把它当成空文档，报
    # "Main Object Name '' does not match filename" 然后在导入回调里 NRE。
    out.append("MonoBehaviour:")
    head = dict(mono_head(script_guid, name))
    for k, v in head.items():
        G.emit(out, k, v, 2)
    for k, v in tt.items():
        if k in skip:
            continue
        if k in forced_links:
            ln = forced_links[k]
            if ln is None:
                G.emit(out, k, {"m_FileID": 0, "m_PathID": 0}, 2)
            else:
                pid, gd, lid = ln[0], ln[1], ln[2]
                ytype = ln[3] if len(ln) > 3 else 2
                # m_FileID 置非 0 才会走 LINKS 分支；fileID 必须是目标文件里的 localFileID
                # （Texture2D=2800000，.asset 里 MonoBehaviour=对象的 &anchor）。
                # type 必须是 2（资产）：3 是脚本引用，只用于 m_Script。
                # 写成 3 会让 Unity 按脚本去找目标，找不到就回落成 null ——
                # raft13 里 settings=OK 但 font=NULL 就是这么来的。
                G.LINKS[str(pid)] = {"fileID": lid, "guid": gd, "type": ytype}
                # vector(PPtr) 字段（如 m_AtlasTextures）在 Unity 里是序列，
                # 写成单个 mapping 会让 Unity 拿到的是 map 而不是 list，
                # 解析失败 → 数组为空 → TMP_FontAsset.atlasTexture 返回 null。
                # raft12 里 [TMP] font 已经能拿到 250 字符、atlas 仍 NULL 就是这个。
                if k in SEQ_LINKS:
                    G.emit(out, k, [{"m_FileID": 99, "m_PathID": pid}], 2)
                else:
                    G.emit(out, k, {"m_FileID": 99, "m_PathID": pid}, 2)
        else:
            G.emit(out, k, v, 2)


def main():
    os.makedirs(OUT, exist_ok=True)
    os.makedirs("Assets/Resources", exist_ok=True)

    # 1. atlas 纹理
    env = UnityPy.load(DATA + "/sharedassets0.assets")
    tex = None
    for o in env.objects:
        if o.path_id == 1465:
            tex = o.read()
    if tex is None:
        raise SystemExit("atlas 1465 not found")
    png = os.path.join(OUT, "LiberationSans SDF Atlas.png")
    tex.image.save(png)
    print("atlas", tex.m_Width, "x", tex.m_Height, "->", png, os.path.getsize(png), "B")
    write_png_meta(png, G_ATLAS)

    export_material()

    # 2. 字体
    f = read(DATA + "/sharedassets0.assets", 24253, "TMPro.TMP_FontAsset")
    out = []
    write_mono("font", 11400000, out, f,
               skip={"m_GameObject", "m_Enabled", "m_Script", "m_Name", "m_EditorClassIdentifier",
                     "materialHashCode", "m_SourceFontFile", "m_Material"},
               script_guid=GUID_FONT, name="LiberationSans SDF",
               forced_links={"m_AtlasTextures": (1465, G_ATLAS, 2800000, 3),
                             # TMP 1.x 遗留的 m_Atlas 也指向同一张图，只写 fileID 会
                             # 被 Unity 当成同文件内部引用，报 "Broken text PPtr …
                             # Local file identifier (1465) doesn't exist"。
                             "atlas": (1465, G_ATLAS, 2800000, 3),
                             "material": (339, G_MAT, 2100000, 2),
                             "m_FallbackFontAssetTable": None})
    p = os.path.join(OUT, "LiberationSans SDF.asset")
    open(p, "w", encoding="utf-8").write("\n".join(out) + "\n")
    print("font ->", p, os.path.getsize(p), "B glyphs=%d chars=%d"
          % (len(f.get("m_GlyphTable") or []), len(f.get("m_CharacterTable") or [])))
    write_asset_meta(p, G_FONT)

    # 3. TMP Settings
    s = read(DATA + "/resources.assets", 7387, "TMPro.TMP_Settings")
    out = []
    write_mono("set", 11400000, out, s,
               skip={"m_GameObject", "m_Enabled", "m_Script", "m_Name", "m_EditorClassIdentifier"},
               script_guid=GUID_SET, name="TMP Settings",
               forced_links={"m_defaultFontAsset": (24253, G_FONT, 11400000, 2),
                             "m_defaultSpriteAsset": None,
                             "m_defaultStyleSheet": None,
                             "m_leadingCharacters": None,
                             "m_followingCharacters": None})
    # TMP_Settings 由 TMP_Settings.instance 用 Resources.Load<TMP_Settings>("TMP Settings")
    # 按路径名取，所以必须落在 Assets/Resources 顶层，不能进 TMP/ 子目录。
    p = "Assets/Resources/TMP Settings.asset"
    open(p, "w", encoding="utf-8").write("\n".join(out) + "\n")
    print("settings ->", p, os.path.getsize(p), "B")
    write_asset_meta(p, G_SET)




G_MAT = "7e7acb9dd5bcd521b42b5e09cc53ae44"
G_SHADER_MOBILE = "581542b3c758a9a2f0f60706dbc0e34c"


def export_material():
    """导出 LiberationSans SDF Material（sharedassets0/339）。

    PC 里这个 material 的 m_Shader 指向 2455 = TextMeshPro/Mobile/Distance Field
    （TMP 在移动平台走 ShaderUtilities.ShaderRef_MobileSDF），所以 shader 引用改成
    仓库里手写的那份兼容实现。
    """
    env = UnityPy.load(DATA + "/sharedassets0.assets")
    d = None
    for o in env.objects:
        if o.path_id == 339:
            d = o.read_typetree()
    sp = d["m_SavedProperties"]
    L = ["%YAML 1.1", "%TAG !u! tag:unity3d.com,2011:",
         "--- !u!21 &2100000", "Material:", "  serializedVersion: 6",
         "  m_ObjectHideFlags: 0",
         "  m_CorrespondingSourceObject: {fileID: 0}",
         "  m_PrefabInstance: {fileID: 0}",
         "  m_PrefabAsset: {fileID: 0}",
         "  m_Name: LiberationSans SDF Material",
         "  m_Shader: {fileID: 4800000, guid: %s, type: 3}" % G_SHADER_MOBILE,
         "  m_ValidKeywords: []", "  m_InvalidKeywords: []",
         "  m_LightmapFlags: 4", "  m_EnableInstancingVariants: 0",
         "  m_DoubleSidedGI: 0", "  m_CustomRenderQueue: -1",
         "  stringTagMap: {}", "  disabledShaderPasses: []",
         "  m_SavedProperties:", "    serializedVersion: 3"]
    L.append("    m_TexEnvs:")
    for name, te in sp.get("m_TexEnvs") or []:
        tp = te["m_Texture"]["m_PathID"]
        ref = "{fileID: 0}"
        if tp == 1465:
            ref = "{fileID: 2800000, guid: %s, type: 3}" % G_ATLAS
        L += ["    - %s:" % name, "        m_Texture: " + ref,
              "        m_Scale: {x: %g, y: %g}" % (te["m_Scale"]["x"], te["m_Scale"]["y"]),
              "        m_Offset: {x: %g, y: %g}" % (te["m_Offset"]["x"], te["m_Offset"]["y"])]
    L.append("    m_Ints:" + (" []" if not sp.get("m_Ints") else ""))
    for name, v in sp.get("m_Ints") or []:
        L.append("    - %s: %d" % (name, int(v)))
    L.append("    m_Floats:" + (" []" if not sp.get("m_Floats") else ""))
    for name, v in sp.get("m_Floats") or []:
        L.append("    - %s: %r" % (name, float(v)))
    L.append("    m_Colors:" + (" []" if not sp.get("m_Colors") else ""))
    for name, c in sp.get("m_Colors") or []:
        L.append("    - %s: {r: %g, g: %g, b: %g, a: %g}" % (name, c["r"], c["g"], c["b"], c["a"]))
    p = os.path.join(OUT, "LiberationSans SDF Material.mat")
    open(p, "w", encoding="utf-8").write("\n".join(L) + "\n")
    write_mat_meta(p, G_MAT)
    print("material ->", p, len(sp.get("m_Floats") or []), "floats",
          len(sp.get("m_Colors") or []), "colors")


def write_asset_meta(path, guid):
    open(path + ".meta", "w", encoding="utf-8").write(
        "fileFormatVersion: 2\nguid: %s\nNativeFormatImporter:\n  externalObjects: {}\n"
        "  mainObjectFileID: 11400000\n  userData: \n  assetBundleName: \n  assetBundleVariant: \n" % guid)


def write_mat_meta(path, guid):
    open(path + ".meta", "w", encoding="utf-8").write(
        "fileFormatVersion: 2\nguid: %s\nNativeFormatImporter:\n  externalObjects: {}\n"
        "  mainObjectFileID: 2100000\n  userData: \n  assetBundleName: \n  assetBundleVariant: \n" % guid)


def write_png_meta(path, guid):
    src = "Assets/ScenesExport/level0/Textures/AnchorBasic_SharkBait_PlasticCup_DefaultMaterial_AlbedoTransparency_2_590.png.meta"
    txt = open(src, encoding="utf-8").read()
    import re
    txt = re.sub(r"^guid: .*$", "guid: " + guid, txt, count=1, flags=re.M)
    txt = txt.replace("  enableMipMap: 1", "  enableMipMap: 0")   # TMP atlas 不要 mipmap
    txt = txt.replace("  sRGBTexture: 1", "  sRGBTexture: 1")
    open(path + ".meta", "w", encoding="utf-8").write(txt)


if __name__ == "__main__":
    main()
