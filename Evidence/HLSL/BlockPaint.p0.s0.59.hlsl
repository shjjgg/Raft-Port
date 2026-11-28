float _pad[13];
float _LightColor0;
float _Normal_ST;
float _Diffuse_ST;
float _MetallicRPaintMaskGSmoothnessA_ST;
float _TriplanarFalloff;
float _PaintMaskOverride;
float _Emission_ST;
float _EmissionMultiplier;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float _pad[9] : packoffset(c0);
	float _WorldSpaceCameraPos : packoffset(c4);
};

cbuffer UnityLighting : register(b2)
{
	float _WorldSpaceLightPos0 : packoffset(c0);
	float _pad[48] : packoffset(c0);
};

cbuffer UnityReflectionProbes : register(b3)
{
	float unity_SpecCube0_BoxMax : packoffset(c0);
	float _pad[8] : packoffset(c0);
	float unity_SpecCube0_BoxMin : packoffset(c1);
	float unity_SpecCube0_ProbePosition : packoffset(c2);
	float unity_SpecCube0_HDR : packoffset(c3);
	float unity_SpecCube1_BoxMax : packoffset(c4);
	float unity_SpecCube1_BoxMin : packoffset(c5);
	float unity_SpecCube1_ProbePosition : packoffset(c6);
	float unity_SpecCube1_HDR : packoffset(c7);
};

