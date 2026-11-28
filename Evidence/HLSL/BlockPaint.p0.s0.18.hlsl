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
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

float4 main(PS_IN i) : SV_Target
{
	float3 t5 = _pad_cb4[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[5].xyz + _pad_cb4[6].xyz * i.texcoord3.w + _uCB4_7.xyz;
	float3 t6 = _pad_cb4[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb4[5].xyz + _pad_cb4[6].xyz * i.texcoord3.z;
	float3 t7 = pow(abs(t6), _pad_cb0[9].x);
	float t8 = t7.y + t7.x + t7.z + 0.00000999999975;
	float3 t9 = t7 / t8;
	float t10 = 0.666000009 * t5.z;
	float2 t12 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
	float2 t13 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float2 t14 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t15 = _t0.Sample(_s3, t14).xyw;
	float2 t16 = 2 * float2(t15.x * t15.z, t15.y) - 1;
	float t17 = sqrt(1 - min(dot(t16, t16), 1));
	float t18 = _uCB8_7.x + (_uCB8_7.x > 3 ? -4.0 : 0);
	float2 t19 = _uCB8_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t20 = t19.y + _uCB8_6.w;
	float3 t21 = _t1.Sample(_s4, t12).xyz;
	float t22 = step(t21.z, t21.y);
	float2 t23 = lerp(t21.zy, t21.yz, t22);
	float t24 = step(t23.x, t21.x);
	float3 t25 = float3(lerp(t23.x, t21.x, t24), lerp(t23.y, t23.y, t24), lerp(t21.x, t23.x, t24));
	float t26 = 1.57999992 * (0.600000024 * t25.x + 0.200000003);
	float t27 = t25.x - min(t25.y, t25.z);
	float t28 = 0.400000006 * (t27 / (t25.x + 0.000000000100000001)) - 0.429999977;
	float t29 = (t25.z - t25.y) / (6 * t27 + 0.000000000100000001) + lerp(0.666666687 - t22, t22 - 1, t24);
	float4 t30 = _t2.Sample(_s6, t13);
	float t31 = saturate(t30.z);
	float t32 = 1 - t31;
	float t33 = lerp(t31, t30.z, t19.x);
	float t34 = t31 * ((_uCB8_7.x > 3 ? -1.0 : 0.0) + (_uCB8_6.w > 3 ? 1.0 : 0)) + (_uCB8_7.x > 3 ? 1.0 : 0);
	float3 t35 = _t3.Sample(_s7, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
	float3 t36 = (float3)sign(t6);
	float2 t37 = float2(0.666000009 * t5.x * -t36.z, 0.666000009 * t5.y);
	float3 t38 = 0.666000009 * float3(t5.z * t36.x, t5.y, t5.x * t36.y);
	float4 t39 = _t8.Sample(_s5, float3(t37, t34));
	float4 t40 = _t8.Sample(_s5, float3(t38.xy, t34));
	float4 t41 = _t8.Sample(_s5, float3(t38.z, t10, t34));
	float4 t42 = t40 * t9.x + t9.y * t41 + t39 * t9.z;
	float t43 = lerp(lerp(lerp(t42.x, t42.y, t20 > 0 ? 1.0 : 0), t42.z, t20 > 1 ? 1.0 : 0), t42.w, t20 > 2 ? 1.0 : 0);
	float t44 = lerp(t43, 0, t19.x);
	float t45 = lerp(lerp(lerp(t42.x, t42.y, t18 > 0 ? 1.0 : 0), t42.z, t18 > 1 ? 1.0 : 0), t42.w, t18 > 2 ? 1.0 : 0);
	float t46 = (saturate(t31 * (1 - _uCB8_5.w) + (1 - _uCB8_5.z) * t32 + lerp(_uCB8_7.z * (-2 * t45 + 1) + t45, _uCB8_6.x * (-2 * t43 + 1) + t43, t31)) * lerp((_uCB8_5.y > 1 ? 1.0 : 0) * (-(_uCB8_5.y > 0 ? 1.0 : 0) * t31 + t32) + t31 * (_uCB8_5.y > 0 ? 1.0 : 0), 1, _uCB8_5.y > 2 ? 1.0 : 0) + lerp((_uCB8_6.z > 1 ? 1.0 : 0) * (1 - t30.z - (_uCB8_6.z > 0 ? 1.0 : 0) * t30.z) + t30.z * (_uCB8_6.z > 0 ? 1.0 : 0), 1, _uCB8_6.z > 2 ? 1.0 : 0)) * (t30.y + _pad_cb0[9].y);
	float t47 = lerp(t45, 0, t19.x);
	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float3 t48 = lerp(t21, t26 * (t28 * (saturate(abs(6 * frac(0.100000001 * abs(t29) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB8_1.xyz, _uCB8_2.xyz, t47), lerp(_uCB8_3.xyz, _uCB8_0.xyz, t44), t33), t46);
	float3 t3 = float3(i.texcoord1.x * t16.x + i.texcoord1.y * t16.y + i.texcoord1.z * t17, i.texcoord2.x * t16.x + i.texcoord2.y * t16.y + i.texcoord2.z * t17, i.texcoord3.x * t16.x + i.texcoord3.y * t16.y + i.texcoord3.z * t17);
	float t49 = t30.x;
	float t0 = t30.w;
	float t50 = 1 - t0;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t11 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t51 = t35 * _pad_cb0[11].x * _uCB8_5.x + _uCB8_4.xyz + saturate(float3(t11 * _uCB8_7.w, 0.353591293 * (t11 * _uCB8_7.w), 0));
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	float t52 = saturate(lerp(t1.x * _uCB5_9.z + t1.y * _uCB5_10.z + t1.z * _uCB5_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t53;
	if (_uCB7_0.x == 1) {
		float3 t54 = (_uCB7_0.y == 1 ? _uCB7_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB7_2.xyz + _uCB7_3.xyz * i.texcoord3.w + _uCB7_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB7_6.xyz;
		float t55 = max(0.25 * t54.x * _uCB7_5.x + 0.75, 0.5 * _uCB7_0.z + 0.75);
		float2 t56 = t54.yz * _uCB7_5.yz;
		t53 = _t7.Sample(_s1, float3(t55, t56));
	} else {
		t53 = 1;
	}
	float t58 = _t4.Sample(_s2, i.texcoord6.xy / i.texcoord6.w).x;
	float t59 = lerp(t58, saturate(dot(_pad_cb2[46], t53)), t52);
	float3 t57 = normalize(t3);
	float3 t60 = reflect(-t4, t57);
	float3 t61 = t59 * _pad_cb0[2].xyz;
	float3 t62;
	if (_uCB6_2.w > 0) {
		float3 t63 = normalize(t60);
		float t64 = min(t63.z > 0 ? (_uCB6_0.z - i.texcoord3.w) / t63.z : (_uCB6_1.z - i.texcoord3.w) / t63.z, min(t63.y > 0 ? (_uCB6_0.y - i.texcoord2.w) / t63.y : (_uCB6_1.y - i.texcoord2.w) / t63.y, t63.x > 0 ? (_uCB6_0.x - i.texcoord1.w) / t63.x : (_uCB6_1.x - i.texcoord1.w) / t63.x));
		t62 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB6_2.xyz + t63 * t64;
	} else {
		t62 = t60;
	}
	float t65 = 6 * ((-0.699999988 * t50 + 1.70000005) * t50);
	float4 t67 = _t5.SampleLevel(_s0, t62, t65);
	float3 t68 = t67.xyz;
	float t66 = pow(_uCB6_3.w * (t67.w - 1) + 1, _uCB6_3.y) * _uCB6_3.x;
	float3 t69 = t66 * t67.xyz;
	if (_uCB6_1.w < 0.999989986) {
		if (_uCB6_6.w > 0) {
			float3 t70 = normalize(t60);
			float t71 = min(t70.z > 0 ? (_uCB6_4.z - i.texcoord3.w) / t70.z : (_uCB6_5.z - i.texcoord3.w) / t70.z, min(t70.y > 0 ? (_uCB6_4.y - i.texcoord2.w) / t70.y : (_uCB6_5.y - i.texcoord2.w) / t70.y, t70.x > 0 ? (_uCB6_4.x - i.texcoord1.w) / t70.x : (_uCB6_5.x - i.texcoord1.w) / t70.x));
			t60 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB6_6.xyz + t70 * t71;
		}
		float4 t72 = _t6.SampleLevel(_s0, t60, t65);
		float t73 = pow(_uCB6_7.w * (t72.w - 1) + 1, _uCB6_7.y) * _uCB6_7.x;
		t69 = lerp(t72.xyz * t73, t66 * t68, _uCB6_1.w);
	}
	float t74 = dot(t57, t4);
	float t75 = 1 - abs(t74);
	float t76 = t75 * t75;
	float t77 = t75 * (t76 * t76);
	float t78 = saturate(dot(_WorldSpaceLightPos0.xyz, t57));
	float t79 = 1 - t78;
	float t80 = t79 * t79;
	float t81 = max(t50 * t50, 0.00200000009);
	float t82 = 1 / (t81 * t81 + 1);
	float3 t83 = t49 * (t48 - 0.0399999991) + 0.0399999991;
	float3 t84 = t1 * t2 + _WorldSpaceLightPos0.xyz;
	float3 t85 = t84 * rsqrt(max(dot(t84, t84), 0.00100000005));
	float t86 = saturate(dot(t57, t85));
	float t87 = (t86 * (t81 * t81) - t86) * t86 + 1;
	float t88 = max(t78 * (3.14159274 * (0.5 / (t78 * lerp(t81, 1, abs(t74)) + abs(t74) * lerp(t81, 1, t78) + 0.00000999999975) * (0.318309873 * (t81 * t81) / (t87 * t87 + 0.000000100000001)))), 0) * (dot(t83, t83) != 0 ? 1.0 : 0);
	float t89 = saturate(dot(_WorldSpaceLightPos0.xyz, t85));
	float t90 = t89 * (2 * t89) * t50 - 0.5;
	float t91 = t78 * ((t90 * t77 + 1) * (t90 * (t79 * (t80 * t80)) + 1));
	float t92 = 1 - t89;
	float t93 = t92 * t92;
	float t94 = t92 * (t93 * t93);
	float t95 = -0.959999979 * t49 + 0.959999979;
	float t96 = saturate(1 - t95 + t0);
	return float4(t95 * t48 * (t91 * t61) + t61 * t88 * lerp(t83, 1, t94) + t69 * t82 * lerp(t83, t96, t77) + t51, 1);
}
