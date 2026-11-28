// subshader 0 tags: [('IsEmissive', 'true'), ('QUEUE', 'Transparent+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 3/3 个 pass
Shader "Raft/Port/Explosion"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _TopTexture0 ("Top Texture 0", 2D) = "white" {}
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Emission ("Emission", Float) = 1
    _Color1 ("Color 1", Float) = 1
    _Color2 ("Color 2", Float) = 1
    _GaussianTiling ("GaussianTiling", Float) = 1
    _OffsetMultiply ("OffsetMultiply", Float) = 0
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="Transparent+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Explosion.p0.0.Vertex + Explosion.p0.4.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float _OffsetMultiply;
        float _GaussianTiling;
        
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        TextureCube _t1;
        TextureCube _t2;
        Texture3D _t3;
        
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
        	float4 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(i.tangent.xyz, (float3x3)unity_ObjectToWorld).yzx;
        	float2 t1 = mul(i.position, (float4x2)unity_ObjectToWorld).yx;
        	float t2 = 10 * i.color.x * _pad_cb0[4].y;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float t4 = dot(float4(unity_ObjectToWorld[0].z, unity_ObjectToWorld[1].z, unity_ObjectToWorld[2].z, unity_ObjectToWorld[3].z), i.position) * t2;
        	float3 t5 = float3(dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	float t6 = abs(normalize(t5).x);
        	float t7 = abs(normalize(t5).z);
        	float t8 = abs(normalize(t5).y);
        	float t9 = t8 + t7 + t6 + 0.00000999999975;
        	float t10 = _t0.SampleLevel(sampler_t0, float2(-(float)sign(normalize(t5).x) * (t1.y * t2), t1.x * t2), 0).x;
        	float t11 = _t0.SampleLevel(sampler_t0, float2(t1.y * t2 * (float)sign(normalize(t5).y), t4), 0).x;
        	float t12 = _t0.SampleLevel(sampler_t0, float2(t4 * (float)sign(normalize(t5).z), t1.x * t2), 0).x;
        	float t13 = t12 * (t7 / t9) + t8 / t9 * t11 + t10 * (t6 / t9);
        	float3 t14 = i.normal * _pad_cb0[4].x * t13 + i.position.xyz;
        	float4 t15 = mul(float4(t14, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t15.x + t15.y * _pad_cb2[18] + _pad_cb2[19] * t15.z + _pad_cb2[20] * t15.w;
        	o.texcoord = float4(normalize(t0.zyx).x, t3 * (normalize(t5).y * normalize(t0.zyx).y - normalize(t5).x * normalize(t0.zyx).z), normalize(t5).z, dot(float4(unity_ObjectToWorld[0].x, unity_ObjectToWorld[1].x, unity_ObjectToWorld[2].x, unity_ObjectToWorld[3].x), float4(t14, i.position.w)));
        	o.texcoord1 = float4(normalize(t0.zyx).z, t3 * (normalize(t5).x * normalize(t0.zyx).x - normalize(t5).z * normalize(t0.zyx).y), normalize(t5).y, dot(float4(unity_ObjectToWorld[0].y, unity_ObjectToWorld[1].y, unity_ObjectToWorld[2].y, unity_ObjectToWorld[3].y), float4(t14, i.position.w)));
        	o.texcoord2 = float4(normalize(t0.zyx).y, t3 * (normalize(t5).z * normalize(t0.zyx).z - normalize(t5).y * normalize(t0.zyx).x), normalize(t5).x, dot(float4(unity_ObjectToWorld[0].z, unity_ObjectToWorld[1].z, unity_ObjectToWorld[2].z, unity_ObjectToWorld[3].z), float4(t14, i.position.w)));
        	o.color = i.color;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t4 = abs(i.texcoord.z) + abs(i.texcoord1.z) + abs(i.texcoord2.z) + 0.00000999999975;
        	float t5 = 10 * i.color.x * _pad_cb0[4].y;
        	float t6 = _t0.Sample(sampler_t0, float2((float)sign(i.texcoord.z) * (i.texcoord2.w * t5), i.texcoord1.w * t5)).x;
        	float t7 = _t0.Sample(sampler_t0, float2((float)sign(i.texcoord1.z) * (i.texcoord.w * t5), i.texcoord2.w * t5)).x;
        	float t8 = _t0.Sample(sampler_t0, float2(-(float)sign(i.texcoord2.z) * (i.texcoord.w * t5), i.texcoord1.w * t5)).x;
        	float t9 = 6.28999996 * (t6 * (abs(i.texcoord.z) / t4) + abs(i.texcoord1.z) / t4 * t7 + t8 * (abs(i.texcoord2.z) / t4)) - i.color.w;
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord.w, i.texcoord1.w, i.texcoord2.w);
        	float3 t3 = lerp(_pad_cb0[5].xyz, _pad_cb0[6].xyz, t9);
        	float t1 = 1 / length(t0);
        	float3 t10 = t0 * t1;
        	float t2 = t9 * _pad_cb0[7].x;
        	float3 t11 = t2 * t3;
        	clip(t6 * (abs(i.texcoord.z) / t4) + abs(i.texcoord1.z) / t4 * t7 + t8 * (abs(i.texcoord2.z) / t4) + 0.400000006 * (1 - i.color.w) + 0.200000003 - _pad_cb0[7].y);
        	float4 t12;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t13 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord.w + i.texcoord1.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord2.w + _pad_cb4[4].xyz : float3(i.texcoord.w, i.texcoord1.w, i.texcoord2.w)) - _pad_cb4[6].xyz;
        		float t14 = max(0.25 * t13.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t15 = t13.yz * _pad_cb4[5].yz;
        		t12 = _t3.Sample(sampler_t3, float3(t14, t15));
        	} else {
        		t12 = 1;
        	}
        	float t17 = saturate(dot(_pad_cb2[46], t12));
        	float3 t16 = normalize(float3(i.texcoord.z, i.texcoord1.z, i.texcoord2.z));
        	float3 t18 = reflect(-t10, t16);
        	float3 t19 = t17 * _pad_cb0[2].xyz;
        	float3 t20;
        	if (_pad_cb3[2].w > 0) {
        		float3 t21 = normalize(t18);
        		float t22 = min(t21.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord2.w) / t21.z : (_pad_cb3[1].z - i.texcoord2.w) / t21.z, min(t21.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord1.w) / t21.y : (_pad_cb3[1].y - i.texcoord1.w) / t21.y, t21.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord.w) / t21.x : (_pad_cb3[1].x - i.texcoord.w) / t21.x));
        		t20 = float3(i.texcoord.w, i.texcoord1.w, i.texcoord2.w) - _pad_cb3[2].xyz + t21 * t22;
        	} else {
        		t20 = t18;
        	}
        	float4 t24 = _t1.SampleLevel(sampler_t1, t20, 6);
        	float3 t25 = t24.xyz;
        	float t23 = pow(_pad_cb3[3].w * (t24.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t26 = t23 * t24.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t27 = normalize(t18);
        			float t28 = min(t27.z > 0 ? (_pad_cb3[4].z - i.texcoord2.w) / t27.z : (_pad_cb3[5].z - i.texcoord2.w) / t27.z, min(t27.y > 0 ? (_pad_cb3[4].y - i.texcoord1.w) / t27.y : (_pad_cb3[5].y - i.texcoord1.w) / t27.y, t27.x > 0 ? (_pad_cb3[4].x - i.texcoord.w) / t27.x : (_pad_cb3[5].x - i.texcoord.w) / t27.x));
        			t18 = float3(i.texcoord.w, i.texcoord1.w, i.texcoord2.w) - _pad_cb3[6].xyz + t27 * t28;
        		}
        		float4 t29 = _t2.SampleLevel(sampler_t2, t18, 6);
        		float t30 = pow(_pad_cb3[7].w * (t29.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t26 = lerp(t29.xyz * t30, t23 * t25, _pad_cb3[1].w);
        	}
        	float t31 = dot(t16, t10);
        	float t32 = 1 - abs(t31);
        	float t33 = t32 * t32;
        	float t34 = t32 * (t33 * t33);
        	float t35 = 0.0000000223517418 * t34 + 0.0399999991;
        	float t36 = saturate(dot(_WorldSpaceLightPos0.xyz, t16));
        	float t37 = 1 - t36;
        	float t38 = t37 * t37;
        	float t39 = t36 * (0.999999881 * (0.5 / (abs(t31) + t36 + 0.00000999999975)));
        	float3 t40 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float t41 = saturate(dot(_WorldSpaceLightPos0.xyz, t40 * rsqrt(max(dot(t40, t40), 0.00100000005))));
        	float t42 = dot((float2)t41, (float2)t41) - 0.5;
        	float t43 = t36 * ((t42 * t34 + 1) * (t42 * (t37 * (t38 * t38)) + 1));
        	float t44 = 1 - t41;
        	float t45 = t44 * t44;
        	float t46 = 0.959999979 * (t44 * (t45 * t45)) + 0.0399999991;
        	return float4(0.959999979 * t11 * (t43 * t19) + t46 * (t19 * t39) + 0.5 * t26 * t35 + t3 * t2, 1);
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
        // 变体来源: Explosion.p0.6.Vertex + Explosion.p0.11.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float3 texcoord4 : TEXCOORD4;
        };
        Texture2D _t1;
        Texture3D _t2;
        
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
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float3 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t1;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(i.tangent.xyz, (float3x3)unity_ObjectToWorld).yzx;
        	float2 t1 = mul(i.position, (float4x2)unity_ObjectToWorld).yx;
        	float t2 = 10 * i.color.x * _uCB0_8.y;
        	float t3 = i.tangent.w * _pad_cb0[9].w;
        	float t4 = dot(float4(unity_ObjectToWorld[0].z, unity_ObjectToWorld[1].z, unity_ObjectToWorld[2].z, unity_ObjectToWorld[3].z), i.position) * t2;
        	float3 t5 = float3(dot(_pad_cb0[6].xyz, i.normal), dot(_pad_cb0[5].xyz, i.normal), dot(_pad_cb0[4].xyz, i.normal));
        	float t6 = abs(normalize(t5).x);
        	float t7 = abs(normalize(t5).z);
        	float t8 = abs(normalize(t5).y);
        	float t9 = t8 + t7 + t6 + 0.00000999999975;
        	float t10 = _t0.SampleLevel(sampler_t0, float2(-(float)sign(normalize(t5).x) * (t1.y * t2), t1.x * t2), 0).x;
        	float t11 = _t0.SampleLevel(sampler_t0, float2(t4 * (float)sign(normalize(t5).z), t1.x * t2), 0).x;
        	float t12 = _t0.SampleLevel(sampler_t0, float2(t1.y * t2 * (float)sign(normalize(t5).y), t4), 0).x;
        	float t13 = t11 * (t7 / t9) + t8 / t9 * t12 + t10 * (t6 / t9);
        	float3 t14 = i.normal * _uCB0_8.x * t13 + i.position.xyz;
        	float4 t15 = mul(float4(t14, 1), unity_ObjectToWorld);
        	float4 t16 = mul(float4(t14, i.position.w), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t15.x + t15.y * _pad_cb1[18] + _pad_cb1[19] * t15.z + _pad_cb1[20] * t15.w;
        	o.texcoord = float3(normalize(t0.zyx).x, t3 * (normalize(t5).y * normalize(t0.zyx).y - normalize(t5).x * normalize(t0.zyx).z), normalize(t5).z);
        	o.texcoord1 = float3(normalize(t0.zyx).z, t3 * (normalize(t5).x * normalize(t0.zyx).x - normalize(t5).z * normalize(t0.zyx).y), normalize(t5).y);
        	o.texcoord2 = float3(normalize(t0.zyx).y, t3 * (normalize(t5).z * normalize(t0.zyx).z - normalize(t5).y * normalize(t0.zyx).x), normalize(t5).x);
        	o.texcoord3 = mul(float4(t14, i.position.w), (float4x3)unity_ObjectToWorld);
        	o.color = i.color;
        	o.texcoord4 = _uCB0_4.xyz * t16.x + t16.y * _uCB0_5.xyz + _uCB0_6.xyz * t16.z + _uCB0_7.xyz * t16.w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t2 = abs(i.texcoord.z) + abs(i.texcoord1.z) + abs(i.texcoord2.z) + 0.00000999999975;
        	float t3 = 10 * i.color.x * _pad_cb0[8].y;
        	float t4 = _t0.Sample(sampler_t0, float2((float)sign(i.texcoord.z) * (t3 * i.texcoord3.z), t3 * i.texcoord3.y)).x;
        	float t5 = _t0.Sample(sampler_t0, float2((float)sign(i.texcoord1.z) * (t3 * i.texcoord3.x), t3 * i.texcoord3.z)).x;
        	float t6 = _t0.Sample(sampler_t0, float2(-(float)sign(i.texcoord2.z) * (t3 * i.texcoord3.x), t3 * i.texcoord3.y)).x;
        	float t7 = 6.28999996 * (t4 * (abs(i.texcoord.z) / t2) + abs(i.texcoord1.z) / t2 * t5 + t6 * (abs(i.texcoord2.z) / t2)) - i.color.w;
        	float t8 = t7 * _pad_cb0[11].x;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord3;
        	float t1 = 1 / length(t0);
        	float3 t9 = t0 * t1;
        	float3 t10 = normalize(_pad_cb1[4].xyz - i.texcoord3);
        	float3 t11 = t8 * lerp(_pad_cb0[9].xyz, _pad_cb0[10].xyz, t7);
        	clip(t4 * (abs(i.texcoord.z) / t2) + abs(i.texcoord1.z) / t2 * t5 + t6 * (abs(i.texcoord2.z) / t2) + 0.400000006 * (1 - i.color.w) + 0.200000003 - _pad_cb0[11].y);
        	float3 t12 = _pad_cb0[4].xyz * i.texcoord3.x + i.texcoord3.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord3.z + _pad_cb0[7].xyz;
        	float4 t13;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t14 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord3.x + i.texcoord3.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord3.z + _pad_cb3[4].xyz : i.texcoord3) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t15 = max(0.25 * t14.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t13 = _t2.Sample(sampler_t2, float3(t15, t14.yz));
        	} else {
        		t13 = 1;
        	}
        	float3 t16 = normalize(float3(i.texcoord.z, i.texcoord1.z, i.texcoord2.z));
        	float t17 = dot(t16, t10);
        	float t18 = 1 - abs(t17);
        	float t19 = t18 * t18;
        	float t20 = saturate(dot(t16, t9));
        	float t21 = 1 - t20;
        	float t22 = t21 * t21;
        	float3 t23 = t0 * t1 + t10;
        	float t24 = saturate(dot(t9, t23 * rsqrt(max(dot(t23, t23), 0.00100000005))));
        	float t25 = dot((float2)t24, (float2)t24) - 0.5;
        	float2 t26 = t20 * float2((t25 * (t18 * (t19 * t19)) + 1) * (t25 * (t21 * (t22 * t22)) + 1), 0.999999881 * (0.5 / (abs(t17) + t20 + 0.00000999999975)));
        	float t27 = 1 - t24;
        	float t28 = t27 * t27;
        	float t29 = 0.959999979 * (t27 * (t28 * t28)) + 0.0399999991;
        	float t30 = _t1.Sample(sampler_t1, dot(t12, t12)).x;
        	float t31 = saturate(dot(_pad_cb2[46], t13)) * t30;
        	float3 t32 = t31 * _pad_cb0[2].xyz;
        	return float4(0.959999979 * t11 * (t26.x * t32) + t29 * (t32 * t26.y), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "DEFERRED"
        ZWrite On
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Explosion.p0.16.Vertex + Explosion.p0.20.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float _OffsetMultiply;
        float _GaussianTiling;
        
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        	float4 unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord4 : TEXCOORD4;
        };
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord4 : TEXCOORD4;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        SamplerState sampler_t0;
        float4x4 unity_ObjectToWorld;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = mul(i.tangent.xyz, (float3x3)unity_ObjectToWorld).yzx;
        	float2 t1 = mul(i.position, (float4x2)unity_ObjectToWorld).yx;
        	float t2 = 10 * i.color.x * _pad_cb0[4].y;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float t4 = dot(float4(unity_ObjectToWorld[0].z, unity_ObjectToWorld[1].z, unity_ObjectToWorld[2].z, unity_ObjectToWorld[3].z), i.position) * t2;
        	float3 t5 = float3(dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	float t6 = abs(normalize(t5).x);
        	float t7 = abs(normalize(t5).z);
        	float t8 = abs(normalize(t5).y);
        	float t9 = t8 + t7 + t6 + 0.00000999999975;
        	float t10 = _t0.SampleLevel(sampler_t0, float2(-(float)sign(normalize(t5).x) * (t1.y * t2), t1.x * t2), 0).x;
        	float t11 = _t0.SampleLevel(sampler_t0, float2(t1.y * t2 * (float)sign(normalize(t5).y), t4), 0).x;
        	float t12 = _t0.SampleLevel(sampler_t0, float2(t4 * (float)sign(normalize(t5).z), t1.x * t2), 0).x;
        	float t13 = t12 * (t7 / t9) + t8 / t9 * t11 + t10 * (t6 / t9);
        	float3 t14 = i.normal * _pad_cb0[4].x * t13 + i.position.xyz;
        	float4 t15 = mul(float4(t14, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t15.x + t15.y * _pad_cb2[18] + _pad_cb2[19] * t15.z + _pad_cb2[20] * t15.w;
        	o.texcoord = float4(normalize(t0.zyx).x, t3 * (normalize(t5).y * normalize(t0.zyx).y - normalize(t5).x * normalize(t0.zyx).z), normalize(t5).z, dot(float4(unity_ObjectToWorld[0].x, unity_ObjectToWorld[1].x, unity_ObjectToWorld[2].x, unity_ObjectToWorld[3].x), float4(t14, i.position.w)));
        	o.texcoord1 = float4(normalize(t0.zyx).z, t3 * (normalize(t5).x * normalize(t0.zyx).x - normalize(t5).z * normalize(t0.zyx).y), normalize(t5).y, dot(float4(unity_ObjectToWorld[0].y, unity_ObjectToWorld[1].y, unity_ObjectToWorld[2].y, unity_ObjectToWorld[3].y), float4(t14, i.position.w)));
        	o.texcoord2 = float4(normalize(t0.zyx).y, t3 * (normalize(t5).z * normalize(t0.zyx).z - normalize(t5).y * normalize(t0.zyx).x), normalize(t5).x, dot(float4(unity_ObjectToWorld[0].z, unity_ObjectToWorld[1].z, unity_ObjectToWorld[2].z, unity_ObjectToWorld[3].z), float4(t14, i.position.w)));
        	o.color = i.color;
        	o.texcoord4 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float t1 = abs(i.texcoord.z) + abs(i.texcoord1.z) + abs(i.texcoord2.z) + 0.00000999999975;
        	float t2 = 10 * i.color.x * _pad_cb0[4].y;
        	float t3 = _t0.Sample(sampler_t0, float2((float)sign(i.texcoord.z) * (i.texcoord2.w * t2), i.texcoord1.w * t2)).x;
        	float t4 = _t0.Sample(sampler_t0, float2(-(float)sign(i.texcoord2.z) * (t2 * i.texcoord.w), t2 * i.texcoord1.w)).x;
        	float t0 = i.texcoord2.w * t2;
        	float t5 = _t0.Sample(sampler_t0, float2(i.texcoord.w * t2 * (float)sign(i.texcoord1.z), t0)).x;
        	float t6 = 6.28999996 * (t3 * (abs(i.texcoord.z) / t1) + abs(i.texcoord1.z) / t1 * t5 + t4 * (abs(i.texcoord2.z) / t1)) - i.color.w;
        	clip(t3 * (abs(i.texcoord.z) / t1) + abs(i.texcoord1.z) / t1 * t5 + t4 * (abs(i.texcoord2.z) / t1) + 0.400000006 * (1 - i.color.w) + 0.200000003 - _pad_cb0[7].y);
        	float3 t7 = t6 * _pad_cb0[7].x * lerp(_pad_cb0[5].xyz, _pad_cb0[6].xyz, t6);
        	float3 t8 = normalize(float3(i.texcoord.z, i.texcoord1.z, i.texcoord2.z));
        	o.sv_target = float4(0.959999979 * t7, 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, 0);
        	o.sv_target2 = float4(0.5 * t8 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t7), 1);
        
        	return o;
        }
        
        ENDHLSL
    }
}
}
