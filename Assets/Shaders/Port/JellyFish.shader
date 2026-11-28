// subshader 0 tags: [('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/JellyFish"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _Emission ("Emission", 2D) = "black" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _EmissionIntensity ("EmissionIntensity", Float) = 1
    _Fresnel_Power ("Fresnel_Power", Float) = 5
    _Fresnel_Scale ("Fresnel_Scale", Float) = 1
    _TentacleSpeed ("TentacleSpeed", Color) = (0.0934845,0,2,0)
    _TentacleWaves ("TentacleWaves", Color) = (0.4,0,0.4,0)
    _TentacleStrength ("TentacleStrength", Color) = (1,0,1,0)
    _TimeOffset ("TimeOffset", Float) = 0
    _HueShift ("HueShift", Color) = (1,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="Geometry+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: JellyFish.p0.0.Vertex + JellyFish.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB4_0;
        float4 _uCB5_0;
        float4 _MetallicRSmoothnessA_ST;
        float _TentacleStrength;
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        TextureCube _t4;
        TextureCube _t5;
        Texture3D _t6;
        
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
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4 unity_ProbeVolumeParams;
        float4 _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = i.tangent.w * _pad_cb2[9].w;
        	float t2 = _pad_cb2[3].y * i.position.w;
        	float t3 = _t0.SampleLevel(sampler_t0, i.texcoord.xy * _pad_cb0[4].xy + _pad_cb0[4].zw, 0).y;
        	float t4 = sin(6.28318548 * ((_Time.y * _uCB4_0.y + 10 * t3 + _uCB4_0.z + (_pad_cb2[0].y * i.position.x + i.position.y * _pad_cb2[1].y + _pad_cb2[2].y * i.position.z + t2 + _pad_cb2[7].y)) * _uCB4_0.x)) * i.color.z;
        	float2 t5 = t4 * _pad_cb0[5].x + i.position.xz;
        	float4 t6 = _pad_cb2[0] * t5.x + i.position.y * _pad_cb2[1];
        	float3 t7 = _pad_cb2[2].xyz * t5.y + t6.xyz;
        	float4 t8 = float4(t7, _pad_cb2[2].w * t5.y + t6.w) + _pad_cb2[3];
        	float3 t9 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t8.x + t8.y * _pad_cb3[18] + _pad_cb3[19] * t8.z + _pad_cb3[20] * t8.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
        	o.texcoord1 = float4(normalize(t0.xzy).x, t1 * (normalize(t9).x * normalize(t0.xzy).y - normalize(t9).y * normalize(t0.xzy).z), normalize(t9).z, _pad_cb2[3].x * i.position.w + t7.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t1 * (normalize(t9).y * normalize(t0.xzy).x - normalize(t9).z * normalize(t0.xzy).y), normalize(t9).x, t2 + t7.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t1 * (normalize(t9).z * normalize(t0.xzy).z - normalize(t9).x * normalize(t0.xzy).x), normalize(t9).y, _pad_cb2[3].z * i.position.w + t7.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t6 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t8 = _t0.Sample(sampler_t0, t7).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float t11 = _pad_cb1[1].w + _uCB5_0.z + 1;
        	float3 t12 = _t1.Sample(sampler_t1, t6).xyz;
        	float t13 = step(t12.z, t12.y);
        	float2 t14 = lerp(t12.zy, t12.yz, t13);
        	float t15 = step(t14.x, t12.x);
        	float3 t16 = float3(lerp(t14.x, t12.x, t15), lerp(t14.y, t14.y, t15), lerp(t12.x, t14.x, t15));
        	float t17 = t16.x - min(t16.y, t16.z);
        	float t18 = t17 / (t16.x + 0.000000000100000001);
        	float t19 = -0.100000001 * t11 + abs((t16.z - t16.y) / (6 * t17 + 0.000000000100000001) + lerp(0.666666687 - t13, t13 - 1, t15));
        	float3 t20 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xyz;
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t21 = 0.25 * t11 + 0.5;
        	float3 t2 = lerp(t12, t16.x * (t18 * (saturate(abs(6 * frac(t19 + float3(1.10000002, 0.766666710, 0.433333337)) - 3) - 1) - 1) + 1), _pad_cb0[8].x);
        	float3 t3 = float3(i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10, i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10, i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10);
        	float2 t22 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw).xw;
        	float t1 = 1 / length(t0);
        	float3 t4 = t0 * t1;
        	float t5 = pow(1 - dot(t3, t4), _pad_cb0[8].z) * _pad_cb0[8].y;
        	float3 t23 = saturate(t2 * t5 + t20) * _pad_cb0[10].x;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].y);
        	float4 t24;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t25 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t26 = max(0.25 * t25.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t27 = t25.yz * _pad_cb4[5].yz;
        		t24 = _t6.Sample(sampler_t6, float3(t26, t27));
        	} else {
        		t24 = 1;
        	}
        	float t32 = t3.x;
        	float t33 = t3.y;
        	float t28 = saturate(dot(_pad_cb2[46], t24));
        	float3 t30 = t28 * _pad_cb0[2].xyz;
        	float t31 = 1 - t22.y;
        	t3.x = normalize(t3).x;
        	t3.y = normalize(float3(t32, t3.yz)).y;
        	t3.z = normalize(float3(t32, t33, t3.z)).z;
        	float3 t29 = reflect(-t4, t3);
        	float3 t34;
        	if (_pad_cb3[2].w > 0) {
        		float3 t35 = normalize(t29);
        		float t36 = min(t35.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t35.z : (_pad_cb3[1].z - i.texcoord3.w) / t35.z, min(t35.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t35.y : (_pad_cb3[1].y - i.texcoord2.w) / t35.y, t35.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t35.x : (_pad_cb3[1].x - i.texcoord1.w) / t35.x));
        		t34 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t35 * t36;
        	} else {
        		t34 = t29;
        	}
        	float t37 = 6 * ((-0.699999988 * t31 + 1.70000005) * t31);
        	float4 t39 = _t4.SampleLevel(sampler_t4, t34, t37);
        	float3 t40 = t39.xyz;
        	float t38 = pow(_pad_cb3[3].w * (t39.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t41 = t38 * t39.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t42 = normalize(t29);
        			float t43 = min(t42.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t42.z : (_pad_cb3[5].z - i.texcoord3.w) / t42.z, min(t42.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t42.y : (_pad_cb3[5].y - i.texcoord2.w) / t42.y, t42.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t42.x : (_pad_cb3[5].x - i.texcoord1.w) / t42.x));
        			t29 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t42 * t43;
        		}
        		float4 t44 = _t5.SampleLevel(sampler_t5, t29, t37);
        		float t45 = pow(_pad_cb3[7].w * (t44.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t41 = lerp(t44.xyz * t45, t38 * t40, _pad_cb3[1].w);
        	}
        	float t46 = dot(t3, t4);
        	float t47 = 1 - abs(t46);
        	float t48 = t47 * t47;
        	float t49 = t47 * (t48 * t48);
        	float t50 = saturate(dot(_WorldSpaceLightPos0.xyz, t3));
        	float t51 = 1 - t50;
        	float t52 = t51 * t51;
        	float t53 = max(t31 * t31, 0.00200000009);
        	float t54 = 1 / (t53 * t53 + 1);
        	float3 t55 = t22.x * (t2 - 0.0399999991) + 0.0399999991;
        	float3 t56 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float3 t57 = t56 * rsqrt(max(dot(t56, t56), 0.00100000005));
        	float t58 = saturate(dot(t3, t57));
        	float t59 = (t58 * (t53 * t53) - t58) * t58 + 1;
        	float t60 = max(t50 * (3.14159274 * (0.5 / (t50 * lerp(t53, 1, abs(t46)) + abs(t46) * lerp(t53, 1, t50) + 0.00000999999975) * (0.318309873 * (t53 * t53) / (t59 * t59 + 0.000000100000001)))), 0) * (dot(t55, t55) != 0 ? 1.0 : 0);
        	float t61 = saturate(dot(_WorldSpaceLightPos0.xyz, t57));
        	float t62 = t61 * (2 * t61) * t31 - 0.5;
        	float t63 = t50 * ((t62 * t49 + 1) * (t62 * (t51 * (t52 * t52)) + 1));
        	float t64 = 1 - t61;
        	float t65 = t64 * t64;
        	float t66 = t64 * (t65 * t65);
        	float2 t67 = t22 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t68 = saturate(1 - t67.x + t67.y);
        	return float4(t67.x * t2 * (t63 * t30) + t30 * t60 * lerp(t55, 1, t66) + t41 * t54 * lerp(t55, t68, t49) + t23 * t21, 1);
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
        // 变体来源: JellyFish.p0.20.Vertex + JellyFish.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_14;
        float4 _uCB0_2;
        float4 _uCB0_3;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        float4 _uCB0_9;
        float4 _uCB2_46;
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
        float4 _uCB5_0;
        float4 _uCB6_0[64];
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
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
        
        cbuffer JellyFish : register(b4)
        {
        	float _TentacleWaves : packoffset(c0);
        	float _TentacleSpeed : packoffset(c0.y);
        	float _TimeOffset : packoffset(c0.z);
        	float4 _pad_cb3 : packoffset(c0);
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        TextureCube _t4;
        TextureCube _t5;
        Texture3D _t6;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	nointerpolation uint sv_instanceid : SV_InstanceID;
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
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4 _TentacleSpeed;
        float4 _TentacleWaves;
        float _TimeOffset;
        float _TentacleSpeed;
        float _TentacleWaves;
        float _TimeOffset;
        float4x4 unity_ObjectToWorld;
        float _TentacleSpeed;
        float _TentacleWaves;
        float _TimeOffset;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t6 = i.texcoord * _uCB0_7.xy + _uCB0_7.zw;
        	float2 t7 = i.texcoord * _uCB0_6.xy + _uCB0_6.zw;
        	float t8 = _uCB6_0[i.sv_instanceid + asint(_uCB5_0.x)].z + _pad_cb0[1].w + 1;
        	float3 t9 = _t0.Sample(sampler_t0, t7).xyw;
        	float2 t10 = 2 * float2(t9.x * t9.z, t9.y) - 1;
        	float t11 = sqrt(1 - min(dot(t10, t10), 1));
        	float3 t12 = _t1.Sample(sampler_t1, t6).xyz;
        	float t13 = step(t12.z, t12.y);
        	float2 t14 = lerp(t12.zy, t12.yz, t13);
        	float t15 = step(t14.x, t12.x);
        	float3 t16 = float3(lerp(t14.x, t12.x, t15), lerp(t14.y, t14.y, t15), lerp(t12.x, t14.x, t15));
        	float t17 = t16.x - min(t16.y, t16.z);
        	float t18 = t17 / (t16.x + 0.000000000100000001);
        	float t19 = -0.100000001 * t8 + abs((t16.z - t16.y) / (6 * t17 + 0.000000000100000001) + lerp(0.666666687 - t13, t13 - 1, t15));
        	float3 t20 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_9.xy + _uCB0_9.zw).xyz;
        	float t21 = 0.25 * t8 + 0.5;
        	float3 t0 = _pad_cb0[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float3 t2 = lerp(t12, t16.x * (t18 * (saturate(abs(6 * frac(t19 + float3(1.10000002, 0.766666710, 0.433333337)) - 3) - 1) - 1) + 1), _uCB0_8.x);
        	float3 t3 = float3(i.texcoord1.x * t10.x + i.texcoord1.y * t10.y + i.texcoord1.z * t11, i.texcoord2.x * t10.x + i.texcoord2.y * t10.y + i.texcoord2.z * t11, i.texcoord3.x * t10.x + i.texcoord3.y * t10.y + i.texcoord3.z * t11);
        	float2 t22 = _t3.Sample(sampler_t3, i.texcoord * _uCB0_4.xy + _uCB0_4.zw).xw;
        	float t1 = 1 / length(t0);
        	float3 t4 = t0 * t1;
        	float t5 = pow(1 - dot(t3, t4), _uCB0_8.z) * _uCB0_8.y;
        	float3 t23 = saturate(t2 * t5 + t20) * _uCB0_10.x;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_7.xy + _uCB0_7.zw).w - _uCB0_10.y);
        	float4 t24;
        	if (_TentacleWaves == 1) {
        		float3 t25 = (_TentacleSpeed == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t26 = max(0.25 * t25.x * _uCB4_5.x + 0.75, 0.5 * _TimeOffset + 0.75);
        		float2 t27 = t25.yz * _uCB4_5.yz;
        		t24 = _t6.Sample(sampler_t6, float3(t26, t27));
        	} else {
        		t24 = 1;
        	}
        	float t32 = t3.x;
        	float t33 = t3.y;
        	float t28 = saturate(dot(_uCB2_46, t24));
        	float3 t30 = t28 * _uCB0_2.xyz;
        	float t31 = 1 - t22.y;
        	t3.x = normalize(t3).x;
        	t3.y = normalize(float3(t32, t3.yz)).y;
        	t3.z = normalize(float3(t32, t33, t3.z)).z;
        	float3 t29 = reflect(-t4, t3);
        	float3 t34;
        	if (_pad_cb2[2].w > 0) {
        		float3 t35 = normalize(t29);
        		float t36 = min(t35.z > 0 ? (_pad_cb2[0].z - i.texcoord3.w) / t35.z : (_pad_cb2[1].z - i.texcoord3.w) / t35.z, min(t35.y > 0 ? (_pad_cb2[0].y - i.texcoord2.w) / t35.y : (_pad_cb2[1].y - i.texcoord2.w) / t35.y, t35.x > 0 ? (_pad_cb2[0].x - i.texcoord1.w) / t35.x : (_pad_cb2[1].x - i.texcoord1.w) / t35.x));
        		t34 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[2].xyz + t35 * t36;
        	} else {
        		t34 = t29;
        	}
        	float t37 = 6 * ((-0.699999988 * t31 + 1.70000005) * t31);
        	float4 t39 = _t4.SampleLevel(sampler_t4, t34, t37);
        	float3 t40 = t39.xyz;
        	float t38 = pow(_pad_cb2[3].w * (t39.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t41 = t38 * t39.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t42 = normalize(t29);
        			float t43 = min(t42.z > 0 ? (_pad_cb2[4].z - i.texcoord3.w) / t42.z : (_pad_cb2[5].z - i.texcoord3.w) / t42.z, min(t42.y > 0 ? (_pad_cb2[4].y - i.texcoord2.w) / t42.y : (_pad_cb2[5].y - i.texcoord2.w) / t42.y, t42.x > 0 ? (_pad_cb2[4].x - i.texcoord1.w) / t42.x : (_pad_cb2[5].x - i.texcoord1.w) / t42.x));
        			t29 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[6].xyz + t42 * t43;
        		}
        		float4 t44 = _t5.SampleLevel(sampler_t5, t29, t37);
        		float t45 = pow(_pad_cb2[7].w * (t44.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t41 = lerp(t44.xyz * t45, t38 * t40, _pad_cb2[1].w);
        	}
        	float t46 = dot(t3, t4);
        	float t47 = 1 - abs(t46);
        	float t48 = t47 * t47;
        	float t49 = t47 * (t48 * t48);
        	float t50 = saturate(dot(unity_ObjectToWorld[0].xyz, t3));
        	float t51 = 1 - t50;
        	float t52 = t51 * t51;
        	float t53 = max(t31 * t31, 0.00200000009);
        	float t54 = 1 / (t53 * t53 + 1);
        	float3 t55 = t22.x * (t2 - 0.0399999991) + 0.0399999991;
        	float3 t56 = t0 * t1 + unity_ObjectToWorld[0].xyz;
        	float3 t57 = t56 * rsqrt(max(dot(t56, t56), 0.00100000005));
        	float t58 = saturate(dot(t3, t57));
        	float t59 = (t58 * (t53 * t53) - t58) * t58 + 1;
        	float t60 = max(t50 * (3.14159274 * (0.5 / (t50 * lerp(t53, 1, abs(t46)) + abs(t46) * lerp(t53, 1, t50) + 0.00000999999975) * (0.318309873 * (t53 * t53) / (t59 * t59 + 0.000000100000001)))), 0) * (dot(t55, t55) != 0 ? 1.0 : 0);
        	float t61 = saturate(dot(unity_ObjectToWorld[0].xyz, t57));
        	float t62 = t61 * (2 * t61) * t31 - 0.5;
        	float t63 = t50 * ((t62 * t49 + 1) * (t62 * (t51 * (t52 * t52)) + 1));
        	float t64 = 1 - t61;
        	float t65 = t64 * t64;
        	float t66 = t64 * (t65 * t65);
        	float2 t67 = t22 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t68 = saturate(t67.y - t67.x + 1);
        	return float4(t67.x * t2 * (t63 * t30) + t30 * t60 * lerp(t55, 1, t66) + t41 * t54 * lerp(t55, t68, t49) + t23 * t21, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_11.xy + _uCB0_11.zw;
        	float2 t4 = i.texcoord * _uCB0_10.xy + _uCB0_10.zw;
        	float3 t5 = _t1.Sample(sampler_t1, t3).xyz;
        	float t6 = step(t5.z, t5.y);
        	float2 t7 = lerp(t5.zy, t5.yz, t6);
        	float t8 = step(t7.x, t5.x);
        	float3 t9 = float3(lerp(t7.x, t5.x, t8), lerp(t7.y, t7.y, t8), lerp(t5.x, t7.x, t8));
        	float t10 = t9.x - min(t9.y, t9.z);
        	float t11 = t10 / (t9.x + 0.000000000100000001);
        	float t12 = -0.100000001 * (_pad_cb0[1].w + _uCB4_0.z + 1) + abs((t9.z - t9.y) / (6 * t10 + 0.000000000100000001) + lerp(0.666666687 - t6, t6 - 1, t8));
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t13 = t0 * t1;
        	float3 t14 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t4).x * _t0.Sample(sampler_t0, t4).w, _t0.Sample(sampler_t0, t4).y) - 1;
        	float t15 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t16 = lerp(t5, t9.x * (t11 * (saturate(abs(6 * frac(t12 + float3(1.10000002, 0.766666710, 0.433333337)) - 3) - 1) - 1) + 1), _uCB0_12.x);
        	float2 t17 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_8.xy + _uCB0_8.zw).xw;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).w - _uCB0_14.y);
        	float3 t18 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t19;
        	if (_pad_cb3.x == 1) {
        		float3 t20 = ((_pad_cb3.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t21 = max(0.25 * t20.x + 0.75, 0.5 * _TimeOffset + 0.75);
        		t19 = _t4.Sample(sampler_t4, float3(t21, t20.yz));
        	} else {
        		t19 = 1;
        	}
        	float t22 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t15;
        	float t23 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t15;
        	float t24 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t15;
        	float3 t25 = normalize(float3(t22, t23, t24));
        	float t26 = dot(t25, t14);
        	float t27 = 1 - abs(t26);
        	float t28 = t27 * t27;
        	float t29 = saturate(dot(t25, t13));
        	float t30 = 1 - t29;
        	float t31 = t30 * t30;
        	float t32 = max((1 - t17.y) * (1 - t17.y), 0.00200000009);
        	float3 t33 = t17.x * (t16 - 0.0399999991) + 0.0399999991;
        	float3 t34 = t0 * t1 + t14;
        	float3 t35 = t34 * rsqrt(max(dot(t34, t34), 0.00100000005));
        	float t36 = saturate(dot(t25, t35));
        	float t37 = (t36 * (t32 * t32) - t36) * t36 + 1;
        	float t38 = (dot(t33, t33) != 0 ? 1.0 : 0) * max(t29 * (3.14159274 * (0.318309873 * (t32 * t32) / (t37 * t37 + 0.000000100000001) * (0.5 / (t29 * lerp(t32, 1, abs(t26)) + abs(t26) * lerp(t32, 1, t29) + 0.00000999999975)))), 0);
        	float t39 = saturate(dot(t13, t35));
        	float t40 = t39 * (2 * t39) * (1 - t17.y) - 0.5;
        	float t41 = t29 * ((t40 * (t27 * (t28 * t28)) + 1) * (t40 * (t30 * (t31 * t31)) + 1));
        	float t42 = 1 - t39;
        	float t43 = t42 * t42;
        	float t44 = t42 * (t43 * t43);
        	float t45 = _t3.Sample(sampler_t3, dot(t18, t18)).x;
        	float t46 = saturate(dot(_pad_cb1[46], t19)) * t45;
        	float3 t47 = t46 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t17.x + 0.959999979) * t16 * (t41 * t47) + t47 * t38 * lerp(t33, 1, t44), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "DEFERRED"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: JellyFish.p0.50.Vertex + JellyFish.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB2_0;
        float4 _uCB4_0;
        float4 _MetallicRSmoothnessA_ST;
        float _TentacleStrength;
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
        };
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t2;
        float4 _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = i.tangent.w * _pad_cb2[9].w;
        	float t2 = _pad_cb2[3].y * i.position.w;
        	float t3 = _t0.SampleLevel(sampler_t0, i.texcoord.xy * _pad_cb0[4].xy + _pad_cb0[4].zw, 0).y;
        	float t4 = sin(6.28318548 * ((_Time.y * _uCB4_0.y + 10 * t3 + _uCB4_0.z + (_pad_cb2[0].y * i.position.x + i.position.y * _pad_cb2[1].y + _pad_cb2[2].y * i.position.z + t2 + _pad_cb2[7].y)) * _uCB4_0.x)) * i.color.z;
        	float2 t5 = t4 * _pad_cb0[5].x + i.position.xz;
        	float4 t6 = _pad_cb2[0] * t5.x + i.position.y * _pad_cb2[1];
        	float3 t7 = _pad_cb2[2].xyz * t5.y + t6.xyz;
        	float4 t8 = float4(t7, _pad_cb2[2].w * t5.y + t6.w) + _pad_cb2[3];
        	float3 t9 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t8.x + t8.y * _pad_cb3[18] + _pad_cb3[19] * t8.z + _pad_cb3[20] * t8.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
        	o.texcoord1 = float4(normalize(t0.xzy).x, t1 * (normalize(t9).x * normalize(t0.xzy).y - normalize(t9).y * normalize(t0.xzy).z), normalize(t9).z, _pad_cb2[3].x * i.position.w + t7.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t1 * (normalize(t9).y * normalize(t0.xzy).x - normalize(t9).z * normalize(t0.xzy).y), normalize(t9).x, t2 + t7.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t1 * (normalize(t9).z * normalize(t0.xzy).z - normalize(t9).x * normalize(t0.xzy).x), normalize(t9).y, _pad_cb2[3].z * i.position.w + t7.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].y);
        	float2 t1 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t4 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t5 = step(t0.z, t0.y);
        	float t6 = lerp(t0.z, t0.y, t5);
        	float t7 = step(t6, t0.x);
        	float t8 = lerp(t0.y, t0.z, t5);
        	float t9 = lerp(t6, t0.x, t7);
        	float t10 = t9 - min(lerp(t8, t8, t7), lerp(t0.x, t6, t7));
        	float t11 = t10 / (t9 + 0.000000000100000001);
        	float t12 = _pad_cb1[1].w + _uCB2_0.z + 1;
        	float t13 = 0.25 * t12 + 0.5;
        	float t14 = -0.100000001 * t12 + abs((lerp(t0.x, t6, t7) - lerp(t8, t8, t7)) / (6 * t10 + 0.000000000100000001) + lerp(0.666666687 - t5, t5 - 1, t7));
        	float3 t15 = lerp(t0, t9 * (t11 * (saturate(abs(6 * frac(t14 + float3(1.10000002, 0.766666710, 0.433333337)) - 3) - 1) - 1) + 1), _pad_cb0[8].x);
        	float3 t16 = _t0.Sample(sampler_t0, t4).xyw;
        	float2 t17 = 2 * float2(t16.x * t16.z, t16.y) - 1;
        	float t18 = sqrt(1 - min(dot(t17, t17), 1));
        	float t19 = i.texcoord1.x * t17.x + i.texcoord1.y * t17.y + i.texcoord1.z * t18;
        	float t20 = i.texcoord2.x * t17.x + i.texcoord2.y * t17.y + i.texcoord2.z * t18;
        	float t21 = i.texcoord3.x * t17.x + i.texcoord3.y * t17.y + i.texcoord3.z * t18;
        	float t22 = pow(1 - (t19 * normalize(t2).x + t20 * normalize(t2).y + t21 * normalize(t2).z), _pad_cb0[8].z) * _pad_cb0[8].y;
        	float t23 = _t3.Sample(sampler_t3, t3).x;
        	float t24 = -0.959999979 * t23 + 0.959999979;
        	float3 t25 = normalize(float3(t19, t20, t21));
        	o.sv_target = float4(t24 * t15, 1);
        	o.sv_target1 = float4(t23 * (t15 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t3).w);
        	o.sv_target2 = float4(0.5 * t25 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t13 * (saturate(t15 * t22 + _t2.Sample(sampler_t2, t1).xyz) * _pad_cb0[10].x)), 1);
        
        	return o;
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
        // 变体来源: JellyFish.p0.62.Vertex + JellyFish.p0.70.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float4 _MetallicRSmoothnessA_ST;
        float _TentacleStrength;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityLighting : register(b2)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b3)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	nointerpolation uint sv_instanceid : SV_InstanceID;
        };
        
        struct VS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].y);
        	float2 t1 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t4 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t5 = _pad_cb3[i.sv_instanceid + asint(_WorldSpaceLightPos0.x)].z + _pad_cb1[1].w + 1;
        	float t6 = 0.25 * t5 + 0.5;
        	float t7 = step(t0.z, t0.y);
        	float t8 = lerp(t0.z, t0.y, t7);
        	float t9 = step(t8, t0.x);
        	float t10 = lerp(t0.y, t0.z, t7);
        	float t11 = lerp(t8, t0.x, t9);
        	float t12 = t11 - min(lerp(t10, t10, t9), lerp(t0.x, t8, t9));
        	float t13 = t12 / (t11 + 0.000000000100000001);
        	float t14 = -0.100000001 * t5 + abs((lerp(t0.x, t8, t9) - lerp(t10, t10, t9)) / (6 * t12 + 0.000000000100000001) + lerp(0.666666687 - t7, t7 - 1, t9));
        	float3 t15 = lerp(t0, t11 * (t13 * (saturate(abs(6 * frac(t14 + float3(1.10000002, 0.766666710, 0.433333337)) - 3) - 1) - 1) + 1), _pad_cb0[8].x);
        	float3 t16 = _t0.Sample(sampler_t0, t4).xyw;
        	float2 t17 = 2 * float2(t16.x * t16.z, t16.y) - 1;
        	float t18 = sqrt(1 - min(dot(t17, t17), 1));
        	float t19 = i.texcoord1.x * t17.x + i.texcoord1.y * t17.y + i.texcoord1.z * t18;
        	float t20 = i.texcoord2.x * t17.x + i.texcoord2.y * t17.y + i.texcoord2.z * t18;
        	float t21 = i.texcoord3.x * t17.x + i.texcoord3.y * t17.y + i.texcoord3.z * t18;
        	float t22 = pow(1 - (t19 * normalize(t2).x + t20 * normalize(t2).y + t21 * normalize(t2).z), _pad_cb0[8].z) * _pad_cb0[8].y;
        	float t23 = _t3.Sample(sampler_t3, t3).x;
        	float t24 = -0.959999979 * t23 + 0.959999979;
        	float3 t25 = normalize(float3(t19, t20, t21));
        	o.sv_target = float4(t24 * t15, 1);
        	o.sv_target1 = float4(t23 * (t15 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t3).w);
        	o.sv_target2 = float4(0.5 * t25 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t6 * (saturate(t15 * t22 + _t2.Sample(sampler_t2, t1).xyz) * _pad_cb0[10].x)), 1);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].y);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
