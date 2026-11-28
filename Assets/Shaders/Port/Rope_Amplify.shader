// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/Rope_Amplify"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _Color0 ("Color 0", Float) = 0
    _Smoothness ("Smoothness", Color) = (0,0,1,0)
    _NormalMap ("Normal Map", 2D) = "white" {}
    _Hue ("Hue", Color) = (0,-0.5,0.5,0)
    _Saturation ("Saturation", Color) = (0,-0.5,0.5,0)
    _Value ("Value", Color) = (0,-0.5,0.5,0)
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
        // 变体来源: Rope_Amplify.p0.0.Vertex + Rope_Amplify.p0.16.Fragment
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
        TextureCube _t2;
        TextureCube _t3;
        Texture3D _t4;
        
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
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t4;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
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
        	float2 t3 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float2 t4 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t5 = _t1.Sample(sampler_t1, t3).yzx;
        	float t6 = step(t5.y, t5.x);
        	float2 t7 = lerp(t5.yx, t5.xy, t6);
        	float t8 = step(t7.x, t5.z);
        	float3 t9 = float3(lerp(t7.x, t5.z, t8), lerp(t7.y, t7.y, t8), lerp(t5.z, t7.x, t8));
        	float t10 = t9.x + _pad_cb0[6].z;
        	float t11 = t9.x - min(t9.y, t9.z);
        	float t12 = t11 / (t9.x + 0.000000000100000001) + _pad_cb0[6].y;
        	float t13 = abs((t9.z - t9.y) / (6 * t11 + 0.000000000100000001) + lerp(0.666666687 - t6, t6 - 1, t8)) + _pad_cb0[6].x;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t4).x * _t0.Sample(sampler_t0, t4).w, _t0.Sample(sampler_t0, t4).y) - 1;
        	float t14 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t15 = t10 * (t12 * (saturate(abs(6 * frac(t13 + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) * _pad_cb0[7].xyz;
        	float t2 = 1 / length(t1);
        	float3 t16 = t1 * t2;
        	float4 t17;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t18 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t19 = max(0.25 * t18.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t20 = t18.yz * _pad_cb4[5].yz;
        		t17 = _t4.Sample(sampler_t4, float3(t19, t20));
        	} else {
        		t17 = 1;
        	}
        	float t21 = dot(i.texcoord1.xyz, float3(t0, t14));
        	float t22 = dot(i.texcoord2.xyz, float3(t0, t14));
        	float t23 = dot(i.texcoord3.xyz, float3(t0, t14));
        	float t24 = saturate(dot(_pad_cb2[46], t17));
        	t0 = normalize(float3(t21, t22, t23)).xy;
        	t14 = normalize(float3(t21, t22, t23)).z;
        	float3 t25 = reflect(-t16, float3(t0, t14));
        	float3 t26 = t24 * _pad_cb0[2].xyz;
        	float t27 = 1 - _pad_cb0[8].x;
        	float3 t28;
        	if (_pad_cb3[2].w > 0) {
        		float3 t29 = normalize(t25);
        		float t30 = min(t29.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t29.z : (_pad_cb3[1].z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t29.y : (_pad_cb3[1].y - i.texcoord2.w) / t29.y, t29.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t29.x : (_pad_cb3[1].x - i.texcoord1.w) / t29.x));
        		t28 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t29 * t30;
        	} else {
        		t28 = t25;
        	}
        	float t31 = 6 * ((-0.699999988 * t27 + 1.70000005) * t27);
        	float4 t33 = _t2.SampleLevel(sampler_t2, t28, t31);
        	float3 t34 = t33.xyz;
        	float t32 = pow(_pad_cb3[3].w * (t33.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t35 = t32 * t33.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t36 = normalize(t25);
        			float t37 = min(t36.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t36.z : (_pad_cb3[5].z - i.texcoord3.w) / t36.z, min(t36.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t36.y : (_pad_cb3[5].y - i.texcoord2.w) / t36.y, t36.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t36.x : (_pad_cb3[5].x - i.texcoord1.w) / t36.x));
        			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t36 * t37;
        		}
        		float4 t38 = _t3.SampleLevel(sampler_t3, t25, t31);
        		float t39 = pow(_pad_cb3[7].w * (t38.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t35 = lerp(t38.xyz * t39, t32 * t34, _pad_cb3[1].w);
        	}
        	float t40 = dot(float3(t0, t14), t16);
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = t41 * (t42 * t42);
        	float t44 = t43 * (saturate(0.0400000215 + _pad_cb0[8].x) - 0.0399999991) + 0.0399999991;
        	float t45 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t14)));
        	float t46 = 1 - t45;
        	float t47 = t46 * t46;
        	float t48 = max(t27 * t27, 0.00200000009);
        	float t49 = 1 / (t48 * t48 + 1);
        	float3 t50 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
        	float t52 = saturate(dot(_WorldSpaceLightPos0.xyz, t51));
        	float t53 = t52 * t52;
        	float t54 = dot((float2)t53, (float2)t27) - 0.5;
        	float t55 = t45 * ((t54 * t43 + 1) * (t54 * (t46 * (t47 * t47)) + 1));
        	float t56 = 1 - t52;
        	float t57 = t56 * t56;
        	float t58 = 0.959999979 * (t56 * (t57 * t57)) + 0.0399999991;
        	float t59 = saturate(dot(float3(t0, t14), t51));
        	float t60 = (t59 * (t48 * t48) - t59) * t59 + 1;
        	float t61 = max(t45 * (3.14159274 * (0.5 / (t45 * lerp(t48, 1, abs(t40)) + abs(t40) * lerp(t48, 1, t45) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t60 * t60 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t15 * (t55 * t26) + t58 * (t26 * t61) + t35 * t49 * t44, 1);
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
        // 变体来源: Rope_Amplify.p0.20.Vertex + Rope_Amplify.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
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
        TextureCube _t2;
        TextureCube _t3;
        Texture3D _t4;
        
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
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t4;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float2 t4 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t5 = _t1.Sample(sampler_t1, t3).yzx;
        	float t6 = step(t5.y, t5.x);
        	float2 t7 = lerp(t5.yx, t5.xy, t6);
        	float t8 = step(t7.x, t5.z);
        	float3 t9 = float3(lerp(t7.x, t5.z, t8), lerp(t7.y, t7.y, t8), lerp(t5.z, t7.x, t8));
        	float t10 = t9.x + _pad_cb0[6].z;
        	float t11 = t9.x - min(t9.y, t9.z);
        	float t12 = t11 / (t9.x + 0.000000000100000001) + _pad_cb0[6].y;
        	float t13 = abs((t9.z - t9.y) / (6 * t11 + 0.000000000100000001) + lerp(0.666666687 - t6, t6 - 1, t8)) + _pad_cb0[6].x;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t4).x * _t0.Sample(sampler_t0, t4).w, _t0.Sample(sampler_t0, t4).y) - 1;
        	float t14 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t15 = t10 * (t12 * (saturate(abs(6 * frac(t13 + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) * _pad_cb0[7].xyz;
        	float t2 = 1 / length(t1);
        	float3 t16 = t1 * t2;
        	float4 t17;
        	if (_uCB4_0.x == 1) {
        		float3 t18 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t19 = max(0.25 * t18.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t20 = t18.yz * _uCB4_5.yz;
        		t17 = _t4.Sample(sampler_t4, float3(t19, t20));
        	} else {
        		t17 = 1;
        	}
        	float t21 = dot(i.texcoord1.xyz, float3(t0, t14));
        	float t22 = dot(i.texcoord2.xyz, float3(t0, t14));
        	float t23 = dot(i.texcoord3.xyz, float3(t0, t14));
        	float t24 = saturate(dot(_uCB2_46, t17));
        	t0 = normalize(float3(t21, t22, t23)).xy;
        	t14 = normalize(float3(t21, t22, t23)).z;
        	float3 t25 = reflect(-t16, float3(t0, t14));
        	float3 t26 = t24 * unity_ObjectToWorld[2].xyz;
        	float t27 = 1 - _pad_cb0[8].x;
        	float3 t28;
        	if (_uCB3_2.w > 0) {
        		float3 t29 = normalize(t25);
        		float t30 = min(t29.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t29.z : (_uCB3_1.z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t29.y : (_uCB3_1.y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t29.x : (_uCB3_1.x - i.texcoord1.w) / t29.x));
        		t28 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t29 * t30;
        	} else {
        		t28 = t25;
        	}
        	float t31 = 6 * ((-0.699999988 * t27 + 1.70000005) * t27);
        	float4 t33 = _t2.SampleLevel(sampler_t2, t28, t31);
        	float3 t34 = t33.xyz;
        	float t32 = pow(_uCB3_3.w * (t33.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t35 = t32 * t33.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t36 = normalize(t25);
        			float t37 = min(t36.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t36.z : (_uCB3_5.z - i.texcoord3.w) / t36.z, min(t36.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t36.y : (_uCB3_5.y - i.texcoord2.w) / t36.y, t36.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t36.x : (_uCB3_5.x - i.texcoord1.w) / t36.x));
        			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t36 * t37;
        		}
        		float4 t38 = _t3.SampleLevel(sampler_t3, t25, t31);
        		float t39 = pow(_uCB3_7.w * (t38.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t35 = lerp(t38.xyz * t39, t32 * t34, _uCB3_1.w);
        	}
        	float t40 = dot(float3(t0, t14), t16);
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = t41 * (t42 * t42);
        	float t44 = t43 * (saturate(0.0400000215 + _pad_cb0[8].x) - 0.0399999991) + 0.0399999991;
        	float t45 = saturate(dot(_uCB2_0.xyz, float3(t0, t14)));
        	float t46 = 1 - t45;
        	float t47 = t46 * t46;
        	float t48 = max(t27 * t27, 0.00200000009);
        	float t49 = 1 / (t48 * t48 + 1);
        	float3 t50 = t1 * t2 + _uCB2_0.xyz;
        	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
        	float t52 = saturate(dot(_uCB2_0.xyz, t51));
        	float t53 = t52 * t52;
        	float t54 = dot((float2)t53, (float2)t27) - 0.5;
        	float t55 = t45 * ((t54 * t43 + 1) * (t54 * (t46 * (t47 * t47)) + 1));
        	float t56 = 1 - t52;
        	float t57 = t56 * t56;
        	float t58 = 0.959999979 * (t56 * (t57 * t57)) + 0.0399999991;
        	float t59 = saturate(dot(float3(t0, t14), t51));
        	float t60 = (t59 * (t48 * t48) - t59) * t59 + 1;
        	float t61 = max(t45 * (3.14159274 * (0.5 / (t45 * lerp(t48, 1, abs(t40)) + abs(t40) * lerp(t48, 1, t45) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t60 * t60 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t15 * (t55 * t26) + t58 * (t26 * t61) + t35 * t49 * t44, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float2 t4 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float3 t5 = _t1.Sample(sampler_t1, t3).yzx;
        	float t6 = step(t5.y, t5.x);
        	float2 t7 = lerp(t5.yx, t5.xy, t6);
        	float t8 = step(t7.x, t5.z);
        	float3 t9 = float3(lerp(t7.x, t5.z, t8), lerp(t7.y, t7.y, t8), lerp(t5.z, t7.x, t8));
        	float t10 = t9.x + _pad_cb0[10].z;
        	float t11 = t9.x - min(t9.y, t9.z);
        	float t12 = t11 / (t9.x + 0.000000000100000001) + _pad_cb0[10].y;
        	float t13 = abs((t9.z - t9.y) / (6 * t11 + 0.000000000100000001) + lerp(0.666666687 - t6, t6 - 1, t8)) + _pad_cb0[10].x;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t14 = t0 * t1;
        	float3 t15 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t4).x * _t0.Sample(sampler_t0, t4).w, _t0.Sample(sampler_t0, t4).y) - 1;
        	float t16 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t17 = t10 * (t12 * (saturate(abs(6 * frac(t13 + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) * _pad_cb0[11].xyz;
        	float3 t18 = _pad_cb0[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord4.z + _pad_cb0[7].xyz;
        	float4 t19;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t20 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord4.z + _pad_cb3[4].xyz : i.texcoord4) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t21 = max(0.25 * t20.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t19 = _t3.Sample(sampler_t3, float3(t21, t20.yz));
        	} else {
        		t19 = 1;
        	}
        	float t22 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t16;
        	float t23 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t16;
        	float t24 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t16;
        	float3 t25 = normalize(float3(t22, t23, t24));
        	float t26 = dot(t25, t15);
        	float t27 = 1 - abs(t26);
        	float t28 = t27 * t27;
        	float t29 = saturate(dot(t25, t14));
        	float t30 = 1 - t29;
        	float t31 = t30 * t30;
        	float t32 = 1 - _pad_cb0[12].x;
        	float t33 = max(t32 * t32, 0.00200000009);
        	float3 t34 = t0 * t1 + t15;
        	float3 t35 = t34 * rsqrt(max(dot(t34, t34), 0.00100000005));
        	float t36 = saturate(dot(t14, t35));
        	float t37 = t36 * t36;
        	float t38 = dot((float2)t37, (float2)t32) - 0.5;
        	float t39 = t29 * ((t38 * (t27 * (t28 * t28)) + 1) * (t38 * (t30 * (t31 * t31)) + 1));
        	float t40 = 1 - t36;
        	float t41 = t40 * t40;
        	float t42 = 0.959999979 * (t40 * (t41 * t41)) + 0.0399999991;
        	float t43 = saturate(dot(t25, t35));
        	float t44 = (t43 * (t33 * t33) - t43) * t43 + 1;
        	float t45 = max(t29 * (3.14159274 * (0.318309873 * (t33 * t33) / (t44 * t44 + 0.000000100000001) * (0.5 / (t29 * lerp(t33, 1, abs(t26)) + abs(t26) * lerp(t33, 1, t29) + 0.00000999999975)))), 0);
        	float t46 = _t2.Sample(sampler_t2, dot(t18, t18)).x;
        	float t47 = saturate(dot(_pad_cb2[46], t19)) * t46;
        	float3 t48 = t47 * _pad_cb0[2].xyz;
        	return float4(0.959999979 * t17 * (t39 * t48) + t42 * (t48 * t45), 1);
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
        // 变体来源: Rope_Amplify.p0.50.Vertex + Rope_Amplify.p0.58.Fragment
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
        
        	float2 t0 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float2 t1 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float t4 = sqrt(1 - min(dot(t3, t3), 1));
        	float t5 = i.texcoord1.x * t3.x + i.texcoord1.y * t3.y + i.texcoord1.z * t4;
        	float t6 = i.texcoord2.x * t3.x + i.texcoord2.y * t3.y + i.texcoord2.z * t4;
        	float t7 = i.texcoord3.x * t3.x + i.texcoord3.y * t3.y + i.texcoord3.z * t4;
        	float3 t8 = _t1.Sample(sampler_t1, t0).yzx;
        	float t9 = step(t8.y, t8.x);
        	float2 t10 = lerp(t8.yx, t8.xy, t9);
        	float t11 = step(t10.x, t8.z);
        	float3 t12 = float3(lerp(t10.x, t8.z, t11), lerp(t10.y, t10.y, t11), lerp(t8.z, t10.x, t11));
        	float t13 = t12.x - min(t12.y, t12.z);
        	float t14 = t13 / (t12.x + 0.000000000100000001) + _pad_cb0[6].y;
        	float t15 = abs((t12.z - t12.y) / (6 * t13 + 0.000000000100000001) + lerp(0.666666687 - t9, t9 - 1, t11)) + _pad_cb0[6].x;
        	float t16 = t12.x + _pad_cb0[6].z;
        	float3 t17 = normalize(float3(t5, t6, t7));
        	o.sv_target = float4(0.959999979 * ((t14 * (saturate(abs(6 * frac(t15 + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) * t16 * _pad_cb0[7].xyz), 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, _pad_cb0[8].x);
        	o.sv_target2 = float4(0.5 * t17 + 0.5, 1);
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
        // 变体来源: Rope_Amplify.p0.62.Vertex + Rope_Amplify.p0.70.Fragment
        float4 _pad_cb0[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        Texture2D _t0;
        Texture2D _t1;
        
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
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float2 t1 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float t4 = sqrt(1 - min(dot(t3, t3), 1));
        	float t5 = i.texcoord1.x * t3.x + i.texcoord1.y * t3.y + i.texcoord1.z * t4;
        	float t6 = i.texcoord2.x * t3.x + i.texcoord2.y * t3.y + i.texcoord2.z * t4;
        	float t7 = i.texcoord3.x * t3.x + i.texcoord3.y * t3.y + i.texcoord3.z * t4;
        	float3 t8 = _t1.Sample(sampler_t1, t0).yzx;
        	float t9 = step(t8.y, t8.x);
        	float2 t10 = lerp(t8.yx, t8.xy, t9);
        	float t11 = step(t10.x, t8.z);
        	float3 t12 = float3(lerp(t10.x, t8.z, t11), lerp(t10.y, t10.y, t11), lerp(t8.z, t10.x, t11));
        	float t13 = t12.x - min(t12.y, t12.z);
        	float t14 = t13 / (t12.x + 0.000000000100000001) + _pad_cb0[6].y;
        	float t15 = abs((t12.z - t12.y) / (6 * t13 + 0.000000000100000001) + lerp(0.666666687 - t9, t9 - 1, t11)) + _pad_cb0[6].x;
        	float t16 = t12.x + _pad_cb0[6].z;
        	float3 t17 = normalize(float3(t5, t6, t7));
        	o.sv_target = float4(0.959999979 * ((t14 * (saturate(abs(6 * frac(t15 + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) * t16 * _pad_cb0[7].xyz), 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, _pad_cb0[8].x);
        	o.sv_target2 = float4(0.5 * t17 + 0.5, 1);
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
