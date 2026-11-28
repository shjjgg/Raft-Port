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
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

float4 main(PS_IN i) : SV_Target
{
	float2 t3 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t4 = t0 * t1;
	float3 t5 = normalize(_pad_cb1[4].xyz - i.texcoord4);
	float2 t2 = 2 * float2(_t0.Sample(_s3, t3).x * _t0.Sample(_s3, t3).w, _t0.Sample(_s3, t3).y) - 1;
	float t6 = sqrt(1 - min(dot(t2, t2), 1));
	float3 t7 = _t1.Sample(_s4, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).xyz;
	float2 t8 = _t2.Sample(_s5, i.texcoord * _uCB0_13.xy + _uCB0_13.zw).xw;
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).w - _uCB0_14.x);
	float4 t9 = _pad_cb0[2] * i.texcoord4.x + i.texcoord4.y * _pad_cb0[3] + _pad_cb0[4] * i.texcoord4.z + _pad_cb0[5];
	float4 t10;
	if (unity_SpecCube0_BoxMax.x == 1) {
		float3 t11 = ((unity_SpecCube0_BoxMax.y == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord4.z + _pad_cb3[4].xyz : i.texcoord4) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
		float t12 = max(0.25 * t11.x + 0.75, 0.5 * unity_SpecCube0_BoxMax.z + 0.75);
		t10 = _t5.Sample(_s0, float3(t12, t11.yz));
	} else {
		t10 = 1;
	}
	float2 t13 = t9.xy / t9.w + 0.5;
	float t14 = dot(t9.xyz, t9.xyz);
	float t15 = saturate(dot(_pad_cb2[46], t10)) * ((t9.z > 0 ? 1.0 : 0) * _t3.Sample(_s1, t13).w * _t4.Sample(_s2, t14).x);
	float3 t16 = t15 * _pad_cb0[6].xyz;
	float t17 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t6;
	float t18 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t6;
	float t19 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t6;
	float3 t20 = normalize(float3(t17, t18, t19));
	float t21 = dot(t20, t5);
	float t22 = 1 - abs(t21);
	float t23 = t22 * t22;
	float t24 = saturate(dot(t20, t4));
	float t25 = 1 - t24;
	float t26 = t25 * t25;
	float t27 = max((1 - t8.y) * (1 - t8.y), 0.00200000009);
	float3 t28 = t8.x * (t7 - 0.0399999991) + 0.0399999991;
	float3 t29 = t0 * t1 + t5;
	float3 t30 = t29 * rsqrt(max(dot(t29, t29), 0.00100000005));
	float t31 = saturate(dot(t20, t30));
	float t32 = (t31 * (t27 * t27) - t31) * t31 + 1;
	float t33 = (dot(t28, t28) != 0 ? 1.0 : 0) * max(t24 * (3.14159274 * (0.318309873 * (t27 * t27) / (t32 * t32 + 0.000000100000001) * (0.5 / (t24 * lerp(t27, 1, abs(t21)) + abs(t21) * lerp(t27, 1, t24) + 0.00000999999975)))), 0);
	float t34 = saturate(dot(t4, t30));
	float t35 = t34 * t34;
	float t36 = dot((float2)t35, (float2)(1 - t8.y)) - 0.5;
	float t37 = t24 * ((t36 * (t22 * (t23 * t23)) + 1) * (t36 * (t25 * (t26 * t26)) + 1));
	float t38 = 1 - t34;
	float t39 = t38 * t38;
	float t40 = t38 * (t39 * t39);
	return float4((-0.959999979 * t8.x + 0.959999979) * t7 * (t37 * t16) + t16 * t33 * lerp(t28, 1, t40), 1);
}
