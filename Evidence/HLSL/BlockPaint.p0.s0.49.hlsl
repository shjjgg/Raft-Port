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
SamplerState _s7;
Texture2D<float> $Globals;
Texture2D<float> UnityPerCamera;
Texture2D<float> UnityLighting;
Texture2D<float> _t3;
TextureCube<float> _t4;
Texture3D<float> _t5;
TextureCube<float> _t6;
Texture2DArray<float> _t7;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
	float4 texcoord6 : TEXCOORD6;
};

float4 main(PS_IN i) : SV_Target
{
	float3 t4 = _pad[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad[5].xyz + _pad[6].xyz * i.texcoord4.z + _uCB4_7.xyz;
	float3 t5 = _pad[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad[5].xyz + _pad[6].xyz * i.texcoord3.z;
	float3 t6 = pow(abs(t5), _uCB0_13.x);
	float t7 = t6.y + t6.x + t6.z + 0.00000999999975;
	float3 t8 = t6 / t7;
	float t9 = 0.666000009 * t4.z;
	float4 t10 = UnityLighting.Sample(_s7, i.texcoord * _pad[12].xy + _pad[12].zw);
	float t11 = saturate(t10.z);
	float t12 = 1 - t11;
	float t13 = t11 * ((_uCB7_7.x > 3 ? -1.0 : 0.0) + (_uCB7_6.w > 3 ? 1.0 : 0)) + (_uCB7_7.x > 3 ? 1.0 : 0);
	float2 t14 = i.texcoord * _pad[11].xy + _pad[11].zw;
	float2 t15 = i.texcoord * _pad[10].xy + _pad[10].zw;
	float t16 = _uCB7_7.x + (_uCB7_7.x > 3 ? -4.0 : 0);
	float3 t17 = UnityPerCamera.Sample(_s5, t14).xyz;
	float t18 = step(t17.z, t17.y);
	float2 t19 = lerp(t17.zy, t17.yz, t18);
	float t20 = step(t19.x, t17.x);
	float3 t21 = float3(lerp(t19.x, t17.x, t20), lerp(t19.y, t19.y, t20), lerp(t17.x, t19.x, t20));
	float t22 = 1.57999992 * (0.600000024 * t21.x + 0.200000003);
	float t23 = t21.x - min(t21.y, t21.z);
	float t24 = 0.400000006 * (t23 / (t21.x + 0.000000000100000001)) - 0.429999977;
	float t25 = (t21.z - t21.y) / (6 * t23 + 0.000000000100000001) + lerp(0.666666687 - t18, t18 - 1, t20);
	float2 t26 = _uCB7_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t27 = lerp(t11, t10.z, t26.x);
	float t28 = t26.y + _uCB7_6.w;
	float3 t29 = (float3)sign(t5);
	float2 t30 = float2(0.666000009 * t4.x * -t29.z, 0.666000009 * t4.y);
	float3 t31 = 0.666000009 * float3(t4.z * t29.x, t4.y, t4.x * t29.y);
	float4 t32 = _t7.Sample(_s6, float3(t30, t13));
	float4 t33 = _t7.Sample(_s6, float3(t31.xy, t13));
	float4 t34 = _t7.Sample(_s6, float3(t31.z, t9, t13));
	float4 t35 = t33 * t8.x + t8.y * t34 + t32 * t8.z;
	float t36 = lerp(lerp(lerp(t35.x, t35.y, t28 > 0 ? 1.0 : 0), t35.z, t28 > 1 ? 1.0 : 0), t35.w, t28 > 2 ? 1.0 : 0);
	float t37 = lerp(t36, 0, t26.x);
	float t38 = lerp(lerp(lerp(t35.x, t35.y, t16 > 0 ? 1.0 : 0), t35.z, t16 > 1 ? 1.0 : 0), t35.w, t16 > 2 ? 1.0 : 0);
	float t39 = (saturate(t11 * (1 - _uCB7_5.w) + (1 - _uCB7_5.z) * t12 + lerp(_uCB7_7.z * (-2 * t38 + 1) + t38, _uCB7_6.x * (-2 * t36 + 1) + t36, t11)) * lerp((_uCB7_5.y > 1 ? 1.0 : 0) * (-(_uCB7_5.y > 0 ? 1.0 : 0) * t11 + t12) + t11 * (_uCB7_5.y > 0 ? 1.0 : 0), 1, _uCB7_5.y > 2 ? 1.0 : 0) + lerp((_uCB7_6.z > 1 ? 1.0 : 0) * (1 - t10.z - (_uCB7_6.z > 0 ? 1.0 : 0) * t10.z) + t10.z * (_uCB7_6.z > 0 ? 1.0 : 0), 1, _uCB7_6.z > 2 ? 1.0 : 0)) * (t10.y + _uCB0_13.y);
	float t40 = lerp(t38, 0, t26.x);
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t41 = t0 * t1;
	float3 t2 = _pad[4].xyz - i.texcoord4;
	float3 t42 = normalize(t2);
	float2 t3 = 2 * float2($Globals.Sample(_s4, t15).x * $Globals.Sample(_s4, t15).w, $Globals.Sample(_s4, t15).y) - 1;
	float t43 = sqrt(1 - min(dot(t3, t3), 1));
	float3 t44 = lerp(t17, t22 * (t24 * (saturate(abs(6 * frac(0.100000001 * abs(t25) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB7_1.xyz, _uCB7_2.xyz, t40), lerp(_uCB7_3.xyz, _uCB7_0.xyz, t37), t27), t39);
	float t45 = t10.x;
	float t46 = 1 - t10.w;
	clip(UnityPerCamera.Sample(_s5, i.texcoord * _pad[11].xy + _pad[11].zw).w - _uCB0_15.y);
	float3 t47 = _pad[2].xyz * i.texcoord4.x + i.texcoord4.y * _pad[3].xyz + _pad[4].xyz * i.texcoord4.z + _pad[5].xyz;
	float t48 = saturate(lerp(t2.x * _uCB5_9.z + t2.y * _uCB5_10.z + t2.z * _uCB5_11.z, length(i.texcoord4 - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t49;
	if (_uCB6_0.x == 1) {
		float3 t50 = ((_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord4.z + _uCB6_4.xyz : i.texcoord4) - _uCB6_6.xyz) * _uCB6_5.xyz;
		float t51 = max(0.25 * t50.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		t49 = _t5.Sample(_s0, float3(t51, t50.yz));
	} else {
		t49 = 1;
	}
	t49.x = saturate(dot(_pad[46], t49));
	float t52;
	if (t48 < 0.990000010) {
		float3 t53 = i.texcoord4 - _pad[1].xyz;
		float t54 = 1 - (_pad[2].y / (max(max(abs(t53.z), max(abs(t53.y), abs(t53.x))) - _pad[2].z, 0.00000999999975) * _pad[2].w) - _pad[2].x);
		float t55 = _t6.SampleCmpLevelZero(_s1, t53 + 0.0078125, t54).x;
		float t56 = _t6.SampleCmpLevelZero(_s1, t53 + float3(-0.0078125, -0.0078125, 0.0078125), t54).x;
		float t57 = _t6.SampleCmpLevelZero(_s1, t53 + float3(-0.0078125, 0.0078125, -0.0078125), t54).x;
		float t58 = _t6.SampleCmpLevelZero(_s1, t53 + float3(0.0078125, -0.0078125, -0.0078125), t54).x;
		t52 = lerp(_uCB3_24.x, 1, 0.25 * t55 + 0.25 * t56 + 0.25 * t57 + 0.25 * t58);
	} else {
		t52 = 1;
	}
	float t59 = dot(i.texcoord1.xy, t3) + i.texcoord1.z * t43;
	float t60 = dot(i.texcoord2.xy, t3) + i.texcoord2.z * t43;
	float t61 = dot(i.texcoord3.xy, t3) + i.texcoord3.z * t43;
	float3 t62 = normalize(float3(t59, t60, t61));
	float t63 = dot(t62, t42);
	float t64 = 1 - abs(t63);
	float t65 = t64 * t64;
	float t66 = saturate(dot(t62, t41));
	float t67 = 1 - t66;
	float t68 = t67 * t67;
	float t69 = max(t46 * t46, 0.00200000009);
	float3 t70 = t45 * (t44 - 0.0399999991) + 0.0399999991;
	float3 t71 = t0 * t1 + t42;
	float3 t72 = t71 * rsqrt(max(dot(t71, t71), 0.00100000005));
	float t73 = saturate(dot(t62, t72));
	float t74 = (t73 * (t69 * t69) - t73) * t73 + 1;
	float t75 = (dot(t70, t70) != 0 ? 1.0 : 0) * max(t66 * (3.14159274 * (0.318309873 * (t69 * t69) / (t74 * t74 + 0.000000100000001) * (0.5 / (t66 * lerp(t69, 1, abs(t63)) + abs(t63) * lerp(t69, 1, t66) + 0.00000999999975)))), 0);
	float t76 = saturate(dot(t41, t72));
	float t77 = t76 * (2 * t76) * t46 - 0.5;
	float t78 = t66 * ((t77 * (t64 * (t65 * t65)) + 1) * (t77 * (t67 * (t68 * t68)) + 1));
	float t79 = 1 - t76;
	float t80 = t79 * t79;
	float t81 = t79 * (t80 * t80);
	float t82 = _t3.Sample(_s3, dot(t47, t47)).x;
	float t83 = lerp(t52, t49.x, t48) * (t82 * _t4.Sample(_s2, t47).w);
	float3 t84 = t83 * _pad[6].xyz;
	return float4((-0.959999979 * t45 + 0.959999979) * t44 * (t78 * t84) + t84 * t75 * lerp(t70, 1, t81), 1);
}
