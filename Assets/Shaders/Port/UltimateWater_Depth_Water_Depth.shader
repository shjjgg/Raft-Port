// subshader 0 tags: []
// subshader 0: 装配 2/2 个 pass
// subshader 1 tags: []
// subshader 1 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 1: 装配 0/1 个 pass
Shader "UltimateWater/Depth/Water Depth"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _LocalDisplacementMap ("_LocalDisplacementMap", 2D) = "black" {}
    _WaterTileSizeInv ("_WaterTileSizeInv", Range(0, 1)) = 180
    _SurfaceOffset ("_SurfaceOffset", Range(0, 1)) = 0
    _WaterId ("_WaterId", Range(0, 1)) = 128
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite On
        ZTest Less
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Depth_Water_Depth.p0.0.Vertex + UltimateWater_Depth_Water_Depth.p0.4.Fragment
        float4 _uCB0_11;
        float4 _uCB0_6;
        float4 _uCB0_8;
        float4 _uCB1_4;
        float4 _uCB1_5;
        float4 _uCB2_0;
        float4 _uCB2_1;
        float4 _uCB2_2;
        float4 _uCB2_3;
        float4 _uCB3_17;
        float4 _uCB3_18;
        float4 _uCB3_19;
        float4 _uCB3_20;
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t8 = _uCB2_0 * position.x + position.y * _uCB2_1 + _uCB2_2 * position.z;
        	float3 t0 = _uCB2_3.xyz * position.w + t8.xyz;
        	float t2 = length(_uCB1_4.xyz - t0);
        	float4 t3 = t0.xzxz + _uCB0_11.xzxz;
        	float t4 = _uCB2_3.w * position.w + t8.w;
        	float3 t1 = 1 - saturate((t2 * _uCB0_8.xyz - 1) * _uCB0_6.x);
        	float4 t5 = t3 * _uCB0_8.zzww;
        	float4 t6 = t3.zwzw * _uCB0_8.xxyy;
        	float3 t7 = 1 / t1 - 1;
        	float3 t9;
        	if (t1.x >= 0.0500000007) {
        		float3 t10 = _t0.SampleLevel(sampler_t0, t6.xy, t7.x).xyz;
        		t9 = t1.x * t10;
        	} else {
        		t9 = 0;
        	}
        	if (t1.y >= 0.0500000007) {
        		float3 t11 = _t1.SampleLevel(sampler_t1, t6.zw, t7.y).xyz;
        		t9 = t9 + t11 * t1.y;
        	}
        	if (t1.z >= 0.0500000007) {
        		float3 t12 = _t2.SampleLevel(sampler_t2, t5.xy, t7.z).xyz;
        		t9 = t9 + t12 * t1.z;
        	}
        	float3 t13 = _t3.SampleLevel(sampler_t3, t5.zw, 0).xyz;
        	float3 t14 = (t13 + t9) * _uCB0_11.w;
        	float3 t15 = t0 + t14;
        	float4 t16 = _uCB3_17 * t15.x + t15.y * _uCB3_18 + _uCB3_19 * t15.z;
        	float t17 = 0.5 * (_uCB3_20.w * t4 + t16.w);
        	o.sv_position = _uCB3_20 * t4 + t16;
        	o.texcoord = float4(t17 + 0.5 * (_uCB3_20.x * t4 + t16.x), t17 + 0.5 * (_uCB3_20.y * t4 + t16.y) * _uCB1_5.x, _uCB3_20.zw * t4 + t16.zw);
        	o.texcoord1 = t15;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0 = i.texcoord1.xzxz + _uCB0_11.xzxz;
        	float4 t1 = t0.zwzw * _uCB0_8.xxyy;
        	float4 t2 = t0 * _uCB0_8.zzww;
        	float2 t3 = 0;
        	for (int t4 = 0; t4 < 3; t4 = t4 + 1) {
        		float2 t5 = _t0.SampleLevel(sampler_t0, t1.xy, 0).xz;
        		float2 t6 = _t1.SampleLevel(sampler_t1, t1.zw, 0).xz;
        		float2 t7 = _t2.SampleLevel(sampler_t2, t2.xy, 0).xz;
        		float2 t8 = _t3.SampleLevel(sampler_t3, t2.zw, 0).xz;
        		t3 = t6 + t8 + (t5 + t7) - t3;
        		t1 = t1 - t3.xyxy * _uCB0_8.xxyy;
        		t2 = t2 - t3.xyxy * _uCB0_8.zzww;
        	}
        	float4 t9 = float4(_t0.SampleLevel(sampler_t0, t1.xy, 0).y, _t1.SampleLevel(sampler_t1, t1.zw, 0).y, _t2.SampleLevel(sampler_t2, t2.xy, 0).y, _t3.SampleLevel(sampler_t3, t2.zw, 0).y);
        	if (t9.x + t9.y + t9.z + t9.w + _uCB0_11.y + 0.0399999991 < i.texcoord1.y) {
        		discard;
        	}
        	return i.texcoord.z / i.texcoord.w;
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite On
        ZTest Less
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Depth_Water_Depth.p0.8.Vertex + UltimateWater_Depth_Water_Depth.p0.24.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float _DetailFadeFactor;
        float4 _WaterTileSizeInv;
        float4 _SurfaceOffset;
        
        
        
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(position, (float4x3)unity_ObjectToWorld);
        	float t2 = length(_pad_cb1[4].xyz - t0);
        	float4 t3 = t0.xzxz + _pad_cb0[11].xzxz;
        	float t4 = dot(float4(unity_ObjectToWorld[0].w, unity_ObjectToWorld[1].w, unity_ObjectToWorld[2].w, unity_ObjectToWorld[3].w), position);
        	float3 t1 = 1 - saturate((t2 * _pad_cb0[8].xyz - 1) * _pad_cb0[6].x);
        	float4 t5 = t3 * _pad_cb0[8].zzww;
        	float4 t6 = t3.zwzw * _pad_cb0[8].xxyy;
        	float3 t7 = 1 / t1 - 1;
        	float3 t8;
        	if (t1.x >= 0.0500000007) {
        		float3 t9 = _t0.SampleLevel(sampler_t0, t6.xy, t7.x).xyz;
        		t8 = t1.x * t9;
        	} else {
        		t8 = 0;
        	}
        	if (t1.y >= 0.0500000007) {
        		float3 t10 = _t1.SampleLevel(sampler_t1, t6.zw, t7.y).xyz;
        		t8 = t8 + t10 * t1.y;
        	}
        	if (t1.z >= 0.0500000007) {
        		float3 t11 = _t2.SampleLevel(sampler_t2, t5.xy, t7.z).xyz;
        		t8 = t8 + t11 * t1.z;
        	}
        	float3 t12 = _t3.SampleLevel(sampler_t3, t5.zw, 0).xyz;
        	float3 t13 = (t12 + t8) * _pad_cb0[11].w + t0;
        	float4 t14 = _pad_cb3[17] * t13.x + t13.y * _pad_cb3[18] + _pad_cb3[19] * t13.z;
        	float t15 = 0.5 * (_pad_cb3[20].w * t4 + t14.w);
        	o.sv_position = _pad_cb3[20] * t4 + t14;
        	o.texcoord = float4(t15 + 0.5 * (_pad_cb3[20].x * t4 + t14.x), t15 + 0.5 * (_pad_cb3[20].y * t4 + t14.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t4 + t14.zw);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	if (_t0.Sample(sampler_t0, i.texcoord.xy / i.texcoord.w).w - 0.00600000005 < 0 && fmod(_t0.Sample(sampler_t0, i.texcoord.xy / i.texcoord.w).x, _pad_cb0[13].z) >= _pad_cb0[13].y && i.texcoord.z / i.texcoord.w >= _t0.Sample(sampler_t0, i.texcoord.xy / i.texcoord.w).y && _t0.Sample(sampler_t0, i.texcoord.xy / i.texcoord.w).z >= i.texcoord.z / i.texcoord.w) {
        		discard;
        	}
        	return i.texcoord.z / i.texcoord.w;
        }
        
        ENDHLSL
    }
}
SubShader
{
    LOD 0
}
}
