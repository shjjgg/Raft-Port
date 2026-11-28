// subshader 0 tags: [('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/MetalDetector"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRMaskGSmoothnessA ("Metallic(R) Mask(G) Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _Emission ("Emission", 2D) = "black" {}
    _Lights ("Lights", Color) = (0,0,1,0)
    _EmissionIntensity ("EmissionIntensity", Float) = 2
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
        // 变体来源: MetalDetector.p0.0.Vertex + MetalDetector.p0.16.Fragment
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
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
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
        	float2 t4 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float t5 = _pad_cb0[8].x < _t2.Sample(sampler_t2, t4).y ? 0.0 : 1.0;
        	float3 t6 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t7 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t8 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t9 = t5 * t6;
        	float2 t10 = _t2.Sample(sampler_t2, t4).xw;
        	float t2 = 1 / length(t1);
        	float3 t11 = t1 * t2;
        	float4 t12;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t13 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t14 = max(0.25 * t13.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t15 = t13.yz * _pad_cb4[5].yz;
        		t12 = _t6.Sample(sampler_t6, float3(t14, t15));
        	} else {
        		t12 = 1;
        	}
        	float t16 = dot(i.texcoord1.xyz, float3(t0, t7));
        	float t17 = dot(i.texcoord2.xyz, float3(t0, t7));
        	float t18 = dot(i.texcoord3.xyz, float3(t0, t7));
        	float t19 = saturate(dot(_pad_cb2[46], t12));
        	t0 = normalize(float3(t16, t17, t18)).xy;
        	t7 = normalize(float3(t16, t17, t18)).z;
        	float3 t20 = reflect(-t11, float3(t0, t7));
        	float3 t21 = t19 * _pad_cb0[2].xyz;
        	float t22 = 1 - t10.y;
        	float3 t23;
        	if (_pad_cb3[2].w > 0) {
        		float3 t24 = normalize(t20);
        		float t25 = min(t24.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t24.z : (_pad_cb3[1].z - i.texcoord3.w) / t24.z, min(t24.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t24.y : (_pad_cb3[1].y - i.texcoord2.w) / t24.y, t24.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t24.x : (_pad_cb3[1].x - i.texcoord1.w) / t24.x));
        		t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t24 * t25;
        	} else {
        		t23 = t20;
        	}
        	float t26 = 6 * ((-0.699999988 * t22 + 1.70000005) * t22);
        	float4 t28 = _t4.SampleLevel(sampler_t4, t23, t26);
        	float3 t29 = t28.xyz;
        	float t27 = pow(_pad_cb3[3].w * (t28.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t30 = t27 * t28.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t31 = normalize(t20);
        			float t32 = min(t31.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t31.z : (_pad_cb3[5].z - i.texcoord3.w) / t31.z, min(t31.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t31.y : (_pad_cb3[5].y - i.texcoord2.w) / t31.y, t31.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t31.x : (_pad_cb3[5].x - i.texcoord1.w) / t31.x));
        			t20 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t31 * t32;
        		}
        		float4 t33 = _t5.SampleLevel(sampler_t5, t20, t26);
        		float t34 = pow(_pad_cb3[7].w * (t33.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t30 = lerp(t33.xyz * t34, t27 * t29, _pad_cb3[1].w);
        	}
        	float t35 = dot(float3(t0, t7), t11);
        	float t36 = 1 - abs(t35);
        	float t37 = t36 * t36;
        	float t38 = t36 * (t37 * t37);
        	float t39 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t7)));
        	float t40 = 1 - t39;
        	float t41 = t40 * t40;
        	float t42 = max(t22 * t22, 0.00200000009);
        	float t43 = 1 / (t42 * t42 + 1);
        	float3 t44 = t10.x * (t8 - 0.0399999991) + 0.0399999991;
        	float3 t45 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t46 = t45 * rsqrt(max(dot(t45, t45), 0.00100000005));
        	float t47 = saturate(dot(float3(t0, t7), t46));
        	float t48 = (t47 * (t42 * t42) - t47) * t47 + 1;
        	float t49 = max(t39 * (3.14159274 * (0.5 / (t39 * lerp(t42, 1, abs(t35)) + abs(t35) * lerp(t42, 1, t39) + 0.00000999999975) * (0.318309873 * (t42 * t42) / (t48 * t48 + 0.000000100000001)))), 0) * (dot(t44, t44) != 0 ? 1.0 : 0);
        	float t50 = saturate(dot(_WorldSpaceLightPos0.xyz, t46));
        	float t51 = t50 * t50;
        	float t52 = dot((float2)t51, (float2)t22) - 0.5;
        	float t53 = t39 * ((t52 * t38 + 1) * (t52 * (t40 * (t41 * t41)) + 1));
        	float t54 = 1 - t50;
        	float t55 = t54 * t54;
        	float t56 = t54 * (t55 * t55);
        	float2 t57 = t10 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t58 = saturate(t57.y - t57.x + 1);
        	return float4(t57.x * t8 * (t53 * t21) + t21 * t49 * lerp(t44, 1, t56) + t30 * t43 * lerp(t44, t58, t38) + t9 * _pad_cb0[8].y, 1);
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
        // 变体来源: MetalDetector.p0.20.Vertex + MetalDetector.p0.37.Fragment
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
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float2 t4 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float t5 = _pad_cb0[8].x < _t2.Sample(sampler_t2, t4).y ? 0.0 : 1.0;
        	float3 t6 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t7 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t8 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t9 = t5 * t6;
        	float2 t10 = _t2.Sample(sampler_t2, t4).xw;
        	float t2 = 1 / length(t1);
        	float3 t11 = t1 * t2;
        	float4 t12;
        	if (_uCB4_0.x == 1) {
        		float3 t13 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t14 = max(0.25 * t13.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t15 = t13.yz * _uCB4_5.yz;
        		t12 = _t6.Sample(sampler_t6, float3(t14, t15));
        	} else {
        		t12 = 1;
        	}
        	float t16 = dot(i.texcoord1.xyz, float3(t0, t7));
        	float t17 = dot(i.texcoord2.xyz, float3(t0, t7));
        	float t18 = dot(i.texcoord3.xyz, float3(t0, t7));
        	float t19 = saturate(dot(_uCB2_46, t12));
        	t0 = normalize(float3(t16, t17, t18)).xy;
        	t7 = normalize(float3(t16, t17, t18)).z;
        	float3 t20 = reflect(-t11, float3(t0, t7));
        	float3 t21 = t19 * unity_ObjectToWorld[2].xyz;
        	float t22 = 1 - t10.y;
        	float3 t23;
        	if (_uCB3_2.w > 0) {
        		float3 t24 = normalize(t20);
        		float t25 = min(t24.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t24.z : (_uCB3_1.z - i.texcoord3.w) / t24.z, min(t24.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t24.y : (_uCB3_1.y - i.texcoord2.w) / t24.y, t24.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t24.x : (_uCB3_1.x - i.texcoord1.w) / t24.x));
        		t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t24 * t25;
        	} else {
        		t23 = t20;
        	}
        	float t26 = 6 * ((-0.699999988 * t22 + 1.70000005) * t22);
        	float4 t28 = _t4.SampleLevel(sampler_t4, t23, t26);
        	float3 t29 = t28.xyz;
        	float t27 = pow(_uCB3_3.w * (t28.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t30 = t27 * t28.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t31 = normalize(t20);
        			float t32 = min(t31.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t31.z : (_uCB3_5.z - i.texcoord3.w) / t31.z, min(t31.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t31.y : (_uCB3_5.y - i.texcoord2.w) / t31.y, t31.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t31.x : (_uCB3_5.x - i.texcoord1.w) / t31.x));
        			t20 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t31 * t32;
        		}
        		float4 t33 = _t5.SampleLevel(sampler_t5, t20, t26);
        		float t34 = pow(_uCB3_7.w * (t33.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t30 = lerp(t33.xyz * t34, t27 * t29, _uCB3_1.w);
        	}
        	float t35 = dot(float3(t0, t7), t11);
        	float t36 = 1 - abs(t35);
        	float t37 = t36 * t36;
        	float t38 = t36 * (t37 * t37);
        	float t39 = saturate(dot(_uCB2_0.xyz, float3(t0, t7)));
        	float t40 = 1 - t39;
        	float t41 = t40 * t40;
        	float t42 = max(t22 * t22, 0.00200000009);
        	float t43 = 1 / (t42 * t42 + 1);
        	float3 t44 = t10.x * (t8 - 0.0399999991) + 0.0399999991;
        	float3 t45 = t1 * t2 + _uCB2_0.xyz;
        	float3 t46 = t45 * rsqrt(max(dot(t45, t45), 0.00100000005));
        	float t47 = saturate(dot(float3(t0, t7), t46));
        	float t48 = (t47 * (t42 * t42) - t47) * t47 + 1;
        	float t49 = max(t39 * (3.14159274 * (0.5 / (t39 * lerp(t42, 1, abs(t35)) + abs(t35) * lerp(t42, 1, t39) + 0.00000999999975) * (0.318309873 * (t42 * t42) / (t48 * t48 + 0.000000100000001)))), 0) * (dot(t44, t44) != 0 ? 1.0 : 0);
        	float t50 = saturate(dot(_uCB2_0.xyz, t46));
        	float t51 = t50 * t50;
        	float t52 = dot((float2)t51, (float2)t22) - 0.5;
        	float t53 = t39 * ((t52 * t38 + 1) * (t52 * (t40 * (t41 * t41)) + 1));
        	float t54 = 1 - t50;
        	float t55 = t54 * t54;
        	float t56 = t54 * (t55 * t55);
        	float2 t57 = t10 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t58 = saturate(t57.y - t57.x + 1);
        	return float4(t57.x * t8 * (t53 * t21) + t21 * t49 * lerp(t44, 1, t56) + t30 * t43 * lerp(t44, t58, t38) + t9 * _pad_cb0[8].y, 1);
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
        	float2 t8 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).xw;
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
        // 变体来源: MetalDetector.p0.50.Vertex + MetalDetector.p0.58.Fragment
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
        
        	float2 t0 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float2 t1 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float t4 = sqrt(1 - min(dot(t3, t3), 1));
        	float t5 = i.texcoord1.x * t3.x + i.texcoord1.y * t3.y + i.texcoord1.z * t4;
        	float t6 = i.texcoord2.x * t3.x + i.texcoord2.y * t3.y + i.texcoord2.z * t4;
        	float t7 = i.texcoord3.x * t3.x + i.texcoord3.y * t3.y + i.texcoord3.z * t4;
        	float3 t8 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float2 t9 = _t2.Sample(sampler_t2, t0).xy;
        	float t10 = -0.959999979 * t9.x + 0.959999979;
        	float t11 = _pad_cb0[8].x < t9.y ? 0.0 : 1.0;
        	float3 t12 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t13 = normalize(float3(t5, t6, t7));
        	o.sv_target = float4(t10 * t8, 1);
        	o.sv_target1 = float4(t9.x * (t8 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t0).w);
        	o.sv_target2 = float4(0.5 * t13 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t11 * t12 * _pad_cb0[8].y), 1);
        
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
        // 变体来源: MetalDetector.p0.62.Vertex + MetalDetector.p0.70.Fragment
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
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float2 t1 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float t4 = sqrt(1 - min(dot(t3, t3), 1));
        	float t5 = i.texcoord1.x * t3.x + i.texcoord1.y * t3.y + i.texcoord1.z * t4;
        	float t6 = i.texcoord2.x * t3.x + i.texcoord2.y * t3.y + i.texcoord2.z * t4;
        	float t7 = i.texcoord3.x * t3.x + i.texcoord3.y * t3.y + i.texcoord3.z * t4;
        	float3 t8 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float2 t9 = _t2.Sample(sampler_t2, t0).xy;
        	float t10 = -0.959999979 * t9.x + 0.959999979;
        	float t11 = _pad_cb0[8].x < t9.y ? 0.0 : 1.0;
        	float3 t12 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float3 t13 = normalize(float3(t5, t6, t7));
        	o.sv_target = float4(t10 * t8, 1);
        	o.sv_target1 = float4(t9.x * (t8 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t0).w);
        	o.sv_target2 = float4(0.5 * t13 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t11 * t12 * _pad_cb0[8].y), 1);
        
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
