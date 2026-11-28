"""补 .png.meta：export_closure 里 GLTextureSettings 是对象、却用 .get() 取值，
AttributeError 被外层 except 吞掉 → png 存下来了但 meta 一个都没写。

guid 从各关 manifest.json 的 Texture2D 条目取（与材质里贴图槽的 guid 同源，不能重算）。
sRGB 按 Raft 的纹理命名规律判定：法线/金属度/高度/掩码类走 linear，其余走 sRGB。
"""
import argparse, json, re
from pathlib import Path

TEX_META = """fileFormatVersion: 2
guid: %s
TextureImporter:
  internalIDToNameTable: []
  externalObjects: {}
  serializedVersion: 12
  mipmaps:
    mipMapMode: 0
    enableMipMap: %d
    sRGBTexture: %d
    linearTexture: 0
    fadeOut: 0
    borderMipMap: 0
    mipMapsPreserveCoverage: 0
    alphaTestReferenceValue: 0.5
    mipMapFadeDistanceStart: 1
    mipMapFadeDistanceEnd: 3
  bumpmap:
    convertToNormalMap: 0
    externalNormalMap: 0
    heightScale: 0.25
    normalMapFilter: 0
  isReadable: 0
  streamingMipmaps: 0
  streamingMipmapsPriority: 0
  vTOnly: 0
  ignoreMasterTextureLimit: 0
  grayScaleToAlpha: 0
  generateCubemap: 6
  cubemapConvolution: 0
  seamlessCubemap: 0
  textureFormat: 1
  maxTextureSize: 2048
  textureSettings:
    serializedVersion: 2
    filterMode: %d
    aniso: %d
    mipBias: 0
    wrapU: %d
    wrapV: %d
    wrapW: %d
  nPOTScale: 0
  lightmap: 0
  compressionQuality: 50
  spriteMode: 0
  spriteExtrude: 1
  spriteMeshType: 1
  alignment: 0
  spritePivot: {x: 0.5, y: 0.5}
  spritePixelsToUnits: 100
  spriteBorder: {x: 0, y: 0, z: 0, w: 0}
  spriteGenerateFallbackPhysicsShape: 1
  alphaUsage: 1
  alphaIsTransparency: 0
  spriteTessellationDetail: -1
  textureType: 0
  textureShape: 1
  singleChannelComponent: 0
  flipbookRows: 1
  flipbookColumns: 1
  maxTextureSizeSet: 0
  compressionQualitySet: 0
  textureFormatSet: 0
  ignorePngGamma: 0
  applyGammaDecoding: 0
  swizzle: 50462976
  cookieLightType: 0
  platformSettings:
  - serializedVersion: 3
    buildTarget: DefaultTexturePlatform
    maxTextureSize: 2048
    resizeAlgorithm: 0
    textureFormat: -1
    textureCompression: 1
    compressionQuality: 50
    crunchedCompression: 0
    allowsAlphaSplitting: 0
    overridden: 0
    ignorePlatformSupport: 0
    androidETC2FallbackOverride: 0
    forceMaximumCompressionQuality_BC6H_BC7: 0
  spriteSheet:
    serializedVersion: 2
    sprites: []
    outline: []
    physicsShape: []
    bones: []
    spriteID: 
    internalID: 0
    vertices: []
    indices: 
    edges: []
    weights: []
    secondaryTextures: []
  spritePackingTag: 
  pSDRemoveMatte: 0
  userData: 
  assetBundleName: 
  assetBundleVariant: 
"""

LINEAR_HINT = re.compile(r"(Normal|MetallicSmoothness|Height|Mask|_AO|Occlusion|Splat|Lookup)", re.I)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default="Assets/ScenesExport")
    ap.add_argument("--overwrite", action="store_true")
    a = ap.parse_args()
    root = Path(a.root)
    made = skipped = 0
    for man in sorted(root.glob("level*/manifest.json")):
        d = man.parent
        md = json.loads(man.read_text(encoding="utf-8"))
        for rec in md.get("objects", []):
            if rec.get("type") != "Texture2D":
                continue
            # 导出抛异常时 rec.update 没执行，rec 里没有 file 字段；
            # 只能按 pid 反查 Textures 目录里 _<fid>_<pid>.png 的实际文件
            hits = list((d / "Textures").glob(f"*_{rec.get('file_id',0)}_{rec['path_id']}.png"))
            if not hits:
                skipped += 1
                continue
            p = hits[0]
            fn = p.name
            mp = Path(str(p) + ".meta")
            if mp.exists() and not a.overwrite:
                skipped += 1
                continue
            srgb = 0 if LINEAR_HINT.search(fn) else 1
            mp.write_text(TEX_META % (rec["guid"], 1, srgb, 1, 1, 0, 0, 0), encoding="utf-8")
            made += 1
        print(f"[texmeta] {d.name}: {made} 累计", flush=True)
    print(f"[texmeta] 写入 {made} 跳过 {skipped}")


if __name__ == "__main__":
    main()
