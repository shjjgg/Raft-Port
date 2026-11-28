// subshader 0 tags: [('DisableBatching', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/Shimmer"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "white" {}
    _Emission ("Emission", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _ShimmerColor ("ShimmerColor", Float) = 0
    _Shimmer ("Shimmer", Color) = (1,0,1,0)
    _Shimmer_Fresnel_Amount ("Shimmer_Fresnel_Amount", Color) = (0,0,1,0)
    _Shimmer_Distance_Offset ("Shimmer_Distance_Offset", Float) = 6
    _EmissionIntensity ("EmissionIntensity", Float) = 1
    _EmissionSwitch ("EmissionSwitch", Color) = (1,0,1,0)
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
        // 变体来源: Shimmer.p0.0.Vertex + Shimmer.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB5_0;
        float4 _texcoord_ST;
        
        cbuffer UnityPerDraw : register(b1)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixV : packoffset(c9);
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        TextureCube _t4;
        TextureCube _t5;
        Texture3D _t6;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        	float4 _ProjectionParams : packoffset(c5);
        };
        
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[12].xy + _pad_cb0[12].zw;
        	o.texcoord4 = -(_pad_cb2[9].z * t1.x + t1.y * _pad_cb2[10].z + _pad_cb2[11].z * t1.z + _pad_cb2[12].z * t1.w);
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.color = i.color;
        	o.texcoord7 = 0;
        	o.texcoord8 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t8 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - _pad_cb0[9].x) + 1);
        	float2 t10 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t11 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t10).x * _t0.Sample(sampler_t0, t10).w, _t0.Sample(sampler_t0, t10).y) - 1;
        	float t12 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t13 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float2 t14 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xw;
        	float t2 = 1 / length(t1);
        	float t5 = t1.x * t2;
        	float t4 = t1.y * t2;
        	float t3 = t1.z * t2;
        	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
        	float t7 = t6 * (t6 * t6) + _pad_cb0[9].y;
        	float3 t15 = t11 * _pad_cb0[7].x * _uCB5_0.x + t7 * (t8 * (t9 * _pad_cb0[8].xyz) * i.color.z) * _uCB5_0.y;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).w - _pad_cb0[11].x);
        	float4 t16;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t17 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t18 = max(0.25 * t17.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t19 = t17.yz * _pad_cb4[5].yz;
        		t16 = _t6.Sample(sampler_t6, float3(t18, t19));
        	} else {
        		t16 = 1;
        	}
        	float t20 = dot(i.texcoord1.xyz, float3(t0, t12));
        	float t21 = dot(i.texcoord2.xyz, float3(t0, t12));
        	float t22 = dot(i.texcoord3.xyz, float3(t0, t12));
        	float t23 = saturate(dot(_pad_cb2[46], t16));
        	t0 = normalize(float3(t20, t21, t22)).xy;
        	t12 = normalize(float3(t20, t21, t22)).z;
        	float3 t24 = reflect(-float3(t5, t4, t3), float3(t0, t12));
        	float3 t25 = t23 * _pad_cb0[2].xyz;
        	float t26 = 1 - t14.y;
        	float3 t27;
        	if (_pad_cb3[2].w > 0) {
        		float3 t28 = normalize(t24);
        		float t29 = min(t28.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t28.z : (_pad_cb3[1].z - i.texcoord3.w) / t28.z, min(t28.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t28.y : (_pad_cb3[1].y - i.texcoord2.w) / t28.y, t28.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t28.x : (_pad_cb3[1].x - i.texcoord1.w) / t28.x));
        		t27 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t28 * t29;
        	} else {
        		t27 = t24;
        	}
        	float t30 = 6 * ((-0.699999988 * t26 + 1.70000005) * t26);
        	float4 t32 = _t4.SampleLevel(sampler_t4, t27, t30);
        	float3 t33 = t32.xyz;
        	float t31 = pow(_pad_cb3[3].w * (t32.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t34 = t31 * t32.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t35 = normalize(t24);
        			float t36 = min(t35.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t35.z : (_pad_cb3[5].z - i.texcoord3.w) / t35.z, min(t35.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t35.y : (_pad_cb3[5].y - i.texcoord2.w) / t35.y, t35.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t35.x : (_pad_cb3[5].x - i.texcoord1.w) / t35.x));
        			t24 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t35 * t36;
        		}
        		float4 t37 = _t5.SampleLevel(sampler_t5, t24, t30);
        		float t38 = pow(_pad_cb3[7].w * (t37.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t34 = lerp(t37.xyz * t38, t31 * t33, _pad_cb3[1].w);
        	}
        	float t39 = t0.x * t5 + t0.y * t4 + t12 * t3;
        	float t40 = 1 - abs(t39);
        	float t41 = t40 * t40;
        	float t42 = t40 * (t41 * t41);
        	float t43 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t12)));
        	float t44 = 1 - t43;
        	float t45 = t44 * t44;
        	float t46 = max(t26 * t26, 0.00200000009);
        	float t47 = 1 / (t46 * t46 + 1);
        	float3 t48 = t14.x * (t13 - 0.0399999991) + 0.0399999991;
        	float3 t49 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t50 = t49 * rsqrt(max(dot(t49, t49), 0.00100000005));
        	float t51 = saturate(dot(float3(t0, t12), t50));
        	float t52 = (t51 * (t46 * t46) - t51) * t51 + 1;
        	float t53 = max(t43 * (3.14159274 * (0.5 / (t43 * lerp(t46, 1, abs(t39)) + abs(t39) * lerp(t46, 1, t43) + 0.00000999999975) * (0.318309873 * (t46 * t46) / (t52 * t52 + 0.000000100000001)))), 0) * (dot(t48, t48) != 0 ? 1.0 : 0);
        	float t54 = saturate(dot(_WorldSpaceLightPos0.xyz, t50));
        	float t55 = t54 * t54;
        	float t56 = dot((float2)t55, (float2)t26) - 0.5;
        	float t57 = t43 * ((t56 * t42 + 1) * (t56 * (t44 * (t45 * t45)) + 1));
        	float t58 = 1 - t54;
        	float t59 = t58 * t58;
        	float t60 = t58 * (t59 * t59);
        	float2 t61 = t14 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t62 = saturate(t61.y - t61.x + 1);
        	return float4(t61.x * t13 * (t57 * t25) + t25 * t53 * lerp(t48, 1, t60) + t34 * t47 * lerp(t48, t62, t42) + t15, 1);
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
        // 变体来源: Shimmer.p0.20.Vertex + Shimmer.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_11;
        float4 _uCB0_14;
        float4 _uCB0_15;
        float4 _uCB0_2;
        float4 _uCB0_3;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_8;
        float4 _uCB0_9;
        float4 _uCB2_0;
        float4 _uCB2_46;
        float4 _uCB3_0;
        float4 _uCB3_1;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB3_7;
        float4 _uCB4_0;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        float4 _uCB5_0;
        float4 _uCB6_0[64];
        cbuffer UnityPerDraw : register(b0)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	nointerpolation uint sv_instanceid : SV_InstanceID;
        };
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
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
        	float texcoord5 : TEXCOORD5;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float t8 = 0.300000012 * (sin(2 * _pad_cb1[0].y) + 1) + 0.200000003;
        	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - _pad_cb0[9].x) + 1);
        	float2 t10 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	int t11 = i.sv_instanceid + asint(_uCB5_0.x);
        	float3 t12 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t10).x * _t0.Sample(sampler_t0, t10).w, _t0.Sample(sampler_t0, t10).y) - 1;
        	float t13 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t14 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float2 t15 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xw;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t2 = 1 / length(t1);
        	float t5 = t1.x * t2;
        	float t4 = t1.y * t2;
        	float t3 = t1.z * t2;
        	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
        	float t7 = t6 * (t6 * t6) + _pad_cb0[9].y;
        	float3 t16 = t12 * _pad_cb0[7].x * _uCB6_0[t11].x + t7 * (t8 * (t9 * _pad_cb0[8].xyz) * i.color.z) * _uCB6_0[t11].y;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).w - _uCB0_11.x);
        	float4 t17;
        	if (_uCB4_0.x == 1) {
        		float3 t18 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t19 = max(0.25 * t18.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t20 = t18.yz * _uCB4_5.yz;
        		t17 = _t6.Sample(sampler_t6, float3(t19, t20));
        	} else {
        		t17 = 1;
        	}
        	float t21 = dot(i.texcoord1.xyz, float3(t0, t13));
        	float t22 = dot(i.texcoord2.xyz, float3(t0, t13));
        	float t23 = dot(i.texcoord3.xyz, float3(t0, t13));
        	float t24 = saturate(dot(_uCB2_46, t17));
        	t0 = normalize(float3(t21, t22, t23)).xy;
        	t13 = normalize(float3(t21, t22, t23)).z;
        	float3 t25 = reflect(-float3(t5, t4, t3), float3(t0, t13));
        	float3 t26 = t24 * unity_ObjectToWorld[2].xyz;
        	float t27 = 1 - t15.y;
        	float3 t28;
        	if (_uCB3_2.w > 0) {
        		float3 t29 = normalize(t25);
        		float t30 = min(t29.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t29.z : (_uCB3_1.z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t29.y : (_uCB3_1.y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t29.x : (_uCB3_1.x - i.texcoord1.w) / t29.x));
        		t28 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t29 * t30;
        	} else {
        		t28 = t25;
        	}
        	float t31 = 6 * ((-0.699999988 * t27 + 1.70000005) * t27);
        	float4 t33 = _t4.SampleLevel(sampler_t4, t28, t31);
        	float3 t34 = t33.xyz;
        	float t32 = pow(_uCB3_3.w * (t33.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t35 = t32 * t33.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t36 = normalize(t25);
        			float t37 = min(t36.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t36.z : (_uCB3_5.z - i.texcoord3.w) / t36.z, min(t36.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t36.y : (_uCB3_5.y - i.texcoord2.w) / t36.y, t36.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t36.x : (_uCB3_5.x - i.texcoord1.w) / t36.x));
        			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t36 * t37;
        		}
        		float4 t38 = _t5.SampleLevel(sampler_t5, t25, t31);
        		float t39 = pow(_uCB3_7.w * (t38.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t35 = lerp(t38.xyz * t39, t32 * t34, _uCB3_1.w);
        	}
        	float t40 = t0.x * t5 + t0.y * t4 + t13 * t3;
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = t41 * (t42 * t42);
        	float t44 = saturate(dot(_uCB2_0.xyz, float3(t0, t13)));
        	float t45 = 1 - t44;
        	float t46 = t45 * t45;
        	float t47 = max(t27 * t27, 0.00200000009);
        	float t48 = 1 / (t47 * t47 + 1);
        	float3 t49 = t15.x * (t14 - 0.0399999991) + 0.0399999991;
        	float3 t50 = t1 * t2 + _uCB2_0.xyz;
        	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
        	float t52 = saturate(dot(float3(t0, t13), t51));
        	float t53 = (t52 * (t47 * t47) - t52) * t52 + 1;
        	float t54 = max(t44 * (3.14159274 * (0.5 / (t44 * lerp(t47, 1, abs(t40)) + abs(t40) * lerp(t47, 1, t44) + 0.00000999999975) * (0.318309873 * (t47 * t47) / (t53 * t53 + 0.000000100000001)))), 0) * (dot(t49, t49) != 0 ? 1.0 : 0);
        	float t55 = saturate(dot(_uCB2_0.xyz, t51));
        	float t56 = t55 * (2 * t55) * t27 - 0.5;
        	float t57 = t44 * ((t56 * t43 + 1) * (t56 * (t45 * (t46 * t46)) + 1));
        	float t58 = 1 - t55;
        	float t59 = t58 * t58;
        	float t60 = t58 * (t59 * t59);
        	float2 t61 = t15 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t62 = saturate(1 - t61.x + t61.y);
        	return float4(t61.x * t14 * (t57 * t26) + t26 * t54 * lerp(t49, 1, t60) + t35 * t48 * lerp(t49, t62, t43) + t16, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_8.xy + _uCB0_8.zw;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t4 = t0 * t1;
        	float3 t5 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t6 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t7 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_9.xy + _uCB0_9.zw).xyz;
        	float2 t8 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_14.xy + _uCB0_14.zw).xw;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_9.xy + _uCB0_9.zw).w - _uCB0_15.x);
        	float3 t9 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t10;
        	if (_uCB3_0.x == 1) {
        		float3 t11 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t12 = max(0.25 * t11.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t10 = _t4.Sample(sampler_t4, float3(t12, t11.yz));
        	} else {
        		t10 = 1;
        	}
        	float t13 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t6;
        	float t14 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t6;
        	float t15 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t6;
        	float3 t16 = normalize(float3(t13, t14, t15));
        	float t17 = dot(t16, t5);
        	float t18 = 1 - abs(t17);
        	float t19 = t18 * t18;
        	float t20 = saturate(dot(t16, t4));
        	float t21 = 1 - t20;
        	float t22 = t21 * t21;
        	float t23 = max((1 - t8.y) * (1 - t8.y), 0.00200000009);
        	float3 t24 = t8.x * (t7 - 0.0399999991) + 0.0399999991;
        	float3 t25 = t0 * t1 + t5;
        	float3 t26 = t25 * rsqrt(max(dot(t25, t25), 0.00100000005));
        	float t27 = saturate(dot(t16, t26));
        	float t28 = (t27 * (t23 * t23) - t27) * t27 + 1;
        	float t29 = (dot(t24, t24) != 0 ? 1.0 : 0) * max(t20 * (3.14159274 * (0.318309873 * (t23 * t23) / (t28 * t28 + 0.000000100000001) * (0.5 / (t20 * lerp(t23, 1, abs(t17)) + abs(t17) * lerp(t23, 1, t20) + 0.00000999999975)))), 0);
        	float t30 = saturate(dot(t4, t26));
        	float t31 = t30 * t30;
        	float t32 = dot((float2)t31, (float2)(1 - t8.y)) - 0.5;
        	float t33 = t20 * ((t32 * (t18 * (t19 * t19)) + 1) * (t32 * (t21 * (t22 * t22)) + 1));
        	float t34 = 1 - t30;
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float t37 = _t3.Sample(sampler_t3, dot(t9, t9)).x;
        	float t38 = saturate(dot(_pad_cb1[46], t10)) * t37;
        	float3 t39 = t38 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t8.x + 0.959999979) * t7 * (t33 * t39) + t39 * t29 * lerp(t24, 1, t36), 1);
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
        // 变体来源: Shimmer.p0.50.Vertex + Shimmer.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB2_0;
        float4 _texcoord_ST;
        
        cbuffer UnityPerDraw : register(b1)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixV : packoffset(c9);
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[12].xy + _pad_cb0[12].zw;
        	o.texcoord4 = -(_pad_cb2[9].z * t1.x + t1.y * _pad_cb2[10].z + _pad_cb2[11].z * t1.z + _pad_cb2[12].z * t1.w);
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.color = i.color;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).w - _pad_cb0[11].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - _pad_cb0[9].x) + 1);
        	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
        	float t5 = t4 * (t4 * t4) + _pad_cb0[9].y;
        	float2 t6 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float2 t8 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t9 = _t0.Sample(sampler_t0, t8).xyw;
        	float2 t10 = 2 * float2(t9.x * t9.z, t9.y) - 1;
        	float t11 = sqrt(1 - min(dot(t10, t10), 1));
        	float t12 = i.texcoord1.x * t10.x + i.texcoord1.y * t10.y + i.texcoord1.z * t11;
        	float t13 = i.texcoord2.x * t10.x + i.texcoord2.y * t10.y + i.texcoord2.z * t11;
        	float t14 = i.texcoord3.x * t10.x + i.texcoord3.y * t10.y + i.texcoord3.z * t11;
        	float t15 = _t3.Sample(sampler_t3, t6).x;
        	float t16 = -0.959999979 * t15 + 0.959999979;
        	float3 t17 = normalize(float3(t12, t13, t14));
        	float3 t18 = _t2.Sample(sampler_t2, t7).xyz * _pad_cb0[7].x * _uCB2_0.x + t5 * (t1 * _pad_cb0[8].xyz * t2 * i.color.z) * _uCB2_0.y;
        	o.sv_target = float4(t16 * t0, 1);
        	o.sv_target1 = float4(t15 * (t0 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t6).w);
        	o.sv_target2 = float4(0.5 * t17 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t18), 1);
        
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
        // 变体来源: Shimmer.p0.62.Vertex + Shimmer.p0.70.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b1)
        {
        	float4 unity_LightShadowBias : packoffset(c5);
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
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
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
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        	float4 color : COLOR;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).w - _pad_cb0[11].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - _pad_cb0[9].x) + 1);
        	float t2 = 0.300000012 * (sin(2 * _pad_cb1[0].y) + 1) + 0.200000003;
        	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
        	float t5 = t4 * (t4 * t4) + _pad_cb0[9].y;
        	float2 t6 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float2 t8 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	int t9 = i.sv_instanceid + asint(_pad_cb2[0].x);
        	float3 t10 = _t0.Sample(sampler_t0, t8).xyw;
        	float2 t11 = 2 * float2(t10.x * t10.z, t10.y) - 1;
        	float t12 = sqrt(1 - min(dot(t11, t11), 1));
        	float t13 = i.texcoord1.x * t11.x + i.texcoord1.y * t11.y + i.texcoord1.z * t12;
        	float t14 = i.texcoord2.x * t11.x + i.texcoord2.y * t11.y + i.texcoord2.z * t12;
        	float t15 = i.texcoord3.x * t11.x + i.texcoord3.y * t11.y + i.texcoord3.z * t12;
        	float t16 = _t3.Sample(sampler_t3, t6).x;
        	float t17 = -0.959999979 * t16 + 0.959999979;
        	float3 t18 = normalize(float3(t13, t14, t15));
        	float3 t19 = _t2.Sample(sampler_t2, t7).xyz * _pad_cb0[7].x * _pad_cb3[t9].x + t5 * (t1 * _pad_cb0[8].xyz * t2 * i.color.z) * _pad_cb3[t9].y;
        	o.sv_target = float4(t17 * t0, 1);
        	o.sv_target1 = float4(t16 * (t0 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t6).w);
        	o.sv_target2 = float4(0.5 * t18 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t19), 1);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t0.Sample(sampler_t0, i.texcoord1.xy * _pad_cb0[5].xy + _pad_cb0[5].zw).w - _pad_cb0[11].x);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
