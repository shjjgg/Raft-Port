// subshader 0 tags: [('DisableBatching', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/SailPaint"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.92
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "white" {}
    _Normal ("Normal", 2D) = "white" {}
    _Hue ("Hue", Color) = (0,0,1,0)
    _Saturation ("Saturation", Color) = (0,-1,1,0)
    _Value ("Value", Color) = (0,-1,1,0)
    _PaintSwitch ("PaintSwitch", Float) = 0
    _GreenChannelMultiply ("GreenChannelMultiply", Color) = (0,0,0.5,0)
    _RedChannelMultiply ("RedChannelMultiply", Color) = (0,0,0.5,0)
    _WindSpeed ("WindSpeed", Color) = (0,0,1,0)
    _Waves ("Waves", Color) = (4.77488,0,10,0)
    _YMultiplier ("Y Multiplier", Color) = (0.5,0,1,0)
    _XMultiplier ("X Multiplier", Color) = (0.5,0,1,0)
    _ZMultiplier ("Z Multiplier", Color) = (0.5,0,1,0)
    _UVSwitch ("UVSwitch", Float) = 0
    _ShimmerColor ("ShimmerColor", Float) = 0
    _Shimmer ("Shimmer", Color) = (1,0,1,0)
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
        // 变体来源: SailPaint.p0.0.Vertex + SailPaint.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB4_1;
        float4 _uCB5_0;
        float4 _uCB5_1;
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float _GreenChannelMultiply;
        float _RedChannelMultiply;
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
        TextureCube _t3;
        TextureCube _t4;
        Texture3D _t5;
        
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
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_1.y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x) + 1000 * length(float3(_pad_cb2[0].x, _pad_cb2[1].x, _pad_cb2[2].x))) * _uCB4_1.x)) - 1;
        	float3 t2 = t1 * _pad_cb0[4].yzw;
        	float3 t3 = (t2 * i.color.y * _pad_cb0[5].x + t2 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
        	float t4 = i.tangent.w * _pad_cb2[9].w;
        	float4 t5 = _pad_cb2[0] * t3.x + t3.y * _pad_cb2[1];
        	float3 t6 = _pad_cb2[2].xyz * t3.z + t5.xyz;
        	float4 t7 = float4(t6, _pad_cb2[2].w * t3.z + t5.w) + _pad_cb2[3];
        	float3 t8 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t7.x + t7.y * _pad_cb3[18] + _pad_cb3[19] * t7.z + _pad_cb3[20] * t7.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
        	o.texcoord4 = -(_pad_cb3[9].z * t7.x + t7.y * _pad_cb3[10].z + _pad_cb3[11].z * t7.z + _pad_cb3[12].z * t7.w);
        	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t8).y * normalize(t0.xzy).z), normalize(t8).z, _pad_cb2[3].x * i.position.w + t6.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t8).z * normalize(t0.xzy).y), normalize(t8).x, _pad_cb2[3].y * i.position.w + t6.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t8).x * normalize(t0.xzy).x), normalize(t8).y, _pad_cb2[3].z * i.position.w + t6.z);
        	o.color = i.color;
        	o.texcoord7 = 0;
        	o.texcoord8 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t8 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float2 t10 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float2 t11 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float2 t12 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float t13 = _t2.Sample(sampler_t2, t12).y * _uCB5_0.y;
        	float3 t14 = _t1.Sample(sampler_t1, t10).xyz;
        	float t15 = step(t14.z, t14.y);
        	float2 t16 = lerp(t14.zy, t14.yz, t15);
        	float t17 = step(t16.x, t14.x);
        	float3 t18 = float3(lerp(t16.x, t14.x, t17), lerp(t16.y, t16.y, t17), lerp(t14.x, t16.x, t17));
        	float t19 = (1 + _uCB5_0.x) * (0.600000024 * t18.x + 0.200000003);
        	float t20 = t18.x - min(t18.y, t18.z);
        	float t21 = 0.400000006 * (t20 / (t18.x + 0.000000000100000001)) + _uCB5_0.w + 0.570000052;
        	float t22 = 0.100000001 * abs((t18.z - t18.y) / (6 * t20 + 0.000000000100000001) + lerp(0.666666687 - t15, t15 - 1, t17)) + _uCB5_1.z;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t11).x * _t0.Sample(sampler_t0, t11).w, _t0.Sample(sampler_t0, t11).y) - 1;
        	float t23 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t24 = lerp(t14, t19 * (t21 * (saturate(abs(6 * frac(t22 + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1), t13);
        	float2 t25 = _t2.Sample(sampler_t2, t12).xw;
        	float t2 = 1 / length(t1);
        	float t5 = t1.x * t2;
        	float t4 = t1.y * t2;
        	float t3 = t1.z * t2;
        	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
        	float t7 = t6 * (t6 * t6);
        	float3 t26 = t7 * (t8 * (t9 * _pad_cb0[9].xyz)) * i.color.z;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	float4 t27;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t28 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t29 = max(0.25 * t28.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t30 = t28.yz * _pad_cb4[5].yz;
        		t27 = _t5.Sample(sampler_t5, float3(t29, t30));
        	} else {
        		t27 = 1;
        	}
        	float t31 = dot(i.texcoord1.xyz, float3(t0, t23));
        	float t32 = dot(i.texcoord2.xyz, float3(t0, t23));
        	float t33 = dot(i.texcoord3.xyz, float3(t0, t23));
        	float t34 = saturate(dot(_pad_cb2[46], t27));
        	t0 = normalize(float3(t31, t32, t33)).xy;
        	t23 = normalize(float3(t31, t32, t33)).z;
        	float3 t35 = reflect(-float3(t5, t4, t3), float3(t0, t23));
        	float3 t36 = t34 * _pad_cb0[2].xyz;
        	float t37 = 1 - t25.y;
        	float3 t38;
        	if (_pad_cb3[2].w > 0) {
        		float3 t39 = normalize(t35);
        		float t40 = min(t39.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t39.z : (_pad_cb3[1].z - i.texcoord3.w) / t39.z, min(t39.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t39.y : (_pad_cb3[1].y - i.texcoord2.w) / t39.y, t39.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t39.x : (_pad_cb3[1].x - i.texcoord1.w) / t39.x));
        		t38 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t39 * t40;
        	} else {
        		t38 = t35;
        	}
        	float t41 = 6 * ((-0.699999988 * t37 + 1.70000005) * t37);
        	float4 t43 = _t3.SampleLevel(sampler_t3, t38, t41);
        	float3 t44 = t43.xyz;
        	float t42 = pow(_pad_cb3[3].w * (t43.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t45 = t42 * t43.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t46 = normalize(t35);
        			float t47 = min(t46.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t46.z : (_pad_cb3[5].z - i.texcoord3.w) / t46.z, min(t46.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t46.y : (_pad_cb3[5].y - i.texcoord2.w) / t46.y, t46.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t46.x : (_pad_cb3[5].x - i.texcoord1.w) / t46.x));
        			t35 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t46 * t47;
        		}
        		float4 t48 = _t4.SampleLevel(sampler_t4, t35, t41);
        		float t49 = pow(_pad_cb3[7].w * (t48.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t45 = lerp(t48.xyz * t49, t42 * t44, _pad_cb3[1].w);
        	}
        	float t50 = t0.x * t5 + t0.y * t4 + t23 * t3;
        	float t51 = 1 - abs(t50);
        	float t52 = t51 * t51;
        	float t53 = t51 * (t52 * t52);
        	float t54 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t23)));
        	float t55 = 1 - t54;
        	float t56 = t55 * t55;
        	float t57 = max(t37 * t37, 0.00200000009);
        	float t58 = 1 / (t57 * t57 + 1);
        	float3 t59 = t25.x * (t24 - 0.0399999991) + 0.0399999991;
        	float3 t60 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t61 = t60 * rsqrt(max(dot(t60, t60), 0.00100000005));
        	float t62 = saturate(dot(float3(t0, t23), t61));
        	float t63 = (t62 * (t57 * t57) - t62) * t62 + 1;
        	float t64 = max(t54 * (3.14159274 * (0.5 / (t54 * lerp(t57, 1, abs(t50)) + abs(t50) * lerp(t57, 1, t54) + 0.00000999999975) * (0.318309873 * (t57 * t57) / (t63 * t63 + 0.000000100000001)))), 0) * (dot(t59, t59) != 0 ? 1.0 : 0);
        	float t65 = saturate(dot(_WorldSpaceLightPos0.xyz, t61));
        	float t66 = t65 * t65;
        	float t67 = dot((float2)t66, (float2)t37) - 0.5;
        	float t68 = t54 * ((t67 * t53 + 1) * (t67 * (t55 * (t56 * t56)) + 1));
        	float t69 = 1 - t65;
        	float t70 = t69 * t69;
        	float t71 = t69 * (t70 * t70);
        	float2 t72 = t25 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t73 = saturate(t72.y - t72.x + 1);
        	return float4(t72.x * t24 * (t68 * t36) + t36 * t64 * lerp(t59, 1, t71) + t45 * t58 * lerp(t59, t73, t53) + t26 * _uCB5_0.z, 1);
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
        // 变体来源: SailPaint.p0.20.Vertex + SailPaint.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_14;
        float4 _uCB0_2;
        float4 _uCB0_3;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        float4 _uCB0_9;
        float4 _uCB2_46;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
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
        
        cbuffer SailPaint : register(b4)
        {
        	float _Waves : packoffset(c1);
        	float _WindSpeed : packoffset(c1.y);
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        TextureCube _t3;
        TextureCube _t4;
        Texture3D _t5;
        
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
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4 _Value;
        float _PaintSwitch;
        float _PaintSwitch;
        float _Value;
        float4x4 unity_ObjectToWorld;
        float _PaintSwitch;
        float _Value;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float t9 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float t10 = saturate(-0.125 * (i.texcoord4 - _pad_cb0[5].y - 6) + 1);
        	float2 t11 = i.texcoord * _uCB0_7.xy + _uCB0_7.zw;
        	float2 t12 = i.texcoord * _uCB0_6.xy + _uCB0_6.zw;
        	float3 t13 = _t1.Sample(sampler_t1, t11).xyz;
        	float t14 = step(t13.z, t13.y);
        	float2 t15 = lerp(t13.zy, t13.yz, t14);
        	float t16 = step(t15.x, t13.x);
        	float3 t17 = float3(lerp(t15.x, t13.x, t16), lerp(t15.y, t15.y, t16), lerp(t13.x, t15.x, t16));
        	float t19 = t17.x - min(t17.y, t17.z);
        	float2 t22 = i.texcoord * _uCB0_8.xy + _uCB0_8.zw;
        	int t1 = (i.sv_instanceid + asint(_uCB5_0.x)) * 2;
        	float t18 = (0.600000024 * t17.x + 0.200000003) * (1 + _uCB6_0[t1].x);
        	float t20 = 0.400000006 * (t19 / (t17.x + 0.000000000100000001)) + 0.570000052 + _uCB6_0[t1].w;
        	float t21 = 0.100000001 * abs((t17.z - t17.y) / (6 * t19 + 0.000000000100000001) + lerp(0.666666687 - t14, t14 - 1, t16)) + 1.04499996 + _uCB6_1[t1].z;
        	float t23 = _t2.Sample(sampler_t2, t22).y * _uCB6_0[t1].y;
        	float3 t2 = _pad_cb0[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t12).x * _t0.Sample(sampler_t0, t12).w, _t0.Sample(sampler_t0, t12).y) - 1;
        	float t24 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t25 = lerp(t13, t18 * (t20 * (saturate(abs(6 * frac(t21 + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1), t23);
        	float2 t26 = _t2.Sample(sampler_t2, t22).xw;
        	float t3 = 1 / length(t2);
        	float t6 = t2.x * t3;
        	float t5 = t2.y * t3;
        	float t4 = t2.z * t3;
        	float t7 = 1 - (i.texcoord1.z * t6 + i.texcoord2.z * t5 + i.texcoord3.z * t4);
        	float t8 = t7 * t7 * t7;
        	float3 t27 = t8 * (t9 * (t10 * _uCB0_9.xyz)) * i.color.z;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_7.xy + _uCB0_7.zw).w - _uCB0_10.x);
        	float4 t28;
        	if (_pad_cb3[0].x == 1) {
        		float3 t29 = (_pad_cb3[0].y == 1 ? _pad_cb3[1].xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t30 = max(0.25 * t29.x * _uCB4_5.x + 0.75, 0.5 * _pad_cb3[0].z + 0.75);
        		float2 t31 = t29.yz * _uCB4_5.yz;
        		t28 = _t5.Sample(sampler_t5, float3(t30, t31));
        	} else {
        		t28 = 1;
        	}
        	float t32 = dot(i.texcoord1.xyz, float3(t0, t24));
        	float t33 = dot(i.texcoord2.xyz, float3(t0, t24));
        	float t34 = dot(i.texcoord3.xyz, float3(t0, t24));
        	float t35 = saturate(dot(_uCB2_46, t28));
        	t0 = normalize(float3(t32, t33, t34)).xy;
        	t24 = normalize(float3(t32, t33, t34)).z;
        	float t36 = 1 - t26.y;
        	float3 t37 = reflect(-float3(t6, t5, t4), float3(t0, t24));
        	float3 t38 = t35 * _uCB0_2.xyz;
        	float3 t39;
        	if (_pad_cb2[2].w > 0) {
        		float3 t40 = normalize(t37);
        		float t41 = min(t40.z > 0 ? (_pad_cb2[0].z - i.texcoord3.w) / t40.z : (_pad_cb2[1].z - i.texcoord3.w) / t40.z, min(t40.y > 0 ? (_pad_cb2[0].y - i.texcoord2.w) / t40.y : (_pad_cb2[1].y - i.texcoord2.w) / t40.y, t40.x > 0 ? (_pad_cb2[0].x - i.texcoord1.w) / t40.x : (_pad_cb2[1].x - i.texcoord1.w) / t40.x));
        		t39 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[2].xyz + t40 * t41;
        	} else {
        		t39 = t37;
        	}
        	float t42 = 6 * ((-0.699999988 * t36 + 1.70000005) * t36);
        	float4 t44 = _t3.SampleLevel(sampler_t3, t39, t42);
        	float3 t45 = t44.xyz;
        	float t43 = pow(_pad_cb2[3].w * (t44.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t46 = t43 * t44.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t47 = normalize(t37);
        			float t48 = min(t47.z > 0 ? (_pad_cb2[4].z - i.texcoord3.w) / t47.z : (_pad_cb2[5].z - i.texcoord3.w) / t47.z, min(t47.y > 0 ? (_pad_cb2[4].y - i.texcoord2.w) / t47.y : (_pad_cb2[5].y - i.texcoord2.w) / t47.y, t47.x > 0 ? (_pad_cb2[4].x - i.texcoord1.w) / t47.x : (_pad_cb2[5].x - i.texcoord1.w) / t47.x));
        			t37 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[6].xyz + t47 * t48;
        		}
        		float4 t49 = _t4.SampleLevel(sampler_t4, t37, t42);
        		float t50 = pow(_pad_cb2[7].w * (t49.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t46 = lerp(t49.xyz * t50, t43 * t45, _pad_cb2[1].w);
        	}
        	float t51 = t0.x * t6 + t0.y * t5 + t24 * t4;
        	float t52 = 1 - abs(t51);
        	float t53 = t52 * t52;
        	float t54 = t52 * (t53 * t53);
        	float t55 = saturate(dot(unity_ObjectToWorld[0].xyz, float3(t0, t24)));
        	float t56 = 1 - t55;
        	float t57 = t56 * t56;
        	float t58 = max(t36 * t36, 0.00200000009);
        	float t59 = 1 / (t58 * t58 + 1);
        	float3 t60 = t26.x * (t25 - 0.0399999991) + 0.0399999991;
        	float3 t61 = t2 * t3 + unity_ObjectToWorld[0].xyz;
        	float3 t62 = t61 * rsqrt(max(dot(t61, t61), 0.00100000005));
        	float t63 = saturate(dot(float3(t0, t24), t62));
        	float t64 = (t63 * (t58 * t58) - t63) * t63 + 1;
        	float t65 = max(t55 * (3.14159274 * (0.5 / (t55 * lerp(t58, 1, abs(t51)) + abs(t51) * lerp(t58, 1, t55) + 0.00000999999975) * (0.318309873 * (t58 * t58) / (t64 * t64 + 0.000000100000001)))), 0) * (dot(t60, t60) != 0 ? 1.0 : 0);
        	float t66 = saturate(dot(unity_ObjectToWorld[0].xyz, t62));
        	float t67 = t66 * (2 * t66) * t36 - 0.5;
        	float t68 = t55 * ((t67 * t54 + 1) * (t67 * (t56 * (t57 * t57)) + 1));
        	float t69 = 1 - t66;
        	float t70 = t69 * t69;
        	float t71 = t69 * (t70 * t70);
        	float2 t72 = t26 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t73 = saturate(t72.y - t72.x + 1);
        	return float4(t72.x * t25 * (t68 * t38) + t38 * t65 * lerp(t60, 1, t71) + t46 * t59 * lerp(t60, t73, t54) + t27 * _uCB6_0[t1].z, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_11.xy + _uCB0_11.zw;
        	float2 t4 = i.texcoord * _uCB0_10.xy + _uCB0_10.zw;
        	float3 t5 = _t1.Sample(sampler_t1, t3).xyz;
        	float t6 = step(t5.z, t5.y);
        	float2 t7 = lerp(t5.zy, t5.yz, t6);
        	float t8 = step(t7.x, t5.x);
        	float3 t9 = float3(lerp(t7.x, t5.x, t8), lerp(t7.y, t7.y, t8), lerp(t5.x, t7.x, t8));
        	float t10 = (1 + _uCB4_0.x) * (0.600000024 * t9.x + 0.200000003);
        	float t11 = t9.x - min(t9.y, t9.z);
        	float t12 = 0.400000006 * (t11 / (t9.x + 0.000000000100000001)) + _uCB4_0.w + 0.570000052;
        	float t13 = 0.100000001 * abs((t9.z - t9.y) / (6 * t11 + 0.000000000100000001) + lerp(0.666666687 - t6, t6 - 1, t8)) + _uCB4_1.z;
        	float2 t14 = i.texcoord * _uCB0_12.xy + _uCB0_12.zw;
        	float t15 = _t2.Sample(sampler_t2, t14).y * _uCB4_0.y;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t16 = t0 * t1;
        	float3 t17 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t4).x * _t0.Sample(sampler_t0, t4).w, _t0.Sample(sampler_t0, t4).y) - 1;
        	float t18 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t19 = lerp(t5, t10 * (t12 * (saturate(abs(6 * frac(t13 + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1), t15);
        	float2 t20 = _t2.Sample(sampler_t2, t14).xw;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).w - _uCB0_14.x);
        	float3 t21 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t22;
        	if (_Value == 1) {
        		float3 t23 = ((_PaintSwitch == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t24 = max(0.25 * t23.x + 0.75, 0.5 * _pad_cb3[0].z + 0.75);
        		t22 = _t4.Sample(sampler_t4, float3(t24, t23.yz));
        	} else {
        		t22 = 1;
        	}
        	float t25 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t18;
        	float t26 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t18;
        	float t27 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t18;
        	float3 t28 = normalize(float3(t25, t26, t27));
        	float t29 = dot(t28, t17);
        	float t30 = 1 - abs(t29);
        	float t31 = t30 * t30;
        	float t32 = saturate(dot(t28, t16));
        	float t33 = 1 - t32;
        	float t34 = t33 * t33;
        	float t35 = max((1 - t20.y) * (1 - t20.y), 0.00200000009);
        	float3 t36 = t20.x * (t19 - 0.0399999991) + 0.0399999991;
        	float3 t37 = t0 * t1 + t17;
        	float3 t38 = t37 * rsqrt(max(dot(t37, t37), 0.00100000005));
        	float t39 = saturate(dot(t28, t38));
        	float t40 = (t39 * (t35 * t35) - t39) * t39 + 1;
        	float t41 = (dot(t36, t36) != 0 ? 1.0 : 0) * max(t32 * (3.14159274 * (0.318309873 * (t35 * t35) / (t40 * t40 + 0.000000100000001) * (0.5 / (t32 * lerp(t35, 1, abs(t29)) + abs(t29) * lerp(t35, 1, t32) + 0.00000999999975)))), 0);
        	float t42 = saturate(dot(t16, t38));
        	float t43 = t42 * t42;
        	float t44 = dot((float2)t43, (float2)(1 - t20.y)) - 0.5;
        	float t45 = t32 * ((t44 * (t30 * (t31 * t31)) + 1) * (t44 * (t33 * (t34 * t34)) + 1));
        	float t46 = 1 - t42;
        	float t47 = t46 * t46;
        	float t48 = t46 * (t47 * t47);
        	float t49 = _t3.Sample(sampler_t3, dot(t21, t21)).x;
        	float t50 = saturate(dot(_pad_cb1[46], t22)) * t49;
        	float3 t51 = t50 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t20.x + 0.959999979) * t19 * (t45 * t51) + t51 * t41 * lerp(t36, 1, t48), 1);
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
        // 变体来源: SailPaint.p0.50.Vertex + SailPaint.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB2_0;
        float4 _uCB2_1;
        float4 _uCB4_1;
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float _GreenChannelMultiply;
        float _RedChannelMultiply;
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
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_1.y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x) + 1000 * length(float3(_pad_cb2[0].x, _pad_cb2[1].x, _pad_cb2[2].x))) * _uCB4_1.x)) - 1;
        	float3 t2 = t1 * _pad_cb0[4].yzw;
        	float3 t3 = (t2 * i.color.y * _pad_cb0[5].x + t2 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
        	float t4 = i.tangent.w * _pad_cb2[9].w;
        	float4 t5 = _pad_cb2[0] * t3.x + t3.y * _pad_cb2[1];
        	float3 t6 = _pad_cb2[2].xyz * t3.z + t5.xyz;
        	float4 t7 = float4(t6, _pad_cb2[2].w * t3.z + t5.w) + _pad_cb2[3];
        	float3 t8 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t7.x + t7.y * _pad_cb3[18] + _pad_cb3[19] * t7.z + _pad_cb3[20] * t7.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
        	o.texcoord4 = -(_pad_cb3[9].z * t7.x + t7.y * _pad_cb3[10].z + _pad_cb3[11].z * t7.z + _pad_cb3[12].z * t7.w);
        	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t8).y * normalize(t0.xzy).z), normalize(t8).z, _pad_cb2[3].x * i.position.w + t6.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t8).z * normalize(t0.xzy).y), normalize(t8).x, _pad_cb2[3].y * i.position.w + t6.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t8).x * normalize(t0.xzy).x), normalize(t8).y, _pad_cb2[3].z * i.position.w + t6.z);
        	o.color = i.color;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
        	float t5 = t4 * t4 * t4;
        	float2 t6 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t8 = step(t0.z, t0.y);
        	float t9 = lerp(t0.z, t0.y, t8);
        	float t10 = step(t9, t0.x);
        	float t11 = lerp(t0.y, t0.z, t8);
        	float t12 = lerp(t9, t0.x, t10);
        	float t13 = (0.600000024 * t12 + 0.200000003) * (1 + _uCB2_0.x);
        	float t14 = t12 - min(lerp(t11, t11, t10), lerp(t0.x, t9, t10));
        	float t15 = 0.400000006 * (t14 / (t12 + 0.000000000100000001)) + _uCB2_0.w + 0.570000052;
        	float t16 = 0.100000001 * abs((lerp(t0.x, t9, t10) - lerp(t11, t11, t10)) / (6 * t14 + 0.000000000100000001) + lerp(0.666666687 - t8, t8 - 1, t10)) + _uCB2_1.z;
        	float3 t17 = _t0.Sample(sampler_t0, t7).xyw;
        	float2 t18 = 2 * float2(t17.x * t17.z, t17.y) - 1;
        	float t19 = sqrt(1 - min(dot(t18, t18), 1));
        	float t20 = i.texcoord1.x * t18.x + i.texcoord1.y * t18.y + i.texcoord1.z * t19;
        	float t21 = i.texcoord2.x * t18.x + i.texcoord2.y * t18.y + i.texcoord2.z * t19;
        	float t22 = i.texcoord3.x * t18.x + i.texcoord3.y * t18.y + i.texcoord3.z * t19;
        	float2 t23 = _t2.Sample(sampler_t2, t6).xy;
        	float t24 = -0.959999979 * t23.x + 0.959999979;
        	float t25 = t23.y * _uCB2_0.y;
        	float3 t26 = lerp(t0, t13 * (t15 * (saturate(abs(6 * frac(t16 + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1), t25);
        	float3 t27 = normalize(float3(t20, t21, t22));
        	o.sv_target = float4(t24 * t26, 1);
        	o.sv_target1 = float4(t23.x * (t26 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t6).w);
        	o.sv_target2 = float4(0.5 * t27 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t5 * (t1 * _pad_cb0[9].xyz * t2) * i.color.z * _uCB2_0.z), 1);
        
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
        // 变体来源: SailPaint.p0.62.Vertex + SailPaint.p0.70.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float _GreenChannelMultiply;
        float _RedChannelMultiply;
        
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
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	int t3 = (i.sv_instanceid + asint(_WorldSpaceLightPos0.x)) * 2;
        	float3 t4 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t5 = 1 - (i.texcoord1.z * normalize(t4).x + i.texcoord2.z * normalize(t4).y + i.texcoord3.z * normalize(t4).z);
        	float t6 = t5 * t5 * t5;
        	float2 t7 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float2 t8 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float t9 = step(t0.z, t0.y);
        	float t10 = lerp(t0.z, t0.y, t9);
        	float t11 = step(t10, t0.x);
        	float t12 = lerp(t0.y, t0.z, t9);
        	float t13 = lerp(t10, t0.x, t11);
        	float t14 = (0.600000024 * t13 + 0.200000003) * (1 + _pad_cb3[t3].x);
        	float t15 = t13 - min(lerp(t12, t12, t11), lerp(t0.x, t10, t11));
        	float t16 = 0.400000006 * (t15 / (t13 + 0.000000000100000001)) + 0.570000052 + _pad_cb3[t3].w;
        	float t17 = 0.100000001 * abs((lerp(t0.x, t10, t11) - lerp(t12, t12, t11)) / (6 * t15 + 0.000000000100000001) + lerp(0.666666687 - t9, t9 - 1, t11)) + 1.04499996 + _pad_cb3[t3 + 1].z;
        	float3 t18 = _t0.Sample(sampler_t0, t8).xyw;
        	float2 t19 = 2 * float2(t18.x * t18.z, t18.y) - 1;
        	float t20 = sqrt(1 - min(dot(t19, t19), 1));
        	float t21 = i.texcoord1.x * t19.x + i.texcoord1.y * t19.y + i.texcoord1.z * t20;
        	float t22 = i.texcoord2.x * t19.x + i.texcoord2.y * t19.y + i.texcoord2.z * t20;
        	float t23 = i.texcoord3.x * t19.x + i.texcoord3.y * t19.y + i.texcoord3.z * t20;
        	float2 t24 = _t2.Sample(sampler_t2, t7).xy;
        	float t25 = -0.959999979 * t24.x + 0.959999979;
        	float t26 = t24.y * _pad_cb3[t3].y;
        	float3 t27 = lerp(t0, t14 * (t16 * (saturate(abs(6 * frac(t17 + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1), t26);
        	float3 t28 = normalize(float3(t21, t22, t23));
        	o.sv_target = float4(t25 * t27, 1);
        	o.sv_target1 = float4(t24.x * (t27 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t7).w);
        	o.sv_target2 = float4(0.5 * t28 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t6 * (t1 * _pad_cb0[9].xyz * t2) * i.color.z * _pad_cb3[t3].z), 1);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t0.Sample(sampler_t0, i.texcoord1.xy * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
