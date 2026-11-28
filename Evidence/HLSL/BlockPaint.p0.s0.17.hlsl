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
TextureCube<float> _t4;
TextureCube<float> _t5;
Texture3D<float> _t6;
Texture2DArray<float> _t7;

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
	float3 t5 = _pad[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad[5].xyz + _pad[6].xyz * i.texcoord3.w + _pad[7].xyz;
	float3 t6 = _pad[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad[5].xyz + _pad[6].xyz * i.texcoord3.z;
	float3 t7 = pow(abs(t6), _pad[9].x);
	float t8 = t7.y + t7.x + t7.z + 0.00000999999975;
	float3 t9 = t7 / t8;
	float t10 = 0.666000009 * t5.z;
	float2 t12 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float t13 = _uCB6_7.x + (_uCB6_7.x > 3 ? -4.0 : 0);
	float2 t14 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t15 = $Globals.Sample(_s2, t14).xyw;
	float2 t16 = 2 * float2(t15.x * t15.z, t15.y) - 1;
	float t17 = sqrt(1 - min(dot(t16, t16), 1));
	float4 t18 = UnityLighting.Sample(_s5, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t19 = saturate(t18.z);
	float t20 = 1 - t19;
	float t21 = t19 * ((_uCB6_7.x > 3 ? -1.0 : 0.0) + (_uCB6_6.w > 3 ? 1.0 : 0)) + (_uCB6_7.x > 3 ? 1.0 : 0);
	float2 t22 = _uCB6_6.zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t23 = lerp(t19, t18.z, t22.x);
	float t24 = t22.y + _uCB6_6.w;
	float3 t25 = UnityPerCamera.Sample(_s3, t12).xyz;
	float t26 = step(t25.z, t25.y);
	float2 t27 = lerp(t25.zy, t25.yz, t26);
	float t28 = step(t27.x, t25.x);
	float3 t29 = float3(lerp(t27.x, t25.x, t28), lerp(t27.y, t27.y, t28), lerp(t25.x, t27.x, t28));
	float t30 = 1.57999992 * (0.600000024 * t29.x + 0.200000003);
	float t31 = t29.x - min(t29.y, t29.z);
	float t32 = 0.400000006 * (t31 / (t29.x + 0.000000000100000001)) - 0.429999977;
	float t33 = (t29.z - t29.y) / (6 * t31 + 0.000000000100000001) + lerp(0.666666687 - t26, t26 - 1, t28);
	float3 t34 = _t3.Sample(_s6, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	float3 t35 = (float3)sign(t6);
	float2 t36 = float2(0.666000009 * t5.x * -t35.z, 0.666000009 * t5.y);
	float3 t37 = 0.666000009 * float3(t5.z * t35.x, t5.y, t5.x * t35.y);
	float4 t38 = _t7.Sample(_s4, float3(t36, t21));
	float4 t39 = _t7.Sample(_s4, float3(t37.xy, t21));
	float4 t40 = _t7.Sample(_s4, float3(t37.z, t10, t21));
	float4 t41 = t39 * t9.x + t9.y * t40 + t38 * t9.z;
	float t42 = lerp(lerp(lerp(t41.x, t41.y, t24 > 0 ? 1.0 : 0), t41.z, t24 > 1 ? 1.0 : 0), t41.w, t24 > 2 ? 1.0 : 0);
	float t43 = lerp(t42, 0, t22.x);
	float t44 = lerp(lerp(lerp(t41.x, t41.y, t13 > 0 ? 1.0 : 0), t41.z, t13 > 1 ? 1.0 : 0), t41.w, t13 > 2 ? 1.0 : 0);
	float t45 = (saturate(t19 * (1 - _uCB6_5.w) + (1 - _uCB6_5.z) * t20 + lerp(_uCB6_7.z * (-2 * t44 + 1) + t44, _uCB6_6.x * (-2 * t42 + 1) + t42, t19)) * lerp((_uCB6_5.y > 1 ? 1.0 : 0) * (-(_uCB6_5.y > 0 ? 1.0 : 0) * t19 + t20) + t19 * (_uCB6_5.y > 0 ? 1.0 : 0), 1, _uCB6_5.y > 2 ? 1.0 : 0) + lerp((_uCB6_6.z > 1 ? 1.0 : 0) * (1 - t18.z - (_uCB6_6.z > 0 ? 1.0 : 0) * t18.z) + t18.z * (_uCB6_6.z > 0 ? 1.0 : 0), 1, _uCB6_6.z > 2 ? 1.0 : 0)) * (t18.y + _pad[9].y);
	float t46 = lerp(t44, 0, t22.x);
	float3 t1 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float3 t47 = lerp(t25, t30 * (t32 * (saturate(abs(6 * frac(0.100000001 * abs(t33) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * lerp(lerp(_uCB6_1.xyz, _uCB6_2.xyz, t46), lerp(_uCB6_3.xyz, _uCB6_0.xyz, t43), t23), t45);
	float3 t3 = float3(i.texcoord1.x * t16.x + i.texcoord1.y * t16.y + i.texcoord1.z * t17, i.texcoord2.x * t16.x + i.texcoord2.y * t16.y + i.texcoord2.z * t17, i.texcoord3.x * t16.x + i.texcoord3.y * t16.y + i.texcoord3.z * t17);
	float t48 = t18.x;
	float t0 = t18.w;
	float t49 = 1 - t0;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t11 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t50 = t34 * _pad[11].x * _uCB6_5.x + _uCB6_4.xyz + saturate(float3(t11 * _uCB6_7.w, 0.353591293 * (t11 * _uCB6_7.w), 0));
	clip(UnityPerCamera.Sample(_s3, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	float4 t51;
	if (_uCB5_0.x == 1) {
		float3 t52 = (_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord3.w + _uCB5_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB5_6.xyz;
		float t53 = max(0.25 * t52.x * _uCB5_5.x + 0.75, 0.5 * _uCB5_0.z + 0.75);
		float2 t54 = t52.yz * _uCB5_5.yz;
		t51 = _t6.Sample(_s1, float3(t53, t54));
	} else {
		t51 = 1;
	}
	float t56 = saturate(dot(_pad[46], t51));
	float3 t55 = normalize(t3);
	float3 t57 = reflect(-t4, t55);
	float3 t58 = t56 * _pad[2].xyz;
	float3 t59;
	if (_uCB5_0.x == 1) {
		float3 t60 = (_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord3.w + _uCB5_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB5_6.xyz;
		float t61 = clamp(0.25 * t60.x * _uCB5_5.x, 0.5 * _uCB5_0.z, -0.5 * _uCB5_0.z + 0.25);
		float2 t62 = t61 + float2(0.25, 0.5);
		float2 t63 = t60.yz * _uCB5_5.yz;
		float4 t64 = _t6.Sample(_s1, float3(t62.x, t63));
		float4 t65 = _t6.Sample(_s1, float3(t62.y, t63));
		float4 t66 = _t6.Sample(_s1, float3(t61, t63));
		t59 = float3(dot(t66, float4(t55, 1)), dot(t64, float4(t55, 1)), dot(t65, float4(t55, 1)));
	} else {
		t59 = float3(dot(_pad[39], float4(t55, 1)), dot(_pad[40], float4(t55, 1)), dot(_pad[41], float4(t55, 1)));
	}
	float3 t67 = max(t59 + i.texcoord4, 0);
	float3 t68;
	if (_pad[2].w > 0) {
		float3 t69 = normalize(t57);
		float t70 = min(t69.z > 0 ? (unity_ProbeVolumeParams.z - i.texcoord3.w) / t69.z : (_pad[1].z - i.texcoord3.w) / t69.z, min(t69.y > 0 ? (unity_ProbeVolumeParams.y - i.texcoord2.w) / t69.y : (_pad[1].y - i.texcoord2.w) / t69.y, t69.x > 0 ? (unity_ProbeVolumeParams.x - i.texcoord1.w) / t69.x : (_pad[1].x - i.texcoord1.w) / t69.x));
		t68 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad[2].xyz + t69 * t70;
	} else {
		t68 = t57;
	}
	float t71 = 6 * ((-0.699999988 * t49 + 1.70000005) * t49);
	float4 t73 = _t4.SampleLevel(_s0, t68, t71);
	float3 t74 = t73.xyz;
	float t72 = pow(_pad[3].w * (t73.w - 1) + 1, _pad[3].y) * _pad[3].x;
	float3 t75 = t72 * t73.xyz;
	if (_pad[1].w < 0.999989986) {
		if (_pad[6].w > 0) {
			float3 t76 = normalize(t57);
			float t77 = min(t76.z > 0 ? (_pad[4].z - i.texcoord3.w) / t76.z : (_pad[5].z - i.texcoord3.w) / t76.z, min(t76.y > 0 ? (_pad[4].y - i.texcoord2.w) / t76.y : (_pad[5].y - i.texcoord2.w) / t76.y, t76.x > 0 ? (_pad[4].x - i.texcoord1.w) / t76.x : (_pad[5].x - i.texcoord1.w) / t76.x));
			t57 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad[6].xyz + t76 * t77;
		}
		float4 t78 = _t5.SampleLevel(_s0, t57, t71);
		float t79 = pow(_uCB4_7.w * (t78.w - 1) + 1, _uCB4_7.y) * _uCB4_7.x;
		t75 = lerp(t78.xyz * t79, t72 * t74, _pad[1].w);
	}
	float t80 = dot(t55, t4);
	float t81 = 1 - abs(t80);
	float t82 = t81 * t81;
	float t83 = t81 * (t82 * t82);
	float t84 = saturate(dot(_WorldSpaceLightPos0.xyz, t55));
	float t85 = 1 - t84;
	float t86 = t85 * t85;
	float t87 = max(t49 * t49, 0.00200000009);
	float t88 = 1 / (t87 * t87 + 1);
	float3 t89 = t48 * (t47 - 0.0399999991) + 0.0399999991;
	float3 t90 = t1 * t2 + _WorldSpaceLightPos0.xyz;
	float3 t91 = t90 * rsqrt(max(dot(t90, t90), 0.00100000005));
	float t92 = saturate(dot(t55, t91));
	float t93 = (t92 * (t87 * t87) - t92) * t92 + 1;
	float t94 = max(t84 * (3.14159274 * (0.5 / (t84 * lerp(t87, 1, abs(t80)) + abs(t80) * lerp(t87, 1, t84) + 0.00000999999975) * (0.318309873 * (t87 * t87) / (t93 * t93 + 0.000000100000001)))), 0) * (dot(t89, t89) != 0 ? 1.0 : 0);
	float t95 = saturate(dot(_WorldSpaceLightPos0.xyz, t91));
	float t96 = t95 * (2 * t95) * t49 - 0.5;
	float t97 = t84 * ((t96 * t83 + 1) * (t96 * (t85 * (t86 * t86)) + 1));
	float t98 = 1 - t95;
	float t99 = t98 * t98;
	float t100 = t98 * (t99 * t99);
	float t101 = -0.959999979 * t48 + 0.959999979;
	float t102 = saturate(1 - t101 + t0);
	return float4(t101 * t47 * (t58 * t97 + t67) + t58 * t94 * lerp(t89, 1, t100) + t75 * t88 * lerp(t89, t102, t83) + t50, 1);
}
