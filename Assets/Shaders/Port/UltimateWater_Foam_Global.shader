// subshader 0 tags: []
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/2 个 pass
Shader "UltimateWater/Foam/Global"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "black" {}
    _FoamParameters ("_FoamParameters", Range(0, 1)) = 0
}

SubShader
{
    LOD 0
}
}
