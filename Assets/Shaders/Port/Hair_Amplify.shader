// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/Hair_Amplify"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Diffuse ("Diffuse", 2D) = "white" {}
    _Color ("Color", Float) = 1
    _Normal ("Normal", 2D) = "white" {}
    _Smoothness ("Smoothness", 2D) = "white" {}
    _Smoothness_Multiplyer ("Smoothness_Multiplyer", Color) = (1,0,3,0)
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
        // 变体来源: Hair_Amplify.p0.0.Vertex + Hair_Amplify.p0.16.Fragment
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
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t4 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t5 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t6 = t4 * _pad_cb0[6].xyz;
        	float t7 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).x;
        	float t2 = 1 / length(t1);
        	float3 t8 = t1 * t2;
        	float4 t9;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t10 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t11 = max(0.25 * t10.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t12 = t10.yz * _pad_cb4[5].yz;
        		t9 = _t5.Sample(sampler_t5, float3(t11, t12));
        	} else {
        		t9 = 1;
        	}
        	float t13 = dot(i.texcoord1.xyz, float3(t0, t5));
        	float t14 = dot(i.texcoord2.xyz, float3(t0, t5));
        	float t15 = dot(i.texcoord3.xyz, float3(t0, t5));
        	float t16 = saturate(dot(_pad_cb2[46], t9));
        	t0 = normalize(float3(t13, t14, t15)).xy;
        	t5 = normalize(float3(t13, t14, t15)).z;
        	t9.xyz = t16 * _pad_cb0[2].xyz;
        	float3 t17 = reflect(-t8, float3(t0, t5));
        	float t18 = -t7 * _pad_cb0[8].x + 1;
        	float3 t19;
        	if (_pad_cb3[2].w > 0) {
        		float3 t20 = normalize(t17);
        		float t21 = min(t20.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t20.z : (_pad_cb3[1].z - i.texcoord3.w) / t20.z, min(t20.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t20.y : (_pad_cb3[1].y - i.texcoord2.w) / t20.y, t20.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t20.x : (_pad_cb3[1].x - i.texcoord1.w) / t20.x));
        		t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t20 * t21;
        	} else {
        		t19 = t17;
        	}
        	float t22 = 6 * ((-0.699999988 * t18 + 1.70000005) * t18);
        	float4 t24 = _t3.SampleLevel(sampler_t3, t19, t22);
        	float3 t25 = t24.xyz;
        	float t23 = pow(_pad_cb3[3].w * (t24.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t26 = t23 * t24.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t27 = normalize(t17);
        			float t28 = min(t27.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t27.z : (_pad_cb3[5].z - i.texcoord3.w) / t27.z, min(t27.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t27.y : (_pad_cb3[5].y - i.texcoord2.w) / t27.y, t27.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t27.x : (_pad_cb3[5].x - i.texcoord1.w) / t27.x));
        			t17 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t27 * t28;
        		}
        		float4 t29 = _t4.SampleLevel(sampler_t4, t17, t22);
        		float t30 = pow(_pad_cb3[7].w * (t29.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t26 = lerp(t29.xyz * t30, t23 * t25, _pad_cb3[1].w);
        	}
        	float t31 = dot(float3(t0, t5), t8);
        	float t32 = 1 - abs(t31);
        	float t33 = t32 * t32;
        	float t34 = t32 * (t33 * t33);
        	float t35 = t34 * (saturate(t7 * _pad_cb0[8].x + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t36 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t5)));
        	float t37 = 1 - t36;
        	float t38 = t37 * t37;
        	float t39 = max(t18 * t18, 0.00200000009);
        	float t40 = 1 / (t39 * t39 + 1);
        	float3 t41 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t42 = t41 * rsqrt(max(dot(t41, t41), 0.00100000005));
        	float t43 = saturate(dot(_WorldSpaceLightPos0.xyz, t42));
        	float t44 = t43 * t43;
        	float t45 = dot((float2)t44, (float2)t18) - 0.5;
        	float t46 = t36 * ((t45 * t34 + 1) * (t45 * (t37 * (t38 * t38)) + 1));
        	float t47 = 1 - t43;
        	float t48 = t47 * t47;
        	float t49 = 0.959999979 * (t47 * (t48 * t48)) + 0.0399999991;
        	float t50 = saturate(dot(float3(t0, t5), t42));
        	float t51 = (t50 * (t39 * t39) - t50) * t50 + 1;
        	float t52 = max(t36 * (3.14159274 * (0.5 / (t36 * lerp(t39, 1, abs(t31)) + abs(t31) * lerp(t39, 1, t36) + 0.00000999999975) * (0.318309873 * (t39 * t39) / (t51 * t51 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t6 * (t46 * t9.xyz) + t49 * (t9.xyz * t52) + t26 * t40 * t35, 1);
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
        // 变体来源: Hair_Amplify.p0.20.Vertex + Hair_Amplify.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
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
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t4 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t5 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t6 = t4 * _pad_cb0[6].xyz;
        	float t7 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).x;
        	float t2 = 1 / length(t1);
        	float3 t8 = t1 * t2;
        	float4 t9;
        	if (_uCB4_0.x == 1) {
        		float3 t10 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t11 = max(0.25 * t10.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		float2 t12 = t10.yz * _uCB4_5.yz;
        		t9 = _t5.Sample(sampler_t5, float3(t11, t12));
        	} else {
        		t9 = 1;
        	}
        	float t13 = dot(i.texcoord1.xyz, float3(t0, t5));
        	float t14 = dot(i.texcoord2.xyz, float3(t0, t5));
        	float t15 = dot(i.texcoord3.xyz, float3(t0, t5));
        	float t16 = saturate(dot(_uCB2_46, t9));
        	t0 = normalize(float3(t13, t14, t15)).xy;
        	t5 = normalize(float3(t13, t14, t15)).z;
        	t9.xyz = t16 * unity_ObjectToWorld[2].xyz;
        	float3 t17 = reflect(-t8, float3(t0, t5));
        	float t18 = -t7 * _pad_cb0[8].x + 1;
        	float3 t19;
        	if (_uCB3_2.w > 0) {
        		float3 t20 = normalize(t17);
        		float t21 = min(t20.z > 0 ? (_uCB3_0.z - i.texcoord3.w) / t20.z : (_uCB3_1.z - i.texcoord3.w) / t20.z, min(t20.y > 0 ? (_uCB3_0.y - i.texcoord2.w) / t20.y : (_uCB3_1.y - i.texcoord2.w) / t20.y, t20.x > 0 ? (_uCB3_0.x - i.texcoord1.w) / t20.x : (_uCB3_1.x - i.texcoord1.w) / t20.x));
        		t19 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_2.xyz + t20 * t21;
        	} else {
        		t19 = t17;
        	}
        	float t22 = 6 * ((-0.699999988 * t18 + 1.70000005) * t18);
        	float4 t24 = _t3.SampleLevel(sampler_t3, t19, t22);
        	float3 t25 = t24.xyz;
        	float t23 = pow(_uCB3_3.w * (t24.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t26 = t23 * t24.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t27 = normalize(t17);
        			float t28 = min(t27.z > 0 ? (_uCB3_4.z - i.texcoord3.w) / t27.z : (_uCB3_5.z - i.texcoord3.w) / t27.z, min(t27.y > 0 ? (_uCB3_4.y - i.texcoord2.w) / t27.y : (_uCB3_5.y - i.texcoord2.w) / t27.y, t27.x > 0 ? (_uCB3_4.x - i.texcoord1.w) / t27.x : (_uCB3_5.x - i.texcoord1.w) / t27.x));
        			t17 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_6.xyz + t27 * t28;
        		}
        		float4 t29 = _t4.SampleLevel(sampler_t4, t17, t22);
        		float t30 = pow(_uCB3_7.w * (t29.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t26 = lerp(t29.xyz * t30, t23 * t25, _uCB3_1.w);
        	}
        	float t31 = dot(float3(t0, t5), t8);
        	float t32 = 1 - abs(t31);
        	float t33 = t32 * t32;
        	float t34 = t32 * (t33 * t33);
        	float t35 = t34 * (saturate(t7 * _pad_cb0[8].x + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t36 = saturate(dot(_uCB2_0.xyz, float3(t0, t5)));
        	float t37 = 1 - t36;
        	float t38 = t37 * t37;
        	float t39 = max(t18 * t18, 0.00200000009);
        	float t40 = 1 / (t39 * t39 + 1);
        	float3 t41 = t1 * t2 + _uCB2_0.xyz;
        	float3 t42 = t41 * rsqrt(max(dot(t41, t41), 0.00100000005));
        	float t43 = saturate(dot(_uCB2_0.xyz, t42));
        	float t44 = t43 * t43;
        	float t45 = dot((float2)t44, (float2)t18) - 0.5;
        	float t46 = t36 * ((t45 * t34 + 1) * (t45 * (t37 * (t38 * t38)) + 1));
        	float t47 = 1 - t43;
        	float t48 = t47 * t47;
        	float t49 = 0.959999979 * (t47 * (t48 * t48)) + 0.0399999991;
        	float t50 = saturate(dot(float3(t0, t5), t42));
        	float t51 = (t50 * (t39 * t39) - t50) * t50 + 1;
        	float t52 = max(t36 * (3.14159274 * (0.5 / (t36 * lerp(t39, 1, abs(t31)) + abs(t31) * lerp(t39, 1, t36) + 0.00000999999975) * (0.318309873 * (t39 * t39) / (t51 * t51 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t6 * (t46 * t9.xyz) + t49 * (t9.xyz * t52) + t26 * t40 * t35, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float3 t4 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xyz;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t5 = t0 * t1;
        	float3 t6 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t7 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t8 = t4 * _pad_cb0[10].xyz;
        	float4 t9 = float4(_t2.Sample(sampler_t2, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).x, _pad_cb0[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord4.z + _pad_cb0[7].xyz);
        	float4 t10;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t11 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord4.z + _pad_cb3[4].xyz : i.texcoord4) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t12 = max(0.25 * t11.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t10 = _t4.Sample(sampler_t4, float3(t12, t11.yz));
        	} else {
        		t10 = 1;
        	}
        	float t13 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t7;
        	float t14 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t7;
        	float t15 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t7;
        	float3 t16 = normalize(float3(t13, t14, t15));
        	float t17 = dot(t16, t6);
        	float t18 = 1 - abs(t17);
        	float t19 = t18 * t18;
        	float t20 = saturate(dot(t16, t5));
        	float t21 = 1 - t20;
        	float t22 = t21 * t21;
        	float t23 = -t9.x * _pad_cb0[12].x + 1;
        	float t24 = max(t23 * t23, 0.00200000009);
        	float t25 = t24 * t24;
        	float3 t26 = t0 * t1 + t6;
        	float3 t27 = t26 * rsqrt(max(dot(t26, t26), 0.00100000005));
        	float t28 = saturate(dot(t5, t27));
        	float t29 = t28 * t28;
        	float t30 = dot((float2)t29, (float2)t23) - 0.5;
        	float t31 = t20 * ((t30 * (t18 * (t19 * t19)) + 1) * (t30 * (t21 * (t22 * t22)) + 1));
        	float t32 = 1 - t28;
        	float t33 = t32 * t32;
        	float t34 = 0.959999979 * (t32 * (t33 * t33)) + 0.0399999991;
        	float t35 = saturate(dot(t16, t27));
        	float t36 = (t35 * t25 - t35) * t35 + 1;
        	float t37 = max(t20 * (3.14159274 * (0.318309873 * t25 / (t36 * t36 + 0.000000100000001) * (0.5 / (t20 * lerp(t24, 1, abs(t17)) + abs(t17) * lerp(t24, 1, t20) + 0.00000999999975)))), 0);
        	float t38 = _t3.Sample(sampler_t3, dot(t9.yzw, t9.yzw)).x;
        	float t39 = saturate(dot(_pad_cb2[46], t10)) * t38;
        	float3 t40 = t39 * _pad_cb0[2].xyz;
        	return float4(0.959999979 * t8 * (t31 * t40) + t34 * (t40 * t37), 1);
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
        // 变体来源: Hair_Amplify.p0.50.Vertex + Hair_Amplify.p0.58.Fragment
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
        SamplerState sampler_t0;
        SamplerState sampler_t1;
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
        	o.texcoord = i.texcoord.xy * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t1 = _t0.Sample(sampler_t0, t0).xyw;
        	float2 t2 = 2 * float2(t1.x * t1.z, t1.y) - 1;
        	float t3 = sqrt(1 - min(dot(t2, t2), 1));
        	float t4 = i.texcoord1.x * t2.x + i.texcoord1.y * t2.y + i.texcoord1.z * t3;
        	float t5 = i.texcoord2.x * t2.x + i.texcoord2.y * t2.y + i.texcoord2.z * t3;
        	float t6 = i.texcoord3.x * t2.x + i.texcoord3.y * t2.y + i.texcoord3.z * t3;
        	float3 t7 = normalize(float3(t4, t5, t6));
        	float3 t8 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float t9 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).x;
        	o.sv_target = float4(0.959999979 * (t8 * _pad_cb0[6].xyz), 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, t9 * _pad_cb0[8].x);
        	o.sv_target2 = float4(0.5 * t7 + 0.5, 1);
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
        // 变体来源: Hair_Amplify.p0.62.Vertex + Hair_Amplify.p0.70.Fragment
        float4 _pad_cb0[64];
        cbuffer UnityLighting : register(b0)
        {
        	float4 _WorldSpaceLightPos0 : packoffset(c0);
        };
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
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	float3 t1 = _t0.Sample(sampler_t0, t0).xyw;
        	float2 t2 = 2 * float2(t1.x * t1.z, t1.y) - 1;
        	float t3 = sqrt(1 - min(dot(t2, t2), 1));
        	float t4 = i.texcoord1.x * t2.x + i.texcoord1.y * t2.y + i.texcoord1.z * t3;
        	float t5 = i.texcoord2.x * t2.x + i.texcoord2.y * t2.y + i.texcoord2.z * t3;
        	float t6 = i.texcoord3.x * t2.x + i.texcoord3.y * t2.y + i.texcoord3.z * t3;
        	float3 t7 = normalize(float3(t4, t5, t6));
        	float3 t8 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float t9 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).x;
        	o.sv_target = float4(0.959999979 * (t8 * _pad_cb0[6].xyz), 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, t9 * _pad_cb0[8].x);
        	o.sv_target2 = float4(0.5 * t7 + 0.5, 1);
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
