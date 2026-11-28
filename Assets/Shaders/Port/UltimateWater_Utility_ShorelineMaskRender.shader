// subshader 0 tags: [('CustomType', 'WaterInteraction')]
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/1 个 pass
// subshader 1 tags: [('CustomType', 'GlobalWaterInteraction')]
// subshader 1 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 1: 装配 0/1 个 pass
// subshader 2 tags: [('CustomType', 'WaterInteractionDynamic')]
// subshader 2 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 2: 装配 0/1 个 pass
Shader "UltimateWater/Utility/ShorelineMaskRender"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
    _WaveDampingThreshold ("_WaveDampingThreshold", Float) = 0
}

SubShader
{
    LOD 0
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
