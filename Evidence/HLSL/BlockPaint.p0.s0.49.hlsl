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
SamplerState _s7;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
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
	float3 t4 = _pad_cb4[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb4[5].xyz + _pad_cb4[6].xyz * i.texcoord4.z + _uCB4_7.xyz;
	float3 t5 = _pad_cb4[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb4[5].xyz + _pad_cb4[6].xyz * i.texcoord3.z;
	float3 t6 = pow(abs(t5), _uCB0_13.x);
	float t7 = t6.y + t6.x + t6.z + 0.00000999999975;
	float3 t8 = t6 / t7;
	float t9 = 0.666000009 * t4.z;
	float2 t10 = i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw;
	float2 t11 = i.texcoord * _pad_cb0[12].xy + _pad_cb0[12].zw;
	float2 t12 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
	float3 t13 = _t1.Sample(_s5, t10).xyz;
	float t14 = step(t13.z, t13.y);
	float2 t15 = lerp(t13.zy, t13.yz, t14);
	float t16 = step(t15.x, t13.x);
	float3 t17 = float3(lerp(t15.x, t13.x, t16), lerp(t15.y, t15.y, t16), lerp(t13.x, t15.x, t16));
	float t18 = 1.57999992 * (0.600000024 * t17.x + 0.200000003);
	float t19 = t17.x - min(t17.y, t17.z);
	float t20 = 0.400000006 * (t19 / (t17.x + 0.000000000100000001)) - 0.429999977;
	float t21 = (t17.z - t17.y) / (6 * t19 + 0.000000000100000001) + lerp(0.666666687 - t14, t14 - 1, t16);
	float t22 = _uCB7_7.x + (_uCB7_7.x > 3 ? -4.0 : 0);
	float2 t23 = _uCB7_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t24 = t23.y + _uCB7_6.w;
	float4 t25 = _t2.Sample(_s7, t11);
	float t26 = saturate(t25.z);
	float t27 = 1 - t26;
	float t28 = lerp(t26, t25.z, t23.x);
	float t29 = t26 * ((_uCB7_7.x > 3 ? -1.0 : 0.0) + (_uCB7_6.w > 3 ? 1.0 : 0)) + (_uCB7_7.x > 3 ? 1.0 : 0);
	float3 t30 = (float3)sign(t5);
	float2 t31 = float2(0.666000009 * t4.x * -t30.z, 0.666000009 * t4.y);
	float3 t32 = 0.666000009 * float3(t4.z * t30.x, t4.y, t4.x * t30.y);
	float4 t33 = _t7.Sample(_s6, float3(t31, t29));
	float4 t34 = _t7.Sample(_s6, float3(t32.xy, t29));
	float4 t35 = _t7.Sample(_s6, float3(t32.z, t9, t29));
	float4 t36 = t34 * t8.x + t8.y * t35 + t33 * t8.z;
	float t37 = lerp(lerp(lerp(t36.x, t36.y, t24 > 0 ? 1.0 : 0), t36.z, t24 > 1 ? 1.0 : 0), t36.w, t24 > 2 ? 1.0 : 0);
	float t38 = lerp(t37, 0, t23.x);
	float t39 = lerp(lerp(lerp(t36.x, t36.y, t22 > 0 ? 1.0 : 0), t36.z, t22 > 1 ? 1.0 : 0), t36.w, t22 > 2 ? 1.0 : 0);
	float t40 = (saturate(t26 * (1 - _uCB7_5.w) + (1 - _uCB7_5.z) * t27 + lerp(_uCB7_7.z * (-2 * t39 + 1) + t39, _uCB7_6.x * (-2 * t37 + 1) + t37, t26)) * lerp((_uCB7_5.y > 1 ? 1.0 : 0) * (-(_uCB7_5.y > 0 ? 1.0 : 0) * t26 + t27) + t26 * (_uCB7_5.y > 0 ? 1.0 : 0), 1, _uCB7_5.y > 2 ? 1.0 : 0) + lerp((_uCB7_6.z > 1 ? 1.0 : 0) * (1 - t25.z - (_uCB7_6.z > 0 ? 1.0 : 0) * t25.z) + t25.z * (_uCB7_6.z > 0 ? 1.0 : 0), 1, _uCB7_6.z > 2 ? 1.0 : 0)) * (t25.y + _uCB0_13.y);
	float t41 = lerp(t39, 0, t23.x);
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t42 = t0 * t1;
	float3 t2 = _pad_cb1[4].xyz - i.texcoord4;
	float3 t43 = normalize(t2);
	float2 t3 = 2 * float2(_t0.Sample(_s4, t12).x * _t0.Sample(_s4, t12).w, _t0.Sample(_s4, t12).y) - 1;
	float t44 = sqrt(1 - min(dot(t3, t3), 1));
	float3 t45 = lerp(t13, t18 * (t20 * (saturate(abs(6 * frac(0.100000001 * abs(t21) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB7_1.xyz, _uCB7_2.xyz, t41), lerp(_uCB7_3.xyz, _uCB7_0.xyz, t38), t28), t40);
	float t46 = t25.x;
	float t47 = 1 - t25.w;
	clip(_t1.Sample(_s5, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).w - _uCB0_15.y);
	float3 t48 = _pad_cb0[2].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[3].xyz + _pad_cb0[4].xyz * i.texcoord4.z + _pad_cb0[5].xyz;
	float t49 = saturate(lerp(t2.x * _uCB5_9.z + t2.y * _uCB5_10.z + t2.z * _uCB5_11.z, length(i.texcoord4 - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t50;
	if (_uCB6_0.x == 1) {
		float3 t51 = ((_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord4.z + _uCB6_4.xyz : i.texcoord4) - _uCB6_6.xyz) * _uCB6_5.xyz;
		float t52 = max(0.25 * t51.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		t50 = _t5.Sample(_s0, float3(t52, t51.yz));
	} else {
		t50 = 1;
	}
	t50.x = saturate(dot(_pad_cb2[46], t50));
	float t53;
	if (t49 < 0.990000010) {
		float3 t54 = i.texcoord4 - _pad_cb2[1].xyz;
		float t55 = 1 - (_pad_cb2[2].y / (max(max(abs(t54.z), max(abs(t54.y), abs(t54.x))) - _pad_cb2[2].z, 0.00000999999975) * _pad_cb2[2].w) - _pad_cb2[2].x);
		float t56 = _t6.SampleCmpLevelZero(_s1, t54 + 0.0078125, t55).x;
		float t57 = _t6.SampleCmpLevelZero(_s1, t54 + float3(-0.0078125, -0.0078125, 0.0078125), t55).x;
		float t58 = _t6.SampleCmpLevelZero(_s1, t54 + float3(-0.0078125, 0.0078125, -0.0078125), t55).x;
		float t59 = _t6.SampleCmpLevelZero(_s1, t54 + float3(0.0078125, -0.0078125, -0.0078125), t55).x;
		t53 = lerp(_uCB3_24.x, 1, 0.25 * t56 + 0.25 * t57 + 0.25 * t58 + 0.25 * t59);
	} else {
		t53 = 1;
	}
	float t60 = dot(i.texcoord1.xy, t3) + i.texcoord1.z * t44;
	float t61 = dot(i.texcoord2.xy, t3) + i.texcoord2.z * t44;
	float t62 = dot(i.texcoord3.xy, t3) + i.texcoord3.z * t44;
	float3 t63 = normalize(float3(t60, t61, t62));
	float t64 = dot(t63, t43);
	float t65 = 1 - abs(t64);
	float t66 = t65 * t65;
	float t67 = saturate(dot(t63, t42));
	float t68 = 1 - t67;
	float t69 = t68 * t68;
	float t70 = max(t47 * t47, 0.00200000009);
	float3 t71 = t46 * (t45 - 0.0399999991) + 0.0399999991;
	float3 t72 = t0 * t1 + t43;
	float3 t73 = t72 * rsqrt(max(dot(t72, t72), 0.00100000005));
	float t74 = saturate(dot(t63, t73));
	float t75 = (t74 * (t70 * t70) - t74) * t74 + 1;
	float t76 = (dot(t71, t71) != 0 ? 1.0 : 0) * max(t67 * (3.14159274 * (0.318309873 * (t70 * t70) / (t75 * t75 + 0.000000100000001) * (0.5 / (t67 * lerp(t70, 1, abs(t64)) + abs(t64) * lerp(t70, 1, t67) + 0.00000999999975)))), 0);
	float t77 = saturate(dot(t42, t73));
	float t78 = t77 * (2 * t77) * t47 - 0.5;
	float t79 = t67 * ((t78 * (t65 * (t66 * t66)) + 1) * (t78 * (t68 * (t69 * t69)) + 1));
	float t80 = 1 - t77;
	float t81 = t80 * t80;
	float t82 = t80 * (t81 * t81);
	float t83 = _t3.Sample(_s3, dot(t48, t48)).x;
	float t84 = lerp(t53, t50.x, t49) * (t83 * _t4.Sample(_s2, t48).w);
	float3 t85 = t84 * _pad_cb0[6].xyz;
	return float4((-0.959999979 * t46 + 0.959999979) * t45 * (t79 * t85) + t85 * t76 * lerp(t71, 1, t82), 1);
}
