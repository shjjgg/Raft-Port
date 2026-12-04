// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
// subshader 1 tags: []
// subshader 1: 装配 1/1 个 pass
Shader "UltimateWater/Deferred/FinalColorMix"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Deferred_FinalColorMix.p0.0.Vertex + UltimateWater_Deferred_FinalColorMix.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _WorldSpaceCameraPos;
        float4 _ZBufferParams;
        float4 _EdgeBlendFactorInv;
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t7;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	o.sv_position = i.position;
        	o.texcoord = float4(i.texcoord, 0, 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.SampleLevel(sampler_t0, i.texcoord.xy, i.texcoord.w).x;
        	float t1 = _t1.SampleLevel(sampler_t1, i.texcoord.xy, i.texcoord.w).x;
        	if (t1 < t0) {
        		float4 t2 = _pad_cb0[53] * (2 * i.texcoord.x - 1) - (2 * i.texcoord.y - 1) * _pad_cb0[54] + _pad_cb0[55] * t0 + _pad_cb0[56];
        		float3 t3 = _pad_cb1[4].xyz - t2.xyz / t2.w;
        		float t4 = 1 / (_pad_cb1[7].z * t0 + _pad_cb1[7].w);
        		float t5 = saturate(abs(1 / (_pad_cb1[7].z * t1 + _pad_cb1[7].w) - t4) * (0.600000024 * _pad_cb2[6].x));
        		float2 t6 = _t2.SampleLevel(sampler_t2, i.texcoord.xy, i.texcoord.w).xw;
        		float2 t7 = float2(t6.y, 0.125);
        		float3 t8 = _t3.SampleLevel(sampler_t3, i.texcoord.xy, i.texcoord.w).xyz;
        		float4 t9 = _t4.SampleLevel(sampler_t4, i.texcoord.xy, i.texcoord.w);
        		float3 t10 = 2 * t9.xyz - 1;
        		float t11 = max(dot(t10, normalize(t3)), 0);
        		float t12 = -t11 * t11 + 1;
        		bool t13 = t12 > 0.562500238 && t9.w < 0.5;
        		float4 t14 = _t5.SampleLevel(sampler_t5, t7, 0);
        		float t15 = 0.0399999991 * t14.w;
        		float2 t16 = t10.xz * t15;
        		float t17 = _t1.SampleLevel(sampler_t1, t16 + i.texcoord.xy, i.texcoord.w).x;
        		float t18 = saturate(4 * (1 / (_pad_cb1[7].z * t17 + _pad_cb1[7].w) - t4));
        		float2 t19 = t16 * t18 + i.texcoord.xy;
        		float t20 = _t1.SampleLevel(sampler_t1, t19, i.texcoord.w).x;
        		float t21 = 1 / (_pad_cb1[7].z * t20 + _pad_cb1[7].w) - t4;
        		float3 t22 = _t6.SampleLevel(sampler_t6, i.texcoord.xy, i.texcoord.w).xyz;
        		float3 t23 = _t6.SampleLevel(sampler_t6, t19, i.texcoord.w).xyz;
        		float3 t24 = _t7.SampleLevel(sampler_t7, i.texcoord.xy, i.texcoord.w).xyz;
        		float4 t25 = t9.w < 0.5 ? float4(0.562500238 >= t12 ? sqrt(-1.77777696 * t12 + 1) : t11, 0.0204000007, 0.0204000007, 0.0204000007) : float4(t11, t8);
        		float t26 = 1 - t25.x;
        		float t27 = t26 * t26;
        		float t28 = t26 * (t27 * t27);
        		return float4(lerp(t22, (t13 ? 0 : 1 - lerp(t25.yzw, 1, t28)) * (t9.w < 0.5 ? t23 : t23 * (t21 < 0 ? 0 : exp(t21 * -t14.xyz))) * t6.x + t24, t5), 1);
        	} else {
        		return _t6.SampleLevel(sampler_t6, i.texcoord.xy, i.texcoord.w);
        	}
        }
        
        ENDHLSL
    }
}
SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Deferred_FinalColorMix.p0.0.Vertex + UltimateWater_Deferred_FinalColorMix.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _WorldSpaceCameraPos;
        float4 _ZBufferParams;
        float4 _EdgeBlendFactorInv;
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t7;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	o.sv_position = i.position;
        	o.texcoord = float4(i.texcoord, 0, 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.SampleLevel(sampler_t0, i.texcoord.xy, i.texcoord.w).x;
        	float t1 = _t1.SampleLevel(sampler_t1, i.texcoord.xy, i.texcoord.w).x;
        	if (t1 < t0) {
        		float4 t2 = _pad_cb0[53] * (2 * i.texcoord.x - 1) - (2 * i.texcoord.y - 1) * _pad_cb0[54] + _pad_cb0[55] * t0 + _pad_cb0[56];
        		float3 t3 = _pad_cb1[4].xyz - t2.xyz / t2.w;
        		float t4 = 1 / (_pad_cb1[7].z * t0 + _pad_cb1[7].w);
        		float t5 = saturate(abs(1 / (_pad_cb1[7].z * t1 + _pad_cb1[7].w) - t4) * (0.600000024 * _pad_cb2[6].x));
        		float2 t6 = _t2.SampleLevel(sampler_t2, i.texcoord.xy, i.texcoord.w).xw;
        		float2 t7 = float2(t6.y, 0.125);
        		float3 t8 = _t3.SampleLevel(sampler_t3, i.texcoord.xy, i.texcoord.w).xyz;
        		float4 t9 = _t4.SampleLevel(sampler_t4, i.texcoord.xy, i.texcoord.w);
        		float3 t10 = 2 * t9.xyz - 1;
        		float t11 = max(dot(t10, normalize(t3)), 0);
        		float t12 = -t11 * t11 + 1;
        		bool t13 = t12 > 0.562500238 && t9.w < 0.5;
        		float4 t14 = _t5.SampleLevel(sampler_t5, t7, 0);
        		float t15 = 0.0399999991 * t14.w;
        		float2 t16 = t10.xz * t15;
        		float t17 = _t1.SampleLevel(sampler_t1, t16 + i.texcoord.xy, i.texcoord.w).x;
        		float t18 = saturate(4 * (1 / (_pad_cb1[7].z * t17 + _pad_cb1[7].w) - t4));
        		float2 t19 = t16 * t18 + i.texcoord.xy;
        		float t20 = _t1.SampleLevel(sampler_t1, t19, i.texcoord.w).x;
        		float t21 = 1 / (_pad_cb1[7].z * t20 + _pad_cb1[7].w) - t4;
        		float3 t22 = _t6.SampleLevel(sampler_t6, i.texcoord.xy, i.texcoord.w).xyz;
        		float3 t23 = _t6.SampleLevel(sampler_t6, t19, i.texcoord.w).xyz;
        		float3 t24 = _t7.SampleLevel(sampler_t7, i.texcoord.xy, i.texcoord.w).xyz;
        		float4 t25 = t9.w < 0.5 ? float4(0.562500238 >= t12 ? sqrt(-1.77777696 * t12 + 1) : t11, 0.0204000007, 0.0204000007, 0.0204000007) : float4(t11, t8);
        		float t26 = 1 - t25.x;
        		float t27 = t26 * t26;
        		float t28 = t26 * (t27 * t27);
        		return float4(lerp(t22, (t13 ? 0 : 1 - lerp(t25.yzw, 1, t28)) * (t9.w < 0.5 ? t23 : t23 * (t21 < 0 ? 0 : exp(t21 * -t14.xyz))) * t6.x + t24, t5), 1);
        	} else {
        		return _t6.SampleLevel(sampler_t6, i.texcoord.xy, i.texcoord.w);
        	}
        }
        
        ENDHLSL
    }
}
}
