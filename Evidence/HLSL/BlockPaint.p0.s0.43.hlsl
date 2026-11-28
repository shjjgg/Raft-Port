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
	float3 t6 = pow(abs(t5), _uCB0_18.x);
	float t7 = t6.y + t6.x + t6.z + 0.00000999999975;
	float3 t8 = t6 / t7;
	float t9 = 0.666000009 * t4.z;
	float4 t10 = UnityLighting.Sample(_s7, i.texcoord * _uCB0_17.xy + _uCB0_17.zw);
	float t11 = saturate(t10.z);
	float t12 = 1 - t11;
	float t13 = t11 * ((_uCB7_7.x > 3 ? -1.0 : 0.0) + (_uCB7_6.w > 3 ? 1.0 : 0)) + (_uCB7_7.x > 3 ? 1.0 : 0);
	float2 t14 = i.texcoord * _uCB0_16.xy + _uCB0_16.zw;
	float2 t15 = i.texcoord * _uCB0_15.xy + _uCB0_15.zw;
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
	float t39 = (saturate(t11 * (1 - _uCB7_5.w) + (1 - _uCB7_5.z) * t12 + lerp(_uCB7_7.z * (-2 * t38 + 1) + t38, _uCB7_6.x * (-2 * t36 + 1) + t36, t11)) * lerp((_uCB7_5.y > 1 ? 1.0 : 0) * (-(_uCB7_5.y > 0 ? 1.0 : 0) * t11 + t12) + t11 * (_uCB7_5.y > 0 ? 1.0 : 0), 1, _uCB7_5.y > 2 ? 1.0 : 0) + lerp((_uCB7_6.z > 1 ? 1.0 : 0) * (1 - t10.z - (_uCB7_6.z > 0 ? 1.0 : 0) * t10.z) + t10.z * (_uCB7_6.z > 0 ? 1.0 : 0), 1, _uCB7_6.z > 2 ? 1.0 : 0)) * (t10.y + _uCB0_18.y);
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
	clip(UnityPerCamera.Sample(_s5, i.texcoord * _uCB0_16.xy + _uCB0_16.zw).w - _uCB0_20.y);
	float4 t47 = _pad[7] * i.texcoord4.x + i.texcoord4.y * _pad[8] + _pad[9] * i.texcoord4.z + _pad[10];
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
		float4 t53 = _uCB3_8 * i.texcoord4.x + i.texcoord4.y * _uCB3_9 + _uCB3_10 * i.texcoord4.z + _uCB3_11;
		float3 t54 = t53.xyz / t53.w;
		float2 t55 = floor(t54.xy * _pad[6].zw + 0.5);
		float2 t56 = t54.xy * _pad[6].zw - t55;
		float2 t57 = max(t56, 0);
		float2 t58 = min(t56, 0);
		float2 t59 = t56 + 0.5;
		float2 t60 = t59 * t59;
		float t61 = 0.444440007 * (0.5 * t60.y - t56.y);
		float2 t62 = t55 * _pad[6].xy;
		float2 t63 = 1 - t56;
		float4 t64 = float4(0.222220004, 0.444440007, 0.222220004, 0.444440007) * float4(t60.y, t56.y + 1 - t57.y * t57.y, t60.x, -t58.y * t58.y + t63.y);
		float2 t65 = float2(t61, t64.y) + t64.wx;
		float2 t66 = (t64.wx / t65 + float2(-1.5, 0.5)) * _pad[6].y;
		float3 t67 = 0.444440007 * float3(0.5 * t60.x - t56.x, -t58.x * t58.x + t63.x, t56.x + 1 - t57.x * t57.x);
		float2 t68 = float2(t67.y, t64.z) + t67.xz;
		float2 t69 = (float2(t67.y, t64.z) / t68 + float2(-1.5, 0.5)) * _pad[6].x;
		float t70 = _t6.SampleCmpLevelZero(_s1, t62 + float2(t69.x, t66.x), t54.z).x;
		float t71 = _t6.SampleCmpLevelZero(_s1, t62 + float2(t69.x, t66.y), t54.z).x;
		float t72 = _t6.SampleCmpLevelZero(_s1, t62 + float2(t69.y, t66.x), t54.z).x;
		float t73 = _t6.SampleCmpLevelZero(_s1, t62 + float2(t69.y, t66.y), t54.z).x;
		t52 = lerp(_uCB3_24.x, 1, (t67.y + t67.x) * (t64.w + t61) * t70 + t72 * ((t64.z + t67.z) * t65.x) + t68.x * (t64.x + t64.y) * t71 + t68.y * t65.y * t73);
	} else {
		t52 = 1;
	}
	float t74 = dot(i.texcoord1.xy, t3) + i.texcoord1.z * t43;
	float t75 = dot(i.texcoord2.xy, t3) + i.texcoord2.z * t43;
	float t76 = dot(i.texcoord3.xy, t3) + i.texcoord3.z * t43;
	float3 t77 = normalize(float3(t74, t75, t76));
	float t78 = dot(t77, t42);
	float t79 = 1 - abs(t78);
	float t80 = t79 * t79;
	float t81 = saturate(dot(t77, t41));
	float t82 = 1 - t81;
	float t83 = t82 * t82;
	float t84 = max(t46 * t46, 0.00200000009);
	float3 t85 = t45 * (t44 - 0.0399999991) + 0.0399999991;
	float3 t86 = t0 * t1 + t42;
	float3 t87 = t86 * rsqrt(max(dot(t86, t86), 0.00100000005));
	float t88 = saturate(dot(t77, t87));
	float t89 = (t88 * (t84 * t84) - t88) * t88 + 1;
	float t90 = (dot(t85, t85) != 0 ? 1.0 : 0) * max(t81 * (3.14159274 * (0.318309873 * (t84 * t84) / (t89 * t89 + 0.000000100000001) * (0.5 / (t81 * lerp(t84, 1, abs(t78)) + abs(t78) * lerp(t84, 1, t81) + 0.00000999999975)))), 0);
	float t91 = saturate(dot(t41, t87));
	float t92 = t91 * t91;
	float t93 = dot((float2)t92, (float2)t46) - 0.5;
	float t94 = t81 * ((t93 * (t79 * (t80 * t80)) + 1) * (t93 * (t82 * (t83 * t83)) + 1));
	float t95 = 1 - t91;
	float t96 = t95 * t95;
	float t97 = t95 * (t96 * t96);
	float t98 = _t3.Sample(_s2, t47.xy / t47.w + 0.5).w;
	float t99 = _t4.Sample(_s3, dot(t47.xyz, t47.xyz)).x;
	float t100 = lerp(t52, t49.x, t48) * ((t47.z > 0 ? 1.0 : 0) * t98 * t99);
	float3 t101 = t100 * _pad[11].xyz;
	return float4((-0.959999979 * t45 + 0.959999979) * t44 * (t94 * t101) + t101 * t90 * lerp(t85, 1, t97), 1);
}
