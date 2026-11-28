// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Transparent+0'), ('RenderType', 'Transparent')]
// subshader 0: 装配 3/3 个 pass
Shader "Raft/Port/ParticleShader_Fresnel"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _OpacityClamp ("OpacityClamp", Color) = (0,0,0.2,0)
    _TransitionDistance ("TransitionDistance", Float) = 75
    _TextureSample0 ("Texture Sample 0", 2D) = "white" {}
    _Falloff ("Falloff", Float) = 0.5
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
        // 变体来源: ParticleShader_Fresnel.p0.0.Vertex + ParticleShader_Fresnel.p0.6.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _texcoord_ST;
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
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
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float t2 = dot(_pad_cb1[4].xyz, i.normal);
        	float t3 = dot(_pad_cb1[5].xyz, i.normal);
        	float t4 = dot(_pad_cb1[6].xyz, i.normal);
        	o.sv_position = _uCB2_17 * t1.x + t1.y * _uCB2_18 + _uCB2_19 * t1.z + _uCB2_20 * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	o.texcoord1 = normalize(float3(t2, t3, t4));
        	o.texcoord2 = _pad_cb1[3].xyz * i.position.w + t0.xyz;
        	o.color = i.color;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb1[4].xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float3 t3 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw).xyz;
        	float4 t4;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t5 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord2.z + _pad_cb4[4].xyz : i.texcoord2) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t6 = max(0.25 * t5.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t4 = _t3.Sample(sampler_t3, float3(t6, t5.yz));
        	} else {
        		t4 = 1;
        	}
        	float t7 = saturate(dot(_pad_cb2[46], t4));
        	float3 t8 = reflect(-t2, i.texcoord1);
        	float3 t9 = t7 * _pad_cb0[2].xyz;
        	float3 t10;
        	if (_pad_cb3[2].w > 0) {
        		float3 t11 = normalize(t8);
        		float3 t12 = t11 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord2) / t11 : (_pad_cb3[1].xyz - i.texcoord2) / t11;
        		float t13 = min(t12.z, min(t12.y, t12.x));
        		t10 = i.texcoord2 - _pad_cb3[2].xyz + t11 * t13;
        	} else {
        		t10 = t8;
        	}
        	float4 t15 = _t1.SampleLevel(sampler_t1, t10, 6);
        	float3 t16 = t15.xyz;
        	float t14 = pow(_pad_cb3[3].w * (t15.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t17 = t14 * t15.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t18 = normalize(t8);
        			float3 t19 = t18 > 0 ? (_pad_cb3[4].xyz - i.texcoord2) / t18 : (_pad_cb3[5].xyz - i.texcoord2) / t18;
        			float t20 = min(t19.z, min(t19.y, t19.x));
        			t8 = i.texcoord2 - _pad_cb3[6].xyz + t18 * t20;
        		}
        		float4 t21 = _t2.SampleLevel(sampler_t2, t8, 6);
        		float t22 = pow(_pad_cb3[7].w * (t21.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t17 = lerp(t21.xyz * t22, t14 * t16, _pad_cb3[1].w);
        	}
        	float3 t23 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float t24 = 1 - saturate(dot(_WorldSpaceLightPos0.xyz, t23 * rsqrt(max(dot(t23, t23), 0.00100000005))));
        	float t25 = t24 * t24;
        	float t26 = 0.959999979 * (t24 * (t25 * t25)) + 0.0399999991;
        	float3 t27 = normalize(i.texcoord1);
        	float t28 = saturate(dot(_WorldSpaceLightPos0.xyz, t27));
        	float t29 = dot(t27, t2);
        	float t30 = t28 * (0.999999881 * (0.5 / (abs(t29) + t28 + 0.00000999999975)));
        	float t31 = 1 - abs(t29);
        	float t32 = t31 * t31;
        	float t33 = 0.0000000223517418 * (t31 * (t32 * t32)) + 0.0399999991;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw).w;
        	return float4(t9 * t30 * t26 + t33 * (0.5 * t17) + t3 * i.color.xyz, saturate(pow(1 - dot(i.texcoord1, t2), 2.5) * (clamp(0.333333343 * (_pad_cb0[2].x + _pad_cb0[2].y + _pad_cb0[2].z), _pad_cb0[5].x, 1) * t34 * (1 - min(pow(length(i.texcoord2 - _pad_cb1[4].xyz) / _pad_cb0[5].y, _pad_cb0[5].z), 1))) * i.color.w));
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
        // 变体来源: ParticleShader_Fresnel.p0.8.Vertex + ParticleShader_Fresnel.p0.15.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB0_2;
        float4 _uCB0_3;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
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
        float4 _uCB3_7;
        float4 _uCB4_0;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        TextureCube _t1;
        TextureCube _t2;
        Texture3D _t3;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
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
        	float4 color : COLOR;
        	float3 texcoord3 : TEXCOORD3;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb0[4].xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float3 t3 = _t0.Sample(sampler_t0, i.texcoord * _uCB0_4.xy + _uCB0_4.zw).xyz;
        	float4 t4;
        	if (_uCB4_0.x == 1) {
        		float3 t5 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord2.x + i.texcoord2.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord2.z + _uCB4_4.xyz : i.texcoord2) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t6 = max(0.25 * t5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		t4 = _t3.Sample(sampler_t3, float3(t6, t5.yz));
        	} else {
        		t4 = 1;
        	}
        	float t7 = saturate(dot(_uCB2_46, t4));
        	float3 t8 = reflect(-t2, i.texcoord1);
        	float3 t9 = t7 * _uCB0_2.xyz;
        	float3 t10;
        	if (_uCB3_2.w > 0) {
        		float3 t11 = normalize(t8);
        		float3 t12 = t11 > 0 ? (_uCB3_0.xyz - i.texcoord2) / t11 : (_uCB3_1.xyz - i.texcoord2) / t11;
        		float t13 = min(t12.z, min(t12.y, t12.x));
        		t10 = i.texcoord2 - _uCB3_2.xyz + t11 * t13;
        	} else {
        		t10 = t8;
        	}
        	float4 t15 = _t1.SampleLevel(sampler_t1, t10, 6);
        	float3 t16 = t15.xyz;
        	float t14 = pow(_uCB3_3.w * (t15.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t17 = t14 * t15.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t18 = normalize(t8);
        			float3 t19 = t18 > 0 ? (_uCB3_4.xyz - i.texcoord2) / t18 : (_uCB3_5.xyz - i.texcoord2) / t18;
        			float t20 = min(t19.z, min(t19.y, t19.x));
        			t8 = i.texcoord2 - _uCB3_6.xyz + t18 * t20;
        		}
        		float4 t21 = _t2.SampleLevel(sampler_t2, t8, 6);
        		float t22 = pow(_uCB3_7.w * (t21.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t17 = lerp(t21.xyz * t22, t14 * t16, _uCB3_1.w);
        	}
        	float3 t23 = t0 * t1 + _pad_cb1[0].xyz;
        	float t24 = 1 - saturate(dot(_pad_cb1[0].xyz, t23 * rsqrt(max(dot(t23, t23), 0.00100000005))));
        	float t25 = t24 * t24;
        	float t26 = 0.959999979 * (t24 * (t25 * t25)) + 0.0399999991;
        	float3 t27 = normalize(i.texcoord1);
        	float t28 = saturate(dot(_pad_cb1[0].xyz, t27));
        	float t29 = dot(t27, t2);
        	float t30 = t28 * (0.999999881 * (0.5 / (abs(t29) + t28 + 0.00000999999975)));
        	float t31 = 1 - abs(t29);
        	float t32 = t31 * t31;
        	float t33 = 0.0000000223517418 * (t31 * (t32 * t32)) + 0.0399999991;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord * _uCB0_4.xy + _uCB0_4.zw).w;
        	return float4(t9 * t30 * t26 + t33 * (0.5 * t17) + t3 * i.color.xyz, saturate(pow(1 - dot(i.texcoord1, t2), 2.5) * (clamp(0.333333343 * (_uCB0_2.x + _uCB0_2.y + _uCB0_2.z), _uCB0_5.x, 1) * t34 * (1 - min(pow(length(i.texcoord2 - _pad_cb0[4].xyz) / _uCB0_5.y, _uCB0_5.z), 1))) * i.color.w));
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float3 t3 = normalize(_pad_cb0[4].xyz - i.texcoord2);
        	float3 t4 = _uCB0_2.xyz * i.texcoord2.x + i.texcoord2.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord2.z + _uCB0_5.xyz;
        	float4 t5;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t6 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb2[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb2[2].xyz + _pad_cb2[3].xyz * i.texcoord2.z + _pad_cb2[4].xyz : i.texcoord2) - _pad_cb2[6].xyz) * _pad_cb2[5].xyz;
        		float t7 = max(0.25 * t6.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t5 = _t2.Sample(sampler_t2, float3(t7, t6.yz));
        	} else {
        		t5 = 1;
        	}
        	float t8 = dot(t4, t4);
        	float t9 = saturate(dot(_pad_cb1[46], t5)) * _t1.Sample(sampler_t1, t8).x;
        	float3 t10 = t0 * t1 + t3;
        	float t11 = 1 - saturate(dot(t2, t10 * rsqrt(max(dot(t10, t10), 0.00100000005))));
        	float t12 = t11 * t11;
        	float t13 = 0.959999979 * (t11 * (t12 * t12)) + 0.0399999991;
        	float3 t14 = normalize(i.texcoord1);
        	float t15 = saturate(dot(t14, t2));
        	float t16 = t15 * (0.999999881 * (0.5 / (abs(dot(t14, t3)) + t15 + 0.00000999999975)));
        	float t17 = _t0.Sample(sampler_t0, i.texcoord * _uCB0_8.xy + _uCB0_8.zw).w;
        	return float4(t13 * (t9 * _uCB0_6.xyz * t16), saturate(pow(1 - dot(i.texcoord1, t3), 2.5) * (clamp(0.333333343 * (_uCB0_6.x + _uCB0_6.y + _uCB0_6.z), _uCB0_9.x, 1) * t17 * (1 - min(pow(length(i.texcoord2 - _pad_cb0[4].xyz) / _uCB0_9.y, _uCB0_9.z), 1))) * i.color.w));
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
        // 变体来源: ParticleShader_Fresnel.p0.20.Vertex + ParticleShader_Fresnel.p0.22.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityShadows : register(b1)
        {
        	float4 unity_LightShadowBias : packoffset(c5);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        };
        Texture2D _t0;
        Texture3D _t1;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        };
        
        struct PS_IN
        {
        	noperspective float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        float _LightColor0;
        float4x4 unity_ObjectToWorld;
        float4 _LightColor0;
        float _LightColor0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(i.position, unity_ObjectToWorld);
        	float3 t1 = -t0.xyz * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	float4 t2 = _pad_cb3[20] * t0.w;
        	float3 t3 = float3(dot(_pad_cb2[4].xyz, i.normal), dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal));
        	float t4 = dot(normalize(t3), normalize(t1));
        	float t5 = sqrt(-t4 * t4 + 1) * _pad_cb1[5].z;
        	float3 t6 = _pad_cb1[5].z != 0 ? -normalize(t3) * t5 + t0.xyz : t0.xyz;
        	float4 t7 = _pad_cb3[17] * t6.x + t6.y * _pad_cb3[18] + _pad_cb3[19] * t6.z;
        	float t8 = t2.z + t7.z + max(min(_pad_cb1[5].x / (t2.w + t7.w), 0), -1);
        	o.sv_position = float4(t2.xy + t7.xy, lerp(t8, min(t2.w + t7.w, t8), _pad_cb1[5].y), t2.w + t7.w);
        	o.texcoord1 = i.texcoord.xy;
        	o.texcoord2 = mul(i.position, (float4x3)unity_ObjectToWorld);
        	o.texcoord3 = normalize(t3);
        	o.color = i.color;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t1.Sample(sampler_t1, float3(0.25, 0.25, 0.9375) * float3(i.sv_position.xy, saturate(pow(1 - dot(i.texcoord3, normalize(_pad_cb1[4].xyz - i.texcoord2)), 2.5) * ((1 - min(pow(length(i.texcoord2 - _pad_cb1[4].xyz) / _pad_cb0[5].y, _pad_cb0[5].z), 1)) * (clamp(0.333333343 * (_LightColor0.x + _LightColor0.y + _LightColor0.z), _pad_cb0[5].x, 1) * _t0.Sample(sampler_t0, i.texcoord1 * _pad_cb0[4].xy + _pad_cb0[4].zw).w)) * i.color.w))).w - 0.00999999978);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
