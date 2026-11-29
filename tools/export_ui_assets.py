"""把 AssetStudio 导出的 Sprite 图接成 Unity 能用的 Sprite 资产。

背景：PC 包里 746 个 Sprite 是 ItemIcons(4096x4096) 这张大图集的切片，
场景里的 Image.m_Sprite 本来就是 0，真正的图由脚本按 PPtr 赋。
所以这里不做 rect 解析 —— AssetStudio 已经按 SpriteRect 把每张图裁好了，
直接把裁好的 png 当 Single 模式 Sprite 用，再把 pathID -> guid 接进
asset_localids，PPtr 回填就能落到具体图。

用法：python3 tools/export_ui_assets.py
"""
import hashlib
import json
import os
import re
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SPR_SRC = Path("/home/user/RaftWork/spr")
JD_SRC = Path("/home/user/RaftWork/jd")
OUT_DIR = ROOT / "Assets" / "ScenesExport" / "level0" / "Sprites"
LOCALIDS = ROOT / "Evidence" / "asset_localids.json"

META = """fileFormatVersion: 2
guid: {guid}
TextureImporter:
  internalIDToNameTable: []
  externalObjects: {{}}
  serializedVersion: 12
  mipmaps:
    mipMapMode: 0
    enableMipMap: 0
    sRGBTexture: 1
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
    filterMode: 1
    aniso: 1
    mipBias: 0
    wrapU: 1
    wrapV: 1
    wrapW: 1
  nPOTScale: 0
  lightmap: 0
  compressionQuality: 50
  spriteMode: 1
  spriteExtrude: 1
  spriteMeshType: 1
  alignment: 0
  spritePivot: {{x: 0.5, y: 0.5}}
  spritePixelsToUnits: 100
  spriteBorder: {{x: 0, y: 0, z: 0, w: 0}}
  spriteGenerateFallbackPhysicsShape: 1
  alphaUsage: 1
  alphaIsTransparency: 1
  spriteTessellationDetail: -1
  textureType: 8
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
    textureCompression: 0
    compressionQuality: 50
    crunchedCompression: 0
    allowsAlphaSplitting: 0
    overridden: 0
    ignorePlatformSupport: 0
    androidETC2FallbackOverride: 0
    forceMaximumCompressionQuality_BC6H_BC7: 0
  - serializedVersion: 3
    buildTarget: Android
    maxTextureSize: 2048
    resizeAlgorithm: 0
    textureFormat: -1
    textureCompression: 0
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
  nameFileIdTable: {{}}
  spritePackingTag: 
  pSDRemoveMatte: 0
  userData: 
  assetBundleName: 
  assetBundleVariant: 
"""


def guid_of(pid):
    return hashlib.md5(f"raft:sprite:{pid}".encode()).hexdigest()


def main():
    localids = json.load(open(LOCALIDS, encoding="utf-8"))
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    # 1. 从 json 池里挑出 Sprite，建立 名字 -> pathID
    by_name = {}
    for n in os.listdir(JD_SRC):
        if not n.endswith(".json"):
            continue
        p = JD_SRC / n
        try:
            d = json.load(open(p, encoding="utf-8", errors="replace"))
        except Exception:
            continue
        if not isinstance(d, dict) or d.get("type") != "Sprite":
            continue
        name = d.get("m_Name") or n[:-5]
        by_name[name] = d

    pngs = sorted(SPR_SRC.glob("*.png"))
    hit = miss = 0
    for png in pngs:
        name = png.stem
        d = by_name.get(name)
        if not d:
            miss += 1
            continue
        pid = d.get("m_PathID")
        if pid is None:
            miss += 1
            continue
        guid = guid_of(pid)
        dst = OUT_DIR / png.name
        shutil.copy2(png, dst)
        (OUT_DIR / (png.name + ".meta")).write_text(META.format(guid=guid), encoding="utf-8")
        localids[guid] = pid
        hit += 1

    json.dump(localids, open(LOCALIDS, "w", encoding="utf-8"), indent=0, sort_keys=True)
    print(f"png={len(pngs)} hit={hit} miss={miss} localids={len(localids)}")


if __name__ == "__main__":
    main()
