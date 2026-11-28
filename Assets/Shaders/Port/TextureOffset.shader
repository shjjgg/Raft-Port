// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Transparent+0'), ('RenderType', 'Transparent')]
// subshader 0: 装配 2/2 个 pass
Shader "Raft/Port/TextureOffset"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _TextureSample0 ("Texture Sample 0", 2D) = "white" {}
    _Offset ("Offset", Float) = 1
    _Smoothness ("Smoothness", Color) = (0,0,1,0)
    _V_PanSpeed ("V_PanSpeed", Float) = 0
    _U_PanSpeed ("U_PanSpeed", Float) = 0
    _EmissionIntensity ("EmissionIntensity", Float) = 0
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
        // 变体来源: TextureOffset.p0.0.Vertex + TextureOffset.p0.6.Fragment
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
        	float4 _Time : packoffset(c0);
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
        float4 _Time;
        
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
        	float3 t3 = _t0.Sample(sampler_t0, float2(_pad_cb0[4].x * _Time.y, _Time.y * _pad_cb0[4].z + _pad_cb0[4].y) + i.texcoord).xyz;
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
        	float t10 = 1 - _pad_cb0[5].x;
        	float3 t11;
        	if (_pad_cb3[2].w > 0) {
        		float3 t12 = normalize(t8);
        		float3 t13 = t12 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord2) / t12 : (_pad_cb3[1].xyz - i.texcoord2) / t12;
        		float t14 = min(t13.z, min(t13.y, t13.x));
        		t11 = i.texcoord2 - _pad_cb3[2].xyz + t12 * t14;
        	} else {
        		t11 = t8;
        	}
        	float t15 = 6 * ((-0.699999988 * t10 + 1.70000005) * t10);
        	float4 t17 = _t1.SampleLevel(sampler_t1, t11, t15);
        	float3 t18 = t17.xyz;
        	float t16 = pow(_pad_cb3[3].w * (t17.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t19 = t16 * t17.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t20 = normalize(t8);
        			float3 t21 = t20 > 0 ? (_pad_cb3[4].xyz - i.texcoord2) / t20 : (_pad_cb3[5].xyz - i.texcoord2) / t20;
        			float t22 = min(t21.z, min(t21.y, t21.x));
        			t8 = i.texcoord2 - _pad_cb3[6].xyz + t20 * t22;
        		}
        		float4 t23 = _t2.SampleLevel(sampler_t2, t8, t15);
        		float t24 = pow(_pad_cb3[7].w * (t23.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t19 = lerp(t23.xyz * t24, t16 * t18, _pad_cb3[1].w);
        	}
        	float t25 = max(t10 * t10, 0.00200000009);
        	float t26 = 1 / (t25 * t25 + 1);
        	float3 t27 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float3 t28 = t27 * rsqrt(max(dot(t27, t27), 0.00100000005));
        	float t29 = saturate(dot(_WorldSpaceLightPos0.xyz, t28));
        	float t30 = t29 * t29;
        	float t31 = dot((float2)t30, (float2)t10) - 0.5;
        	float t32 = 1 - t29;
        	float t33 = t32 * t32;
        	float t34 = 0.959999979 * (t32 * (t33 * t33)) + 0.0399999991;
        	float3 t35 = normalize(i.texcoord1);
        	float t36 = dot(t35, t2);
        	float t37 = 1 - abs(t36);
        	float t38 = t37 * t37;
        	float t39 = t37 * (t38 * t38);
        	float t40 = t39 * (saturate(0.0400000215 + _pad_cb0[5].x) - 0.0399999991) + 0.0399999991;
        	float t41 = saturate(dot(_WorldSpaceLightPos0.xyz, t35));
        	float t42 = 1 - t41;
        	float t43 = t42 * t42;
        	float t44 = t41 * ((t31 * t39 + 1) * (t31 * (t42 * (t43 * t43)) + 1));
        	float t45 = saturate(dot(t35, t28));
        	float t46 = (t45 * (t25 * t25) - t45) * t45 + 1;
        	float t47 = max(t41 * (3.14159274 * (0.5 / (t41 * lerp(t25, 1, abs(t36)) + abs(t36) * lerp(t25, 1, t41) + 0.00000999999975) * (0.318309873 * (t25 * t25) / (t46 * t46 + 0.000000100000001)))), 0);
        	float t48 = _t0.Sample(sampler_t0, float2(_pad_cb0[4].x * _Time.y, _Time.y * _pad_cb0[4].z + _pad_cb0[4].y) + i.texcoord).w;
        	return float4(0.959999979 * t3 * (t44 * t9) + t34 * (t9 * t47) + t19 * t26 * t40 + t3 * _pad_cb0[4].w, t48 * i.color.x);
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
        // 变体来源: TextureOffset.p0.8.Vertex + TextureOffset.p0.15.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_2;
        float4 _uCB0_4;
        float4 _uCB0_5;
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
        	float4 _Time : packoffset(c0);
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
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        float4 _Time;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb0[4].xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float3 t3 = _t0.Sample(sampler_t0, float2(_uCB0_4.x * unity_ObjectToWorld[0].y, unity_ObjectToWorld[0].y * _uCB0_4.z + _uCB0_4.y) + i.texcoord).xyz;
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
        	float t10 = 1 - _uCB0_5.x;
        	float3 t11;
        	if (_uCB3_2.w > 0) {
        		float3 t12 = normalize(t8);
        		float3 t13 = t12 > 0 ? (_uCB3_0.xyz - i.texcoord2) / t12 : (_uCB3_1.xyz - i.texcoord2) / t12;
        		float t14 = min(t13.z, min(t13.y, t13.x));
        		t11 = i.texcoord2 - _uCB3_2.xyz + t12 * t14;
        	} else {
        		t11 = t8;
        	}
        	float t15 = 6 * ((-0.699999988 * t10 + 1.70000005) * t10);
        	float4 t17 = _t1.SampleLevel(sampler_t1, t11, t15);
        	float3 t18 = t17.xyz;
        	float t16 = pow(_uCB3_3.w * (t17.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t19 = t16 * t17.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t20 = normalize(t8);
        			float3 t21 = t20 > 0 ? (_uCB3_4.xyz - i.texcoord2) / t20 : (_uCB3_5.xyz - i.texcoord2) / t20;
        			float t22 = min(t21.z, min(t21.y, t21.x));
        			t8 = i.texcoord2 - _uCB3_6.xyz + t20 * t22;
        		}
        		float4 t23 = _t2.SampleLevel(sampler_t2, t8, t15);
        		float t24 = pow(_uCB3_7.w * (t23.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t19 = lerp(t23.xyz * t24, t16 * t18, _uCB3_1.w);
        	}
        	float t25 = max(t10 * t10, 0.00200000009);
        	float t26 = 1 / (t25 * t25 + 1);
        	float3 t27 = t0 * t1 + _pad_cb1[0].xyz;
        	float3 t28 = t27 * rsqrt(max(dot(t27, t27), 0.00100000005));
        	float t29 = saturate(dot(_pad_cb1[0].xyz, t28));
        	float t30 = t29 * t29;
        	float t31 = dot((float2)t30, (float2)t10) - 0.5;
        	float t32 = 1 - t29;
        	float t33 = t32 * t32;
        	float t34 = 0.959999979 * (t32 * (t33 * t33)) + 0.0399999991;
        	float3 t35 = normalize(i.texcoord1);
        	float t36 = dot(t35, t2);
        	float t37 = 1 - abs(t36);
        	float t38 = t37 * t37;
        	float t39 = t37 * (t38 * t38);
        	float t40 = t39 * (saturate(0.0400000215 + _uCB0_5.x) - 0.0399999991) + 0.0399999991;
        	float t41 = saturate(dot(_pad_cb1[0].xyz, t35));
        	float t42 = 1 - t41;
        	float t43 = t42 * t42;
        	float t44 = t41 * ((t31 * t39 + 1) * (t31 * (t42 * (t43 * t43)) + 1));
        	float t45 = saturate(dot(t35, t28));
        	float t46 = (t45 * (t25 * t25) - t45) * t45 + 1;
        	float t47 = max(t41 * (3.14159274 * (0.5 / (t41 * lerp(t25, 1, abs(t36)) + abs(t36) * lerp(t25, 1, t41) + 0.00000999999975) * (0.318309873 * (t25 * t25) / (t46 * t46 + 0.000000100000001)))), 0);
        	float t48 = _t0.Sample(sampler_t0, float2(_uCB0_4.x * unity_ObjectToWorld[0].y, unity_ObjectToWorld[0].y * _uCB0_4.z + _uCB0_4.y) + i.texcoord).w;
        	return float4(0.959999979 * t3 * (t44 * t9) + t34 * (t9 * t47) + t19 * t26 * t40 + t3 * _uCB0_4.w, t48 * i.color.x);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t2 = t0 * t1;
        	float3 t3 = normalize(_pad_cb1[4].xyz - i.texcoord2);
        	float3 t4 = _t0.Sample(sampler_t0, float2(_pad_cb0[8].x * _Time.y, _Time.y * _pad_cb0[8].z + _pad_cb0[8].y) + i.texcoord).xyz;
        	float3 t5 = _pad_cb0[4].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord2.z + _pad_cb0[7].xyz;
        	float4 t6;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t7 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord2.z + _pad_cb3[4].xyz : i.texcoord2) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t8 = max(0.25 * t7.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t6 = _t2.Sample(sampler_t2, float3(t8, t7.yz));
        	} else {
        		t6 = 1;
        	}
        	float t9 = dot(t5, t5);
        	float t10 = saturate(dot(_pad_cb2[46], t6)) * _t1.Sample(sampler_t1, t9).x;
        	float3 t11 = t10 * _pad_cb0[2].xyz;
        	float3 t12 = normalize(i.texcoord1);
        	float t13 = dot(t12, t3);
        	float t14 = 1 - abs(t13);
        	float t15 = t14 * t14;
        	float t16 = saturate(dot(t12, t2));
        	float t17 = 1 - t16;
        	float t18 = t17 * t17;
        	float t19 = 1 - _pad_cb0[9].x;
        	float t20 = max(t19 * t19, 0.00200000009);
        	float3 t21 = t0 * t1 + t3;
        	float3 t22 = t21 * rsqrt(max(dot(t21, t21), 0.00100000005));
        	float t23 = saturate(dot(t2, t22));
        	float t24 = t23 * t23;
        	float t25 = dot((float2)t24, (float2)t19) - 0.5;
        	float t26 = t16 * ((t25 * (t14 * (t15 * t15)) + 1) * (t25 * (t17 * (t18 * t18)) + 1));
        	float t27 = 1 - t23;
        	float t28 = t27 * t27;
        	float t29 = 0.959999979 * (t27 * (t28 * t28)) + 0.0399999991;
        	float t30 = saturate(dot(t12, t22));
        	float t31 = (t30 * (t20 * t20) - t30) * t30 + 1;
        	float t32 = max(t16 * (3.14159274 * (0.318309873 * (t20 * t20) / (t31 * t31 + 0.000000100000001) * (0.5 / (t16 * lerp(t20, 1, abs(t13)) + abs(t13) * lerp(t20, 1, t16) + 0.00000999999975)))), 0);
        	float t33 = _t0.Sample(sampler_t0, float2(_pad_cb0[8].x * _Time.y, _Time.y * _pad_cb0[8].z + _pad_cb0[8].y) + i.texcoord).w;
        	return float4(0.959999979 * t4 * (t26 * t11) + t29 * (t11 * t32), t33 * i.color.x);
        }
        
        ENDHLSL
    }
}
}
