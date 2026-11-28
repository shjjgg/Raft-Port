// subshader 0 tags: [('QUEUE', 'AlphaTest+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/UT_WaterPuzzle"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R) Smoothness( (A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _WaveSpeed ("WaveSpeed", Color) = (0,0,1,0)
    _Waves ("Waves", Color) = (4.77488,0,10,0)
    _UVSwitch ("UVSwitch", Float) = 1
    _VertexOffsetMultiplier ("VertexOffsetMultiplier", Float) = 0
    _WaveDirection ("WaveDirection", Color) = (0,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="AlphaTest+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: UT_WaterPuzzle.p0.0.Vertex + UT_WaterPuzzle.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB4_0;
        float _UVSwitch;
        float _VertexOffsetMultiplier;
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
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = max(sin(6.28318548 * ((_Time.y * (-2 * _uCB4_0.y * _uCB4_0.z + _uCB4_0.y) + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB4_0.x)), 0);
        	float3 t2 = t1 * (i.normal * i.color.z) * _pad_cb0[4].y + i.position.xyz;
        	float4 t3 = _pad_cb2[0] * t2.x + t2.y * _pad_cb2[1] + _pad_cb2[2] * t2.z;
        	float4 t4 = t3 + _pad_cb2[3];
        	float t5 = i.tangent.w * _pad_cb2[9].w;
        	float3 t6 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t4.x + t4.y * _pad_cb3[18] + _pad_cb3[19] * t4.z + _pad_cb3[20] * t4.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	o.texcoord1 = float4(normalize(t0.xzy).x, t5 * (normalize(t6).x * normalize(t0.xzy).y - normalize(t6).y * normalize(t0.xzy).z), normalize(t6).z, _pad_cb2[3].x * i.position.w + t3.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t5 * (normalize(t6).y * normalize(t0.xzy).x - normalize(t6).z * normalize(t0.xzy).y), normalize(t6).x, _pad_cb2[3].y * i.position.w + t3.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t5 * (normalize(t6).z * normalize(t0.xzy).z - normalize(t6).x * normalize(t0.xzy).x), normalize(t6).y, _pad_cb2[3].z * i.position.w + t3.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t4 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t5 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	float2 t6 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xw;
        	float t2 = 1 / length(t1);
        	float3 t7 = t1 * t2;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[8].x);
        	float4 t8;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t9 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t10 = max(0.25 * t9.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t11 = t9.yz * _pad_cb4[5].yz;
        		t8 = _t5.Sample(sampler_t5, float3(t10, t11));
        	} else {
        		t8 = 1;
        	}
        	float t12 = dot(i.texcoord1.xyz, float3(t0, t4));
        	float t13 = dot(i.texcoord2.xyz, float3(t0, t4));
        	float t14 = dot(i.texcoord3.xyz, float3(t0, t4));
        	float t15 = saturate(dot(_pad_cb2[46], t8));
        	t0 = normalize(float3(t12, t13, t14)).xy;
        	t4 = normalize(float3(t12, t13, t14)).z;
        	float3 t16 = reflect(-t7, float3(t0, t4));
        	float3 t17 = t15 * _pad_cb0[2].xyz;
        	float t18 = 1 - t6.y;
        	float3 t19;
        	if (_pad_cb3[2].w > 0) {
        		float3 t20 = normalize(t16);
        		float t21 = min(t20.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t20.z : (_pad_cb3[1].z - i.texcoord3.w) / t20.z, min(t20.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t20.y : (_pad_cb3[1].y - i.texcoord2.w) / t20.y, t20.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t20.x : (_pad_cb3[1].x - i.texcoord1.w) / t20.x));
        		t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t20 * t21;
        	} else {
        		t19 = t16;
        	}
        	float t22 = 6 * ((-0.699999988 * t18 + 1.70000005) * t18);
        	float4 t24 = _t3.SampleLevel(sampler_t3, t19, t22);
        	float3 t25 = t24.xyz;
        	float t23 = pow(_pad_cb3[3].w * (t24.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t26 = t23 * t24.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t27 = normalize(t16);
        			float t28 = min(t27.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t27.z : (_pad_cb3[5].z - i.texcoord3.w) / t27.z, min(t27.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t27.y : (_pad_cb3[5].y - i.texcoord2.w) / t27.y, t27.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t27.x : (_pad_cb3[5].x - i.texcoord1.w) / t27.x));
        			t16 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t27 * t28;
        		}
        		float4 t29 = _t4.SampleLevel(sampler_t4, t16, t22);
        		float t30 = pow(_pad_cb3[7].w * (t29.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t26 = lerp(t29.xyz * t30, t23 * t25, _pad_cb3[1].w);
        	}
        	float t31 = dot(float3(t0, t4), t7);
        	float t32 = 1 - abs(t31);
        	float t33 = t32 * t32;
        	float t34 = t32 * (t33 * t33);
        	float t35 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t4)));
        	float t36 = 1 - t35;
        	float t37 = t36 * t36;
        	float t38 = max(t18 * t18, 0.00200000009);
        	float t39 = 1 / (t38 * t38 + 1);
        	float3 t40 = t6.x * (t5 - 0.0399999991) + 0.0399999991;
        	float3 t41 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t42 = t41 * rsqrt(max(dot(t41, t41), 0.00100000005));
        	float t43 = saturate(dot(float3(t0, t4), t42));
        	float t44 = (t43 * (t38 * t38) - t43) * t43 + 1;
        	float t45 = max(t35 * (3.14159274 * (0.5 / (t35 * lerp(t38, 1, abs(t31)) + abs(t31) * lerp(t38, 1, t35) + 0.00000999999975) * (0.318309873 * (t38 * t38) / (t44 * t44 + 0.000000100000001)))), 0) * (dot(t40, t40) != 0 ? 1.0 : 0);
        	float t46 = saturate(dot(_WorldSpaceLightPos0.xyz, t42));
        	float t47 = t46 * t46;
        	float t48 = dot((float2)t47, (float2)t18) - 0.5;
        	float t49 = t35 * ((t48 * t34 + 1) * (t48 * (t36 * (t37 * t37)) + 1));
        	float t50 = 1 - t46;
        	float t51 = t50 * t50;
        	float t52 = t50 * (t51 * t51);
        	float2 t53 = t6 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t54 = saturate(t53.y - t53.x + 1);
        	return float4(t53.x * t5 * (t49 * t17) + t17 * t45 * lerp(t40, 1, t52) + t26 * t39 * lerp(t40, t54, t34), 1);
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
        // 变体来源: UT_WaterPuzzle.p0.20.Vertex + UT_WaterPuzzle.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_2;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        float4 _uCB2_46;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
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
        
        cbuffer UT_WaterPuzzle : register(b4)
        {
        	float _Waves : packoffset(c0);
        	float _WaveSpeed : packoffset(c0.y);
        	float _WaveDirection : packoffset(c0.z);
        	float4 _pad_cb3 : packoffset(c0);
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
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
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
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4 _WaveSpeed;
        float4 _Waves;
        float4 _WaveDirection;
        float _WaveDirection;
        float _WaveSpeed;
        float _Waves;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        float _WaveDirection;
        float _WaveSpeed;
        float _Waves;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_5.xy + _uCB0_5.zw;
        	float3 t1 = _pad_cb0[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t4 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t5 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_6.xy + _uCB0_6.zw).xyz;
        	float2 t6 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_7.xy + _uCB0_7.zw).xw;
        	float t2 = 1 / length(t1);
        	float3 t7 = t1 * t2;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_6.xy + _uCB0_6.zw).w - _uCB0_8.x);
        	float4 t8;
        	if (_Waves == 1) {
        		float3 t9 = (_WaveSpeed == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t10 = max(0.25 * t9.x * _uCB4_5.x + 0.75, 0.5 * _WaveDirection + 0.75);
        		float2 t11 = t9.yz * _uCB4_5.yz;
        		t8 = _t5.Sample(sampler_t5, float3(t10, t11));
        	} else {
        		t8 = 1;
        	}
        	float t12 = dot(i.texcoord1.xyz, float3(t0, t4));
        	float t13 = dot(i.texcoord2.xyz, float3(t0, t4));
        	float t14 = dot(i.texcoord3.xyz, float3(t0, t4));
        	float t15 = saturate(dot(_uCB2_46, t8));
        	t0 = normalize(float3(t12, t13, t14)).xy;
        	t4 = normalize(float3(t12, t13, t14)).z;
        	float3 t16 = reflect(-t7, float3(t0, t4));
        	float3 t17 = t15 * _uCB0_2.xyz;
        	float t18 = 1 - t6.y;
        	float3 t19;
        	if (_pad_cb2[2].w > 0) {
        		float3 t20 = normalize(t16);
        		float t21 = min(t20.z > 0 ? (_pad_cb2[0].z - i.texcoord3.w) / t20.z : (_pad_cb2[1].z - i.texcoord3.w) / t20.z, min(t20.y > 0 ? (_pad_cb2[0].y - i.texcoord2.w) / t20.y : (_pad_cb2[1].y - i.texcoord2.w) / t20.y, t20.x > 0 ? (_pad_cb2[0].x - i.texcoord1.w) / t20.x : (_pad_cb2[1].x - i.texcoord1.w) / t20.x));
        		t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[2].xyz + t20 * t21;
        	} else {
        		t19 = t16;
        	}
        	float t22 = 6 * ((-0.699999988 * t18 + 1.70000005) * t18);
        	float4 t24 = _t3.SampleLevel(sampler_t3, t19, t22);
        	float3 t25 = t24.xyz;
        	float t23 = pow(_pad_cb2[3].w * (t24.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t26 = t23 * t24.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t27 = normalize(t16);
        			float t28 = min(t27.z > 0 ? (_pad_cb2[4].z - i.texcoord3.w) / t27.z : (_pad_cb2[5].z - i.texcoord3.w) / t27.z, min(t27.y > 0 ? (_pad_cb2[4].y - i.texcoord2.w) / t27.y : (_pad_cb2[5].y - i.texcoord2.w) / t27.y, t27.x > 0 ? (_pad_cb2[4].x - i.texcoord1.w) / t27.x : (_pad_cb2[5].x - i.texcoord1.w) / t27.x));
        			t16 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[6].xyz + t27 * t28;
        		}
        		float4 t29 = _t4.SampleLevel(sampler_t4, t16, t22);
        		float t30 = pow(_pad_cb2[7].w * (t29.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t26 = lerp(t29.xyz * t30, t23 * t25, _pad_cb2[1].w);
        	}
        	float t31 = dot(float3(t0, t4), t7);
        	float t32 = 1 - abs(t31);
        	float t33 = t32 * t32;
        	float t34 = t32 * (t33 * t33);
        	float t35 = saturate(dot(unity_ObjectToWorld[0].xyz, float3(t0, t4)));
        	float t36 = 1 - t35;
        	float t37 = t36 * t36;
        	float t38 = max(t18 * t18, 0.00200000009);
        	float t39 = 1 / (t38 * t38 + 1);
        	float3 t40 = t6.x * (t5 - 0.0399999991) + 0.0399999991;
        	float3 t41 = t1 * t2 + unity_ObjectToWorld[0].xyz;
        	float3 t42 = t41 * rsqrt(max(dot(t41, t41), 0.00100000005));
        	float t43 = saturate(dot(float3(t0, t4), t42));
        	float t44 = (t43 * (t38 * t38) - t43) * t43 + 1;
        	float t45 = max(t35 * (3.14159274 * (0.5 / (t35 * lerp(t38, 1, abs(t31)) + abs(t31) * lerp(t38, 1, t35) + 0.00000999999975) * (0.318309873 * (t38 * t38) / (t44 * t44 + 0.000000100000001)))), 0) * (dot(t40, t40) != 0 ? 1.0 : 0);
        	float t46 = saturate(dot(unity_ObjectToWorld[0].xyz, t42));
        	float t47 = t46 * t46;
        	float t48 = dot((float2)t47, (float2)t18) - 0.5;
        	float t49 = t35 * ((t48 * t34 + 1) * (t48 * (t36 * (t37 * t37)) + 1));
        	float t50 = 1 - t46;
        	float t51 = t50 * t50;
        	float t52 = t50 * (t51 * t51);
        	float2 t53 = t6 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t54 = saturate(t53.y - t53.x + 1);
        	return float4(t53.x * t5 * (t49 * t17) + t17 * t45 * lerp(t40, 1, t52) + t26 * t39 * lerp(t40, t54, t34), 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t4 = t0 * t1;
        	float3 t5 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t6 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t7 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
        	float2 t8 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).xw;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).w - _pad_cb0[12].x);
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
        // 变体来源: UT_WaterPuzzle.p0.50.Vertex + UT_WaterPuzzle.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB4_0;
        float _UVSwitch;
        float _VertexOffsetMultiplier;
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
        	float4 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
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
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = max(sin(6.28318548 * ((_Time.y * (-2 * _uCB4_0.y * _uCB4_0.z + _uCB4_0.y) + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB4_0.x)), 0);
        	float3 t2 = t1 * (i.normal * i.color.z) * _pad_cb0[4].y + i.position.xyz;
        	float4 t3 = _pad_cb2[0] * t2.x + t2.y * _pad_cb2[1] + _pad_cb2[2] * t2.z;
        	float4 t4 = t3 + _pad_cb2[3];
        	float t5 = i.tangent.w * _pad_cb2[9].w;
        	float3 t6 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t4.x + t4.y * _pad_cb3[18] + _pad_cb3[19] * t4.z + _pad_cb3[20] * t4.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	o.texcoord1 = float4(normalize(t0.xzy).x, t5 * (normalize(t6).x * normalize(t0.xzy).y - normalize(t6).y * normalize(t0.xzy).z), normalize(t6).z, _pad_cb2[3].x * i.position.w + t3.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t5 * (normalize(t6).y * normalize(t0.xzy).x - normalize(t6).z * normalize(t0.xzy).y), normalize(t6).x, _pad_cb2[3].y * i.position.w + t3.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t5 * (normalize(t6).z * normalize(t0.xzy).z - normalize(t6).x * normalize(t0.xzy).x), normalize(t6).y, _pad_cb2[3].z * i.position.w + t3.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[8].x);
        	float2 t1 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float2 t2 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t3 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t4 = 2 * float2(t3.x * t3.z, t3.y) - 1;
        	float t5 = sqrt(1 - min(dot(t4, t4), 1));
        	float t6 = i.texcoord1.x * t4.x + i.texcoord1.y * t4.y + i.texcoord1.z * t5;
        	float t7 = i.texcoord2.x * t4.x + i.texcoord2.y * t4.y + i.texcoord2.z * t5;
        	float t8 = i.texcoord3.x * t4.x + i.texcoord3.y * t4.y + i.texcoord3.z * t5;
        	float t9 = _t2.Sample(sampler_t2, t1).x;
        	float t10 = -0.959999979 * t9 + 0.959999979;
        	float3 t11 = normalize(float3(t6, t7, t8));
        	o.sv_target = float4(t10 * t0, 1);
        	o.sv_target1 = float4(t9 * (t0 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t1).w);
        	o.sv_target2 = float4(0.5 * t11 + 0.5, 1);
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
        // 变体来源: UT_WaterPuzzle.p0.62.Vertex + UT_WaterPuzzle.p0.70.Fragment
        float4 _pad_cb0[64];
        float _UVSwitch;
        float _VertexOffsetMultiplier;
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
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
        	float3 texcoord2 : TEXCOORD2;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[8].x);
        	float2 t1 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	float2 t2 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t3 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t4 = 2 * float2(t3.x * t3.z, t3.y) - 1;
        	float t5 = sqrt(1 - min(dot(t4, t4), 1));
        	float t6 = i.texcoord1.x * t4.x + i.texcoord1.y * t4.y + i.texcoord1.z * t5;
        	float t7 = i.texcoord2.x * t4.x + i.texcoord2.y * t4.y + i.texcoord2.z * t5;
        	float t8 = i.texcoord3.x * t4.x + i.texcoord3.y * t4.y + i.texcoord3.z * t5;
        	float t9 = _t2.Sample(sampler_t2, t1).x;
        	float t10 = -0.959999979 * t9 + 0.959999979;
        	float3 t11 = normalize(float3(t6, t7, t8));
        	o.sv_target = float4(t10 * t0, 1);
        	o.sv_target1 = float4(t9 * (t0 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t1).w);
        	o.sv_target2 = float4(0.5 * t11 + 0.5, 1);
        	o.sv_target3 = 1;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[6].xy + _pad_cb0[6].zw).w - _pad_cb0[8].x);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
