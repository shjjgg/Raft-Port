// subshader 0 tags: [('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/IglooExtGlass"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Albedo ("Albedo", 2D) = "white" {}
    _Emission ("Emission", 2D) = "black" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _EmissionIntensity ("Emission Intensity", Float) = 1
    _GradientIntensity ("Gradient Intensity", Float) = 1
    _Bias ("Bias", Float) = 0
    _Scale ("Scale", Float) = 1
    _Power ("Power", Float) = 5
    _Emission_Min_Clamp ("Emission_Min_Clamp", Color) = (0,0,1,0)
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
        // 变体来源: IglooExtGlass.p0.0.Vertex + IglooExtGlass.p0.16.Fragment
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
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
        	float2 t7 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t8 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t7).x * _t0.Sample(sampler_t0, t7).w, _t0.Sample(sampler_t0, t7).y) - 1;
        	float t9 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t10 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float2 t11 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
        	float t2 = 1 / length(t1);
        	float t5 = t1.x * t2;
        	float t4 = t1.y * t2;
        	float t3 = t1.z * t2;
        	float t6 = 1 - saturate(_pad_cb0[6].y * pow(1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3), _pad_cb0[6].z) + _pad_cb0[6].x);
        	float t12 = clamp(-0.333333343 * (_pad_cb0[2].x + _pad_cb0[2].y + _pad_cb0[2].z) + 1, _pad_cb0[8].z, 1);
        	float3 t13 = (-i.color.y * _pad_cb0[8].y + 1) * (t6 * t8 * _pad_cb0[8].x);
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
        	float t22 = 1 - t11.y;
        	float3 t23 = reflect(-float3(t5, t4, t3), float3(t0, t9));
        	float3 t24 = t21 * _pad_cb0[2].xyz;
        	float3 t25;
        	if (_pad_cb3[2].w > 0) {
        		float3 t26 = normalize(t23);
        		float t27 = min(t26.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t26.z : (_pad_cb3[1].z - i.texcoord3.w) / t26.z, min(t26.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t26.y : (_pad_cb3[1].y - i.texcoord2.w) / t26.y, t26.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t26.x : (_pad_cb3[1].x - i.texcoord1.w) / t26.x));
        		t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t26 * t27;
        	} else {
        		t25 = t23;
        	}
        	float t28 = 6 * ((-0.699999988 * t22 + 1.70000005) * t22);
        	float4 t30 = _t4.SampleLevel(sampler_t4, t25, t28);
        	float3 t31 = t30.xyz;
        	float t29 = pow(_pad_cb3[3].w * (t30.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t32 = t29 * t30.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t33 = normalize(t23);
        			float t34 = min(t33.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t33.z : (_pad_cb3[5].z - i.texcoord3.w) / t33.z, min(t33.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t33.y : (_pad_cb3[5].y - i.texcoord2.w) / t33.y, t33.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t33.x : (_pad_cb3[5].x - i.texcoord1.w) / t33.x));
        			t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t33 * t34;
        		}
        		float4 t35 = _t5.SampleLevel(sampler_t5, t23, t28);
        		float t36 = pow(_pad_cb3[7].w * (t35.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t32 = lerp(t35.xyz * t36, t29 * t31, _pad_cb3[1].w);
        	}
        	float t37 = t0.x * t5 + t0.y * t4 + t9 * t3;
        	float t38 = 1 - abs(t37);
        	float t39 = t38 * t38;
        	float t40 = t38 * (t39 * t39);
        	float t41 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t9)));
        	float t42 = 1 - t41;
        	float t43 = t42 * t42;
        	float t44 = max(t22 * t22, 0.00200000009);
        	float t45 = 1 / (t44 * t44 + 1);
        	float3 t46 = t11.x * (t10 - 0.0399999991) + 0.0399999991;
        	float3 t47 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t48 = t47 * rsqrt(max(dot(t47, t47), 0.00100000005));
        	float t49 = saturate(dot(float3(t0, t9), t48));
        	float t50 = (t49 * (t44 * t44) - t49) * t49 + 1;
        	float t51 = max(t41 * (3.14159274 * (0.5 / (t41 * lerp(t44, 1, abs(t37)) + abs(t37) * lerp(t44, 1, t41) + 0.00000999999975) * (0.318309873 * (t44 * t44) / (t50 * t50 + 0.000000100000001)))), 0) * (dot(t46, t46) != 0 ? 1.0 : 0);
        	float t52 = saturate(dot(_WorldSpaceLightPos0.xyz, t48));
        	float t53 = t52 * t52;
        	float t54 = dot((float2)t53, (float2)t22) - 0.5;
        	float t55 = t41 * ((t54 * t40 + 1) * (t54 * (t42 * (t43 * t43)) + 1));
        	float t56 = 1 - t52;
        	float t57 = t56 * t56;
        	float t58 = t56 * (t57 * t57);
        	float2 t59 = t11 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t60 = saturate(t59.y - t59.x + 1);
        	return float4(t59.x * t10 * (t55 * t24) + t24 * t51 * lerp(t46, 1, t58) + t32 * t45 * lerp(t46, t60, t40) + t13 * t12, 1);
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
        // 变体来源: IglooExtGlass.p0.20.Vertex + IglooExtGlass.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_13;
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
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t7 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t8 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t7).x * _t0.Sample(sampler_t0, t7).w, _t0.Sample(sampler_t0, t7).y) - 1;
        	float t9 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t10 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float2 t11 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
        	float t2 = 1 / length(t1);
        	float t5 = t1.x * t2;
        	float t4 = t1.y * t2;
        	float t3 = t1.z * t2;
        	float t6 = 1 - saturate(_pad_cb0[6].y * pow(1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3), _pad_cb0[6].z) + _pad_cb0[6].x);
        	float t12 = clamp(-0.333333343 * (unity_ObjectToWorld[2].x + unity_ObjectToWorld[2].y + unity_ObjectToWorld[2].z) + 1, _pad_cb0[8].z, 1);
        	float3 t13 = (-i.color.y * _pad_cb0[8].y + 1) * (t6 * t8 * _pad_cb0[8].x);
        	float4 t14;
        	if (_uCB4_0.x == 1) {
        		float3 t15 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t16 = max(0.25 * t15.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t17 = t15.yz * _uCB4_5.yz;
        		t14 = _t6.Sample(sampler_t6, float3(t16, t17));
        	} else {
        		t14 = 1;
        	}
        	float t18 = dot(i.texcoord1.xyz, float3(t0, t9));
        	float t19 = dot(i.texcoord2.xyz, float3(t0, t9));
        	float t20 = dot(i.texcoord3.xyz, float3(t0, t9));
        	float t21 = saturate(dot(_uCB2_46, t14));
        	t0 = normalize(float3(t18, t19, t20)).xy;
        	t9 = normalize(float3(t18, t19, t20)).z;
        	float t22 = 1 - t11.y;
        	float3 t23 = reflect(-float3(t5, t4, t3), float3(t0, t9));
        	float3 t24 = t21 * unity_ObjectToWorld[2].xyz;
        	float3 t25;
        	if (_uCB3_2.w > 0) {
        		float3 t26 = normalize(t23);
        		float t27 = min(t26.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t26.z : (_uCB3_1.z - i.texcoord3.w) / t26.z, min(t26.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t26.y : (_uCB3_1.y - i.texcoord2.w) / t26.y, t26.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t26.x : (_uCB3_1.x - i.texcoord1.w) / t26.x));
        		t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t26 * t27;
        	} else {
        		t25 = t23;
        	}
        	float t28 = 6 * ((-0.699999988 * t22 + 1.70000005) * t22);
        	float4 t30 = _t4.SampleLevel(sampler_t4, t25, t28);
        	float3 t31 = t30.xyz;
        	float t29 = pow(_uCB3_3.w * (t30.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t32 = t29 * t30.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t33 = normalize(t23);
        			float t34 = min(t33.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t33.z : (_uCB3_5.z - i.texcoord3.w) / t33.z, min(t33.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t33.y : (_uCB3_5.y - i.texcoord2.w) / t33.y, t33.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t33.x : (_uCB3_5.x - i.texcoord1.w) / t33.x));
        			t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t33 * t34;
        		}
        		float4 t35 = _t5.SampleLevel(sampler_t5, t23, t28);
        		float t36 = pow(_uCB3_7.w * (t35.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t32 = lerp(t35.xyz * t36, t29 * t31, _uCB3_1.w);
        	}
        	float t37 = t0.x * t5 + t0.y * t4 + t9 * t3;
        	float t38 = 1 - abs(t37);
        	float t39 = t38 * t38;
        	float t40 = t38 * (t39 * t39);
        	float t41 = saturate(dot(_uCB2_0.xyz, float3(t0, t9)));
        	float t42 = 1 - t41;
        	float t43 = t42 * t42;
        	float t44 = max(t22 * t22, 0.00200000009);
        	float t45 = 1 / (t44 * t44 + 1);
        	float3 t46 = t11.x * (t10 - 0.0399999991) + 0.0399999991;
        	float3 t47 = t1 * t2 + _uCB2_0.xyz;
        	float3 t48 = t47 * rsqrt(max(dot(t47, t47), 0.00100000005));
        	float t49 = saturate(dot(float3(t0, t9), t48));
        	float t50 = (t49 * (t44 * t44) - t49) * t49 + 1;
        	float t51 = max(t41 * (3.14159274 * (0.5 / (t41 * lerp(t44, 1, abs(t37)) + abs(t37) * lerp(t44, 1, t41) + 0.00000999999975) * (0.318309873 * (t44 * t44) / (t50 * t50 + 0.000000100000001)))), 0) * (dot(t46, t46) != 0 ? 1.0 : 0);
        	float t52 = saturate(dot(_uCB2_0.xyz, t48));
        	float t53 = t52 * t52;
        	float t54 = dot((float2)t53, (float2)t22) - 0.5;
        	float t55 = t41 * ((t54 * t40 + 1) * (t54 * (t42 * (t43 * t43)) + 1));
        	float t56 = 1 - t52;
        	float t57 = t56 * t56;
        	float t58 = t56 * (t57 * t57);
        	float2 t59 = t11 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t60 = saturate(t59.y - t59.x + 1);
        	return float4(t59.x * t10 * (t55 * t24) + t24 * t51 * lerp(t46, 1, t58) + t32 * t45 * lerp(t46, t60, t40) + t13 * t12, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_8.xy + _uCB0_8.zw;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t4 = t0 * t1;
        	float3 t5 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t6 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t7 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_9.xy + _uCB0_9.zw).xyz;
        	float2 t8 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_13.xy + _uCB0_13.zw).xw;
        	float3 t9 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t10;
        	if (_uCB3_0.x == 1) {
        		float3 t11 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t12 = max(0.25 * t11.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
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
        	float t38 = saturate(dot(_pad_cb1[46], t10)) * t37;
        	float3 t39 = t38 * _uCB0_6.xyz;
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
        // 变体来源: IglooExtGlass.p0.50.Vertex + IglooExtGlass.p0.58.Fragment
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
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
        
        	float t0 = clamp(-0.333333343 * (_pad_cb0[2].x + _pad_cb0[2].y + _pad_cb0[2].z) + 1, _pad_cb0[8].z, 1);
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t2 = 1 - saturate(_pad_cb0[6].y * pow(1 - (i.texcoord1.z * normalize(t1).x + i.texcoord2.z * normalize(t1).y + i.texcoord3.z * normalize(t1).z), _pad_cb0[6].z) + _pad_cb0[6].x);
        	float2 t3 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float2 t4 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t5 = _t0.Sample(sampler_t0, t4).xyw;
        	float2 t6 = 2 * float2(t5.x * t5.z, t5.y) - 1;
        	float t7 = sqrt(1 - min(dot(t6, t6), 1));
        	float t8 = i.texcoord1.x * t6.x + i.texcoord1.y * t6.y + i.texcoord1.z * t7;
        	float t9 = i.texcoord2.x * t6.x + i.texcoord2.y * t6.y + i.texcoord2.z * t7;
        	float t10 = i.texcoord3.x * t6.x + i.texcoord3.y * t6.y + i.texcoord3.z * t7;
        	float3 t11 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t12 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	float t13 = _t3.Sample(sampler_t3, t3).x;
        	float t14 = -0.959999979 * t13 + 0.959999979;
        	float3 t15 = normalize(float3(t8, t9, t10));
        	o.sv_target = float4(t14 * t11, 1);
        	o.sv_target1 = float4(t13 * (t11 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t3).w);
        	o.sv_target2 = float4(0.5 * t15 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t0 * ((-i.color.y * _pad_cb0[8].y + 1) * (t2 * t12 * _pad_cb0[8].x))), 1);
        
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
        // 变体来源: IglooExtGlass.p0.62.Vertex + IglooExtGlass.p0.68.Fragment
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
        Texture2D _t3;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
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
        	float4 color : COLOR;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float t0 = clamp(-0.333333343 * (_pad_cb0[2].x + _pad_cb0[2].y + _pad_cb0[2].z) + 1, _pad_cb0[8].z, 1);
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t2 = 1 - saturate(_pad_cb0[6].y * pow(1 - (i.texcoord1.z * normalize(t1).x + i.texcoord2.z * normalize(t1).y + i.texcoord3.z * normalize(t1).z), _pad_cb0[6].z) + _pad_cb0[6].x);
        	float2 t3 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float2 t4 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t5 = _t0.Sample(sampler_t0, t4).xyw;
        	float2 t6 = 2 * float2(t5.x * t5.z, t5.y) - 1;
        	float t7 = sqrt(1 - min(dot(t6, t6), 1));
        	float t8 = i.texcoord1.x * t6.x + i.texcoord1.y * t6.y + i.texcoord1.z * t7;
        	float t9 = i.texcoord2.x * t6.x + i.texcoord2.y * t6.y + i.texcoord2.z * t7;
        	float t10 = i.texcoord3.x * t6.x + i.texcoord3.y * t6.y + i.texcoord3.z * t7;
        	float3 t11 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t12 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	float t13 = _t3.Sample(sampler_t3, t3).x;
        	float t14 = -0.959999979 * t13 + 0.959999979;
        	float3 t15 = normalize(float3(t8, t9, t10));
        	o.sv_target = float4(t14 * t11, 1);
        	o.sv_target1 = float4(t13 * (t11 - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t3).w);
        	o.sv_target2 = float4(0.5 * t15 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t0 * ((-i.color.y * _pad_cb0[8].y + 1) * (t2 * t12 * _pad_cb0[8].x))), 1);
        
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
