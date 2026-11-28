float4 _pad_cb0[12];
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

cbuffer UnityPerCamera : register(b1)
{
	float4 _Time : packoffset(c0);
	float4 _pad_cb1[9] : packoffset(c0);
};

cbuffer UnityPerDraw : register(b2)
{
	float4 _pad_cb2[11];
};

cbuffer UnityPerFrame : register(b3)
{
	float4 _pad_cb3[23];
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture3D<float> _t3;

struct VS_IN
{
	float2 texcoord : TEXCOORD;
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float3 texcoord7 : TEXCOORD7;
	nointerpolation uint sv_instanceid : SV_InstanceID;
};

struct VS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float t1 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
	float t2 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
	float t5 = t4 * (t4 * t4);
	float2 t6 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t12 = _t0.Sample(_s1, t6).xyw;
	int t7 = i.sv_instanceid + asint(_pad_cb3[0].x);
	float3 t8 = t5 * (t1 * (t2 * _pad_cb0[8].xyz)) * i.color.z;
	float2 t0 = 2 * float2(t12.x * t12.z, t12.y) - 1;
	float t9 = sqrt(1 - min(dot(t0, t0), 1));
	float3 t10 = _t1.Sample(_s2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	float2 t11 = _t2.Sample(_s3, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
	clip(_t1.Sample(_s2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	float t13 = dot(i.texcoord1.xyz, float3(t0, t9));
	float t14 = dot(i.texcoord2.xyz, float3(t0, t9));
	float t15 = dot(i.texcoord3.xyz, float3(t0, t9));
	t0 = normalize(float3(t13, t14, t15)).xy;
	t9 = normalize(float3(t13, t14, t15)).z;
	float3 t16;
	if (_pad_cb2[0].x == 1) {
		float3 t17 = (_pad_cb2[0].y == 1 ? _pad_cb2[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb2[2].xyz + _pad_cb2[3].xyz * i.texcoord3.w + _pad_cb2[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb2[6].xyz;
		float t18 = clamp(0.25 * t17.x * _pad_cb2[5].x, 0.5 * _pad_cb2[0].z, -0.5 * _pad_cb2[0].z + 0.25);
		float2 t19 = t18 + float2(0.25, 0.5);
		float2 t20 = t17.yz * _pad_cb2[5].yz;
		float4 t21 = _t3.Sample(_s0, float3(t19.x, t20));
		float4 t22 = _t3.Sample(_s0, float3(t19.y, t20));
		float4 t23 = _t3.Sample(_s0, float3(t18, t20));
		t16 = float3(dot(t23, float4(t0, t9, 1)), dot(t21, float4(t0, t9, 1)), dot(t22, float4(t0, t9, 1)));
	} else {
		t16 = float3(dot(_uCB4_0[7 * t7], float4(t0, t9, 1)), dot(_uCB4_1[7 * t7], float4(t0, t9, 1)), dot(_uCB4_2[7 * t7], float4(t0, t9, 1)));
	}
	float t24 = -0.959999979 * t11.x + 0.959999979;
	o.sv_target = float4(t24 * t10, 1);
	o.sv_target1 = float4(t11.x * (t10 - 0.0399999991) + 0.0399999991, t11.y);
	o.sv_target2 = float4(0.5 * t0 + 0.5, 0.5 * t9 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(t8 * _uCB5_0[t7].z + max(t16 + i.texcoord7, 0) * (t24 * t10))), 1);

	return o;
}
