// subshader 0 tags: [('RenderType', 'Opaque')]
// subshader 0: 装配 2/2 个 pass
Shader "Raft/Port/Shader_Forge_Skin"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Base Color", 2D) = "white" {}
    _Color ("Color", Float) = 0.501961
    _Gloss ("Gloss", 2D) = "black" {}
    _BumpMap ("Normal Map", 2D) = "bump" {}
    _Gloss_Multiplyer ("Gloss_Multiplyer", Color) = (1,0,3,0)
    _SSS_color ("SSS_color", Float) = 1
    _SSS_Mask ("SSS_Mask", 2D) = "white" {}
    _SSS_Amount ("SSS_Amount", Color) = (0,0,1,0)
}

SubShader
{
    Tags { "RenderType"="Opaque" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Shader_Forge_Skin.p0.0.Vertex + Shader_Forge_Skin.p0.8.Fragment
        float4 glstate_lightmodel_ambient;
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb4[64];
        cbuffer UnityPerDraw : register(b0)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float4 tangent : TANGENT;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        TextureCube _t4;
        TextureCube _t5;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        };
        
        cbuffer UnityLighting : register(b2)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        cbuffer UnityReflectionProbes : register(b4)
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        float4x4 unity_ObjectToWorld;
        float4 glstate_lightmodel_ambient;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	float3 t1 = mul(i.tangent.xyz, (float3x3)unity_ObjectToWorld);
        	float3 t2 = float3(dot(_pad_cb0[4].xyz, i.normal), dot(_pad_cb0[5].xyz, i.normal), dot(_pad_cb0[6].xyz, i.normal));
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = mul(i.position, unity_ObjectToWorld);
        	o.texcoord2 = normalize(t2);
        	o.texcoord3 = normalize(t1);
        	o.texcoord4 = normalize(cross(normalize(t2), normalize(t1)) * i.tangent.w);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t5 = normalize(_pad_cb1[4].xyz - i.texcoord1.xyz);
        	float2 t6 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t7 = _t0.Sample(sampler_t0, t6).xyw;
        	float2 t8 = 2 * float2(t7.x * t7.z, t7.y) - 1;
        	float t9 = sqrt(1 - min(dot(t8, t8), 1));
        	float3 t3 = t5;
        	float3 t1 = normalize(_WorldSpaceLightPos0.xyz);
        	float t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).x;
        	float3 t4 = normalize(t8.x * i.texcoord3 + t8.y * i.texcoord4 + t9 * normalize(i.texcoord2));
        	float t2 = -t0 * _pad_cb0[8].x + 1;
        	float4 t10 = float4(normalize(t5 + t1), t2 * t2);
        	float3 t11 = reflect(-t3, t4);
        	float3 t12;
        	if (_pad_cb4[2].w > 0) {
        		float3 t13 = normalize(t11);
        		float3 t14 = t13 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord1.xyz) / t13 : (_pad_cb4[1].xyz - i.texcoord1.xyz) / t13;
        		float t15 = min(t14.z, min(t14.y, t14.x));
        		t12 = i.texcoord1.xyz - _pad_cb4[2].xyz + t13 * t15;
        	} else {
        		t12 = t11;
        	}
        	float t16 = 6 * (t2 * (-0.699999988 * t2 + 1.70000005));
        	float4 t19 = _t4.SampleLevel(sampler_t4, t12, t16);
        	float3 t17 = t19.xyz;
        	float t18 = pow(_pad_cb4[3].w * (t19.w - 1) + 1, _pad_cb4[3].y) * _pad_cb4[3].x;
        	float3 t20 = t17 * t18;
        	if (_pad_cb4[1].w < 0.999989986) {
        		if (_pad_cb4[6].w > 0) {
        			float3 t21 = normalize(t11);
        			float3 t22 = t21 > 0 ? (_pad_cb4[4].xyz - i.texcoord1.xyz) / t21 : (_pad_cb4[5].xyz - i.texcoord1.xyz) / t21;
        			float t23 = min(t22.z, min(t22.y, t22.x));
        			t11 = i.texcoord1.xyz - _pad_cb4[6].xyz + t21 * t23;
        		}
        		float4 t24 = _t5.SampleLevel(sampler_t5, t11, t16);
        		float t25 = pow(_pad_cb4[7].w * (t24.w - 1) + 1, _pad_cb4[7].y) * _pad_cb4[7].x;
        		t20 = lerp(t24.xyz * t25, t18 * t17, _pad_cb4[1].w);
        	}
        	float t26 = saturate(dot(t4, t10.xyz));
        	float t27 = dot(t4, t1);
        	float t28 = max(t27, 0);
        	float t29 = saturate(t27);
        	float t30 = saturate(dot(t1, t10.xyz));
        	float t31 = t30 * (2 * t30) * t2 - 0.5;
        	float t32 = 1 - t30;
        	float t33 = t32 * t32;
        	float t34 = 0.959999979 * (t32 * (t33 * t33)) + 0.0399999991;
        	float t35 = dot(t4, t3);
        	float t36 = 1 - abs(t35);
        	float t37 = t36 * t36;
        	float t38 = t36 * (t37 * t37);
        	float t39 = t38 * (saturate(t0 * _pad_cb0[8].x + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t40 = t10.w * t10.w;
        	float t41 = (t26 * t40 - t26) * t26 + 1;
        	float t42 = max(3.14159274 * (t29 * (0.318309873 * t40 / (t41 * t41 + 0.000000100000001) * (0.5 / (t29 * (abs(t35) * (-t2 * t2 + 1) + t10.w) + (t29 * (-t2 * t2 + 1) + t10.w) * abs(t35) + 0.00000999999975)))), 0);
        	float3 t43 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float t44 = _t3.Sample(sampler_t3, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).x;
        	float t45 = t44 * _pad_cb0[11].x;
        	float3 t46 = t45 * _pad_cb0[9].xyz;
        	float3 t47 = -0.5 * t46 + 1;
        	float t48 = -t27 * t47.x + 1;
        	float t49 = t48 * t48;
        	float t50 = (t31 * t38 + 1) * (t31 * (t48 * (t49 * t49)) + 1);
        	return float4(t42 * _pad_cb0[2].xyz * t34 + 1 / (t40 + 1) * (t39 * t20) + ((t50 * t28 + max(0.5 * t46 + t47 * t27, 0)) * _pad_cb0[2].xyz + 2 * glstate_lightmodel_ambient.xyz) * (0.959999979 * (t43 * _pad_cb0[4].xyz)), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD_DELTA"
        ZWrite On
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Shader_Forge_Skin.p0.12.Vertex + Shader_Forge_Skin.p0.23.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_13;
        float4 _uCB0_14;
        float4 _uCB0_15;
        float4 _uCB0_6;
        float4 _uCB0_8;
        float4 _uCB0_9;
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        cbuffer UnityPerDraw : register(b0)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float4 tangent : TANGENT;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        };
        
        cbuffer UnityLighting : register(b2)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4x4 unity_ObjectToWorld;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float4 t1 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t2 = t1 + _pad_cb1[3];
        	float3 t3 = float3(dot(_pad_cb1[4].xyz, i.normal), dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal));
        	o.sv_position = _uCB2_17 * t2.x + t2.y * _uCB2_18 + _uCB2_19 * t2.z + _uCB2_20 * t2.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = _pad_cb1[3] * i.position.w + t1;
        	o.texcoord2 = normalize(t3);
        	o.texcoord3 = normalize(t0);
        	o.texcoord4 = normalize(cross(normalize(t3), normalize(t0)) * i.tangent.w);
        	o.texcoord5 = _pad_cb0[4].xyz * (_pad_cb1[3].z * i.position.w + t1.z) + (unity_ObjectToWorld[2].xyz * (_pad_cb1[3].x * i.position.w + t1.x) + unity_ObjectToWorld[3].xyz * (_pad_cb1[3].y * i.position.w + t1.y)) + _pad_cb0[5].xyz * (_pad_cb1[3].w * i.position.w + t1.w);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = normalize(_pad_cb0[4].xyz - i.texcoord1.xyz);
        	float3 t1 = normalize(_WorldSpaceLightPos0.w * -i.texcoord1.xyz + _WorldSpaceLightPos0.xyz);
        	float3 t2 = t0 + t1;
        	float3 t3 = normalize(t2);
        	float t4 = saturate(dot(t1, t3));
        	float t5 = 1 - t4;
        	float t6 = t5 * t5;
        	float t7 = 0.959999979 * (t5 * (t6 * t6)) + 0.0399999991;
        	float2 t8 = i.texcoord * _uCB0_10.xy + _uCB0_10.zw;
        	float3 t9 = _t0.Sample(sampler_t0, t8).xyw;
        	float2 t10 = 2 * float2(t9.x * t9.z, t9.y) - 1;
        	float t11 = sqrt(1 - min(dot(t10, t10), 1));
        	float3 t12 = t10.x * i.texcoord3 + t10.y * i.texcoord4 + t11 * normalize(i.texcoord2);
        	float3 t13 = normalize(t12);
        	float t14 = saturate(dot(t13, t3));
        	float t15 = dot(t13, t0);
        	float t16 = 1 - abs(t15);
        	float t17 = t16 * t16;
        	float t18 = dot(t13, t1);
        	float t19 = max(t18, 0);
        	float t20 = saturate(t18);
        	float t21 = _t1.Sample(sampler_t1, dot(i.texcoord5, i.texcoord5)).x;
        	float3 t22 = t21 * _uCB0_6.xyz;
        	float t23 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).x;
        	float t24 = -t23 * _uCB0_12.x + 1;
        	float t25 = t4 * (2 * t4) * t24 - 0.5;
        	float t26 = -t24 * t24 + 1;
        	float t27 = t24 * t24;
        	float t28 = t27 * t27;
        	float t29 = (t14 * t28 - t14) * t14 + 1;
        	float t30 = max(3.14159274 * (t20 * (0.318309873 * t28 / (t29 * t29 + 0.000000100000001) * (0.5 / (t20 * (abs(t15) * t26 + t27) + abs(t15) * (t20 * t26 + t27) + 0.00000999999975)))), 0);
        	float3 t31 = _t3.Sample(sampler_t3, i.texcoord * _uCB0_9.xy + _uCB0_9.zw).xyz;
        	float t32 = _t4.Sample(sampler_t4, i.texcoord * _uCB0_14.xy + _uCB0_14.zw).x;
        	float t33 = t32 * _uCB0_15.x;
        	float3 t34 = t33 * _uCB0_13.xyz;
        	float3 t35 = -0.5 * t34 + 1;
        	float t36 = -t18 * t35.x + 1;
        	float t37 = t36 * t36;
        	float t38 = (t25 * (t16 * (t17 * t17)) + 1) * (t25 * (t36 * (t37 * t37)) + 1);
        	return float4(t22 * (t38 * t19 + max(0.5 * t34 + t18 * t35, 0)) * (0.959999979 * (t31 * _uCB0_8.xyz)) + t7 * (t30 * t22), 0);
        }
        
        ENDHLSL
    }
}
}
