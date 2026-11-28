// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Skybox'), ('QUEUE', 'Background'), ('RenderType', 'Background')]
// subshader 0 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 0/1 个 pass
Shader "Azure[Sky]/Vertex Dynamic Cloud"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
}

SubShader
{
    Tags { "RenderType"="Background" "Queue"="Background" }
    LOD 0
}
}
