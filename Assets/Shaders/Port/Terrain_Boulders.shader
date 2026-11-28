// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/Terrain_Boulders"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainNormal ("MainNormal", 2D) = "bump" {}
    _RockDiffuse ("RockDiffuse", 2D) = "white" {}
    _ColorMultiply ("ColorMultiply", Float) = 1
    _RockNormal ("RockNormal", 2D) = "bump" {}
    _RockNormalStrength ("RockNormalStrength", Color) = (1,0,1,0)
    _RockMetallicRSmoothnessA ("RockMetallic(R) Smoothness(A)", 2D) = "white" {}
    _RockTile ("RockTile", Color) = (1,0.1,10,0)
    _EdgeMask ("EdgeMask", 2D) = "black" {}
    _EdgeColor ("EdgeColor", Float) = 0
    _EdgeStrength ("EdgeStrength", Color) = (1,0,1,0)
    _Smoothness_Multiplier ("Smoothness_Multiplier", Color) = (1,0,1,0)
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
        // 变体来源: Terrain_Boulders.p0.0.Vertex + Terrain_Boulders.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB4_7;
        float4 _uCB5_0;
        float4 _uCB5_1;
        float4 _uCB5_2;
        float4 _uCB5_3;
        float4 _uCB5_4;
        float4 _uCB5_5;
        float4 _uCB5_6;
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
        SamplerState sampler_t4;
        SamplerState sampler_t7;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t2 = length(float3(unity_SpecCube0_BoxMax.x, _pad_cb3[1].x, _pad_cb3[2].x)) * (i.texcoord * _pad_cb0[4].y);
        	float2 t3 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t4 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t5 = 2 * float2(t4.x * t4.z, t4.y) - 1;
        	float2 t6 = t5 * _pad_cb0[4].x;
        	float3 t7 = _t1.Sample(sampler_t1, t3).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float2 t9 = t5 * _pad_cb0[4].x + t8;
        	float t10 = sqrt(1 - min(dot(t6, t6), 1)) * sqrt(1 - min(dot(t8, t8), 1));
        	float t11 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).x;
        	float t12 = saturate(4 * t11) * _pad_cb0[9].x;
        	float3 t13 = _t3.Sample(sampler_t3, t2).xyz;
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t14 = _t4.Sample(sampler_t4, t2).xw;
        	float3 t15 = normalize(float3(t9, t10));
        	float3 t16 = t12 * (-t13 * _pad_cb0[6].xyz + _pad_cb0[7].xyz) + t13 * _pad_cb0[6].xyz;
        	float t1 = 1 / length(t0);
        	float3 t17 = t0 * t1;
        	float4 t18;
        	if (_uCB5_0.x == 1) {
        		float3 t19 = (_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord3.w + _uCB5_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB5_6.xyz;
        		float t20 = max(0.25 * t19.x * _uCB5_5.x + 0.75, 0.5 * _uCB5_0.z + 0.75);
        		float2 t21 = t19.yz * _uCB5_5.yz;
        		t18 = _t7.Sample(sampler_t7, float3(t20, t21));
        	} else {
        		t18 = 1;
        	}
        	float t22 = dot(i.texcoord1.xyz, t15);
        	float t23 = dot(i.texcoord2.xyz, t15);
        	float t24 = dot(i.texcoord3.xyz, t15);
        	float t25 = saturate(dot(_pad_cb2[46], t18));
        	t15 = normalize(float3(t22, t23, t24));
        	float3 t26 = reflect(-t17, t15);
        	float3 t27 = t25 * _pad_cb0[2].xyz;
        	float t28 = -t14.y * _pad_cb0[9].y + 1;
        	float3 t29;
        	if (_pad_cb4[2].w > 0) {
        		float3 t30 = normalize(t26);
        		float t31 = min(t30.z > 0 ? (unity_ProbeVolumeParams.z - i.texcoord3.w) / t30.z : (_pad_cb4[1].z - i.texcoord3.w) / t30.z, min(t30.y > 0 ? (unity_ProbeVolumeParams.y - i.texcoord2.w) / t30.y : (_pad_cb4[1].y - i.texcoord2.w) / t30.y, t30.x > 0 ? (unity_ProbeVolumeParams.x - i.texcoord1.w) / t30.x : (_pad_cb4[1].x - i.texcoord1.w) / t30.x));
        		t29 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb4[2].xyz + t30 * t31;
        	} else {
        		t29 = t26;
        	}
        	float t32 = 6 * ((-0.699999988 * t28 + 1.70000005) * t28);
        	float4 t34 = _t5.SampleLevel(sampler_t5, t29, t32);
        	float3 t35 = t34.xyz;
        	float t33 = pow(_pad_cb4[3].w * (t34.w - 1) + 1, _pad_cb4[3].y) * _pad_cb4[3].x;
        	float3 t36 = t33 * t34.xyz;
        	if (_pad_cb4[1].w < 0.999989986) {
        		if (_pad_cb4[6].w > 0) {
        			float3 t37 = normalize(t26);
        			float t38 = min(t37.z > 0 ? (_pad_cb4[4].z - i.texcoord3.w) / t37.z : (_pad_cb4[5].z - i.texcoord3.w) / t37.z, min(t37.y > 0 ? (_pad_cb4[4].y - i.texcoord2.w) / t37.y : (_pad_cb4[5].y - i.texcoord2.w) / t37.y, t37.x > 0 ? (_pad_cb4[4].x - i.texcoord1.w) / t37.x : (_pad_cb4[5].x - i.texcoord1.w) / t37.x));
        			t26 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb4[6].xyz + t37 * t38;
        		}
        		float4 t39 = _t6.SampleLevel(sampler_t6, t26, t32);
        		float t40 = pow(_uCB4_7.w * (t39.w - 1) + 1, _uCB4_7.y) * _uCB4_7.x;
        		t36 = lerp(t39.xyz * t40, t33 * t35, _pad_cb4[1].w);
        	}
        	float t41 = dot(t15, t17);
        	float t42 = 1 - abs(t41);
        	float t43 = t42 * t42;
        	float t44 = t42 * (t43 * t43);
        	float t45 = saturate(dot(_WorldSpaceLightPos0.xyz, t15));
        	float t46 = 1 - t45;
        	float t47 = t46 * t46;
        	float t48 = max(t28 * t28, 0.00200000009);
        	float t49 = 1 / (t48 * t48 + 1);
        	float3 t50 = t14.x * (t16 - 0.0399999991) + 0.0399999991;
        	float3 t51 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float3 t52 = t51 * rsqrt(max(dot(t51, t51), 0.00100000005));
        	float t53 = saturate(dot(t15, t52));
        	float t54 = (t53 * (t48 * t48) - t53) * t53 + 1;
        	float t55 = max(t45 * (3.14159274 * (0.5 / (t45 * lerp(t48, 1, abs(t41)) + abs(t41) * lerp(t48, 1, t45) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t54 * t54 + 0.000000100000001)))), 0) * (dot(t50, t50) != 0 ? 1.0 : 0);
        	float t56 = saturate(dot(_WorldSpaceLightPos0.xyz, t52));
        	float t57 = t56 * t56;
        	float t58 = dot((float2)t57, (float2)t28) - 0.5;
        	float t59 = t45 * ((t58 * t44 + 1) * (t58 * (t46 * (t47 * t47)) + 1));
        	float t60 = 1 - t56;
        	float t61 = t60 * t60;
        	float t62 = t60 * (t61 * t61);
        	float2 t63 = t14 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t64 = saturate(t63.y * _pad_cb0[9].y - t63.x + 1);
        	return float4(t63.x * t16 * (t59 * t27) + t27 * t55 * lerp(t50, 1, t62) + t36 * t49 * lerp(t50, t64, t44), 1);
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
        // 变体来源: Terrain_Boulders.p0.20.Vertex + Terrain_Boulders.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb4[64];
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
        float4 _uCB6_2[64];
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
        SamplerState sampler_t4;
        SamplerState sampler_t7;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t2 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	int t3 = (i.sv_instanceid + asint(_uCB5_0.x)) * 8;
        	float2 t4 = length(float3(_uCB6_0[t3].x, _uCB6_1[t3].x, _uCB6_2[t3].x)) * (i.texcoord * _pad_cb0[4].y);
        	float3 t5 = _t0.Sample(sampler_t0, t4).xyw;
        	float2 t6 = 2 * float2(t5.x * t5.z, t5.y) - 1;
        	float2 t7 = t6 * _pad_cb0[4].x;
        	float3 t8 = _t1.Sample(sampler_t1, t2).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float2 t10 = t6 * _pad_cb0[4].x + t9;
        	float t11 = sqrt(1 - min(dot(t7, t7), 1)) * sqrt(1 - min(dot(t9, t9), 1));
        	float t12 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).x;
        	float t13 = saturate(4 * t12) * _pad_cb0[9].x;
        	float3 t14 = _t3.Sample(sampler_t3, t4).xyz;
        	float2 t15 = _t4.Sample(sampler_t4, t4).xw;
        	float3 t16 = normalize(float3(t10, t11));
        	float3 t17 = t13 * (-t14 * _pad_cb0[6].xyz + _pad_cb0[7].xyz) + t14 * _pad_cb0[6].xyz;
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t1 = 1 / length(t0);
        	float3 t18 = t0 * t1;
        	float4 t19;
        	if (_uCB4_0.x == 1) {
        		float3 t20 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t21 = max(0.25 * t20.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t22 = t20.yz * _uCB4_5.yz;
        		t19 = _t7.Sample(sampler_t7, float3(t21, t22));
        	} else {
        		t19 = 1;
        	}
        	float t23 = dot(i.texcoord1.xyz, t16);
        	float t24 = dot(i.texcoord2.xyz, t16);
        	float t25 = dot(i.texcoord3.xyz, t16);
        	float t26 = saturate(dot(_uCB2_46, t19));
        	t16 = normalize(float3(t23, t24, t25));
        	float3 t27 = reflect(-t18, t16);
        	float3 t28 = t26 * unity_ObjectToWorld[2].xyz;
        	float t29 = -t15.y * _pad_cb0[9].y + 1;
        	float3 t30;
        	if (_uCB3_2.w > 0) {
        		float3 t31 = normalize(t27);
        		float t32 = min(t31.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t31.z : (_uCB3_1.z - i.texcoord3.w) / t31.z, min(t31.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t31.y : (_uCB3_1.y - i.texcoord2.w) / t31.y, t31.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t31.x : (_uCB3_1.x - i.texcoord1.w) / t31.x));
        		t30 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t31 * t32;
        	} else {
        		t30 = t27;
        	}
        	float t33 = 6 * ((-0.699999988 * t29 + 1.70000005) * t29);
        	float4 t35 = _t5.SampleLevel(sampler_t5, t30, t33);
        	float3 t36 = t35.xyz;
        	float t34 = pow(_uCB3_3.w * (t35.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t37 = t34 * t35.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t38 = normalize(t27);
        			float t39 = min(t38.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t38.z : (_uCB3_5.z - i.texcoord3.w) / t38.z, min(t38.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t38.y : (_uCB3_5.y - i.texcoord2.w) / t38.y, t38.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t38.x : (_uCB3_5.x - i.texcoord1.w) / t38.x));
        			t27 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t38 * t39;
        		}
        		float4 t40 = _t6.SampleLevel(sampler_t6, t27, t33);
        		float t41 = pow(_uCB3_7.w * (t40.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t37 = lerp(t40.xyz * t41, t34 * t36, _uCB3_1.w);
        	}
        	float t42 = dot(t16, t18);
        	float t43 = 1 - abs(t42);
        	float t44 = t43 * t43;
        	float t45 = t43 * (t44 * t44);
        	float t46 = saturate(dot(_uCB2_0.xyz, t16));
        	float t47 = 1 - t46;
        	float t48 = t47 * t47;
        	float t49 = max(t29 * t29, 0.00200000009);
        	float t50 = 1 / (t49 * t49 + 1);
        	float3 t51 = t15.x * (t17 - 0.0399999991) + 0.0399999991;
        	float3 t52 = t0 * t1 + _uCB2_0.xyz;
        	float3 t53 = t52 * rsqrt(max(dot(t52, t52), 0.00100000005));
        	float t54 = saturate(dot(t16, t53));
        	float t55 = (t54 * (t49 * t49) - t54) * t54 + 1;
        	float t56 = max(t46 * (3.14159274 * (0.5 / (t46 * lerp(t49, 1, abs(t42)) + abs(t42) * lerp(t49, 1, t46) + 0.00000999999975) * (0.318309873 * (t49 * t49) / (t55 * t55 + 0.000000100000001)))), 0) * (dot(t51, t51) != 0 ? 1.0 : 0);
        	float t57 = saturate(dot(_uCB2_0.xyz, t53));
        	float t58 = t57 * t57;
        	float t59 = dot((float2)t58, (float2)t29) - 0.5;
        	float t60 = t46 * ((t59 * t45 + 1) * (t59 * (t47 * (t48 * t48)) + 1));
        	float t61 = 1 - t57;
        	float t62 = t61 * t61;
        	float t63 = t61 * (t62 * t62);
        	float2 t64 = t15 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t65 = saturate(t64.y * _pad_cb0[9].y - t64.x + 1);
        	return float4(t64.x * t17 * (t60 * t28) + t28 * t56 * lerp(t51, 1, t63) + t37 * t50 * lerp(t51, t65, t45), 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t2 = length(float3(unity_ObjectToWorld[0].x, unity_ObjectToWorld[1].x, unity_ObjectToWorld[2].x)) * (i.texcoord * _pad_cb0[8].y);
        	float2 t3 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float3 t4 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t5 = 2 * float2(t4.x * t4.z, t4.y) - 1;
        	float2 t6 = t5 * _pad_cb0[8].x;
        	float3 t7 = _t1.Sample(sampler_t1, t3).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float2 t9 = t5 * _pad_cb0[8].x + t8;
        	float t10 = sqrt(1 - min(dot(t6, t6), 1)) * sqrt(1 - min(dot(t8, t8), 1));
        	float t11 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[12].xy + _pad_cb0[12].zw).x;
        	float t12 = saturate(4 * t11) * _pad_cb0[13].x;
        	float3 t13 = _t3.Sample(sampler_t3, t2).xyz;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t14 = t0 * t1;
        	float3 t15 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float2 t16 = _t4.Sample(sampler_t4, t2).xw;
        	float3 t17 = normalize(float3(t9, t10));
        	float3 t18 = t12 * (-t13 * _pad_cb0[10].xyz + _pad_cb0[11].xyz) + t13 * _pad_cb0[10].xyz;
        	float3 t19 = _pad_cb0[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord4.z + _pad_cb0[7].xyz;
        	float4 t20;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t21 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord4.z + _pad_cb4[4].xyz : i.texcoord4) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t22 = max(0.25 * t21.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t20 = _t6.Sample(sampler_t6, float3(t22, t21.yz));
        	} else {
        		t20 = 1;
        	}
        	float t23 = dot(i.texcoord1, t17);
        	float t24 = dot(i.texcoord2, t17);
        	float t25 = dot(i.texcoord3, t17);
        	float3 t26 = normalize(float3(t23, t24, t25));
        	float t27 = dot(t26, t15);
        	float t28 = 1 - abs(t27);
        	float t29 = t28 * t28;
        	float t30 = saturate(dot(t26, t14));
        	float t31 = 1 - t30;
        	float t32 = t31 * t31;
        	float3 t33 = t16.x * (t18 - 0.0399999991) + 0.0399999991;
        	float t34 = -t16.y * _pad_cb0[13].y + 1;
        	float t35 = max(t34 * t34, 0.00200000009);
        	float t36 = t35 * t35;
        	float3 t37 = t0 * t1 + t15;
        	float3 t38 = t37 * rsqrt(max(dot(t37, t37), 0.00100000005));
        	float t39 = saturate(dot(t26, t38));
        	float t40 = (t39 * t36 - t39) * t39 + 1;
        	float t41 = (dot(t33, t33) != 0 ? 1.0 : 0) * max(t30 * (3.14159274 * (0.318309873 * t36 / (t40 * t40 + 0.000000100000001) * (0.5 / (t30 * lerp(t35, 1, abs(t27)) + abs(t27) * lerp(t35, 1, t30) + 0.00000999999975)))), 0);
        	float t42 = saturate(dot(t14, t38));
        	float t43 = t42 * t42;
        	float t44 = dot((float2)t43, (float2)t34) - 0.5;
        	float t45 = t30 * ((t44 * (t28 * (t29 * t29)) + 1) * (t44 * (t31 * (t32 * t32)) + 1));
        	float t46 = 1 - t42;
        	float t47 = t46 * t46;
        	float t48 = t46 * (t47 * t47);
        	float t49 = _t5.Sample(sampler_t5, dot(t19, t19)).x;
        	float t50 = saturate(dot(_pad_cb2[46], t20)) * t49;
        	float3 t51 = t50 * _pad_cb0[2].xyz;
        	return float4((-0.959999979 * t16.x + 0.959999979) * t18 * (t45 * t51) + t51 * t41 * lerp(t33, 1, t48), 1);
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
        // 变体来源: Terrain_Boulders.p0.50.Vertex + Terrain_Boulders.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB1_0;
        float4 _uCB1_1;
        float4 _uCB1_2;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = length(float3(_uCB1_0.x, _uCB1_1.x, _uCB1_2.x)) * (i.texcoord * _pad_cb0[4].y);
        	float2 t1 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t0).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float2 t4 = t3 * _pad_cb0[4].x;
        	float3 t5 = _t1.Sample(sampler_t1, t1).xyw;
        	float2 t6 = 2 * float2(t5.x * t5.z, t5.y) - 1;
        	float2 t7 = t3 * _pad_cb0[4].x + t6;
        	float t8 = sqrt(1 - min(dot(t6, t6), 1)) * sqrt(1 - min(dot(t4, t4), 1));
        	float3 t9 = normalize(float3(t7, t8));
        	float t10 = i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t9.z;
        	float t11 = i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t9.z;
        	float t12 = i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t9.z;
        	float t13 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).x;
        	float t14 = saturate(4 * t13) * _pad_cb0[9].x;
        	float3 t15 = _t3.Sample(sampler_t3, t0).xyz;
        	float3 t16 = t14 * (-t15 * _pad_cb0[6].xyz + _pad_cb0[7].xyz) + t15 * _pad_cb0[6].xyz;
        	float2 t17 = _t4.Sample(sampler_t4, t0).xw;
        	float t18 = -0.959999979 * t17.x + 0.959999979;
        	float3 t19 = normalize(float3(t10, t11, t12));
        	o.sv_target = float4(t18 * t16, 1);
        	o.sv_target1 = float4(t17.x * (t16 - 0.0399999991) + 0.0399999991, t17.y * _pad_cb0[9].y);
        	o.sv_target2 = float4(0.5 * t19 + 0.5, 1);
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
        // 变体来源: Terrain_Boulders.p0.62.Vertex + Terrain_Boulders.p0.70.Fragment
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
        Texture2D _t4;
        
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
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	int t1 = (i.sv_instanceid + asint(_pad_cb1[0].x)) * 8;
        	float2 t2 = length(float3(_pad_cb2[t1].x, _pad_cb2[t1 + 1].x, _pad_cb2[t1 + 2].x)) * (i.texcoord * _pad_cb0[4].y);
        	float3 t3 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t4 = 2 * float2(t3.x * t3.z, t3.y) - 1;
        	float2 t5 = t4 * _pad_cb0[4].x;
        	float3 t6 = _t1.Sample(sampler_t1, t0).xyw;
        	float2 t7 = 2 * float2(t6.x * t6.z, t6.y) - 1;
        	float2 t8 = t4 * _pad_cb0[4].x + t7;
        	float t9 = sqrt(1 - min(dot(t7, t7), 1)) * sqrt(1 - min(dot(t5, t5), 1));
        	float3 t10 = normalize(float3(t8, t9));
        	float t11 = i.texcoord1.x * t10.x + i.texcoord1.y * t10.y + i.texcoord1.z * t10.z;
        	float t12 = i.texcoord2.x * t10.x + i.texcoord2.y * t10.y + i.texcoord2.z * t10.z;
        	float t13 = i.texcoord3.x * t10.x + i.texcoord3.y * t10.y + i.texcoord3.z * t10.z;
        	float t14 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw).x;
        	float t15 = saturate(4 * t14) * _pad_cb0[9].x;
        	float3 t16 = _t3.Sample(sampler_t3, t2).xyz;
        	float3 t17 = t15 * (-t16 * _pad_cb0[6].xyz + _pad_cb0[7].xyz) + t16 * _pad_cb0[6].xyz;
        	float2 t18 = _t4.Sample(sampler_t4, t2).xw;
        	float t19 = -0.959999979 * t18.x + 0.959999979;
        	float3 t20 = normalize(float3(t11, t12, t13));
        	o.sv_target = float4(t19 * t17, 1);
        	o.sv_target1 = float4(t18.x * (t17 - 0.0399999991) + 0.0399999991, t18.y * _pad_cb0[9].y);
        	o.sv_target2 = float4(0.5 * t20 + 0.5, 1);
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
