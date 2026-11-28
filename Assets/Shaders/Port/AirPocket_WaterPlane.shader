// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Transparent'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/AirPocket_WaterPlane"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Smoothness ("Smoothness", Color) = (0.7,0,1,0)
    _FoamTexture ("FoamTexture", 2D) = "white" {}
    _WarpTexture ("WarpTexture", 2D) = "white" {}
    _Warp_Distance ("Warp_Distance", Color) = (1,0,2,0)
    _Warp_Intensity ("Warp_Intensity", Color) = (0,0,1,0)
    _Warp_Tiling ("Warp_Tiling", Color) = (1,0,5,0)
    _Normal ("Normal", 2D) = "white" {}
    _NormalTiling ("NormalTiling", Color) = (1,0,1,0)
    _NormalStrength ("NormalStrength", Color) = (0,0,1,0)
    _Color ("Color", Float) = 0.263261
    _FresnelColor ("FresnelColor", Float) = 0.263261
    _FoamColor ("FoamColor", Float) = 1
    _Emission ("Emission", Float) = 0
    _EmissionAmount ("EmissionAmount", Float) = 0
    _FresnelPower ("FresnelPower", Float) = 2
    _FresnelScale ("FresnelScale", Float) = 1.5
    _FoamDistance ("FoamDistance", Float) = 1
    _FoamTiling ("FoamTiling", Float) = 1
    _FoamHardness ("FoamHardness", Float) = 0
    _FoamStrength ("FoamStrength", Color) = (1,0,1,0)
    _ElectricityColor ("ElectricityColor", Float) = 0
    _ElectricityTiling ("ElectricityTiling", Float) = 1
    _ElectricityEmissionAmount ("ElectricityEmissionAmount", Float) = 3
    _ElectricityTexture ("ElectricityTexture", 2D) = "white" {}
    _ElectricityAmount ("ElectricityAmount", Color) = (0,0,1,0)
    _WorldPosition0_UV1 ("WorldPosition0_UV1", Color) = (0,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" "Queue"="Transparent" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: AirPocket_WaterPlane.p0.0.Vertex + AirPocket_WaterPlane.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        TextureCube _t5;
        TextureCube _t6;
        Texture3D _t7;
        
        cbuffer UnityLighting : register(b2)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        	float4 unity_OcclusionMaskSelector : packoffset(c46);
        };
        
        cbuffer UnityReflectionProbes : register(b3)
        {
        	float4 unity_SpecCube0_BoxMax : packoffset(c0);
        	float4 unity_SpecCube0_BoxMin : packoffset(c1);
        	float4 unity_SpecCube0_ProbePosition : packoffset(c2);
        	float4 unity_SpecCube0_HDR : packoffset(c3);
        	float4 unity_SpecCube1_BoxMax : packoffset(c4);
        	float4 unity_SpecCube1_BoxMin : packoffset(c5);
        	float4 unity_SpecCube1_ProbePosition : packoffset(c6);
        	float4 unity_SpecCube1_HDR : packoffset(c7);
        };
        
        cbuffer UnityProbeVolume : register(b4)
        {
        	float4 unity_ProbeVolumeParams : packoffset(c0);
        	row_major float4x4 unity_ProbeVolumeWorldToObject : packoffset(c1);
        	float3 unity_ProbeVolumeSizeInv : packoffset(c5);
        	float3 unity_ProbeVolumeMin : packoffset(c6);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t4;
        SamplerState sampler_t7;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        float _Time;
        float4 unity_ProbeVolumeParams;
        float4 _Time;
        float _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float4 t1 = _pad_cb2[0] * i.position.x + i.position.y * _pad_cb2[1] + _pad_cb2[2] * i.position.z;
        	float4 t2 = t1 + _pad_cb2[3];
        	float t3 = i.tangent.w * _pad_cb2[9].w;
        	float4 t4 = _pad_cb3[17] * t2.x + t2.y * _pad_cb3[18] + _pad_cb3[19] * t2.z;
        	float t5 = 0.5 * (_pad_cb3[20].w * t2.w + t4.w);
        	float3 t6 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[20] * t2.w + t4;
        	o.texcoord = i.texcoord.xy * _pad_cb0[16].xy + _pad_cb0[16].zw;
        	o.texcoord1 = float4(normalize(t0.xzy).x, t3 * (normalize(t6).x * normalize(t0.xzy).y - normalize(t6).y * normalize(t0.xzy).z), normalize(t6).z, _pad_cb2[3].x * i.position.w + t1.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t3 * (normalize(t6).y * normalize(t0.xzy).x - normalize(t6).z * normalize(t0.xzy).y), normalize(t6).x, _pad_cb2[3].y * i.position.w + t1.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t3 * (normalize(t6).z * normalize(t0.xzy).z - normalize(t6).x * normalize(t0.xzy).x), normalize(t6).y, _pad_cb2[3].z * i.position.w + t1.z);
        	o.texcoord4 = float4(t5 + 0.5 * (_pad_cb3[20].x * t2.w + t4.x), t5 + 0.5 * (_pad_cb3[20].y * t2.w + t4.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t2.w + t4.zw);
        	o.texcoord7 = 0;
        	o.texcoord8 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t4 = dot(2 * i.texcoord.yx - 1, 2 * i.texcoord.yx - 1);
        	float t5 = 5 * ((t4 * t4 + 0.5 * _pad_cb0[13].z) * _pad_cb0[13].z);
        	float t6 = t5 * t5;
        	float t7 = saturate(t6 * t6);
        	float4 t9 = i.texcoord4 + float4(0, 0, 0, 0.00000000000999999996);
        	float2 t10 = lerp(float2(i.texcoord1.w, i.texcoord3.w), i.texcoord, _pad_cb0[4].z);
        	float2 t11 = t10 * _pad_cb0[11].y + float2(0.200000003, 0.300000012) * _Time.y;
        	float t12 = dot(float2(2, -0.5), _t3.Sample(sampler_t3, t11).xw);
        	float2 t13 = t10 * _pad_cb0[4].w;
        	float t14 = _t0.Sample(sampler_t0, (float2(0.400000006, -0.600000024) * (_pad_cb0[4].y * _Time.y) + t13) * _pad_cb0[5].xx).x;
        	float2 t15 = 2.20000005 * t13 + float2(0.0400000028, 0.00800000038) * _Time.y + t14 * _pad_cb0[5].y;
        	float2 t16 = float2(0.0500000007, 0.0200000014) * _Time.y + t13 + t14 * _pad_cb0[5].y;
        	float3 t17 = _t1.Sample(sampler_t1, t16).xyw;
        	float2 t18 = 2 * float2(t17.x * t17.z, t17.y) - 1;
        	float2 t19 = t18 * _pad_cb0[4].x;
        	float3 t20 = _t1.Sample(sampler_t1, t15).xyw;
        	float2 t21 = (2 * float2(t20.x * t20.z, t20.y) - 1) * _pad_cb0[4].x;
        	float2 t22 = t18 * _pad_cb0[4].x + t21;
        	float t23 = sqrt(1 - min(dot(t21, t21), 1)) * sqrt(1 - min(dot(t19, t19), 1));
        	float3 t24 = normalize(float3(t22, t23));
        	float t25 = _t2.Sample(sampler_t2, t9.xy / t9.w).x;
        	float t26 = min(abs((1 / (_pad_cb1[7].z * t25 + _pad_cb1[7].w) - 1 / (_pad_cb1[7].z * (t9.z / t9.w) + _pad_cb1[7].w)) / _pad_cb0[11].x), 1);
        	float2 t27 = float2(1, 0.5) - t26;
        	float t28 = _t4.Sample(sampler_t4, float2(i.texcoord1.w, i.texcoord3.w) * _pad_cb0[13].y + 0.300000012 * ceil(5 * _Time.y)).x;
        	float2 t29 = 2 * t27 + t12;
        	float t30 = saturate(saturate(t27.x > 0.5 ? t29.x - 1 : t29.y) * _pad_cb0[11].z);
        	float t31 = t30 * _pad_cb0[11].w;
        	float t32 = t31;
        	float t33 = t28 + t31;
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float3 t2 = float3(i.texcoord1.x * t24.x + i.texcoord1.y * t24.y + i.texcoord1.z * t24.z, i.texcoord2.x * t24.x + i.texcoord2.y * t24.y + i.texcoord2.z * t24.z, i.texcoord3.x * t24.x + i.texcoord3.y * t24.y + i.texcoord3.z * t24.z);
        	float t1 = 1 / length(t0);
        	float3 t3 = t0 * t1;
        	float t8 = pow(1 - dot(t2, t3), _pad_cb0[8].y) * _pad_cb0[8].x;
        	float t34 = saturate(t31 + t8);
        	float3 t35 = lerp(lerp(_pad_cb0[6].xyz, _pad_cb0[7].xyz, t8), _pad_cb0[9].xyz, t32);
        	float3 t36 = t33 * (_pad_cb0[12].xyz * _pad_cb0[13].x) * t7 + t34 * (_pad_cb0[14].xyz * _pad_cb0[15].x);
        	float4 t37;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t38 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t39 = max(0.25 * t38.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t40 = t38.yz * _pad_cb4[5].yz;
        		t37 = _t7.Sample(sampler_t7, float3(t39, t40));
        	} else {
        		t37 = 1;
        	}
        	float t45 = t2.x;
        	float t46 = t2.y;
        	float t41 = saturate(dot(_pad_cb2[46], t37));
        	float3 t43 = t41 * _pad_cb0[2].xyz;
        	float t44 = 1 - _pad_cb0[15].y;
        	t2.x = normalize(t2).x;
        	t2.y = normalize(float3(t45, t2.yz)).y;
        	t2.z = normalize(float3(t45, t46, t2.z)).z;
        	float3 t42 = reflect(-t3, t2);
        	float3 t47;
        	if (_pad_cb3[2].w > 0) {
        		float3 t48 = normalize(t42);
        		float t49 = min(t48.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t48.z : (_pad_cb3[1].z - i.texcoord3.w) / t48.z, min(t48.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t48.y : (_pad_cb3[1].y - i.texcoord2.w) / t48.y, t48.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t48.x : (_pad_cb3[1].x - i.texcoord1.w) / t48.x));
        		t47 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t48 * t49;
        	} else {
        		t47 = t42;
        	}
        	float t50 = 6 * ((-0.699999988 * t44 + 1.70000005) * t44);
        	float4 t52 = _t5.SampleLevel(sampler_t5, t47, t50);
        	float3 t53 = t52.xyz;
        	float t51 = pow(_pad_cb3[3].w * (t52.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t54 = t51 * t52.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t55 = normalize(t42);
        			float t56 = min(t55.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t55.z : (_pad_cb3[5].z - i.texcoord3.w) / t55.z, min(t55.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t55.y : (_pad_cb3[5].y - i.texcoord2.w) / t55.y, t55.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t55.x : (_pad_cb3[5].x - i.texcoord1.w) / t55.x));
        			t42 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t55 * t56;
        		}
        		float4 t57 = _t6.SampleLevel(sampler_t6, t42, t50);
        		float t58 = pow(_pad_cb3[7].w * (t57.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t54 = lerp(t57.xyz * t58, t51 * t53, _pad_cb3[1].w);
        	}
        	float t59 = dot(t2, t3);
        	float t60 = 1 - abs(t59);
        	float t61 = t60 * t60;
        	float t62 = t60 * (t61 * t61);
        	float t63 = t62 * (saturate(0.0400000215 + _pad_cb0[15].y) - 0.0399999991) + 0.0399999991;
        	float t64 = saturate(dot(_WorldSpaceLightPos0.xyz, t2));
        	float t65 = 1 - t64;
        	float t66 = t65 * t65;
        	float t67 = max(t44 * t44, 0.00200000009);
        	float t68 = 1 / (t67 * t67 + 1);
        	float3 t69 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float3 t70 = t69 * rsqrt(max(dot(t69, t69), 0.00100000005));
        	float t71 = saturate(dot(_WorldSpaceLightPos0.xyz, t70));
        	float t72 = t71 * t71;
        	float t73 = dot((float2)t72, (float2)t44) - 0.5;
        	float t74 = t64 * ((t73 * t62 + 1) * (t73 * (t65 * (t66 * t66)) + 1));
        	float t75 = 1 - t71;
        	float t76 = t75 * t75;
        	float t77 = 0.959999979 * (t75 * (t76 * t76)) + 0.0399999991;
        	float t78 = saturate(dot(t2, t70));
        	float t79 = (t78 * (t67 * t67) - t78) * t78 + 1;
        	float t80 = max(t64 * (3.14159274 * (0.5 / (t64 * lerp(t67, 1, abs(t59)) + abs(t59) * lerp(t67, 1, t64) + 0.00000999999975) * (0.318309873 * (t67 * t67) / (t79 * t79 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t35 * (t74 * t43) + t77 * (t43 * t80) + t54 * t68 * t63 + t36, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: AirPocket_WaterPlane.p0.20.Vertex + AirPocket_WaterPlane.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_13;
        float4 _uCB0_14;
        float4 _uCB0_15;
        float4 _uCB0_19;
        float4 _uCB0_2;
        float4 _uCB0_3;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        float4 _uCB0_9;
        float4 _uCB2_46;
        float4 _uCB3_0;
        float4 _uCB3_1;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB4_0;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        TextureCube _t5;
        TextureCube _t6;
        Texture3D _t7;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        };
        cbuffer UnityLighting : register(b2)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        	float4 unity_OcclusionMaskSelector : packoffset(c46);
        };
        
        cbuffer UnityProbeVolume : register(b2)
        {
        	float4 unity_ProbeVolumeParams : packoffset(c0);
        	row_major float4x4 unity_ProbeVolumeWorldToObject : packoffset(c1);
        	float3 unity_ProbeVolumeSizeInv : packoffset(c5);
        	float3 unity_ProbeVolumeMin : packoffset(c6);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float4 texcoord5 : TEXCOORD5;
        	float3 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t4;
        SamplerState sampler_t7;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        float _Time;
        float4x4 unity_ObjectToWorld;
        float4 _Time;
        float _Time;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float t4 = dot(2 * i.texcoord.yx - 1, 2 * i.texcoord.yx - 1);
        	float t5 = 5 * ((t4 * t4 + 0.5 * _uCB0_13.z) * _uCB0_13.z);
        	float t6 = t5 * t5;
        	float t7 = saturate(t6 * t6);
        	float4 t9 = i.texcoord4 + float4(0, 0, 0, 0.00000000000999999996);
        	float2 t10 = lerp(float2(i.texcoord1.w, i.texcoord3.w), i.texcoord, _uCB0_4.z);
        	float2 t11 = t10 * _uCB0_11.y + float2(0.200000003, 0.300000012) * _pad_cb0[0].y;
        	float t12 = dot(float2(2, -0.5), _t3.Sample(sampler_t3, t11).xw);
        	float2 t13 = t10 * _uCB0_4.w;
        	float t14 = _t0.Sample(sampler_t0, (float2(0.400000006, -0.600000024) * (_uCB0_4.y * _pad_cb0[0].y) + t13) * _uCB0_5.xx).x;
        	float2 t15 = 2.20000005 * t13 + float2(0.0400000028, 0.00800000038) * _pad_cb0[0].y + t14 * _uCB0_5.y;
        	float2 t16 = float2(0.0500000007, 0.0200000014) * _pad_cb0[0].y + t13 + t14 * _uCB0_5.y;
        	float3 t17 = _t1.Sample(sampler_t1, t16).xyw;
        	float2 t18 = 2 * float2(t17.x * t17.z, t17.y) - 1;
        	float2 t19 = t18 * _uCB0_4.x;
        	float3 t20 = _t1.Sample(sampler_t1, t15).xyw;
        	float2 t21 = (2 * float2(t20.x * t20.z, t20.y) - 1) * _uCB0_4.x;
        	float2 t22 = t18 * _uCB0_4.x + t21;
        	float t23 = sqrt(1 - min(dot(t21, t21), 1)) * sqrt(1 - min(dot(t19, t19), 1));
        	float3 t24 = normalize(float3(t22, t23));
        	float t25 = _t2.Sample(sampler_t2, t9.xy / t9.w).x;
        	float t26 = min(abs((1 / (_pad_cb0[7].z * t25 + _pad_cb0[7].w) - 1 / (_pad_cb0[7].z * (t9.z / t9.w) + _pad_cb0[7].w)) / _uCB0_11.x), 1);
        	float2 t27 = float2(1, 0.5) - t26;
        	float t28 = _t4.Sample(sampler_t4, float2(i.texcoord1.w, i.texcoord3.w) * _uCB0_13.y + 0.300000012 * ceil(5 * _pad_cb0[0].y)).x;
        	float2 t29 = 2 * t27 + t12;
        	float t30 = saturate(saturate(t27.x > 0.5 ? t29.x - 1 : t29.y) * _uCB0_11.z);
        	float t31 = t30 * _uCB0_11.w;
        	float t32 = t31;
        	float t33 = t28 + t31;
        	float3 t0 = _pad_cb0[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float3 t2 = float3(i.texcoord1.x * t24.x + i.texcoord1.y * t24.y + i.texcoord1.z * t24.z, i.texcoord2.x * t24.x + i.texcoord2.y * t24.y + i.texcoord2.z * t24.z, i.texcoord3.x * t24.x + i.texcoord3.y * t24.y + i.texcoord3.z * t24.z);
        	float t1 = 1 / length(t0);
        	float3 t3 = t0 * t1;
        	float t8 = pow(1 - dot(t2, t3), _uCB0_8.y) * _uCB0_8.x;
        	float t34 = saturate(t31 + t8);
        	float3 t35 = lerp(lerp(_uCB0_6.xyz, _uCB0_7.xyz, t8), _uCB0_9.xyz, t32);
        	float3 t36 = t33 * (_uCB0_12.xyz * _uCB0_13.x) * t7 + t34 * (_uCB0_14.xyz * _uCB0_15.x);
        	float4 t37;
        	if (_uCB4_0.x == 1) {
        		float3 t38 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t39 = max(0.25 * t38.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t40 = t38.yz * _uCB4_5.yz;
        		t37 = _t7.Sample(sampler_t7, float3(t39, t40));
        	} else {
        		t37 = 1;
        	}
        	float t45 = t2.x;
        	float t46 = t2.y;
        	float t41 = saturate(dot(_uCB2_46, t37));
        	float3 t43 = t41 * _uCB0_2.xyz;
        	float t44 = 1 - _uCB0_15.y;
        	t2.x = normalize(t2).x;
        	t2.y = normalize(float3(t45, t2.yz)).y;
        	t2.z = normalize(float3(t45, t46, t2.z)).z;
        	float3 t42 = reflect(-t3, t2);
        	float3 t47;
        	if (_pad_cb2[2].w > 0) {
        		float3 t48 = normalize(t42);
        		float t49 = min(t48.z > 0 ? (_pad_cb2[0].z - i.texcoord3.w) / t48.z : (_pad_cb2[1].z - i.texcoord3.w) / t48.z, min(t48.y > 0 ? (_pad_cb2[0].y - i.texcoord2.w) / t48.y : (_pad_cb2[1].y - i.texcoord2.w) / t48.y, t48.x > 0 ? (_pad_cb2[0].x - i.texcoord1.w) / t48.x : (_pad_cb2[1].x - i.texcoord1.w) / t48.x));
        		t47 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[2].xyz + t48 * t49;
        	} else {
        		t47 = t42;
        	}
        	float t50 = 6 * ((-0.699999988 * t44 + 1.70000005) * t44);
        	float4 t52 = _t5.SampleLevel(sampler_t5, t47, t50);
        	float3 t53 = t52.xyz;
        	float t51 = pow(_pad_cb2[3].w * (t52.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t54 = t51 * t52.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t55 = normalize(t42);
        			float t56 = min(t55.z > 0 ? (_pad_cb2[4].z - i.texcoord3.w) / t55.z : (_pad_cb2[5].z - i.texcoord3.w) / t55.z, min(t55.y > 0 ? (_pad_cb2[4].y - i.texcoord2.w) / t55.y : (_pad_cb2[5].y - i.texcoord2.w) / t55.y, t55.x > 0 ? (_pad_cb2[4].x - i.texcoord1.w) / t55.x : (_pad_cb2[5].x - i.texcoord1.w) / t55.x));
        			t42 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[6].xyz + t55 * t56;
        		}
        		float4 t57 = _t6.SampleLevel(sampler_t6, t42, t50);
        		float t58 = pow(_pad_cb2[7].w * (t57.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t54 = lerp(t57.xyz * t58, t51 * t53, _pad_cb2[1].w);
        	}
        	float t59 = dot(t2, t3);
        	float t60 = 1 - abs(t59);
        	float t61 = t60 * t60;
        	float t62 = t60 * (t61 * t61);
        	float t63 = t62 * (saturate(0.0400000215 + _uCB0_15.y) - 0.0399999991) + 0.0399999991;
        	float t64 = saturate(dot(unity_ObjectToWorld[0].xyz, t2));
        	float t65 = 1 - t64;
        	float t66 = t65 * t65;
        	float t67 = max(t44 * t44, 0.00200000009);
        	float t68 = 1 / (t67 * t67 + 1);
        	float3 t69 = t0 * t1 + unity_ObjectToWorld[0].xyz;
        	float3 t70 = t69 * rsqrt(max(dot(t69, t69), 0.00100000005));
        	float t71 = saturate(dot(unity_ObjectToWorld[0].xyz, t70));
        	float t72 = t71 * t71;
        	float t73 = dot((float2)t72, (float2)t44) - 0.5;
        	float t74 = t64 * ((t73 * t62 + 1) * (t73 * (t65 * (t66 * t66)) + 1));
        	float t75 = 1 - t71;
        	float t76 = t75 * t75;
        	float t77 = 0.959999979 * (t75 * (t76 * t76)) + 0.0399999991;
        	float t78 = saturate(dot(t2, t70));
        	float t79 = (t78 * (t67 * t67) - t78) * t78 + 1;
        	float t80 = max(t64 * (3.14159274 * (0.5 / (t64 * lerp(t67, 1, abs(t59)) + abs(t59) * lerp(t67, 1, t64) + 0.00000999999975) * (0.318309873 * (t67 * t67) / (t79 * t79 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t35 * (t74 * t43) + t77 * (t43 * t80) + t54 * t68 * t63 + t36, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t5 = i.texcoord5 + float4(0, 0, 0, 0.00000000000999999996);
        	float2 t6 = lerp(i.texcoord4.xz, i.texcoord, _uCB0_8.z);
        	float2 t7 = float2(0.200000003, 0.300000012) * _Time.y + t6 * _uCB0_15.y;
        	float t8 = dot(float2(2, -0.5), _t3.Sample(sampler_t3, t7).xw);
        	float2 t9 = t6 * _uCB0_8.w;
        	float t10 = _t0.Sample(sampler_t0, (float2(0.400000006, -0.600000024) * (_uCB0_8.y * _Time.y) + t9) * _uCB0_9.xx).x;
        	float2 t11 = 2.20000005 * t9 + float2(0.0400000028, 0.00800000038) * _Time.y + t10 * _uCB0_9.y;
        	float2 t12 = float2(0.0500000007, 0.0200000014) * _Time.y + t9 + t10 * _uCB0_9.y;
        	float3 t13 = _t1.Sample(sampler_t1, t12).xyw;
        	float2 t14 = 2 * float2(t13.x * t13.z, t13.y) - 1;
        	float2 t15 = t14 * _uCB0_8.x;
        	float3 t16 = _t1.Sample(sampler_t1, t11).xyw;
        	float2 t17 = (2 * float2(t16.x * t16.z, t16.y) - 1) * _uCB0_8.x;
        	float2 t18 = t14 * _uCB0_8.x + t17;
        	float t19 = sqrt(1 - min(dot(t17, t17), 1)) * sqrt(1 - min(dot(t15, t15), 1));
        	float3 t20 = normalize(float3(t18, t19));
        	float t21 = _t2.Sample(sampler_t2, t5.xy / t5.w).x;
        	float t22 = min(abs((1 / (_pad_cb0[7].z * t21 + _pad_cb0[7].w) - 1 / (_pad_cb0[7].z * (t5.z / t5.w) + _pad_cb0[7].w)) / _uCB0_15.x), 1);
        	float2 t23 = float2(1, 0.5) - t22;
        	float2 t24 = 2 * t23 + t8;
        	float t25 = saturate(saturate(t23.x > 0.5 ? t24.x - 1 : t24.y) * _uCB0_15.z) * _uCB0_15.w;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t26 = t0 * t1;
        	float3 t3 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float3 t27 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float3 t2 = float3(i.texcoord1.x * t20.x + i.texcoord1.y * t20.y + i.texcoord1.z * t20.z, i.texcoord2.x * t20.x + i.texcoord2.y * t20.y + i.texcoord2.z * t20.z, i.texcoord3.x * t20.x + i.texcoord3.y * t20.y + i.texcoord3.z * t20.z);
        	float t4 = pow(1 - dot(t2, t3), _uCB0_12.y) * _uCB0_12.x;
        	float3 t28 = lerp(lerp(_uCB0_10.xyz, _uCB0_11.xyz, t4), _uCB0_13.xyz, t25);
        	float4 t29;
        	if (_uCB3_0.x == 1) {
        		float3 t30 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t31 = max(0.25 * t30.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t29 = _t5.Sample(sampler_t5, float3(t31, t30.yz));
        	} else {
        		t29 = 1;
        	}
        	float t32 = 1 - _uCB0_19.y;
        	float t33 = max(t32 * t32, 0.00200000009);
        	float3 t34 = normalize(t2);
        	float t35 = dot(t34, t3);
        	float t36 = 1 - abs(t35);
        	float t37 = t36 * t36;
        	float t38 = saturate(dot(t34, t26));
        	float t39 = 1 - t38;
        	float t40 = t39 * t39;
        	float3 t41 = t0 * t1 + t3;
        	float3 t42 = t41 * rsqrt(max(dot(t41, t41), 0.00100000005));
        	float t43 = saturate(dot(t26, t42));
        	float t44 = t43 * t43;
        	float t45 = dot((float2)t44, (float2)t32) - 0.5;
        	float t46 = t38 * ((t45 * (t36 * (t37 * t37)) + 1) * (t45 * (t39 * (t40 * t40)) + 1));
        	float t47 = 1 - t43;
        	float t48 = t47 * t47;
        	float t49 = 0.959999979 * (t47 * (t48 * t48)) + 0.0399999991;
        	float t50 = saturate(dot(t34, t42));
        	float t51 = (t50 * (t33 * t33) - t50) * t50 + 1;
        	float t52 = max(t38 * (3.14159274 * (0.318309873 * (t33 * t33) / (t51 * t51 + 0.000000100000001) * (0.5 / (t38 * lerp(t33, 1, abs(t35)) + abs(t35) * lerp(t33, 1, t38) + 0.00000999999975)))), 0);
        	float t53 = _t4.Sample(sampler_t4, dot(t27, t27)).x;
        	float t54 = saturate(dot(_pad_cb1[46], t29)) * t53;
        	float3 t55 = t54 * _uCB0_6.xyz;
        	return float4(0.959999979 * t28 * (t46 * t55) + t49 * (t55 * t52), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: AirPocket_WaterPlane.p0.50.Vertex + AirPocket_WaterPlane.p0.51.Fragment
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
        	float3 position : POSITION;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 color : COLOR;
        	float4 sv_position : SV_Position;
        };
        
        struct PS_IN
        {
        	float4 color : COLOR;
        	float4 sv_position : SV_Position;
        };
        float4x4 unity_ObjectToWorld;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position, 1), unity_ObjectToWorld);
        	o.color = saturate(i.color);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return i.color;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "ShadowCaster"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: AirPocket_WaterPlane.p0.52.Vertex + AirPocket_WaterPlane.p0.56.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        cbuffer UnityPerCamera : register(b0)
        {
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        cbuffer UnityLighting : register(b1)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b2)
        {
        	float4 unity_LightShadowBias : packoffset(c5);
        };
        
        cbuffer UnityPerDraw : register(b3)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b4)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        	float4 texcoord5 : TEXCOORD5;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        	float4 texcoord5 : TEXCOORD5;
        };
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb3[0] * i.position.x + i.position.y * _pad_cb3[1] + _pad_cb3[2] * i.position.z + _pad_cb3[3] * i.position.w;
        	float3 t1 = -t0.xyz * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	float3 t2 = _pad_cb3[0].xyz * i.tangent.x + i.tangent.y * _pad_cb3[1].xyz + _pad_cb3[2].xyz * i.tangent.z;
        	float t3 = dot(_pad_cb3[6].xyz, i.normal);
        	float t4 = dot(_pad_cb3[4].xyz, i.normal);
        	float t5 = dot(_pad_cb3[5].xyz, i.normal);
        	float t6 = dot(normalize(float3(t4, t5, t3)), normalize(t1));
        	float t7 = sqrt(-t6 * t6 + 1) * _pad_cb2[5].z;
        	float3 t8 = _pad_cb2[5].z != 0 ? -normalize(float3(t4, t5, t3)) * t7 + t0.xyz : t0.xyz;
        	float4 t9 = _pad_cb4[17] * t8.x + t8.y * _pad_cb4[18] + _pad_cb4[19] * t8.z;
        	float4 t10 = _pad_cb4[20] * t0.w;
        	float t11 = t10.z + t9.z + max(min(_pad_cb2[5].x / (t10.w + t9.w), 0), -1);
        	float t12 = 0.5 * (t10.w + t9.w);
        	float t13 = i.tangent.w * _pad_cb3[9].w;
        	float3 t14 = _pad_cb3[0].xyz * i.position.x + i.position.y * _pad_cb3[1].xyz + _pad_cb3[2].xyz * i.position.z;
        	o.sv_position = float4(t10.xy + t9.xy, lerp(t11, min(t10.w + t9.w, t11), _pad_cb2[5].y), t10.w + t9.w);
        	o.texcoord1 = i.texcoord.xy;
        	o.texcoord2 = float4(t12 + 0.5 * (t10.x + t9.x), t12 + 0.5 * (t10.y + t9.y) * _pad_cb0[5].x, lerp(t11, min(t10.w + t9.w, t11), _pad_cb2[5].y), t10.w + t9.w);
        	o.texcoord3 = float4(normalize(t2.xzy).x, t13 * (normalize(float3(t3, t4, t5)).z * normalize(t2.xzy).y - normalize(t2.xzy).z * normalize(float3(t3, t4, t5)).x), normalize(float3(t3, t4, t5)).y, _pad_cb3[3].x * i.position.w + t14.x);
        	o.texcoord4 = float4(normalize(t2.xzy).z, t13 * (normalize(float3(t3, t4, t5)).x * normalize(t2.xzy).x - normalize(t2.xzy).y * normalize(float3(t3, t4, t5)).y), normalize(float3(t3, t4, t5)).z, _pad_cb3[3].y * i.position.w + t14.y);
        	o.texcoord5 = float4(normalize(t2.xzy).y, t13 * (normalize(float3(t3, t4, t5)).y * normalize(t2.xzy).z - normalize(t2.xzy).x * normalize(float3(t3, t4, t5)).z), normalize(float3(t3, t4, t5)).x, _pad_cb3[3].z * i.position.w + t14.z);
        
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
