// subshader 0 tags: [('CanUseSpriteAtlas', 'true'), ('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Plane'), ('QUEUE', 'Transparent'), ('RenderType', 'Transparent')]
// subshader 0: 装配 1/1 个 pass
Shader "Raft/Port/Shader_Forge_Fatique2"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("MainTex", 2D) = "white" {}
    _Color1 ("Color1", Float) = 1
    _Color2 ("Color2", Float) = 1
    _FatigueValue ("FatigueValue", Color) = (0.840241,0,1,0)
    _Cutoff ("Alpha cutoff", Color) = (0.5,0,1,0)
    PixelSnap ("Pixel snap", Float) = 0
}

SubShader
{
    Tags { "RenderType"="Transparent" "Queue"="Transparent" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Cull Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Shader_Forge_Fatique2.p0.0.Vertex + Shader_Forge_Fatique2.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        cbuffer UnityPerDraw : register(b0)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        Texture2D _t0;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 color : COLOR;
        	uint sv_isfrontface : SV_IsFrontFace;
        };
        SamplerState sampler_t0;
        float4x4 unity_ObjectToWorld;
        float4 _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.color = i.color;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = (0.5 * sin(8 * (_pad_cb0[2].y + _Time.y) * _pad_cb0[6].x) + 0.5) * _pad_cb0[6].x;
        	float2 t1 = i.texcoord * _pad_cb0[3].xy + _pad_cb0[3].zw;
        	float t2 = _t0.Sample(sampler_t0, t1).w * _pad_cb0[4].w;
        	return float4(t2 * i.color.www * (lerp(_pad_cb0[4].xyz, _pad_cb0[5].xyz, t0) * _t0.Sample(sampler_t0, t1).xyz * i.color.xyz), t2 * i.color.w);
        }
        
        ENDHLSL
    }
}
}
