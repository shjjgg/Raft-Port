// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/NormalOverlay"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _Color ("Color", Float) = 1
    _Normal ("Normal", 2D) = "bump" {}
    _MetallicRSmoothnessA ("Metallic(R) Smoothness(A)", 2D) = "black" {}
    _NormalBase ("Normal Base", 2D) = "bump" {}
    _Tiling ("Tiling", Float) = 1
    _RotateTilingTexture ("Rotate Tiling Texture?", Float) = 0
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
        // 变体来源: NormalOverlay.p0.0.Vertex + NormalOverlay.p0.16.Fragment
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
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t2;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[7].xy + _pad_cb0[7].zw;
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
        	float2 t4 = i.texcoord * _pad_cb0[5].y;
        	float2 t5 = t4 - 0.5;
        	float2 t6 = lerp(float2(dot(t5, float2(0.0000000000000000612323426, 1)), dot(t5, float2(-1, 0.0000000000000000612323426))) + 0.5, t4, _pad_cb0[5].x);
        	float3 t7 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float3 t9 = _t1.Sample(sampler_t1, t6).xyw;
        	float2 t10 = 2 * float2(t9.x * t9.z, t9.y) - 1;
        	float2 t11 = t8 + t10;
        	float t12 = sqrt(1 - min(dot(t8, t8), 1)) * sqrt(1 - min(dot(t10, t10), 1));
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t13 = _t3.Sample(sampler_t3, t6).xw;
        	float3 t14 = normalize(float3(t11, t12));
        	float3 t0 = _t2.Sample(sampler_t2, t6).xyz;
        	float3 t15 = t0 * _pad_cb0[6].xyz;
        	float t2 = 1 / length(t1);
        	float3 t16 = t1 * t2;
        	float4 t17;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t18 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t19 = max(0.25 * t18.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t20 = t18.yz * _pad_cb4[5].yz;
        		t17 = _t6.Sample(sampler_t6, float3(t19, t20));
        	} else {
        		t17 = 1;
        	}
        	float t21 = dot(i.texcoord1.xyz, t14);
        	float t22 = dot(i.texcoord2.xyz, t14);
        	float t23 = dot(i.texcoord3.xyz, t14);
        	float t24 = saturate(dot(_pad_cb2[46], t17));
        	t14 = normalize(float3(t21, t22, t23));
        	float3 t25 = reflect(-t16, t14);
        	float3 t26 = t24 * _pad_cb0[2].xyz;
        	float t27 = 1 - t13.y;
        	float3 t28;
        	if (_pad_cb3[2].w > 0) {
        		float3 t29 = normalize(t25);
        		float t30 = min(t29.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t29.z : (_pad_cb3[1].z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t29.y : (_pad_cb3[1].y - i.texcoord2.w) / t29.y, t29.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t29.x : (_pad_cb3[1].x - i.texcoord1.w) / t29.x));
        		t28 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t29 * t30;
        	} else {
        		t28 = t25;
        	}
        	float t31 = 6 * ((-0.699999988 * t27 + 1.70000005) * t27);
        	float4 t33 = _t4.SampleLevel(sampler_t4, t28, t31);
        	float3 t34 = t33.xyz;
        	float t32 = pow(_pad_cb3[3].w * (t33.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t35 = t32 * t33.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t36 = normalize(t25);
        			float t37 = min(t36.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t36.z : (_pad_cb3[5].z - i.texcoord3.w) / t36.z, min(t36.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t36.y : (_pad_cb3[5].y - i.texcoord2.w) / t36.y, t36.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t36.x : (_pad_cb3[5].x - i.texcoord1.w) / t36.x));
        			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t36 * t37;
        		}
        		float4 t38 = _t5.SampleLevel(sampler_t5, t25, t31);
        		float t39 = pow(_pad_cb3[7].w * (t38.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t35 = lerp(t38.xyz * t39, t32 * t34, _pad_cb3[1].w);
        	}
        	float t40 = dot(t14, t16);
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = t41 * (t42 * t42);
        	float t44 = saturate(dot(_WorldSpaceLightPos0.xyz, t14));
        	float t45 = 1 - t44;
        	float t46 = t45 * t45;
        	float3 t47 = t13.x * (t0 * _pad_cb0[6].xyz - 0.0399999991) + 0.0399999991;
        	float t48 = max(t27 * t27, 0.00200000009);
        	float t49 = 1 / (t48 * t48 + 1);
        	float3 t50 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
        	float t52 = saturate(dot(t14, t51));
        	float t53 = (t52 * (t48 * t48) - t52) * t52 + 1;
        	float t54 = max(t44 * (3.14159274 * (0.5 / (t44 * lerp(t48, 1, abs(t40)) + abs(t40) * lerp(t48, 1, t44) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t53 * t53 + 0.000000100000001)))), 0) * (dot(t47, t47) != 0 ? 1.0 : 0);
        	float t55 = saturate(dot(_WorldSpaceLightPos0.xyz, t51));
        	float t56 = t55 * t55;
        	float t57 = dot((float2)t56, (float2)t27) - 0.5;
        	float t58 = t44 * ((t57 * t43 + 1) * (t57 * (t45 * (t46 * t46)) + 1));
        	float t59 = 1 - t55;
        	float t60 = t59 * t59;
        	float t61 = t59 * (t60 * t60);
        	float2 t62 = t13 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t63 = saturate(t62.y - t62.x + 1);
        	return float4(t62.x * t15 * (t58 * t26) + t26 * t54 * lerp(t47, 1, t61) + t35 * t49 * lerp(t47, t63, t43), 1);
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
        // 变体来源: NormalOverlay.p0.20.Vertex + NormalOverlay.p0.37.Fragment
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
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t2;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t4 = i.texcoord * _pad_cb0[5].y;
        	float2 t5 = t4 - 0.5;
        	float2 t6 = lerp(float2(dot(t5, float2(0.0000000000000000612323426, 1)), dot(t5, float2(-1, 0.0000000000000000612323426))) + 0.5, t4, _pad_cb0[5].x);
        	float3 t7 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float3 t9 = _t1.Sample(sampler_t1, t6).xyw;
        	float2 t10 = 2 * float2(t9.x * t9.z, t9.y) - 1;
        	float2 t11 = t8 + t10;
        	float t12 = sqrt(1 - min(dot(t8, t8), 1)) * sqrt(1 - min(dot(t10, t10), 1));
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t13 = _t3.Sample(sampler_t3, t6).xw;
        	float3 t14 = normalize(float3(t11, t12));
        	float3 t0 = _t2.Sample(sampler_t2, t6).xyz;
        	float3 t15 = t0 * _pad_cb0[6].xyz;
        	float t2 = 1 / length(t1);
        	float3 t16 = t1 * t2;
        	float4 t17;
        	if (_uCB4_0.x == 1) {
        		float3 t18 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t19 = max(0.25 * t18.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t20 = t18.yz * _uCB4_5.yz;
        		t17 = _t6.Sample(sampler_t6, float3(t19, t20));
        	} else {
        		t17 = 1;
        	}
        	float t21 = dot(i.texcoord1.xyz, t14);
        	float t22 = dot(i.texcoord2.xyz, t14);
        	float t23 = dot(i.texcoord3.xyz, t14);
        	float t24 = saturate(dot(_uCB2_46, t17));
        	t14 = normalize(float3(t21, t22, t23));
        	float3 t25 = reflect(-t16, t14);
        	float3 t26 = t24 * unity_ObjectToWorld[2].xyz;
        	float t27 = 1 - t13.y;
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
        	float t40 = dot(t14, t16);
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = t41 * (t42 * t42);
        	float t44 = saturate(dot(_uCB2_0.xyz, t14));
        	float t45 = 1 - t44;
        	float t46 = t45 * t45;
        	float3 t47 = t13.x * (t0 * _pad_cb0[6].xyz - 0.0399999991) + 0.0399999991;
        	float t48 = max(t27 * t27, 0.00200000009);
        	float t49 = 1 / (t48 * t48 + 1);
        	float3 t50 = t1 * t2 + _uCB2_0.xyz;
        	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
        	float t52 = saturate(dot(t14, t51));
        	float t53 = (t52 * (t48 * t48) - t52) * t52 + 1;
        	float t54 = max(t44 * (3.14159274 * (0.5 / (t44 * lerp(t48, 1, abs(t40)) + abs(t40) * lerp(t48, 1, t44) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t53 * t53 + 0.000000100000001)))), 0) * (dot(t47, t47) != 0 ? 1.0 : 0);
        	float t55 = saturate(dot(_uCB2_0.xyz, t51));
        	float t56 = t55 * t55;
        	float t57 = dot((float2)t56, (float2)t27) - 0.5;
        	float t58 = t44 * ((t57 * t43 + 1) * (t57 * (t45 * (t46 * t46)) + 1));
        	float t59 = 1 - t55;
        	float t60 = t59 * t59;
        	float t61 = t59 * (t60 * t60);
        	float2 t62 = t13 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t63 = saturate(t62.y - t62.x + 1);
        	return float4(t62.x * t15 * (t58 * t26) + t26 * t54 * lerp(t47, 1, t61) + t35 * t49 * lerp(t47, t63, t43), 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float2 t4 = i.texcoord * _pad_cb0[9].y;
        	float2 t5 = t4 - 0.5;
        	float2 t6 = lerp(float2(dot(t5, float2(0.0000000000000000612323426, 1)), dot(t5, float2(-1, 0.0000000000000000612323426))) + 0.5, t4, _pad_cb0[9].x);
        	float3 t7 = _t0.Sample(sampler_t0, t3).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float3 t9 = _t1.Sample(sampler_t1, t6).xyw;
        	float2 t10 = 2 * float2(t9.x * t9.z, t9.y) - 1;
        	float2 t11 = t8 + t10;
        	float t12 = sqrt(1 - min(dot(t8, t8), 1)) * sqrt(1 - min(dot(t10, t10), 1));
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t13 = t0 * t1;
        	float3 t14 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float2 t15 = _t3.Sample(sampler_t3, t6).xw;
        	float3 t16 = normalize(float3(t11, t12));
        	float3 t2 = _t2.Sample(sampler_t2, t6).xyz;
        	float3 t17 = t2 * _pad_cb0[10].xyz;
        	float3 t18 = _pad_cb0[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord4.z + _pad_cb0[7].xyz;
        	float4 t19;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t20 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord4.z + _pad_cb3[4].xyz : i.texcoord4) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t21 = max(0.25 * t20.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t19 = _t5.Sample(sampler_t5, float3(t21, t20.yz));
        	} else {
        		t19 = 1;
        	}
        	float3 t22 = t15.x * (t2 * _pad_cb0[10].xyz - 0.0399999991) + 0.0399999991;
        	float t23 = dot(i.texcoord1, t16);
        	float t24 = dot(i.texcoord2, t16);
        	float t25 = dot(i.texcoord3, t16);
        	float3 t26 = normalize(float3(t23, t24, t25));
        	float t27 = dot(t26, t14);
        	float t28 = 1 - abs(t27);
        	float t29 = t28 * t28;
        	float t30 = saturate(dot(t26, t13));
        	float t31 = 1 - t30;
        	float t32 = t31 * t31;
        	float t33 = max((1 - t15.y) * (1 - t15.y), 0.00200000009);
        	float3 t34 = t0 * t1 + t14;
        	float3 t35 = t34 * rsqrt(max(dot(t34, t34), 0.00100000005));
        	float t36 = saturate(dot(t26, t35));
        	float t37 = (t36 * (t33 * t33) - t36) * t36 + 1;
        	float t38 = (dot(t22, t22) != 0 ? 1.0 : 0) * max(t30 * (3.14159274 * (0.318309873 * (t33 * t33) / (t37 * t37 + 0.000000100000001) * (0.5 / (t30 * lerp(t33, 1, abs(t27)) + abs(t27) * lerp(t33, 1, t30) + 0.00000999999975)))), 0);
        	float t39 = saturate(dot(t13, t35));
        	float t40 = t39 * t39;
        	float t41 = dot((float2)t40, (float2)(1 - t15.y)) - 0.5;
        	float t42 = t30 * ((t41 * (t28 * (t29 * t29)) + 1) * (t41 * (t31 * (t32 * t32)) + 1));
        	float t43 = 1 - t39;
        	float t44 = t43 * t43;
        	float t45 = t43 * (t44 * t44);
        	float t46 = _t4.Sample(sampler_t4, dot(t18, t18)).x;
        	float t47 = saturate(dot(_pad_cb2[46], t19)) * t46;
        	float3 t48 = t47 * _pad_cb0[2].xyz;
        	return float4((-0.959999979 * t15.x + 0.959999979) * t17 * (t42 * t48) + t48 * t38 * lerp(t22, 1, t45), 1);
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
        // 变体来源: NormalOverlay.p0.50.Vertex + NormalOverlay.p0.58.Fragment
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t1 = i.texcoord * _pad_cb0[5].y;
        	float2 t2 = t1 - 0.5;
        	float2 t3 = lerp(float2(dot(t2, float2(0.0000000000000000612323426, 1)), dot(t2, float2(-1, 0.0000000000000000612323426))) + 0.5, t1, _pad_cb0[5].x);
        	float3 t4 = _t2.Sample(sampler_t2, t3).xyz * _pad_cb0[6].xyz;
        	float3 t5 = _t0.Sample(sampler_t0, t0).xyw;
        	float2 t6 = 2 * float2(t5.x * t5.z, t5.y) - 1;
        	float3 t7 = _t1.Sample(sampler_t1, t3).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float2 t9 = t6 + t8;
        	float t10 = sqrt(1 - min(dot(t8, t8), 1)) * sqrt(1 - min(dot(t6, t6), 1));
        	float3 t11 = normalize(float3(t9, t10));
        	float t12 = i.texcoord1.x * t11.x + i.texcoord1.y * t11.y + i.texcoord1.z * t11.z;
        	float t13 = i.texcoord2.x * t11.x + i.texcoord2.y * t11.y + i.texcoord2.z * t11.z;
        	float t14 = i.texcoord3.x * t11.x + i.texcoord3.y * t11.y + i.texcoord3.z * t11.z;
        	float t15 = _t3.Sample(sampler_t3, t3).x;
        	float t16 = -0.959999979 * t15 + 0.959999979;
        	float3 t17 = normalize(float3(t12, t13, t14));
        	o.sv_target = float4(t16 * t4, 1);
        	o.sv_target1 = float4(t15 * (t4 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t3).w);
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
        // 变体来源: NormalOverlay.p0.62.Vertex + NormalOverlay.p0.70.Fragment
        float4 _pad_cb0[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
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
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t1 = i.texcoord * _pad_cb0[5].y;
        	float2 t2 = t1 - 0.5;
        	float2 t3 = lerp(float2(dot(t2, float2(0.0000000000000000612323426, 1)), dot(t2, float2(-1, 0.0000000000000000612323426))) + 0.5, t1, _pad_cb0[5].x);
        	float3 t4 = _t2.Sample(sampler_t2, t3).xyz * _pad_cb0[6].xyz;
        	float3 t5 = _t0.Sample(sampler_t0, t0).xyw;
        	float2 t6 = 2 * float2(t5.x * t5.z, t5.y) - 1;
        	float3 t7 = _t1.Sample(sampler_t1, t3).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float2 t9 = t6 + t8;
        	float t10 = sqrt(1 - min(dot(t8, t8), 1)) * sqrt(1 - min(dot(t6, t6), 1));
        	float3 t11 = normalize(float3(t9, t10));
        	float t12 = i.texcoord1.x * t11.x + i.texcoord1.y * t11.y + i.texcoord1.z * t11.z;
        	float t13 = i.texcoord2.x * t11.x + i.texcoord2.y * t11.y + i.texcoord2.z * t11.z;
        	float t14 = i.texcoord3.x * t11.x + i.texcoord3.y * t11.y + i.texcoord3.z * t11.z;
        	float t15 = _t3.Sample(sampler_t3, t3).x;
        	float t16 = -0.959999979 * t15 + 0.959999979;
        	float3 t17 = normalize(float3(t12, t13, t14));
        	o.sv_target = float4(t16 * t4, 1);
        	o.sv_target1 = float4(t15 * (t4 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t3).w);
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
