// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('QUEUE', 'Transparent+0'), ('RenderType', 'Transparent')]
// subshader 0: 装配 3/3 个 pass
Shader "Raft/Port/GlassWater"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _TransitionDistance ("TransitionDistance", Float) = 75
    _ColorAlpha ("Color/Alpha", Float) = 1
    _Falloff ("Falloff", Float) = 0.5
    _Normal ("Normal", 2D) = "bump" {}
    _MetallicRSmoothnessA ("Metallic(R) Smoothness(A)", 2D) = "white" {}
    _Smoothness ("Smoothness", Color) = (1,0,1,0)
    _Metallic ("Metallic", Color) = (0,0,1,0)
    _Fresnel ("Fresnel", Color) = (0,0,1,0)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _NormalStrength ("NormalStrength", Color) = (1,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Transparent" "Queue"="Transparent+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: GlassWater.p0.0.Vertex + GlassWater.p0.6.Fragment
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
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t1;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float2 t4 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float3 t5 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t6 = (2 * float2(t5.x * t5.z, t5.y) - 1) * _pad_cb0[4].x;
        	float t7 = sqrt(1 - min(dot(t6, t6), 1));
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t8 = _t2.Sample(sampler_t2, t4).x * _pad_cb0[9].x;
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float4 t9 = float4(i.texcoord1.x * t6.x + i.texcoord1.y * t6.y + i.texcoord1.z * t7, i.texcoord2.x * t6.x + i.texcoord2.y * t6.y + i.texcoord2.z * t7, i.texcoord3.x * t6.x + i.texcoord3.y * t6.y + i.texcoord3.z * t7, _t2.Sample(sampler_t2, t4).w);
        	float3 t10 = t0 * _pad_cb0[7].xyz;
        	float t2 = 1 / length(t1);
        	float3 t11 = t1 * t2;
        	float4 t12;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t13 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t14 = max(0.25 * t13.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t15 = t13.yz * _pad_cb4[5].yz;
        		t12 = _t5.Sample(sampler_t5, float3(t14, t15));
        	} else {
        		t12 = 1;
        	}
        	float t17 = saturate(dot(_pad_cb2[46], t12));
        	float3 t16 = normalize(t9.xyz);
        	float t18 = -t9.w * _pad_cb0[9].y + 1;
        	float3 t19 = reflect(-t11, t16);
        	float3 t20 = t17 * _pad_cb0[2].xyz;
        	float3 t21;
        	if (_pad_cb3[2].w > 0) {
        		float3 t22 = normalize(t19);
        		float t23 = min(t22.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t22.z : (_pad_cb3[1].z - i.texcoord3.w) / t22.z, min(t22.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t22.y : (_pad_cb3[1].y - i.texcoord2.w) / t22.y, t22.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t22.x : (_pad_cb3[1].x - i.texcoord1.w) / t22.x));
        		t21 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t22 * t23;
        	} else {
        		t21 = t19;
        	}
        	float t24 = 6 * ((-0.699999988 * t18 + 1.70000005) * t18);
        	float4 t26 = _t3.SampleLevel(sampler_t3, t21, t24);
        	float3 t27 = t26.xyz;
        	float t25 = pow(_pad_cb3[3].w * (t26.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t28 = t25 * t26.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t29 = normalize(t19);
        			float t30 = min(t29.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t29.z : (_pad_cb3[5].z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t29.y : (_pad_cb3[5].y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t29.x : (_pad_cb3[5].x - i.texcoord1.w) / t29.x));
        			t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t29 * t30;
        		}
        		float4 t31 = _t4.SampleLevel(sampler_t4, t19, t24);
        		float t32 = pow(_pad_cb3[7].w * (t31.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t28 = lerp(t31.xyz * t32, t25 * t27, _pad_cb3[1].w);
        	}
        	float t33 = dot(t16, t11);
        	float t34 = 1 - abs(t33);
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float t37 = saturate(dot(_WorldSpaceLightPos0.xyz, t16));
        	float t38 = 1 - t37;
        	float t39 = t38 * t38;
        	float3 t40 = t8 * (t0 * _pad_cb0[7].xyz - 0.0399999991) + 0.0399999991;
        	float t41 = max(t18 * t18, 0.00200000009);
        	float t42 = 1 / (t41 * t41 + 1);
        	float3 t43 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t44 = t43 * rsqrt(max(dot(t43, t43), 0.00100000005));
        	float t45 = saturate(dot(t16, t44));
        	float t46 = (t45 * (t41 * t41) - t45) * t45 + 1;
        	float t47 = max(t37 * (3.14159274 * (0.5 / (t37 * lerp(t41, 1, abs(t33)) + abs(t33) * lerp(t41, 1, t37) + 0.00000999999975) * (0.318309873 * (t41 * t41) / (t46 * t46 + 0.000000100000001)))), 0) * (dot(t40, t40) != 0 ? 1.0 : 0);
        	float t48 = saturate(dot(_WorldSpaceLightPos0.xyz, t44));
        	float t49 = t48 * t48;
        	float t50 = dot((float2)t49, (float2)t18) - 0.5;
        	float t51 = t37 * ((t50 * t36 + 1) * (t50 * (t38 * (t39 * t39)) + 1));
        	float t52 = 1 - t48;
        	float t53 = t52 * t52;
        	float t54 = t52 * (t53 * t53);
        	float t55 = -0.959999979 * t8 + 0.959999979;
        	float t56 = saturate(1 - t55 + t9.w * _pad_cb0[9].y);
        	float t57 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w;
        	return float4(t55 * t10 * (t51 * t20) + t20 * t47 * lerp(t40, 1, t54) + t28 * t42 * lerp(t40, t56, t36), saturate((1.14999998 * pow(1 - dot(t9.xyz, t11), 1.11000001) + _pad_cb0[9].z) * (t57 * _pad_cb0[7].w) * (1 - min(pow(length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb1[4].xyz) / _pad_cb0[9].w, _pad_cb0[10].x), 1))));
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend SrcAlpha One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: GlassWater.p0.8.Vertex + GlassWater.p0.15.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_13;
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
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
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
        
        cbuffer UnityProbeVolume : register(b3)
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
        };
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t1;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_5.xy + _uCB0_5.zw;
        	float2 t4 = i.texcoord * _uCB0_8.xy + _uCB0_8.zw;
        	float3 t5 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t6 = (2 * float2(t5.x * t5.z, t5.y) - 1) * _uCB0_4.x;
        	float t7 = sqrt(1 - min(dot(t6, t6), 1));
        	float3 t1 = _pad_cb0[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t8 = _t2.Sample(sampler_t2, t4).x * _uCB0_9.x;
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_6.xy + _uCB0_6.zw).xyz;
        	float4 t9 = float4(i.texcoord1.x * t6.x + i.texcoord1.y * t6.y + i.texcoord1.z * t7, i.texcoord2.x * t6.x + i.texcoord2.y * t6.y + i.texcoord2.z * t7, i.texcoord3.x * t6.x + i.texcoord3.y * t6.y + i.texcoord3.z * t7, _t2.Sample(sampler_t2, t4).w);
        	float3 t10 = t0 * _uCB0_7.xyz;
        	float t2 = 1 / length(t1);
        	float3 t11 = t1 * t2;
        	float4 t12;
        	if (_uCB4_0.x == 1) {
        		float3 t13 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t14 = max(0.25 * t13.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t15 = t13.yz * _uCB4_5.yz;
        		t12 = _t5.Sample(sampler_t5, float3(t14, t15));
        	} else {
        		t12 = 1;
        	}
        	float t17 = saturate(dot(_uCB2_46, t12));
        	float3 t16 = normalize(t9.xyz);
        	float t18 = -t9.w * _uCB0_9.y + 1;
        	float3 t19 = reflect(-t11, t16);
        	float3 t20 = t17 * _uCB0_2.xyz;
        	float3 t21;
        	if (_uCB3_2.w > 0) {
        		float3 t22 = normalize(t19);
        		float t23 = min(t22.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t22.z : (_uCB3_1.z - i.texcoord3.w) / t22.z, min(t22.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t22.y : (_uCB3_1.y - i.texcoord2.w) / t22.y, t22.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t22.x : (_uCB3_1.x - i.texcoord1.w) / t22.x));
        		t21 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t22 * t23;
        	} else {
        		t21 = t19;
        	}
        	float t24 = 6 * ((-0.699999988 * t18 + 1.70000005) * t18);
        	float4 t26 = _t3.SampleLevel(sampler_t3, t21, t24);
        	float3 t27 = t26.xyz;
        	float t25 = pow(_uCB3_3.w * (t26.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t28 = t25 * t26.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t29 = normalize(t19);
        			float t30 = min(t29.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t29.z : (_uCB3_5.z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t29.y : (_uCB3_5.y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t29.x : (_uCB3_5.x - i.texcoord1.w) / t29.x));
        			t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t29 * t30;
        		}
        		float4 t31 = _t4.SampleLevel(sampler_t4, t19, t24);
        		float t32 = pow(_uCB3_7.w * (t31.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t28 = lerp(t31.xyz * t32, t25 * t27, _uCB3_1.w);
        	}
        	float t33 = dot(t16, t11);
        	float t34 = 1 - abs(t33);
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float t37 = saturate(dot(_pad_cb1[0].xyz, t16));
        	float t38 = 1 - t37;
        	float t39 = t38 * t38;
        	float3 t40 = t8 * (t0 * _uCB0_7.xyz - 0.0399999991) + 0.0399999991;
        	float t41 = max(t18 * t18, 0.00200000009);
        	float t42 = 1 / (t41 * t41 + 1);
        	float3 t43 = t1 * t2 + _pad_cb1[0].xyz;
        	float3 t44 = t43 * rsqrt(max(dot(t43, t43), 0.00100000005));
        	float t45 = saturate(dot(t16, t44));
        	float t46 = (t45 * (t41 * t41) - t45) * t45 + 1;
        	float t47 = max(t37 * (3.14159274 * (0.5 / (t37 * lerp(t41, 1, abs(t33)) + abs(t33) * lerp(t41, 1, t37) + 0.00000999999975) * (0.318309873 * (t41 * t41) / (t46 * t46 + 0.000000100000001)))), 0) * (dot(t40, t40) != 0 ? 1.0 : 0);
        	float t48 = saturate(dot(_pad_cb1[0].xyz, t44));
        	float t49 = t48 * t48;
        	float t50 = dot((float2)t49, (float2)t18) - 0.5;
        	float t51 = t37 * ((t50 * t36 + 1) * (t50 * (t38 * (t39 * t39)) + 1));
        	float t52 = 1 - t48;
        	float t53 = t52 * t52;
        	float t54 = t52 * (t53 * t53);
        	float t55 = -0.959999979 * t8 + 0.959999979;
        	float t56 = saturate(1 - t55 + t9.w * _uCB0_9.y);
        	float t57 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_6.xy + _uCB0_6.zw).w;
        	return float4(t55 * t10 * (t51 * t20) + t20 * t47 * lerp(t40, 1, t54) + t28 * t42 * lerp(t40, t56, t36), saturate((1.14999998 * pow(1 - dot(t9.xyz, t11), 1.11000001) + _uCB0_9.z) * (t57 * _uCB0_7.w) * (1 - min(pow(length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb0[4].xyz) / _uCB0_9.w, _uCB0_10.x), 1))));
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_9.xy + _uCB0_9.zw;
        	float2 t4 = i.texcoord * _uCB0_12.xy + _uCB0_12.zw;
        	float3 t5 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t6 = (2 * float2(t5.x * t5.z, t5.y) - 1) * _uCB0_8.x;
        	float t7 = sqrt(1 - min(dot(t6, t6), 1));
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float4 t8 = float4(t1 * t0, _t2.Sample(sampler_t2, t4).x * _uCB0_13.x);
        	float3 t9 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float3 t10 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float3 t2 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_10.xy + _uCB0_10.zw).xyz;
        	float4 t11 = float4(i.texcoord1.x * t6.x + i.texcoord1.y * t6.y + i.texcoord1.z * t7, i.texcoord2.x * t6.x + i.texcoord2.y * t6.y + i.texcoord2.z * t7, i.texcoord3.x * t6.x + i.texcoord3.y * t6.y + i.texcoord3.z * t7, _t2.Sample(sampler_t2, t4).w);
        	float3 t12 = t2 * _uCB0_11.xyz;
        	float4 t13;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t14 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb2[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb2[2].xyz + _pad_cb2[3].xyz * i.texcoord4.z + _pad_cb2[4].xyz : i.texcoord4) - _pad_cb2[6].xyz) * _pad_cb2[5].xyz;
        		float t15 = max(0.25 * t14.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t13 = _t4.Sample(sampler_t4, float3(t15, t14.yz));
        	} else {
        		t13 = 1;
        	}
        	float3 t16 = t8.w * (t2 * _uCB0_11.xyz - 0.0399999991) + 0.0399999991;
        	float t17 = -t11.w * _uCB0_13.y + 1;
        	float t18 = max(t17 * t17, 0.00200000009);
        	float t19 = t18 * t18;
        	float3 t20 = normalize(t11.xyz);
        	float t21 = dot(t20, t9);
        	float t22 = 1 - abs(t21);
        	float t23 = t22 * t22;
        	float t24 = saturate(dot(t20, t8.xyz));
        	float t25 = 1 - t24;
        	float t26 = t25 * t25;
        	float3 t27 = t0 * t1 + t9;
        	float3 t28 = t27 * rsqrt(max(dot(t27, t27), 0.00100000005));
        	float t29 = saturate(dot(t20, t28));
        	float t30 = (t29 * t19 - t29) * t29 + 1;
        	float t31 = (dot(t16, t16) != 0 ? 1.0 : 0) * max(t24 * (3.14159274 * (0.318309873 * t19 / (t30 * t30 + 0.000000100000001) * (0.5 / (t24 * lerp(t18, 1, abs(t21)) + abs(t21) * lerp(t18, 1, t24) + 0.00000999999975)))), 0);
        	float t32 = saturate(dot(t8.xyz, t28));
        	float t33 = t32 * t32;
        	float t34 = dot((float2)t33, (float2)t17) - 0.5;
        	float t35 = t24 * ((t34 * (t22 * (t23 * t23)) + 1) * (t34 * (t25 * (t26 * t26)) + 1));
        	float t36 = 1 - t32;
        	float t37 = t36 * t36;
        	float t38 = t36 * (t37 * t37);
        	float t39 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_10.xy + _uCB0_10.zw).w;
        	float t40 = _t3.Sample(sampler_t3, dot(t10, t10)).x;
        	float t41 = saturate(dot(_pad_cb1[46], t13)) * t40;
        	float3 t42 = t41 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t8.w + 0.959999979) * t12 * (t35 * t42) + t42 * t31 * lerp(t16, 1, t38), saturate((1.14999998 * pow(1 - dot(t11.xyz, t9), 1.11000001) + _uCB0_13.z) * (t39 * _uCB0_11.w) * (1 - min(pow(length(i.texcoord4 - _pad_cb0[4].xyz) / _uCB0_13.w, _uCB0_14.x), 1))));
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
        // 变体来源: GlassWater.p0.20.Vertex + GlassWater.p0.22.Fragment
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
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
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
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture3D _t2;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        };
        
        struct PS_IN
        {
        	noperspective float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        float4x4 unity_ObjectToWorld;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(i.position, unity_ObjectToWorld);
        	float3 t1 = -t0.xyz * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	float3 t2 = mul(i.tangent.xyz, (float3x3)unity_ObjectToWorld).yzx;
        	float t3 = dot(_pad_cb2[6].xyz, i.normal);
        	float t4 = dot(_pad_cb2[4].xyz, i.normal);
        	float t5 = dot(_pad_cb2[5].xyz, i.normal);
        	float t6 = dot(normalize(float3(t4, t5, t3)), normalize(t1));
        	float t7 = sqrt(-t6 * t6 + 1) * _pad_cb1[5].z;
        	float3 t8 = _pad_cb1[5].z != 0 ? -normalize(float3(t4, t5, t3)) * t7 + t0.xyz : t0.xyz;
        	float4 t9 = _pad_cb3[17] * t8.x + t8.y * _pad_cb3[18] + _pad_cb3[19] * t8.z;
        	float t10 = i.tangent.w * _pad_cb2[9].w;
        	float4 t11 = _pad_cb3[20] * t0.w;
        	float t12 = t11.z + t9.z + max(min(_pad_cb1[5].x / (t11.w + t9.w), 0), -1);
        	o.sv_position = float4(t11.xy + t9.xy, lerp(t12, min(t11.w + t9.w, t12), _pad_cb1[5].y), t11.w + t9.w);
        	o.texcoord1 = i.texcoord.xy;
        	o.texcoord2 = float4(normalize(t2.zyx).x, t10 * (normalize(float3(t3, t4, t5)).z * normalize(t2.zyx).y - normalize(t2.zyx).z * normalize(float3(t3, t4, t5)).x), normalize(float3(t3, t4, t5)).y, dot(float4(unity_ObjectToWorld[0].x, unity_ObjectToWorld[1].x, unity_ObjectToWorld[2].x, unity_ObjectToWorld[3].x), i.position));
        	o.texcoord3 = float4(normalize(t2.zyx).z, t10 * (normalize(float3(t3, t4, t5)).x * normalize(t2.zyx).x - normalize(t2.zyx).y * normalize(float3(t3, t4, t5)).y), normalize(float3(t3, t4, t5)).z, dot(float4(unity_ObjectToWorld[0].y, unity_ObjectToWorld[1].y, unity_ObjectToWorld[2].y, unity_ObjectToWorld[3].y), i.position));
        	o.texcoord4 = float4(normalize(t2.zyx).y, t10 * (normalize(float3(t3, t4, t5)).y * normalize(t2.zyx).z - normalize(t2.zyx).x * normalize(float3(t3, t4, t5)).z), normalize(float3(t3, t4, t5)).x, dot(float4(unity_ObjectToWorld[0].z, unity_ObjectToWorld[1].z, unity_ObjectToWorld[2].z, unity_ObjectToWorld[3].z), i.position));
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t2.Sample(sampler_t2, float3(0.25, 0.25, 0.9375) * float3(i.sv_position.xy, saturate((1 - min(pow(length(float3(i.texcoord2.w, i.texcoord3.w, i.texcoord4.w) - _pad_cb1[4].xyz) / _pad_cb0[9].w, _pad_cb0[10].x), 1)) * ((1.14999998 * pow(1 - ((i.texcoord2.x * ((2 * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w - 1) * _pad_cb0[4].x) + i.texcoord2.y * ((2 * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y - 1) * _pad_cb0[4].x) + i.texcoord2.z * sqrt(1 - min(dot((2 * float2(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w, _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y) - 1) * _pad_cb0[4].xx, (2 * float2(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w, _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y) - 1) * _pad_cb0[4].xx), 1))) * ((_pad_cb1[4].x - i.texcoord2.w) / length(_pad_cb1[4].xyz - float3(i.texcoord2.w, i.texcoord3.w, i.texcoord4.w))) + (i.texcoord3.x * ((2 * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w - 1) * _pad_cb0[4].x) + i.texcoord3.y * ((2 * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y - 1) * _pad_cb0[4].x) + i.texcoord3.z * sqrt(1 - min(dot((2 * float2(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w, _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y) - 1) * _pad_cb0[4].xx, (2 * float2(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w, _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y) - 1) * _pad_cb0[4].xx), 1))) * ((_pad_cb1[4].y - i.texcoord3.w) / length(_pad_cb1[4].xyz - float3(i.texcoord2.w, i.texcoord3.w, i.texcoord4.w))) + (i.texcoord4.x * ((2 * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w - 1) * _pad_cb0[4].x) + i.texcoord4.y * ((2 * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y - 1) * _pad_cb0[4].x) + i.texcoord4.z * sqrt(1 - min(dot((2 * float2(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w, _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y) - 1) * _pad_cb0[4].xx, (2 * float2(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).x * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).w, _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[5].xy + _pad_cb0[5].zw).y) - 1) * _pad_cb0[4].xx), 1))) * ((_pad_cb1[4].z - i.texcoord4.w) / length(_pad_cb1[4].xyz - float3(i.texcoord2.w, i.texcoord3.w, i.texcoord4.w)))), 1.11000001) + _pad_cb0[9].z) * (_t1.Sample(sampler_t1, i.texcoord1 * _pad_cb0[6].xy + _pad_cb0[6].zw).w * _pad_cb0[7].w))))).w - 0.00999999978);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
