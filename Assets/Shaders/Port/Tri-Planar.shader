// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/Tri-Planar"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicSmoothness ("Metallic/Smoothness", 2D) = "black" {}
    _Metallic ("Metallic", Color) = (0,0,1,0)
    _Smoothness_Add ("Smoothness_Add", Color) = (0,0,1,0)
    _Normal ("Normal", 2D) = "bump" {}
    _Tiling ("Tiling", Float) = 1
    _TriplanarFalloff ("Triplanar Falloff", Float) = 1
    _NormalBase ("NormalBase", 2D) = "bump" {}
    _SquareGradient ("SquareGradient", Color) = (0,0,3,0)
    _SquareGradient_Color ("SquareGradient_Color", Float) = 1
    _SquareGradient_Depth ("SquareGradient_Depth", Color) = (3,1,10,0)
    _TintSwitch ("TintSwitch", Color) = (0,0,1,0)
    _TintR ("Tint(R)", Float) = 0
    _NormalStrength ("NormalStrength", Float) = 1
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
        // 变体来源: Tri-Planar.p0.0.Vertex + Tri-Planar.p0.16.Fragment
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
        SamplerState sampler_t1;
        SamplerState sampler_t0;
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
        	float2 t4 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float t5 = -(float)sign(i.texcoord3.z);
        	float t6 = (float)sign(i.texcoord2.z);
        	float t7 = (float)sign(i.texcoord1.z);
        	float t8 = i.texcoord1.w * _pad_cb0[4].x;
        	float t9 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t10 = float2(t5 * t8, t9);
        	float t11 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t12 = float2(t6 * t8, t11);
        	float2 t13 = float2(t7 * t11, t9);
        	float3 t14 = _t1.Sample(sampler_t1, t4).xyw;
        	float2 t15 = 2 * float2(t14.x * t14.z, t14.y) - 1;
        	float3 t16 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t17 = t16.y + t16.x + t16.z + 0.00000999999975;
        	float3 t18 = t16 / t17;
        	float3 t19 = float3(i.texcoord1.z * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t12).x * _t0.Sample(sampler_t0, t12).w - 1) * _pad_cb0[4].z * t6 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t10).x * _t0.Sample(sampler_t0, t10).w - 1) * _pad_cb0[4].z * t5 + i.texcoord1.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t13).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.x + t18.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t10).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t13).x * _t0.Sample(sampler_t0, t13).w - 1) * _pad_cb0[4].z * t7 + i.texcoord3.z) * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t12).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t18.z);
        	float3 t20 = normalize(t19);
        	float2 t21 = i.texcoord1.xy * t20.x + i.texcoord2.xy * t20.y + i.texcoord3.xy * t20.z + t15;
        	float t22 = (i.texcoord1.z * t20.x + i.texcoord2.z * t20.y + i.texcoord3.z * t20.z) * sqrt(1 - min(dot(t15, t15), 1));
        	float2 t23 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[9].x);
        	float t24 = saturate((t23.y + t23.x) * _pad_cb0[9].y);
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float3 t25 = normalize(float3(t21, t22));
        	float2 t26 = saturate(_t3.Sample(sampler_t3, t13).xw * t18.x + t18.y * _t3.Sample(sampler_t3, t12).xw + _t3.Sample(sampler_t3, t10).xw * t18.z + _pad_cb0[9].zw);
        	float3 t0 = i.color.x * _pad_cb0[7].x * (_pad_cb0[6].xyz - 1) + 1;
        	float3 t1 = lerp(_t2.Sample(sampler_t2, t13).xyz * t18.x + t18.y * _t2.Sample(sampler_t2, t12).xyz + _t2.Sample(sampler_t2, t10).xyz * t18.z, _pad_cb0[8].xyz, t24);
        	float3 t27 = t0 * t1;
        	float t3 = 1 / length(t2);
        	float3 t28 = t2 * t3;
        	float4 t29;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t30 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t31 = max(0.25 * t30.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t32 = t30.yz * _pad_cb4[5].yz;
        		t29 = _t6.Sample(sampler_t6, float3(t31, t32));
        	} else {
        		t29 = 1;
        	}
        	float t33 = dot(i.texcoord1.xyz, t25);
        	float t34 = dot(i.texcoord2.xyz, t25);
        	float t35 = dot(i.texcoord3.xyz, t25);
        	float t36 = saturate(dot(_pad_cb2[46], t29));
        	t25 = normalize(float3(t33, t34, t35));
        	float3 t37 = reflect(-t28, t25);
        	float3 t38 = t36 * _pad_cb0[2].xyz;
        	float t39 = 1 - t26.y;
        	float3 t40;
        	if (_pad_cb3[2].w > 0) {
        		float3 t41 = normalize(t37);
        		float t42 = min(t41.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t41.z : (_pad_cb3[1].z - i.texcoord3.w) / t41.z, min(t41.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t41.y : (_pad_cb3[1].y - i.texcoord2.w) / t41.y, t41.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t41.x : (_pad_cb3[1].x - i.texcoord1.w) / t41.x));
        		t40 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t41 * t42;
        	} else {
        		t40 = t37;
        	}
        	float t43 = 6 * ((-0.699999988 * t39 + 1.70000005) * t39);
        	float4 t45 = _t4.SampleLevel(sampler_t4, t40, t43);
        	float3 t46 = t45.xyz;
        	float t44 = pow(_pad_cb3[3].w * (t45.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t47 = t44 * t45.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t48 = normalize(t37);
        			float t49 = min(t48.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t48.z : (_pad_cb3[5].z - i.texcoord3.w) / t48.z, min(t48.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t48.y : (_pad_cb3[5].y - i.texcoord2.w) / t48.y, t48.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t48.x : (_pad_cb3[5].x - i.texcoord1.w) / t48.x));
        			t37 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t48 * t49;
        		}
        		float4 t50 = _t5.SampleLevel(sampler_t5, t37, t43);
        		float t51 = pow(_pad_cb3[7].w * (t50.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t47 = lerp(t50.xyz * t51, t44 * t46, _pad_cb3[1].w);
        	}
        	float t52 = dot(t25, t28);
        	float t53 = 1 - abs(t52);
        	float t54 = t53 * t53;
        	float t55 = t53 * (t54 * t54);
        	float t56 = saturate(dot(_WorldSpaceLightPos0.xyz, t25));
        	float t57 = 1 - t56;
        	float t58 = t57 * t57;
        	float3 t59 = t26.x * (t0 * t1 - 0.0399999991) + 0.0399999991;
        	float t60 = max(t39 * t39, 0.00200000009);
        	float t61 = 1 / (t60 * t60 + 1);
        	float3 t62 = t2 * t3 + _WorldSpaceLightPos0.xyz;
        	float3 t63 = t62 * rsqrt(max(dot(t62, t62), 0.00100000005));
        	float t64 = saturate(dot(t25, t63));
        	float t65 = (t64 * (t60 * t60) - t64) * t64 + 1;
        	float t66 = t56 * (3.14159274 * (0.5 / (t56 * lerp(t60, 1, abs(t52)) + abs(t52) * lerp(t60, 1, t56) + 0.00000999999975) * (0.318309873 * (t60 * t60) / (t65 * t65 + 0.000000100000001)))) * (dot(t59, t59) != 0 ? 1.0 : 0);
        	float t67 = saturate(dot(_WorldSpaceLightPos0.xyz, t63));
        	float t68 = t67 * (2 * t67) * t39 - 0.5;
        	float t69 = t56 * ((t68 * t55 + 1) * (t68 * (t57 * (t58 * t58)) + 1));
        	float t70 = 1 - t67;
        	float t71 = t70 * t70;
        	float t72 = t70 * (t71 * t71);
        	float2 t73 = t26 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t74 = min(t73.y - t73.x + 1, 1);
        	return float4(t73.x * t27 * (t69 * t38) + t38 * t66 * lerp(t59, 1, t72) + t47 * t61 * lerp(t59, t74, t55), 1);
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
        // 变体来源: Tri-Planar.p0.20.Vertex + Tri-Planar.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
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
        	float4 color : COLOR;
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t2;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t4 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float t5 = -(float)sign(i.texcoord3.z);
        	float t6 = (float)sign(i.texcoord2.z);
        	float t7 = (float)sign(i.texcoord1.z);
        	float t8 = i.texcoord1.w * _pad_cb0[4].x;
        	float t9 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t10 = float2(t5 * t8, t9);
        	float t11 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t12 = float2(t6 * t8, t11);
        	float2 t13 = float2(t7 * t11, t9);
        	float3 t14 = _t1.Sample(sampler_t1, t4).xyw;
        	float2 t15 = 2 * float2(t14.x * t14.z, t14.y) - 1;
        	float3 t16 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t17 = t16.y + t16.x + t16.z + 0.00000999999975;
        	float3 t18 = t16 / t17;
        	float3 t19 = float3(i.texcoord1.z * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t12).x * _t0.Sample(sampler_t0, t12).w - 1) * _pad_cb0[4].z * t6 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t10).x * _t0.Sample(sampler_t0, t10).w - 1) * _pad_cb0[4].z * t5 + i.texcoord1.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t13).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.x + t18.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t10).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t13).x * _t0.Sample(sampler_t0, t13).w - 1) * _pad_cb0[4].z * t7 + i.texcoord3.z) * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t12).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t18.z);
        	float3 t20 = normalize(t19);
        	float2 t21 = i.texcoord1.xy * t20.x + i.texcoord2.xy * t20.y + i.texcoord3.xy * t20.z + t15;
        	float t22 = (i.texcoord1.z * t20.x + i.texcoord2.z * t20.y + i.texcoord3.z * t20.z) * sqrt(1 - min(dot(t15, t15), 1));
        	float2 t23 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[9].x);
        	float t24 = saturate((t23.y + t23.x) * _pad_cb0[9].y);
        	float3 t2 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float3 t25 = normalize(float3(t21, t22));
        	float2 t26 = saturate(_t3.Sample(sampler_t3, t13).xw * t18.x + t18.y * _t3.Sample(sampler_t3, t12).xw + _t3.Sample(sampler_t3, t10).xw * t18.z + _pad_cb0[9].zw);
        	float3 t0 = i.color.x * _pad_cb0[7].x * (_pad_cb0[6].xyz - 1) + 1;
        	float3 t1 = lerp(_t2.Sample(sampler_t2, t13).xyz * t18.x + t18.y * _t2.Sample(sampler_t2, t12).xyz + _t2.Sample(sampler_t2, t10).xyz * t18.z, _pad_cb0[8].xyz, t24);
        	float3 t27 = t0 * t1;
        	float t3 = 1 / length(t2);
        	float3 t28 = t2 * t3;
        	float4 t29;
        	if (_uCB4_0.x == 1) {
        		float3 t30 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t31 = max(0.25 * t30.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t32 = t30.yz * _uCB4_5.yz;
        		t29 = _t6.Sample(sampler_t6, float3(t31, t32));
        	} else {
        		t29 = 1;
        	}
        	float t33 = dot(i.texcoord1.xyz, t25);
        	float t34 = dot(i.texcoord2.xyz, t25);
        	float t35 = dot(i.texcoord3.xyz, t25);
        	float t36 = saturate(dot(_uCB2_46, t29));
        	t25 = normalize(float3(t33, t34, t35));
        	float3 t37 = reflect(-t28, t25);
        	float3 t38 = t36 * unity_ObjectToWorld[2].xyz;
        	float t39 = 1 - t26.y;
        	float3 t40;
        	if (_uCB3_2.w > 0) {
        		float3 t41 = normalize(t37);
        		float t42 = min(t41.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t41.z : (_uCB3_1.z - i.texcoord3.w) / t41.z, min(t41.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t41.y : (_uCB3_1.y - i.texcoord2.w) / t41.y, t41.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t41.x : (_uCB3_1.x - i.texcoord1.w) / t41.x));
        		t40 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t41 * t42;
        	} else {
        		t40 = t37;
        	}
        	float t43 = 6 * ((-0.699999988 * t39 + 1.70000005) * t39);
        	float4 t45 = _t4.SampleLevel(sampler_t4, t40, t43);
        	float3 t46 = t45.xyz;
        	float t44 = pow(_uCB3_3.w * (t45.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t47 = t44 * t45.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t48 = normalize(t37);
        			float t49 = min(t48.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t48.z : (_uCB3_5.z - i.texcoord3.w) / t48.z, min(t48.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t48.y : (_uCB3_5.y - i.texcoord2.w) / t48.y, t48.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t48.x : (_uCB3_5.x - i.texcoord1.w) / t48.x));
        			t37 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t48 * t49;
        		}
        		float4 t50 = _t5.SampleLevel(sampler_t5, t37, t43);
        		float t51 = pow(_uCB3_7.w * (t50.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t47 = lerp(t50.xyz * t51, t44 * t46, _uCB3_1.w);
        	}
        	float t52 = dot(t25, t28);
        	float t53 = 1 - abs(t52);
        	float t54 = t53 * t53;
        	float t55 = t53 * (t54 * t54);
        	float t56 = saturate(dot(_uCB2_0.xyz, t25));
        	float t57 = 1 - t56;
        	float t58 = t57 * t57;
        	float3 t59 = t26.x * (t0 * t1 - 0.0399999991) + 0.0399999991;
        	float t60 = max(t39 * t39, 0.00200000009);
        	float t61 = 1 / (t60 * t60 + 1);
        	float3 t62 = t2 * t3 + _uCB2_0.xyz;
        	float3 t63 = t62 * rsqrt(max(dot(t62, t62), 0.00100000005));
        	float t64 = saturate(dot(t25, t63));
        	float t65 = (t64 * (t60 * t60) - t64) * t64 + 1;
        	float t66 = t56 * (3.14159274 * (0.5 / (t56 * lerp(t60, 1, abs(t52)) + abs(t52) * lerp(t60, 1, t56) + 0.00000999999975) * (0.318309873 * (t60 * t60) / (t65 * t65 + 0.000000100000001)))) * (dot(t59, t59) != 0 ? 1.0 : 0);
        	float t67 = saturate(dot(_uCB2_0.xyz, t63));
        	float t68 = t67 * t67;
        	float t69 = dot((float2)t68, (float2)t39) - 0.5;
        	float t70 = t56 * ((t69 * t55 + 1) * (t69 * (t57 * (t58 * t58)) + 1));
        	float t71 = 1 - t67;
        	float t72 = t71 * t71;
        	float t73 = t71 * (t72 * t72);
        	float2 t74 = t26 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t75 = min(t74.y - t74.x + 1, 1);
        	return float4(t74.x * t27 * (t70 * t38) + t38 * t66 * lerp(t59, 1, t73) + t47 * t61 * lerp(t59, t75, t55), 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t4 = i.texcoord * _uCB0_9.xy + _uCB0_9.zw;
        	float t5 = -(float)sign(i.texcoord3.z);
        	float t6 = (float)sign(i.texcoord2.z);
        	float t7 = (float)sign(i.texcoord1.z);
        	float t8 = i.texcoord4.x * _uCB0_8.x;
        	float t9 = i.texcoord4.y * _uCB0_8.x;
        	float2 t10 = float2(t5 * t8, t9);
        	float t11 = i.texcoord4.z * _uCB0_8.x;
        	float2 t12 = float2(t6 * t8, t11);
        	float2 t13 = float2(t7 * t11, t9);
        	float3 t14 = _t1.Sample(sampler_t1, t4).xyw;
        	float2 t15 = 2 * float2(t14.x * t14.z, t14.y) - 1;
        	float3 t16 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _uCB0_8.y);
        	float t17 = t16.y + t16.x + t16.z + 0.00000999999975;
        	float3 t18 = t16 / t17;
        	float3 t19 = float3(i.texcoord1.z * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t12).x * _t0.Sample(sampler_t0, t12).w - 1) * _uCB0_8.z * t6 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t10).x * _t0.Sample(sampler_t0, t10).w - 1) * _uCB0_8.z * t5 + i.texcoord1.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t13).y - 1) * _uCB0_8.z + i.texcoord2.z) * t18.x + t18.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t10).y - 1) * _uCB0_8.z + i.texcoord2.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t13).x * _t0.Sample(sampler_t0, t13).w - 1) * _uCB0_8.z * t7 + i.texcoord3.z) * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t12).y - 1) * _uCB0_8.z + i.texcoord3.z) + i.texcoord3.z * t18.z);
        	float3 t20 = normalize(t19);
        	float2 t21 = i.texcoord1.xy * t20.x + i.texcoord2.xy * t20.y + i.texcoord3.xy * t20.z + t15;
        	float t22 = (i.texcoord1.z * t20.x + i.texcoord2.z * t20.y + i.texcoord3.z * t20.z) * sqrt(1 - min(dot(t15, t15), 1));
        	float2 t23 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _uCB0_13.x);
        	float t24 = saturate((t23.y + t23.x) * _uCB0_13.y);
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t25 = t0 * t1;
        	float3 t26 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float3 t27 = normalize(float3(t21, t22));
        	float2 t28 = saturate(_t3.Sample(sampler_t3, t13).xw * t18.x + t18.y * _t3.Sample(sampler_t3, t12).xw + _t3.Sample(sampler_t3, t10).xw * t18.z + _uCB0_13.zw);
        	float3 t2 = i.color.x * _uCB0_11.x * (_uCB0_10.xyz - 1) + 1;
        	float3 t29 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float3 t3 = lerp(_t2.Sample(sampler_t2, t13).xyz * t18.x + t18.y * _t2.Sample(sampler_t2, t12).xyz + _t2.Sample(sampler_t2, t10).xyz * t18.z, _uCB0_12.xyz, t24);
        	float3 t30 = t2 * t3;
        	float4 t31;
        	if (_uCB3_0.x == 1) {
        		float3 t32 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t33 = max(0.25 * t32.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t31 = _t5.Sample(sampler_t5, float3(t33, t32.yz));
        	} else {
        		t31 = 1;
        	}
        	float3 t34 = t28.x * (t2 * t3 - 0.0399999991) + 0.0399999991;
        	float t35 = dot(i.texcoord1, t27);
        	float t36 = dot(i.texcoord2, t27);
        	float t37 = dot(i.texcoord3, t27);
        	float3 t38 = normalize(float3(t35, t36, t37));
        	float t39 = dot(t38, t26);
        	float t40 = 1 - abs(t39);
        	float t41 = t40 * t40;
        	float t42 = saturate(dot(t38, t25));
        	float t43 = 1 - t42;
        	float t44 = t43 * t43;
        	float t45 = max((1 - t28.y) * (1 - t28.y), 0.00200000009);
        	float3 t46 = t0 * t1 + t26;
        	float3 t47 = t46 * rsqrt(max(dot(t46, t46), 0.00100000005));
        	float t48 = saturate(dot(t38, t47));
        	float t49 = (t48 * (t45 * t45) - t48) * t48 + 1;
        	float t50 = (dot(t34, t34) != 0 ? 1.0 : 0) * (t42 * (3.14159274 * (0.318309873 * (t45 * t45) / (t49 * t49 + 0.000000100000001) * (0.5 / (t42 * lerp(t45, 1, abs(t39)) + abs(t39) * lerp(t45, 1, t42) + 0.00000999999975)))));
        	float t51 = saturate(dot(t25, t47));
        	float t52 = t51 * (2 * t51) * (1 - t28.y) - 0.5;
        	float t53 = t42 * ((t52 * (t40 * (t41 * t41)) + 1) * (t52 * (t43 * (t44 * t44)) + 1));
        	float t54 = 1 - t51;
        	float t55 = t54 * t54;
        	float t56 = t54 * (t55 * t55);
        	float t57 = _t4.Sample(sampler_t4, dot(t29, t29)).x;
        	float t58 = saturate(dot(_pad_cb1[46], t31)) * t57;
        	float3 t59 = t58 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t28.x + 0.959999979) * t30 * (t53 * t59) + t59 * t50 * lerp(t34, 1, t56), 1);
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
        // 变体来源: Tri-Planar.p0.50.Vertex + Tri-Planar.p0.58.Fragment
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
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        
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
        
        	float2 t0 = float2(-(float)sign(i.texcoord3.z) * (i.texcoord1.w * _pad_cb0[4].x), i.texcoord2.w * _pad_cb0[4].x);
        	float3 t1 = i.color.x * _pad_cb0[7].x * (_pad_cb0[6].xyz - 1) + 1;
        	float2 t2 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float t3 = (float)sign(i.texcoord2.z);
        	float t4 = (float)sign(i.texcoord1.z);
        	float t5 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t6 = float2(t4 * t5, i.texcoord2.w * _pad_cb0[4].x);
        	float2 t7 = float2(i.texcoord1.w * _pad_cb0[4].x * t3, t5);
        	float3 t8 = _t1.Sample(sampler_t1, t2).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float3 t10 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t11 = t10.y + t10.x + t10.z + 0.00000999999975;
        	float3 t12 = t10 / t11;
        	float t13 = saturate(_t3.Sample(sampler_t3, t6).x * t12.x + t12.y * _t3.Sample(sampler_t3, t7).x + _t3.Sample(sampler_t3, t0).x * t12.z + _pad_cb0[9].z);
        	float t14 = -0.959999979 * t13 + 0.959999979;
        	float3 t15 = float3(i.texcoord1.z * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t7).x * _t0.Sample(sampler_t0, t7).w - 1) * _pad_cb0[4].z * t3 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t0).x * _t0.Sample(sampler_t0, t0).w - 1) * _pad_cb0[4].z * -(float)sign(i.texcoord3.z) + i.texcoord1.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t6).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t12.x + t12.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t0).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t6).x * _t0.Sample(sampler_t0, t6).w - 1) * _pad_cb0[4].z * t4 + i.texcoord3.z) * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t7).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t12.z);
        	float3 t16 = normalize(t15);
        	float2 t17 = i.texcoord1.xy * t16.x + i.texcoord2.xy * t16.y + i.texcoord3.xy * t16.z + t9;
        	float t18 = (i.texcoord1.z * t16.x + i.texcoord2.z * t16.y + i.texcoord3.z * t16.z) * sqrt(1 - min(dot(t9, t9), 1));
        	float3 t19 = normalize(float3(t17, t18));
        	float t20 = i.texcoord1.x * t19.x + i.texcoord1.y * t19.y + i.texcoord1.z * t19.z;
        	float t21 = i.texcoord2.x * t19.x + i.texcoord2.y * t19.y + i.texcoord2.z * t19.z;
        	float t22 = i.texcoord3.x * t19.x + i.texcoord3.y * t19.y + i.texcoord3.z * t19.z;
        	float3 t23 = normalize(float3(t20, t21, t22));
        	float2 t24 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[9].x);
        	float t25 = saturate((t24.y + t24.x) * _pad_cb0[9].y);
        	float3 t26 = lerp(_t2.Sample(sampler_t2, t6).xyz * t12.x + _t2.Sample(sampler_t2, t7).xyz * t12.y + _t2.Sample(sampler_t2, t0).xyz * t12.z, _pad_cb0[8].xyz, t25);
        	o.sv_target = float4(t14 * (t1 * t26), 1);
        	o.sv_target1 = float4(t13 * (t1 * t26 - 0.0399999991) + 0.0399999991, saturate(_t3.Sample(sampler_t3, t6).w * t12.x + t12.y * _t3.Sample(sampler_t3, t7).w + _t3.Sample(sampler_t3, t0).w * t12.z + _pad_cb0[9].w));
        	o.sv_target2 = float4(0.5 * t23 + 0.5, 1);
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
        // 变体来源: Tri-Planar.p0.62.Vertex + Tri-Planar.p0.68.Fragment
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
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = float2(-(float)sign(i.texcoord3.z) * (i.texcoord1.w * _pad_cb0[4].x), i.texcoord2.w * _pad_cb0[4].x);
        	float3 t1 = i.color.x * _pad_cb0[7].x * (_pad_cb0[6].xyz - 1) + 1;
        	float2 t2 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float t3 = (float)sign(i.texcoord2.z);
        	float t4 = (float)sign(i.texcoord1.z);
        	float t5 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t6 = float2(t4 * t5, i.texcoord2.w * _pad_cb0[4].x);
        	float2 t7 = float2(i.texcoord1.w * _pad_cb0[4].x * t3, t5);
        	float3 t8 = _t1.Sample(sampler_t1, t2).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float3 t10 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t11 = t10.y + t10.x + t10.z + 0.00000999999975;
        	float3 t12 = t10 / t11;
        	float t13 = saturate(_t3.Sample(sampler_t3, t6).x * t12.x + t12.y * _t3.Sample(sampler_t3, t7).x + _t3.Sample(sampler_t3, t0).x * t12.z + _pad_cb0[9].z);
        	float t14 = -0.959999979 * t13 + 0.959999979;
        	float3 t15 = float3(i.texcoord1.z * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t7).x * _t0.Sample(sampler_t0, t7).w - 1) * _pad_cb0[4].z * t3 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t0).x * _t0.Sample(sampler_t0, t0).w - 1) * _pad_cb0[4].z * -(float)sign(i.texcoord3.z) + i.texcoord1.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t6).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t12.x + t12.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t0).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t12.z, ((2 * _t0.Sample(sampler_t0, t6).x * _t0.Sample(sampler_t0, t6).w - 1) * _pad_cb0[4].z * t4 + i.texcoord3.z) * t12.x + t12.y * ((2 * _t0.Sample(sampler_t0, t7).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t12.z);
        	float3 t16 = normalize(t15);
        	float2 t17 = i.texcoord1.xy * t16.x + i.texcoord2.xy * t16.y + i.texcoord3.xy * t16.z + t9;
        	float t18 = (i.texcoord1.z * t16.x + i.texcoord2.z * t16.y + i.texcoord3.z * t16.z) * sqrt(1 - min(dot(t9, t9), 1));
        	float3 t19 = normalize(float3(t17, t18));
        	float t20 = i.texcoord1.x * t19.x + i.texcoord1.y * t19.y + i.texcoord1.z * t19.z;
        	float t21 = i.texcoord2.x * t19.x + i.texcoord2.y * t19.y + i.texcoord2.z * t19.z;
        	float t22 = i.texcoord3.x * t19.x + i.texcoord3.y * t19.y + i.texcoord3.z * t19.z;
        	float3 t23 = normalize(float3(t20, t21, t22));
        	float2 t24 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[9].x);
        	float t25 = saturate((t24.y + t24.x) * _pad_cb0[9].y);
        	float3 t26 = lerp(_t2.Sample(sampler_t2, t6).xyz * t12.x + _t2.Sample(sampler_t2, t7).xyz * t12.y + _t2.Sample(sampler_t2, t0).xyz * t12.z, _pad_cb0[8].xyz, t25);
        	o.sv_target = float4(t14 * (t1 * t26), 1);
        	o.sv_target1 = float4(t13 * (t1 * t26 - 0.0399999991) + 0.0399999991, saturate(_t3.Sample(sampler_t3, t6).w * t12.x + t12.y * _t3.Sample(sampler_t3, t7).w + _t3.Sample(sampler_t3, t0).w * t12.z + _pad_cb0[9].w));
        	o.sv_target2 = float4(0.5 * t23 + 0.5, 1);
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
