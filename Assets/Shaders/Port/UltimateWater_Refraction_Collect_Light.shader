// subshader 0 tags: [('CustomType', 'Water'), ('QUEUE', 'Geometry'), ('RenderType', 'Opaque')]
// subshader 0: 装配 2/2 个 pass
// subshader 1 tags: [('CustomType', 'Water'), ('QUEUE', 'Geometry'), ('RenderType', 'Opaque')]
// subshader 1: 装配 2/2 个 pass
Shader "Raft/Port/UltimateWater_Refraction_Collect_Light"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
}

SubShader
{
    Tags { "RenderType"="Opaque" "Queue"="Geometry" }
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
        // 变体来源: UltimateWater_Refraction_Collect_Light.p0.0.Vertex + UltimateWater_Refraction_Collect_Light.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _LocalMapsCoords;
        float _DetailFadeFactor;
        float4 _WaterTileSizeInv;
        float4 _SurfaceOffset;
        row_major float4x4 _WaterProjectorVP;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        cbuffer UnityLighting : register(b1)
        {
        };
        
        cbuffer Water : register(b2)
        {
        	float4 _FoamParameters : packoffset(c7);
        	float _FoamShoreIntensity : packoffset(c8);
        	float2 _FoamTiling : packoffset(c8.y);
        	float _FoamNormalScale : packoffset(c9.w);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(position, (float4x3)unity_ObjectToWorld);
        	float4 t9 = _pad_cb0[12] * t0.x + t0.y * _pad_cb0[13] + _pad_cb0[14] * t0.z;
        	float t3 = length(_pad_cb1[4].xyz - t0);
        	float4 t4 = t0.xzxz + _pad_cb0[11].xzxz;
        	float t2 = dot(float4(unity_ObjectToWorld[0].w, unity_ObjectToWorld[1].w, unity_ObjectToWorld[2].w, unity_ObjectToWorld[3].w), position);
        	float3 t1 = 1 - saturate((t3 * _pad_cb0[8].xyz - 1) * _pad_cb0[6].x);
        	float4 t5 = t4 * _pad_cb0[8].zzww;
        	float4 t6 = t4.zwzw * _pad_cb0[8].xxyy;
        	float3 t7 = 1 / t1 - 1;
        	float2 t8 = _pad_cb0[15].zw * t2 + t9.zw;
        	o.texcoord.xy = 0.5 * t8.y + 0.5 * float2(_pad_cb0[15].x * t2 + t9.x, (_pad_cb0[15].y * t2 + t9.y) * _pad_cb1[5].x);
        	float3 t10;
        	if (t1.x >= 0.0500000007) {
        		float3 t11 = _t0.SampleLevel(sampler_t0, t6.xy, t7.x).xyz;
        		t10 = t1.x * t11;
        	} else {
        		t10 = 0;
        	}
        	if (t1.y >= 0.0500000007) {
        		float3 t12 = _t1.SampleLevel(sampler_t1, t6.zw, t7.y).xyz;
        		t10 = t10 + t12 * t1.y;
        	}
        	if (t1.z >= 0.0500000007) {
        		float3 t13 = _t2.SampleLevel(sampler_t2, t5.xy, t7.z).xyz;
        		t10 = t10 + t13 * t1.z;
        	}
        	float3 t14 = _t3.SampleLevel(sampler_t3, t5.zw, 0).xyz;
        	float3 t15 = t10 + t14;
        	o.sv_position = _pad_cb3[17] * (t15.x * _pad_cb0[11].w + t0.x) + (t15.y * _pad_cb0[11].w + t0.y) * _pad_cb3[18] + _pad_cb3[19] * (t15.z * _pad_cb0[11].w + t0.z) + _pad_cb3[20] * t2;
        	o.texcoord.zw = t8;
        	o.texcoord1 = 0;
        	o.texcoord2 = (t15.xz * _pad_cb0[11].w + t0.xz) * _pad_cb0[5].z + _pad_cb0[5].xy;
        	o.texcoord3 = t6;
        	o.texcoord4 = t15 * _pad_cb0[11].w + t0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = i.texcoord.xy / i.texcoord.w;
        	float2 t1 = i.texcoord3.xy * _pad_cb2[8].yz;
        	float t2 = _t0.Sample(sampler_t0, t0 / i.texcoord.w).x;
        	float t3 = min(1 - (1 - exp2(-0.0288539007 * t2)), 1);
        	float2 t4 = _t0.Sample(sampler_t0, t0).xy;
        	float t5 = _t1.Sample(sampler_t1, 0.773100019 * t1).y;
        	float t6 = _t1.Sample(sampler_t1, t1).x;
        	float t7 = saturate(t4.x * saturate(dot(float3(t6, t5, 0.899999976), saturate(float3(3.33333325, 1.81818175, 5) * (t4.x - float3(0, 0.25, 0.800000012))))) + t6 * ((1 + _pad_cb2[7].z) * _pad_cb2[8].x) + t4.y) * _pad_cb2[9].w;
        	float2 t8 = t7 * (2 * _t2.Sample(sampler_t2, t1).yw - 1);
        	float t9 = length(float3(t8.y, 1, t8.x));
        	float2 t10 = t8 / t9;
        	float t11 = _WorldSpaceLightPos0.y / t9;
        	float t12 = max(0.5 * max(-t10.y * _WorldSpaceLightPos0.x + t11 - t10.x * _WorldSpaceLightPos0.z, 0), 0.899999976 * max(t10.y * _WorldSpaceLightPos0.x + t11 + t10.x * _WorldSpaceLightPos0.z, 0));
        	float t13 = -t12 * t3 + 1;
        	float t14 = t13 * t13;
        	float t15 = _pad_cb0[61].y * ((t14 * t14 * t13 + 1) * (t3 * t12) - 1) + 1;
        	return float4(t15 * _pad_cb0[2].xyz, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Refraction_Collect_Light.p0.24.Vertex + UltimateWater_Refraction_Collect_Light.p0.50.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb4[64];
        float4 _LocalMapsCoords;
        float _DetailFadeFactor;
        float4 _WaterTileSizeInv;
        float4 _SurfaceOffset;
        row_major float4x4 _WaterProjectorVP;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityLighting : register(b2)
        {
        };
        
        cbuffer UnityPerDraw : register(b3)
        {
        };
        
        cbuffer UnityPerFrame : register(b4)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float3 texcoord6 : TEXCOORD6;
        };
        cbuffer Water : register(b2)
        {
        	float4 _FoamParameters : packoffset(c7);
        	float _FoamShoreIntensity : packoffset(c8);
        	float2 _FoamTiling : packoffset(c8.y);
        	float _FoamNormalScale : packoffset(c9.w);
        	float4 _FoamSpecularColor : packoffset(c11);
        	float _LightSmoothnessMul : packoffset(c12.y);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float3 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(position, (float4x3)unity_ObjectToWorld);
        	float4 t9 = _pad_cb0[12] * t0.x + t0.y * _pad_cb0[13] + _pad_cb0[14] * t0.z;
        	float t3 = length(_pad_cb1[4].xyz - t0);
        	float4 t4 = t0.xzxz + _pad_cb0[11].xzxz;
        	float t2 = dot(float4(unity_ObjectToWorld[0].w, unity_ObjectToWorld[1].w, unity_ObjectToWorld[2].w, unity_ObjectToWorld[3].w), position);
        	float3 t1 = 1 - saturate((t3 * _pad_cb0[8].xyz - 1) * _pad_cb0[6].x);
        	float4 t5 = t4 * _pad_cb0[8].zzww;
        	float4 t6 = t4.zwzw * _pad_cb0[8].xxyy;
        	float3 t7 = 1 / t1 - 1;
        	float2 t8 = _pad_cb0[15].zw * t2 + t9.zw;
        	o.texcoord.xy = 0.5 * t8.y + 0.5 * float2(_pad_cb0[15].x * t2 + t9.x, (_pad_cb0[15].y * t2 + t9.y) * _pad_cb1[5].x);
        	float3 t10;
        	if (t1.x >= 0.0500000007) {
        		float3 t11 = _t0.SampleLevel(sampler_t0, t6.xy, t7.x).xyz;
        		t10 = t1.x * t11;
        	} else {
        		t10 = 0;
        	}
        	if (t1.y >= 0.0500000007) {
        		float3 t12 = _t1.SampleLevel(sampler_t1, t6.zw, t7.y).xyz;
        		t10 = t10 + t12 * t1.y;
        	}
        	if (t1.z >= 0.0500000007) {
        		float3 t13 = _t2.SampleLevel(sampler_t2, t5.xy, t7.z).xyz;
        		t10 = t10 + t13 * t1.z;
        	}
        	float3 t14 = _t3.SampleLevel(sampler_t3, t5.zw, 0).xyz;
        	float3 t15 = (t14 + t10) * _pad_cb0[11].w;
        	o.sv_position = _pad_cb4[17] * (t15.x + t0.x) + (t15.y + t0.y) * _pad_cb4[18] + _pad_cb4[19] * (t15.z + t0.z) + _pad_cb4[20] * t2;
        	o.texcoord.zw = t8;
        	o.texcoord1 = 0;
        	o.texcoord2 = (t15.xz + t0.xz) * _pad_cb0[5].z + _pad_cb0[5].xy;
        	o.texcoord3 = t6;
        	o.texcoord4 = t0 + t15;
        	o.texcoord5 = -(t15 + t0) * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	o.texcoord6 = _pad_cb0[60].xyz * (t15.x + t0.x) + (t15.y + t0.y) * _pad_cb0[61].xyz + _pad_cb0[62].xyz * (t15.z + t0.z) + _pad_cb0[63].xyz * t2;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = i.texcoord3.xy * _pad_cb2[8].yz;
        	float t1 = _t0.Sample(sampler_t0, dot(i.texcoord6, i.texcoord6)).x;
        	float3 t2 = normalize(i.texcoord5);
        	float t3 = max(t2.y, 0);
        	float t4 = (1 - t3) * (1 - t3);
        	float2 t5 = _t1.Sample(sampler_t1, i.texcoord.xy / i.texcoord.w).xy;
        	float t6 = _t2.Sample(sampler_t2, 0.773100019 * t0).y;
        	float t7 = _t2.Sample(sampler_t2, t0).x;
        	float t8 = saturate(t5.x * saturate(dot(float3(t7, t6, 0.899999976), saturate(float3(3.33333325, 1.81818175, 5) * (t5.x - float3(0, 0.25, 0.800000012))))) + t7 * ((1 + _pad_cb2[7].z) * _pad_cb2[8].x) + t5.y);
        	float t9 = -lerp(_pad_cb0[58].y, _pad_cb2[11].w, t8) * _pad_cb2[12].y + 1;
        	float t10 = t8 * _pad_cb2[9].w;
        	float3 t11 = normalize(i.texcoord4 - _pad_cb1[4].xyz + t2);
        	float t12 = max(dot(t2, t11), 0);
        	float t13 = t12 * t12;
        	float t14 = dot((float2)t13, (float2)t9) - 0.5;
        	float t15 = t3 * ((0.100000001 * t14 + 1) * (t14 * ((1 - t3) * (t4 * t4)) + 1));
        	return float4(t15 * (t1 * _pad_cb0[2].xyz), 1 / length(float3(t10 * (2 * _t3.Sample(sampler_t3, t0).w - 1), 1, t10 * (2 * _t3.Sample(sampler_t3, t0).y - 1))));
        }
        
        ENDHLSL
    }
}
SubShader
{
    Tags { "RenderType"="Opaque" "Queue"="Geometry" }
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
        // 变体来源: UltimateWater_Refraction_Collect_Light.p0.76.Vertex + UltimateWater_Refraction_Collect_Light.p0.92.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _LocalMapsCoords;
        float _DetailFadeFactor;
        float4 _WaterTileSizeInv;
        float4 _SurfaceOffset;
        row_major float4x4 _WaterProjectorVP;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        cbuffer UnityLighting : register(b1)
        {
        };
        
        cbuffer Water : register(b2)
        {
        	float4 _FoamParameters : packoffset(c7);
        	float _FoamShoreIntensity : packoffset(c8);
        	float2 _FoamTiling : packoffset(c8.y);
        	float _FoamNormalScale : packoffset(c9.w);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(position, (float4x3)unity_ObjectToWorld);
        	float4 t9 = _pad_cb0[12] * t0.x + t0.y * _pad_cb0[13] + _pad_cb0[14] * t0.z;
        	float t3 = length(_pad_cb1[4].xyz - t0);
        	float4 t4 = t0.xzxz + _pad_cb0[11].xzxz;
        	float t2 = dot(float4(unity_ObjectToWorld[0].w, unity_ObjectToWorld[1].w, unity_ObjectToWorld[2].w, unity_ObjectToWorld[3].w), position);
        	float3 t1 = 1 - saturate((t3 * _pad_cb0[8].xyz - 1) * _pad_cb0[6].x);
        	float4 t5 = t4 * _pad_cb0[8].zzww;
        	float4 t6 = t4.zwzw * _pad_cb0[8].xxyy;
        	float3 t7 = 1 / t1 - 1;
        	float2 t8 = _pad_cb0[15].zw * t2 + t9.zw;
        	o.texcoord.xy = 0.5 * t8.y + 0.5 * float2(_pad_cb0[15].x * t2 + t9.x, (_pad_cb0[15].y * t2 + t9.y) * _pad_cb1[5].x);
        	float3 t10;
        	if (t1.x >= 0.0500000007) {
        		float3 t11 = _t0.SampleLevel(sampler_t0, t6.xy, t7.x).xyz;
        		t10 = t1.x * t11;
        	} else {
        		t10 = 0;
        	}
        	if (t1.y >= 0.0500000007) {
        		float3 t12 = _t1.SampleLevel(sampler_t1, t6.zw, t7.y).xyz;
        		t10 = t10 + t12 * t1.y;
        	}
        	if (t1.z >= 0.0500000007) {
        		float3 t13 = _t2.SampleLevel(sampler_t2, t5.xy, t7.z).xyz;
        		t10 = t10 + t13 * t1.z;
        	}
        	float3 t14 = _t3.SampleLevel(sampler_t3, t5.zw, 0).xyz;
        	float3 t15 = t10 + t14;
        	o.sv_position = _pad_cb3[17] * (t15.x * _pad_cb0[11].w + t0.x) + (t15.y * _pad_cb0[11].w + t0.y) * _pad_cb3[18] + _pad_cb3[19] * (t15.z * _pad_cb0[11].w + t0.z) + _pad_cb3[20] * t2;
        	o.texcoord.zw = t8;
        	o.texcoord1 = 0;
        	o.texcoord2 = (t15.xz * _pad_cb0[11].w + t0.xz) * _pad_cb0[5].z + _pad_cb0[5].xy;
        	o.texcoord3 = t6;
        	o.texcoord4 = t15 * _pad_cb0[11].w + t0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = i.texcoord3.xy * _pad_cb2[8].yz;
        	float2 t1 = i.texcoord.xy / i.texcoord.w;
        	float t2 = _t0.Sample(sampler_t0, t1 / i.texcoord.w).x;
        	float t3 = min(1 - (1 - exp2(-0.0288539007 * t2)), 1);
        	float2 t4 = _t0.Sample(sampler_t0, t1).xy;
        	float3 t5 = _t1.Sample(sampler_t1, t0).xyz;
        	float t6 = saturate(t4.x * saturate(t5.x * saturate(3.33333325 * t4.x) + t5.y * saturate(1.81818175 * (t4.x - 0.25)) + t5.z * saturate(5 * (t4.x - 0.800000012))) + (1 + _pad_cb2[7].z) * _pad_cb2[8].x * t5.x + t4.y) * _pad_cb2[9].w;
        	float2 t7 = t6 * (2 * _t2.Sample(sampler_t2, t0).yw - 1);
        	float t8 = length(float3(t7.y, 1, t7.x));
        	float2 t9 = t7 / t8;
        	float t10 = _WorldSpaceLightPos0.y / t8;
        	float t11 = max(0.5 * max(-t9.y * _WorldSpaceLightPos0.x + t10 - t9.x * _WorldSpaceLightPos0.z, 0), 0.899999976 * max(t9.y * _WorldSpaceLightPos0.x + t10 + t9.x * _WorldSpaceLightPos0.z, 0));
        	float t12 = -t11 * t3 + 1;
        	float t13 = t12 * t12;
        	float t14 = _pad_cb0[61].y * ((t13 * t13 * t12 + 1) * (t3 * t11) - 1) + 1;
        	return float4(t14 * _pad_cb0[2].xyz, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Refraction_Collect_Light.p0.100.Vertex + UltimateWater_Refraction_Collect_Light.p0.126.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb4[64];
        float4 _LocalMapsCoords;
        float _DetailFadeFactor;
        float4 _WaterTileSizeInv;
        float4 _SurfaceOffset;
        row_major float4x4 _WaterProjectorVP;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityLighting : register(b2)
        {
        };
        
        cbuffer UnityPerDraw : register(b3)
        {
        };
        
        cbuffer UnityPerFrame : register(b4)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float3 texcoord6 : TEXCOORD6;
        };
        cbuffer Water : register(b2)
        {
        	float4 _FoamParameters : packoffset(c7);
        	float _FoamShoreIntensity : packoffset(c8);
        	float2 _FoamTiling : packoffset(c8.y);
        	float _FoamNormalScale : packoffset(c9.w);
        	float4 _FoamSpecularColor : packoffset(c11);
        	float _LightSmoothnessMul : packoffset(c12.y);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float3 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(position, (float4x3)unity_ObjectToWorld);
        	float4 t9 = _pad_cb0[12] * t0.x + t0.y * _pad_cb0[13] + _pad_cb0[14] * t0.z;
        	float t3 = length(_pad_cb1[4].xyz - t0);
        	float4 t4 = t0.xzxz + _pad_cb0[11].xzxz;
        	float t2 = dot(float4(unity_ObjectToWorld[0].w, unity_ObjectToWorld[1].w, unity_ObjectToWorld[2].w, unity_ObjectToWorld[3].w), position);
        	float3 t1 = 1 - saturate((t3 * _pad_cb0[8].xyz - 1) * _pad_cb0[6].x);
        	float4 t5 = t4 * _pad_cb0[8].zzww;
        	float4 t6 = t4.zwzw * _pad_cb0[8].xxyy;
        	float3 t7 = 1 / t1 - 1;
        	float2 t8 = _pad_cb0[15].zw * t2 + t9.zw;
        	o.texcoord.xy = 0.5 * t8.y + 0.5 * float2(_pad_cb0[15].x * t2 + t9.x, (_pad_cb0[15].y * t2 + t9.y) * _pad_cb1[5].x);
        	float3 t10;
        	if (t1.x >= 0.0500000007) {
        		float3 t11 = _t0.SampleLevel(sampler_t0, t6.xy, t7.x).xyz;
        		t10 = t1.x * t11;
        	} else {
        		t10 = 0;
        	}
        	if (t1.y >= 0.0500000007) {
        		float3 t12 = _t1.SampleLevel(sampler_t1, t6.zw, t7.y).xyz;
        		t10 = t10 + t12 * t1.y;
        	}
        	if (t1.z >= 0.0500000007) {
        		float3 t13 = _t2.SampleLevel(sampler_t2, t5.xy, t7.z).xyz;
        		t10 = t10 + t13 * t1.z;
        	}
        	float3 t14 = _t3.SampleLevel(sampler_t3, t5.zw, 0).xyz;
        	float3 t15 = (t14 + t10) * _pad_cb0[11].w;
        	o.sv_position = _pad_cb4[17] * (t15.x + t0.x) + (t15.y + t0.y) * _pad_cb4[18] + _pad_cb4[19] * (t15.z + t0.z) + _pad_cb4[20] * t2;
        	o.texcoord.zw = t8;
        	o.texcoord1 = 0;
        	o.texcoord2 = (t15.xz + t0.xz) * _pad_cb0[5].z + _pad_cb0[5].xy;
        	o.texcoord3 = t6;
        	o.texcoord4 = t0 + t15;
        	o.texcoord5 = -(t15 + t0) * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	o.texcoord6 = _pad_cb0[60].xyz * (t15.x + t0.x) + (t15.y + t0.y) * _pad_cb0[61].xyz + _pad_cb0[62].xyz * (t15.z + t0.z) + _pad_cb0[63].xyz * t2;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = i.texcoord3.xy * _pad_cb2[8].yz;
        	float t1 = _t0.Sample(sampler_t0, dot(i.texcoord6, i.texcoord6)).x;
        	float3 t2 = normalize(i.texcoord5);
        	float t3 = max(t2.y, 0);
        	float t4 = (1 - t3) * (1 - t3);
        	float2 t5 = _t1.Sample(sampler_t1, i.texcoord.xy / i.texcoord.w).xy;
        	float3 t6 = _t2.Sample(sampler_t2, t0).xyz;
        	float t7 = saturate(t5.x * saturate(t6.x * saturate(3.33333325 * t5.x) + t6.y * saturate(1.81818175 * (t5.x - 0.25)) + t6.z * saturate(5 * (t5.x - 0.800000012))) + (1 + _pad_cb2[7].z) * _pad_cb2[8].x * t6.x + t5.y);
        	float t8 = -lerp(_pad_cb0[58].y, _pad_cb2[11].w, t7) * _pad_cb2[12].y + 1;
        	float t9 = t7 * _pad_cb2[9].w;
        	float3 t10 = normalize(i.texcoord4 - _pad_cb1[4].xyz + t2);
        	float t11 = max(dot(t2, t10), 0);
        	float t12 = t11 * t11;
        	float t13 = dot((float2)t12, (float2)t8) - 0.5;
        	float t14 = t3 * ((0.100000001 * t13 + 1) * (t13 * ((1 - t3) * (t4 * t4)) + 1));
        	return float4(t14 * (t1 * _pad_cb0[2].xyz), 1 / length(float3(t9 * (2 * _t3.Sample(sampler_t3, t0).w - 1), 1, t9 * (2 * _t3.Sample(sampler_t3, t0).y - 1))));
        }
        
        ENDHLSL
    }
}
}
