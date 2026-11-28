// subshader 0 tags: [('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/BuildingShader"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    __dirty ("__dirty", Float) = 1
    _Color2 ("Color2", Float) = 0
    _Color1 ("Color1", Float) = 0
    _Emission ("Emission", Color) = (0,0,1,0)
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
        // 变体来源: BuildingShader.p0.0.Vertex + BuildingShader.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB1_17;
        float4 _uCB1_18;
        float4 _uCB1_19;
        float4 _uCB1_20;
        cbuffer UnityPerFrame : register(b0)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord4 : TEXCOORD4;
        	float4 texcoord5 : TEXCOORD5;
        };
        TextureCube _t0;
        TextureCube _t1;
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
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord4 : TEXCOORD4;
        	float4 texcoord5 : TEXCOORD5;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[0] * i.position.x + i.position.y * _pad_cb0[1] + _pad_cb0[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb0[3];
        	float t2 = dot(_pad_cb0[4].xyz, i.normal);
        	float t3 = dot(_pad_cb0[5].xyz, i.normal);
        	float t4 = dot(_pad_cb0[6].xyz, i.normal);
        	o.sv_position = _uCB1_17 * t1.x + t1.y * _uCB1_18 + _uCB1_19 * t1.z + _uCB1_20 * t1.w;
        	o.texcoord = normalize(float3(t2, t3, t4));
        	o.texcoord1 = _pad_cb0[3].xyz * i.position.w + t0.xyz;
        	o.texcoord4 = 0;
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb1[4].xyz - i.texcoord1;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float t3 = 1 - dot(i.texcoord, t2);
        	float t4 = t3 * t3;
        	float t5 = t3 * (t4 * t4);
        	float3 t6 = lerp(_pad_cb0[4].xyz, _pad_cb0[5].xyz, t5);
        	float4 t7;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t8 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.x + i.texcoord1.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord1.z + _pad_cb4[4].xyz : i.texcoord1) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t9 = max(0.25 * t8.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t7 = _t2.Sample(sampler_t2, float3(t9, t8.yz));
        	} else {
        		t7 = 1;
        	}
        	float t10 = saturate(dot(_pad_cb2[46], t7));
        	float3 t11 = reflect(-t2, i.texcoord);
        	float3 t12 = t10 * _pad_cb0[2].xyz;
        	float3 t13;
        	if (_pad_cb3[2].w > 0) {
        		float3 t14 = normalize(t11);
        		float3 t15 = t14 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord1) / t14 : (_pad_cb3[1].xyz - i.texcoord1) / t14;
        		float t16 = min(t15.z, min(t15.y, t15.x));
        		t13 = i.texcoord1 - _pad_cb3[2].xyz + t14 * t16;
        	} else {
        		t13 = t11;
        	}
        	float4 t18 = _t0.SampleLevel(sampler_t0, t13, 6);
        	float3 t19 = t18.xyz;
        	float t17 = pow(_pad_cb3[3].w * (t18.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t20 = t17 * t18.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t21 = normalize(t11);
        			float3 t22 = t21 > 0 ? (_pad_cb3[4].xyz - i.texcoord1) / t21 : (_pad_cb3[5].xyz - i.texcoord1) / t21;
        			float t23 = min(t22.z, min(t22.y, t22.x));
        			t11 = i.texcoord1 - _pad_cb3[6].xyz + t21 * t23;
        		}
        		float4 t24 = _t1.SampleLevel(sampler_t1, t11, 6);
        		float t25 = pow(_pad_cb3[7].w * (t24.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t20 = lerp(t24.xyz * t25, t17 * t19, _pad_cb3[1].w);
        	}
        	float3 t26 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float t27 = saturate(dot(_WorldSpaceLightPos0.xyz, t26 * rsqrt(max(dot(t26, t26), 0.00100000005))));
        	float t28 = dot((float2)t27, (float2)t27) - 0.5;
        	float t29 = 1 - t27;
        	float t30 = t29 * t29;
        	float t31 = 0.959999979 * (t29 * (t30 * t30)) + 0.0399999991;
        	float3 t32 = normalize(i.texcoord);
        	float t33 = dot(t32, t2);
        	float t34 = 1 - abs(t33);
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float t37 = 0.0000000223517418 * t36 + 0.0399999991;
        	float t38 = saturate(dot(_WorldSpaceLightPos0.xyz, t32));
        	float t39 = 1 - t38;
        	float t40 = t39 * t39;
        	float2 t41 = t38 * float2((t28 * t36 + 1) * (t28 * (t39 * (t40 * t40)) + 1), 0.999999881 * (0.5 / (abs(t33) + t38 + 0.00000999999975)));
        	return float4(0.959999979 * t6 * (t41.x * t12) + t31 * (t12 * t41.y) + 0.5 * t20 * t37 + t6 * _pad_cb0[6].x, 1);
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
        // 变体来源: BuildingShader.p0.20.Vertex + BuildingShader.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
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
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        TextureCube _t0;
        TextureCube _t1;
        Texture3D _t2;
        
        struct VS_IN
        {
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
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
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        float4x4 unity_ObjectToWorld;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb1[4].xyz - i.texcoord1;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float t3 = 1 - dot(i.texcoord, t2);
        	float t4 = t3 * t3;
        	float t5 = t3 * (t4 * t4);
        	float3 t6 = lerp(_pad_cb0[4].xyz, _pad_cb0[5].xyz, t5);
        	float4 t7;
        	if (_uCB4_0.x == 1) {
        		float3 t8 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.x + i.texcoord1.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord1.z + _uCB4_4.xyz : i.texcoord1) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t9 = max(0.25 * t8.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		t7 = _t2.Sample(sampler_t2, float3(t9, t8.yz));
        	} else {
        		t7 = 1;
        	}
        	float t10 = saturate(dot(_uCB2_46, t7));
        	float3 t11 = reflect(-t2, i.texcoord);
        	float3 t12 = t10 * unity_ObjectToWorld[2].xyz;
        	float3 t13;
        	if (_uCB3_2.w > 0) {
        		float3 t14 = normalize(t11);
        		float3 t15 = t14 > 0 ? (_uCB3_0.xyz - i.texcoord1) / t14 : (_uCB3_1.xyz - i.texcoord1) / t14;
        		float t16 = min(t15.z, min(t15.y, t15.x));
        		t13 = i.texcoord1 - _uCB3_2.xyz + t14 * t16;
        	} else {
        		t13 = t11;
        	}
        	float4 t18 = _t0.SampleLevel(sampler_t0, t13, 6);
        	float3 t19 = t18.xyz;
        	float t17 = pow(_uCB3_3.w * (t18.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t20 = t17 * t18.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t21 = normalize(t11);
        			float3 t22 = t21 > 0 ? (_uCB3_4.xyz - i.texcoord1) / t21 : (_uCB3_5.xyz - i.texcoord1) / t21;
        			float t23 = min(t22.z, min(t22.y, t22.x));
        			t11 = i.texcoord1 - _uCB3_6.xyz + t21 * t23;
        		}
        		float4 t24 = _t1.SampleLevel(sampler_t1, t11, 6);
        		float t25 = pow(_uCB3_7.w * (t24.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t20 = lerp(t24.xyz * t25, t17 * t19, _uCB3_1.w);
        	}
        	float3 t26 = t0 * t1 + _uCB2_0.xyz;
        	float t27 = saturate(dot(_uCB2_0.xyz, t26 * rsqrt(max(dot(t26, t26), 0.00100000005))));
        	float t28 = dot((float2)t27, (float2)t27) - 0.5;
        	float t29 = 1 - t27;
        	float t30 = t29 * t29;
        	float t31 = 0.959999979 * (t29 * (t30 * t30)) + 0.0399999991;
        	float3 t32 = normalize(i.texcoord);
        	float t33 = dot(t32, t2);
        	float t34 = 1 - abs(t33);
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float t37 = 0.0000000223517418 * t36 + 0.0399999991;
        	float t38 = saturate(dot(_uCB2_0.xyz, t32));
        	float t39 = 1 - t38;
        	float t40 = t39 * t39;
        	float2 t41 = t38 * float2((t28 * t36 + 1) * (t28 * (t39 * (t40 * t40)) + 1), 0.999999881 * (0.5 / (abs(t33) + t38 + 0.00000999999975)));
        	return float4(0.959999979 * t6 * (t41.x * t12) + t31 * (t12 * t41.y) + 0.5 * t20 * t37 + t6 * _pad_cb0[6].x, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord1;
        	float t1 = 1 / length(t0);
        	float3 t6 = t0 * t1;
        	float3 t2 = normalize(_pad_cb0[4].xyz - i.texcoord1);
        	float t3 = 1 - dot(i.texcoord, t2);
        	float t4 = t3 * t3;
        	float t5 = t3 * (t4 * t4);
        	float3 t7 = lerp(_uCB0_8.xyz, _uCB0_9.xyz, t5);
        	float3 t8 = _uCB0_2.xyz * i.texcoord1.x + i.texcoord1.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord1.z + _uCB0_5.xyz;
        	float4 t9;
        	if (_uCB3_0.x == 1) {
        		float3 t10 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord1.x + i.texcoord1.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord1.z + _uCB3_4.xyz : i.texcoord1) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t11 = max(0.25 * t10.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t9 = _t1.Sample(sampler_t1, float3(t11, t10.yz));
        	} else {
        		t9 = 1;
        	}
        	float t12 = dot(t8, t8);
        	float t13 = saturate(dot(_pad_cb1[46], t9)) * _t0.Sample(sampler_t0, t12).x;
        	float3 t14 = t13 * _uCB0_6.xyz;
        	float3 t15 = t0 * t1 + t2;
        	float t16 = saturate(dot(t6, t15 * rsqrt(max(dot(t15, t15), 0.00100000005))));
        	float t17 = dot((float2)t16, (float2)t16) - 0.5;
        	float t18 = 1 - t16;
        	float t19 = t18 * t18;
        	float t20 = 0.959999979 * (t18 * (t19 * t19)) + 0.0399999991;
        	float3 t21 = normalize(i.texcoord);
        	float t22 = dot(t21, t2);
        	float t23 = 1 - abs(t22);
        	float t24 = t23 * t23;
        	float t25 = saturate(dot(t21, t6));
        	float t26 = 1 - t25;
        	float t27 = t26 * t26;
        	float2 t28 = t25 * float2((t17 * (t23 * (t24 * t24)) + 1) * (t17 * (t26 * (t27 * t27)) + 1), 0.999999881 * (0.5 / (abs(t22) + t25 + 0.00000999999975)));
        	return float4(0.959999979 * t7 * (t28.x * t14) + t20 * (t14 * t28.y), 1);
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
        // 变体来源: BuildingShader.p0.50.Vertex + BuildingShader.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB1_17;
        float4 _uCB1_18;
        float4 _uCB1_19;
        float4 _uCB1_20;
        cbuffer UnityPerFrame : register(b0)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord3 : TEXCOORD3;
        };
        
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        };
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord3 : TEXCOORD3;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[0] * i.position.x + i.position.y * _pad_cb0[1] + _pad_cb0[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb0[3];
        	float t2 = dot(_pad_cb0[4].xyz, i.normal);
        	float t3 = dot(_pad_cb0[5].xyz, i.normal);
        	float t4 = dot(_pad_cb0[6].xyz, i.normal);
        	o.sv_position = _uCB1_17 * t1.x + t1.y * _uCB1_18 + _uCB1_19 * t1.z + _uCB1_20 * t1.w;
        	o.texcoord = normalize(float3(t2, t3, t4));
        	o.texcoord1 = _pad_cb0[3].xyz * i.position.w + t0.xyz;
        	o.texcoord3 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = normalize(_pad_cb1[4].xyz - i.texcoord1);
        	float t1 = 1 - dot(i.texcoord, t0);
        	float t2 = t1 * t1;
        	float t3 = t2 * t2 * t1;
        	float3 t4 = lerp(_pad_cb0[4].xyz, _pad_cb0[5].xyz, t3);
        	o.sv_target = float4(0.959999979 * t4, 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, 0);
        	o.sv_target2 = float4(0.5 * i.texcoord + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t4 * _pad_cb0[6].x), 1);
        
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
        // 变体来源: BuildingShader.p0.62.Vertex + BuildingShader.p0.68.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b1)
        {
        };
        
        struct VS_IN
        {
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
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
        	float3 texcoord6 : TEXCOORD6;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        };
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = normalize(_pad_cb1[4].xyz - i.texcoord1);
        	float t1 = 1 - dot(i.texcoord, t0);
        	float t2 = t1 * t1;
        	float t3 = t2 * t2 * t1;
        	float3 t4 = lerp(_pad_cb0[4].xyz, _pad_cb0[5].xyz, t3);
        	o.sv_target = float4(0.959999979 * t4, 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, 0);
        	o.sv_target2 = float4(0.5 * i.texcoord + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t4 * _pad_cb0[6].x), 1);
        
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
