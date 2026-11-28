// subshader 0 tags: []
// subshader 0 pass 0 (hFFT1) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 (vFFT1) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 (hFFT2) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (vFFT2) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 4 (vFFT1r) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 5 (vFFT2r) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/6 个 pass
Shader "UltimateWater/Base/FFT"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _ButterflyTex ("_ButterflyTex", 2D) = "white" {}
}

SubShader
{
    LOD 0
}
}
