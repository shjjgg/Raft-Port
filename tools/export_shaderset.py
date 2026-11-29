"""导出 UltimateWater.ShaderSet（Ocean (Fully featured)）为 Unity .asset，并回填 40 关场景的 _ShaderSet PPtr。

- ShaderSet 在 PC 包 sharedassets0.assets pathID 23172
- 字段里的 Shader PPtr 按 shader 原名换算 guid（md5("raft:shader:"+原名)），
  在我们 Assets/Shaders/Port/*.shader.meta 里存在才写，否则写 {fileID: 0}
"""
import sys, os, hashlib, re, json
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import UnityPy
from UnityPy.helpers.TypeTreeGenerator import TypeTreeGenerator

ROOT = Path(__file__).resolve().parent.parent
DATA = Path(os.environ.get("DATA", "../Raft/Game/Raft_Data"))
ASM = DATA / "Managed"
ASSET_GUID = hashlib.md5(b"raft:asset:water:shaderset:ocean").hexdigest()
OUT = ROOT / "Assets/UltimateWater/ShaderSet_Ocean.asset"
SCENES = ROOT / "Assets/ScenesExport"


def main():
    tt = TypeTreeGenerator("2021.3.45f2")
    tt.load_local_dll_folder(str(ASM))
    env = UnityPy.load(str(DATA / "sharedassets0.assets"))
    f = [v for v in env.files.values()][0]
    nodes = tt.get_nodes_up("Assembly-CSharp", "UltimateWater.ShaderSet")
    t = f.objects[23172].read_typetree(nodes=nodes, check_read=False)

    known = {}
    for mp in (ROOT / "Assets/Shaders/Port").glob("*.shader.meta"):
        sh = mp.with_suffix("")
        txt = sh.read_text(errors="ignore")
        m = re.search(r'^Shader\s+"([^"]+)"', txt, re.M)
        g = re.search(r"guid: ([0-9a-f]{32})", mp.read_text())
        if m and g:
            known[m.group(1)] = g.group(1)

    def shref(pid):
        o = f.objects.get(pid)
        if not o:
            return None
        try:
            n = o.read().m_ParsedForm.m_Name
        except Exception:
            return None
        return known.get(n)

    lines = [
        "%YAML 1.1",
        "%TAG !u! tag:unity3d.com,2011:",
        "--- !u!114 &11400000",
        "MonoBehaviour:",
        "  m_ObjectHideFlags: 0",
        "  m_CorrespondingSourceObject: {fileID: 0}",
        "  m_PrefabInstance: {fileID: 0}",
        "  m_PrefabAsset: {fileID: 0}",
        "  m_GameObject: {fileID: 0}",
        "  m_Enabled: 1",
        "  m_EditorHideFlags: 0",
        "  m_Script: {fileID: 11500000, guid: %s, type: 3}" % _script_guid(),
        "  m_Name: Ocean (Fully featured)",
        "  m_EditorClassIdentifier: ",
    ]
    ints = ["_TransparencyMode", "_ReflectionProbeUsage", "_PlanarReflections", "_ReceiveShadows",
            "_WindWavesMode", "_DynamicSmoothnessMode", "_LocalEffectsSupported", "_LocalEffectsDebug",
            "_Foam", "_ForwardRenderMode", "_DeferredRenderMode", "_ProjectionGrid",
            "_CustomTriangularGeometry", "_DisplayOnlyInAdditiveVolumes", "_WavesAlign",
            "_NormalMappingMode", "_SupportEmission"]
    for k in ints:
        if k in t:
            lines.append("  %s: %d" % (k, int(t[k])))
    miss = []
    for k in ["_SurfaceShaders", "_VolumeShaders", "_UtilityShaders"]:
        lines.append("  %s:" % k)
        for p in t.get(k, []):
            g = shref(p["m_PathID"])
            o = f.objects.get(p["m_PathID"])
            try:
                nm = o.read().m_ParsedForm.m_Name
            except Exception:
                nm = "?"
            if g:
                lines.append("  - {fileID: 4800000, guid: %s, type: 3}" % g)
            else:
                lines.append("  - {fileID: 0}")
                miss.append((k, nm))
    lines.append("  _ComputeShaders:")
    for p in t.get("_ComputeShaders", []):
        lines.append("  - {fileID: 0}")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n")
    (OUT.parent / (OUT.name + ".meta")).write_text(
        "fileFormatVersion: 2\nguid: %s\nNativeFormatImporter:\n  externalObjects: {}\n  mainObjectFileID: 11400000\n  userData: \n  assetBundleName: \n  assetBundleVariant: \n" % ASSET_GUID)
    print("[shaderset] 缺 shader", len(miss), miss)

    n = 0
    for sc in SCENES.glob("level*/*.unity"):
        txt = sc.read_text(errors="ignore")
        if "_ShaderSet: {fileID: 0}" not in txt:
            continue
        txt = txt.replace("  _ShaderSet: {fileID: 0}",
                          "  _ShaderSet: {fileID: 11400000, guid: %s, type: 3}" % ASSET_GUID)
        sc.write_text(txt)
        n += 1
    print("[shaderset] 回填场景", n)


def _script_guid():
    p = ROOT / "Assets/Scripts/Assembly-CSharp/UltimateWater/ShaderSet.cs.meta"
    if p.exists():
        m = re.search(r"guid: ([0-9a-f]{32})", p.read_text())
        if m:
            return m.group(1)
    return ""


if __name__ == "__main__":
    main()
