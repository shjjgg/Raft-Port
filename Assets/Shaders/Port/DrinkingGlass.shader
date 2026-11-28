// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/DrinkingGlass"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicSmoothness ("Metallic Smoothness", 2D) = "black" {}
    _TextureSample2 ("Texture Sample 2", 2D) = "bump" {}
    _Fresnel_Bias ("Fresnel_Bias", Float) = 0
    _FresnelColor ("FresnelColor", Float) = 0
    _Fresnel_Scale ("Fresnel_Scale", Float) = 1
    _Fresnel_Power ("Fresnel_Power", Float) = 5
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" "Queue"="Geometry+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: DrinkingGlass.p0.0.Vertex + DrinkingGlass.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _texcoord_ST;
        
        cbuffer UnityPerDraw : register(b1)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b2)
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
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        TextureCube _t3;
        TextureCube _t4;
        Texture3D _t5;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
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
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t6 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t7 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float3 t8 = _t0.Sample(sampler_t0, t6).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float3 t11 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t0 = float3(i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10, i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10, i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10);
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t3 = 1 / length(t2);
        	float3 t1 = t2 * t3;
        	float t4 = 1 - (i.texcoord1.z * t1.x + i.texcoord2.z * t1.y + i.texcoord3.z * t1.z);
        	float t5 = saturate(_pad_cb0[7].y * pow(1 - dot(t0, t1), _pad_cb0[7].z) + _pad_cb0[7].x);
        	float t12 = saturate(t5 + _t2.Sample(sampler_t2, t7).w);
        	float t13 = saturate(t4 * t4 + _t2.Sample(sampler_t2, t7).x);
        	float3 t14 = lerp(t11, _pad_cb0[6].xyz, t5);
        	float4 t15;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t16 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t17 = max(0.25 * t16.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t18 = t16.yz * _pad_cb4[5].yz;
        		t15 = _t5.Sample(sampler_t5, float3(t17, t18));
        	} else {
        		t15 = 1;
        	}
        	float t20 = saturate(dot(_pad_cb2[46], t15));
        	float3 t19 = normalize(t0);
        	float t21 = 1 - t12;
        	t0 = reflect(-t1, t19);
        	float3 t22 = t20 * _pad_cb0[2].xyz;
        	float3 t23;
        	if (_pad_cb3[2].w > 0) {
        		float3 t24 = normalize(t0);
        		float t25 = min(t24.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t24.z : (_pad_cb3[1].z - i.texcoord3.w) / t24.z, min(t24.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t24.y : (_pad_cb3[1].y - i.texcoord2.w) / t24.y, t24.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t24.x : (_pad_cb3[1].x - i.texcoord1.w) / t24.x));
        		t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t24 * t25;
        	} else {
        		t23 = t0;
        	}
        	float t26 = 6 * ((-0.699999988 * t21 + 1.70000005) * t21);
        	float4 t28 = _t3.SampleLevel(sampler_t3, t23, t26);
        	float3 t29 = t28.xyz;
        	float t27 = pow(_pad_cb3[3].w * (t28.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t30 = t27 * t28.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t31 = normalize(t0);
        			float t32 = min(t31.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t31.z : (_pad_cb3[5].z - i.texcoord3.w) / t31.z, min(t31.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t31.y : (_pad_cb3[5].y - i.texcoord2.w) / t31.y, t31.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t31.x : (_pad_cb3[5].x - i.texcoord1.w) / t31.x));
        			t0 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t31 * t32;
        		}
        		float4 t33 = _t4.SampleLevel(sampler_t4, t0, t26);
        		float t34 = pow(_pad_cb3[7].w * (t33.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t30 = lerp(t33.xyz * t34, t27 * t29, _pad_cb3[1].w);
        	}
        	float t35 = dot(t19, t1);
        	float t36 = 1 - abs(t35);
        	float t37 = t36 * t36;
        	float t38 = t36 * (t37 * t37);
        	float t39 = saturate(dot(_WorldSpaceLightPos0.xyz, t19));
        	float t40 = 1 - t39;
        	float t41 = t40 * t40;
        	float t42 = max(t21 * t21, 0.00200000009);
        	float t43 = 1 / (t42 * t42 + 1);
        	float3 t44 = t13 * (t14 - 0.0399999991) + 0.0399999991;
        	float3 t45 = t2 * t3 + _WorldSpaceLightPos0.xyz;
        	float3 t46 = t45 * rsqrt(max(dot(t45, t45), 0.00100000005));
        	float t47 = saturate(dot(t19, t46));
        	float t48 = (t47 * (t42 * t42) - t47) * t47 + 1;
        	float t49 = t39 * (3.14159274 * (0.5 / (t39 * lerp(t42, 1, abs(t35)) + abs(t35) * lerp(t42, 1, t39) + 0.00000999999975) * (0.318309873 * (t42 * t42) / (t48 * t48 + 0.000000100000001)))) * (dot(t44, t44) != 0 ? 1.0 : 0);
        	float t50 = saturate(dot(_WorldSpaceLightPos0.xyz, t46));
        	float t51 = t50 * t50;
        	float t52 = dot((float2)t51, (float2)t21) - 0.5;
        	float t53 = t39 * ((t52 * t38 + 1) * (t52 * (t40 * (t41 * t41)) + 1));
        	float t54 = 1 - t50;
        	float t55 = t54 * t54;
        	float t56 = t54 * (t55 * t55);
        	float t57 = -0.959999979 * t13 + 0.959999979;
        	float t58 = min(t12 - t57 + 1, 1);
        	return float4(t57 * t14 * (t53 * t22) + t22 * t49 * lerp(t44, 1, t56) + t30 * t43 * lerp(t44, t58, t38), 1);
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
        // 变体来源: DrinkingGlass.p0.20.Vertex + DrinkingGlass.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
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
        cbuffer UnityPerDraw : register(b0)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        TextureCube _t3;
        TextureCube _t4;
        Texture3D _t5;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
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
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t6 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t7 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float3 t8 = _t0.Sample(sampler_t0, t6).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float3 t11 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t0 = float3(i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10, i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10, i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10);
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t3 = 1 / length(t2);
        	float3 t1 = t2 * t3;
        	float t4 = 1 - (i.texcoord1.z * t1.x + i.texcoord2.z * t1.y + i.texcoord3.z * t1.z);
        	float t5 = saturate(_pad_cb0[7].y * pow(1 - dot(t0, t1), _pad_cb0[7].z) + _pad_cb0[7].x);
        	float t12 = saturate(t5 + _t2.Sample(sampler_t2, t7).w);
        	float t13 = saturate(t4 * t4 + _t2.Sample(sampler_t2, t7).x);
        	float3 t14 = lerp(t11, _pad_cb0[6].xyz, t5);
        	float4 t15;
        	if (_uCB4_0.x == 1) {
        		float3 t16 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t17 = max(0.25 * t16.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t18 = t16.yz * _uCB4_5.yz;
        		t15 = _t5.Sample(sampler_t5, float3(t17, t18));
        	} else {
        		t15 = 1;
        	}
        	float t20 = saturate(dot(_uCB2_46, t15));
        	float3 t19 = normalize(t0);
        	float t21 = 1 - t12;
        	t0 = reflect(-t1, t19);
        	float3 t22 = t20 * unity_ObjectToWorld[2].xyz;
        	float3 t23;
        	if (_uCB3_2.w > 0) {
        		float3 t24 = normalize(t0);
        		float t25 = min(t24.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t24.z : (_uCB3_1.z - i.texcoord3.w) / t24.z, min(t24.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t24.y : (_uCB3_1.y - i.texcoord2.w) / t24.y, t24.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t24.x : (_uCB3_1.x - i.texcoord1.w) / t24.x));
        		t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t24 * t25;
        	} else {
        		t23 = t0;
        	}
        	float t26 = 6 * ((-0.699999988 * t21 + 1.70000005) * t21);
        	float4 t28 = _t3.SampleLevel(sampler_t3, t23, t26);
        	float3 t29 = t28.xyz;
        	float t27 = pow(_uCB3_3.w * (t28.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t30 = t27 * t28.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t31 = normalize(t0);
        			float t32 = min(t31.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t31.z : (_uCB3_5.z - i.texcoord3.w) / t31.z, min(t31.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t31.y : (_uCB3_5.y - i.texcoord2.w) / t31.y, t31.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t31.x : (_uCB3_5.x - i.texcoord1.w) / t31.x));
        			t0 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t31 * t32;
        		}
        		float4 t33 = _t4.SampleLevel(sampler_t4, t0, t26);
        		float t34 = pow(_uCB3_7.w * (t33.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t30 = lerp(t33.xyz * t34, t27 * t29, _uCB3_1.w);
        	}
        	float t35 = dot(t19, t1);
        	float t36 = 1 - abs(t35);
        	float t37 = t36 * t36;
        	float t38 = t36 * (t37 * t37);
        	float t39 = saturate(dot(_uCB2_0.xyz, t19));
        	float t40 = 1 - t39;
        	float t41 = t40 * t40;
        	float t42 = max(t21 * t21, 0.00200000009);
        	float t43 = 1 / (t42 * t42 + 1);
        	float3 t44 = t13 * (t14 - 0.0399999991) + 0.0399999991;
        	float3 t45 = t2 * t3 + _uCB2_0.xyz;
        	float3 t46 = t45 * rsqrt(max(dot(t45, t45), 0.00100000005));
        	float t47 = saturate(dot(t19, t46));
        	float t48 = (t47 * (t42 * t42) - t47) * t47 + 1;
        	float t49 = t39 * (3.14159274 * (0.5 / (t39 * lerp(t42, 1, abs(t35)) + abs(t35) * lerp(t42, 1, t39) + 0.00000999999975) * (0.318309873 * (t42 * t42) / (t48 * t48 + 0.000000100000001)))) * (dot(t44, t44) != 0 ? 1.0 : 0);
        	float t50 = saturate(dot(_uCB2_0.xyz, t46));
        	float t51 = t50 * t50;
        	float t52 = dot((float2)t51, (float2)t21) - 0.5;
        	float t53 = t39 * ((t52 * t38 + 1) * (t52 * (t40 * (t41 * t41)) + 1));
        	float t54 = 1 - t50;
        	float t55 = t54 * t54;
        	float t56 = t54 * (t55 * t55);
        	float t57 = -0.959999979 * t13 + 0.959999979;
        	float t58 = min(t12 - t57 + 1, 1);
        	return float4(t57 * t14 * (t53 * t22) + t22 * t49 * lerp(t44, 1, t56) + t30 * t43 * lerp(t44, t58, t38), 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t8 = i.texcoord * _uCB0_8.xy + _uCB0_8.zw;
        	float2 t9 = i.texcoord * _uCB0_12.xy + _uCB0_12.zw;
        	float3 t10 = _t0.Sample(sampler_t0, t8).xyw;
        	float2 t11 = 2 * float2(t10.x * t10.z, t10.y) - 1;
        	float t12 = sqrt(1 - min(dot(t11, t11), 1));
        	float3 t13 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_9.xy + _uCB0_9.zw).xyz;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t4 = 1 / length(t0);
        	float t3 = normalize(_pad_cb0[4].xyz - i.texcoord4).x;
        	float t2 = normalize(_pad_cb0[4].xyz - i.texcoord4).y;
        	float t1 = normalize(_pad_cb0[4].xyz - i.texcoord4).z;
        	float t6 = 1 - (i.texcoord1.z * t3 + i.texcoord2.z * t2 + i.texcoord3.z * t1);
        	float t14 = saturate(t6 * t6 + _t2.Sample(sampler_t2, t9).x);
        	float3 t15 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float3 t5 = float3(i.texcoord1.x * t11.x + i.texcoord1.y * t11.y + i.texcoord1.z * t12, i.texcoord2.x * t11.x + i.texcoord2.y * t11.y + i.texcoord2.z * t12, i.texcoord3.x * t11.x + i.texcoord3.y * t11.y + i.texcoord3.z * t12);
        	float t7 = saturate(_uCB0_11.y * pow(1 - dot(t5, float3(t3, t2, t1)), _uCB0_11.z) + _uCB0_11.x);
        	float4 t16 = float4(t4 * t0, saturate(t7 + _t2.Sample(sampler_t2, t9).w));
        	float3 t17 = lerp(t13, _uCB0_10.xyz, t7);
        	float4 t18;
        	if (_uCB3_0.x == 1) {
        		float3 t19 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t20 = max(0.25 * t19.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t18 = _t4.Sample(sampler_t4, float3(t20, t19.yz));
        	} else {
        		t18 = 1;
        	}
        	float t21 = max((1 - t16.w) * (1 - t16.w), 0.00200000009);
        	float3 t22 = t14 * (t17 - 0.0399999991) + 0.0399999991;
        	float3 t23 = t0 * t4 + float3(t3, t2, t1);
        	float3 t24 = t23 * rsqrt(max(dot(t23, t23), 0.00100000005));
        	float t25 = saturate(t16.x * t24.x + t16.y * t24.y + t16.z * t24.z);
        	float t26 = t25 * t25;
        	float t27 = dot((float2)t26, (float2)(1 - t16.w)) - 0.5;
        	float t28 = 1 - t25;
        	float t29 = t28 * t28;
        	float t30 = t28 * (t29 * t29);
        	float3 t31 = normalize(t5);
        	float t32 = saturate(t31.x * t24.x + t31.y * t24.y + t31.z * t24.z);
        	float t33 = (t32 * (t21 * t21) - t32) * t32 + 1;
        	float t34 = t31.x * t3 + t31.y * t2 + t31.z * t1;
        	float t35 = 1 - abs(t34);
        	float t36 = t35 * t35;
        	float t37 = saturate(dot(t31, t16.xyz));
        	float t38 = 1 - t37;
        	float t39 = t38 * t38;
        	float t40 = t37 * ((t27 * (t35 * (t36 * t36)) + 1) * (t27 * (t38 * (t39 * t39)) + 1));
        	float t41 = (dot(t22, t22) != 0 ? 1.0 : 0) * (t37 * (3.14159274 * (0.318309873 * (t21 * t21) / (t33 * t33 + 0.000000100000001) * (0.5 / (t37 * lerp(t21, 1, abs(t34)) + abs(t34) * lerp(t21, 1, t37) + 0.00000999999975)))));
        	float t42 = _t3.Sample(sampler_t3, dot(t15, t15)).x;
        	float t43 = saturate(dot(_pad_cb1[46], t18)) * t42;
        	float3 t44 = t43 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t14 + 0.959999979) * t17 * (t40 * t44) + t44 * t41 * lerp(t22, 1, t30), 1);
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
        // 变体来源: DrinkingGlass.p0.50.Vertex + DrinkingGlass.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _texcoord_ST;
        
        cbuffer UnityPerDraw : register(b1)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b2)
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
        	float4 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        };
        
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
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float t0 = i.texcoord.y * _pad_cb0[4].y + _pad_cb0[4].w;
        	float3 t1 = normalize(_pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w));
        	float t2 = 1 - (i.texcoord1.z * t1.x + i.texcoord2.z * t1.y + i.texcoord3.z * t1.z);
        	float t3 = i.texcoord.x * _pad_cb0[4].x + _pad_cb0[4].z;
        	float2 t4 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float t5 = saturate(t2 * t2 + _t2.Sample(sampler_t2, t4).x);
        	float t6 = -0.959999979 * t5 + 0.959999979;
        	float3 t7 = _t0.Sample(sampler_t0, float2(t3, t0)).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float t9 = sqrt(1 - min(dot(t8, t8), 1));
        	float t10 = i.texcoord1.x * t8.x + i.texcoord1.y * t8.y + i.texcoord1.z * t9;
        	float t11 = i.texcoord2.x * t8.x + i.texcoord2.y * t8.y + i.texcoord2.z * t9;
        	float t12 = i.texcoord3.x * t8.x + i.texcoord3.y * t8.y + i.texcoord3.z * t9;
        	float t13 = saturate(_pad_cb0[7].y * pow(1 - (t10 * t1.x + t11 * t1.y + t12 * t1.z), _pad_cb0[7].z) + _pad_cb0[7].x);
        	float3 t14 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t15 = lerp(t14, _pad_cb0[6].xyz, t13);
        	float3 t16 = normalize(float3(t10, t11, t12));
        	o.sv_target = float4(t6 * t15, 1);
        	o.sv_target1 = float4(t5 * (t15 - 0.0399999991) + 0.0399999991, saturate(_t2.Sample(sampler_t2, t4).w + t13));
        	o.sv_target2 = float4(0.5 * t16 + 0.5, 1);
        	o.sv_target3 = 1;
        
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
        // 变体来源: DrinkingGlass.p0.62.Vertex + DrinkingGlass.p0.68.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b1)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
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
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float t0 = i.texcoord.y * _pad_cb0[4].y + _pad_cb0[4].w;
        	float3 t1 = normalize(_pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w));
        	float t2 = 1 - (i.texcoord1.z * t1.x + i.texcoord2.z * t1.y + i.texcoord3.z * t1.z);
        	float t3 = i.texcoord.x * _pad_cb0[4].x + _pad_cb0[4].z;
        	float2 t4 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float t5 = saturate(t2 * t2 + _t2.Sample(sampler_t2, t4).x);
        	float t6 = -0.959999979 * t5 + 0.959999979;
        	float3 t7 = _t0.Sample(sampler_t0, float2(t3, t0)).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float t9 = sqrt(1 - min(dot(t8, t8), 1));
        	float t10 = i.texcoord1.x * t8.x + i.texcoord1.y * t8.y + i.texcoord1.z * t9;
        	float t11 = i.texcoord2.x * t8.x + i.texcoord2.y * t8.y + i.texcoord2.z * t9;
        	float t12 = i.texcoord3.x * t8.x + i.texcoord3.y * t8.y + i.texcoord3.z * t9;
        	float t13 = saturate(_pad_cb0[7].y * pow(1 - (t10 * t1.x + t11 * t1.y + t12 * t1.z), _pad_cb0[7].z) + _pad_cb0[7].x);
        	float3 t14 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t15 = lerp(t14, _pad_cb0[6].xyz, t13);
        	float3 t16 = normalize(float3(t10, t11, t12));
        	o.sv_target = float4(t6 * t15, 1);
        	o.sv_target1 = float4(t5 * (t15 - 0.0399999991) + 0.0399999991, saturate(_t2.Sample(sampler_t2, t4).w + t13));
        	o.sv_target2 = float4(0.5 * t16 + 0.5, 1);
        	o.sv_target3 = 1;
        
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
