// subshader 0 tags: [('DisableBatching', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'TransparentCutout')]
// subshader 0 pass 0 (FORWARD) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 1 (FORWARD) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 (DEFERRED) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (ShadowCaster) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/4 个 pass
Shader "Raft/Port/Vegetation"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _GreenChannelMultiply ("GreenChannelMultiply", Color) = (0,0,0.5,0)
    _RedChannelMultiply ("RedChannelMultiply", Color) = (0,0,0.5,0)
    _WindSpeed ("WindSpeed", Color) = (0,0,1,0)
    _Waves ("Waves", Color) = (4.77488,0,10,0)
    _YMultiplier ("Y Multiplier", Color) = (0.5,0,1,0)
    _XMultiplier ("X Multiplier", Color) = (0.5,0,1,0)
    _ZMultiplier ("Z Multiplier", Color) = (0.5,0,1,0)
    _UVSwitch ("UVSwitch", Float) = 0
    _ShimmerColor ("ShimmerColor", Float) = 0
    _Shimmer ("Shimmer", Color) = (1,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="Geometry+0" }
    LOD 0
}
}
