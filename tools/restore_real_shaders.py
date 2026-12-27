#!/usr/bin/env python3
"""用真实 shader 源码替换 AssetRipper 的 DummyShaderTextExporter 占位 shader：
- PostProcessing Stack v1 的 14 个 shader ← Unity 官方仓库 v1 分支（/tmp/ppv1）
- TextMeshPro 3.0.6 的 11 个 shader + 4 个 cginc ← Unity 官方 com.unity.textmeshpro 包（/tmp/tmpess）
并把完整导出的 140 个 shader（Assets/Shader/*）补进仓库，供 Always Included Shaders 使用。"""
import os, shutil, glob, re, sys
REPO = '/home/user/RaftPort'
RES_SH = os.path.join(REPO, 'Assets/Resources/shaders')

# 1) PostProcessing v1
ppdir = '/tmp/ppv1/PostProcessing/Resources/Shaders'
name2file = {
 'ambientocclusion':'AmbientOcclusion.shader','blit':'Blit.shader','bloom':'Bloom.shader',
 'builtindebugviews':'BuiltinDebugViews.shader','depthoffield':'DepthOfField.shader',
 'eyeadaptation':'EyeAdaptation.shader','fog':'Fog.shader','fxaa':'FXAA.shader',
 'graingen':'GrainGen.shader','lutgen':'LutGen.shader','motionblur':'MotionBlur.shader',
 'screenspacereflection':'ScreenSpaceReflection.shader','taa':'TAA.shader','uber':'Uber.shader'}
n=0
for k, src in name2file.items():
    dst = os.path.join(RES_SH, k + '.shader')
    assert os.path.exists(dst), dst
    shutil.copyfile(os.path.join(ppdir, src), dst)
    n += 1
print('postfx replaced', n)

# 2) TMP
ess = '/tmp/tmpess'
tmp_map = {
 'TMP_Bitmap-Custom-Atlas.shader':'tmp_bitmap-custom-atlas.shader',
 'TMP_Bitmap-Mobile.shader':'tmp_bitmap-mobile.shader',
 'TMP_Bitmap.shader':'tmp_bitmap.shader',
 'TMP_SDF-Mobile Masking.shader':'tmp_sdf-mobile masking.shader',
 'TMP_SDF-Mobile Overlay.shader':'tmp_sdf-mobile overlay.shader',
 'TMP_SDF-Mobile.shader':'tmp_sdf-mobile.shader',
 'TMP_SDF Overlay.shader':'tmp_sdf overlay.shader',
 'TMP_SDF-Surface-Mobile.shader':'tmp_sdf-surface-mobile.shader',
 'TMP_SDF-Surface.shader':'tmp_sdf-surface.shader',
 'TMP_SDF.shader':'tmp_sdf.shader',
 'TMP_Sprite.shader':'tmp_sprite.shader'}
bysrc={}
for d in os.listdir(ess):
    p=os.path.join(ess,d,'pathname')
    if os.path.exists(p):
        path=open(p).read().strip()
        if path.startswith('Assets/TextMesh Pro/Shaders/'):
            bysrc[os.path.basename(path)]=os.path.join(ess,d,'asset')
m=0
for src,dst in tmp_map.items():
    dstp=os.path.join(RES_SH,dst)
    assert os.path.exists(dstp), dstp
    shutil.copyfile(bysrc[src], dstp); m+=1
for c in ('TMPro.cginc','TMPro_Mobile.cginc','TMPro_Properties.cginc','TMPro_Surface.cginc'):
    shutil.copyfile(bysrc[c], os.path.join(RES_SH, c.lower()))
print('tmp replaced', m, 'cginc copied 4')

# 3) all exported custom shaders -> Assets/Shader
src_dir='/home/user/arproj/ExportedProject/Assets/Shader'
dst_dir=os.path.join(REPO,'Assets/Shader')
os.makedirs(dst_dir, exist_ok=True)
cnt=0
for f in os.listdir(src_dir):
    if f.endswith('.shader') or f.endswith('.shader.meta'):
        shutil.copyfile(os.path.join(src_dir,f), os.path.join(dst_dir,f))
        if f.endswith('.shader'): cnt+=1
print('custom shaders copied', cnt)
