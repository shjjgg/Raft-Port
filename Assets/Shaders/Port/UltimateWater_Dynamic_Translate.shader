// subshader 0 tags: []
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/1 个 pass
Shader "UltimateWater/Dynamic/Translate"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
    _Offset ("Offset", Range(0, 1)) = 0
}

SubShader
{
    LOD 0
}
}
