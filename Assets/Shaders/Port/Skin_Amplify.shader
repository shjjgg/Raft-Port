// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 3/3 个 pass
Shader "Raft/Port/Skin_Amplify"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _Color_Multiply ("Color_Multiply", Float) = 1
    _Smoothness ("Smoothness", 2D) = "white" {}
    _Metallic ("Metallic", 2D) = "black" {}
    _Smoothness_Multiply ("Smoothness_Multiply", Color) = (1,1,2,0)
    _Normal ("Normal", 2D) = "bump" {}
    _SSS_Mask ("SSS_Mask", 2D) = "white" {}
    _SSS_Power ("SSS_Power", Color) = (1,0,1,0)
    _SSS_Sharpness ("SSS_Sharpness", Color) = (1,0,5,0)
    _Value ("Value", Color) = (1,1,2,0)
    _Saturation ("Saturation", Color) = (1,1,2,0)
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
        // 变体来源: Skin_Amplify.p0.0.Vertex + Skin_Amplify.p0.16.Fragment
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
        Texture2D _t3;
        Texture2D _t4;
        TextureCube _t5;
        TextureCube _t6;
        Texture3D _t7;
        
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
        SamplerState sampler_t7;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[12].xy + _pad_cb0[12].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float4 t3;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t4 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t5 = max(0.25 * t4.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t6 = t4.yz * _pad_cb4[5].yz;
        		t3 = _t7.Sample(sampler_t7, float3(t5, t6));
        	} else {
        		t3 = 1;
        	}
        	float t10 = saturate(dot(_pad_cb2[46], t3));
        	float2 t11 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t12 = _t1.Sample(sampler_t1, t11).xyw;
        	float2 t13 = 2 * float2(t12.x * t12.z, t12.y) - 1;
        	float t14 = sqrt(1 - min(dot(t13, t13), 1));
        	float t15 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).x;
        	float3 t9 = float3(i.texcoord1.x * t13.x + i.texcoord1.y * t13.y + i.texcoord1.z * t14, i.texcoord2.x * t13.x + i.texcoord2.y * t13.y + i.texcoord2.z * t14, i.texcoord3.x * t13.x + i.texcoord3.y * t13.y + i.texcoord3.z * t14);
        	float t7 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).x;
        	float3 t16 = t10 * _pad_cb0[2].xyz;
        	float3 t8 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw).xyz;
        	float t17 = -t7 * _pad_cb0[9].x + 1;
        	float3 t18 = t8 * _pad_cb0[5].xyz;
        	float3 t19 = reflect(-t2, t9);
        	bool t20 = _pad_cb0[2].w == 0;
        	float3 t21;
        	if (_pad_cb3[2].w > 0) {
        		float3 t22 = normalize(t19);
        		float t23 = min(t22.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t22.z : (_pad_cb3[1].z - i.texcoord3.w) / t22.z, min(t22.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t22.y : (_pad_cb3[1].y - i.texcoord2.w) / t22.y, t22.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t22.x : (_pad_cb3[1].x - i.texcoord1.w) / t22.x));
        		t21 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t22 * t23;
        	} else {
        		t21 = t19;
        	}
        	float t24 = 6 * ((-0.699999988 * t17 + 1.70000005) * t17);
        	float4 t26 = _t5.SampleLevel(sampler_t5, t21, t24);
        	float3 t27 = t26.xyz;
        	float t25 = pow(_pad_cb3[3].w * (t26.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t28 = t25 * t26.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t29 = normalize(t19);
        			float t30 = min(t29.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t29.z : (_pad_cb3[5].z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t29.y : (_pad_cb3[5].y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t29.x : (_pad_cb3[5].x - i.texcoord1.w) / t29.x));
        			t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t29 * t30;
        		}
        		float4 t31 = _t6.SampleLevel(sampler_t6, t19, t24);
        		float t32 = pow(_pad_cb3[7].w * (t31.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t28 = lerp(t31.xyz * t32, t25 * t27, _pad_cb3[1].w);
        	}
        	float t33 = sqrt(max(dot(_WorldSpaceLightPos0.xyz, _WorldSpaceLightPos0.xyz), 0.00100000005));
        	float3 t34 = _WorldSpaceLightPos0.xyz / t33;
        	float3 t35 = t15 * (t8 * _pad_cb0[5].xyz - 0.0399999991) + 0.0399999991;
        	float t36 = max(t17 * t17, 0.00200000009);
        	float t37 = 1 / (t36 * t36 + 1);
        	float3 t38 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float t39 = sqrt(max(dot(t38, t38), 0.00100000005));
        	float3 t40 = t38 / t39;
        	float t41 = saturate(dot(_WorldSpaceLightPos0.xyz, t40));
        	float t42 = t41 * t41;
        	float t43 = dot((float2)t42, (float2)t17) - 0.5;
        	float t44 = 1 - t41;
        	float t45 = t44 * t44;
        	float t46 = t44 * (t45 * t45);
        	float t47 = -0.959999979 * t15 + 0.959999979;
        	float t48 = saturate(t7 * _pad_cb0[9].x - t47 + 1);
        	float3 t49 = normalize(t9);
        	float t50 = saturate(dot(t49, t40));
        	float t51 = (t50 * (t36 * t36) - t50) * t50 + 1;
        	float t52 = dot(t49, t2);
        	float t53 = 1 - abs(t52);
        	float t54 = t53 * t53;
        	float t55 = t53 * (t54 * t54);
        	float t56 = saturate(dot(_WorldSpaceLightPos0.xyz, t49));
        	float t57 = 1 - t56;
        	float t58 = t57 * t57;
        	float t59 = t56 * ((t43 * t55 + 1) * (t43 * (t57 * (t58 * t58)) + 1));
        	float t60 = max(t56 * (3.14159274 * (0.318309873 * (t36 * t36) / (t51 * t51 + 0.000000100000001) * (0.5 / (t56 * lerp(t36, 1, abs(t52)) + abs(t52) * lerp(t36, 1, t56) + 0.00000999999975)))), 0) * (dot(t35, t35) != 0 ? 1.0 : 0);
        	float3 t61 = t47 * t18 * (t59 * t16) + lerp(t35, 1, t46) * (t16 * t60) + t28 * t37 * lerp(t35, t48, t55);
        	float t62 = step(t61.z, t61.y);
        	float2 t63 = lerp(t61.zy, t61.yz, t62);
        	float t64 = step(t63.x, t61.x);
        	float3 t65 = float3(lerp(t63.x, t61.x, t64), lerp(t63.y, t63.y, t64), lerp(t61.x, t63.x, t64));
        	float t66 = 0.111111112 * (pow(9 * t65.x + 1, _pad_cb0[9].z) - 1);
        	float t67 = t65.x - min(t65.y, t65.z);
        	float t68 = t67 / (t65.x + 0.000000000100000001) * _pad_cb0[9].y;
        	float t69 = (t65.z - t65.y) / (6 * t67 + 0.000000000100000001) + lerp(0.666666687 - t62, t62 - 1, t64);
        	float3 t70 = _t4.Sample(sampler_t4, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).xyz;
        	float3 t71 = float3(t16.x * (min(pow(1 - (i.texcoord1.z * t34.x + i.texcoord2.z * t34.y + i.texcoord3.z * t34.z), _pad_cb0[9].w), 1) - max(1 - pow(1 - (i.texcoord1.z * -t34.x + i.texcoord2.z * -t34.y + i.texcoord3.z * -t34.z), _pad_cb0[9].w), 0)) * _pad_cb0[10].x, 0, 0);
        	return float4(t66 * (t68 * (saturate(abs(6 * frac(abs(t69) + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) + t70 * (t20 ? float3(t71.y, 0, 0) : float3(t71.x, 0, 0)), 1);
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
        // 变体来源: Skin_Amplify.p0.20.Vertex + Skin_Amplify.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_13;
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
        SamplerState sampler_t7;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float4 t3;
        	if (_uCB4_0.x == 1) {
        		float3 t4 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t5 = max(0.25 * t4.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t6 = t4.yz * _uCB4_5.yz;
        		t3 = _t7.Sample(sampler_t7, float3(t5, t6));
        	} else {
        		t3 = 1;
        	}
        	float t10 = saturate(dot(_uCB2_46, t3));
        	float2 t11 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t12 = _t1.Sample(sampler_t1, t11).xyw;
        	float2 t13 = 2 * float2(t12.x * t12.z, t12.y) - 1;
        	float t14 = sqrt(1 - min(dot(t13, t13), 1));
        	float t15 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).x;
        	float3 t9 = float3(i.texcoord1.x * t13.x + i.texcoord1.y * t13.y + i.texcoord1.z * t14, i.texcoord2.x * t13.x + i.texcoord2.y * t13.y + i.texcoord2.z * t14, i.texcoord3.x * t13.x + i.texcoord3.y * t13.y + i.texcoord3.z * t14);
        	float t7 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).x;
        	float3 t16 = t10 * unity_ObjectToWorld[2].xyz;
        	float3 t8 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw).xyz;
        	float t17 = -t7 * _pad_cb0[9].x + 1;
        	float3 t18 = t8 * _pad_cb0[5].xyz;
        	float3 t19 = reflect(-t2, t9);
        	bool t20 = unity_ObjectToWorld[2].w == 0;
        	float3 t21;
        	if (_uCB3_2.w > 0) {
        		float3 t22 = normalize(t19);
        		float t23 = min(t22.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t22.z : (_uCB3_1.z - i.texcoord3.w) / t22.z, min(t22.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t22.y : (_uCB3_1.y - i.texcoord2.w) / t22.y, t22.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t22.x : (_uCB3_1.x - i.texcoord1.w) / t22.x));
        		t21 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t22 * t23;
        	} else {
        		t21 = t19;
        	}
        	float t24 = 6 * ((-0.699999988 * t17 + 1.70000005) * t17);
        	float4 t26 = _t5.SampleLevel(sampler_t5, t21, t24);
        	float3 t27 = t26.xyz;
        	float t25 = pow(_uCB3_3.w * (t26.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t28 = t25 * t26.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t29 = normalize(t19);
        			float t30 = min(t29.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t29.z : (_uCB3_5.z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t29.y : (_uCB3_5.y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t29.x : (_uCB3_5.x - i.texcoord1.w) / t29.x));
        			t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t29 * t30;
        		}
        		float4 t31 = _t6.SampleLevel(sampler_t6, t19, t24);
        		float t32 = pow(_uCB3_7.w * (t31.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t28 = lerp(t31.xyz * t32, t25 * t27, _uCB3_1.w);
        	}
        	float t33 = sqrt(max(dot(_uCB2_0.xyz, _uCB2_0.xyz), 0.00100000005));
        	float3 t34 = _uCB2_0.xyz / t33;
        	float3 t35 = t15 * (t8 * _pad_cb0[5].xyz - 0.0399999991) + 0.0399999991;
        	float t36 = max(t17 * t17, 0.00200000009);
        	float t37 = 1 / (t36 * t36 + 1);
        	float3 t38 = t0 * t1 + _uCB2_0.xyz;
        	float t39 = sqrt(max(dot(t38, t38), 0.00100000005));
        	float3 t40 = t38 / t39;
        	float t41 = saturate(dot(_uCB2_0.xyz, t40));
        	float t42 = t41 * t41;
        	float t43 = dot((float2)t42, (float2)t17) - 0.5;
        	float t44 = 1 - t41;
        	float t45 = t44 * t44;
        	float t46 = t44 * (t45 * t45);
        	float t47 = -0.959999979 * t15 + 0.959999979;
        	float t48 = saturate(t7 * _pad_cb0[9].x - t47 + 1);
        	float3 t49 = normalize(t9);
        	float t50 = saturate(dot(t49, t40));
        	float t51 = (t50 * (t36 * t36) - t50) * t50 + 1;
        	float t52 = dot(t49, t2);
        	float t53 = 1 - abs(t52);
        	float t54 = t53 * t53;
        	float t55 = t53 * (t54 * t54);
        	float t56 = saturate(dot(_uCB2_0.xyz, t49));
        	float t57 = 1 - t56;
        	float t58 = t57 * t57;
        	float t59 = t56 * ((t43 * t55 + 1) * (t43 * (t57 * (t58 * t58)) + 1));
        	float t60 = max(t56 * (3.14159274 * (0.318309873 * (t36 * t36) / (t51 * t51 + 0.000000100000001) * (0.5 / (t56 * lerp(t36, 1, abs(t52)) + abs(t52) * lerp(t36, 1, t56) + 0.00000999999975)))), 0) * (dot(t35, t35) != 0 ? 1.0 : 0);
        	float3 t61 = t47 * t18 * (t59 * t16) + lerp(t35, 1, t46) * (t16 * t60) + t28 * t37 * lerp(t35, t48, t55);
        	float t62 = step(t61.z, t61.y);
        	float2 t63 = lerp(t61.zy, t61.yz, t62);
        	float t64 = step(t63.x, t61.x);
        	float3 t65 = float3(lerp(t63.x, t61.x, t64), lerp(t63.y, t63.y, t64), lerp(t61.x, t63.x, t64));
        	float t66 = 0.111111112 * (pow(9 * t65.x + 1, _pad_cb0[9].z) - 1);
        	float t67 = t65.x - min(t65.y, t65.z);
        	float t68 = t67 / (t65.x + 0.000000000100000001) * _pad_cb0[9].y;
        	float t69 = (t65.z - t65.y) / (6 * t67 + 0.000000000100000001) + lerp(0.666666687 - t62, t62 - 1, t64);
        	float3 t70 = _t4.Sample(sampler_t4, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).xyz;
        	float3 t71 = float3(t16.x * (min(pow(1 - (i.texcoord1.z * t34.x + i.texcoord2.z * t34.y + i.texcoord3.z * t34.z), _pad_cb0[9].w), 1) - max(1 - pow(1 - (i.texcoord1.z * -t34.x + i.texcoord2.z * -t34.y + i.texcoord3.z * -t34.z), _pad_cb0[9].w), 0)) * _pad_cb0[10].x, 0, 0);
        	return float4(t66 * (t68 * (saturate(abs(6 * frac(abs(t69) + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) + t70 * (t20 ? float3(t71.y, 0, 0) : float3(t71.x, 0, 0)), 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = dot(t0, t0);
        	float t2 = rsqrt(t1);
        	float3 t3 = t0 * t2;
        	float3 t4 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float3 t5 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t6;
        	if (_uCB3_0.x == 1) {
        		float3 t7 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t8 = max(0.25 * t7.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t6 = _t6.Sample(sampler_t6, float3(t8, t7.yz));
        	} else {
        		t6 = 1;
        	}
        	float t9 = max(t1, 0.00100000005);
        	float2 t10 = i.texcoord * _uCB0_10.xy + _uCB0_10.zw;
        	float t11 = _t0.Sample(sampler_t0, dot(t5, t5)).x;
        	float t12 = saturate(dot(_pad_cb1[46], t6)) * t11;
        	float3 t13 = t12 * _uCB0_6.xyz;
        	float3 t14 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_8.xy + _uCB0_8.zw).xyz;
        	float3 t15 = t0 * t2 + t4;
        	float t16 = sqrt(max(dot(t15, t15), 0.00100000005));
        	float3 t17 = t15 / t16;
        	float t18 = saturate(dot(t3, t17));
        	float t19 = t18 * t18;
        	float t20 = 1 - t18;
        	float t21 = t20 * t20;
        	float t22 = t20 * (t21 * t21);
        	float3 t23 = _t2.Sample(sampler_t2, t10).xyw;
        	float2 t24 = 2 * float2(t23.x * t23.z, t23.y) - 1;
        	float t25 = sqrt(1 - min(dot(t24, t24), 1));
        	float t26 = i.texcoord1.x * t24.x + i.texcoord1.y * t24.y + i.texcoord1.z * t25;
        	float t27 = i.texcoord2.x * t24.x + i.texcoord2.y * t24.y + i.texcoord2.z * t25;
        	float t28 = i.texcoord3.x * t24.x + i.texcoord3.y * t24.y + i.texcoord3.z * t25;
        	float3 t29 = normalize(float3(t26, t27, t28));
        	float t30 = saturate(dot(t29, t17));
        	float t31 = dot(t29, t4);
        	float t32 = 1 - abs(t31);
        	float t33 = t32 * t32;
        	float t34 = saturate(dot(t29, t3));
        	float t35 = 1 - t34;
        	float t36 = t35 * t35;
        	float t37 = _t3.Sample(sampler_t3, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).x;
        	float t38 = -0.959999979 * t37 + 0.959999979;
        	float3 t39 = t37 * (t14 * _uCB0_9.xyz - 0.0399999991) + 0.0399999991;
        	float t40 = _t4.Sample(sampler_t4, i.texcoord * _uCB0_12.xy + _uCB0_12.zw).x;
        	float t41 = -t40 * _uCB0_13.x + 1;
        	float t42 = dot((float2)t19, (float2)t41) - 0.5;
        	float t43 = t34 * ((t42 * (t32 * (t33 * t33)) + 1) * (t42 * (t35 * (t36 * t36)) + 1));
        	float t44 = max(t41 * t41, 0.00200000009);
        	float t45 = t44 * t44;
        	float t46 = (t30 * t45 - t30) * t30 + 1;
        	float t47 = (dot(t39, t39) != 0 ? 1.0 : 0) * max(t34 * (3.14159274 * (0.318309873 * t45 / (t46 * t46 + 0.000000100000001) * (0.5 / (t34 * lerp(t44, 1, abs(t31)) + abs(t31) * lerp(t44, 1, t34) + 0.00000999999975)))), 0);
        	float3 t48 = t38 * (t14 * _uCB0_9.xyz) * (t43 * t13) + t13 * t47 * lerp(t39, 1, t22);
        	float t49 = step(t48.z, t48.y);
        	float2 t50 = lerp(t48.zy, t48.yz, t49);
        	float t51 = step(t50.x, t48.x);
        	float3 t52 = float3(lerp(t50.x, t48.x, t51), lerp(t50.y, t50.y, t51), lerp(t48.x, t50.x, t51));
        	float t53 = 0.111111112 * (pow(9 * t52.x + 1, _uCB0_13.z) - 1);
        	float t54 = t52.x - min(t52.y, t52.z);
        	float t55 = t54 / (t52.x + 0.000000000100000001) * _uCB0_13.y;
        	float t56 = (t52.z - t52.y) / (6 * t54 + 0.000000000100000001) + lerp(0.666666687 - t49, t49 - 1, t51);
        	float t57 = _t5.Sample(sampler_t5, i.texcoord * _uCB0_15.xy + _uCB0_15.zw).x;
        	float3 t58 = t55 * (saturate(abs(6 * frac(abs(t56) + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1;
        	float3 t59 = t13 / (0.000000999999997 + _uCB0_6.xyz);
        	float3 t60 = t0 * rsqrt(t9);
        	return float4(t53 * t58.x + t57 * ((min(pow(1 - (i.texcoord1.z * t60.x + i.texcoord2.z * t60.y + i.texcoord3.z * t60.z), _uCB0_13.w), 1) - max(1 - pow(1 - (i.texcoord1.z * -t60.x + i.texcoord2.z * -t60.y + i.texcoord3.z * -t60.z), _uCB0_13.w), 0)) * (max(t59.z, max(t59.y, t59.x)) * _uCB0_6.x) * _uCB0_14.x), t53 * t58.yz, 1);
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
        // 变体来源: Skin_Amplify.p0.50.Vertex + Skin_Amplify.p0.52.Fragment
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        };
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
        	return 0;
        }
        
        ENDHLSL
    }
}
}
