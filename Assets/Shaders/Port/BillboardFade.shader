// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Transparent+0'), ('RenderType', 'Transparent')]
// subshader 0: 装配 2/2 个 pass
Shader "Raft/Port/BillboardFade"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _DepthFade ("Depth Fade", Color) = (1,0,1,0)
    _Transparency ("Transparency", Color) = (1,0,1,0)
    _Color ("Color", Float) = 0
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Transparent" "Queue"="Transparent+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: BillboardFade.p0.0.Vertex + BillboardFade.p0.6.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB3_10;
        float4 _uCB3_11;
        float4 _uCB3_17;
        float4 _uCB3_18;
        float4 _uCB3_19;
        float4 _uCB3_20;
        float4 _uCB3_9;
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord7 : TEXCOORD7;
        };
        Texture2D _t0;
        Texture2D _t1;
        TextureCube _t2;
        TextureCube _t3;
        Texture3D _t4;
        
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
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t4;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = float2(length(_pad_cb2[0].xyz), length(_pad_cb2[1].xyz)) * i.position.xy;
        	float2 t1 = float2(normalize(float3(_uCB3_9.x, _uCB3_10.x, _uCB3_11.x)).x, normalize(float3(_uCB3_9.y, _uCB3_10.y, _uCB3_11.y)).x);
        	float2 t2 = float2(normalize(float3(_uCB3_9.x, _uCB3_10.x, _uCB3_11.x)).y, normalize(float3(_uCB3_9.y, _uCB3_10.y, _uCB3_11.y)).y);
        	float2 t3 = float2(normalize(float3(_uCB3_9.x, _uCB3_10.x, _uCB3_11.x)).z, normalize(float3(_uCB3_9.y, _uCB3_10.y, _uCB3_11.y)).z);
        	float3 t4 = normalize(float3(_uCB3_9.z, _uCB3_10.z, _uCB3_11.z));
        	float t5 = dot(i.normal.xy, t1) + i.normal.z * -t4.x;
        	float t6 = dot(i.normal.xy, t2) + i.normal.z * -t4.y;
        	float t7 = dot(i.normal.xy, t3) + i.normal.z * -t4.z;
        	float3 t8 = normalize(float3(t5, t6, t7));
        	float t9 = dot(_pad_cb2[4].xyz, t8);
        	float t10 = dot(_pad_cb2[5].xyz, t8);
        	float t11 = dot(_pad_cb2[6].xyz, t8);
        	float3 t12 = float3(dot(t0, t1), dot(t0, t2), dot(t0, t3)) + length(_pad_cb2[2].xyz) * i.position.z * -t4 + _pad_cb2[3].xyz;
        	float4 t13 = _pad_cb2[4] * t12.x + t12.y * _pad_cb2[5] + _pad_cb2[6] * t12.z + _pad_cb2[7] * i.position.w;
        	float4 t14 = _pad_cb2[0] * t13.x + t13.y * _pad_cb2[1] + _pad_cb2[2] * t13.z;
        	float4 t15 = t14 + _pad_cb2[3];
        	float4 t16 = _uCB3_17 * t15.x + t15.y * _uCB3_18 + _uCB3_19 * t15.z;
        	float t17 = 0.5 * (_uCB3_20.w * t15.w + t16.w);
        	o.sv_position = _uCB3_20 * t15.w + t16;
        	o.texcoord = i.texcoord.xy * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	o.texcoord1 = normalize(float3(t9, t10, t11));
        	o.texcoord2 = _pad_cb2[3].xyz * t13.w + t14.xyz;
        	o.texcoord3 = float4(t17 + 0.5 * (_uCB3_20.x * t15.w + t16.x), t17 + 0.5 * (_uCB3_20.y * t15.w + t16.y) * _pad_cb1[5].x, _uCB3_20.zw * t15.w + t16.zw);
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t2 = i.texcoord3 + float4(0, 0, 0, 0.00000000000999999996);
        	float t3 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).w;
        	float t4 = _t1.Sample(sampler_t1, t2.xy / t2.w).x;
        	float3 t0 = _pad_cb1[4].xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float4 t5 = float4(t1 * t0, min(abs((1 / (_pad_cb1[7].z * t4 + _pad_cb1[7].w) - 1 / (_pad_cb1[7].z * (t2.z / t2.w) + _pad_cb1[7].w)) / _pad_cb0[7].x), 1) * t3);
        	float4 t6;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t7 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord2.z + _pad_cb4[4].xyz : i.texcoord2) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t8 = max(0.25 * t7.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t6 = _t4.Sample(sampler_t4, float3(t8, t7.yz));
        	} else {
        		t6 = 1;
        	}
        	float t9 = saturate(dot(_pad_cb2[46], t6));
        	float3 t10 = t9 * _pad_cb0[2].xyz;
        	float3 t11 = reflect(-t5.xyz, i.texcoord1);
        	float3 t12;
        	if (_pad_cb3[2].w > 0) {
        		float3 t13 = normalize(t11);
        		float3 t14 = t13 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord2) / t13 : (_pad_cb3[1].xyz - i.texcoord2) / t13;
        		float t15 = min(t14.z, min(t14.y, t14.x));
        		t12 = i.texcoord2 - _pad_cb3[2].xyz + t13 * t15;
        	} else {
        		t12 = t11;
        	}
        	float4 t17 = _t2.SampleLevel(sampler_t2, t12, 0);
        	float t16 = pow(_pad_cb3[3].w * (t17.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t18 = t17.xyz;
        	float3 t19 = t16 * t17.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t20 = normalize(t11);
        			float3 t21 = t20 > 0 ? (_pad_cb3[4].xyz - i.texcoord2) / t20 : (_pad_cb3[5].xyz - i.texcoord2) / t20;
        			float t22 = min(t21.z, min(t21.y, t21.x));
        			t11 = i.texcoord2 - _pad_cb3[6].xyz + t20 * t22;
        		}
        		float4 t23 = _t3.SampleLevel(sampler_t3, t11, 0);
        		float t24 = pow(_pad_cb3[7].w * (t23.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t19 = lerp(t23.xyz * t24, t16 * t18, _pad_cb3[1].w);
        	}
        	float3 t25 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float3 t26 = t25 * rsqrt(max(dot(t25, t25), 0.00100000005));
        	float t27 = 1 - saturate(dot(_WorldSpaceLightPos0.xyz, t26));
        	float t28 = t27 * t27;
        	float t29 = 0.959999979 * (t27 * (t28 * t28)) + 0.0399999991;
        	float3 t30 = normalize(i.texcoord1);
        	float t31 = saturate(dot(t30, t26));
        	float t32 = -0.999996006 * (t31 * t31) + 1;
        	float t33 = dot(t30, t5.xyz);
        	float t34 = 1 - abs(t33);
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float2 t37 = float2(-0.5, 0.959999979) * t36 + float2(1, 0.0399999991);
        	float t38 = saturate(dot(_WorldSpaceLightPos0.xyz, t30));
        	float t39 = 1 - t38;
        	float t40 = t39 * t39;
        	float2 t41 = t38 * float2((-0.5 * t39 * (t40 * t40) + 1) * t37.x, 3.14159274 * (0.00000127323960 / (t32 * t32 + 0.000000100000001) * (0.5 / (t38 * (0.998000026 * abs(t33) + 0.00200000009) + abs(t33) * (0.998000026 * t38 + 0.00200000009) + 0.00000999999975))));
        	return float4(0.959999979 * _pad_cb0[4].xyz * (t41.x * t10) + t29 * (t10 * t41.y) + 0.999995947 * t19 * t37.y + _pad_cb0[4].xyz * t5.w, t5.w * _pad_cb0[7].y);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend SrcAlpha One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: BillboardFade.p0.8.Vertex + BillboardFade.p0.15.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_2;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_7;
        float4 _uCB2_46;
        float4 _uCB4_0;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _ProjectionParams : packoffset(c5);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        };
        Texture2D _t0;
        Texture2D _t1;
        TextureCube _t2;
        TextureCube _t3;
        Texture3D _t4;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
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
        	float4 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t4;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float4 t2 = i.texcoord3 + float4(0, 0, 0, 0.00000000000999999996);
        	float t3 = _t0.Sample(sampler_t0, i.texcoord * _uCB0_5.xy + _uCB0_5.zw).w;
        	float t4 = _t1.Sample(sampler_t1, t2.xy / t2.w).x;
        	float3 t0 = _pad_cb0[4].xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float4 t5 = float4(t1 * t0, min(abs((1 / (_pad_cb0[7].z * t4 + _pad_cb0[7].w) - 1 / (_pad_cb0[7].z * (t2.z / t2.w) + _pad_cb0[7].w)) / _uCB0_7.x), 1) * t3);
        	float4 t6;
        	if (_uCB4_0.x == 1) {
        		float3 t7 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord2.x + i.texcoord2.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord2.z + _uCB4_4.xyz : i.texcoord2) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t8 = max(0.25 * t7.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		t6 = _t4.Sample(sampler_t4, float3(t8, t7.yz));
        	} else {
        		t6 = 1;
        	}
        	float t9 = saturate(dot(_uCB2_46, t6));
        	float3 t10 = t9 * _uCB0_2.xyz;
        	float3 t11 = reflect(-t5.xyz, i.texcoord1);
        	float3 t12;
        	if (_pad_cb2[2].w > 0) {
        		float3 t13 = normalize(t11);
        		float3 t14 = t13 > 0 ? (_pad_cb2[0].xyz - i.texcoord2) / t13 : (_pad_cb2[1].xyz - i.texcoord2) / t13;
        		float t15 = min(t14.z, min(t14.y, t14.x));
        		t12 = i.texcoord2 - _pad_cb2[2].xyz + t13 * t15;
        	} else {
        		t12 = t11;
        	}
        	float4 t17 = _t2.SampleLevel(sampler_t2, t12, 0);
        	float t16 = pow(_pad_cb2[3].w * (t17.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t18 = t17.xyz;
        	float3 t19 = t16 * t17.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t20 = normalize(t11);
        			float3 t21 = t20 > 0 ? (_pad_cb2[4].xyz - i.texcoord2) / t20 : (_pad_cb2[5].xyz - i.texcoord2) / t20;
        			float t22 = min(t21.z, min(t21.y, t21.x));
        			t11 = i.texcoord2 - _pad_cb2[6].xyz + t20 * t22;
        		}
        		float4 t23 = _t3.SampleLevel(sampler_t3, t11, 0);
        		float t24 = pow(_pad_cb2[7].w * (t23.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t19 = lerp(t23.xyz * t24, t16 * t18, _pad_cb2[1].w);
        	}
        	float3 t25 = t0 * t1 + unity_ObjectToWorld[0].xyz;
        	float3 t26 = t25 * rsqrt(max(dot(t25, t25), 0.00100000005));
        	float t27 = 1 - saturate(dot(unity_ObjectToWorld[0].xyz, t26));
        	float t28 = t27 * t27;
        	float t29 = 0.959999979 * (t27 * (t28 * t28)) + 0.0399999991;
        	float3 t30 = normalize(i.texcoord1);
        	float t31 = saturate(dot(t30, t26));
        	float t32 = -0.999996006 * (t31 * t31) + 1;
        	float t33 = dot(t30, t5.xyz);
        	float t34 = 1 - abs(t33);
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float2 t37 = float2(-0.5, 0.959999979) * t36 + float2(1, 0.0399999991);
        	float t38 = saturate(dot(unity_ObjectToWorld[0].xyz, t30));
        	float t39 = 1 - t38;
        	float t40 = t39 * t39;
        	float2 t41 = t38 * float2((-0.5 * t39 * (t40 * t40) + 1) * t37.x, 3.14159274 * (0.00000127323960 / (t32 * t32 + 0.000000100000001) * (0.5 / (t38 * (0.998000026 * abs(t33) + 0.00200000009) + abs(t33) * (0.998000026 * t38 + 0.00200000009) + 0.00000999999975))));
        	return float4(0.959999979 * _uCB0_4.xyz * (t41.x * t10) + t29 * (t10 * t41.y) + 0.999995947 * t19 * t37.y + _uCB0_4.xyz * t5.w, t5.w * _uCB0_7.y);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float3 t3 = normalize(_pad_cb1[4].xyz - i.texcoord2);
        	float3 t4 = _pad_cb0[4].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord2.z + _pad_cb0[7].xyz;
        	float4 t5;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t6 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord2.z + _pad_cb3[4].xyz : i.texcoord2) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t7 = max(0.25 * t6.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t5 = _t3.Sample(sampler_t3, float3(t7, t6.yz));
        	} else {
        		t5 = 1;
        	}
        	float t8 = dot(t4, t4);
        	float t9 = saturate(dot(_pad_cb2[46], t5)) * _t2.Sample(sampler_t2, t8).x;
        	float3 t10 = t9 * _pad_cb0[2].xyz;
        	float3 t11 = normalize(i.texcoord1);
        	float t12 = dot(t11, t3);
        	float t13 = 1 - abs(t12);
        	float t14 = t13 * t13;
        	float t15 = saturate(dot(t11, t2));
        	float t16 = 1 - t15;
        	float t17 = t16 * t16;
        	float4 t18 = i.texcoord3 + float4(0, 0, 0, 0.00000000000999999996);
        	float3 t19 = t0 * t1 + t3;
        	float3 t20 = t19 * rsqrt(max(dot(t19, t19), 0.00100000005));
        	float t21 = 1 - saturate(dot(t2, t20));
        	float t22 = t21 * t21;
        	float t23 = 0.959999979 * (t21 * (t22 * t22)) + 0.0399999991;
        	float t24 = saturate(dot(t11, t20));
        	float t25 = -0.999996006 * (t24 * t24) + 1;
        	float2 t26 = t15 * float2((-0.5 * t13 * (t14 * t14) + 1) * (-0.5 * t16 * (t17 * t17) + 1), 3.14159274 * (0.00000127323960 / (t25 * t25 + 0.000000100000001) * (0.5 / (t15 * (0.998000026 * abs(t12) + 0.00200000009) + abs(t12) * (0.998000026 * t15 + 0.00200000009) + 0.00000999999975))));
        	float t27 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).w;
        	float t28 = _t1.Sample(sampler_t1, t18.xy / t18.w).x;
        	return float4(0.959999979 * _pad_cb0[8].xyz * (t26.x * t10) + t23 * (t10 * t26.y), min(abs((1 / (_pad_cb1[7].z * t28 + _pad_cb1[7].w) - 1 / (_pad_cb1[7].z * (t18.z / t18.w) + _pad_cb1[7].w)) / _pad_cb0[11].x), 1) * t27 * _pad_cb0[11].y);
        }
        
        ENDHLSL
    }
}
}
