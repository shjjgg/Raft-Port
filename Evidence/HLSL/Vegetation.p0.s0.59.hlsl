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
	float4 _ProjectionParams : packoffset(c5);
};

cbuffer UnityLighting : register(b2)
{
	float4 _WorldSpaceLightPos0 : packoffset(c0);
	float4 _pad_cb2[48] : packoffset(c0);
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

cbuffer UnityProbeVolume : register(b4)
{
	float4 unity_ProbeVolumeParams : packoffset(c0);
	float4 _pad_cb4[7] : packoffset(c0);
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture3D<float> _t3;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float4 texcoord6 : TEXCOORD6;
	float3 texcoord7 : TEXCOORD7;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	float t1 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
	float t2 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
	float t5 = t4 * t4 * t4;
	float2 t6 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t11 = _t0.Sample(_s1, t6).xyw;
	float2 t0 = 2 * float2(t11.x * t11.z, t11.y) - 1;
	float t7 = sqrt(1 - min(dot(t0, t0), 1));
	float3 t8 = _t1.Sample(_s2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	float3 t9 = t5 * (t1 * (t2 * _pad_cb0[8].xyz)) * i.color.z;
	float2 t10 = _t2.Sample(_s3, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
	clip(_t1.Sample(_s2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	float t12 = dot(i.texcoord1.xyz, float3(t0, t7));
	float t13 = dot(i.texcoord2.xyz, float3(t0, t7));
	float t14 = dot(i.texcoord3.xyz, float3(t0, t7));
	t0 = normalize(float3(t12, t13, t14)).xy;
	t7 = normalize(float3(t12, t13, t14)).z;
	float3 t15;
	if (unity_SpecCube0_BoxMax.x == 1) {
		float3 t16 = (unity_SpecCube0_BoxMax.y == 1 ? _pad_cb3[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord3.w + _pad_cb3[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb3[6].xyz;
		float t17 = clamp(0.25 * t16.x * _pad_cb3[5].x, 0.5 * unity_SpecCube0_BoxMax.z, -0.5 * unity_SpecCube0_BoxMax.z + 0.25);
		float2 t18 = t17 + float2(0.25, 0.5);
		float2 t19 = t16.yz * _pad_cb3[5].yz;
		float4 t20 = _t3.Sample(_s0, float3(t18.x, t19));
		float4 t21 = _t3.Sample(_s0, float3(t18.y, t19));
		float4 t22 = _t3.Sample(_s0, float3(t17, t19));
		t15 = float3(dot(t22, float4(t0, t7, 1)), dot(t20, float4(t0, t7, 1)), dot(t21, float4(t0, t7, 1)));
	} else {
		t15 = float3(dot(_pad_cb2[39], float4(t0, t7, 1)), dot(_pad_cb2[40], float4(t0, t7, 1)), dot(_pad_cb2[41], float4(t0, t7, 1)));
	}
	float t23 = -0.959999979 * t10.x + 0.959999979;
	o.sv_target = float4(t23 * t8, 1);
	o.sv_target1 = float4(t10.x * (t8 - 0.0399999991) + 0.0399999991, t10.y);
	o.sv_target2 = float4(0.5 * t0 + 0.5, 0.5 * t7 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(t9 * unity_ProbeVolumeParams.z + max(t15 + i.texcoord7, 0) * (t23 * t8))), 1);

	return o;
}
