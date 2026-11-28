Shader "Raft/Port/BlockPaint"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRPaintMaskGSmoothnessA ("Metallic(R) PaintMask(G) Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _Emission ("Emission", 2D) = "black" {}
    _EmissionMultiplier ("EmissionMultiplier", Float) = 1
    _EmissionSwitch ("EmissionSwitch", Color) = (1,0,1,0)
    _Side1_Base ("Side1_Base", Float) = 1
    _Side1_Pattern ("Side1_Pattern", Float) = 1
    _Side2_Base ("Side2_Base", Float) = 0
    _Side2_Pattern ("Side2_Pattern", Float) = 0
    _PaintSide ("PaintSide", Color) = (0,0,3,0)
    _DecoPaintSelect ("DecoPaintSelect", Color) = (0,0,3,0)
    _PatternArray ("PatternArray", 2D) = "black" {}
    _Pattern_Index1 ("Pattern_Index1", Color) = (0,0,7,0)
    _Pattern_Index2 ("Pattern_Index2", Color) = (0,0,7,0)
    _TriplanarFalloff ("TriplanarFalloff", Float) = 1
    _Pattern1_Masked ("Pattern1_Masked", Color) = (1,0,1,0)
    _Pattern2_Masked ("Pattern2_Masked", Color) = (1,0,1,0)
    _Pattern1_MaskFlip ("Pattern1_MaskFlip", Color) = (1,0,1,0)
    _Pattern2_MaskFlip ("Pattern2_MaskFlip", Color) = (1,0,1,0)
    _GreenChannelMultiply ("GreenChannelMultiply", Color) = (0,0,0.5,0)
    _RedChannelMultiply ("RedChannelMultiply", Color) = (0,0,0.5,0)
    _WindSpeed ("WindSpeed", Color) = (0,0,1,0)
    _Waves ("Waves", Color) = (4.77488,0,10,0)
    _YMultiplier ("Y Multiplier", Color) = (0.5,0,1,0)
    _XMultiplier ("X Multiplier", Color) = (0.5,0,1,0)
    _ZMultiplier ("Z Multiplier", Color) = (0.5,0,1,0)
    _UVSwitch ("UVSwitch", Float) = 1
    _UV_VertexPos_Switch ("UV_VertexPos_Switch", Float) = 0
    _BuildingEmission ("BuildingEmission", Float) = 0
    _Destroy_Overlay ("Destroy_Overlay", Color) = (0,0,1,0)
    _PaintMaskOverride ("PaintMaskOverride", Color) = (0,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" }
    LOD 200
    Pass
    {
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag

        float _UV_VertexPos_Switch;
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
        Texture2DArray<float> _t7;
        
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
                SamplerState sampler_t2;
                SamplerState sampler_t3;
                SamplerState sampler_t7;
                SamplerState sampler_t6;
                SamplerState sampler_t4;
                SamplerState sampler_t5;
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        // 未在 Unity 元数据覆盖到的常量：按 slot/dword 偏移占位，不猜名字
        float4 _uCB4_6;
        float4 _uCB4_7;
        float4 _uCB5_0;
        float4 _uCB5_1;
        float4 _uCB5_2;
        float4 _uCB5_3;
        float4 _uCB5_4;
        float4 _uCB5_5;
        float4 _uCB5_6;
        float4 _uCB6_0;
        float4 _uCB6_1;
        float4 _uCB6_2;
        float4 _uCB6_3;
        float4 _uCB6_4;
        float4 _uCB6_5;
        float4 _uCB6_6;
        float4 _uCB6_7;
        // ---- vertex ----
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_7.y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].y), i.position.y, _pad_cb0[4].x) + 1000 * length(float3(_pad_cb2[0].x, _pad_cb2[1].x, _pad_cb2[2].x))) * _uCB4_6.y)) - 1;
        	float3 t2 = t1 * float3(_pad_cb0[5].x, _pad_cb0[4].zw);
        	float3 t3 = (t2.yzx * i.color.y * _pad_cb0[5].y + t2.yzx * i.color.x * _pad_cb0[5].z) + i.position.xyz;
        	float t4 = i.tangent.w * _pad_cb2[9].w;
        	float4 t5 = _pad_cb2[0] * t3.x + t3.y * _pad_cb2[1];
        	float3 t6 = _pad_cb2[2].xyz * t3.z + t5.xyz;
        	float4 t7 = float4(t6, _pad_cb2[2].w * t3.z + t5.w) + _pad_cb2[3];
        	float3 t8 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t7.x + t7.y * _pad_cb3[18] + _pad_cb3[19] * t7.z + _pad_cb3[20] * t7.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[12].xy + _pad_cb0[12].zw;
        	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t8).y * normalize(t0.xzy).z), normalize(t8).z, _pad_cb2[3].x * i.position.w + t6.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t8).z * normalize(t0.xzy).y), normalize(t8).x, _pad_cb2[3].y * i.position.w + t6.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t8).x * normalize(t0.xzy).x), normalize(t8).y, _pad_cb2[3].z * i.position.w + t6.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }

        // ---- fragment ----
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t5 = _pad_cb3[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb3[5].xyz + _pad_cb3[6].xyz * i.texcoord3.w + _pad_cb3[7].xyz;
        	float3 t6 = _pad_cb3[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb3[5].xyz + _pad_cb3[6].xyz * i.texcoord3.z;
        	float3 t7 = pow(abs(t6), _pad_cb0[9].x);
        	float t8 = t7.y + t7.x + t7.z + 0.00000999999975;
        	float3 t9 = t7 / t8;
        	float t10 = 0.666000009 * t5.z;
        	float2 t12 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float2 t13 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float2 t14 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t15 = _t0.Sample(sampler_t0, t14).xyw;
        	float2 t16 = 2 * float2(t15.x * t15.z, t15.y) - 1;
        	float t17 = sqrt(1 - min(dot(t16, t16), 1));
        	float t18 = _uCB6_7.x + (_uCB6_7.x > 3 ? -4.0 : 0);
        	float2 t19 = _uCB6_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
        	float t20 = t19.y + _uCB6_6.w;
        	float3 t21 = _t1.Sample(sampler_t1, t12).xyz;
        	float t22 = step(t21.z, t21.y);
        	float2 t23 = lerp(t21.zy, t21.yz, t22);
        	float t24 = step(t23.x, t21.x);
        	float3 t25 = float3(lerp(t23.x, t21.x, t24), lerp(t23.y, t23.y, t24), lerp(t21.x, t23.x, t24));
        	float t26 = 1.57999992 * (0.600000024 * t25.x + 0.200000003);
        	float t27 = t25.x - min(t25.y, t25.z);
        	float t28 = 0.400000006 * (t27 / (t25.x + 0.000000000100000001)) - 0.429999977;
        	float t29 = (t25.z - t25.y) / (6 * t27 + 0.000000000100000001) + lerp(0.666666687 - t22, t22 - 1, t24);
        	float4 t30 = _t2.Sample(sampler_t2, t13);
        	float t31 = saturate(t30.z);
        	float t32 = 1 - t31;
        	float t33 = lerp(t31, t30.z, t19.x);
        	float t34 = t31 * ((_uCB6_7.x > 3 ? -1.0 : 0.0) + (_uCB6_6.w > 3 ? 1.0 : 0)) + (_uCB6_7.x > 3 ? 1.0 : 0);
        	float3 t35 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
        	float3 t36 = (float3)sign(t6);
        	float2 t37 = float2(0.666000009 * t5.x * -t36.z, 0.666000009 * t5.y);
        	float3 t38 = 0.666000009 * float3(t5.z * t36.x, t5.y, t5.x * t36.y);
        	float4 t39 = _t7.Sample(sampler_t7, float3(t37, t34));
        	float4 t40 = _t7.Sample(sampler_t7, float3(t38.xy, t34));
        	float4 t41 = _t7.Sample(sampler_t7, float3(t38.z, t10, t34));
        	float4 t42 = t40 * t9.x + t9.y * t41 + t39 * t9.z;
        	float t43 = lerp(lerp(lerp(t42.x, t42.y, t20 > 0 ? 1.0 : 0), t42.z, t20 > 1 ? 1.0 : 0), t42.w, t20 > 2 ? 1.0 : 0);
        	float t44 = lerp(t43, 0, t19.x);
        	float t45 = lerp(lerp(lerp(t42.x, t42.y, t18 > 0 ? 1.0 : 0), t42.z, t18 > 1 ? 1.0 : 0), t42.w, t18 > 2 ? 1.0 : 0);
        	float t46 = (saturate(t31 * (1 - _uCB6_5.w) + (1 - _uCB6_5.z) * t32 + lerp(lerp(t45, 1 - t45, _uCB6_7.z), lerp(t43, 1 - t43, _uCB6_6.x), t31)) * lerp((_uCB6_5.y > 1 ? 1.0 : 0) * (-(_uCB6_5.y > 0 ? 1.0 : 0) * t31 + t32) + t31 * (_uCB6_5.y > 0 ? 1.0 : 0), 1, _uCB6_5.y > 2 ? 1.0 : 0) + lerp((_uCB6_6.z > 1 ? 1.0 : 0) * (1 - t30.z - (_uCB6_6.z > 0 ? 1.0 : 0) * t30.z) + t30.z * (_uCB6_6.z > 0 ? 1.0 : 0), 1, _uCB6_6.z > 2 ? 1.0 : 0)) * (t30.y + _pad_cb0[9].y);
        	float t47 = lerp(t45, 0, t19.x);
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float3 t48 = lerp(t21, t26 * (t28 * (saturate(abs(6 * frac(0.100000001 * abs(t29) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB6_1.xyz, _uCB6_2.xyz, t47), lerp(_uCB6_3.xyz, _uCB6_0.xyz, t44), t33), t46);
        	float3 t3 = float3(i.texcoord1.x * t16.x + i.texcoord1.y * t16.y + i.texcoord1.z * t17, i.texcoord2.x * t16.x + i.texcoord2.y * t16.y + i.texcoord2.z * t17, i.texcoord3.x * t16.x + i.texcoord3.y * t16.y + i.texcoord3.z * t17);
        	float t49 = t30.x;
        	float t0 = t30.w;
        	float t50 = 1 - t0;
        	float t2 = 1 / length(t1);
        	float3 t4 = t1 * t2;
        	float t11 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
        	float3 t51 = t35 * _pad_cb0[11].x * _uCB6_5.x + _uCB6_4.xyz + saturate(float3(t11 * _uCB6_7.w, 0.353591293 * (t11 * _uCB6_7.w), 0));
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
        	float4 t52;
        	if (_uCB5_0.x == 1) {
        		float3 t53 = (_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord3.w + _uCB5_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB5_6.xyz;
        		float t54 = max(0.25 * t53.x * _uCB5_5.x + 0.75, 0.5 * _uCB5_0.z + 0.75);
        		float2 t55 = t53.yz * _uCB5_5.yz;
        		t52 = _t6.Sample(sampler_t6, float3(t54, t55));
        	} else {
        		t52 = 1;
        	}
        	float t57 = saturate(dot(_pad_cb2[46], t52));
        	float3 t56 = normalize(t3);
        	float3 t58 = reflect(-t4, t56);
        	float3 t59 = t57 * _pad_cb0[2].xyz;
        	float3 t60;
        	if (_pad_cb4[2].w > 0) {
        		float3 t61 = normalize(t58);
        		float t62 = min(t61.z > 0 ? (unity_ProbeVolumeParams.z - i.texcoord3.w) / t61.z : (_pad_cb4[1].z - i.texcoord3.w) / t61.z, min(t61.y > 0 ? (unity_ProbeVolumeParams.y - i.texcoord2.w) / t61.y : (_pad_cb4[1].y - i.texcoord2.w) / t61.y, t61.x > 0 ? (unity_ProbeVolumeParams.x - i.texcoord1.w) / t61.x : (_pad_cb4[1].x - i.texcoord1.w) / t61.x));
        		t60 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb4[2].xyz + t61 * t62;
        	} else {
        		t60 = t58;
        	}
        	float t63 = 6 * ((-0.699999988 * t50 + 1.70000005) * t50);
        	float4 t65 = _t4.SampleLevel(sampler_t4, t60, t63);
        	float3 t66 = t65.xyz;
        	float t64 = pow(_pad_cb4[3].w * (t65.w - 1) + 1, _pad_cb4[3].y) * _pad_cb4[3].x;
        	float3 t67 = t64 * t65.xyz;
        	if (_pad_cb4[1].w < 0.999989986) {
        		if (_pad_cb4[6].w > 0) {
        			float3 t68 = normalize(t58);
        			float t69 = min(t68.z > 0 ? (_pad_cb4[4].z - i.texcoord3.w) / t68.z : (_pad_cb4[5].z - i.texcoord3.w) / t68.z, min(t68.y > 0 ? (_pad_cb4[4].y - i.texcoord2.w) / t68.y : (_pad_cb4[5].y - i.texcoord2.w) / t68.y, t68.x > 0 ? (_pad_cb4[4].x - i.texcoord1.w) / t68.x : (_pad_cb4[5].x - i.texcoord1.w) / t68.x));
        			t58 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb4[6].xyz + t68 * t69;
        		}
        		float4 t70 = _t5.SampleLevel(sampler_t5, t58, t63);
        		float t71 = pow(_uCB4_7.w * (t70.w - 1) + 1, _uCB4_7.y) * _uCB4_7.x;
        		t67 = lerp(t70.xyz * t71, t64 * t66, _pad_cb4[1].w);
        	}
        	float t72 = dot(t56, t4);
        	float t73 = 1 - abs(t72);
        	float t74 = t73 * t73;
        	float t75 = t73 * (t74 * t74);
        	float t76 = saturate(dot(_WorldSpaceLightPos0.xyz, t56));
        	float t77 = 1 - t76;
        	float t78 = t77 * t77;
        	float t79 = max(t50 * t50, 0.00200000009);
        	float t80 = 1 / (t79 * t79 + 1);
        	float3 t81 = t49 * (t48 - 0.0399999991) + 0.0399999991;
        	float3 t82 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t83 = t82 * rsqrt(max(dot(t82, t82), 0.00100000005));
        	float t84 = saturate(dot(t56, t83));
        	float t85 = (t84 * (t79 * t79) - t84) * t84 + 1;
        	float t86 = max(t76 * (3.14159274 * (0.5 / (t76 * lerp(t79, 1, abs(t72)) + abs(t72) * lerp(t79, 1, t76) + 0.00000999999975) * (0.318309873 * (t79 * t79) / (t85 * t85 + 0.000000100000001)))), 0) * (dot(t81, t81) != 0 ? 1.0 : 0);
        	float t87 = saturate(dot(_WorldSpaceLightPos0.xyz, t83));
        	float t88 = t87 * (2 * t87) * t50 - 0.5;
        	float t89 = t76 * ((t88 * t75 + 1) * (t88 * (t77 * (t78 * t78)) + 1));
        	float t90 = 1 - t87;
        	float t91 = t90 * t90;
        	float t92 = t90 * (t91 * t91);
        	float t93 = -0.959999979 * t49 + 0.959999979;
        	float t94 = saturate(t0 - t93 + 1);
        	return float4(t93 * t48 * (t89 * t59) + t59 * t86 * lerp(t81, 1, t92) + t67 * t80 * lerp(t81, t94, t75) + t51, 1);
        }
        ENDHLSL
    }
}
}
