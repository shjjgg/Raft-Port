// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('QUEUE', 'Transparent'), ('RenderType', 'Transparent')]
// subshader 0: 装配 2/2 个 pass
Shader "Raft/Port/Shader_Forge_ParticleShader"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("MainTex", 2D) = "white" {}
    _TintColor ("Color", Float) = 1
    _Softness ("Softness", Color) = (0,0,1,0)
    _LightOpacityPower ("LightOpacityPower", Color) = (1,1,10,0)
    _OpacityClamp ("OpacityClamp", Color) = (0,0,0.2,0)
    _OpacityMultiply ("OpacityMultiply", Color) = (1,1,10,0)
    _Fresnel_Exp ("Fresnel_Exp", Float) = 2
    _Fresnel ("Fresnel", Float) = 0
    _Cutoff ("Alpha cutoff", Color) = (0.5,0,1,0)
}

SubShader
{
    Tags { "RenderType"="Transparent" "Queue"="Transparent" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Shader_Forge_ParticleShader.p0.0.Vertex + Shader_Forge_ParticleShader.p0.8.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        cbuffer UnityPerCamera : register(b0)
        {
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixV : packoffset(c9);
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float2 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord3 : TEXCOORD3;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord3 : TEXCOORD3;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        float4x4 unity_ObjectToWorld;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float t0 = dot(_pad_cb1[4].xyz, i.normal);
        	float t1 = dot(_pad_cb1[5].xyz, i.normal);
        	float t2 = dot(_pad_cb1[6].xyz, i.normal);
        	float4 t3 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	float4 t4 = _pad_cb2[17] * t3.x + t3.y * _pad_cb2[18] + _pad_cb2[19] * t3.z;
        	float t5 = 0.5 * (_pad_cb2[20].w * t3.w + t4.w);
        	o.sv_position = _pad_cb2[20] * t3.w + t4;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = mul(i.position, unity_ObjectToWorld);
        	o.texcoord2 = normalize(float3(t0, t1, t2));
        	o.color = i.color;
        	o.texcoord3 = float4(t5 + 0.5 * (_pad_cb2[20].x * t3.w + t4.x), t5 + 0.5 * (_pad_cb2[20].y * t3.w + t4.y) * _pad_cb0[5].x, -(_pad_cb2[9].z * t3.x + t3.y * _pad_cb2[10].z + _pad_cb2[11].z * t3.z + _pad_cb2[12].z * t3.w), _pad_cb2[20].w * t3.w + t4.w);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = i.texcoord * _pad_cb0[3].xy + _pad_cb0[3].zw;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord3.xy / i.texcoord3.w).x;
        	float3 t2 = normalize(_pad_cb1[4].xyz - i.texcoord1.xyz);
        	float4 t3 = _t1.Sample(sampler_t1, t0) * i.color;
        	float t4 = clamp(pow(0.333333343 * (_pad_cb0[2].x + _pad_cb0[2].y + _pad_cb0[2].z), _pad_cb0[5].y), _pad_cb0[5].z, 1) * (saturate((max(1 / (_pad_cb1[7].z * t1 + _pad_cb1[7].w) - _pad_cb1[5].y, 0) - max(i.texcoord3.z - _pad_cb1[5].y, 0)) / _pad_cb0[5].x) * (t3.w * _pad_cb0[4].w)) * _pad_cb0[5].w;
        	return float4(t3.xyz * _pad_cb0[4].xyz, saturate(lerp(t4, t4 * pow(1 - max(dot(normalize(i.texcoord2), t2), 0), _pad_cb0[6].x), _pad_cb0[6].y)));
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD_DELTA"
        ZWrite Off
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Shader_Forge_ParticleShader.p0.12.Vertex + Shader_Forge_ParticleShader.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB3_10;
        float4 _uCB3_11;
        float4 _uCB3_12;
        float4 _uCB3_17;
        float4 _uCB3_18;
        float4 _uCB3_19;
        float4 _uCB3_20;
        float4 _uCB3_9;
        cbuffer UnityPerCamera : register(b0)
        {
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float2 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float t0 = dot(_pad_cb2[4].xyz, i.normal);
        	float t1 = dot(_pad_cb2[5].xyz, i.normal);
        	float t2 = dot(_pad_cb2[6].xyz, i.normal);
        	float4 t3 = _pad_cb2[0] * i.position.x + i.position.y * _pad_cb2[1] + _pad_cb2[2] * i.position.z;
        	float4 t4 = t3 + _pad_cb2[3];
        	float4 t5 = _uCB3_17 * t4.x + t4.y * _uCB3_18 + _uCB3_19 * t4.z;
        	float t6 = 0.5 * (_uCB3_20.w * t4.w + t5.w);
        	o.sv_position = _uCB3_20 * t4.w + t5;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = _pad_cb2[3] * i.position.w + t3;
        	o.texcoord2 = normalize(float3(t0, t1, t2));
        	o.color = i.color;
        	o.texcoord3 = float4(t6 + 0.5 * (_uCB3_20.x * t4.w + t5.x), t6 + 0.5 * (_uCB3_20.y * t4.w + t5.y) * _pad_cb1[5].x, -(_uCB3_9.z * t4.x + t4.y * _uCB3_10.z + _uCB3_11.z * t4.z + _uCB3_12.z * t4.w), _uCB3_20.w * t4.w + t5.w);
        	o.texcoord4 = _pad_cb0[2].xyz * (_pad_cb2[3].x * i.position.w + t3.x) + (_pad_cb2[3].y * i.position.w + t3.y) * _pad_cb0[3].xyz + _pad_cb0[4].xyz * (_pad_cb2[3].z * i.position.w + t3.z) + _pad_cb0[5].xyz * (_pad_cb2[3].w * i.position.w + t3.w);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return 0;
        }
        
        ENDHLSL
    }
}
}
