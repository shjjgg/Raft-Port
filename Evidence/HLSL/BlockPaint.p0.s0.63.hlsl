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
SamplerState _s5;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture2D<float> _t3;
Texture3D<float> _t4;
Texture2DArray<float> _t5;

struct VS_IN
{
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord6 : TEXCOORD6;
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

	float2 t4 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
	float2 t5 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float3 t17 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t19 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t20 = _t0.Sample(_s1, t19).xyw;
	float2 t21 = 2 * float2(t20.x * t20.z, t20.y) - 1;
	float t22 = sqrt(1 - min(dot(t21, t21), 1));
	float3 t23 = _t1.Sample(_s2, t4).xyz;
	float t24 = step(t23.z, t23.y);
	float2 t25 = lerp(t23.zy, t23.yz, t24);
	float t26 = step(t25.x, t23.x);
	float3 t27 = float3(lerp(t25.x, t23.x, t26), lerp(t25.y, t25.y, t26), lerp(t23.x, t25.x, t26));
	float t28 = 1.57999992 * (0.600000024 * t27.x + 0.200000003);
	float t29 = t27.x - min(t27.y, t27.z);
	float t30 = 0.400000006 * (t29 / (t27.x + 0.000000000100000001)) - 0.429999977;
	float t31 = (t27.z - t27.y) / (6 * t29 + 0.000000000100000001) + lerp(0.666666687 - t24, t24 - 1, t26);
	float4 t32 = _t2.Sample(_s4, t5);
	float t33 = saturate(t32.z);
	float t34 = 1 - t33;
	float3 t37 = _t3.Sample(_s5, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
	int t0 = i.sv_instanceid + asint(_pad_cb3[0].x);
	int t6 = t0 * 8;
	float3 t7 = _uCB6_5[t6].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t8 = _uCB6_6[t6].z > float2(0.5, 0) ? 1.0 : 0;
	float t9 = _uCB6_6[t6].w + (_uCB6_6[t6].w > 3 ? -4.0 : 0);
	float t10 = _uCB6_7[t6].x + (_uCB6_7[t6].x > 3 ? -4.0 : 0);
	float3 t11 = _uCB4_4[t6].xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_5[t6].xyz + _uCB4_6[t6].xyz * i.texcoord3.w + _uCB4_7[t6].xyz;
	float3 t12 = _uCB4_4[t6].xyz * i.texcoord1.z + i.texcoord2.z * _uCB4_5[t6].xyz + _uCB4_6[t6].xyz * i.texcoord3.z;
	float3 t13 = pow(abs(t12), _pad_cb0[9].x);
	float t14 = t13.y + t13.x + t13.z + 0.00000999999975;
	float3 t15 = t13 / t14;
	float t16 = 0.666000009 * t11.z;
	float t35 = lerp(t33, t32.z, t8.x);
	float t36 = t33 * ((_uCB6_7[t6].x > 3 ? -1.0 : 0.0) + (_uCB6_6[t6].w > 3 ? 1.0 : 0)) + (_uCB6_7[t6].x > 3 ? 1.0 : 0);
	float3 t38 = (float3)sign(t12);
	float2 t39 = float2(0.666000009 * t11.x * -t38.z, 0.666000009 * t11.y);
	float3 t40 = 0.666000009 * float3(t11.z * t38.x, t11.y, t11.x * t38.y);
	float4 t41 = _t5.Sample(_s3, float3(t39, t36));
	float4 t42 = _t5.Sample(_s3, float3(t40.xy, t36));
	float4 t43 = _t5.Sample(_s3, float3(t40.z, t16, t36));
	float4 t44 = t42 * t15.x + t15.y * t43 + t41 * t15.z;
	float t45 = lerp(lerp(lerp(t44.x, t44.y, t9 > 0 ? 1.0 : 0), t44.z, t9 > 1 ? 1.0 : 0), t44.w, t9 > 2 ? 1.0 : 0);
	float t46 = lerp(t45, 0, t8.x);
	float t47 = lerp(lerp(lerp(t44.x, t44.y, t10 > 0 ? 1.0 : 0), t44.z, t10 > 1 ? 1.0 : 0), t44.w, t10 > 2 ? 1.0 : 0);
	float t48 = (t32.y + _pad_cb0[9].y) * (saturate(t33 * (1 - _uCB6_5[t6].w) + (1 - _uCB6_5[t6].z) * t34 + lerp(_uCB6_7[t6].z * (-2 * t47 + 1) + t47, _uCB6_6[t6].x * (-2 * t45 + 1) + t45, t33)) * lerp(t7.y * (-t7.x * t33 + t34) + t33 * t7.x, 1, t7.z) + lerp((_uCB6_6[t6].z > 1 ? 1.0 : 0) * (1 - t32.z - t8.y * t32.z) + t32.z * t8.y, 1, _uCB6_6[t6].z > 2 ? 1.0 : 0));
	float t49 = lerp(t47, 0, t8.x);
	float3 t50 = lerp(t23, t28 * (t30 * (saturate(abs(6 * frac(0.100000001 * abs(t31) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(t49 * (_uCB6_2[t6].xyz - _uCB6_1[t6].xyz) + _uCB6_1[t6].xyz, t46 * (_uCB6_0[t6].xyz - _uCB6_3[t6].xyz) + _uCB6_3[t6].xyz, t35), t48);
	float2 t51 = t32.xw;
	float t3 = i.texcoord1.x * t21.x + i.texcoord1.y * t21.y + i.texcoord1.z * t22;
	float t2 = i.texcoord2.x * t21.x + i.texcoord2.y * t21.y + i.texcoord2.z * t22;
	float t1 = i.texcoord3.x * t21.x + i.texcoord3.y * t21.y + i.texcoord3.z * t22;
	float t18 = pow(1 - (t3 * normalize(t17).x + t2 * normalize(t17).y + t1 * normalize(t17).z), 1.21000004) + 0.300000012;
	float3 t52 = t37 * _pad_cb0[11].x * _uCB6_5[t6].x + _uCB6_4[t6].xyz + saturate(float3(t18 * float2(1, 0.353591293) * _uCB6_7[t6].ww, 0));
	clip(_t1.Sample(_s2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	float3 t53 = normalize(float3(t3, t2, t1));
	float3 t54;
	if (_pad_cb2[0].x == 1) {
		float3 t55 = (_pad_cb2[0].y == 1 ? _pad_cb2[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb2[2].xyz + _pad_cb2[3].xyz * i.texcoord3.w + _pad_cb2[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb2[6].xyz;
		float t56 = clamp(0.25 * t55.x * _pad_cb2[5].x, 0.5 * _pad_cb2[0].z, -0.5 * _pad_cb2[0].z + 0.25);
		float2 t57 = t56 + float2(0.25, 0.5);
		float2 t58 = t55.yz * _pad_cb2[5].yz;
		float4 t59 = _t4.Sample(_s0, float3(t57.x, t58));
		float4 t60 = _t4.Sample(_s0, float3(t57.y, t58));
		float4 t61 = _t4.Sample(_s0, float3(t56, t58));
		t54 = float3(dot(t61, float4(t53, 1)), dot(t59, float4(t53, 1)), dot(t60, float4(t53, 1)));
	} else {
		t54 = float3(dot(_uCB5_0[7 * t0], float4(t53, 1)), dot(_uCB5_1[7 * t0], float4(t53, 1)), dot(_uCB5_2[7 * t0], float4(t53, 1)));
	}
	float t62 = -0.959999979 * t51.x + 0.959999979;
	o.sv_target = float4(t62 * t50, 1);
	o.sv_target1 = float4(t51.x * (t50 - 0.0399999991) + 0.0399999991, t51.y);
	o.sv_target2 = float4(0.5 * t53 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(t62 * t50 * max(t54 + i.texcoord6, 0) + t52)), 1);

	return o;
}
