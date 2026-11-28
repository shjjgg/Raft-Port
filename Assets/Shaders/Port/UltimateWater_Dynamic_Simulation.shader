// subshader 0 tags: [('RenderType', 'Opaque')]
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/1 个 pass
Shader "UltimateWater/Dynamic/Simulation"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    MatrixT2 ("Matrix t-2", 2D) = "black" {}
    MatrixT1 ("Matrix t-1", 2D) = "black" {}
    DepthT1 ("Depth t-1", 2D) = "black" {}
    Depth ("Depth", 2D) = "black" {}
    StaticDepth ("Static Depth", 2D) = "black" {}
    Propagation ("Propagation", Float) = 1
    Damping ("Damping", Float) = 1
    Gain ("Gain", Float) = 0.05
    HeightOffset ("Height offset", Float) = 2
    HeightGain ("Height gain", Float) = 2
}

SubShader
{
    Tags { "RenderType"="Opaque" }
    LOD 0
}
}
