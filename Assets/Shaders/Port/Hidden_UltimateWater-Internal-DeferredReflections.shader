// subshader 0 tags: []
// subshader 0: 装配 2/2 个 pass
Shader "Hidden/UltimateWater-Internal-DeferredReflections"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _SrcBlend ("_SrcBlend", Float) = 1
    _DstBlend ("_DstBlend", Float) = 1
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        Blend Zero Zero
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Hidden_UltimateWater-Internal-DeferredReflections.p0.0.Vertex + Hidden_UltimateWater-Internal-DeferredReflections.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _ProjectionParams;
        float4 unity_SpecCube0_BoxMax;
        float4 unity_SpecCube0_BoxMin;
        float4 unity_SpecCube0_ProbePosition;
        float4 unity_SpecCube0_HDR;
        float4 unity_SpecCube1_ProbePosition;
        
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        TextureCube _t5;
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	float4 t1 = _pad_cb3[17] * t0.x + t0.y * _pad_cb3[18] + _pad_cb3[19] * t0.z;
        	float t2 = 0.5 * (_pad_cb3[20].w * t0.w + t1.w);
        	float3 t3 = _pad_cb3[9].xyz * t0.x + t0.y * _pad_cb3[10].xyz + _pad_cb3[11].xyz * t0.z;
        	float2 t4 = _pad_cb3[12].xy * t0.w + t3.xy;
        	o.sv_position = _pad_cb3[20] * t0.w + t1;
        	o.texcoord = float4(t2 + 0.5 * (_pad_cb3[20].x * t0.w + t1.x), t2 + 0.5 * (_pad_cb3[20].y * t0.w + t1.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t0.w + t1.zw);
        	o.texcoord1 = float3(_pad_cb0[4].x * (i.normal.xy - t4) - t4, lerp(_pad_cb3[12].z * t0.w + t3.z, i.normal.z, _pad_cb0[4].x));
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t6 = i.texcoord.xy / i.texcoord.w;
        	float t7 = 1 / (_pad_cb0[7].x * _t0.Sample(sampler_t0, t6).x + _pad_cb0[7].y);
        	float3 t8 = t7 * (_pad_cb0[5].z / i.texcoord1.z * i.texcoord1);
        	float t9 = _t1.Sample(sampler_t1, t6).w;
        	float3 t5 = normalize(2 * _t3.Sample(sampler_t3, t6).xyz - 1);
        	float3 t10 = _t4.SampleLevel(sampler_t4, float2(t9, 0.375), 0).xyz;
        	float t2 = _t2.Sample(sampler_t2, t6).x;
        	float t1 = _t2.Sample(sampler_t2, t6).y;
        	float t0 = _t2.Sample(sampler_t2, t6).z;
        	float t11 = _t2.Sample(sampler_t2, t6).w;
        	float3 t3 = _pad_cb1[18].xyz * t8.x + t8.y * _pad_cb1[19].xyz + _pad_cb1[20].xyz * t8.z + _pad_cb1[21].xyz;
        	float t12 = 1 - max(t0, max(t1, t2));
        	float3 t4 = normalize(t3 - _pad_cb0[4].xyz);
        	float3 t13 = float3(reflect(t4, t5).x, abs(reflect(t4, t5).y), reflect(t4, t5).z);
        	if (_pad_cb2[2].w > 0) {
        		float3 t14 = normalize(t13);
        		float3 t15 = t14 > 0 ? (unity_SpecCube0_BoxMax.xyz + _pad_cb2[6].w - t3) / t14 : (_pad_cb2[1].xyz - _pad_cb2[6].w - t3) / t14;
        		float t16 = min(t15.z, min(t15.y, t15.x));
        		t13 = t3 - _pad_cb2[2].xyz + t14 * t16;
        	}
        	float t17 = 1 - abs(dot(t5, -t4));
        	float t18 = t17 * t17;
        	float t19 = t17 * (t18 * t18);
        	float t20 = saturate(t11 - t12 + 1);
        	float t21 = 1 - t11;
        	float t22 = 7 * (t21 * (-0.699999988 * t21 + 1.70000005));
        	float t23 = 1 / (t21 * t21 * (t21 * t21) + 1);
        	float4 t24 = _t5.SampleLevel(sampler_t5, t13, t22);
        	float t25 = pow(_pad_cb2[3].w * (t24.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t26 = t24.xyz * t25 * t23;
        	return float4(t10.x * (t26.x * lerp(t2, t20, t19)), t10.y * (t26.y * lerp(t1, t20, t19)), t10.z * (t26.z * lerp(t0, t20, t19)), saturate(1 - length(max(max(_pad_cb2[1].xyz - t3, t3 - unity_SpecCube0_BoxMax.xyz), 0)) / _pad_cb2[6].w));
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Blend Zero Zero
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Hidden_UltimateWater-Internal-DeferredReflections.p0.2.Vertex + Hidden_UltimateWater-Internal-DeferredReflections.p0.4.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _ProjectionParams;
        
        
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float4 t1 = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z;
        	float t2 = 0.5 * (_pad_cb2[20].w * t0.w + t1.w);
        	o.texcoord = t2 + 0.5 * float2(_pad_cb2[20].x * t0.w + t1.x, (_pad_cb2[20].y * t0.w + t1.y) * _pad_cb0[5].x);
        	o.sv_position = _pad_cb2[20] * t0.w + t1;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return exp2(-_t0.Sample(sampler_t0, i.texcoord));
        }
        
        ENDHLSL
    }
}
}
