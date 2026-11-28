float4 _pad_cb0[13];
float _UV_VertexPos_Switch;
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
SamplerState _s4;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture2D<float> _t3;
Texture2DArray<float> _t4;

struct VS_IN
{
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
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

	float3 t0 = _t1.Sample(_s1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	clip(_t1.Sample(_s1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	int t1 = (i.sv_instanceid + asint(_pad_cb2[0].x)) * 8;
	float3 t2 = _uCB4_5[t1].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t3 = _uCB4_6[t1].z > float2(0.5, 0) ? 1.0 : 0;
	float t4 = _uCB4_6[t1].w + (_uCB4_6[t1].w > 3 ? -4.0 : 0);
	float t5 = _uCB4_7[t1].x + (_uCB4_7[t1].x > 3 ? -4.0 : 0);
	float3 t6 = _pad_cb3[t1 + 4].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb3[t1 + 5].xyz + _pad_cb3[t1 + 6].xyz * i.texcoord3.w + _pad_cb3[t1 + 7].xyz;
	float3 t7 = _pad_cb3[t1 + 4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb3[t1 + 5].xyz + _pad_cb3[t1 + 6].xyz * i.texcoord3.z;
	float3 t8 = pow(abs(t7), _pad_cb0[9].x);
	float t9 = t8.y + t8.x + t8.z + 0.00000999999975;
	float3 t10 = t8 / t9;
	float t11 = 0.666000009 * t6.z;
	float2 t12 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float3 t13 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t14 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t15 = _t0.Sample(_s0, t14).xyw;
	float2 t16 = 2 * float2(t15.x * t15.z, t15.y) - 1;
	float t17 = sqrt(1 - min(dot(t16, t16), 1));
	float t18 = i.texcoord1.x * t16.x + i.texcoord1.y * t16.y + i.texcoord1.z * t17;
	float t19 = i.texcoord2.x * t16.x + i.texcoord2.y * t16.y + i.texcoord2.z * t17;
	float t20 = i.texcoord3.x * t16.x + i.texcoord3.y * t16.y + i.texcoord3.z * t17;
	float t21 = pow(1 - (t18 * normalize(t13).x + t19 * normalize(t13).y + t20 * normalize(t13).z), 1.21000004) + 0.300000012;
	float t22 = step(t0.z, t0.y);
	float t23 = lerp(t0.z, t0.y, t22);
	float t24 = step(t23, t0.x);
	float t25 = lerp(t0.y, t0.z, t22);
	float2 t26 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
	float t27 = lerp(t23, t0.x, t24);
	float t28 = t27 - min(lerp(t25, t25, t24), lerp(t0.x, t23, t24));
	float t29 = 0.400000006 * (t28 / (t27 + 0.000000000100000001)) - 0.429999977;
	float t30 = (lerp(t0.x, t23, t24) - lerp(t25, t25, t24)) / (6 * t28 + 0.000000000100000001) + lerp(0.666666687 - t22, t22 - 1, t24);
	float t31 = 1.57999992 * (0.600000024 * t27 + 0.200000003);
	float3 t32 = _t2.Sample(_s3, t12).xyz;
	float t33 = -0.959999979 * t32.x + 0.959999979;
	float t34 = saturate(t32.z);
	float t35 = 1 - t34;
	float t36 = lerp(t34, t32.z, t3.x);
	float t37 = t34 * ((_uCB4_7[t1].x > 3 ? -1.0 : 0.0) + (_uCB4_6[t1].w > 3 ? 1.0 : 0)) + (_uCB4_7[t1].x > 3 ? 1.0 : 0);
	float3 t38 = normalize(float3(t18, t19, t20));
	float3 t39 = _t3.Sample(_s4, t26).xyz * _pad_cb0[11].x * _uCB4_5[t1].x + _uCB4_4[t1].xyz;
	float3 t40 = (float3)sign(t7);
	float2 t41 = float2(-t40.z, 0.666000009) * (t6.xy * float2(0.666000009, 1));
	float3 t42 = 0.666000009 * float3(t40.x * t6.z, t6.y, t40.y * t6.x);
	float4 t43 = _t4.Sample(_s2, float3(t41, t37));
	float4 t44 = _t4.Sample(_s2, float3(t42.xy, t37));
	float4 t45 = _t4.Sample(_s2, float3(t42.z, t11, t37));
	float4 t46 = t44 * t10.x + t10.y * t45 + t43 * t10.z;
	float t47 = lerp(lerp(lerp(t46.x, t46.y, t4 > 0 ? 1.0 : 0), t46.z, t4 > 1 ? 1.0 : 0), t46.w, t4 > 2 ? 1.0 : 0);
	float t48 = lerp(t47, 0, t3.x);
	float t49 = lerp(lerp(lerp(t46.x, t46.y, t5 > 0 ? 1.0 : 0), t46.z, t5 > 1 ? 1.0 : 0), t46.w, t5 > 2 ? 1.0 : 0);
	float t50 = (t32.y + _pad_cb0[9].y) * (saturate(t34 * (1 - _uCB4_5[t1].w) + (1 - _uCB4_5[t1].z) * t35 + lerp(_uCB4_7[t1].z * (-2 * t49 + 1) + t49, _uCB4_6[t1].x * (-2 * t47 + 1) + t47, t34)) * lerp(t2.y * (-t2.x * t34 + t35) + t34 * t2.x, 1, t2.z) + lerp((_uCB4_6[t1].z > 1 ? 1.0 : 0) * (1 - t32.z - t3.y * t32.z) + t32.z * t3.y, 1, _uCB4_6[t1].z > 2 ? 1.0 : 0));
	float t51 = lerp(t49, 0, t3.x);
	float3 t52 = lerp(t0, (t29 * (saturate(abs(6 * frac(0.100000001 * abs(t30) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t31 * lerp(t51 * (_uCB4_2[t1].xyz - _uCB4_1[t1].xyz) + _uCB4_1[t1].xyz, t48 * (_uCB4_0[t1].xyz - _uCB4_3[t1].xyz) + _uCB4_3[t1].xyz, t36), t50);
	o.sv_target = float4(t52 * t33, 1);
	o.sv_target1 = float4(t32.x * (t52 - 0.0399999991) + 0.0399999991, _t2.Sample(_s3, t12).w);
	o.sv_target2 = float4(0.5 * t38 + 0.5, 1);
	o.sv_target3 = float4(saturate(t21 * float2(1, 0.353591293) * _uCB4_7[t1].w) + t39.xy, saturate(0) + t39.z, 1);

	return o;
}
