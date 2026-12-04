// subshader 0 tags: []
// subshader 0 pass 2 (Spectrumx3) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (Directional Spectrum (Simple)) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 4 (Add Spectrum) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 5 (Animate Displacements) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 6 (Directional Spectrum (Complex)) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 2/7 个 pass
Shader "UltimateWater/Spectrum/Water Spectrum"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _TileSizeLookup ("_TileSizeLookup", 2D) = "white" {}
    _Gravity ("_Gravity", Float) = 9.81
    _PlaneSizeInv ("_PlaneSizeInv", Float) = 0.01
    _TargetResolution ("_TargetResolution", Range(0, 1)) = 256
    _LoopDuration ("_LoopDuration", Float) = 10
}

SubShader
{
    LOD 0
    Pass
    {
        Name "Spectrum"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.0.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.2.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_TexelSize;
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 2 * (-0.5 * _pad_cb0[3].xy + i.texcoord);
        	o.texcoord1 = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = step(0.5, i.texcoord1.y);
        	float t1 = step(0.5, i.texcoord1.x);
        	float3 t2 = _t0.Sample(sampler_t0, float2(t1, t0)).xyz;
        	float t3 = sqrt(length(6.28318548 * ((frac(i.texcoord + 0.5) - 0.5) * (t2.z * _pad_cb0[2].zw))) * _pad_cb0[2].y) * _pad_cb0[2].x;
        	float t4 = sin(t3);
        	float t5 = cos(t3);
        	float2 t6 = t2.xy - i.texcoord1 + _pad_cb0[3].xy;
        	float2 t7 = _t1.Sample(sampler_t1, i.texcoord1).xy;
        	float2 t8 = floor(2 * t6);
        	float2 t9 = float2(t1 != t8.x ? i.texcoord1.x : t6.x, t0 != t8.y ? i.texcoord1.y : t6.y);
        	float2 t10 = _t1.Sample(sampler_t1, t9).xy;
        	float2 t11 = t7 - t10;
        	float2 t12 = t7 + t10;
        	return float4(t12.x * t5 - t4 * t12.y, t11.x * t4 + t5 * t11.y, 0, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Animate Normal"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.10.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.12.Fragment
        float4 _pad_cb0[64];
        float4 _uCB1_17;
        float4 _uCB1_18;
        float4 _uCB1_19;
        float4 _uCB1_20;
        float4 _MainTex_TexelSize;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[0] * i.position.x + i.position.y * _pad_cb0[1] + _pad_cb0[2] * i.position.z + _pad_cb0[3];
        	o.sv_position = _uCB1_17 * t0.x + t0.y * _uCB1_18 + _uCB1_19 * t0.z + _uCB1_20 * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return _t0.Sample(sampler_t0, i.texcoord) * _pad_cb0[4].x;
        }
        
        ENDHLSL
    }
}
}
