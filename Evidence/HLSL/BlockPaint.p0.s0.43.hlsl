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
	float3 t4 = _pad_cb4[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb4[5].xyz + _pad_cb4[6].xyz * i.texcoord4.z + _uCB4_7.xyz;
	float3 t5 = _pad_cb4[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb4[5].xyz + _pad_cb4[6].xyz * i.texcoord3.z;
	float3 t6 = pow(abs(t5), _uCB0_18.x);
	float t7 = t6.y + t6.x + t6.z + 0.00000999999975;
	float3 t8 = t6 / t7;
	float t9 = 0.666000009 * t4.z;
	float2 t10 = i.texcoord * _uCB0_16.xy + _uCB0_16.zw;
	float2 t11 = i.texcoord * _uCB0_17.xy + _uCB0_17.zw;
	float3 t12 = _t1.Sample(_s5, t10).xyz;
	float t13 = step(t12.z, t12.y);
	float2 t14 = lerp(t12.zy, t12.yz, t13);
	float t15 = step(t14.x, t12.x);
	float3 t16 = float3(lerp(t14.x, t12.x, t15), lerp(t14.y, t14.y, t15), lerp(t12.x, t14.x, t15));
	float t17 = 1.57999992 * (0.600000024 * t16.x + 0.200000003);
	float t18 = t16.x - min(t16.y, t16.z);
	float t19 = 0.400000006 * (t18 / (t16.x + 0.000000000100000001)) - 0.429999977;
	float t20 = (t16.z - t16.y) / (6 * t18 + 0.000000000100000001) + lerp(0.666666687 - t13, t13 - 1, t15);
	float2 t21 = i.texcoord * _uCB0_15.xy + _uCB0_15.zw;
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
	float t40 = (saturate(t26 * (1 - _uCB7_5.w) + (1 - _uCB7_5.z) * t27 + lerp(_uCB7_7.z * (-2 * t39 + 1) + t39, _uCB7_6.x * (-2 * t37 + 1) + t37, t26)) * lerp((_uCB7_5.y > 1 ? 1.0 : 0) * (-(_uCB7_5.y > 0 ? 1.0 : 0) * t26 + t27) + t26 * (_uCB7_5.y > 0 ? 1.0 : 0), 1, _uCB7_5.y > 2 ? 1.0 : 0) + lerp((_uCB7_6.z > 1 ? 1.0 : 0) * (1 - t25.z - (_uCB7_6.z > 0 ? 1.0 : 0) * t25.z) + t25.z * (_uCB7_6.z > 0 ? 1.0 : 0), 1, _uCB7_6.z > 2 ? 1.0 : 0)) * (t25.y + _uCB0_18.y);
	float t41 = lerp(t39, 0, t23.x);
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t42 = t0 * t1;
	float3 t2 = _pad_cb1[4].xyz - i.texcoord4;
	float3 t43 = normalize(t2);
	float2 t3 = 2 * float2(_t0.Sample(_s4, t21).x * _t0.Sample(_s4, t21).w, _t0.Sample(_s4, t21).y) - 1;
	float t44 = sqrt(1 - min(dot(t3, t3), 1));
	float3 t45 = lerp(t12, t17 * (t19 * (saturate(abs(6 * frac(0.100000001 * abs(t20) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB7_1.xyz, _uCB7_2.xyz, t41), lerp(_uCB7_3.xyz, _uCB7_0.xyz, t38), t28), t40);
	float t46 = t25.x;
	float t47 = 1 - t25.w;
	clip(_t1.Sample(_s5, i.texcoord * _uCB0_16.xy + _uCB0_16.zw).w - _uCB0_20.y);
	float4 t48 = _pad_cb0[7] * i.texcoord4.x + i.texcoord4.y * _pad_cb0[8] + _pad_cb0[9] * i.texcoord4.z + _pad_cb0[10];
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
		float4 t54 = _uCB3_8 * i.texcoord4.x + i.texcoord4.y * _uCB3_9 + _uCB3_10 * i.texcoord4.z + _uCB3_11;
		float3 t55 = t54.xyz / t54.w;
		float2 t56 = floor(t55.xy * _pad_cb0[6].zw + 0.5);
		float2 t57 = t55.xy * _pad_cb0[6].zw - t56;
		float2 t58 = max(t57, 0);
		float2 t59 = min(t57, 0);
		float2 t60 = t57 + 0.5;
		float2 t61 = t60 * t60;
		float t62 = 0.444440007 * (0.5 * t61.y - t57.y);
		float2 t63 = t56 * _pad_cb0[6].xy;
		float2 t64 = 1 - t57;
		float4 t65 = float4(0.222220004, 0.444440007, 0.222220004, 0.444440007) * float4(t61.y, t57.y + 1 - t58.y * t58.y, t61.x, -t59.y * t59.y + t64.y);
		float2 t66 = float2(t62, t65.y) + t65.wx;
		float2 t67 = (t65.wx / t66 + float2(-1.5, 0.5)) * _pad_cb0[6].y;
		float3 t68 = 0.444440007 * float3(0.5 * t61.x - t57.x, -t59.x * t59.x + t64.x, t57.x + 1 - t58.x * t58.x);
		float2 t69 = float2(t68.y, t65.z) + t68.xz;
		float2 t70 = (float2(t68.y, t65.z) / t69 + float2(-1.5, 0.5)) * _pad_cb0[6].x;
		float t71 = _t6.SampleCmpLevelZero(_s1, t63 + float2(t70.x, t67.x), t55.z).x;
		float t72 = _t6.SampleCmpLevelZero(_s1, t63 + float2(t70.x, t67.y), t55.z).x;
		float t73 = _t6.SampleCmpLevelZero(_s1, t63 + float2(t70.y, t67.x), t55.z).x;
		float t74 = _t6.SampleCmpLevelZero(_s1, t63 + float2(t70.y, t67.y), t55.z).x;
		t53 = lerp(_uCB3_24.x, 1, (t68.y + t68.x) * (t65.w + t62) * t71 + t73 * ((t65.z + t68.z) * t66.x) + t69.x * (t65.x + t65.y) * t72 + t69.y * t66.y * t74);
	} else {
		t53 = 1;
	}
	float t75 = dot(i.texcoord1.xy, t3) + i.texcoord1.z * t44;
	float t76 = dot(i.texcoord2.xy, t3) + i.texcoord2.z * t44;
	float t77 = dot(i.texcoord3.xy, t3) + i.texcoord3.z * t44;
	float3 t78 = normalize(float3(t75, t76, t77));
	float t79 = dot(t78, t43);
	float t80 = 1 - abs(t79);
	float t81 = t80 * t80;
	float t82 = saturate(dot(t78, t42));
	float t83 = 1 - t82;
	float t84 = t83 * t83;
	float t85 = max(t47 * t47, 0.00200000009);
	float3 t86 = t46 * (t45 - 0.0399999991) + 0.0399999991;
	float3 t87 = t0 * t1 + t43;
	float3 t88 = t87 * rsqrt(max(dot(t87, t87), 0.00100000005));
	float t89 = saturate(dot(t78, t88));
	float t90 = (t89 * (t85 * t85) - t89) * t89 + 1;
	float t91 = (dot(t86, t86) != 0 ? 1.0 : 0) * max(t82 * (3.14159274 * (0.318309873 * (t85 * t85) / (t90 * t90 + 0.000000100000001) * (0.5 / (t82 * lerp(t85, 1, abs(t79)) + abs(t79) * lerp(t85, 1, t82) + 0.00000999999975)))), 0);
	float t92 = saturate(dot(t42, t88));
	float t93 = t92 * t92;
	float t94 = dot((float2)t93, (float2)t47) - 0.5;
	float t95 = t82 * ((t94 * (t80 * (t81 * t81)) + 1) * (t94 * (t83 * (t84 * t84)) + 1));
	float t96 = 1 - t92;
	float t97 = t96 * t96;
	float t98 = t96 * (t97 * t97);
	float t99 = _t3.Sample(_s2, t48.xy / t48.w + 0.5).w;
	float t100 = _t4.Sample(_s3, dot(t48.xyz, t48.xyz)).x;
	float t101 = lerp(t53, t50.x, t49) * ((t48.z > 0 ? 1.0 : 0) * t99 * t100);
	float3 t102 = t101 * _pad_cb0[11].xyz;
	return float4((-0.959999979 * t46 + 0.959999979) * t45 * (t95 * t102) + t102 * t91 * lerp(t86, 1, t98), 1);
}
