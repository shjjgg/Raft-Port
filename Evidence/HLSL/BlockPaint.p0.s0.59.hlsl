float4 _pad_cb0[13];
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _MetallicRPaintMaskGSmoothnessA_ST;
float _TriplanarFalloff;
float _PaintMaskOverride;
float4 _Emission_ST;
float _EmissionMultiplier;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float4 _pad_cb1[9] : packoffset(c0);
	float3 _WorldSpaceCameraPos : packoffset(c4);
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
Texture3D<float> _t4;
Texture2DArray<float> _t5;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord5 : TEXCOORD5;
	float3 texcoord6 : TEXCOORD6;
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

	float3 t3 = _pad_cb3[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb3[5].xyz + _pad_cb3[6].xyz * i.texcoord3.w + _pad_cb3[7].xyz;
	float3 t4 = _pad_cb3[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb3[5].xyz + _pad_cb3[6].xyz * i.texcoord3.z;
	float3 t5 = pow(abs(t4), _pad_cb0[9].x);
	float t6 = t5.y + t5.x + t5.z + 0.00000999999975;
	float3 t7 = t5 / t6;
	float t8 = 0.666000009 * t3.z;
	float2 t9 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
	float2 t10 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float3 t11 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t13 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t14 = _t0.Sample(_s1, t13).xyw;
	float2 t15 = 2 * float2(t14.x * t14.z, t14.y) - 1;
	float t16 = sqrt(1 - min(dot(t15, t15), 1));
	float t17 = _uCB5_7.x + (_uCB5_7.x > 3 ? -4.0 : 0);
	float2 t18 = _uCB5_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t19 = t18.y + _uCB5_6.w;
	float3 t20 = _t1.Sample(_s2, t9).xyz;
	float t21 = step(t20.z, t20.y);
	float2 t22 = lerp(t20.zy, t20.yz, t21);
	float t23 = step(t22.x, t20.x);
	float3 t24 = float3(lerp(t22.x, t20.x, t23), lerp(t22.y, t22.y, t23), lerp(t20.x, t22.x, t23));
	float t25 = t24.x - min(t24.y, t24.z);
	float t26 = 0.400000006 * (t25 / (t24.x + 0.000000000100000001)) - 0.429999977;
	float t27 = (t24.z - t24.y) / (6 * t25 + 0.000000000100000001) + lerp(0.666666687 - t21, t21 - 1, t23);
	float t28 = 1.57999992 * (0.600000024 * t24.x + 0.200000003);
	float4 t29 = _t2.Sample(_s4, t10);
	float t30 = saturate(t29.z);
	float t31 = 1 - t30;
	float t32 = lerp(t30, t29.z, t18.x);
	float t33 = t30 * ((_uCB5_7.x > 3 ? -1.0 : 0.0) + (_uCB5_6.w > 3 ? 1.0 : 0)) + (_uCB5_7.x > 3 ? 1.0 : 0);
	float3 t34 = _t3.Sample(_s5, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
	float3 t35 = (float3)sign(t4);
	float2 t36 = float2(0.666000009 * t3.x * -t35.z, 0.666000009 * t3.y);
	float3 t37 = 0.666000009 * float3(t3.z * t35.x, t3.y, t3.x * t35.y);
	float4 t38 = _t5.Sample(_s3, float3(t36, t33));
	float4 t39 = _t5.Sample(_s3, float3(t37.xy, t33));
	float4 t40 = _t5.Sample(_s3, float3(t37.z, t8, t33));
	float4 t41 = t39 * t7.x + t7.y * t40 + t38 * t7.z;
	float t42 = lerp(lerp(lerp(t41.x, t41.y, t19 > 0 ? 1.0 : 0), t41.z, t19 > 1 ? 1.0 : 0), t41.w, t19 > 2 ? 1.0 : 0);
	float t43 = lerp(t42, 0, t18.x);
	float t44 = lerp(lerp(lerp(t41.x, t41.y, t17 > 0 ? 1.0 : 0), t41.z, t17 > 1 ? 1.0 : 0), t41.w, t17 > 2 ? 1.0 : 0);
	float t45 = (saturate(t30 * (1 - _uCB5_5.w) + (1 - _uCB5_5.z) * t31 + lerp(_uCB5_7.z * (-2 * t44 + 1) + t44, _uCB5_6.x * (-2 * t42 + 1) + t42, t30)) * lerp((_uCB5_5.y > 1 ? 1.0 : 0) * (-(_uCB5_5.y > 0 ? 1.0 : 0) * t30 + t31) + t30 * (_uCB5_5.y > 0 ? 1.0 : 0), 1, _uCB5_5.y > 2 ? 1.0 : 0) + lerp((_uCB5_6.z > 1 ? 1.0 : 0) * (1 - t29.z - (_uCB5_6.z > 0 ? 1.0 : 0) * t29.z) + t29.z * (_uCB5_6.z > 0 ? 1.0 : 0), 1, _uCB5_6.z > 2 ? 1.0 : 0)) * (t29.y + _pad_cb0[9].y);
	float t46 = lerp(t44, 0, t18.x);
	float3 t47 = lerp(t20, (t26 * (saturate(abs(6 * frac(0.100000001 * abs(t27) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t28 * lerp(lerp(_uCB5_1.xyz, _uCB5_2.xyz, t46), lerp(_uCB5_3.xyz, _uCB5_0.xyz, t43), t32), t45);
	float2 t48 = t29.xw;
	float t2 = i.texcoord1.x * t15.x + i.texcoord1.y * t15.y + i.texcoord1.z * t16;
	float t1 = i.texcoord2.x * t15.x + i.texcoord2.y * t15.y + i.texcoord2.z * t16;
	float t0 = i.texcoord3.x * t15.x + i.texcoord3.y * t15.y + i.texcoord3.z * t16;
	float t12 = pow(1 - (t2 * normalize(t11).x + t1 * normalize(t11).y + t0 * normalize(t11).z), 1.21000004) + 0.300000012;
	float3 t49 = t34 * _pad_cb0[11].x * _uCB5_5.x + _uCB5_4.xyz + saturate(float3(t12 * _uCB5_7.w, 0.353591293 * (t12 * _uCB5_7.w), 0));
	clip(_t1.Sample(_s2, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	float3 t50 = normalize(float3(t2, t1, t0));
	float3 t51;
	if (unity_ProbeVolumeParams.x == 1) {
		float3 t52 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
		float t53 = clamp(0.25 * t52.x * _pad_cb4[5].x, 0.5 * unity_ProbeVolumeParams.z, -0.5 * unity_ProbeVolumeParams.z + 0.25);
		float2 t54 = t53 + float2(0.25, 0.5);
		float2 t55 = t52.yz * _pad_cb4[5].yz;
		float4 t56 = _t4.Sample(_s0, float3(t54.x, t55));
		float4 t57 = _t4.Sample(_s0, float3(t54.y, t55));
		float4 t58 = _t4.Sample(_s0, float3(t53, t55));
		t51 = float3(dot(t58, float4(t50, 1)), dot(t56, float4(t50, 1)), dot(t57, float4(t50, 1)));
	} else {
		t51 = float3(dot(_pad_cb2[39], float4(t50, 1)), dot(_pad_cb2[40], float4(t50, 1)), dot(_pad_cb2[41], float4(t50, 1)));
	}
	float t59 = -0.959999979 * t48.x + 0.959999979;
	o.sv_target = float4(t59 * t47, 1);
	o.sv_target1 = float4(t48.x * (t47 - 0.0399999991) + 0.0399999991, t48.y);
	o.sv_target2 = float4(0.5 * t50 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(t59 * t47 * max(t51 + i.texcoord6, 0) + t49)), 1);

	return o;
}
