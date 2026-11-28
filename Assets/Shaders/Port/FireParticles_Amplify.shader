// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Plane'), ('QUEUE', 'Transparent'), ('RenderType', 'Transparent')]
// subshader 0: 装配 1/1 个 pass
Shader "Raft/Port/FireParticles_Amplify"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _TintColor ("Tint Color", Float) = 0.5
    _MainTex ("Particle Texture", 2D) = "white" {}
    _InvFade ("Soft Particles Factor", Color) = (1,0.01,3,0)
    _MainTexture ("MainTexture", 2D) = "white" {}
    _Distance ("Distance", Color) = (1,0,2,0)
    _Intensity ("Intensity", Float) = 0.2
    _TransitionDistance ("TransitionDistance", Float) = 75
    _Falloff ("Falloff", Float) = 0.5
    _UV_Slide2 ("UV_Slide2", Color) = (0,-1,1,0)
    _UV_Slide1 ("UV_Slide1", Color) = (0,-1,1,0)
    _AlphaMultiplier ("AlphaMultiplier", Color) = (2,1,3,0)
    _Turbulence_Tiling ("Turbulence_Tiling", Color) = (1,0,4,0)
    _BloomIntensity ("BloomIntensity", Float) = 1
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
        // 变体来源: FireParticles_Amplify.p0.0.Vertex + FireParticles_Amplify.p0.4.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB1_17;
        float4 _uCB1_18;
        float4 _uCB1_19;
        float4 _uCB1_20;
        float4 _uCB2_0;
        cbuffer UnityPerFrame : register(b0)
        {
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
        Texture2D _t1;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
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
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[0] * i.position.x + i.position.y * _pad_cb0[1] + _pad_cb0[2] * i.position.z + _pad_cb0[3];
        	o.sv_position = _uCB1_17 * t0.x + t0.y * _uCB1_18 + _uCB1_19 * t0.z + _uCB1_20 * t0.w;
        	o.color = i.color;
        	o.texcoord = i.texcoord;
        	o.texcoord3 = float4(_pad_cb0[0].xyz * i.position.x + i.position.y * _pad_cb0[1].xyz + _pad_cb0[2].xyz * i.position.z + _pad_cb0[3].xyz * i.position.w, 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = float2(0.200000003, -0.600000024) * (_pad_cb0[4].y * _Time.y) + i.texcoord.xy * _pad_cb0[4].z;
        	float2 t1 = _t0.Sample(sampler_t0, t0).xy * _pad_cb0[4].w + i.texcoord.xy + _pad_cb0[5].xy;
        	float4 t2 = _t1.Sample(sampler_t1, t1) * _uCB2_0.x;
        	return float4(t2.xyz, (1 - min(pow(length(i.texcoord3.xyz - _pad_cb1[4].xyz) / _pad_cb0[5].w, _pad_cb0[6].x), 1)) * (t2.w * _pad_cb0[5].z)) * i.color;
        }
        
        ENDHLSL
    }
}
}
