// subshader 0 tags: [('DisableBatching', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/GlobalVertexAnimation"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _Color0 ("Color 0", Float) = 1
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _ShimmerColor ("ShimmerColor", Float) = 0
    _Shimmer ("Shimmer", Color) = (1,0,1,0)
    _WindSpeed ("WindSpeed", Color) = (0,0,1,0)
    _Waves ("Waves", Color) = (4.77488,0,10,0)
    _YMultiplier ("Y Multiplier", Color) = (0.5,0,1,0)
    _XMultiplier ("X Multiplier", Color) = (0.5,0,1,0)
    _ZMultiplier ("Z Multiplier", Color) = (0.5,0,1,0)
    _UVSwitch ("UVSwitch", Float) = 0
    _Global_Waves ("Global_Waves", Color) = (1,0,1,0)
    _GlobalWindspeed ("Global Windspeed", Color) = (0,0,3,0)
    _GlobalXMultiplier ("Global X Multiplier", Color) = (0.5,0,1,0)
    _GlobalYMultiplier ("Global Y Multiplier", Color) = (0.5,0,1,0)
    _GlobalZMultiplier ("Global Z Multiplier", Color) = (0.5,0,1,0)
    _Emission ("Emission", 2D) = "black" {}
    _EmissionMultiply ("EmissionMultiply", Float) = 1
    _ObjectScaleTimeAddition ("ObjectScaleTimeAddition", Color) = (0,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="Geometry+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: GlobalVertexAnimation.p0.0.Vertex + GlobalVertexAnimation.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB4_0;
        float4 _uCB5_1;
        float _ObjectScaleTimeAddition;
        float _GlobalXMultiplier;
        float _GlobalYMultiplier;
        float _GlobalZMultiplier;
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	row_major float4x4 unity_MatrixV : packoffset(c9);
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        TextureCube _t4;
        TextureCube _t5;
        Texture3D _t6;
        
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4 unity_ProbeVolumeParams;
        float4 _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = 785 * (length(float3(_pad_cb2[0].x, _pad_cb2[1].x, _pad_cb2[2].x)) * _pad_cb0[4].x) + _Time.y;
        	float t2 = 2 * sin(6.28318548 * ((t1 * _uCB4_0.w + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[5].x)) * _uCB4_0.z)) - 1;
        	float t3 = i.tangent.w * _pad_cb2[9].w;
        	float t4 = _pad_cb2[3].y * i.position.w;
        	float t5 = sin(6.28318548 * ((_pad_cb2[0].y * i.position.x + i.position.y * _pad_cb2[1].y + _pad_cb2[2].y * i.position.z + t4 + t1 * _uCB4_0.y) * _uCB4_0.x));
        	float t6 = 2 * t5 - 1;
        	float3 t7 = float3(dot(float2(t6 * _pad_cb0[4].y, t2 * _pad_cb0[5].y), i.color.yx), dot(float2(t6 * _pad_cb0[4].z, t2 * _pad_cb0[5].z), i.color.yx), dot(float2(t5 * (t6 * _pad_cb0[4].w), t2 * _pad_cb0[5].w), i.color.yx));
        	float3 t8 = t7 + i.position.xyz;
        	float4 t9 = _pad_cb2[0] * t8.x + t8.y * _pad_cb2[1];
        	float3 t10 = _pad_cb2[2].xyz * t8.z + t9.xyz;
        	float4 t11 = float4(t10, _pad_cb2[2].w * t8.z + t9.w) + _pad_cb2[3];
        	float3 t12 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t11.x + t11.y * _pad_cb3[18] + _pad_cb3[19] * t11.z + _pad_cb3[20] * t11.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[14].xy + _pad_cb0[14].zw;
        	o.texcoord4 = -(_pad_cb3[9].z * t11.x + t11.y * _pad_cb3[10].z + _pad_cb3[11].z * t11.z + _pad_cb3[12].z * t11.w);
        	o.texcoord1 = float4(normalize(t0.xzy).x, t3 * (normalize(t12).x * normalize(t0.xzy).y - normalize(t12).y * normalize(t0.xzy).z), normalize(t12).z, _pad_cb2[3].x * i.position.w + t10.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t3 * (normalize(t12).y * normalize(t0.xzy).x - normalize(t12).z * normalize(t0.xzy).y), normalize(t12).x, t4 + t10.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t3 * (normalize(t12).z * normalize(t0.xzy).z - normalize(t12).x * normalize(t0.xzy).x), normalize(t12).y, _pad_cb2[3].z * i.position.w + t10.z);
        	o.color = i.color;
        	o.texcoord7 = 0;
        	o.texcoord8 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t9 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float t10 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float2 t11 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t12 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t11).x * _t0.Sample(sampler_t0, t11).w, _t0.Sample(sampler_t0, t11).y) - 1;
        	float t13 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t1 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	float3 t14 = t1 * _pad_cb0[8].xyz;
        	float2 t15 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[12].xy + _pad_cb0[12].zw).xw;
        	float t3 = 1 / length(t2);
        	float t6 = t2.x * t3;
        	float t5 = t2.y * t3;
        	float t4 = t2.z * t3;
        	float t7 = 1 - (i.texcoord1.z * t6 + i.texcoord2.z * t5 + i.texcoord3.z * t4);
        	float t8 = t7 * (t7 * t7);
        	float3 t16 = t8 * (t9 * (t10 * _pad_cb0[9].xyz)) * i.color.z * _uCB5_1.x + t12 * _pad_cb0[11].x;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[13].x);
        	float4 t17;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t18 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t19 = max(0.25 * t18.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t20 = t18.yz * _pad_cb4[5].yz;
        		t17 = _t6.Sample(sampler_t6, float3(t19, t20));
        	} else {
        		t17 = 1;
        	}
        	float t21 = dot(i.texcoord1.xyz, float3(t0, t13));
        	float t22 = dot(i.texcoord2.xyz, float3(t0, t13));
        	float t23 = dot(i.texcoord3.xyz, float3(t0, t13));
        	float t24 = saturate(dot(_pad_cb2[46], t17));
        	t0 = normalize(float3(t21, t22, t23)).xy;
        	t13 = normalize(float3(t21, t22, t23)).z;
        	float3 t25 = reflect(-float3(t6, t5, t4), float3(t0, t13));
        	float3 t26 = t24 * _pad_cb0[2].xyz;
        	float t27 = 1 - t15.y;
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
        	float t40 = t0.x * t6 + t0.y * t5 + t13 * t4;
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = t41 * (t42 * t42);
        	float t44 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t13)));
        	float t45 = 1 - t44;
        	float t46 = t45 * t45;
        	float3 t47 = t15.x * (t1 * _pad_cb0[8].xyz - 0.0399999991) + 0.0399999991;
        	float t48 = max(t27 * t27, 0.00200000009);
        	float t49 = 1 / (t48 * t48 + 1);
        	float3 t50 = t2 * t3 + _WorldSpaceLightPos0.xyz;
        	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
        	float t52 = saturate(dot(float3(t0, t13), t51));
        	float t53 = (t52 * (t48 * t48) - t52) * t52 + 1;
        	float t54 = max(t44 * (3.14159274 * (0.5 / (t44 * lerp(t48, 1, abs(t40)) + abs(t40) * lerp(t48, 1, t44) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t53 * t53 + 0.000000100000001)))), 0) * (dot(t47, t47) != 0 ? 1.0 : 0);
        	float t55 = saturate(dot(_WorldSpaceLightPos0.xyz, t51));
        	float t56 = t55 * (2 * t55) * t27 - 0.5;
        	float t57 = t44 * ((t56 * t43 + 1) * (t56 * (t45 * (t46 * t46)) + 1));
        	float t58 = 1 - t55;
        	float t59 = t58 * t58;
        	float t60 = t58 * (t59 * t59);
        	float2 t61 = t15 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t62 = saturate(1 - t61.x + t61.y);
        	return float4(t61.x * t14 * (t57 * t26) + t26 * t54 * lerp(t47, 1, t60) + t35 * t49 * lerp(t47, t62, t43) + t16, 1);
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
        // 变体来源: GlobalVertexAnimation.p0.20.Vertex + GlobalVertexAnimation.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_13;
        float4 _uCB0_16;
        float4 _uCB0_17;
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
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        float4 _uCB5_0;
        float4 _uCB6_1[64];
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        };
        
        cbuffer GlobalVertexAnimation : register(b4)
        {
        	float _Global_Waves : packoffset(c0);
        	float _GlobalWindspeed : packoffset(c0.y);
        	float _Waves : packoffset(c0.z);
        	float _WindSpeed : packoffset(c0.w);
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	nointerpolation uint sv_instanceid : SV_InstanceID;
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
        	float texcoord5 : TEXCOORD5;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4 _Waves;
        float4 _Global_Waves;
        float4 _GlobalWindspeed;
        float _GlobalWindspeed;
        float _Global_Waves;
        float _Waves;
        float4x4 unity_ObjectToWorld;
        float4 _Time;
        float _GlobalWindspeed;
        float _Global_Waves;
        float _Waves;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float t9 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float t10 = saturate(-0.125 * (i.texcoord4 - _pad_cb0[5].y - 6) + 1);
        	float2 t11 = i.texcoord * _uCB0_6.xy + _uCB0_6.zw;
        	float3 t12 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_10.xy + _uCB0_10.zw).xyz;
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t11).x * _t0.Sample(sampler_t0, t11).w, _t0.Sample(sampler_t0, t11).y) - 1;
        	float t13 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t1 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_7.xy + _uCB0_7.zw).xyz;
        	float3 t14 = t1 * _uCB0_8.xyz;
        	float2 t15 = _t3.Sample(sampler_t3, i.texcoord * _uCB0_12.xy + _uCB0_12.zw).xw;
        	float3 t2 = _pad_cb0[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t3 = 1 / length(t2);
        	float t6 = t2.x * t3;
        	float t5 = t2.y * t3;
        	float t4 = t2.z * t3;
        	float t7 = 1 - (i.texcoord1.z * t6 + i.texcoord2.z * t5 + i.texcoord3.z * t4);
        	float t8 = t7 * (t7 * t7);
        	float3 t16 = t8 * (t9 * (t10 * _uCB0_9.xyz)) * i.color.z * _uCB6_1[(i.sv_instanceid + asint(_uCB5_0.x)) * 2].x + t12 * _uCB0_11.x;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_7.xy + _uCB0_7.zw).w - _uCB0_13.x);
        	float4 t17;
        	if (_Global_Waves == 1) {
        		float3 t18 = (_GlobalWindspeed == 1 ? _pad_cb3[1].xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t19 = max(0.25 * t18.x * _uCB4_5.x + 0.75, 0.5 * _Waves + 0.75);
        		float2 t20 = t18.yz * _uCB4_5.yz;
        		t17 = _t6.Sample(sampler_t6, float3(t19, t20));
        	} else {
        		t17 = 1;
        	}
        	float t21 = dot(i.texcoord1.xyz, float3(t0, t13));
        	float t22 = dot(i.texcoord2.xyz, float3(t0, t13));
        	float t23 = dot(i.texcoord3.xyz, float3(t0, t13));
        	float t24 = saturate(dot(_uCB2_46, t17));
        	t0 = normalize(float3(t21, t22, t23)).xy;
        	t13 = normalize(float3(t21, t22, t23)).z;
        	float3 t25 = reflect(-float3(t6, t5, t4), float3(t0, t13));
        	float3 t26 = t24 * _uCB0_2.xyz;
        	float t27 = 1 - t15.y;
        	float3 t28;
        	if (_pad_cb2[2].w > 0) {
        		float3 t29 = normalize(t25);
        		float t30 = min(t29.z > 0 ? (_pad_cb2[0].z - i.texcoord3.w) / t29.z : (_pad_cb2[1].z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_pad_cb2[0].y - i.texcoord2.w) / t29.y : (_pad_cb2[1].y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_pad_cb2[0].x - i.texcoord1.w) / t29.x : (_pad_cb2[1].x - i.texcoord1.w) / t29.x));
        		t28 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[2].xyz + t29 * t30;
        	} else {
        		t28 = t25;
        	}
        	float t31 = 6 * ((-0.699999988 * t27 + 1.70000005) * t27);
        	float4 t33 = _t4.SampleLevel(sampler_t4, t28, t31);
        	float3 t34 = t33.xyz;
        	float t32 = pow(_pad_cb2[3].w * (t33.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t35 = t32 * t33.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t36 = normalize(t25);
        			float t37 = min(t36.z > 0 ? (_pad_cb2[4].z - i.texcoord3.w) / t36.z : (_pad_cb2[5].z - i.texcoord3.w) / t36.z, min(t36.y > 0 ? (_pad_cb2[4].y - i.texcoord2.w) / t36.y : (_pad_cb2[5].y - i.texcoord2.w) / t36.y, t36.x > 0 ? (_pad_cb2[4].x - i.texcoord1.w) / t36.x : (_pad_cb2[5].x - i.texcoord1.w) / t36.x));
        			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[6].xyz + t36 * t37;
        		}
        		float4 t38 = _t5.SampleLevel(sampler_t5, t25, t31);
        		float t39 = pow(_pad_cb2[7].w * (t38.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t35 = lerp(t38.xyz * t39, t32 * t34, _pad_cb2[1].w);
        	}
        	float t40 = t0.x * t6 + t0.y * t5 + t13 * t4;
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = t41 * (t42 * t42);
        	float t44 = saturate(dot(unity_ObjectToWorld[0].xyz, float3(t0, t13)));
        	float t45 = 1 - t44;
        	float t46 = t45 * t45;
        	float3 t47 = t15.x * (t1 * _uCB0_8.xyz - 0.0399999991) + 0.0399999991;
        	float t48 = max(t27 * t27, 0.00200000009);
        	float t49 = 1 / (t48 * t48 + 1);
        	float3 t50 = t2 * t3 + unity_ObjectToWorld[0].xyz;
        	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
        	float t52 = saturate(dot(float3(t0, t13), t51));
        	float t53 = (t52 * (t48 * t48) - t52) * t52 + 1;
        	float t54 = max(t44 * (3.14159274 * (0.5 / (t44 * lerp(t48, 1, abs(t40)) + abs(t40) * lerp(t48, 1, t44) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t53 * t53 + 0.000000100000001)))), 0) * (dot(t47, t47) != 0 ? 1.0 : 0);
        	float t55 = saturate(dot(unity_ObjectToWorld[0].xyz, t51));
        	float t56 = t55 * (2 * t55) * t27 - 0.5;
        	float t57 = t44 * ((t56 * t43 + 1) * (t56 * (t45 * (t46 * t46)) + 1));
        	float t58 = 1 - t55;
        	float t59 = t58 * t58;
        	float t60 = t58 * (t59 * t59);
        	float2 t61 = t15 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t62 = saturate(1 - t61.x + t61.y);
        	return float4(t61.x * t14 * (t57 * t26) + t26 * t54 * lerp(t47, 1, t60) + t35 * t49 * lerp(t47, t62, t43) + t16, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t4 = i.texcoord * _uCB0_10.xy + _uCB0_10.zw;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t5 = t0 * t1;
        	float3 t6 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t4).x * _t0.Sample(sampler_t0, t4).w, _t0.Sample(sampler_t0, t4).y) - 1;
        	float t7 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t3 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).xyz;
        	float3 t8 = t3 * _uCB0_12.xyz;
        	float2 t9 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_16.xy + _uCB0_16.zw).xw;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).w - _uCB0_17.x);
        	float3 t10 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t11;
        	if (_uCB3_0.x == 1) {
        		float3 t12 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t13 = max(0.25 * t12.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t11 = _t4.Sample(sampler_t4, float3(t13, t12.yz));
        	} else {
        		t11 = 1;
        	}
        	float3 t14 = t9.x * (t3 * _uCB0_12.xyz - 0.0399999991) + 0.0399999991;
        	float t15 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t7;
        	float t16 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t7;
        	float t17 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t7;
        	float3 t18 = normalize(float3(t15, t16, t17));
        	float t19 = dot(t18, t6);
        	float t20 = 1 - abs(t19);
        	float t21 = t20 * t20;
        	float t22 = saturate(dot(t18, t5));
        	float t23 = 1 - t22;
        	float t24 = t23 * t23;
        	float t25 = max((1 - t9.y) * (1 - t9.y), 0.00200000009);
        	float3 t26 = t0 * t1 + t6;
        	float3 t27 = t26 * rsqrt(max(dot(t26, t26), 0.00100000005));
        	float t28 = saturate(dot(t18, t27));
        	float t29 = (t28 * (t25 * t25) - t28) * t28 + 1;
        	float t30 = (dot(t14, t14) != 0 ? 1.0 : 0) * max(t22 * (3.14159274 * (0.318309873 * (t25 * t25) / (t29 * t29 + 0.000000100000001) * (0.5 / (t22 * lerp(t25, 1, abs(t19)) + abs(t19) * lerp(t25, 1, t22) + 0.00000999999975)))), 0);
        	float t31 = saturate(dot(t5, t27));
        	float t32 = t31 * t31;
        	float t33 = dot((float2)t32, (float2)(1 - t9.y)) - 0.5;
        	float t34 = t22 * ((t33 * (t20 * (t21 * t21)) + 1) * (t33 * (t23 * (t24 * t24)) + 1));
        	float t35 = 1 - t31;
        	float t36 = t35 * t35;
        	float t37 = t35 * (t36 * t36);
        	float t38 = _t3.Sample(sampler_t3, dot(t10, t10)).x;
        	float t39 = saturate(dot(_pad_cb1[46], t11)) * t38;
        	float3 t40 = t39 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t9.x + 0.959999979) * t8 * (t34 * t40) + t40 * t30 * lerp(t14, 1, t37), 1);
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
        // 变体来源: GlobalVertexAnimation.p0.50.Vertex + GlobalVertexAnimation.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB2_1;
        float4 _uCB4_0;
        float _ObjectScaleTimeAddition;
        float _GlobalXMultiplier;
        float _GlobalYMultiplier;
        float _GlobalZMultiplier;
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	row_major float4x4 unity_MatrixV : packoffset(c9);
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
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
        float4 _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = 785 * (length(float3(_pad_cb2[0].x, _pad_cb2[1].x, _pad_cb2[2].x)) * _pad_cb0[4].x) + _Time.y;
        	float t2 = 2 * sin(6.28318548 * ((t1 * _uCB4_0.w + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[5].x)) * _uCB4_0.z)) - 1;
        	float t3 = i.tangent.w * _pad_cb2[9].w;
        	float t4 = _pad_cb2[3].y * i.position.w;
        	float t5 = sin(6.28318548 * ((_pad_cb2[0].y * i.position.x + i.position.y * _pad_cb2[1].y + _pad_cb2[2].y * i.position.z + t4 + t1 * _uCB4_0.y) * _uCB4_0.x));
        	float t6 = 2 * t5 - 1;
        	float3 t7 = float3(dot(float2(t6 * _pad_cb0[4].y, t2 * _pad_cb0[5].y), i.color.yx), dot(float2(t6 * _pad_cb0[4].z, t2 * _pad_cb0[5].z), i.color.yx), dot(float2(t5 * (t6 * _pad_cb0[4].w), t2 * _pad_cb0[5].w), i.color.yx));
        	float3 t8 = t7 + i.position.xyz;
        	float4 t9 = _pad_cb2[0] * t8.x + t8.y * _pad_cb2[1];
        	float3 t10 = _pad_cb2[2].xyz * t8.z + t9.xyz;
        	float4 t11 = float4(t10, _pad_cb2[2].w * t8.z + t9.w) + _pad_cb2[3];
        	float3 t12 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t11.x + t11.y * _pad_cb3[18] + _pad_cb3[19] * t11.z + _pad_cb3[20] * t11.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[14].xy + _pad_cb0[14].zw;
        	o.texcoord4 = -(_pad_cb3[9].z * t11.x + t11.y * _pad_cb3[10].z + _pad_cb3[11].z * t11.z + _pad_cb3[12].z * t11.w);
        	o.texcoord1 = float4(normalize(t0.xzy).x, t3 * (normalize(t12).x * normalize(t0.xzy).y - normalize(t12).y * normalize(t0.xzy).z), normalize(t12).z, _pad_cb2[3].x * i.position.w + t10.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t3 * (normalize(t12).y * normalize(t0.xzy).x - normalize(t12).z * normalize(t0.xzy).y), normalize(t12).x, t4 + t10.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t3 * (normalize(t12).z * normalize(t0.xzy).z - normalize(t12).x * normalize(t0.xzy).x), normalize(t12).y, _pad_cb2[3].z * i.position.w + t10.z);
        	o.color = i.color;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[13].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
        	float t5 = t4 * t4 * t4;
        	float2 t6 = i.texcoord * _pad_cb0[12].xy + _pad_cb0[12].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t8 = _t0.Sample(sampler_t0, t7).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float t11 = i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10;
        	float t12 = i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10;
        	float t13 = i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10;
        	float3 t14 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
        	float t15 = _t3.Sample(sampler_t3, t6).x;
        	float t16 = -0.959999979 * t15 + 0.959999979;
        	float3 t17 = normalize(float3(t11, t12, t13));
        	o.sv_target = float4(t16 * (t0 * _pad_cb0[8].xyz), 1);
        	o.sv_target1 = float4(t15 * (t0 * _pad_cb0[8].xyz - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t6).w);
        	o.sv_target2 = float4(0.5 * t17 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-(t5 * (t1 * _pad_cb0[9].xyz * t2) * i.color.z * _uCB2_1.x + t14 * _pad_cb0[11].x)), 1);
        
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
        // 变体来源: GlobalVertexAnimation.p0.62.Vertex + GlobalVertexAnimation.p0.70.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float _ObjectScaleTimeAddition;
        float _GlobalXMultiplier;
        float _GlobalYMultiplier;
        float _GlobalZMultiplier;
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityLighting : register(b2)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b3)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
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
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        	float4 color : COLOR;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        float4 _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[13].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
        	float t5 = t4 * t4 * t4;
        	float2 t6 = i.texcoord * _pad_cb0[12].xy + _pad_cb0[12].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t8 = _t0.Sample(sampler_t0, t7).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float t11 = i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10;
        	float t12 = i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10;
        	float t13 = i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10;
        	float3 t14 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
        	float t15 = _t3.Sample(sampler_t3, t6).x;
        	float t16 = -0.959999979 * t15 + 0.959999979;
        	float3 t17 = normalize(float3(t11, t12, t13));
        	o.sv_target = float4(t16 * (t0 * _pad_cb0[8].xyz), 1);
        	o.sv_target1 = float4(t15 * (t0 * _pad_cb0[8].xyz - 0.0399999991) + 0.0399999991, _t3.Sample(sampler_t3, t6).w);
        	o.sv_target2 = float4(0.5 * t17 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-(t5 * (t1 * _pad_cb0[9].xyz * t2) * i.color.z * _pad_cb3[(i.sv_instanceid + asint(_WorldSpaceLightPos0.x)) * 2 + 1].x + t14 * _pad_cb0[11].x)), 1);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t0.Sample(sampler_t0, i.texcoord1.xy * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[13].x);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
