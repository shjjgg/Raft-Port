float4 _pad_cb0[12];
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _ShimmerColor;
float4 _MetallicRSmoothnessA_ST;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float4 _Time : packoffset(c0);
	float4 _pad_cb1[9] : packoffset(c0);
	float3 _WorldSpaceCameraPos : packoffset(c4);
};

cbuffer UnityLighting : register(b2)
{
	float4 _WorldSpaceLightPos0 : packoffset(c0);
	float4 _pad_cb2[48] : packoffset(c0);
	float4 unity_OcclusionMaskSelector : packoffset(c46);
};

cbuffer UnityReflectionProbes : register(b3)
{
	float4 unity_SpecCube0_BoxMax : packoffset(c0);
	float4 _pad_cb3[8] : packoffset(c0);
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
	float4 _pad_cb4[7] : packoffset(c0);
	row_major float4x4 unity_ProbeVolumeWorldToObject : packoffset(c1);
	float3 unity_ProbeVolumeSizeInv : packoffset(c5);
	float3 unity_ProbeVolumeMin : packoffset(c6);
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
SamplerState _s5;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture2D<float> _t3;
Texture2D<float> _t4;
Texture3D<float> _t5;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float texcoord5 : TEXCOORD5;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float2 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

float4 main(PS_IN i) : SV_Target
{
	float2 t3 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
	float3 t0 = _pad_cb1[4].xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t4 = t0 * t1;
	float2 t2 = 2 * float2(_t0.Sample(_s3, t3).x * _t0.Sample(_s3, t3).w, _t0.Sample(_s3, t3).y) - 1;
	float t5 = sqrt(1 - min(dot(t2, t2), 1));
	float3 t6 = _t1.Sample(_s4, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).xyz;
	float2 t7 = _t2.Sample(_s5, i.texcoord * _uCB0_13.xy + _uCB0_13.zw).xw;
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).w - _uCB0_14.x);
	float2 t8 = _pad_cb0[2].xy * i.texcoord4.x + i.texcoord4.y * _pad_cb0[3].xy + _pad_cb0[4].xy * i.texcoord4.z + _pad_cb0[5].xy;
	float t9 = saturate(lerp(t0.x * _uCB4_9.z + t0.y * _uCB4_10.z + t0.z * _uCB4_11.z, length(i.texcoord4 - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t10;
	if (_uCB5_0.x == 1) {
		float3 t11 = ((_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord4.z + _uCB5_4.xyz : i.texcoord4) - _uCB5_6.xyz) * _uCB5_5.xyz;
		float t12 = max(0.25 * t11.x + 0.75, 0.5 * _uCB5_0.z + 0.75);
		t10 = _t5.Sample(_s0, float3(t12, t11.yz));
	} else {
		t10 = 1;
	}
	float t13 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t5;
	float t14 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t5;
	float t15 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t5;
	float3 t16 = normalize(float3(t13, t14, t15));
	float t17 = dot(t16, t4);
	float t18 = 1 - abs(t17);
	float t19 = t18 * t18;
	float t20 = saturate(dot(_WorldSpaceLightPos0.xyz, t16));
	float t21 = 1 - t20;
	float t22 = t21 * t21;
	float t23 = max((1 - t7.y) * (1 - t7.y), 0.00200000009);
	float3 t24 = t7.x * (t6 - 0.0399999991) + 0.0399999991;
	float3 t25 = t0 * t1 + _WorldSpaceLightPos0.xyz;
	float3 t26 = t25 * rsqrt(max(dot(t25, t25), 0.00100000005));
	float t27 = saturate(dot(t16, t26));
	float t28 = (t27 * (t23 * t23) - t27) * t27 + 1;
	float t29 = (dot(t24, t24) != 0 ? 1.0 : 0) * max(t20 * (3.14159274 * (0.318309873 * (t23 * t23) / (t28 * t28 + 0.000000100000001) * (0.5 / (t20 * lerp(t23, 1, abs(t17)) + abs(t17) * lerp(t23, 1, t20) + 0.00000999999975)))), 0);
	float t30 = saturate(dot(_WorldSpaceLightPos0.xyz, t26));
	float t31 = t30 * t30;
	float t32 = dot((float2)t31, (float2)(1 - t7.y)) - 0.5;
	float t33 = t20 * ((t32 * (t18 * (t19 * t19)) + 1) * (t32 * (t21 * (t22 * t22)) + 1));
	float t34 = 1 - t30;
	float t35 = t34 * t34;
	float t36 = t34 * (t35 * t35);
	float t37 = _t3.Sample(_s1, i.texcoord7.xy / i.texcoord7.w).x;
	float t38 = lerp(t37, saturate(dot(_pad_cb2[46], t10)), t9) * _t4.Sample(_s2, t8).w;
	float3 t39 = t38 * _pad_cb0[6].xyz;
	return float4((-0.959999979 * t7.x + 0.959999979) * t6 * (t33 * t39) + t39 * t29 * lerp(t24, 1, t36), 1);
}
