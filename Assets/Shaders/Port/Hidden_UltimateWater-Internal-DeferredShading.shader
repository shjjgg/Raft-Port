// subshader 0 tags: []
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/2 个 pass
Shader "Hidden/UltimateWater-Internal-DeferredShading"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _LightTexture0 ("_LightTexture0", 2D) = "white" {}
    _LightTextureB0 ("_LightTextureB0", 2D) = "white" {}
    _ShadowMapTexture ("_ShadowMapTexture", 2D) = "white" {}
    _SrcBlend ("_SrcBlend", Float) = 1
    _DstBlend ("_DstBlend", Float) = 1
}

SubShader
{
    LOD 0
}
}