cbuffer UnityProbeVolume : register(b4)
{
	float unity_ProbeVolumeParams : packoffset(c0);
	float _pad[7] : packoffset(c0);
	float unity_ProbeVolumeWorldToObject : packoffset(c1);
	float unity_ProbeVolumeSizeInv : packoffset(c5);
	float unity_ProbeVolumeMin : packoffset(c6);
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
SamplerState _s5;
Texture2D<float> $Globals;
Texture2D<float> UnityPerCamera;
Texture2D<float> UnityLighting;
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

	float3 t3 = _pad[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad[5].xyz + _pad[6].xyz * i.texcoord3.w + _pad[7].xyz;
	float3 t4 = _pad[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad[5].xyz + _pad[6].xyz * i.texcoord3.z;
	float3 t5 = pow(abs(t4), _pad[9].x);
	float t6 = t5.y + t5.x + t5.z + 0.00000999999975;
	float3 t7 = t5 / t6;
	float t8 = 0.666000009 * t3.z;
	float2 t9 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float3 t10 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t12 = _uCB5_7.x + (_uCB5_7.x > 3 ? -4.0 : 0);
	float2 t13 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t14 = $Globals.Sample(_s1, t13).xyw;
	float2 t15 = 2 * float2(t14.x * t14.z, t14.y) - 1;
	float t16 = sqrt(1 - min(dot(t15, t15), 1));
	float4 t17 = UnityLighting.Sample(_s4, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t18 = saturate(t17.z);
	float t19 = 1 - t18;
	float t20 = t18 * ((_uCB5_7.x > 3 ? -1.0 : 0.0) + (_uCB5_6.w > 3 ? 1.0 : 0)) + (_uCB5_7.x > 3 ? 1.0 : 0);
	float2 t21 = _uCB5_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t22 = lerp(t18, t17.z, t21.x);
	float t23 = t21.y + _uCB5_6.w;
	float3 t24 = UnityPerCamera.Sample(_s2, t9).xyz;
	float t25 = step(t24.z, t24.y);
	float2 t26 = lerp(t24.zy, t24.yz, t25);
	float t27 = step(t26.x, t24.x);
	float3 t28 = float3(lerp(t26.x, t24.x, t27), lerp(t26.y, t26.y, t27), lerp(t24.x, t26.x, t27));
	float t29 = t28.x - min(t28.y, t28.z);
	float t30 = 0.400000006 * (t29 / (t28.x + 0.000000000100000001)) - 0.429999977;
	float t31 = (t28.z - t28.y) / (6 * t29 + 0.000000000100000001) + lerp(0.666666687 - t25, t25 - 1, t27);
	float t32 = 1.57999992 * (0.600000024 * t28.x + 0.200000003);
	float3 t33 = _t3.Sample(_s5, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	float3 t34 = (float3)sign(t4);
	float2 t35 = float2(0.666000009 * t3.x * -t34.z, 0.666000009 * t3.y);
	float3 t36 = 0.666000009 * float3(t3.z * t34.x, t3.y, t3.x * t34.y);
	float4 t37 = _t5.Sample(_s3, float3(t35, t20));
	float4 t38 = _t5.Sample(_s3, float3(t36.xy, t20));
	float4 t39 = _t5.Sample(_s3, float3(t36.z, t8, t20));
	float4 t40 = t38 * t7.x + t7.y * t39 + t37 * t7.z;
	float t41 = lerp(lerp(lerp(t40.x, t40.y, t23 > 0 ? 1.0 : 0), t40.z, t23 > 1 ? 1.0 : 0), t40.w, t23 > 2 ? 1.0 : 0);
	float t42 = lerp(t41, 0, t21.x);
	float t43 = lerp(lerp(lerp(t40.x, t40.y, t12 > 0 ? 1.0 : 0), t40.z, t12 > 1 ? 1.0 : 0), t40.w, t12 > 2 ? 1.0 : 0);
	float t44 = (saturate(t18 * (1 - _uCB5_5.w) + (1 - _uCB5_5.z) * t19 + lerp(_uCB5_7.z * (-2 * t43 + 1) + t43, _uCB5_6.x * (-2 * t41 + 1) + t41, t18)) * lerp((_uCB5_5.y > 1 ? 1.0 : 0) * (-(_uCB5_5.y > 0 ? 1.0 : 0) * t18 + t19) + t18 * (_uCB5_5.y > 0 ? 1.0 : 0), 1, _uCB5_5.y > 2 ? 1.0 : 0) + lerp((_uCB5_6.z > 1 ? 1.0 : 0) * (1 - t17.z - (_uCB5_6.z > 0 ? 1.0 : 0) * t17.z) + t17.z * (_uCB5_6.z > 0 ? 1.0 : 0), 1, _uCB5_6.z > 2 ? 1.0 : 0)) * (t17.y + _pad[9].y);
	float t45 = lerp(t43, 0, t21.x);
	float3 t46 = lerp(t24, (t30 * (saturate(abs(6 * frac(0.100000001 * abs(t31) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t32 * lerp(lerp(_uCB5_1.xyz, _uCB5_2.xyz, t45), lerp(_uCB5_3.xyz, _uCB5_0.xyz, t42), t22), t44);
	float2 t47 = t17.xw;
	float t2 = i.texcoord1.x * t15.x + i.texcoord1.y * t15.y + i.texcoord1.z * t16;
	float t1 = i.texcoord2.x * t15.x + i.texcoord2.y * t15.y + i.texcoord2.z * t16;
	float t0 = i.texcoord3.x * t15.x + i.texcoord3.y * t15.y + i.texcoord3.z * t16;
	float t11 = pow(1 - (t2 * normalize(t10).x + t1 * normalize(t10).y + t0 * normalize(t10).z), 1.21000004) + 0.300000012;
	float3 t48 = t33 * _pad[11].x * _uCB5_5.x + _uCB5_4.xyz + saturate(float3(t11 * _uCB5_7.w, 0.353591293 * (t11 * _uCB5_7.w), 0));
	clip(UnityPerCamera.Sample(_s2, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	float3 t49 = normalize(float3(t2, t1, t0));
	float3 t50;
	if (unity_ProbeVolumeParams.x == 1) {
		float3 t51 = (unity_ProbeVolumeParams.y == 1 ? _pad[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad[2].xyz + _pad[3].xyz * i.texcoord3.w + _pad[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad[6].xyz;
		float t52 = clamp(0.25 * t51.x * _pad[5].x, 0.5 * unity_ProbeVolumeParams.z, -0.5 * unity_ProbeVolumeParams.z + 0.25);
		float2 t53 = t52 + float2(0.25, 0.5);
		float2 t54 = t51.yz * _pad[5].yz;
		float4 t55 = _t4.Sample(_s0, float3(t53.x, t54));
		float4 t56 = _t4.Sample(_s0, float3(t53.y, t54));
		float4 t57 = _t4.Sample(_s0, float3(t52, t54));
		t50 = float3(dot(t57, float4(t49, 1)), dot(t55, float4(t49, 1)), dot(t56, float4(t49, 1)));
	} else {
		t50 = float3(dot(_pad[39], float4(t49, 1)), dot(_pad[40], float4(t49, 1)), dot(_pad[41], float4(t49, 1)));
	}
	float t58 = -0.959999979 * t47.x + 0.959999979;
	o.sv_target = float4(t58 * t46, 1);
	o.sv_target1 = float4(t47.x * (t46 - 0.0399999991) + 0.0399999991, t47.y);
	o.sv_target2 = float4(0.5 * t49 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(t58 * t46 * max(t50 + i.texcoord6, 0) + t48)), 1);

	return o;
}
