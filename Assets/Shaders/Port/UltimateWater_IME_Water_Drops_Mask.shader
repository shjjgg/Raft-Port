// subshader 0 tags: []
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/1 个 pass
Shader "UltimateWater/IME/Water Drops Mask"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _Fadeout ("Fade-out", Float) = 0.98
    _Fadein ("Fade-in", Float) = 0.03
}

SubShader
{
    LOD 0
}
}
