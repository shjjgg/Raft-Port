// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Plane'), ('QUEUE', 'Transparent'), ('RenderType', 'Transparent')]
// subshader 0: 装配 1/1 个 pass
Shader "Raft/Port/ParticleShader_Additive"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _TintColor ("Tint Color", Float) = 0.5
    _MainTex ("Particle Texture", 2D) = "white" {}
    _InvFade ("Soft Particles Factor", Color) = (1,0.01,3,0)
    _TransitionDistance ("TransitionDistance", Float) = 75
    _Falloff ("Falloff", Float) = 0.5
    _EmissiveMultiplier ("Emissive Multiplier", Float) = 1
    _texcoord ("_texcoord", 2D) = "white" {}
}

SubShader
{
    Tags { "RenderType"="Transparent" "Queue"="Transparent" }
    LOD 0
    Pass
    {
        ZWrite Off
        Cull Off
        Blend SrcAlpha One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: ParticleShader_Additive.p0.0.Vertex + ParticleShader_Additive.p0.2.Fragment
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
        	float4 color : COLOR;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 color : COLOR;
        	float4 texcoord : TEXCOORD;
        	float4 texcoord3 : TEXCOORD3;
        };
        Texture2D _t0;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 color : COLOR;
        	float4 texcoord : TEXCOORD;
        	float4 texcoord3 : TEXCOORD3;
        };
        SamplerState sampler_t0;
        float4x4 unity_ObjectToWorld;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.color = i.color;
        	o.texcoord = i.texcoord;
        	o.texcoord3 = float4(mul(i.position, (float4x3)unity_ObjectToWorld), 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = i.texcoord.xy * _pad_cb0[3].xy + _pad_cb0[3].zw;
        	float4 t1 = _t0.Sample(sampler_t0, t0);
        	return float4(t1.xyz, saturate((1 - min(pow(length(i.texcoord3.xyz - _pad_cb1[4].xyz) / _pad_cb0[4].y, _pad_cb0[4].z), 1)) * t1.w)) * _pad_cb0[4].w * i.color * _pad_cb0[2];
        }
        
        ENDHLSL
    }
}
}
