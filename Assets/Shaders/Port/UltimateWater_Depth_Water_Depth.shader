// subshader 0 tags: []
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/2 个 pass
// subshader 1 tags: []
// subshader 1 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 1: 装配 0/1 个 pass
Shader "UltimateWater/Depth/Water Depth"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _LocalDisplacementMap ("_LocalDisplacementMap", 2D) = "black" {}
    _WaterTileSizeInv ("_WaterTileSizeInv", Range(0, 1)) = 180
    _SurfaceOffset ("_SurfaceOffset", Range(0, 1)) = 0
    _WaterId ("_WaterId", Range(0, 1)) = 128
}

SubShader
{
    LOD 0
}
SubShader
{
    LOD 0
}
}
