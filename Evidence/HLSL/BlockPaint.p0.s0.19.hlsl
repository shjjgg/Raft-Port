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
TextureCube<float> _t5;
TextureCube<float> _t6;
Texture3D<float> _t7;
Texture2DArray<float> _t8;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

float4 main(PS_IN i) : SV_Target
{
	float3 t5 = _pad[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad[5].xyz + _pad[6].xyz * i.texcoord3.w + _uCB4_7.xyz;
	float3 t6 = _pad[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad[5].xyz + _pad[6].xyz * i.texcoord3.z;
	float3 t7 = pow(abs(t6), _pad[9].x);
	float t8 = t7.y + t7.x + t7.z + 0.00000999999975;
	float3 t9 = t7 / t8;
	float t10 = 0.666000009 * t5.z;
	float2 t12 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float t13 = _uCB8_7.x + (_uCB8_7.x > 3 ? -4.0 : 0);
	float2 t14 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t15 = $Globals.Sample(_s3, t14).xyw;
	float2 t16 = 2 * float2(t15.x * t15.z, t15.y) - 1;
	float t17 = sqrt(1 - min(dot(t16, t16), 1));
	float4 t18 = UnityLighting.Sample(_s6, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t19 = saturate(t18.z);
	float t20 = 1 - t19;
	float t21 = t19 * ((_uCB8_7.x > 3 ? -1.0 : 0.0) + (_uCB8_6.w > 3 ? 1.0 : 0)) + (_uCB8_7.x > 3 ? 1.0 : 0);
	float2 t22 = _uCB8_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t23 = lerp(t19, t18.z, t22.x);
	float t24 = t22.y + _uCB8_6.w;
	float3 t25 = UnityPerCamera.Sample(_s4, t12).xyz;
	float t26 = step(t25.z, t25.y);
	float2 t27 = lerp(t25.zy, t25.yz, t26);
	float t28 = step(t27.x, t25.x);
	float3 t29 = float3(lerp(t27.x, t25.x, t28), lerp(t27.y, t27.y, t28), lerp(t25.x, t27.x, t28));
	float t30 = 1.57999992 * (0.600000024 * t29.x + 0.200000003);
	float t31 = t29.x - min(t29.y, t29.z);
	float t32 = 0.400000006 * (t31 / (t29.x + 0.000000000100000001)) - 0.429999977;
	float t33 = (t29.z - t29.y) / (6 * t31 + 0.000000000100000001) + lerp(0.666666687 - t26, t26 - 1, t28);
	float3 t34 = _t3.Sample(_s7, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	float3 t35 = (float3)sign(t6);
	float2 t36 = float2(0.666000009 * t5.x * -t35.z, 0.666000009 * t5.y);
	float3 t37 = 0.666000009 * float3(t5.z * t35.x, t5.y, t5.x * t35.y);
	float4 t38 = _t8.Sample(_s5, float3(t36, t21));
	float4 t39 = _t8.Sample(_s5, float3(t37.xy, t21));
	float4 t40 = _t8.Sample(_s5, float3(t37.z, t10, t21));
	float4 t41 = t39 * t9.x + t9.y * t40 + t38 * t9.z;
	float t42 = lerp(lerp(lerp(t41.x, t41.y, t24 > 0 ? 1.0 : 0), t41.z, t24 > 1 ? 1.0 : 0), t41.w, t24 > 2 ? 1.0 : 0);
	float t43 = lerp(t42, 0, t22.x);
	float t44 = lerp(lerp(lerp(t41.x, t41.y, t13 > 0 ? 1.0 : 0), t41.z, t13 > 1 ? 1.0 : 0), t41.w, t13 > 2 ? 1.0 : 0);
	float t45 = (saturate(t19 * (1 - _uCB8_5.w) + (1 - _uCB8_5.z) * t20 + lerp(_uCB8_7.z * (-2 * t44 + 1) + t44, _uCB8_6.x * (-2 * t42 + 1) + t42, t19)) * lerp((_uCB8_5.y > 1 ? 1.0 : 0) * (-(_uCB8_5.y > 0 ? 1.0 : 0) * t19 + t20) + t19 * (_uCB8_5.y > 0 ? 1.0 : 0), 1, _uCB8_5.y > 2 ? 1.0 : 0) + lerp((_uCB8_6.z > 1 ? 1.0 : 0) * (1 - t18.z - (_uCB8_6.z > 0 ? 1.0 : 0) * t18.z) + t18.z * (_uCB8_6.z > 0 ? 1.0 : 0), 1, _uCB8_6.z > 2 ? 1.0 : 0)) * (t18.y + _pad[9].y);
	float t46 = lerp(t44, 0, t22.x);
	float3 t1 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float3 t47 = lerp(t25, t30 * (t32 * (saturate(abs(6 * frac(0.100000001 * abs(t33) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB8_1.xyz, _uCB8_2.xyz, t46), lerp(_uCB8_3.xyz, _uCB8_0.xyz, t43), t23), t45);
	float3 t3 = float3(i.texcoord1.x * t16.x + i.texcoord1.y * t16.y + i.texcoord1.z * t17, i.texcoord2.x * t16.x + i.texcoord2.y * t16.y + i.texcoord2.z * t17, i.texcoord3.x * t16.x + i.texcoord3.y * t16.y + i.texcoord3.z * t17);
	float t48 = t18.x;
	float t0 = t18.w;
	float t49 = 1 - t0;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t11 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t50 = t34 * _pad[11].x * _uCB8_5.x + _uCB8_4.xyz + saturate(float3(t11 * _uCB8_7.w, 0.353591293 * (t11 * _uCB8_7.w), 0));
	clip(UnityPerCamera.Sample(_s4, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	float t51 = saturate(lerp(t1.x * _uCB5_9.z + t1.y * _uCB5_10.z + t1.z * _uCB5_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t52;
	if (_uCB7_0.x == 1) {
		float3 t53 = (_uCB7_0.y == 1 ? _uCB7_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB7_2.xyz + _uCB7_3.xyz * i.texcoord3.w + _uCB7_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB7_6.xyz;
		float t54 = max(0.25 * t53.x * _uCB7_5.x + 0.75, 0.5 * _uCB7_0.z + 0.75);
		float2 t55 = t53.yz * _uCB7_5.yz;
		t52 = _t7.Sample(_s1, float3(t54, t55));
	} else {
		t52 = 1;
	}
	float t57 = _t4.Sample(_s2, i.texcoord6.xy / i.texcoord6.w).x;
	float t58 = lerp(t57, saturate(dot(_pad[46], t52)), t51);
	float3 t56 = normalize(t3);
	float3 t59 = reflect(-t4, t56);
	float3 t60 = t58 * _pad[2].xyz;
	float3 t61;
	if (_uCB7_0.x == 1) {
		float3 t62 = (_uCB7_0.y == 1 ? _uCB7_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB7_2.xyz + _uCB7_3.xyz * i.texcoord3.w + _uCB7_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB7_6.xyz;
		float t63 = clamp(0.25 * t62.x * _uCB7_5.x, 0.5 * _uCB7_0.z, -0.5 * _uCB7_0.z + 0.25);
		float2 t64 = t63 + float2(0.25, 0.5);
		float2 t65 = t62.yz * _uCB7_5.yz;
		float4 t66 = _t7.Sample(_s1, float3(t64.x, t65));
		float4 t67 = _t7.Sample(_s1, float3(t64.y, t65));
		float4 t68 = _t7.Sample(_s1, float3(t63, t65));
		t61 = float3(dot(t68, float4(t56, 1)), dot(t66, float4(t56, 1)), dot(t67, float4(t56, 1)));
	} else {
		t61 = float3(dot(_pad[39], float4(t56, 1)), dot(_pad[40], float4(t56, 1)), dot(_pad[41], float4(t56, 1)));
	}
	float3 t69 = max(t61 + i.texcoord4, 0);
	float3 t70;
	if (_uCB6_2.w > 0) {
		float3 t71 = normalize(t59);
		float t72 = min(t71.z > 0 ? (_uCB6_0.z - i.texcoord3.w) / t71.z : (_uCB6_1.z - i.texcoord3.w) / t71.z, min(t71.y > 0 ? (_uCB6_0.y - i.texcoord2.w) / t71.y : (_uCB6_1.y - i.texcoord2.w) / t71.y, t71.x > 0 ? (_uCB6_0.x - i.texcoord1.w) / t71.x : (_uCB6_1.x - i.texcoord1.w) / t71.x));
		t70 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB6_2.xyz + t71 * t72;
	} else {
		t70 = t59;
	}
	float t73 = 6 * ((-0.699999988 * t49 + 1.70000005) * t49);
	float4 t75 = _t5.SampleLevel(_s0, t70, t73);
	float3 t76 = t75.xyz;
	float t74 = pow(_uCB6_3.w * (t75.w - 1) + 1, _uCB6_3.y) * _uCB6_3.x;
	float3 t77 = t74 * t75.xyz;
	if (_uCB6_1.w < 0.999989986) {
		if (_uCB6_6.w > 0) {
			float3 t78 = normalize(t59);
			float t79 = min(t78.z > 0 ? (_uCB6_4.z - i.texcoord3.w) / t78.z : (_uCB6_5.z - i.texcoord3.w) / t78.z, min(t78.y > 0 ? (_uCB6_4.y - i.texcoord2.w) / t78.y : (_uCB6_5.y - i.texcoord2.w) / t78.y, t78.x > 0 ? (_uCB6_4.x - i.texcoord1.w) / t78.x : (_uCB6_5.x - i.texcoord1.w) / t78.x));
			t59 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB6_6.xyz + t78 * t79;
		}
		float4 t80 = _t6.SampleLevel(_s0, t59, t73);
		float t81 = pow(_uCB6_7.w * (t80.w - 1) + 1, _uCB6_7.y) * _uCB6_7.x;
		t77 = lerp(t80.xyz * t81, t74 * t76, _uCB6_1.w);
	}
	float t82 = dot(t56, t4);
	float t83 = 1 - abs(t82);
	float t84 = t83 * t83;
	float t85 = t83 * (t84 * t84);
	float t86 = saturate(dot(_WorldSpaceLightPos0.xyz, t56));
	float t87 = 1 - t86;
	float t88 = t87 * t87;
	float t89 = max(t49 * t49, 0.00200000009);
	float t90 = 1 / (t89 * t89 + 1);
	float3 t91 = t48 * (t47 - 0.0399999991) + 0.0399999991;
	float3 t92 = t1 * t2 + _WorldSpaceLightPos0.xyz;
	float3 t93 = t92 * rsqrt(max(dot(t92, t92), 0.00100000005));
	float t94 = saturate(dot(t56, t93));
	float t95 = (t94 * (t89 * t89) - t94) * t94 + 1;
	float t96 = max(t86 * (3.14159274 * (0.5 / (t86 * lerp(t89, 1, abs(t82)) + abs(t82) * lerp(t89, 1, t86) + 0.00000999999975) * (0.318309873 * (t89 * t89) / (t95 * t95 + 0.000000100000001)))), 0) * (dot(t91, t91) != 0 ? 1.0 : 0);
	float t97 = saturate(dot(_WorldSpaceLightPos0.xyz, t93));
	float t98 = t97 * (2 * t97) * t49 - 0.5;
	float t99 = t86 * ((t98 * t85 + 1) * (t98 * (t87 * (t88 * t88)) + 1));
	float t100 = 1 - t97;
	float t101 = t100 * t100;
	float t102 = t100 * (t101 * t101);
	float t103 = -0.959999979 * t48 + 0.959999979;
	float t104 = saturate(1 - t103 + t0);
	return float4(t103 * t47 * (t60 * t99 + t69) + t60 * t96 * lerp(t91, 1, t102) + t77 * t90 * lerp(t91, t104, t85) + t50, 1);
}
