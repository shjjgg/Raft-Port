// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'AlphaTest+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/CutoutVColor"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _VColorSmoothness ("VColor Smoothness", Color) = (0,0,1,0)
    _VCollorMetallic ("VCollor Metallic", Color) = (0,0,1,0)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _Emission ("Emission", 2D) = "black" {}
    _EmissionMultiplier ("EmissionMultiplier", Float) = 1
    _EmissionSwitch ("EmissionSwitch", Color) = (1,0,1,0)
    _VColorIntensity ("VColor Intensity", Color) = (1,0,1,0)
    _VColorMultiply ("VColor Multiply", Color) = (0,0,1,0)
    _VColorAdd ("VColor Add", Color) = (0,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="AlphaTest+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: CutoutVColor.p0.0.Vertex + CutoutVColor.p0.16.Fragment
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
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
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
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t0;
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
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.color = i.color;
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t3 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t4 = lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[5].y) + t3;
        	float2 t5 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t6 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).xyz;
        	float3 t7 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[5].x);
        	float2 t8 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xw;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t5).x * _t0.Sample(sampler_t0, t5).w, _t0.Sample(sampler_t0, t5).y) - 1;
        	float t9 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t10 = (1 - _pad_cb0[7].x) * (-t7 * t4 + t3) + t7 * t4;
        	float3 t11 = t6 * _pad_cb0[9].x;
        	float2 t12 = (1 - _pad_cb0[11].xy) * (-i.color.x * t8 + t8) + t8 * i.color.x;
        	float t2 = 1 / length(t1);
        	float3 t13 = t1 * t2;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[11].z);
        	float4 t14;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t15 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t16 = max(0.25 * t15.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t17 = t15.yz * _pad_cb4[5].yz;
        		t14 = _t6.Sample(sampler_t6, float3(t16, t17));
        	} else {
        		t14 = 1;
        	}
        	float t18 = dot(i.texcoord1.xyz, float3(t0, t9));
        	float t19 = dot(i.texcoord2.xyz, float3(t0, t9));
        	float t20 = dot(i.texcoord3.xyz, float3(t0, t9));
        	float t21 = saturate(dot(_pad_cb2[46], t14));
        	t0 = normalize(float3(t18, t19, t20)).xy;
        	t9 = normalize(float3(t18, t19, t20)).z;
        	float3 t22 = reflect(-t13, float3(t0, t9));
        	float3 t23 = t21 * _pad_cb0[2].xyz;
        	float t24 = 1 - t12.y;
        	float3 t25;
        	if (_pad_cb3[2].w > 0) {
        		float3 t26 = normalize(t22);
        		float t27 = min(t26.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t26.z : (_pad_cb3[1].z - i.texcoord3.w) / t26.z, min(t26.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t26.y : (_pad_cb3[1].y - i.texcoord2.w) / t26.y, t26.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t26.x : (_pad_cb3[1].x - i.texcoord1.w) / t26.x));
        		t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t26 * t27;
        	} else {
        		t25 = t22;
        	}
        	float t28 = 6 * ((-0.699999988 * t24 + 1.70000005) * t24);
        	float4 t30 = _t4.SampleLevel(sampler_t4, t25, t28);
        	float3 t31 = t30.xyz;
        	float t29 = pow(_pad_cb3[3].w * (t30.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t32 = t29 * t30.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t33 = normalize(t22);
        			float t34 = min(t33.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t33.z : (_pad_cb3[5].z - i.texcoord3.w) / t33.z, min(t33.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t33.y : (_pad_cb3[5].y - i.texcoord2.w) / t33.y, t33.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t33.x : (_pad_cb3[5].x - i.texcoord1.w) / t33.x));
        			t22 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t33 * t34;
        		}
        		float4 t35 = _t5.SampleLevel(sampler_t5, t22, t28);
        		float t36 = pow(_pad_cb3[7].w * (t35.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t32 = lerp(t35.xyz * t36, t29 * t31, _pad_cb3[1].w);
        	}
        	float t37 = dot(float3(t0, t9), t13);
        	float t38 = 1 - abs(t37);
        	float t39 = t38 * t38;
        	float t40 = t38 * (t39 * t39);
        	float t41 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t9)));
        	float t42 = 1 - t41;
        	float t43 = t42 * t42;
        	float t44 = max(t24 * t24, 0.00200000009);
        	float t45 = 1 / (t44 * t44 + 1);
        	float3 t46 = t12.x * (t10 - 0.0399999991) + 0.0399999991;
        	float3 t47 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t48 = t47 * rsqrt(max(dot(t47, t47), 0.00100000005));
        	float t49 = saturate(dot(float3(t0, t9), t48));
        	float t50 = (t49 * (t44 * t44) - t49) * t49 + 1;
        	float t51 = max(t41 * (3.14159274 * (0.5 / (t41 * lerp(t44, 1, abs(t37)) + abs(t37) * lerp(t44, 1, t41) + 0.00000999999975) * (0.318309873 * (t44 * t44) / (t50 * t50 + 0.000000100000001)))), 0) * (dot(t46, t46) != 0 ? 1.0 : 0);
        	float t52 = saturate(dot(_WorldSpaceLightPos0.xyz, t48));
        	float t53 = t52 * t52;
        	float t54 = dot((float2)t53, (float2)t24) - 0.5;
        	float t55 = t41 * ((t54 * t40 + 1) * (t54 * (t42 * (t43 * t43)) + 1));
        	float t56 = 1 - t52;
        	float t57 = t56 * t56;
        	float t58 = t56 * (t57 * t57);
        	float2 t59 = t12 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t60 = saturate(t59.y - t59.x + 1);
        	return float4(t59.x * t10 * (t55 * t23) + t23 * t51 * lerp(t46, 1, t58) + t32 * t45 * lerp(t46, t60, t40) + t11 * _uCB5_0.x, 1);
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
        // 变体来源: CutoutVColor.p0.20.Vertex + CutoutVColor.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_11;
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
        	float4 color : COLOR;
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float3 t3 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t4 = lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[5].y) + t3;
        	float2 t5 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t6 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).xyz;
        	float3 t7 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[5].x);
        	float2 t8 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xw;
        	int t9 = i.sv_instanceid + asint(_uCB5_0.x);
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t5).x * _t0.Sample(sampler_t0, t5).w, _t0.Sample(sampler_t0, t5).y) - 1;
        	float t10 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t11 = (1 - _pad_cb0[7].x) * (-t7 * t4 + t3) + t7 * t4;
        	float3 t12 = t6 * _pad_cb0[9].x;
        	float2 t13 = (1 - _uCB0_11.xy) * (-i.color.x * t8 + t8) + t8 * i.color.x;
        	float t2 = 1 / length(t1);
        	float3 t14 = t1 * t2;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _uCB0_11.z);
        	float4 t15;
        	if (_uCB4_0.x == 1) {
        		float3 t16 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t17 = max(0.25 * t16.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t18 = t16.yz * _uCB4_5.yz;
        		t15 = _t6.Sample(sampler_t6, float3(t17, t18));
        	} else {
        		t15 = 1;
        	}
        	float t19 = dot(i.texcoord1.xyz, float3(t0, t10));
        	float t20 = dot(i.texcoord2.xyz, float3(t0, t10));
        	float t21 = dot(i.texcoord3.xyz, float3(t0, t10));
        	float t22 = saturate(dot(_uCB2_46, t15));
        	t0 = normalize(float3(t19, t20, t21)).xy;
        	t10 = normalize(float3(t19, t20, t21)).z;
        	float t23 = 1 - t13.y;
        	float3 t24 = reflect(-t14, float3(t0, t10));
        	float3 t25 = t22 * unity_ObjectToWorld[2].xyz;
        	float3 t26;
        	if (_uCB3_2.w > 0) {
        		float3 t27 = normalize(t24);
        		float t28 = min(t27.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t27.z : (_uCB3_1.z - i.texcoord3.w) / t27.z, min(t27.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t27.y : (_uCB3_1.y - i.texcoord2.w) / t27.y, t27.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t27.x : (_uCB3_1.x - i.texcoord1.w) / t27.x));
        		t26 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t27 * t28;
        	} else {
        		t26 = t24;
        	}
        	float t29 = 6 * ((-0.699999988 * t23 + 1.70000005) * t23);
        	float4 t31 = _t4.SampleLevel(sampler_t4, t26, t29);
        	float3 t32 = t31.xyz;
        	float t30 = pow(_uCB3_3.w * (t31.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t33 = t30 * t31.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t34 = normalize(t24);
        			float t35 = min(t34.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t34.z : (_uCB3_5.z - i.texcoord3.w) / t34.z, min(t34.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t34.y : (_uCB3_5.y - i.texcoord2.w) / t34.y, t34.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t34.x : (_uCB3_5.x - i.texcoord1.w) / t34.x));
        			t24 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t34 * t35;
        		}
        		float4 t36 = _t5.SampleLevel(sampler_t5, t24, t29);
        		float t37 = pow(_uCB3_7.w * (t36.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t33 = lerp(t36.xyz * t37, t30 * t32, _uCB3_1.w);
        	}
        	float t38 = dot(float3(t0, t10), t14);
        	float t39 = 1 - abs(t38);
        	float t40 = t39 * t39;
        	float t41 = t39 * (t40 * t40);
        	float t42 = saturate(dot(_uCB2_0.xyz, float3(t0, t10)));
        	float t43 = 1 - t42;
        	float t44 = t43 * t43;
        	float t45 = max(t23 * t23, 0.00200000009);
        	float t46 = 1 / (t45 * t45 + 1);
        	float3 t47 = t13.x * (t11 - 0.0399999991) + 0.0399999991;
        	float3 t48 = t1 * t2 + _uCB2_0.xyz;
        	float3 t49 = t48 * rsqrt(max(dot(t48, t48), 0.00100000005));
        	float t50 = saturate(dot(float3(t0, t10), t49));
        	float t51 = (t50 * (t45 * t45) - t50) * t50 + 1;
        	float t52 = max(t42 * (3.14159274 * (0.5 / (t42 * lerp(t45, 1, abs(t38)) + abs(t38) * lerp(t45, 1, t42) + 0.00000999999975) * (0.318309873 * (t45 * t45) / (t51 * t51 + 0.000000100000001)))), 0) * (dot(t47, t47) != 0 ? 1.0 : 0);
        	float t53 = saturate(dot(_uCB2_0.xyz, t49));
        	float t54 = t53 * t53;
        	float t55 = dot((float2)t54, (float2)t23) - 0.5;
        	float t56 = t42 * ((t55 * t41 + 1) * (t55 * (t43 * (t44 * t44)) + 1));
        	float t57 = 1 - t53;
        	float t58 = t57 * t57;
        	float t59 = t57 * (t58 * t58);
        	float2 t60 = t13 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t61 = saturate(t60.y - t60.x + 1);
        	return float4(t60.x * t11 * (t56 * t25) + t25 * t52 * lerp(t47, 1, t59) + t33 * t46 * lerp(t47, t61, t41) + t12 * _uCB6_0[t9].x, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t3 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
        	float3 t4 = lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[9].y) + t3;
        	float2 t5 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float2 t6 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[14].xy + _pad_cb0[14].zw).xw;
        	float3 t7 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[9].x);
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t8 = t0 * t1;
        	float3 t9 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t5).x * _t0.Sample(sampler_t0, t5).w, _t0.Sample(sampler_t0, t5).y) - 1;
        	float t10 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t11 = (1 - _pad_cb0[11].x) * (-t7 * t4 + t3) + t7 * t4;
        	float2 t12 = (1 - _pad_cb0[15].xy) * (-i.color.x * t6 + t6) + t6 * i.color.x;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).w - _pad_cb0[15].z);
        	float3 t13 = _pad_cb0[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord4.z + _pad_cb0[7].xyz;
        	float4 t14;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t15 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord4.z + _pad_cb3[4].xyz : i.texcoord4) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t16 = max(0.25 * t15.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t14 = _t4.Sample(sampler_t4, float3(t16, t15.yz));
        	} else {
        		t14 = 1;
        	}
        	float t17 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t10;
        	float t18 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t10;
        	float t19 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t10;
        	float3 t20 = normalize(float3(t17, t18, t19));
        	float t21 = dot(t20, t9);
        	float t22 = 1 - abs(t21);
        	float t23 = t22 * t22;
        	float t24 = saturate(dot(t20, t8));
        	float t25 = 1 - t24;
        	float t26 = t25 * t25;
        	float t27 = max((1 - t12.y) * (1 - t12.y), 0.00200000009);
        	float3 t28 = t12.x * (t11 - 0.0399999991) + 0.0399999991;
        	float3 t29 = t0 * t1 + t9;
        	float3 t30 = t29 * rsqrt(max(dot(t29, t29), 0.00100000005));
        	float t31 = saturate(dot(t20, t30));
        	float t32 = (t31 * (t27 * t27) - t31) * t31 + 1;
        	float t33 = (dot(t28, t28) != 0 ? 1.0 : 0) * max(t24 * (3.14159274 * (0.318309873 * (t27 * t27) / (t32 * t32 + 0.000000100000001) * (0.5 / (t24 * lerp(t27, 1, abs(t21)) + abs(t21) * lerp(t27, 1, t24) + 0.00000999999975)))), 0);
        	float t34 = saturate(dot(t8, t30));
        	float t35 = t34 * t34;
        	float t36 = dot((float2)t35, (float2)(1 - t12.y)) - 0.5;
        	float t37 = t24 * ((t36 * (t22 * (t23 * t23)) + 1) * (t36 * (t25 * (t26 * t26)) + 1));
        	float t38 = 1 - t34;
        	float t39 = t38 * t38;
        	float t40 = t38 * (t39 * t39);
        	float t41 = _t3.Sample(sampler_t3, dot(t13, t13)).x;
        	float t42 = saturate(dot(_pad_cb2[46], t14)) * t41;
        	float3 t43 = t42 * _pad_cb0[2].xyz;
        	return float4((-0.959999979 * t12.x + 0.959999979) * t11 * (t37 * t43) + t43 * t33 * lerp(t28, 1, t40), 1);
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
        // 变体来源: CutoutVColor.p0.50.Vertex + CutoutVColor.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB1_0;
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
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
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
        	float4 color : COLOR;
        	float4 texcoord5 : TEXCOORD5;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[12].xy + _pad_cb0[12].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.color = i.color;
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[11].z);
        	float3 t1 = t0 + lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[5].y);
        	float2 t2 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t4 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[5].x);
        	float3 t5 = (1 - _pad_cb0[7].x) * (-t4 * t1 + t0) + t1 * t4;
        	float3 t6 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t7 = 2 * float2(t6.x * t6.z, t6.y) - 1;
        	float t8 = sqrt(1 - min(dot(t7, t7), 1));
        	float t9 = i.texcoord1.x * t7.x + i.texcoord1.y * t7.y + i.texcoord1.z * t8;
        	float t10 = i.texcoord2.x * t7.x + i.texcoord2.y * t7.y + i.texcoord2.z * t8;
        	float t11 = i.texcoord3.x * t7.x + i.texcoord3.y * t7.y + i.texcoord3.z * t8;
        	float3 t12 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).xyz;
        	float2 t13 = _t3.Sample(sampler_t3, t2).xw;
        	float3 t14 = normalize(float3(t9, t10, t11));
        	float2 t15 = (-i.color.x * t13 + t13) * (1 - _pad_cb0[11].xy);
        	float t16 = i.color.x * t13.x + t15.x;
        	float t17 = -0.959999979 * t16 + 0.959999979;
        	o.sv_target = float4(t5 * t17, 1);
        	o.sv_target1 = float4(t16 * (t5 - 0.0399999991) + 0.0399999991, i.color.x * t13.y + t15.y);
        	o.sv_target2 = float4(0.5 * t14 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t12 * _pad_cb0[9].x * _uCB1_0.x), 1);
        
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
        // 变体来源: CutoutVColor.p0.62.Vertex + CutoutVColor.p0.70.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        cbuffer UnityLighting : register(b1)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b2)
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
        	float2 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[11].z);
        	float3 t1 = t0 + lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[5].y);
        	float2 t2 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t4 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[5].x);
        	float3 t5 = (1 - _pad_cb0[7].x) * (-t4 * t1 + t0) + t1 * t4;
        	float3 t6 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t7 = 2 * float2(t6.x * t6.z, t6.y) - 1;
        	float t8 = sqrt(1 - min(dot(t7, t7), 1));
        	float t9 = i.texcoord1.x * t7.x + i.texcoord1.y * t7.y + i.texcoord1.z * t8;
        	float t10 = i.texcoord2.x * t7.x + i.texcoord2.y * t7.y + i.texcoord2.z * t8;
        	float t11 = i.texcoord3.x * t7.x + i.texcoord3.y * t7.y + i.texcoord3.z * t8;
        	float3 t12 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).xyz;
        	float2 t13 = _t3.Sample(sampler_t3, t2).xw;
        	float3 t14 = normalize(float3(t9, t10, t11));
        	float2 t15 = (-i.color.x * t13 + t13) * (1 - _pad_cb0[11].xy);
        	float t16 = i.color.x * t13.x + t15.x;
        	float t17 = -0.959999979 * t16 + 0.959999979;
        	o.sv_target = float4(t5 * t17, 1);
        	o.sv_target1 = float4(t16 * (t5 - 0.0399999991) + 0.0399999991, i.color.x * t13.y + t15.y);
        	o.sv_target2 = float4(0.5 * t14 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t12 * _pad_cb0[9].x * _pad_cb2[i.sv_instanceid + asint(_WorldSpaceLightPos0.x)].x), 1);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[11].z);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
