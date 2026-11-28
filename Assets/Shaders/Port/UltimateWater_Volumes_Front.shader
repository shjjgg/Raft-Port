// subshader 0 tags: [('CustomType', 'WaterVolume')]
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/2 个 pass
Shader "UltimateWater/Volumes/Front"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _WaterId ("_WaterId", Range(0, 1)) = 2
    _WaterStencilId ("_WaterStencilId", Float) = 0
    _WaterStencilIdInv ("_WaterStencilIdInv", Float) = 0
}

SubShader
{
    LOD 0
}
}
