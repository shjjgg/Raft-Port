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

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;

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

	float3 t0 = _t1.Sample(_s1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	clip(_t1.Sample(_s1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
	float t5 = t4 * t4 * t4;
	float2 t6 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t8 = _t0.Sample(_s0, t7).xyw;
	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
	float t10 = sqrt(1 - min(dot(t9, t9), 1));
	float t11 = i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10;
	float t12 = i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10;
	float t13 = i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10;
	float t14 = _t2.Sample(_s2, t6).x;
	float t15 = -0.959999979 * t14 + 0.959999979;
	float3 t16 = normalize(float3(t11, t12, t13));
	o.sv_target = float4(t15 * t0, 1);
	o.sv_target1 = float4(t14 * (t0 - 0.0399999991) + 0.0399999991, _t2.Sample(_s2, t6).w);
	o.sv_target2 = float4(0.5 * t16 + 0.5, 1);
	o.sv_target3 = float4(exp2(-t5 * (t1 * _pad_cb0[8].xyz * t2) * i.color.z * _WorldSpaceLightPos0.z), 1);

	return o;
}
