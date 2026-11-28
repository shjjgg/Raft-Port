// subshader 0 tags: []
// subshader 0 pass 0 (Perlin 3D) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 (Perlin 3D 01) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 (Perlin NM) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (Perlin Fade 01) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/4 个 pass
Shader "UltimateWater/Utility/Noise"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Period ("Period", Range(0, 1)) = 8
    _Offset ("Offset", Range(0, 1)) = 0
}

SubShader
{
    LOD 0
}
}
