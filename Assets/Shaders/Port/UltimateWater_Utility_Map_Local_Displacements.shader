// subshader 0 tags: [('CustomType', 'Water')]
// subshader 0: 装配 1/1 个 pass
// subshader 1 tags: [('CustomType', 'Water')]
// subshader 1: 装配 1/1 个 pass
// subshader 2 tags: [('CustomType', 'Water')]
// subshader 2: 装配 1/1 个 pass
Shader "UltimateWater/Utility/Map Local Displacements"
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
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_Map_Local_Displacements.p0.0.Vertex + UltimateWater_Utility_Map_Local_Displacements.p0.8.Fragment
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
        	float3 texcoord : TEXCOORD;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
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
        	float3 t13 = t8 + t12;
        	float3 t14 = t13 * _pad_cb0[11].w + t0;
        	o.sv_position = _pad_cb3[17] * t14.x + t14.y * _pad_cb3[18] + _pad_cb3[19] * t14.z + _pad_cb3[20] * t4;
        	o.texcoord = t13 * _pad_cb0[11].w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return float4(i.texcoord, 1);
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
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_Map_Local_Displacements.p0.0.Vertex + UltimateWater_Utility_Map_Local_Displacements.p0.8.Fragment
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
        	float3 texcoord : TEXCOORD;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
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
        	float3 t13 = t8 + t12;
        	float3 t14 = t13 * _pad_cb0[11].w + t0;
        	o.sv_position = _pad_cb3[17] * t14.x + t14.y * _pad_cb3[18] + _pad_cb3[19] * t14.z + _pad_cb3[20] * t4;
        	o.texcoord = t13 * _pad_cb0[11].w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return float4(i.texcoord, 1);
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
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_Map_Local_Displacements.p0.16.Vertex + UltimateWater_Utility_Map_Local_Displacements.p0.8.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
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
        	float3 texcoord : TEXCOORD;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * position.x + position.y * _pad_cb1[1] + _pad_cb1[2] * position.z + _pad_cb1[3] * position.w;
        	float2 t1 = t0.xz + _pad_cb0[11].xz;
        	float4 t2 = t1.xyxy * _pad_cb0[8].wwyy;
        	float2 t3 = t1 * _pad_cb0[8].x;
        	float2 t4 = (t0.xz + _pad_cb0[11].xz) * _pad_cb0[8].z;
        	float3 t5 = _t0.SampleLevel(sampler_t0, t3, 0).xyz;
        	float3 t6 = _t1.SampleLevel(sampler_t1, t2.zw, 0).xyz;
        	float3 t7 = _t2.SampleLevel(sampler_t2, t4, 0).xyz;
        	float3 t8 = _t3.SampleLevel(sampler_t3, t2.xy, 0).xyz;
        	float3 t9 = t6 + t5 + t7 + t8;
        	float3 t10 = t9 * _pad_cb0[11].w + t0.xyz;
        	o.sv_position = _uCB2_17 * t10.x + t10.y * _uCB2_18 + _uCB2_19 * t10.z + _uCB2_20 * t0.w;
        	o.texcoord = t9 * _pad_cb0[11].w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return float4(i.texcoord, 1);
        }
        
        ENDHLSL
    }
}
}
