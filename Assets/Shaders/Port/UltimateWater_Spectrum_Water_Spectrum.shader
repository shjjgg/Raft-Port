// subshader 0 tags: []
// subshader 0 pass 0 (Spectrum) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 (Animate Normal) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 (Spectrumx3) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (Directional Spectrum (Simple)) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 4 (Add Spectrum) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 5 (Animate Displacements) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 6 (Directional Spectrum (Complex)) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/7 个 pass
Shader "UltimateWater/Spectrum/Water Spectrum"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _TileSizeLookup ("_TileSizeLookup", 2D) = "white" {}
    _Gravity ("_Gravity", Float) = 9.81
    _PlaneSizeInv ("_PlaneSizeInv", Float) = 0.01
    _TargetResolution ("_TargetResolution", Range(0, 1)) = 256
    _LoopDuration ("_LoopDuration", Float) = 10
}

SubShader
{
    LOD 0
}
}
