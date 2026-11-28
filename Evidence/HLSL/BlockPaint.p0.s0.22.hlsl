float _pad[13];
float _UV_VertexPos_Switch;
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

cbuffer UnityPerCamera : register(b1)
{
	float _Time : packoffset(c0);
	float _pad[9] : packoffset(c0);
};

cbuffer UnityPerDraw : register(b2)
{
	float _pad[11] : packoffset(c0);
	float unity_WorldTransformParams : packoffset(c9);
};

cbuffer UnityPerFrame : register(b3)
{
	float _pad[23] : packoffset(c0);
	float unity_MatrixVP : packoffset(c17);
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
Texture2D<float> _t2;
Texture2D<float> _t3;
Texture2D<float> _t4;
TextureCube<float> _t5;
TextureCube<float> _t6;
Texture3D<float> _t7;
Texture2DArray<float> _t8;

struct VS_IN
{
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord6 : TEXCOORD6;
	nointerpolation uint sv_instanceid : SV_InstanceID;
};

float4 main(VS_IN i) : SV_Target
{
	int t6 = (i.sv_instanceid + asint(_uCB7_0.x)) * 8;
	float3 t7 = _uCB9_5[t6].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t8 = _uCB9_6[t6].z > float2(0.5, 0) ? 1.0 : 0;
	float t9 = _uCB9_6[t6].w + (_uCB9_6[t6].w > 3 ? -4.0 : 0);
	float t10 = _uCB9_7[t6].x + (_uCB9_7[t6].x > 3 ? -4.0 : 0);
	float3 t11 = _uCB8_4[t6].xyz * i.texcoord1.w + i.texcoord2.w * _uCB8_5[t6].xyz + _uCB8_6[t6].xyz * i.texcoord3.w + _uCB8_7[t6].xyz;
	float3 t12 = _uCB8_4[t6].xyz * i.texcoord1.z + i.texcoord2.z * _uCB8_5[t6].xyz + _uCB8_6[t6].xyz * i.texcoord3.z;
	float3 t13 = pow(abs(t12), _pad[9].x);
	float t14 = t13.y + t13.x + t13.z + 0.00000999999975;
	float3 t15 = t13 / t14;
	float t16 = 0.666000009 * t11.z;
	float2 t17 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float2 t18 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t19 = $Globals.Sample(_s3, t18).xyw;
	float2 t20 = 2 * float2(t19.x * t19.z, t19.y) - 1;
	float t21 = sqrt(1 - min(dot(t20, t20), 1));
	float3 t22 = UnityPerCamera.Sample(_s4, t17).xyz;
	float t23 = step(t22.z, t22.y);
	float2 t24 = lerp(t22.zy, t22.yz, t23);
	float t25 = step(t24.x, t22.x);
	float3 t26 = float3(lerp(t24.x, t22.x, t25), lerp(t24.y, t24.y, t25), lerp(t22.x, t24.x, t25));
	float t27 = t26.x - min(t26.y, t26.z);
	float t28 = 0.400000006 * (t27 / (t26.x + 0.000000000100000001)) - 0.429999977;
	float t29 = (t26.z - t26.y) / (6 * t27 + 0.000000000100000001) + lerp(0.666666687 - t23, t23 - 1, t25);
	float t30 = 1.57999992 * (0.600000024 * t26.x + 0.200000003);
	float4 t31 = _t2.Sample(_s6, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t32 = saturate(t31.z);
	float t33 = 1 - t32;
	float t34 = lerp(t32, t31.z, t8.x);
	float t35 = t32 * ((_uCB9_7[t6].x > 3 ? -1.0 : 0.0) + (_uCB9_6[t6].w > 3 ? 1.0 : 0)) + (_uCB9_7[t6].x > 3 ? 1.0 : 0);
	float3 t36 = _t3.Sample(_s7, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	float3 t37 = (float3)sign(t12);
	float2 t38 = float2(0.666000009 * t11.x * -t37.z, 0.666000009 * t11.y);
	float3 t39 = 0.666000009 * float3(t11.z * t37.x, t11.y, t11.x * t37.y);
	float4 t40 = _t8.Sample(_s5, float3(t38, t35));
	float4 t41 = _t8.Sample(_s5, float3(t39.xy, t35));
	float4 t42 = _t8.Sample(_s5, float3(t39.z, t16, t35));
	float4 t43 = t41 * t15.x + t15.y * t42 + t40 * t15.z;
	float t44 = lerp(lerp(lerp(t43.x, t43.y, t9 > 0 ? 1.0 : 0), t43.z, t9 > 1 ? 1.0 : 0), t43.w, t9 > 2 ? 1.0 : 0);
	float t45 = lerp(t44, 0, t8.x);
	float t46 = lerp(lerp(lerp(t43.x, t43.y, t10 > 0 ? 1.0 : 0), t43.z, t10 > 1 ? 1.0 : 0), t43.w, t10 > 2 ? 1.0 : 0);
	float t47 = (saturate(t32 * (1 - _uCB9_5[t6].w) + (1 - _uCB9_5[t6].z) * t33 + lerp(_uCB9_7[t6].z * (-2 * t46 + 1) + t46, _uCB9_6[t6].x * (-2 * t44 + 1) + t44, t32)) * lerp(t7.y * (-t7.x * t32 + t33) + t32 * t7.x, 1, t7.z) + lerp((_uCB9_6[t6].z > 1 ? 1.0 : 0) * (1 - t31.z - t8.y * t31.z) + t31.z * t8.y, 1, _uCB9_6[t6].z > 2 ? 1.0 : 0)) * (t31.y + _pad[9].y);
	float t48 = lerp(t46, 0, t8.x);
	float3 t49 = lerp(t22, (t28 * (saturate(abs(6 * frac(0.100000001 * abs(t29) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t30 * lerp(t48 * (_uCB9_2[t6].xyz - _uCB9_1[t6].xyz) + _uCB9_1[t6].xyz, t45 * (_uCB9_0[t6].xyz - _uCB9_3[t6].xyz) + _uCB9_3[t6].xyz, t34), t47);
	float3 t3 = float3(i.texcoord1.x * t20.x + i.texcoord1.y * t20.y + i.texcoord1.z * t21, i.texcoord2.x * t20.x + i.texcoord2.y * t20.y + i.texcoord2.z * t21, i.texcoord3.x * t20.x + i.texcoord3.y * t20.y + i.texcoord3.z * t21);
	float t50 = t31.x;
	float t0 = t31.w;
	float3 t1 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t51 = 1 - t0;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t5 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t52 = t36 * _pad[11].x * _uCB9_5[t6].x + _uCB9_4[t6].xyz + saturate(float3(t5 * float2(1, 0.353591293) * _uCB9_7[t6].ww, 0));
	clip(UnityPerCamera.Sample(_s4, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	float t53 = saturate(lerp(t1.x * _uCB4_9.z + t1.y * _uCB4_10.z + t1.z * _uCB4_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t54;
	if (_uCB6_0.x == 1) {
		float3 t55 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t56 = max(0.25 * t55.x * _uCB6_5.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		float2 t57 = t55.yz * _uCB6_5.yz;
		t54 = _t7.Sample(_s1, float3(t56, t57));
	} else {
		t54 = 1;
	}
	float t59 = _t4.Sample(_s2, i.texcoord6.xy / i.texcoord6.w).x;
	float t60 = lerp(t59, saturate(dot(_uCB2_46, t54)), t53);
	float3 t58 = normalize(t3);
	float3 t61 = reflect(-t4, t58);
	float3 t62 = t60 * _pad[2].xyz;
	float3 t63;
	if (_uCB5_2.w > 0) {
		float3 t64 = normalize(t61);
		float t65 = min(t64.z > 0 ? (_uCB5_0.z - i.texcoord3.w) / t64.z : (_uCB5_1.z - i.texcoord3.w) / t64.z, min(t64.y > 0 ? (_uCB5_0.y - i.texcoord2.w) / t64.y : (_uCB5_1.y - i.texcoord2.w) / t64.y, t64.x > 0 ? (_uCB5_0.x - i.texcoord1.w) / t64.x : (_uCB5_1.x - i.texcoord1.w) / t64.x));
		t63 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_2.xyz + t64 * t65;
	} else {
		t63 = t61;
	}
	float t66 = 6 * ((-0.699999988 * t51 + 1.70000005) * t51);
	float4 t68 = _t5.SampleLevel(_s0, t63, t66);
	float3 t69 = t68.xyz;
	float t67 = pow(_uCB5_3.w * (t68.w - 1) + 1, _uCB5_3.y) * _uCB5_3.x;
	float3 t70 = t67 * t68.xyz;
	if (_uCB5_1.w < 0.999989986) {
		if (_uCB5_6.w > 0) {
			float3 t71 = normalize(t61);
			float t72 = min(t71.z > 0 ? (_uCB5_4.z - i.texcoord3.w) / t71.z : (_uCB5_5.z - i.texcoord3.w) / t71.z, min(t71.y > 0 ? (_uCB5_4.y - i.texcoord2.w) / t71.y : (_uCB5_5.y - i.texcoord2.w) / t71.y, t71.x > 0 ? (_uCB5_4.x - i.texcoord1.w) / t71.x : (_uCB5_5.x - i.texcoord1.w) / t71.x));
			t61 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_6.xyz + t71 * t72;
		}
		float4 t73 = _t6.SampleLevel(_s0, t61, t66);
		float t74 = pow(_uCB5_7.w * (t73.w - 1) + 1, _uCB5_7.y) * _uCB5_7.x;
		t70 = lerp(t73.xyz * t74, t67 * t69, _uCB5_1.w);
	}
	float t75 = dot(t58, t4);
	float t76 = 1 - abs(t75);
	float t77 = t76 * t76;
	float t78 = t76 * (t77 * t77);
	float t79 = saturate(dot(_pad[0].xyz, t58));
	float t80 = 1 - t79;
	float t81 = t80 * t80;
	float t82 = max(t51 * t51, 0.00200000009);
	float t83 = 1 / (t82 * t82 + 1);
	float3 t84 = t50 * (t49 - 0.0399999991) + 0.0399999991;
	float3 t85 = t1 * t2 + _pad[0].xyz;
	float3 t86 = t85 * rsqrt(max(dot(t85, t85), 0.00100000005));
	float t87 = saturate(dot(t58, t86));
	float t88 = (t87 * (t82 * t82) - t87) * t87 + 1;
	float t89 = max(t79 * (3.14159274 * (0.5 / (t79 * lerp(t82, 1, abs(t75)) + abs(t75) * lerp(t82, 1, t79) + 0.00000999999975) * (0.318309873 * (t82 * t82) / (t88 * t88 + 0.000000100000001)))), 0) * (dot(t84, t84) != 0 ? 1.0 : 0);
	float t90 = saturate(dot(_pad[0].xyz, t86));
	float t91 = t90 * t90;
	float t92 = dot((float2)t91, (float2)t51) - 0.5;
	float t93 = t79 * ((t92 * t78 + 1) * (t92 * (t80 * (t81 * t81)) + 1));
	float t94 = 1 - t90;
	float t95 = t94 * t94;
	float t96 = t94 * (t95 * t95);
	float t97 = -0.959999979 * t50 + 0.959999979;
	float t98 = saturate(t0 - t97 + 1);
	return float4(t97 * t49 * (t93 * t62) + t62 * t89 * lerp(t84, 1, t96) + t70 * t83 * lerp(t84, t98, t78) + t52, 1);
}
