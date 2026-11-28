// subshader 0 tags: [('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/StandardAmplify"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _Emission ("Emission", 2D) = "black" {}
    _EmissionMultiplier ("EmissionMultiplier", Float) = 1
    _EmissionSwitch ("EmissionSwitch", Color) = (1,0,1,0)
    _EmissionColor ("EmissionColor", Float) = 1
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
        // 变体来源: StandardAmplify.p0.0.Vertex + StandardAmplify.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB5_0;
        float4 _uCB5_1;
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
        TextureCube _t4;
        TextureCube _t5;
        Texture3D _t6;
        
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
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t4 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t5 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t6 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t7 = t4 * _uCB5_0.xyz * _pad_cb0[7].x;
        	float2 t8 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).xw;
        	float t2 = 1 / length(t1);
        	float3 t9 = t1 * t2;
        	float4 t10;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t11 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t12 = max(0.25 * t11.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t13 = t11.yz * _pad_cb4[5].yz;
        		t10 = _t6.Sample(sampler_t6, float3(t12, t13));
        	} else {
        		t10 = 1;
        	}
        	float t14 = dot(i.texcoord1.xyz, float3(t0, t5));
        	float t15 = dot(i.texcoord2.xyz, float3(t0, t5));
        	float t16 = dot(i.texcoord3.xyz, float3(t0, t5));
        	float t17 = saturate(dot(_pad_cb2[46], t10));
        	t0 = normalize(float3(t14, t15, t16)).xy;
        	t5 = normalize(float3(t14, t15, t16)).z;
        	float3 t18 = reflect(-t9, float3(t0, t5));
        	float3 t19 = t17 * _pad_cb0[2].xyz;
        	float t20 = 1 - t8.y;
        	float3 t21;
        	if (_pad_cb3[2].w > 0) {
        		float3 t22 = normalize(t18);
        		float t23 = min(t22.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t22.z : (_pad_cb3[1].z - i.texcoord3.w) / t22.z, min(t22.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t22.y : (_pad_cb3[1].y - i.texcoord2.w) / t22.y, t22.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t22.x : (_pad_cb3[1].x - i.texcoord1.w) / t22.x));
        		t21 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t22 * t23;
        	} else {
        		t21 = t18;
        	}
        	float t24 = 6 * ((-0.699999988 * t20 + 1.70000005) * t20);
        	float4 t26 = _t4.SampleLevel(sampler_t4, t21, t24);
        	float3 t27 = t26.xyz;
        	float t25 = pow(_pad_cb3[3].w * (t26.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t28 = t25 * t26.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t29 = normalize(t18);
        			float t30 = min(t29.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t29.z : (_pad_cb3[5].z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t29.y : (_pad_cb3[5].y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t29.x : (_pad_cb3[5].x - i.texcoord1.w) / t29.x));
        			t18 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t29 * t30;
        		}
        		float4 t31 = _t5.SampleLevel(sampler_t5, t18, t24);
        		float t32 = pow(_pad_cb3[7].w * (t31.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t28 = lerp(t31.xyz * t32, t25 * t27, _pad_cb3[1].w);
        	}
        	float t33 = dot(float3(t0, t5), t9);
        	float t34 = 1 - abs(t33);
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float t37 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t5)));
        	float t38 = 1 - t37;
        	float t39 = t38 * t38;
        	float t40 = max(t20 * t20, 0.00200000009);
        	float t41 = 1 / (t40 * t40 + 1);
        	float3 t42 = t8.x * (t6 - 0.0399999991) + 0.0399999991;
        	float3 t43 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t44 = t43 * rsqrt(max(dot(t43, t43), 0.00100000005));
        	float t45 = saturate(dot(float3(t0, t5), t44));
        	float t46 = (t45 * (t40 * t40) - t45) * t45 + 1;
        	float t47 = max(t37 * (3.14159274 * (0.5 / (t37 * lerp(t40, 1, abs(t33)) + abs(t33) * lerp(t40, 1, t37) + 0.00000999999975) * (0.318309873 * (t40 * t40) / (t46 * t46 + 0.000000100000001)))), 0) * (dot(t42, t42) != 0 ? 1.0 : 0);
        	float t48 = saturate(dot(_WorldSpaceLightPos0.xyz, t44));
        	float t49 = t48 * t48;
        	float t50 = dot((float2)t49, (float2)t20) - 0.5;
        	float t51 = t37 * ((t50 * t36 + 1) * (t50 * (t38 * (t39 * t39)) + 1));
        	float t52 = 1 - t48;
        	float t53 = t52 * t52;
        	float t54 = t52 * (t53 * t53);
        	float2 t55 = t8 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t56 = saturate(t55.y - t55.x + 1);
        	return float4(t55.x * t6 * (t51 * t19) + t19 * t47 * lerp(t42, 1, t54) + t28 * t41 * lerp(t42, t56, t36) + t7 * _uCB5_1.x, 1);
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
        // 变体来源: StandardAmplify.p0.20.Vertex + StandardAmplify.p0.37.Fragment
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
        float4 _uCB5_0;
        float4 _uCB6_0[64];
        float4 _uCB6_1[64];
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
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t4 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t5 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	int t1 = (i.sv_instanceid + asint(_uCB5_0.x)) * 2;
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t4).x * _t0.Sample(sampler_t0, t4).w, _t0.Sample(sampler_t0, t4).y) - 1;
        	float t6 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t7 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t8 = t5 * _uCB6_0[t1].xyz * _pad_cb0[7].x;
        	float2 t9 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).xw;
        	float t3 = 1 / length(t2);
        	float3 t10 = t2 * t3;
        	float4 t11;
        	if (_uCB4_0.x == 1) {
        		float3 t12 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t13 = max(0.25 * t12.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t14 = t12.yz * _uCB4_5.yz;
        		t11 = _t6.Sample(sampler_t6, float3(t13, t14));
        	} else {
        		t11 = 1;
        	}
        	float t15 = dot(i.texcoord1.xyz, float3(t0, t6));
        	float t16 = dot(i.texcoord2.xyz, float3(t0, t6));
        	float t17 = dot(i.texcoord3.xyz, float3(t0, t6));
        	float t18 = saturate(dot(_uCB2_46, t11));
        	t0 = normalize(float3(t15, t16, t17)).xy;
        	t6 = normalize(float3(t15, t16, t17)).z;
        	float t19 = 1 - t9.y;
        	float3 t20 = reflect(-t10, float3(t0, t6));
        	float3 t21 = t18 * unity_ObjectToWorld[2].xyz;
        	float3 t22;
        	if (_uCB3_2.w > 0) {
        		float3 t23 = normalize(t20);
        		float t24 = min(t23.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t23.z : (_uCB3_1.z - i.texcoord3.w) / t23.z, min(t23.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t23.y : (_uCB3_1.y - i.texcoord2.w) / t23.y, t23.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t23.x : (_uCB3_1.x - i.texcoord1.w) / t23.x));
        		t22 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t23 * t24;
        	} else {
        		t22 = t20;
        	}
        	float t25 = 6 * ((-0.699999988 * t19 + 1.70000005) * t19);
        	float4 t27 = _t4.SampleLevel(sampler_t4, t22, t25);
        	float3 t28 = t27.xyz;
        	float t26 = pow(_uCB3_3.w * (t27.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t29 = t26 * t27.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t30 = normalize(t20);
        			float t31 = min(t30.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t30.z : (_uCB3_5.z - i.texcoord3.w) / t30.z, min(t30.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t30.y : (_uCB3_5.y - i.texcoord2.w) / t30.y, t30.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t30.x : (_uCB3_5.x - i.texcoord1.w) / t30.x));
        			t20 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t30 * t31;
        		}
        		float4 t32 = _t5.SampleLevel(sampler_t5, t20, t25);
        		float t33 = pow(_uCB3_7.w * (t32.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t29 = lerp(t32.xyz * t33, t26 * t28, _uCB3_1.w);
        	}
        	float t34 = dot(float3(t0, t6), t10);
        	float t35 = 1 - abs(t34);
        	float t36 = t35 * t35;
        	float t37 = t35 * (t36 * t36);
        	float t38 = saturate(dot(_uCB2_0.xyz, float3(t0, t6)));
        	float t39 = 1 - t38;
        	float t40 = t39 * t39;
        	float t41 = max(t19 * t19, 0.00200000009);
        	float t42 = 1 / (t41 * t41 + 1);
        	float3 t43 = t9.x * (t7 - 0.0399999991) + 0.0399999991;
        	float3 t44 = t2 * t3 + _uCB2_0.xyz;
        	float3 t45 = t44 * rsqrt(max(dot(t44, t44), 0.00100000005));
        	float t46 = saturate(dot(float3(t0, t6), t45));
        	float t47 = (t46 * (t41 * t41) - t46) * t46 + 1;
        	float t48 = max(t38 * (3.14159274 * (0.5 / (t38 * lerp(t41, 1, abs(t34)) + abs(t34) * lerp(t41, 1, t38) + 0.00000999999975) * (0.318309873 * (t41 * t41) / (t47 * t47 + 0.000000100000001)))), 0) * (dot(t43, t43) != 0 ? 1.0 : 0);
        	float t49 = saturate(dot(_uCB2_0.xyz, t45));
        	float t50 = t49 * t49;
        	float t51 = dot((float2)t50, (float2)t19) - 0.5;
        	float t52 = t38 * ((t51 * t37 + 1) * (t51 * (t39 * (t40 * t40)) + 1));
        	float t53 = 1 - t49;
        	float t54 = t53 * t53;
        	float t55 = t53 * (t54 * t54);
        	float2 t56 = t9 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t57 = saturate(t56.y - t56.x + 1);
        	return float4(t56.x * t7 * (t52 * t21) + t21 * t48 * lerp(t43, 1, t55) + t29 * t42 * lerp(t43, t57, t37) + t8 * _uCB6_1[t1].x, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t4 = t0 * t1;
        	float3 t5 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t6 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t7 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xyz;
        	float2 t8 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[12].xy + _pad_cb0[12].zw).xw;
        	float3 t9 = _pad_cb0[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord4.z + _pad_cb0[7].xyz;
        	float4 t10;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t11 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord4.z + _pad_cb3[4].xyz : i.texcoord4) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t12 = max(0.25 * t11.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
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
        	float t38 = saturate(dot(_pad_cb2[46], t10)) * t37;
        	float3 t39 = t38 * _pad_cb0[2].xyz;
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
        // 变体来源: StandardAmplify.p0.50.Vertex + StandardAmplify.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB1_0;
        float4 _uCB1_1;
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
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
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
        
        	float2 t0 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float2 t1 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float t4 = sqrt(1 - min(dot(t3, t3), 1));
        	float t5 = i.texcoord1.x * t3.x + i.texcoord1.y * t3.y + i.texcoord1.z * t4;
        	float t6 = i.texcoord2.x * t3.x + i.texcoord2.y * t3.y + i.texcoord2.z * t4;
        	float t7 = i.texcoord3.x * t3.x + i.texcoord3.y * t3.y + i.texcoord3.z * t4;
        	float3 t8 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t9 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float t10 = _t3.Sample(sampler_t3, t0).x;
        	float t11 = -0.959999979 * t10 + 0.959999979;
        	float3 t12 = normalize(float3(t5, t6, t7));
        	o.sv_target = float4(t11 * t8, 1);
        	o.sv_target1 = float4(t10 * (t8 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t0).w);
        	o.sv_target2 = float4(0.5 * t12 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t9 * _uCB1_0.xyz * _pad_cb0[7].x * _uCB1_1.x), 1);
        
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
        // 变体来源: StandardAmplify.p0.62.Vertex + StandardAmplify.p0.70.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b1)
        {
        };
        
        cbuffer UnityPerFrame : register(b2)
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
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float2 t1 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float t4 = sqrt(1 - min(dot(t3, t3), 1));
        	float t5 = i.texcoord1.x * t3.x + i.texcoord1.y * t3.y + i.texcoord1.z * t4;
        	float t6 = i.texcoord2.x * t3.x + i.texcoord2.y * t3.y + i.texcoord2.z * t4;
        	float t7 = i.texcoord3.x * t3.x + i.texcoord3.y * t3.y + i.texcoord3.z * t4;
        	int t8 = (i.sv_instanceid + asint(_pad_cb1[0].x)) * 2;
        	float3 t9 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t10 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float t11 = _t3.Sample(sampler_t3, t0).x;
        	float t12 = -0.959999979 * t11 + 0.959999979;
        	float3 t13 = normalize(float3(t5, t6, t7));
        	o.sv_target = float4(t12 * t9, 1);
        	o.sv_target1 = float4(t11 * (t9 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t0).w);
        	o.sv_target2 = float4(0.5 * t13 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t10 * _pad_cb2[t8].xyz * _pad_cb0[7].x * _pad_cb2[t8 + 1].x), 1);
        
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
