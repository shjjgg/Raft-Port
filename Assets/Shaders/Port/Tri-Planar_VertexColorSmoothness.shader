// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/Tri-Planar_VertexColorSmoothness"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicSmoothness ("Metallic/Smoothness", 2D) = "black" {}
    _Metallic ("Metallic", Color) = (0,0,1,0)
    _Smoothness_Add ("Smoothness_Add", Color) = (0,0,1,0)
    _VColorSmoothness ("VColor Smoothness", Color) = (0,0,1,0)
    _VCollorMetallic ("VCollor Metallic", Color) = (0,0,1,0)
    _Normal ("Normal", 2D) = "bump" {}
    _Tiling ("Tiling", Float) = 1
    _TriplanarFalloff ("Triplanar Falloff", Float) = 1
    _NormalBase ("NormalBase", 2D) = "bump" {}
    _SquareGradient ("SquareGradient", Color) = (0,0,3,0)
    _SquareGradient_Color ("SquareGradient_Color", Float) = 1
    _SquareGradient_Depth ("SquareGradient_Depth", Color) = (3,1,10,0)
    _VColorIntensity ("VColor Intensity", Color) = (0,0,1,0)
    _VColorMultiply ("VColor Multiply", Color) = (0,0,1,0)
    _VColorAdd ("VColor Add", Color) = (0,0,1,0)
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
        // 变体来源: Tri-Planar_VertexColorSmoothness.p0.0.Vertex + Tri-Planar_VertexColorSmoothness.p0.16.Fragment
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
        SamplerState sampler_t3;
        SamplerState sampler_t0;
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
        	float2 t3 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t4 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[6].x);
        	float t5 = -(float)sign(i.texcoord3.z);
        	float t6 = (float)sign(i.texcoord2.z);
        	float t7 = (float)sign(i.texcoord1.z);
        	float t8 = i.texcoord1.w * _pad_cb0[4].x;
        	float t9 = i.texcoord2.w * _pad_cb0[4].x;
        	float t10 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t11 = float2(t6 * t8, t10);
        	float2 t12 = float2(t7 * t10, t9);
        	float3 t13 = _t1.Sample(sampler_t1, t3).xyw;
        	float2 t14 = 2 * float2(t13.x * t13.z, t13.y) - 1;
        	float3 t15 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t16 = t15.y + t15.x + t15.z + 0.00000999999975;
        	float3 t17 = t15 / t16;
        	float2 t24 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[8].x);
        	float t25 = saturate((t24.y + t24.x) * _pad_cb0[8].y);
        	float2 t0 = float2(t5 * t8, t9);
        	float t18 = saturate(_t3.Sample(sampler_t3, t12).x * t17.x + t17.y * _t3.Sample(sampler_t3, t11).x + _t3.Sample(sampler_t3, t0).x * t17.z + _pad_cb0[8].w);
        	float3 t19 = float3(i.texcoord1.z * t17.x + t17.y * ((2 * _t0.Sample(sampler_t0, t11).x * _t0.Sample(sampler_t0, t11).w - 1) * _pad_cb0[4].z * t6 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t0).x * _t0.Sample(sampler_t0, t0).w - 1) * _pad_cb0[4].z * t5 + i.texcoord1.z) * t17.z, ((2 * _t0.Sample(sampler_t0, t12).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t17.x + t17.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t0).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t17.z, ((2 * _t0.Sample(sampler_t0, t12).x * _t0.Sample(sampler_t0, t12).w - 1) * _pad_cb0[4].z * t7 + i.texcoord3.z) * t17.x + t17.y * ((2 * _t0.Sample(sampler_t0, t11).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t17.z);
        	float3 t20 = normalize(t19);
        	float2 t21 = i.texcoord1.xy * t20.x + i.texcoord2.xy * t20.y + i.texcoord3.xy * t20.z + t14;
        	float t22 = (i.texcoord1.z * t20.x + i.texcoord2.z * t20.y + i.texcoord3.z * t20.z) * sqrt(1 - min(dot(t14, t14), 1));
        	float t23 = saturate(_t3.Sample(sampler_t3, t12).w * t17.x + t17.y * _t3.Sample(sampler_t3, t11).w + _t3.Sample(sampler_t3, t0).w * t17.z + _pad_cb0[9].y);
        	float3 t26 = lerp(_t2.Sample(sampler_t2, t12).xyz * t17.x + t17.y * _t2.Sample(sampler_t2, t11).xyz + _t2.Sample(sampler_t2, t0).xyz * t17.z, _pad_cb0[7].xyz, t25);
        	float3 t27 = lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[6].y) + t26;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t28 = (1 - _pad_cb0[9].x) * (-i.color.x * t18 + t18) + t18 * i.color.x;
        	float3 t29 = normalize(float3(t21, t22));
        	float3 t30 = (1 - _pad_cb0[8].z) * (-t4 * t27 + t26) + t4 * t27;
        	float t2 = 1 / length(t1);
        	float4 t31 = float4(t2 * t1, (1 - _pad_cb0[9].z) * (-i.color.x * t23 + t23) + t23 * i.color.x);
        	float4 t32;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t33 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t34 = max(0.25 * t33.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t35 = t33.yz * _pad_cb4[5].yz;
        		t32 = _t6.Sample(sampler_t6, float3(t34, t35));
        	} else {
        		t32 = 1;
        	}
        	float t36 = dot(i.texcoord1.xyz, t29);
        	float t37 = dot(i.texcoord2.xyz, t29);
        	float t38 = dot(i.texcoord3.xyz, t29);
        	float t39 = saturate(dot(_pad_cb2[46], t32));
        	t29 = normalize(float3(t36, t37, t38));
        	float t40 = 1 - t31.w;
        	float3 t41 = t39 * _pad_cb0[2].xyz;
        	float3 t42 = reflect(-t31.xyz, t29);
        	float3 t43;
        	if (_pad_cb3[2].w > 0) {
        		float3 t44 = normalize(t42);
        		float t45 = min(t44.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t44.z : (_pad_cb3[1].z - i.texcoord3.w) / t44.z, min(t44.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t44.y : (_pad_cb3[1].y - i.texcoord2.w) / t44.y, t44.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t44.x : (_pad_cb3[1].x - i.texcoord1.w) / t44.x));
        		t43 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t44 * t45;
        	} else {
        		t43 = t42;
        	}
        	float t46 = 6 * ((-0.699999988 * t40 + 1.70000005) * t40);
        	float4 t48 = _t4.SampleLevel(sampler_t4, t43, t46);
        	float3 t49 = t48.xyz;
        	float t47 = pow(_pad_cb3[3].w * (t48.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t50 = t47 * t48.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t51 = normalize(t42);
        			float t52 = min(t51.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t51.z : (_pad_cb3[5].z - i.texcoord3.w) / t51.z, min(t51.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t51.y : (_pad_cb3[5].y - i.texcoord2.w) / t51.y, t51.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t51.x : (_pad_cb3[5].x - i.texcoord1.w) / t51.x));
        			t42 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t51 * t52;
        		}
        		float4 t53 = _t5.SampleLevel(sampler_t5, t42, t46);
        		float t54 = pow(_pad_cb3[7].w * (t53.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t50 = lerp(t53.xyz * t54, t47 * t49, _pad_cb3[1].w);
        	}
        	float t55 = dot(t29, t31.xyz);
        	float t56 = 1 - abs(t55);
        	float t57 = t56 * t56;
        	float t58 = t56 * (t57 * t57);
        	float t59 = saturate(dot(_WorldSpaceLightPos0.xyz, t29));
        	float t60 = 1 - t59;
        	float t61 = t60 * t60;
        	float t62 = max(t40 * t40, 0.00200000009);
        	float t63 = 1 / (t62 * t62 + 1);
        	float3 t64 = t28 * (t30 - 0.0399999991) + 0.0399999991;
        	float3 t65 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t66 = t65 * rsqrt(max(dot(t65, t65), 0.00100000005));
        	float t67 = saturate(dot(t29, t66));
        	float t68 = (t67 * (t62 * t62) - t67) * t67 + 1;
        	float t69 = max(t59 * (3.14159274 * (0.5 / (t59 * lerp(t62, 1, abs(t55)) + abs(t55) * lerp(t62, 1, t59) + 0.00000999999975) * (0.318309873 * (t62 * t62) / (t68 * t68 + 0.000000100000001)))), 0) * (dot(t64, t64) != 0 ? 1.0 : 0);
        	float t70 = saturate(dot(_WorldSpaceLightPos0.xyz, t66));
        	float t71 = t70 * (2 * t70) * t40 - 0.5;
        	float t72 = t59 * ((t71 * t58 + 1) * (t71 * (t60 * (t61 * t61)) + 1));
        	float t73 = 1 - t70;
        	float t74 = t73 * t73;
        	float t75 = t73 * (t74 * t74);
        	float t76 = -0.959999979 * t28 + 0.959999979;
        	float t77 = saturate(t31.w - t76 + 1);
        	return float4(t76 * t30 * (t72 * t41) + t41 * t69 * lerp(t64, 1, t75) + t50 * t63 * lerp(t64, t77, t58), 1);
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
        // 变体来源: Tri-Planar_VertexColorSmoothness.p0.20.Vertex + Tri-Planar_VertexColorSmoothness.p0.37.Fragment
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
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t6;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t4 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[6].x);
        	float t5 = -(float)sign(i.texcoord3.z);
        	float t6 = (float)sign(i.texcoord2.z);
        	float t7 = (float)sign(i.texcoord1.z);
        	float t8 = i.texcoord1.w * _pad_cb0[4].x;
        	float t9 = i.texcoord2.w * _pad_cb0[4].x;
        	float t10 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t11 = float2(t6 * t8, t10);
        	float2 t12 = float2(t7 * t10, t9);
        	float3 t13 = _t1.Sample(sampler_t1, t3).xyw;
        	float2 t14 = 2 * float2(t13.x * t13.z, t13.y) - 1;
        	float3 t15 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t16 = t15.y + t15.x + t15.z + 0.00000999999975;
        	float3 t17 = t15 / t16;
        	float2 t24 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[8].x);
        	float t25 = saturate((t24.y + t24.x) * _pad_cb0[8].y);
        	float2 t0 = float2(t5 * t8, t9);
        	float t18 = saturate(_t3.Sample(sampler_t3, t12).x * t17.x + t17.y * _t3.Sample(sampler_t3, t11).x + _t3.Sample(sampler_t3, t0).x * t17.z + _pad_cb0[8].w);
        	float3 t19 = float3(i.texcoord1.z * t17.x + t17.y * ((2 * _t0.Sample(sampler_t0, t11).x * _t0.Sample(sampler_t0, t11).w - 1) * _pad_cb0[4].z * t6 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t0).x * _t0.Sample(sampler_t0, t0).w - 1) * _pad_cb0[4].z * t5 + i.texcoord1.z) * t17.z, ((2 * _t0.Sample(sampler_t0, t12).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t17.x + t17.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t0).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t17.z, ((2 * _t0.Sample(sampler_t0, t12).x * _t0.Sample(sampler_t0, t12).w - 1) * _pad_cb0[4].z * t7 + i.texcoord3.z) * t17.x + t17.y * ((2 * _t0.Sample(sampler_t0, t11).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t17.z);
        	float3 t20 = normalize(t19);
        	float2 t21 = i.texcoord1.xy * t20.x + i.texcoord2.xy * t20.y + i.texcoord3.xy * t20.z + t14;
        	float t22 = (i.texcoord1.z * t20.x + i.texcoord2.z * t20.y + i.texcoord3.z * t20.z) * sqrt(1 - min(dot(t14, t14), 1));
        	float t23 = saturate(_t3.Sample(sampler_t3, t12).w * t17.x + t17.y * _t3.Sample(sampler_t3, t11).w + _t3.Sample(sampler_t3, t0).w * t17.z + _pad_cb0[9].y);
        	float3 t26 = lerp(_t2.Sample(sampler_t2, t12).xyz * t17.x + t17.y * _t2.Sample(sampler_t2, t11).xyz + _t2.Sample(sampler_t2, t0).xyz * t17.z, _pad_cb0[7].xyz, t25);
        	float3 t27 = lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[6].y) + t26;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t28 = (1 - _pad_cb0[9].x) * (-i.color.x * t18 + t18) + t18 * i.color.x;
        	float3 t29 = normalize(float3(t21, t22));
        	float3 t30 = (1 - _pad_cb0[8].z) * (-t4 * t27 + t26) + t4 * t27;
        	float t2 = 1 / length(t1);
        	float4 t31 = float4(t2 * t1, (1 - _pad_cb0[9].z) * (-i.color.x * t23 + t23) + t23 * i.color.x);
        	float4 t32;
        	if (_uCB4_0.x == 1) {
        		float3 t33 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t34 = max(0.25 * t33.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t35 = t33.yz * _uCB4_5.yz;
        		t32 = _t6.Sample(sampler_t6, float3(t34, t35));
        	} else {
        		t32 = 1;
        	}
        	float t36 = dot(i.texcoord1.xyz, t29);
        	float t37 = dot(i.texcoord2.xyz, t29);
        	float t38 = dot(i.texcoord3.xyz, t29);
        	float t39 = saturate(dot(_uCB2_46, t32));
        	t29 = normalize(float3(t36, t37, t38));
        	float t40 = 1 - t31.w;
        	float3 t41 = t39 * unity_ObjectToWorld[2].xyz;
        	float3 t42 = reflect(-t31.xyz, t29);
        	float3 t43;
        	if (_uCB3_2.w > 0) {
        		float3 t44 = normalize(t42);
        		float t45 = min(t44.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t44.z : (_uCB3_1.z - i.texcoord3.w) / t44.z, min(t44.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t44.y : (_uCB3_1.y - i.texcoord2.w) / t44.y, t44.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t44.x : (_uCB3_1.x - i.texcoord1.w) / t44.x));
        		t43 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t44 * t45;
        	} else {
        		t43 = t42;
        	}
        	float t46 = 6 * ((-0.699999988 * t40 + 1.70000005) * t40);
        	float4 t48 = _t4.SampleLevel(sampler_t4, t43, t46);
        	float3 t49 = t48.xyz;
        	float t47 = pow(_uCB3_3.w * (t48.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t50 = t47 * t48.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t51 = normalize(t42);
        			float t52 = min(t51.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t51.z : (_uCB3_5.z - i.texcoord3.w) / t51.z, min(t51.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t51.y : (_uCB3_5.y - i.texcoord2.w) / t51.y, t51.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t51.x : (_uCB3_5.x - i.texcoord1.w) / t51.x));
        			t42 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t51 * t52;
        		}
        		float4 t53 = _t5.SampleLevel(sampler_t5, t42, t46);
        		float t54 = pow(_uCB3_7.w * (t53.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t50 = lerp(t53.xyz * t54, t47 * t49, _uCB3_1.w);
        	}
        	float t55 = dot(t29, t31.xyz);
        	float t56 = 1 - abs(t55);
        	float t57 = t56 * t56;
        	float t58 = t56 * (t57 * t57);
        	float t59 = saturate(dot(_uCB2_0.xyz, t29));
        	float t60 = 1 - t59;
        	float t61 = t60 * t60;
        	float t62 = max(t40 * t40, 0.00200000009);
        	float t63 = 1 / (t62 * t62 + 1);
        	float3 t64 = t28 * (t30 - 0.0399999991) + 0.0399999991;
        	float3 t65 = t1 * t2 + _uCB2_0.xyz;
        	float3 t66 = t65 * rsqrt(max(dot(t65, t65), 0.00100000005));
        	float t67 = saturate(dot(t29, t66));
        	float t68 = (t67 * (t62 * t62) - t67) * t67 + 1;
        	float t69 = max(t59 * (3.14159274 * (0.5 / (t59 * lerp(t62, 1, abs(t55)) + abs(t55) * lerp(t62, 1, t59) + 0.00000999999975) * (0.318309873 * (t62 * t62) / (t68 * t68 + 0.000000100000001)))), 0) * (dot(t64, t64) != 0 ? 1.0 : 0);
        	float t70 = saturate(dot(_uCB2_0.xyz, t66));
        	float t71 = t70 * t70;
        	float t72 = dot((float2)t71, (float2)t40) - 0.5;
        	float t73 = t59 * ((t72 * t58 + 1) * (t72 * (t60 * (t61 * t61)) + 1));
        	float t74 = 1 - t70;
        	float t75 = t74 * t74;
        	float t76 = t74 * (t75 * t75);
        	float t77 = -0.959999979 * t28 + 0.959999979;
        	float t78 = saturate(t31.w - t77 + 1);
        	return float4(t77 * t30 * (t73 * t41) + t41 * t69 * lerp(t64, 1, t76) + t50 * t63 * lerp(t64, t78, t58), 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_9.xy + _uCB0_9.zw;
        	float3 t4 = lerp(i.color.xyz, i.color.w, 1 - _uCB0_10.x);
        	float t5 = -(float)sign(i.texcoord3.z);
        	float t6 = (float)sign(i.texcoord2.z);
        	float t7 = (float)sign(i.texcoord1.z);
        	float t8 = i.texcoord4.x * _uCB0_8.x;
        	float t9 = i.texcoord4.y * _uCB0_8.x;
        	float t10 = i.texcoord4.z * _uCB0_8.x;
        	float2 t11 = float2(t6 * t8, t10);
        	float2 t12 = float2(t7 * t10, t9);
        	float3 t13 = _t1.Sample(sampler_t1, t3).xyw;
        	float2 t14 = 2 * float2(t13.x * t13.z, t13.y) - 1;
        	float3 t15 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _uCB0_8.y);
        	float t16 = t15.y + t15.x + t15.z + 0.00000999999975;
        	float3 t17 = t15 / t16;
        	float2 t24 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _uCB0_12.x);
        	float t25 = saturate((t24.y + t24.x) * _uCB0_12.y);
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t28 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float2 t2 = float2(t5 * t8, t9);
        	float t18 = saturate(_t3.Sample(sampler_t3, t12).x * t17.x + t17.y * _t3.Sample(sampler_t3, t11).x + _t3.Sample(sampler_t3, t2).x * t17.z + _uCB0_12.w);
        	float t19 = saturate(_t3.Sample(sampler_t3, t12).w * t17.x + t17.y * _t3.Sample(sampler_t3, t11).w + _t3.Sample(sampler_t3, t2).w * t17.z + _uCB0_13.y);
        	float3 t20 = float3(i.texcoord1.z * t17.x + t17.y * ((2 * _t0.Sample(sampler_t0, t11).x * _t0.Sample(sampler_t0, t11).w - 1) * _uCB0_8.z * t6 + i.texcoord1.z) + ((2 * _t0.Sample(sampler_t0, t2).x * _t0.Sample(sampler_t0, t2).w - 1) * _uCB0_8.z * t5 + i.texcoord1.z) * t17.z, ((2 * _t0.Sample(sampler_t0, t12).y - 1) * _uCB0_8.z + i.texcoord2.z) * t17.x + t17.y * i.texcoord2.z + ((2 * _t0.Sample(sampler_t0, t2).y - 1) * _uCB0_8.z + i.texcoord2.z) * t17.z, ((2 * _t0.Sample(sampler_t0, t12).x * _t0.Sample(sampler_t0, t12).w - 1) * _uCB0_8.z * t7 + i.texcoord3.z) * t17.x + t17.y * ((2 * _t0.Sample(sampler_t0, t11).y - 1) * _uCB0_8.z + i.texcoord3.z) + i.texcoord3.z * t17.z);
        	float3 t21 = normalize(t20);
        	float2 t22 = i.texcoord1.xy * t21.x + i.texcoord2.xy * t21.y + i.texcoord3.xy * t21.z + t14;
        	float t23 = (i.texcoord1.z * t21.x + i.texcoord2.z * t21.y + i.texcoord3.z * t21.z) * sqrt(1 - min(dot(t14, t14), 1));
        	float3 t26 = lerp(_t2.Sample(sampler_t2, t12).xyz * t17.x + t17.y * _t2.Sample(sampler_t2, t11).xyz + _t2.Sample(sampler_t2, t2).xyz * t17.z, _uCB0_11.xyz, t25);
        	float3 t27 = lerp(i.color.xyz, 1 - i.color.w, 1 - _uCB0_10.y) + t26;
        	float4 t29 = float4(t1 * t0, (1 - _uCB0_13.x) * (-i.color.x * t18 + t18) + t18 * i.color.x);
        	float4 t30 = float4(normalize(_pad_cb0[4].xyz - i.texcoord4), (1 - _uCB0_13.z) * (-i.color.x * t19 + t19) + t19 * i.color.x);
        	float3 t31 = normalize(float3(t22, t23));
        	float3 t32 = (1 - _uCB0_12.z) * (-t4 * t27 + t26) + t4 * t27;
        	float4 t33;
        	if (_uCB3_0.x == 1) {
        		float3 t34 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t35 = max(0.25 * t34.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t33 = _t5.Sample(sampler_t5, float3(t35, t34.yz));
        	} else {
        		t33 = 1;
        	}
        	float t36 = dot(i.texcoord1, t31);
        	float t37 = dot(i.texcoord2, t31);
        	float t38 = dot(i.texcoord3, t31);
        	float3 t39 = normalize(float3(t36, t37, t38));
        	float t40 = dot(t39, t30.xyz);
        	float t41 = 1 - abs(t40);
        	float t42 = t41 * t41;
        	float t43 = saturate(dot(t39, t29.xyz));
        	float t44 = 1 - t43;
        	float t45 = t44 * t44;
        	float t46 = max((1 - t30.w) * (1 - t30.w), 0.00200000009);
        	float3 t47 = t29.w * (t32 - 0.0399999991) + 0.0399999991;
        	float3 t48 = t0 * t1 + t30.xyz;
        	float3 t49 = t48 * rsqrt(max(dot(t48, t48), 0.00100000005));
        	float t50 = saturate(dot(t39, t49));
        	float t51 = (t50 * (t46 * t46) - t50) * t50 + 1;
        	float t52 = (dot(t47, t47) != 0 ? 1.0 : 0) * max(t43 * (3.14159274 * (0.318309873 * (t46 * t46) / (t51 * t51 + 0.000000100000001) * (0.5 / (t43 * lerp(t46, 1, abs(t40)) + abs(t40) * lerp(t46, 1, t43) + 0.00000999999975)))), 0);
        	float t53 = saturate(dot(t29.xyz, t49));
        	float t54 = t53 * (2 * t53) * (1 - t30.w) - 0.5;
        	float t55 = t43 * ((t54 * (t41 * (t42 * t42)) + 1) * (t54 * (t44 * (t45 * t45)) + 1));
        	float t56 = 1 - t53;
        	float t57 = t56 * t56;
        	float t58 = t56 * (t57 * t57);
        	float t59 = _t4.Sample(sampler_t4, dot(t28, t28)).x;
        	float t60 = saturate(dot(_pad_cb1[46], t33)) * t59;
        	float3 t61 = t60 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t29.w + 0.959999979) * t32 * (t55 * t61) + t61 * t52 * lerp(t47, 1, t58), 1);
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
        // 变体来源: Tri-Planar_VertexColorSmoothness.p0.50.Vertex + Tri-Planar_VertexColorSmoothness.p0.58.Fragment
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
        
        	float t0 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t1 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t2 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[6].x);
        	float t3 = -(float)sign(i.texcoord3.z);
        	float t4 = (float)sign(i.texcoord2.z);
        	float t5 = (float)sign(i.texcoord1.z);
        	float t6 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t7 = float2(t5 * t6, i.texcoord2.w * _pad_cb0[4].x);
        	float t8 = i.texcoord1.w * _pad_cb0[4].x;
        	float2 t9 = float2(t8 * t4, t6);
        	float t10 = t3 * t8;
        	float3 t11 = _t0.Sample(sampler_t0, float2(t10, t0)).xyw;
        	float3 t12 = _t1.Sample(sampler_t1, t1).xyw;
        	float2 t13 = 2 * float2(t12.x * t12.z, t12.y) - 1;
        	float3 t14 = _t2.Sample(sampler_t2, float2(t10, t0)).xyz;
        	float2 t15 = _t3.Sample(sampler_t3, float2(t10, t0)).xw;
        	float3 t16 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t17 = t16.y + t16.x + t16.z + 0.00000999999975;
        	float3 t18 = t16 / t17;
        	float t19 = saturate(_t3.Sample(sampler_t3, t7).x * t18.x + t18.y * _t3.Sample(sampler_t3, t9).x + t15.x * t18.z + _pad_cb0[8].w);
        	float t20 = (1 - _pad_cb0[9].x) * (-i.color.x * t19 + t19) + t19 * i.color.x;
        	float t21 = -0.959999979 * t20 + 0.959999979;
        	float t22 = saturate(_t3.Sample(sampler_t3, t7).w * t18.x + t18.y * _t3.Sample(sampler_t3, t9).w + t15.y * t18.z + _pad_cb0[9].y);
        	float3 t23 = float3(i.texcoord1.z * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t9).x * _t0.Sample(sampler_t0, t9).w - 1) * _pad_cb0[4].z * t4 + i.texcoord1.z) + ((2 * t11.x * t11.z - 1) * _pad_cb0[4].z * t3 + i.texcoord1.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t7).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.x + t18.y * i.texcoord2.z + ((2 * t11.y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t7).x * _t0.Sample(sampler_t0, t7).w - 1) * _pad_cb0[4].z * t5 + i.texcoord3.z) * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t9).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t18.z);
        	float3 t24 = normalize(t23);
        	float2 t25 = i.texcoord1.xy * t24.x + i.texcoord2.xy * t24.y + i.texcoord3.xy * t24.z + t13;
        	float t26 = (i.texcoord1.z * t24.x + i.texcoord2.z * t24.y + i.texcoord3.z * t24.z) * sqrt(1 - min(dot(t13, t13), 1));
        	float3 t27 = normalize(float3(t25, t26));
        	float t28 = i.texcoord1.x * t27.x + i.texcoord1.y * t27.y + i.texcoord1.z * t27.z;
        	float t29 = i.texcoord2.x * t27.x + i.texcoord2.y * t27.y + i.texcoord2.z * t27.z;
        	float t30 = i.texcoord3.x * t27.x + i.texcoord3.y * t27.y + i.texcoord3.z * t27.z;
        	float3 t31 = normalize(float3(t28, t29, t30));
        	float2 t32 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[8].x);
        	float t33 = saturate((t32.y + t32.x) * _pad_cb0[8].y);
        	float3 t34 = lerp(_t2.Sample(sampler_t2, t7).xyz * t18.x + _t2.Sample(sampler_t2, t9).xyz * t18.y + t14 * t18.z, _pad_cb0[7].xyz, t33);
        	float3 t35 = lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[6].y) + t34;
        	float3 t36 = (1 - _pad_cb0[8].z) * (-t2 * t35 + t34) + t35 * t2;
        	o.sv_target = float4(t36 * t21, 1);
        	o.sv_target1 = float4(t20 * (t36 - 0.0399999991) + 0.0399999991, (1 - _pad_cb0[9].z) * (-i.color.x * t22 + t22) + t22 * i.color.x);
        	o.sv_target2 = float4(0.5 * t31 + 0.5, 1);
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
        // 变体来源: Tri-Planar_VertexColorSmoothness.p0.62.Vertex + Tri-Planar_VertexColorSmoothness.p0.68.Fragment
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
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float t0 = i.texcoord2.w * _pad_cb0[4].x;
        	float2 t1 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t2 = lerp(i.color.xyz, i.color.w, 1 - _pad_cb0[6].x);
        	float t3 = -(float)sign(i.texcoord3.z);
        	float t4 = (float)sign(i.texcoord2.z);
        	float t5 = (float)sign(i.texcoord1.z);
        	float t6 = i.texcoord3.w * _pad_cb0[4].x;
        	float2 t7 = float2(t5 * t6, i.texcoord2.w * _pad_cb0[4].x);
        	float t8 = i.texcoord1.w * _pad_cb0[4].x;
        	float2 t9 = float2(t8 * t4, t6);
        	float t10 = t3 * t8;
        	float3 t11 = _t0.Sample(sampler_t0, float2(t10, t0)).xyw;
        	float3 t12 = _t1.Sample(sampler_t1, t1).xyw;
        	float2 t13 = 2 * float2(t12.x * t12.z, t12.y) - 1;
        	float3 t14 = _t2.Sample(sampler_t2, float2(t10, t0)).xyz;
        	float2 t15 = _t3.Sample(sampler_t3, float2(t10, t0)).xw;
        	float3 t16 = pow(abs(float3(i.texcoord1.z, i.texcoord2.z, i.texcoord3.z)), _pad_cb0[4].y);
        	float t17 = t16.y + t16.x + t16.z + 0.00000999999975;
        	float3 t18 = t16 / t17;
        	float t19 = saturate(_t3.Sample(sampler_t3, t7).x * t18.x + t18.y * _t3.Sample(sampler_t3, t9).x + t15.x * t18.z + _pad_cb0[8].w);
        	float t20 = (1 - _pad_cb0[9].x) * (-i.color.x * t19 + t19) + t19 * i.color.x;
        	float t21 = -0.959999979 * t20 + 0.959999979;
        	float t22 = saturate(_t3.Sample(sampler_t3, t7).w * t18.x + t18.y * _t3.Sample(sampler_t3, t9).w + t15.y * t18.z + _pad_cb0[9].y);
        	float3 t23 = float3(i.texcoord1.z * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t9).x * _t0.Sample(sampler_t0, t9).w - 1) * _pad_cb0[4].z * t4 + i.texcoord1.z) + ((2 * t11.x * t11.z - 1) * _pad_cb0[4].z * t3 + i.texcoord1.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t7).y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.x + t18.y * i.texcoord2.z + ((2 * t11.y - 1) * _pad_cb0[4].z + i.texcoord2.z) * t18.z, ((2 * _t0.Sample(sampler_t0, t7).x * _t0.Sample(sampler_t0, t7).w - 1) * _pad_cb0[4].z * t5 + i.texcoord3.z) * t18.x + t18.y * ((2 * _t0.Sample(sampler_t0, t9).y - 1) * _pad_cb0[4].z + i.texcoord3.z) + i.texcoord3.z * t18.z);
        	float3 t24 = normalize(t23);
        	float2 t25 = i.texcoord1.xy * t24.x + i.texcoord2.xy * t24.y + i.texcoord3.xy * t24.z + t13;
        	float t26 = (i.texcoord1.z * t24.x + i.texcoord2.z * t24.y + i.texcoord3.z * t24.z) * sqrt(1 - min(dot(t13, t13), 1));
        	float3 t27 = normalize(float3(t25, t26));
        	float t28 = i.texcoord1.x * t27.x + i.texcoord1.y * t27.y + i.texcoord1.z * t27.z;
        	float t29 = i.texcoord2.x * t27.x + i.texcoord2.y * t27.y + i.texcoord2.z * t27.z;
        	float t30 = i.texcoord3.x * t27.x + i.texcoord3.y * t27.y + i.texcoord3.z * t27.z;
        	float3 t31 = normalize(float3(t28, t29, t30));
        	float2 t32 = pow((2 * i.texcoord - 1) * (2 * i.texcoord - 1), _pad_cb0[8].x);
        	float t33 = saturate((t32.y + t32.x) * _pad_cb0[8].y);
        	float3 t34 = lerp(_t2.Sample(sampler_t2, t7).xyz * t18.x + _t2.Sample(sampler_t2, t9).xyz * t18.y + t14 * t18.z, _pad_cb0[7].xyz, t33);
        	float3 t35 = lerp(i.color.xyz, 1 - i.color.w, 1 - _pad_cb0[6].y) + t34;
        	float3 t36 = (1 - _pad_cb0[8].z) * (-t2 * t35 + t34) + t35 * t2;
        	o.sv_target = float4(t36 * t21, 1);
        	o.sv_target1 = float4(t20 * (t36 - 0.0399999991) + 0.0399999991, (1 - _pad_cb0[9].z) * (-i.color.x * t22 + t22) + t22 * i.color.x);
        	o.sv_target2 = float4(0.5 * t31 + 0.5, 1);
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
