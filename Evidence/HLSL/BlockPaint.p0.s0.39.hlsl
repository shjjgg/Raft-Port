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
	float unity_OcclusionMaskSelector : packoffset(c46);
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
SamplerState _s6;
Texture2D<float> $Globals;
Texture2D<float> UnityPerCamera;
Texture2D<float> UnityLighting;
Texture2D<float> _t3;
Texture2D<float> _t4;
Texture3D<float> _t5;
Texture2DArray<float> _t6;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord5 : TEXCOORD5;
	float4 texcoord6 : TEXCOORD6;
};

float4 main(PS_IN i) : SV_Target
{
	float3 t3 = _pad[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad[5].xyz + _pad[6].xyz * i.texcoord4.z + _pad[7].xyz;
	float3 t4 = _pad[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad[5].xyz + _pad[6].xyz * i.texcoord3.z;
	float3 t5 = pow(abs(t4), _uCB0_13.x);
	float t6 = t5.y + t5.x + t5.z + 0.00000999999975;
	float3 t7 = t5 / t6;
	float t8 = 0.666000009 * t3.z;
	float4 t9 = UnityLighting.Sample(_s6, i.texcoord * _pad[12].xy + _pad[12].zw);
	float t10 = saturate(t9.z);
	float t11 = 1 - t10;
	float t12 = t10 * ((_uCB5_7.x > 3 ? -1.0 : 0.0) + (_uCB5_6.w > 3 ? 1.0 : 0)) + (_uCB5_7.x > 3 ? 1.0 : 0);
	float2 t13 = i.texcoord * _pad[11].xy + _pad[11].zw;
	float2 t14 = i.texcoord * _pad[10].xy + _pad[10].zw;
	float t15 = _uCB5_7.x + (_uCB5_7.x > 3 ? -4.0 : 0);
	float3 t16 = UnityPerCamera.Sample(_s4, t13).xyz;
	float t17 = step(t16.z, t16.y);
	float2 t18 = lerp(t16.zy, t16.yz, t17);
	float t19 = step(t18.x, t16.x);
	float3 t20 = float3(lerp(t18.x, t16.x, t19), lerp(t18.y, t18.y, t19), lerp(t16.x, t18.x, t19));
	float t21 = 1.57999992 * (0.600000024 * t20.x + 0.200000003);
	float t22 = t20.x - min(t20.y, t20.z);
	float t23 = 0.400000006 * (t22 / (t20.x + 0.000000000100000001)) - 0.429999977;
	float t24 = (t20.z - t20.y) / (6 * t22 + 0.000000000100000001) + lerp(0.666666687 - t17, t17 - 1, t19);
	float2 t25 = _uCB5_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t26 = lerp(t10, t9.z, t25.x);
	float t27 = t25.y + _uCB5_6.w;
	float3 t28 = (float3)sign(t4);
	float2 t29 = float2(0.666000009 * t3.x * -t28.z, 0.666000009 * t3.y);
	float3 t30 = 0.666000009 * float3(t3.z * t28.x, t3.y, t3.x * t28.y);
	float4 t31 = _t6.Sample(_s5, float3(t29, t12));
	float4 t32 = _t6.Sample(_s5, float3(t30.xy, t12));
	float4 t33 = _t6.Sample(_s5, float3(t30.z, t8, t12));
	float4 t34 = t32 * t7.x + t7.y * t33 + t31 * t7.z;
	float t35 = lerp(lerp(lerp(t34.x, t34.y, t27 > 0 ? 1.0 : 0), t34.z, t27 > 1 ? 1.0 : 0), t34.w, t27 > 2 ? 1.0 : 0);
	float t36 = lerp(t35, 0, t25.x);
	float t37 = lerp(lerp(lerp(t34.x, t34.y, t15 > 0 ? 1.0 : 0), t34.z, t15 > 1 ? 1.0 : 0), t34.w, t15 > 2 ? 1.0 : 0);
	float t38 = (saturate(t10 * (1 - _uCB5_5.w) + (1 - _uCB5_5.z) * t11 + lerp(_uCB5_7.z * (-2 * t37 + 1) + t37, _uCB5_6.x * (-2 * t35 + 1) + t35, t10)) * lerp((_uCB5_5.y > 1 ? 1.0 : 0) * (-(_uCB5_5.y > 0 ? 1.0 : 0) * t10 + t11) + t10 * (_uCB5_5.y > 0 ? 1.0 : 0), 1, _uCB5_5.y > 2 ? 1.0 : 0) + lerp((_uCB5_6.z > 1 ? 1.0 : 0) * (1 - t9.z - (_uCB5_6.z > 0 ? 1.0 : 0) * t9.z) + t9.z * (_uCB5_6.z > 0 ? 1.0 : 0), 1, _uCB5_6.z > 2 ? 1.0 : 0)) * (t9.y + _uCB0_13.y);
	float t39 = lerp(t37, 0, t25.x);
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t40 = t0 * t1;
	float3 t41 = normalize(_pad[4].xyz - i.texcoord4);
	float2 t2 = 2 * float2($Globals.Sample(_s3, t14).x * $Globals.Sample(_s3, t14).w, $Globals.Sample(_s3, t14).y) - 1;
	float t42 = sqrt(1 - min(dot(t2, t2), 1));
	float3 t43 = lerp(t16, t21 * (t23 * (saturate(abs(6 * frac(0.100000001 * abs(t24) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB5_1.xyz, _uCB5_2.xyz, t39), lerp(_uCB5_3.xyz, _uCB5_0.xyz, t36), t26), t38);
	float t44 = t9.x;
	float t45 = 1 - t9.w;
	clip(UnityPerCamera.Sample(_s4, i.texcoord * _pad[11].xy + _pad[11].zw).w - _uCB0_15.y);
	float4 t46 = _pad[2] * i.texcoord4.x + i.texcoord4.y * _pad[3] + _pad[4] * i.texcoord4.z + _pad[5];
	float4 t47;
	if (unity_ProbeVolumeParams.x == 1) {
		float3 t48 = ((unity_ProbeVolumeParams.y == 1 ? _pad[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad[2].xyz + _pad[3].xyz * i.texcoord4.z + _pad[4].xyz : i.texcoord4) - _pad[6].xyz) * _pad[5].xyz;
		float t49 = max(0.25 * t48.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
		t47 = _t5.Sample(_s0, float3(t49, t48.yz));
	} else {
		t47 = 1;
	}
	float t50 = dot(t46.xyz, t46.xyz);
	float t51 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t42;
	float t52 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t42;
	float t53 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t42;
	float3 t54 = normalize(float3(t51, t52, t53));
	float t55 = dot(t54, t41);
	float t56 = 1 - abs(t55);
	float t57 = t56 * t56;
	float t58 = saturate(dot(t54, t40));
	float t59 = 1 - t58;
	float t60 = t59 * t59;
	float t61 = max(t45 * t45, 0.00200000009);
	float3 t62 = t44 * (t43 - 0.0399999991) + 0.0399999991;
	float3 t63 = t0 * t1 + t41;
	float3 t64 = t63 * rsqrt(max(dot(t63, t63), 0.00100000005));
	float t65 = saturate(dot(t54, t64));
	float t66 = (t65 * (t61 * t61) - t65) * t65 + 1;
	float t67 = (dot(t62, t62) != 0 ? 1.0 : 0) * max(t58 * (3.14159274 * (0.318309873 * (t61 * t61) / (t66 * t66 + 0.000000100000001) * (0.5 / (t58 * lerp(t61, 1, abs(t55)) + abs(t55) * lerp(t61, 1, t58) + 0.00000999999975)))), 0);
	float t68 = saturate(dot(t40, t64));
	float t69 = t68 * (2 * t68) * t45 - 0.5;
	float t70 = t58 * ((t69 * (t56 * (t57 * t57)) + 1) * (t69 * (t59 * (t60 * t60)) + 1));
	float t71 = 1 - t68;
	float t72 = t71 * t71;
	float t73 = t71 * (t72 * t72);
	float t74 = _t3.Sample(_s1, t46.xy / t46.w + 0.5).w;
	float t75 = saturate(dot(_pad[46], t47)) * ((t46.z > 0 ? 1.0 : 0) * t74 * _t4.Sample(_s2, t50).x);
	float3 t76 = t75 * _pad[6].xyz;
	return float4((-0.959999979 * t44 + 0.959999979) * t43 * (t70 * t76) + t76 * t67 * lerp(t62, 1, t73), 1);
}
