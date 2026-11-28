// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/CaravanIslandRocks"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _TopDiffuse ("Top Diffuse", 2D) = "white" {}
    _TopNormal ("Top Normal", 2D) = "bump" {}
    _Top_Smoothness ("Top_Smoothness", 2D) = "white" {}
    _SideDiffuse ("Side Diffuse", 2D) = "white" {}
    _SideNormal ("Side Normal", 2D) = "bump" {}
    _Side_Smoothness ("Side_Smoothness", 2D) = "white" {}
    _SideNormalScale ("Side Normal Scale", Color) = (1,0,1,0)
    _MainNormal ("Main Normal", 2D) = "bump" {}
    _TopTile ("TopTile", Color) = (1,0,10,0)
    _SideTile ("SideTile", Color) = (1,0,10,0)
    _Top_Position ("Top_Position", Color) = (0,-2,2,0)
    _Top_Sharpness ("Top_Sharpness", Color) = (0,0,4,0)
    _Smoothness_Multiplyer ("Smoothness_Multiplyer", Color) = (0,0,1,0)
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
        // 变体来源: CaravanIslandRocks.p0.0.Vertex + CaravanIslandRocks.p0.16.Fragment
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
        Texture2D _t5;
        Texture2D _t6;
        TextureCube _t7;
        TextureCube _t8;
        Texture3D _t9;
        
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
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t9;
        SamplerState sampler_t7;
        SamplerState sampler_t8;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t2 = saturate(i.texcoord2.z * _pad_cb0[4].w + _pad_cb0[5].x);
        	float t3 = -(float)sign(i.texcoord3.z);
        	float t4 = (float)sign(i.texcoord2.z);
        	float t5 = (float)sign(i.texcoord1.z);
        	float2 t6 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t7 = abs(i.texcoord1.z);
        	float t8 = abs(i.texcoord2.z);
        	float t9 = abs(i.texcoord3.z);
        	float t10 = dot(float3(t8, t7, t9), float3(t8, t7, t9)) + 0.00000999999975;
        	float t11 = t9;
        	float t12 = t8 + t7 + t11 + 0.00000999999975;
        	float3 t13 = abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)) / t12;
        	float3 t14 = float3(t7 * t7, t8 * t8, t11 * t11) / t10;
        	float t15 = i.texcoord1.w * _pad_cb0[4].z;
        	float t16 = i.texcoord2.w * _pad_cb0[4].z;
        	float2 t17 = float2(t3 * t15, t16);
        	float t18 = i.texcoord3.w * _pad_cb0[4].z;
        	float2 t19 = float2(t4 * t15, t18);
        	float2 t20 = float2(t5 * t18, t16);
        	float3 t21 = float3(i.texcoord1.z * t14.x + t14.y * ((2 * _t1.Sample(sampler_t1, t19).x * _t1.Sample(sampler_t1, t19).w - 1) * t4 + i.texcoord1.z) + ((2 * _t1.Sample(sampler_t1, t17).x * _t1.Sample(sampler_t1, t17).w - 1) * t3 + i.texcoord1.z) * t14.z, (2 * _t1.Sample(sampler_t1, t20).y - 1 + i.texcoord2.z) * t14.x + t14.y * i.texcoord2.z + (2 * _t1.Sample(sampler_t1, t17).y - 1 + i.texcoord2.z) * t14.z, ((2 * _t1.Sample(sampler_t1, t20).x * _t1.Sample(sampler_t1, t20).w - 1) * t5 + i.texcoord3.z) * t14.x + t14.y * (2 * _t1.Sample(sampler_t1, t19).y - 1 + i.texcoord3.z) + i.texcoord3.z * t14.z);
        	float3 t22 = normalize(t21);
        	float t23 = i.texcoord1.w * _pad_cb0[4].x;
        	float t24 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t25 = float2(t4 * t23, t24);
        	float t26 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t27 = float2(t5 * t24, t26);
        	float2 t28 = float2(t23 * t3, t26);
        	float3 t29 = float3(i.texcoord1.z * t14.x + t14.y * ((2 * _t0.Sample(sampler_t0, t25).x * _t0.Sample(sampler_t0, t25).w - 1) * _pad_cb0[4].y * t4 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t28).x * _t0.Sample(sampler_t0, t28).w - 1) * _pad_cb0[4].y * t3 + i.texcoord1.z) * t14.z, ((2 * _t0.Sample(sampler_t0, t27).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t14.x + t14.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t28).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t14.z, ((2 * _t0.Sample(sampler_t0, t27).x * _t0.Sample(sampler_t0, t27).w - 1) * _pad_cb0[4].y * t5 + i.texcoord3.z) * t14.x + t14.y * ((2 * _t0.Sample(sampler_t0, t25).y - 1) * _pad_cb0[4].y + i.texcoord3.z) + i.texcoord3.z * t14.z);
        	float3 t30 = normalize(t29);
        	float3 t31 = _t2.Sample(sampler_t2, t6).xyw;
        	float2 t32 = 2 * float2(t31.x * t31.z, t31.y) - 1;
        	float t33 = _t5.Sample(sampler_t5, float2(i.texcoord1.w * t3, i.texcoord2.w)).w;
        	float t34 = _t5.Sample(sampler_t5, float2(i.texcoord1.w * t4, i.texcoord3.w)).w;
        	float t35 = _t5.Sample(sampler_t5, float2(i.texcoord3.w * t5, i.texcoord2.w)).w;
        	float t36 = _t6.Sample(sampler_t6, float2(i.texcoord1.w * t3, i.texcoord2.w)).w;
        	float t37 = _t6.Sample(sampler_t6, float2(i.texcoord1.w * t4, i.texcoord3.w)).w;
        	float t38 = _t6.Sample(sampler_t6, float2(i.texcoord3.w * t5, i.texcoord2.w)).w;
        	float3 t39 = lerp(i.texcoord1.xyz * t30.x + i.texcoord2.xyz * t30.y + i.texcoord3.xyz * t30.z, i.texcoord1.xyz * t22.x + i.texcoord2.xyz * t22.y + i.texcoord3.xyz * t22.z, t2);
        	float2 t40 = t32 + t39.xy;
        	float t41 = sqrt(1 - min(dot(t32, t32), 1)) * t39.z;
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t42 = lerp(t35 * t13.x + t13.y * t34 + t33 * t13.z, t38 * t13.x + t13.y * t37 + t36 * t13.z, t2);
        	float3 t43 = lerp(_t3.Sample(sampler_t3, t27).xyz * t14.x + t14.y * _t3.Sample(sampler_t3, t25).xyz + _t3.Sample(sampler_t3, t28).xyz * t14.z, _t4.Sample(sampler_t4, t20).xyz * t14.x + t14.y * _t4.Sample(sampler_t4, t19).xyz + _t4.Sample(sampler_t4, t17).xyz * t14.z, t2);
        	float3 t44 = normalize(float3(t40, t41));
        	float t1 = 1 / length(t0);
        	float3 t45 = t0 * t1;
        	float4 t46;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t47 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t48 = max(0.25 * t47.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t49 = t47.yz * _pad_cb4[5].yz;
        		t46 = _t9.Sample(sampler_t9, float3(t48, t49));
        	} else {
        		t46 = 1;
        	}
        	float t51 = dot(i.texcoord1.xyz, t44);
        	float t52 = dot(i.texcoord2.xyz, t44);
        	float t53 = dot(i.texcoord3.xyz, t44);
        	float t54 = saturate(dot(_pad_cb2[46], t46));
        	float3 t50 = normalize(float3(t51, t52, t53));
        	float t55 = -_pad_cb0[7].x * t42 + 1;
        	float3 t56 = reflect(-t45, t50);
        	float3 t57 = t54 * _pad_cb0[2].xyz;
        	float3 t58;
        	if (_pad_cb3[2].w > 0) {
        		float3 t59 = normalize(t56);
        		float t60 = min(t59.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t59.z : (_pad_cb3[1].z - i.texcoord3.w) / t59.z, min(t59.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t59.y : (_pad_cb3[1].y - i.texcoord2.w) / t59.y, t59.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t59.x : (_pad_cb3[1].x - i.texcoord1.w) / t59.x));
        		t58 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t59 * t60;
        	} else {
        		t58 = t56;
        	}
        	float t61 = 6 * ((-0.699999988 * t55 + 1.70000005) * t55);
        	float4 t63 = _t7.SampleLevel(sampler_t7, t58, t61);
        	float3 t64 = t63.xyz;
        	float t62 = pow(_pad_cb3[3].w * (t63.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t65 = t62 * t63.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t66 = normalize(t56);
        			float t67 = min(t66.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t66.z : (_pad_cb3[5].z - i.texcoord3.w) / t66.z, min(t66.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t66.y : (_pad_cb3[5].y - i.texcoord2.w) / t66.y, t66.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t66.x : (_pad_cb3[5].x - i.texcoord1.w) / t66.x));
        			t56 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t66 * t67;
        		}
        		float4 t68 = _t8.SampleLevel(sampler_t8, t56, t61);
        		float t69 = pow(_pad_cb3[7].w * (t68.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t65 = lerp(t68.xyz * t69, t62 * t64, _pad_cb3[1].w);
        	}
        	float t70 = dot(t50, t45);
        	float t71 = 1 - abs(t70);
        	float t72 = t71 * t71;
        	float t73 = t71 * (t72 * t72);
        	float t74 = t73 * (saturate(_pad_cb0[7].x * t42 + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t75 = saturate(dot(_WorldSpaceLightPos0.xyz, t50));
        	float t76 = 1 - t75;
        	float t77 = t76 * t76;
        	float t78 = max(t55 * t55, 0.00200000009);
        	float t79 = 1 / (t78 * t78 + 1);
        	float3 t80 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float3 t81 = t80 * rsqrt(max(dot(t80, t80), 0.00100000005));
        	float t82 = saturate(dot(_WorldSpaceLightPos0.xyz, t81));
        	float t83 = t82 * t82;
        	float t84 = dot((float2)t83, (float2)t55) - 0.5;
        	float t85 = t75 * ((t84 * t73 + 1) * (t84 * (t76 * (t77 * t77)) + 1));
        	float t86 = 1 - t82;
        	float t87 = t86 * t86;
        	float t88 = 0.959999979 * (t86 * (t87 * t87)) + 0.0399999991;
        	float t89 = saturate(dot(t50, t81));
        	float t90 = (t89 * (t78 * t78) - t89) * t89 + 1;
        	float t91 = max(t75 * (3.14159274 * (0.5 / (t75 * lerp(t78, 1, abs(t70)) + abs(t70) * lerp(t78, 1, t75) + 0.00000999999975) * (0.318309873 * (t78 * t78) / (t90 * t90 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t43 * (t85 * t57) + t88 * (t57 * t91) + t65 * t79 * t74, 1);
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
        // 变体来源: CaravanIslandRocks.p0.20.Vertex + CaravanIslandRocks.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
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
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        TextureCube _t7;
        TextureCube _t8;
        Texture3D _t9;
        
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
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t9;
        SamplerState sampler_t7;
        SamplerState sampler_t8;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float t2 = saturate(i.texcoord2.z * _pad_cb0[4].w + _pad_cb0[5].x);
        	float t3 = -(float)sign(i.texcoord3.z);
        	float t4 = (float)sign(i.texcoord2.z);
        	float t5 = (float)sign(i.texcoord1.z);
        	float2 t6 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t7 = abs(i.texcoord1.z);
        	float t8 = abs(i.texcoord2.z);
        	float t9 = abs(i.texcoord3.z);
        	float t10 = dot(float3(t8, t7, t9), float3(t8, t7, t9)) + 0.00000999999975;
        	float t11 = t9;
        	float t12 = t8 + t7 + t11 + 0.00000999999975;
        	float3 t13 = abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)) / t12;
        	float3 t14 = float3(t7 * t7, t8 * t8, t11 * t11) / t10;
        	float t15 = i.texcoord1.w * _pad_cb0[4].z;
        	float t16 = i.texcoord2.w * _pad_cb0[4].z;
        	float2 t17 = float2(t3 * t15, t16);
        	float t18 = i.texcoord3.w * _pad_cb0[4].z;
        	float2 t19 = float2(t4 * t15, t18);
        	float2 t20 = float2(t5 * t18, t16);
        	float3 t21 = float3(i.texcoord1.z * t14.x + t14.y * ((2 * _t1.Sample(sampler_t1, t19).x * _t1.Sample(sampler_t1, t19).w - 1) * t4 + i.texcoord1.z) + ((2 * _t1.Sample(sampler_t1, t17).x * _t1.Sample(sampler_t1, t17).w - 1) * t3 + i.texcoord1.z) * t14.z, (2 * _t1.Sample(sampler_t1, t20).y - 1 + i.texcoord2.z) * t14.x + t14.y * i.texcoord2.z + (2 * _t1.Sample(sampler_t1, t17).y - 1 + i.texcoord2.z) * t14.z, ((2 * _t1.Sample(sampler_t1, t20).x * _t1.Sample(sampler_t1, t20).w - 1) * t5 + i.texcoord3.z) * t14.x + t14.y * (2 * _t1.Sample(sampler_t1, t19).y - 1 + i.texcoord3.z) + i.texcoord3.z * t14.z);
        	float3 t22 = normalize(t21);
        	float t23 = i.texcoord1.w * _pad_cb0[4].x;
        	float t24 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t25 = float2(t4 * t23, t24);
        	float t26 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t27 = float2(t5 * t24, t26);
        	float2 t28 = float2(t23 * t3, t26);
        	float3 t29 = float3(i.texcoord1.z * t14.x + t14.y * ((2 * _t0.Sample(sampler_t0, t25).x * _t0.Sample(sampler_t0, t25).w - 1) * _pad_cb0[4].y * t4 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t28).x * _t0.Sample(sampler_t0, t28).w - 1) * _pad_cb0[4].y * t3 + i.texcoord1.z) * t14.z, ((2 * _t0.Sample(sampler_t0, t27).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t14.x + t14.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t28).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t14.z, ((2 * _t0.Sample(sampler_t0, t27).x * _t0.Sample(sampler_t0, t27).w - 1) * _pad_cb0[4].y * t5 + i.texcoord3.z) * t14.x + t14.y * ((2 * _t0.Sample(sampler_t0, t25).y - 1) * _pad_cb0[4].y + i.texcoord3.z) + i.texcoord3.z * t14.z);
        	float3 t30 = normalize(t29);
        	float3 t31 = _t2.Sample(sampler_t2, t6).xyw;
        	float2 t32 = 2 * float2(t31.x * t31.z, t31.y) - 1;
        	float t33 = _t5.Sample(sampler_t5, float2(i.texcoord1.w * t3, i.texcoord2.w)).w;
        	float t34 = _t5.Sample(sampler_t5, float2(i.texcoord1.w * t4, i.texcoord3.w)).w;
        	float t35 = _t5.Sample(sampler_t5, float2(i.texcoord3.w * t5, i.texcoord2.w)).w;
        	float t36 = _t6.Sample(sampler_t6, float2(i.texcoord1.w * t3, i.texcoord2.w)).w;
        	float t37 = _t6.Sample(sampler_t6, float2(i.texcoord1.w * t4, i.texcoord3.w)).w;
        	float t38 = _t6.Sample(sampler_t6, float2(i.texcoord3.w * t5, i.texcoord2.w)).w;
        	float3 t39 = lerp(i.texcoord1.xyz * t30.x + i.texcoord2.xyz * t30.y + i.texcoord3.xyz * t30.z, i.texcoord1.xyz * t22.x + i.texcoord2.xyz * t22.y + i.texcoord3.xyz * t22.z, t2);
        	float2 t40 = t32 + t39.xy;
        	float t41 = sqrt(1 - min(dot(t32, t32), 1)) * t39.z;
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t42 = lerp(t35 * t13.x + t13.y * t34 + t33 * t13.z, t38 * t13.x + t13.y * t37 + t36 * t13.z, t2);
        	float3 t43 = lerp(_t3.Sample(sampler_t3, t27).xyz * t14.x + t14.y * _t3.Sample(sampler_t3, t25).xyz + _t3.Sample(sampler_t3, t28).xyz * t14.z, _t4.Sample(sampler_t4, t20).xyz * t14.x + t14.y * _t4.Sample(sampler_t4, t19).xyz + _t4.Sample(sampler_t4, t17).xyz * t14.z, t2);
        	float3 t44 = normalize(float3(t40, t41));
        	float t1 = 1 / length(t0);
        	float3 t45 = t0 * t1;
        	float4 t46;
        	if (_uCB4_0.x == 1) {
        		float3 t47 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t48 = max(0.25 * t47.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t49 = t47.yz * _uCB4_5.yz;
        		t46 = _t9.Sample(sampler_t9, float3(t48, t49));
        	} else {
        		t46 = 1;
        	}
        	float t51 = dot(i.texcoord1.xyz, t44);
        	float t52 = dot(i.texcoord2.xyz, t44);
        	float t53 = dot(i.texcoord3.xyz, t44);
        	float t54 = saturate(dot(_uCB2_46, t46));
        	float3 t50 = normalize(float3(t51, t52, t53));
        	float t55 = -_pad_cb0[7].x * t42 + 1;
        	float3 t56 = reflect(-t45, t50);
        	float3 t57 = t54 * unity_ObjectToWorld[2].xyz;
        	float3 t58;
        	if (_uCB3_2.w > 0) {
        		float3 t59 = normalize(t56);
        		float t60 = min(t59.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t59.z : (_uCB3_1.z - i.texcoord3.w) / t59.z, min(t59.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t59.y : (_uCB3_1.y - i.texcoord2.w) / t59.y, t59.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t59.x : (_uCB3_1.x - i.texcoord1.w) / t59.x));
        		t58 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t59 * t60;
        	} else {
        		t58 = t56;
        	}
        	float t61 = 6 * ((-0.699999988 * t55 + 1.70000005) * t55);
        	float4 t63 = _t7.SampleLevel(sampler_t7, t58, t61);
        	float3 t64 = t63.xyz;
        	float t62 = pow(_uCB3_3.w * (t63.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t65 = t62 * t63.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t66 = normalize(t56);
        			float t67 = min(t66.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t66.z : (_uCB3_5.z - i.texcoord3.w) / t66.z, min(t66.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t66.y : (_uCB3_5.y - i.texcoord2.w) / t66.y, t66.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t66.x : (_uCB3_5.x - i.texcoord1.w) / t66.x));
        			t56 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t66 * t67;
        		}
        		float4 t68 = _t8.SampleLevel(sampler_t8, t56, t61);
        		float t69 = pow(_uCB3_7.w * (t68.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t65 = lerp(t68.xyz * t69, t62 * t64, _uCB3_1.w);
        	}
        	float t70 = dot(t50, t45);
        	float t71 = 1 - abs(t70);
        	float t72 = t71 * t71;
        	float t73 = t71 * (t72 * t72);
        	float t74 = t73 * (saturate(_pad_cb0[7].x * t42 + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t75 = saturate(dot(_uCB2_0.xyz, t50));
        	float t76 = 1 - t75;
        	float t77 = t76 * t76;
        	float t78 = max(t55 * t55, 0.00200000009);
        	float t79 = 1 / (t78 * t78 + 1);
        	float3 t80 = t0 * t1 + _uCB2_0.xyz;
        	float3 t81 = t80 * rsqrt(max(dot(t80, t80), 0.00100000005));
        	float t82 = saturate(dot(_uCB2_0.xyz, t81));
        	float t83 = t82 * t82;
        	float t84 = dot((float2)t83, (float2)t55) - 0.5;
        	float t85 = t75 * ((t84 * t73 + 1) * (t84 * (t76 * (t77 * t77)) + 1));
        	float t86 = 1 - t82;
        	float t87 = t86 * t86;
        	float t88 = 0.959999979 * (t86 * (t87 * t87)) + 0.0399999991;
        	float t89 = saturate(dot(t50, t81));
        	float t90 = (t89 * (t78 * t78) - t89) * t89 + 1;
        	float t91 = max(t75 * (3.14159274 * (0.5 / (t75 * lerp(t78, 1, abs(t70)) + abs(t70) * lerp(t78, 1, t75) + 0.00000999999975) * (0.318309873 * (t78 * t78) / (t90 * t90 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t43 * (t85 * t57) + t88 * (t57 * t91) + t65 * t79 * t74, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t2 = -(float)sign(i.texcoord3.z);
        	float t3 = (float)sign(i.texcoord2.z);
        	float t4 = (float)sign(i.texcoord1.z);
        	float t5 = saturate(i.texcoord2.z * _uCB0_8.w + _uCB0_9.x);
        	float2 t6 = i.texcoord * _uCB0_10.xy + _uCB0_10.zw;
        	float t7 = abs(i.texcoord1.z);
        	float t8 = abs(i.texcoord2.z);
        	float t9 = abs(i.texcoord3.z);
        	float t10 = dot(float3(t8, t7, t9), float3(t8, t7, t9)) + 0.00000999999975;
        	float t11 = t9;
        	float t12 = t8 + t7 + t11 + 0.00000999999975;
        	float3 t13 = abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)) / t12;
        	float3 t14 = float3(t7 * t7, t8 * t8, t11 * t11) / t10;
        	float t15 = i.texcoord4.x * _uCB0_8.z;
        	float t16 = i.texcoord4.y * _uCB0_8.z;
        	float2 t17 = float2(t2 * t15, t16);
        	float t18 = i.texcoord4.z * _uCB0_8.z;
        	float2 t19 = float2(t3 * t15, t18);
        	float2 t20 = float2(t4 * t18, t16);
        	float3 t21 = float3(i.texcoord1.z * t14.x + t14.y * ((2 * _t1.Sample(sampler_t1, t19).x * _t1.Sample(sampler_t1, t19).w - 1) * t3 + i.texcoord1.z) + ((2 * _t1.Sample(sampler_t1, t17).x * _t1.Sample(sampler_t1, t17).w - 1) * t2 + i.texcoord1.z) * t14.z, (2 * _t1.Sample(sampler_t1, t20).y - 1 + i.texcoord2.z) * t14.x + t14.y * i.texcoord2.z + (2 * _t1.Sample(sampler_t1, t17).y - 1 + i.texcoord2.z) * t14.z, ((2 * _t1.Sample(sampler_t1, t20).x * _t1.Sample(sampler_t1, t20).w - 1) * t4 + i.texcoord3.z) * t14.x + t14.y * (2 * _t1.Sample(sampler_t1, t19).y - 1 + i.texcoord3.z) + i.texcoord3.z * t14.z);
        	float3 t22 = normalize(t21);
        	float t23 = i.texcoord4.x * _uCB0_8.x;
        	float t24 = i.texcoord4.z * _uCB0_8.x;
        	float2 t25 = float2(t3 * t23, t24);
        	float t26 = i.texcoord4.y * _uCB0_8.x;
        	float2 t27 = float2(t4 * t24, t26);
        	float2 t28 = float2(t23 * t2, t26);
        	float3 t29 = float3(i.texcoord1.z * t14.x + t14.y * ((2 * _t0.Sample(sampler_t0, t25).x * _t0.Sample(sampler_t0, t25).w - 1) * _uCB0_8.y * t3 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t28).x * _t0.Sample(sampler_t0, t28).w - 1) * _uCB0_8.y * t2 + i.texcoord1.z) * t14.z, ((2 * _t0.Sample(sampler_t0, t27).y - 1) * _uCB0_8.y + i.texcoord2.z) * t14.x + t14.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t28).y - 1) * _uCB0_8.y + i.texcoord2.z) * t14.z, ((2 * _t0.Sample(sampler_t0, t27).x * _t0.Sample(sampler_t0, t27).w - 1) * _uCB0_8.y * t4 + i.texcoord3.z) * t14.x + t14.y * ((2 * _t0.Sample(sampler_t0, t25).y - 1) * _uCB0_8.y + i.texcoord3.z) + i.texcoord3.z * t14.z);
        	float3 t30 = normalize(t29);
        	float3 t31 = _t2.Sample(sampler_t2, t6).xyw;
        	float2 t32 = 2 * float2(t31.x * t31.z, t31.y) - 1;
        	float t33 = _t5.Sample(sampler_t5, float2(t2 * i.texcoord4.x, i.texcoord4.y)).w;
        	float t34 = _t5.Sample(sampler_t5, float2(t3 * i.texcoord4.x, i.texcoord4.z)).w;
        	float t35 = _t5.Sample(sampler_t5, float2(t4 * i.texcoord4.z, i.texcoord4.y)).w;
        	float t36 = _t6.Sample(sampler_t6, float2(t2 * i.texcoord4.x, i.texcoord4.y)).w;
        	float t37 = _t6.Sample(sampler_t6, float2(t3 * i.texcoord4.x, i.texcoord4.z)).w;
        	float t38 = _t6.Sample(sampler_t6, float2(t4 * i.texcoord4.z, i.texcoord4.y)).w;
        	float3 t39 = lerp(i.texcoord1 * t30.x + i.texcoord2 * t30.y + i.texcoord3 * t30.z, i.texcoord1 * t22.x + i.texcoord2 * t22.y + i.texcoord3 * t22.z, t5);
        	float2 t40 = t32 + t39.xy;
        	float t41 = sqrt(1 - min(dot(t32, t32), 1)) * t39.z;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float4 t42 = float4(t1 * t0, lerp(t35 * t13.x + t13.y * t34 + t33 * t13.z, t38 * t13.x + t13.y * t37 + t36 * t13.z, t5));
        	float3 t43 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float3 t44 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float3 t45 = lerp(_t3.Sample(sampler_t3, t27).xyz * t14.x + t14.y * _t3.Sample(sampler_t3, t25).xyz + _t3.Sample(sampler_t3, t28).xyz * t14.z, _t4.Sample(sampler_t4, t20).xyz * t14.x + t14.y * _t4.Sample(sampler_t4, t19).xyz + _t4.Sample(sampler_t4, t17).xyz * t14.z, t5);
        	float3 t46 = normalize(float3(t40, t41));
        	float4 t47;
        	if (_uCB3_0.x == 1) {
        		float3 t48 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t49 = max(0.25 * t48.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t47 = _t8.Sample(sampler_t8, float3(t49, t48.yz));
        	} else {
        		t47 = 1;
        	}
        	float t50 = dot(i.texcoord1, t46);
        	float t51 = dot(i.texcoord2, t46);
        	float t52 = dot(i.texcoord3, t46);
        	float3 t53 = normalize(float3(t50, t51, t52));
        	float t54 = dot(t53, t43);
        	float t55 = 1 - abs(t54);
        	float t56 = t55 * t55;
        	float t57 = saturate(dot(t53, t42.xyz));
        	float t58 = 1 - t57;
        	float t59 = t58 * t58;
        	float t60 = -_uCB0_11.x * t42.w + 1;
        	float t61 = max(t60 * t60, 0.00200000009);
        	float t62 = t61 * t61;
        	float3 t63 = t0 * t1 + t43;
        	float3 t64 = t63 * rsqrt(max(dot(t63, t63), 0.00100000005));
        	float t65 = saturate(dot(t42.xyz, t64));
        	float t66 = t65 * t65;
        	float t67 = dot((float2)t66, (float2)t60) - 0.5;
        	float t68 = t57 * ((t67 * (t55 * (t56 * t56)) + 1) * (t67 * (t58 * (t59 * t59)) + 1));
        	float t69 = 1 - t65;
        	float t70 = t69 * t69;
        	float t71 = 0.959999979 * (t69 * (t70 * t70)) + 0.0399999991;
        	float t72 = saturate(dot(t53, t64));
        	float t73 = (t72 * t62 - t72) * t72 + 1;
        	float t74 = max(t57 * (3.14159274 * (0.318309873 * t62 / (t73 * t73 + 0.000000100000001) * (0.5 / (t57 * lerp(t61, 1, abs(t54)) + abs(t54) * lerp(t61, 1, t57) + 0.00000999999975)))), 0);
        	float t75 = _t7.Sample(sampler_t7, dot(t44, t44)).x;
        	float t76 = saturate(dot(_pad_cb1[46], t47)) * t75;
        	float3 t77 = t76 * _uCB0_6.xyz;
        	return float4(0.959999979 * t45 * (t68 * t77) + t71 * (t77 * t74), 1);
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
        // 变体来源: CaravanIslandRocks.p0.50.Vertex + CaravanIslandRocks.p0.58.Fragment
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
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        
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
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float t0 = saturate(i.texcoord2.z * _pad_cb0[4].w + _pad_cb0[5].x);
        	float t1 = -(float)sign(i.texcoord3.z);
        	float t2 = (float)sign(i.texcoord2.z);
        	float t3 = (float)sign(i.texcoord1.z);
        	float2 t4 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t5 = abs(i.texcoord1.z);
        	float t6 = abs(i.texcoord2.z);
        	float t7 = abs(i.texcoord3.z);
        	float t8 = dot(float3(t6, t5, t7), float3(t6, t5, t7)) + 0.00000999999975;
        	float t9 = t7;
        	float t10 = t6 + t5 + t9 + 0.00000999999975;
        	float3 t11 = abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)) / t10;
        	float3 t12 = float3(t5 * t5, t6 * t6, t9 * t9) / t8;
        	float t13 = i.texcoord1.w * _pad_cb0[4].z;
        	float t14 = i.texcoord2.w * _pad_cb0[4].z;
        	float2 t15 = float2(t1 * t13, t14);
        	float t16 = i.texcoord1.w * _pad_cb0[4].x;
        	float t17 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t18 = float2(t1 * t16, t17);
        	float t19 = i.texcoord3.w * _pad_cb0[4].z;
        	float2 t20 = float2(t3 * t19, t14);
        	float2 t21 = float2(t13 * t2, t19);
        	float3 t22 = float3(i.texcoord1.z * t12.x + t12.y * ((2 * _t1.Sample(sampler_t1, t21).x * _t1.Sample(sampler_t1, t21).w - 1) * t2 + i.texcoord1.z) + ((2 * _t1.Sample(sampler_t1, t15).x * _t1.Sample(sampler_t1, t15).w - 1) * t1 + i.texcoord1.z) * t12.z, (2 * _t1.Sample(sampler_t1, t20).y - 1 + i.texcoord2.z) * t12.x + t12.y * i.texcoord2.z + (2 * _t1.Sample(sampler_t1, t15).y - 1 + i.texcoord2.z) * t12.z, ((2 * _t1.Sample(sampler_t1, t20).x * _t1.Sample(sampler_t1, t20).w - 1) * t3 + i.texcoord3.z) * t12.x + t12.y * (2 * _t1.Sample(sampler_t1, t21).y - 1 + i.texcoord3.z) + i.texcoord3.z * t12.z);
        	float3 t23 = normalize(t22);
        	float t24 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t25 = float2(t3 * t24, t17);
        	float2 t26 = float2(t16 * t2, t24);
        	float3 t27 = float3(i.texcoord1.z * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t26).x * _t0.Sample(sampler_t0, t26).w - 1) * _pad_cb0[4].y * t2 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t18).x * _t0.Sample(sampler_t0, t18).w - 1) * _pad_cb0[4].y * t1 + i.texcoord1.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t25).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t12.x + t12.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t18).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t25).x * _t0.Sample(sampler_t0, t25).w - 1) * _pad_cb0[4].y * t3 + i.texcoord3.z) * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t26).y - 1) * _pad_cb0[4].y + i.texcoord3.z) + i.texcoord3.z * t12.z);
        	float3 t28 = normalize(t27);
        	float3 t29 = _t2.Sample(sampler_t2, t4).xyw;
        	float2 t30 = 2 * float2(t29.x * t29.z, t29.y) - 1;
        	float t31 = _t5.Sample(sampler_t5, float2(i.texcoord1.w * t2, i.texcoord3.w)).w;
        	float t32 = _t5.Sample(sampler_t5, float2(i.texcoord3.w * t3, i.texcoord2.w)).w;
        	float t33 = _t5.Sample(sampler_t5, float2(t1 * i.texcoord1.w, i.texcoord2.w)).w;
        	float t34 = _t6.Sample(sampler_t6, float2(i.texcoord1.w * t2, i.texcoord3.w)).w;
        	float t35 = _t6.Sample(sampler_t6, float2(i.texcoord3.w * t3, i.texcoord2.w)).w;
        	float t36 = _t6.Sample(sampler_t6, float2(t1 * i.texcoord1.w, i.texcoord2.w)).w;
        	float3 t37 = lerp(i.texcoord1.xyz * t28.x + i.texcoord2.xyz * t28.y + i.texcoord3.xyz * t28.z, i.texcoord1.xyz * t23.x + i.texcoord2.xyz * t23.y + i.texcoord3.xyz * t23.z, t0);
        	float2 t38 = t30 + t37.xy;
        	float t39 = sqrt(1 - min(dot(t30, t30), 1)) * t37.z;
        	float3 t40 = normalize(float3(t38, t39));
        	float t41 = i.texcoord1.x * t40.x + i.texcoord1.y * t40.y + i.texcoord1.z * t40.z;
        	float t42 = i.texcoord2.x * t40.x + i.texcoord2.y * t40.y + i.texcoord2.z * t40.z;
        	float t43 = i.texcoord3.x * t40.x + i.texcoord3.y * t40.y + i.texcoord3.z * t40.z;
        	float3 t44 = normalize(float3(t41, t42, t43));
        	o.sv_target = float4(0.959999979 * lerp(_t3.Sample(sampler_t3, t25).xyz * t12.x + t12.y * _t3.Sample(sampler_t3, t26).xyz + _t3.Sample(sampler_t3, t18).xyz * t12.z, _t4.Sample(sampler_t4, t20).xyz * t12.x + _t4.Sample(sampler_t4, t21).xyz * t12.y + _t4.Sample(sampler_t4, t15).xyz * t12.z, t0), 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, lerp(t32 * t11.x + t11.y * t31 + t33 * t11.z, t35 * t11.x + t11.y * t34 + t36 * t11.z, t0) * _pad_cb0[7].x);
        	o.sv_target2 = float4(0.5 * t44 + 0.5, 1);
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
        // 变体来源: CaravanIslandRocks.p0.62.Vertex + CaravanIslandRocks.p0.70.Fragment
        float4 _pad_cb0[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        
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
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float t0 = saturate(i.texcoord2.z * _pad_cb0[4].w + _pad_cb0[5].x);
        	float t1 = -(float)sign(i.texcoord3.z);
        	float t2 = (float)sign(i.texcoord2.z);
        	float t3 = (float)sign(i.texcoord1.z);
        	float2 t4 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t5 = abs(i.texcoord1.z);
        	float t6 = abs(i.texcoord2.z);
        	float t7 = abs(i.texcoord3.z);
        	float t8 = dot(float3(t6, t5, t7), float3(t6, t5, t7)) + 0.00000999999975;
        	float t9 = t7;
        	float t10 = t6 + t5 + t9 + 0.00000999999975;
        	float3 t11 = abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)) / t10;
        	float3 t12 = float3(t5 * t5, t6 * t6, t9 * t9) / t8;
        	float t13 = i.texcoord1.w * _pad_cb0[4].z;
        	float t14 = i.texcoord2.w * _pad_cb0[4].z;
        	float2 t15 = float2(t1 * t13, t14);
        	float t16 = i.texcoord1.w * _pad_cb0[4].x;
        	float t17 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t18 = float2(t1 * t16, t17);
        	float t19 = i.texcoord3.w * _pad_cb0[4].z;
        	float2 t20 = float2(t3 * t19, t14);
        	float2 t21 = float2(t13 * t2, t19);
        	float3 t22 = float3(i.texcoord1.z * t12.x + t12.y * ((2 * _t1.Sample(sampler_t1, t21).x * _t1.Sample(sampler_t1, t21).w - 1) * t2 + i.texcoord1.z) + ((2 * _t1.Sample(sampler_t1, t15).x * _t1.Sample(sampler_t1, t15).w - 1) * t1 + i.texcoord1.z) * t12.z, (2 * _t1.Sample(sampler_t1, t20).y - 1 + i.texcoord2.z) * t12.x + t12.y * i.texcoord2.z + (2 * _t1.Sample(sampler_t1, t15).y - 1 + i.texcoord2.z) * t12.z, ((2 * _t1.Sample(sampler_t1, t20).x * _t1.Sample(sampler_t1, t20).w - 1) * t3 + i.texcoord3.z) * t12.x + t12.y * (2 * _t1.Sample(sampler_t1, t21).y - 1 + i.texcoord3.z) + i.texcoord3.z * t12.z);
        	float3 t23 = normalize(t22);
        	float t24 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t25 = float2(t3 * t24, t17);
        	float2 t26 = float2(t16 * t2, t24);
        	float3 t27 = float3(i.texcoord1.z * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t26).x * _t0.Sample(sampler_t0, t26).w - 1) * _pad_cb0[4].y * t2 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t18).x * _t0.Sample(sampler_t0, t18).w - 1) * _pad_cb0[4].y * t1 + i.texcoord1.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t25).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t12.x + t12.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t18).y - 1) * _pad_cb0[4].y + i.texcoord2.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t25).x * _t0.Sample(sampler_t0, t25).w - 1) * _pad_cb0[4].y * t3 + i.texcoord3.z) * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t26).y - 1) * _pad_cb0[4].y + i.texcoord3.z) + i.texcoord3.z * t12.z);
        	float3 t28 = normalize(t27);
        	float3 t29 = _t2.Sample(sampler_t2, t4).xyw;
        	float2 t30 = 2 * float2(t29.x * t29.z, t29.y) - 1;
        	float t31 = _t5.Sample(sampler_t5, float2(i.texcoord1.w * t2, i.texcoord3.w)).w;
        	float t32 = _t5.Sample(sampler_t5, float2(i.texcoord3.w * t3, i.texcoord2.w)).w;
        	float t33 = _t5.Sample(sampler_t5, float2(t1 * i.texcoord1.w, i.texcoord2.w)).w;
        	float t34 = _t6.Sample(sampler_t6, float2(i.texcoord1.w * t2, i.texcoord3.w)).w;
        	float t35 = _t6.Sample(sampler_t6, float2(i.texcoord3.w * t3, i.texcoord2.w)).w;
        	float t36 = _t6.Sample(sampler_t6, float2(t1 * i.texcoord1.w, i.texcoord2.w)).w;
        	float3 t37 = lerp(i.texcoord1.xyz * t28.x + i.texcoord2.xyz * t28.y + i.texcoord3.xyz * t28.z, i.texcoord1.xyz * t23.x + i.texcoord2.xyz * t23.y + i.texcoord3.xyz * t23.z, t0);
        	float2 t38 = t30 + t37.xy;
        	float t39 = sqrt(1 - min(dot(t30, t30), 1)) * t37.z;
        	float3 t40 = normalize(float3(t38, t39));
        	float t41 = i.texcoord1.x * t40.x + i.texcoord1.y * t40.y + i.texcoord1.z * t40.z;
        	float t42 = i.texcoord2.x * t40.x + i.texcoord2.y * t40.y + i.texcoord2.z * t40.z;
        	float t43 = i.texcoord3.x * t40.x + i.texcoord3.y * t40.y + i.texcoord3.z * t40.z;
        	float3 t44 = normalize(float3(t41, t42, t43));
        	o.sv_target = float4(0.959999979 * lerp(_t3.Sample(sampler_t3, t25).xyz * t12.x + t12.y * _t3.Sample(sampler_t3, t26).xyz + _t3.Sample(sampler_t3, t18).xyz * t12.z, _t4.Sample(sampler_t4, t20).xyz * t12.x + _t4.Sample(sampler_t4, t21).xyz * t12.y + _t4.Sample(sampler_t4, t15).xyz * t12.z, t0), 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, lerp(t32 * t11.x + t11.y * t31 + t33 * t11.z, t35 * t11.x + t11.y * t34 + t36 * t11.z, t0) * _pad_cb0[7].x);
        	o.sv_target2 = float4(0.5 * t44 + 0.5, 1);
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
