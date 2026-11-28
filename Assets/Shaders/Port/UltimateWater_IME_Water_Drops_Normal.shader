// subshader 0 tags: []
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/1 个 pass
Shader "UltimateWater/IME/Water Drops Normal"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _NormalMap ("Overlay", 2D) = "white" {}
    _Intensity ("Intensity", Float) = 0.5
}

SubShader
{
    LOD 0
}
}
