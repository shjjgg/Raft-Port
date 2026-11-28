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
	float4 unity_OcclusionMaskSelector : packoffset(c46);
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
SamplerState _s6;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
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
	float3 t3 = _pad_cb3[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[5].xyz + _pad_cb3[6].xyz * i.texcoord4.z + _pad_cb3[7].xyz;
	float3 t4 = _pad_cb3[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb3[5].xyz + _pad_cb3[6].xyz * i.texcoord3.z;
	float3 t5 = pow(abs(t4), _uCB0_13.x);
	float t6 = t5.y + t5.x + t5.z + 0.00000999999975;
	float3 t7 = t5 / t6;
	float t8 = 0.666000009 * t3.z;
	float2 t9 = i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw;
	float2 t10 = i.texcoord * _pad_cb0[12].xy + _pad_cb0[12].zw;
	float2 t11 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
	float3 t12 = _t1.Sample(_s4, t9).xyz;
	float t13 = step(t12.z, t12.y);
	float2 t14 = lerp(t12.zy, t12.yz, t13);
	float t15 = step(t14.x, t12.x);
	float3 t16 = float3(lerp(t14.x, t12.x, t15), lerp(t14.y, t14.y, t15), lerp(t12.x, t14.x, t15));
	float t17 = 1.57999992 * (0.600000024 * t16.x + 0.200000003);
	float t18 = t16.x - min(t16.y, t16.z);
	float t19 = 0.400000006 * (t18 / (t16.x + 0.000000000100000001)) - 0.429999977;
	float t20 = (t16.z - t16.y) / (6 * t18 + 0.000000000100000001) + lerp(0.666666687 - t13, t13 - 1, t15);
	float t21 = _uCB5_7.x + (_uCB5_7.x > 3 ? -4.0 : 0);
	float2 t22 = _uCB5_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t23 = t22.y + _uCB5_6.w;
	float4 t24 = _t2.Sample(_s6, t10);
	float t25 = saturate(t24.z);
	float t26 = 1 - t25;
	float t27 = lerp(t25, t24.z, t22.x);
	float t28 = t25 * ((_uCB5_7.x > 3 ? -1.0 : 0.0) + (_uCB5_6.w > 3 ? 1.0 : 0)) + (_uCB5_7.x > 3 ? 1.0 : 0);
	float3 t29 = (float3)sign(t4);
	float2 t30 = float2(0.666000009 * t3.x * -t29.z, 0.666000009 * t3.y);
	float3 t31 = 0.666000009 * float3(t3.z * t29.x, t3.y, t3.x * t29.y);
	float4 t32 = _t6.Sample(_s5, float3(t30, t28));
	float4 t33 = _t6.Sample(_s5, float3(t31.xy, t28));
	float4 t34 = _t6.Sample(_s5, float3(t31.z, t8, t28));
	float4 t35 = t33 * t7.x + t7.y * t34 + t32 * t7.z;
	float t36 = lerp(lerp(lerp(t35.x, t35.y, t23 > 0 ? 1.0 : 0), t35.z, t23 > 1 ? 1.0 : 0), t35.w, t23 > 2 ? 1.0 : 0);
	float t37 = lerp(t36, 0, t22.x);
	float t38 = lerp(lerp(lerp(t35.x, t35.y, t21 > 0 ? 1.0 : 0), t35.z, t21 > 1 ? 1.0 : 0), t35.w, t21 > 2 ? 1.0 : 0);
	float t39 = (saturate(t25 * (1 - _uCB5_5.w) + (1 - _uCB5_5.z) * t26 + lerp(_uCB5_7.z * (-2 * t38 + 1) + t38, _uCB5_6.x * (-2 * t36 + 1) + t36, t25)) * lerp((_uCB5_5.y > 1 ? 1.0 : 0) * (-(_uCB5_5.y > 0 ? 1.0 : 0) * t25 + t26) + t25 * (_uCB5_5.y > 0 ? 1.0 : 0), 1, _uCB5_5.y > 2 ? 1.0 : 0) + lerp((_uCB5_6.z > 1 ? 1.0 : 0) * (1 - t24.z - (_uCB5_6.z > 0 ? 1.0 : 0) * t24.z) + t24.z * (_uCB5_6.z > 0 ? 1.0 : 0), 1, _uCB5_6.z > 2 ? 1.0 : 0)) * (t24.y + _uCB0_13.y);
	float t40 = lerp(t38, 0, t22.x);
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t41 = t0 * t1;
	float3 t42 = normalize(_pad_cb1[4].xyz - i.texcoord4);
	float2 t2 = 2 * float2(_t0.Sample(_s3, t11).x * _t0.Sample(_s3, t11).w, _t0.Sample(_s3, t11).y) - 1;
	float t43 = sqrt(1 - min(dot(t2, t2), 1));
	float3 t44 = lerp(t12, t17 * (t19 * (saturate(abs(6 * frac(0.100000001 * abs(t20) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB5_1.xyz, _uCB5_2.xyz, t40), lerp(_uCB5_3.xyz, _uCB5_0.xyz, t37), t27), t39);
	float t45 = t24.x;
	float t46 = 1 - t24.w;
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).w - _uCB0_15.y);
	float4 t47 = _pad_cb0[2] * i.texcoord4.x + i.texcoord4.y * _pad_cb0[3] + _pad_cb0[4] * i.texcoord4.z + _pad_cb0[5];
	float4 t48;
	if (unity_ProbeVolumeParams.x == 1) {
		float3 t49 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord4.z + _pad_cb4[4].xyz : i.texcoord4) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
		float t50 = max(0.25 * t49.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
		t48 = _t5.Sample(_s0, float3(t50, t49.yz));
	} else {
		t48 = 1;
	}
	float t51 = dot(t47.xyz, t47.xyz);
	float t52 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t43;
	float t53 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t43;
	float t54 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t43;
	float3 t55 = normalize(float3(t52, t53, t54));
	float t56 = dot(t55, t42);
	float t57 = 1 - abs(t56);
	float t58 = t57 * t57;
	float t59 = saturate(dot(t55, t41));
	float t60 = 1 - t59;
	float t61 = t60 * t60;
	float t62 = max(t46 * t46, 0.00200000009);
	float3 t63 = t45 * (t44 - 0.0399999991) + 0.0399999991;
	float3 t64 = t0 * t1 + t42;
	float3 t65 = t64 * rsqrt(max(dot(t64, t64), 0.00100000005));
	float t66 = saturate(dot(t55, t65));
	float t67 = (t66 * (t62 * t62) - t66) * t66 + 1;
	float t68 = (dot(t63, t63) != 0 ? 1.0 : 0) * max(t59 * (3.14159274 * (0.318309873 * (t62 * t62) / (t67 * t67 + 0.000000100000001) * (0.5 / (t59 * lerp(t62, 1, abs(t56)) + abs(t56) * lerp(t62, 1, t59) + 0.00000999999975)))), 0);
	float t69 = saturate(dot(t41, t65));
	float t70 = t69 * (2 * t69) * t46 - 0.5;
	float t71 = t59 * ((t70 * (t57 * (t58 * t58)) + 1) * (t70 * (t60 * (t61 * t61)) + 1));
	float t72 = 1 - t69;
	float t73 = t72 * t72;
	float t74 = t72 * (t73 * t73);
	float t75 = _t3.Sample(_s1, t47.xy / t47.w + 0.5).w;
	float t76 = saturate(dot(_pad_cb2[46], t48)) * ((t47.z > 0 ? 1.0 : 0) * t75 * _t4.Sample(_s2, t51).x);
	float3 t77 = t76 * _pad_cb0[6].xyz;
	return float4((-0.959999979 * t45 + 0.959999979) * t44 * (t71 * t77) + t77 * t68 * lerp(t63, 1, t74), 1);
}
