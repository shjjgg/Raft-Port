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
Texture2D<float> _t4;
Texture3D<float> _t5;
Texture2D<float> _t6;
Texture2DArray<float> _t7;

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
	float4 t47 = _pad[2] * i.texcoord4.x + i.texcoord4.y * _pad[3] + _pad[4] * i.texcoord4.z + _pad[5];
	float t48 = saturate(lerp(t2.x * _uCB5_9.z + t2.y * _uCB5_10.z + t2.z * _uCB5_11.z, length(i.texcoord4 - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t49;
	if (_uCB6_0.x == 1) {
		float3 t50 = ((_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord4.z + _uCB6_4.xyz : i.texcoord4) - _uCB6_6.xyz) * _uCB6_5.xyz;
		float t51 = max(0.25 * t50.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		t49 = _t5.Sample(_s0, float3(t51, t50.yz));
	} else {
		t49 = 1;
	}
	float4 t52 = _uCB3_8 * i.texcoord4.x + i.texcoord4.y * _uCB3_9 + _uCB3_10 * i.texcoord4.z + _uCB3_11;
	float t53 = dot(i.texcoord1.xy, t3) + i.texcoord1.z * t43;
	float t54 = dot(i.texcoord2.xy, t3) + i.texcoord2.z * t43;
	float t55 = dot(i.texcoord3.xy, t3) + i.texcoord3.z * t43;
	float3 t56 = normalize(float3(t53, t54, t55));
	float t57 = dot(t56, t42);
	float t58 = 1 - abs(t57);
	float t59 = t58 * t58;
	float t60 = saturate(dot(t56, t41));
	float t61 = 1 - t60;
	float t62 = t61 * t61;
	float t63 = max(t46 * t46, 0.00200000009);
	float3 t64 = t45 * (t44 - 0.0399999991) + 0.0399999991;
	float3 t65 = t0 * t1 + t42;
	float3 t66 = t65 * rsqrt(max(dot(t65, t65), 0.00100000005));
	float t67 = saturate(dot(t56, t66));
	float t68 = (t67 * (t63 * t63) - t67) * t67 + 1;
	float t69 = (dot(t64, t64) != 0 ? 1.0 : 0) * max(t60 * (3.14159274 * (0.318309873 * (t63 * t63) / (t68 * t68 + 0.000000100000001) * (0.5 / (t60 * lerp(t63, 1, abs(t57)) + abs(t57) * lerp(t63, 1, t60) + 0.00000999999975)))), 0);
	float t70 = saturate(dot(t41, t66));
	float t71 = t70 * (2 * t70) * t46 - 0.5;
	float t72 = t60 * ((t71 * (t58 * (t59 * t59)) + 1) * (t71 * (t61 * (t62 * t62)) + 1));
	float t73 = 1 - t70;
	float t74 = t73 * t73;
	float t75 = t73 * (t74 * t74);
	float t76 = _t3.Sample(_s2, t47.xy / t47.w + 0.5).w;
	float t77 = _t4.Sample(_s3, dot(t47.xyz, t47.xyz)).x;
	float t78 = _t6.SampleCmpLevelZero(_s1, t52.xy / t52.w, t52.z / t52.w).x;
	float t79 = lerp(lerp(_uCB3_24.x, 1, t78), saturate(dot(_pad[46], t49)), t48) * ((t47.z > 0 ? 1.0 : 0) * t76 * t77);
	float3 t80 = t79 * _pad[6].xyz;
	return float4((-0.959999979 * t45 + 0.959999979) * t44 * (t72 * t80) + t80 * t69 * lerp(t64, 1, t75), 1);
}
