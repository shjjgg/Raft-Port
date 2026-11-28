// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 3/3 个 pass
Shader "Raft/Port/Grass"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _TextureSample0 ("Texture Sample 0", 2D) = "white" {}
    _Tint ("Tint", Float) = 1
    _WindTiling ("WindTiling", Float) = 1
    _Texture0 ("Texture 0", 2D) = "black" {}
    _TimeScale ("TimeScale", Color) = (0,0,1,0)
    _WindAmount ("WindAmount", Color) = (0,0,2,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="Geometry+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Grass.p0.0.Vertex + Grass.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB2_42;
        float4 _uCB2_43;
        float4 _uCB2_44;
        float4 _uCB2_45;
        float4 _uCB3_0;
        float4 _uCB3_1;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB4_17;
        float4 _uCB4_18;
        float4 _uCB4_19;
        float4 _uCB4_20;
        float _WindTiling;
        float _TimeScale;
        float _WindAmount;
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        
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
        	float3 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
        };
        TextureCube _t1;
        TextureCube _t2;
        Texture3D _t3;
        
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
        	float3 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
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
        
        	float2 t0 = _uCB3_0.xz * i.position.x + i.position.y * _uCB3_1.xz + _uCB3_2.xz * i.position.z + _uCB3_3.xz * i.position.w;
        	float t1 = dot(_uCB3_4.xyz, i.normal);
        	float t2 = dot(_uCB3_5.xyz, i.normal);
        	float t3 = dot(_uCB3_6.xyz, i.normal);
        	float t4 = _t0.SampleLevel(sampler_t0, 1.20000005 * (_pad_cb0[4].y * _Time.y) + t0 * _pad_cb0[4].x, 0).x;
        	float t5 = _t0.SampleLevel(sampler_t0, t0 * _pad_cb0[4].x + _pad_cb0[4].y * _Time.y, 0).x;
        	float2 t6 = float2(t5, t4) * i.color.x * _pad_cb0[4].z + i.position.xz;
        	float3 t7 = normalize(float3(t1, t2, t3));
        	float t8 = t7.x * t7.x - t7.y * t7.y;
        	float4 t9 = t7.xyzz * t7.yzzx;
        	float4 t10 = _uCB3_0 * t6.x + i.position.y * _uCB3_1;
        	float3 t11 = _uCB3_2.xyz * t6.y + t10.xyz;
        	float4 t12 = float4(t11, _uCB3_2.w * t6.y + t10.w) + _uCB3_3;
        	o.sv_position = _uCB4_17 * t12.x + t12.y * _uCB4_18 + _uCB4_19 * t12.z + _uCB4_20 * t12.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	o.texcoord1 = t7;
        	o.texcoord2 = _uCB3_3.xyz * i.position.w + t11;
        	o.texcoord3 = float3(_uCB2_42.x * t9.x + _uCB2_42.y * t9.y + _uCB2_42.z * t9.z + _uCB2_42.w * t9.w, _uCB2_43.x * t9.x + _uCB2_43.y * t9.y + _uCB2_43.z * t9.z + _uCB2_43.w * t9.w, _uCB2_44.x * t9.x + _uCB2_44.y * t9.y + _uCB2_44.z * t9.z + _uCB2_44.w * t9.w) + _uCB2_45.xyz * t8;
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t2 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t0 = _pad_cb1[4].xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t3 = t0 * t1;
        	float3 t4 = t2 * _pad_cb0[6].xyz;
        	clip(_t0.Sample(sampler_t0, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).w - _pad_cb0[7].x);
        	float4 t5;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t6 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord2.z + _pad_cb4[4].xyz : i.texcoord2) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t7 = max(0.25 * t6.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t5 = _t3.Sample(sampler_t3, float3(t7, t6.yz));
        	} else {
        		t5 = 1;
        	}
        	float t8 = saturate(dot(_pad_cb2[46], t5));
        	float3 t9 = reflect(-t3, i.texcoord1);
        	float3 t10 = t8 * _pad_cb0[2].xyz;
        	float3 t11;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t12 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord2.z + _pad_cb4[4].xyz : i.texcoord2) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t13 = clamp(0.25 * t12.x, 0.5 * unity_ProbeVolumeParams.z, -0.5 * unity_ProbeVolumeParams.z + 0.25);
        		float2 t14 = t13 + float2(0.25, 0.5);
        		float4 t15 = _t3.Sample(sampler_t3, float3(t14.x, t12.yz));
        		float4 t16 = _t3.Sample(sampler_t3, float3(t14.y, t12.yz));
        		float4 t17 = _t3.Sample(sampler_t3, float3(t13, t12.yz));
        		t11 = float3(dot(t17, float4(i.texcoord1, 1)), dot(t15, float4(i.texcoord1, 1)), dot(t16, float4(i.texcoord1, 1)));
        	} else {
        		t11 = float3(dot(_pad_cb2[39], float4(i.texcoord1, 1)), dot(_pad_cb2[40], float4(i.texcoord1, 1)), dot(_pad_cb2[41], float4(i.texcoord1, 1)));
        	}
        	float3 t18 = max(t11 + i.texcoord3, 0);
        	float3 t19;
        	if (_pad_cb3[2].w > 0) {
        		float3 t20 = normalize(t9);
        		float3 t21 = t20 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord2) / t20 : (_pad_cb3[1].xyz - i.texcoord2) / t20;
        		float t22 = min(t21.z, min(t21.y, t21.x));
        		t19 = i.texcoord2 - _pad_cb3[2].xyz + t20 * t22;
        	} else {
        		t19 = t9;
        	}
        	float4 t24 = _t1.SampleLevel(sampler_t1, t19, 6);
        	float3 t25 = t24.xyz;
        	float t23 = pow(_pad_cb3[3].w * (t24.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t26 = t23 * t24.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t27 = normalize(t9);
        			float3 t28 = t27 > 0 ? (_pad_cb3[4].xyz - i.texcoord2) / t27 : (_pad_cb3[5].xyz - i.texcoord2) / t27;
        			float t29 = min(t28.z, min(t28.y, t28.x));
        			t9 = i.texcoord2 - _pad_cb3[6].xyz + t27 * t29;
        		}
        		float4 t30 = _t2.SampleLevel(sampler_t2, t9, 6);
        		float t31 = pow(_pad_cb3[7].w * (t30.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t26 = lerp(t30.xyz * t31, t23 * t25, _pad_cb3[1].w);
        	}
        	float3 t32 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float t33 = saturate(dot(_WorldSpaceLightPos0.xyz, t32 * rsqrt(max(dot(t32, t32), 0.00100000005))));
        	float t34 = dot((float2)t33, (float2)t33) - 0.5;
        	float t35 = 1 - t33;
        	float t36 = t35 * t35;
        	float t37 = 0.959999979 * (t35 * (t36 * t36)) + 0.0399999991;
        	float3 t38 = normalize(i.texcoord1);
        	float t39 = dot(t38, t3);
        	float t40 = 1 - abs(t39);
        	float t41 = t40 * t40;
        	float t42 = t40 * (t41 * t41);
        	float t43 = 0.0000000223517418 * t42 + 0.0399999991;
        	float t44 = saturate(dot(_WorldSpaceLightPos0.xyz, t38));
        	float t45 = 1 - t44;
        	float t46 = t45 * t45;
        	float2 t47 = t44 * float2((t34 * t42 + 1) * (t34 * (t45 * (t46 * t46)) + 1), 0.999999881 * (0.5 / (abs(t39) + t44 + 0.00000999999975)));
        	return float4(0.959999979 * t4 * (t10 * t47.x + t18) + t37 * (t10 * t47.y) + 0.5 * t26 * t43, 1);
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
        // 变体来源: Grass.p0.20.Vertex + Grass.p0.29.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_2;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB2_39;
        float4 _uCB2_40;
        float4 _uCB2_41;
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
        	float4 _Time : packoffset(c0);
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
        TextureCube _t1;
        TextureCube _t2;
        Texture3D _t3;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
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
        	float4 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        float4x4 unity_ObjectToWorld;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float3 t2 = _t0.Sample(sampler_t0, i.texcoord * _uCB0_5.xy + _uCB0_5.zw).xyz;
        	float3 t0 = _pad_cb0[4].xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t3 = t0 * t1;
        	float3 t4 = t2 * _uCB0_6.xyz;
        	clip(_t0.Sample(sampler_t0, i.texcoord * _uCB0_5.xy + _uCB0_5.zw).w - _uCB0_7.x);
        	float4 t5;
        	if (_uCB4_0.x == 1) {
        		float3 t6 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord2.x + i.texcoord2.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord2.z + _uCB4_4.xyz : i.texcoord2) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t7 = max(0.25 * t6.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		t5 = _t3.Sample(sampler_t3, float3(t7, t6.yz));
        	} else {
        		t5 = 1;
        	}
        	float t8 = saturate(dot(_uCB2_46, t5));
        	float3 t9 = reflect(-t3, i.texcoord1);
        	float3 t10 = t8 * _uCB0_2.xyz;
        	float3 t11;
        	if (_uCB4_0.x == 1) {
        		float3 t12 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord2.x + i.texcoord2.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord2.z + _uCB4_4.xyz : i.texcoord2) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t13 = clamp(0.25 * t12.x, 0.5 * _uCB4_0.z, -0.5 * _uCB4_0.z + 0.25);
        		float2 t14 = t13 + float2(0.25, 0.5);
        		float4 t15 = _t3.Sample(sampler_t3, float3(t14.x, t12.yz));
        		float4 t16 = _t3.Sample(sampler_t3, float3(t14.y, t12.yz));
        		float4 t17 = _t3.Sample(sampler_t3, float3(t13, t12.yz));
        		t11 = float3(dot(t17, float4(i.texcoord1, 1)), dot(t15, float4(i.texcoord1, 1)), dot(t16, float4(i.texcoord1, 1)));
        	} else {
        		t11 = float3(dot(_uCB2_39, float4(i.texcoord1, 1)), dot(_uCB2_40, float4(i.texcoord1, 1)), dot(_uCB2_41, float4(i.texcoord1, 1)));
        	}
        	float3 t18 = max(t11 + i.texcoord3, 0);
        	float3 t19;
        	if (_pad_cb2[2].w > 0) {
        		float3 t20 = normalize(t9);
        		float3 t21 = t20 > 0 ? (_pad_cb2[0].xyz - i.texcoord2) / t20 : (_pad_cb2[1].xyz - i.texcoord2) / t20;
        		float t22 = min(t21.z, min(t21.y, t21.x));
        		t19 = i.texcoord2 - _pad_cb2[2].xyz + t20 * t22;
        	} else {
        		t19 = t9;
        	}
        	float4 t24 = _t1.SampleLevel(sampler_t1, t19, 6);
        	float3 t25 = t24.xyz;
        	float t23 = pow(_pad_cb2[3].w * (t24.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t26 = t23 * t24.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t27 = normalize(t9);
        			float3 t28 = t27 > 0 ? (_pad_cb2[4].xyz - i.texcoord2) / t27 : (_pad_cb2[5].xyz - i.texcoord2) / t27;
        			float t29 = min(t28.z, min(t28.y, t28.x));
        			t9 = i.texcoord2 - _pad_cb2[6].xyz + t27 * t29;
        		}
        		float4 t30 = _t2.SampleLevel(sampler_t2, t9, 6);
        		float t31 = pow(_pad_cb2[7].w * (t30.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t26 = lerp(t30.xyz * t31, t23 * t25, _pad_cb2[1].w);
        	}
        	float3 t32 = t0 * t1 + unity_ObjectToWorld[0].xyz;
        	float t33 = saturate(dot(unity_ObjectToWorld[0].xyz, t32 * rsqrt(max(dot(t32, t32), 0.00100000005))));
        	float t34 = dot((float2)t33, (float2)t33) - 0.5;
        	float t35 = 1 - t33;
        	float t36 = t35 * t35;
        	float t37 = 0.959999979 * (t35 * (t36 * t36)) + 0.0399999991;
        	float3 t38 = normalize(i.texcoord1);
        	float t39 = dot(t38, t3);
        	float t40 = 1 - abs(t39);
        	float t41 = t40 * t40;
        	float t42 = t40 * (t41 * t41);
        	float t43 = 0.0000000223517418 * t42 + 0.0399999991;
        	float t44 = saturate(dot(unity_ObjectToWorld[0].xyz, t38));
        	float t45 = 1 - t44;
        	float t46 = t45 * t45;
        	float2 t47 = t44 * float2((t34 * t42 + 1) * (t34 * (t45 * (t46 * t46)) + 1), 0.999999881 * (0.5 / (abs(t39) + t44 + 0.00000999999975)));
        	return float4(0.959999979 * t4 * (t10 * t47.x + t18) + t37 * (t10 * t47.y) + 0.5 * t26 * t43, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t2 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xyz;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord2;
        	float t1 = 1 / length(t0);
        	float3 t3 = t0 * t1;
        	float3 t4 = normalize(_pad_cb1[4].xyz - i.texcoord2);
        	float3 t5 = t2 * _pad_cb0[10].xyz;
        	clip(_t0.Sample(sampler_t0, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).w - _pad_cb0[11].x);
        	float3 t6 = _pad_cb0[4].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord2.z + _pad_cb0[7].xyz;
        	float4 t7;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t8 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord2.z + _pad_cb3[4].xyz : i.texcoord2) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t9 = max(0.25 * t8.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t7 = _t2.Sample(sampler_t2, float3(t9, t8.yz));
        	} else {
        		t7 = 1;
        	}
        	float t10 = dot(t6, t6);
        	float t11 = saturate(dot(_pad_cb2[46], t7)) * _t1.Sample(sampler_t1, t10).x;
        	float3 t12 = t11 * _pad_cb0[2].xyz;
        	float3 t13 = t0 * t1 + t4;
        	float t14 = saturate(dot(t3, t13 * rsqrt(max(dot(t13, t13), 0.00100000005))));
        	float t15 = dot((float2)t14, (float2)t14) - 0.5;
        	float t16 = 1 - t14;
        	float t17 = t16 * t16;
        	float t18 = 0.959999979 * (t16 * (t17 * t17)) + 0.0399999991;
        	float3 t19 = normalize(i.texcoord1);
        	float t20 = dot(t19, t4);
        	float t21 = 1 - abs(t20);
        	float t22 = t21 * t21;
        	float t23 = saturate(dot(t19, t3));
        	float t24 = 1 - t23;
        	float t25 = t24 * t24;
        	float2 t26 = t23 * float2((t15 * (t21 * (t22 * t22)) + 1) * (t15 * (t24 * (t25 * t25)) + 1), 0.999999881 * (0.5 / (abs(t20) + t23 + 0.00000999999975)));
        	return float4(0.959999979 * t5 * (t26.x * t12) + t18 * (t12 * t26.y), 1);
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
        // 变体来源: Grass.p0.34.Vertex + Grass.p0.42.Fragment
        float4 _pad_cb0[64];
        float4 _uCB1_39;
        float4 _uCB1_40;
        float4 _uCB1_41;
        float4 _uCB2_0;
        float4 _uCB2_1;
        float4 _uCB2_2;
        float4 _uCB2_3;
        float4 _uCB2_4;
        float4 _uCB2_42;
        float4 _uCB2_43;
        float4 _uCB2_44;
        float4 _uCB2_45;
        float4 _uCB2_5;
        float4 _uCB2_6;
        float4 _uCB3_0;
        float4 _uCB3_1;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB4_17;
        float4 _uCB4_18;
        float4 _uCB4_19;
        float4 _uCB4_20;
        float _WindTiling;
        float _TimeScale;
        float _WindAmount;
        float4 _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        Texture2D _t0;
        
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
        	float4 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        Texture3D _t1;
        
        cbuffer UnityProbeVolume : register(b1)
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
        	float4 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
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
        float4 _Time;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = _uCB3_0.xz * i.position.x + i.position.y * _uCB3_1.xz + _uCB3_2.xz * i.position.z + _uCB3_3.xz * i.position.w;
        	float t1 = dot(_uCB3_4.xyz, i.normal);
        	float t2 = dot(_uCB3_5.xyz, i.normal);
        	float t3 = dot(_uCB3_6.xyz, i.normal);
        	float t4 = _t0.SampleLevel(sampler_t0, 1.20000005 * (_pad_cb0[4].y * _Time.y) + t0 * _pad_cb0[4].x, 0).x;
        	float t5 = _t0.SampleLevel(sampler_t0, t0 * _pad_cb0[4].x + _pad_cb0[4].y * _Time.y, 0).x;
        	float2 t6 = float2(t5, t4) * i.color.x * _pad_cb0[4].z + i.position.xz;
        	float3 t7 = normalize(float3(t1, t2, t3));
        	float t8 = t7.x * t7.x - t7.y * t7.y;
        	float4 t9 = t7.xyzz * t7.yzzx;
        	float4 t10 = _uCB3_0 * t6.x + i.position.y * _uCB3_1;
        	float3 t11 = _uCB3_2.xyz * t6.y + t10.xyz;
        	float4 t12 = float4(t11, _uCB3_2.w * t6.y + t10.w) + _uCB3_3;
        	o.sv_position = _uCB4_17 * t12.x + t12.y * _uCB4_18 + _uCB4_19 * t12.z + _uCB4_20 * t12.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	o.texcoord1 = t7;
        	o.texcoord2 = _uCB3_3.xyz * i.position.w + t11;
        	o.texcoord4 = 0;
        	o.texcoord5 = float3(_uCB2_42.x * t9.x + _uCB2_42.y * t9.y + _uCB2_42.z * t9.z + _uCB2_42.w * t9.w, _uCB2_43.x * t9.x + _uCB2_43.y * t9.y + _uCB2_43.z * t9.z + _uCB2_43.w * t9.w, _uCB2_44.x * t9.x + _uCB2_44.y * t9.y + _uCB2_44.z * t9.z + _uCB2_44.w * t9.w) + _uCB2_45.xyz * t8;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t0.Sample(sampler_t0, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).xyz;
        	float3 t1 = t0 * _pad_cb0[6].xyz;
        	clip(_t0.Sample(sampler_t0, i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw).w - _pad_cb0[7].x);
        	float3 t2;
        	if (_uCB2_0.x == 1) {
        		float3 t3 = ((_uCB2_0.y == 1 ? _uCB2_1.xyz * i.texcoord2.x + i.texcoord2.y * _uCB2_2.xyz + _uCB2_3.xyz * i.texcoord2.z + _uCB2_4.xyz : i.texcoord2) - _uCB2_6.xyz) * _uCB2_5.xyz;
        		float t4 = clamp(0.25 * t3.x, 0.5 * _uCB2_0.z, -0.5 * _uCB2_0.z + 0.25);
        		float2 t5 = t4 + float2(0.25, 0.5);
        		float4 t6 = _t1.Sample(sampler_t1, float3(t5.x, t3.yz));
        		float4 t7 = _t1.Sample(sampler_t1, float3(t5.y, t3.yz));
        		float4 t8 = _t1.Sample(sampler_t1, float3(t4, t3.yz));
        		t2 = float3(dot(t8, float4(i.texcoord1, 1)), dot(t6, float4(i.texcoord1, 1)), dot(t7, float4(i.texcoord1, 1)));
        	} else {
        		t2 = float3(dot(_uCB1_39, float4(i.texcoord1, 1)), dot(_uCB1_40, float4(i.texcoord1, 1)), dot(_uCB1_41, float4(i.texcoord1, 1)));
        	}
        	o.sv_target = float4(0.959999979 * t1, 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, 0);
        	o.sv_target2 = float4(0.5 * i.texcoord1 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-max(t2 + i.texcoord5, 0) * (0.959999979 * t1)), 1);
        
        	return o;
        }
        
        ENDHLSL
    }
}
}
