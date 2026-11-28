float _pad[13];
float _UV_VertexPos_Switch;
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

cbuffer UnityPerCamera : register(b1)
{
	float _Time : packoffset(c0);
	float _pad[9] : packoffset(c0);
};

cbuffer UnityPerDraw : register(b2)
{
	float _pad[11];
};

cbuffer UnityPerFrame : register(b3)
{
	float _pad[23];
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
SamplerState _s5;
Texture2D<float> $Globals;
Texture2D<float> UnityPerCamera;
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

	float2 t4 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float3 t16 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t18 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t19 = $Globals.Sample(_s1, t18).xyw;
	float2 t20 = 2 * float2(t19.x * t19.z, t19.y) - 1;
	float t21 = sqrt(1 - min(dot(t20, t20), 1));
	float3 t22 = UnityPerCamera.Sample(_s2, t4).xyz;
	float t23 = step(t22.z, t22.y);
	float2 t24 = lerp(t22.zy, t22.yz, t23);
	float t25 = step(t24.x, t22.x);
	float3 t26 = float3(lerp(t24.x, t22.x, t25), lerp(t24.y, t24.y, t25), lerp(t22.x, t24.x, t25));
	float t27 = 1.57999992 * (0.600000024 * t26.x + 0.200000003);
	float t28 = t26.x - min(t26.y, t26.z);
	float t29 = 0.400000006 * (t28 / (t26.x + 0.000000000100000001)) - 0.429999977;
	float t30 = (t26.z - t26.y) / (6 * t28 + 0.000000000100000001) + lerp(0.666666687 - t23, t23 - 1, t25);
	float4 t31 = _t2.Sample(_s4, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t32 = saturate(t31.z);
	float t33 = 1 - t32;
	float3 t36 = _t3.Sample(_s5, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	int t0 = i.sv_instanceid + asint(_pad[0].x);
	int t5 = t0 * 8;
	float3 t6 = _uCB6_5[t5].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t7 = _uCB6_6[t5].z > float2(0.5, 0) ? 1.0 : 0;
	float t8 = _uCB6_6[t5].w + (_uCB6_6[t5].w > 3 ? -4.0 : 0);
	float t9 = _uCB6_7[t5].x + (_uCB6_7[t5].x > 3 ? -4.0 : 0);
	float3 t10 = _uCB4_4[t5].xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_5[t5].xyz + _uCB4_6[t5].xyz * i.texcoord3.w + _uCB4_7[t5].xyz;
	float3 t11 = _uCB4_4[t5].xyz * i.texcoord1.z + i.texcoord2.z * _uCB4_5[t5].xyz + _uCB4_6[t5].xyz * i.texcoord3.z;
	float3 t12 = pow(abs(t11), _pad[9].x);
	float t13 = t12.y + t12.x + t12.z + 0.00000999999975;
	float3 t14 = t12 / t13;
	float t15 = 0.666000009 * t10.z;
	float t34 = lerp(t32, t31.z, t7.x);
	float t35 = t32 * ((_uCB6_7[t5].x > 3 ? -1.0 : 0.0) + (_uCB6_6[t5].w > 3 ? 1.0 : 0)) + (_uCB6_7[t5].x > 3 ? 1.0 : 0);
	float3 t37 = (float3)sign(t11);
	float2 t38 = float2(0.666000009 * t10.x * -t37.z, 0.666000009 * t10.y);
	float3 t39 = 0.666000009 * float3(t10.z * t37.x, t10.y, t10.x * t37.y);
	float4 t40 = _t5.Sample(_s3, float3(t38, t35));
	float4 t41 = _t5.Sample(_s3, float3(t39.xy, t35));
	float4 t42 = _t5.Sample(_s3, float3(t39.z, t15, t35));
	float4 t43 = t41 * t14.x + t14.y * t42 + t40 * t14.z;
	float t44 = lerp(lerp(lerp(t43.x, t43.y, t8 > 0 ? 1.0 : 0), t43.z, t8 > 1 ? 1.0 : 0), t43.w, t8 > 2 ? 1.0 : 0);
	float t45 = lerp(t44, 0, t7.x);
	float t46 = lerp(lerp(lerp(t43.x, t43.y, t9 > 0 ? 1.0 : 0), t43.z, t9 > 1 ? 1.0 : 0), t43.w, t9 > 2 ? 1.0 : 0);
	float t47 = (t31.y + _pad[9].y) * (saturate(t32 * (1 - _uCB6_5[t5].w) + (1 - _uCB6_5[t5].z) * t33 + lerp(_uCB6_7[t5].z * (-2 * t46 + 1) + t46, _uCB6_6[t5].x * (-2 * t44 + 1) + t44, t32)) * lerp(t6.y * (-t6.x * t32 + t33) + t32 * t6.x, 1, t6.z) + lerp((_uCB6_6[t5].z > 1 ? 1.0 : 0) * (1 - t31.z - t7.y * t31.z) + t31.z * t7.y, 1, _uCB6_6[t5].z > 2 ? 1.0 : 0));
	float t48 = lerp(t46, 0, t7.x);
	float3 t49 = lerp(t22, t27 * (t29 * (saturate(abs(6 * frac(0.100000001 * abs(t30) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(t48 * (_uCB6_2[t5].xyz - _uCB6_1[t5].xyz) + _uCB6_1[t5].xyz, t45 * (_uCB6_0[t5].xyz - _uCB6_3[t5].xyz) + _uCB6_3[t5].xyz, t34), t47);
	float2 t50 = t31.xw;
	float t3 = i.texcoord1.x * t20.x + i.texcoord1.y * t20.y + i.texcoord1.z * t21;
	float t2 = i.texcoord2.x * t20.x + i.texcoord2.y * t20.y + i.texcoord2.z * t21;
	float t1 = i.texcoord3.x * t20.x + i.texcoord3.y * t20.y + i.texcoord3.z * t21;
	float t17 = pow(1 - (t3 * normalize(t16).x + t2 * normalize(t16).y + t1 * normalize(t16).z), 1.21000004) + 0.300000012;
	float3 t51 = t36 * _pad[11].x * _uCB6_5[t5].x + _uCB6_4[t5].xyz + saturate(float3(t17 * float2(1, 0.353591293) * _uCB6_7[t5].ww, 0));
	clip(UnityPerCamera.Sample(_s2, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	float3 t52 = normalize(float3(t3, t2, t1));
	float3 t53;
	if (_pad[0].x == 1) {
		float3 t54 = (_pad[0].y == 1 ? _pad[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad[2].xyz + _pad[3].xyz * i.texcoord3.w + _pad[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad[6].xyz;
		float t55 = clamp(0.25 * t54.x * _pad[5].x, 0.5 * _pad[0].z, -0.5 * _pad[0].z + 0.25);
		float2 t56 = t55 + float2(0.25, 0.5);
		float2 t57 = t54.yz * _pad[5].yz;
		float4 t58 = _t4.Sample(_s0, float3(t56.x, t57));
		float4 t59 = _t4.Sample(_s0, float3(t56.y, t57));
		float4 t60 = _t4.Sample(_s0, float3(t55, t57));
		t53 = float3(dot(t60, float4(t52, 1)), dot(t58, float4(t52, 1)), dot(t59, float4(t52, 1)));
	} else {
		t53 = float3(dot(_uCB5_0[7 * t0], float4(t52, 1)), dot(_uCB5_1[7 * t0], float4(t52, 1)), dot(_uCB5_2[7 * t0], float4(t52, 1)));
	}
	float t61 = -0.959999979 * t50.x + 0.959999979;
	o.sv_target = float4(t61 * t49, 1);
	o.sv_target1 = float4(t50.x * (t49 - 0.0399999991) + 0.0399999991, t50.y);
	o.sv_target2 = float4(0.5 * t52 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(t61 * t49 * max(t53 + i.texcoord6, 0) + t51)), 1);

	return o;
}
