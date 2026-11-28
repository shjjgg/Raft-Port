// subshader 0 tags: []
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 (CopyDisplacements) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 (CopyRB) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (CopyRG) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 4 (CopyRBAJacobian) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 5 (DisplaceHeightmap) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 6 (Blend) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/7 个 pass
Shader "UltimateWater/Utilities/FFT Utilities"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _ColorMask ("_ColorMask", Float) = 1
}

SubShader
{
    LOD 0
}
}
