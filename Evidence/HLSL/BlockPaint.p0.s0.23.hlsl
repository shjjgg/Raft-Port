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
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
	nointerpolation uint sv_instanceid : SV_InstanceID;
};

float4 main(VS_IN i) : SV_Target
{
	float2 t7 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float2 t19 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t20 = $Globals.Sample(_s3, t19).xyw;
	float2 t21 = 2 * float2(t20.x * t20.z, t20.y) - 1;
	float t22 = sqrt(1 - min(dot(t21, t21), 1));
	float3 t23 = UnityPerCamera.Sample(_s4, t7).xyz;
	float t24 = step(t23.z, t23.y);
	float2 t25 = lerp(t23.zy, t23.yz, t24);
	float t26 = step(t25.x, t23.x);
	float3 t27 = float3(lerp(t25.x, t23.x, t26), lerp(t25.y, t25.y, t26), lerp(t23.x, t25.x, t26));
	float t28 = t27.x - min(t27.y, t27.z);
	float t29 = 0.400000006 * (t28 / (t27.x + 0.000000000100000001)) - 0.429999977;
	float t30 = (t27.z - t27.y) / (6 * t28 + 0.000000000100000001) + lerp(0.666666687 - t24, t24 - 1, t26);
	float t31 = 1.57999992 * (0.600000024 * t27.x + 0.200000003);
	float4 t32 = _t2.Sample(_s6, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t33 = saturate(t32.z);
	float t34 = 1 - t33;
	float3 t37 = _t3.Sample(_s7, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	int t0 = i.sv_instanceid + asint(_uCB7_0.x);
	int t8 = t0 * 8;
	float3 t9 = _uCB10_5[t8].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t10 = _uCB10_6[t8].z > float2(0.5, 0) ? 1.0 : 0;
	float t11 = _uCB10_6[t8].w + (_uCB10_6[t8].w > 3 ? -4.0 : 0);
	float t12 = _uCB10_7[t8].x + (_uCB10_7[t8].x > 3 ? -4.0 : 0);
	float3 t13 = _uCB8_4[t8].xyz * i.texcoord1.w + i.texcoord2.w * _uCB8_5[t8].xyz + _uCB8_6[t8].xyz * i.texcoord3.w + _uCB8_7[t8].xyz;
	float3 t14 = _uCB8_4[t8].xyz * i.texcoord1.z + i.texcoord2.z * _uCB8_5[t8].xyz + _uCB8_6[t8].xyz * i.texcoord3.z;
	float3 t15 = pow(abs(t14), _pad[9].x);
	float t16 = t15.y + t15.x + t15.z + 0.00000999999975;
	float3 t17 = t15 / t16;
	float t18 = 0.666000009 * t13.z;
	float t35 = lerp(t33, t32.z, t10.x);
	float t36 = t33 * ((_uCB10_7[t8].x > 3 ? -1.0 : 0.0) + (_uCB10_6[t8].w > 3 ? 1.0 : 0)) + (_uCB10_7[t8].x > 3 ? 1.0 : 0);
	float3 t38 = (float3)sign(t14);
	float2 t39 = float2(0.666000009 * t13.x * -t38.z, 0.666000009 * t13.y);
	float3 t40 = 0.666000009 * float3(t13.z * t38.x, t13.y, t13.x * t38.y);
	float4 t41 = _t8.Sample(_s5, float3(t39, t36));
	float4 t42 = _t8.Sample(_s5, float3(t40.xy, t36));
	float4 t43 = _t8.Sample(_s5, float3(t40.z, t18, t36));
	float4 t44 = t42 * t17.x + t17.y * t43 + t41 * t17.z;
	float t45 = lerp(lerp(lerp(t44.x, t44.y, t11 > 0 ? 1.0 : 0), t44.z, t11 > 1 ? 1.0 : 0), t44.w, t11 > 2 ? 1.0 : 0);
	float t46 = lerp(t45, 0, t10.x);
	float t47 = lerp(lerp(lerp(t44.x, t44.y, t12 > 0 ? 1.0 : 0), t44.z, t12 > 1 ? 1.0 : 0), t44.w, t12 > 2 ? 1.0 : 0);
	float t48 = (saturate(t33 * (1 - _uCB10_5[t8].w) + (1 - _uCB10_5[t8].z) * t34 + lerp(lerp(t47, 1 - t47, _uCB10_7[t8].z), lerp(t45, 1 - t45, _uCB10_6[t8].x), t33)) * lerp(t9.y * (-t9.x * t33 + t34) + t33 * t9.x, 1, t9.z) + lerp((_uCB10_6[t8].z > 1 ? 1.0 : 0) * (1 - t32.z - t10.y * t32.z) + t32.z * t10.y, 1, _uCB10_6[t8].z > 2 ? 1.0 : 0)) * (t32.y + _pad[9].y);
	float t49 = lerp(t47, 0, t10.x);
	float3 t1 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float3 t50 = lerp(t23, (t29 * (saturate(abs(6 * frac(0.100000001 * abs(t30) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t31 * lerp(t49 * (_uCB10_2[t8].xyz - _uCB10_1[t8].xyz) + _uCB10_1[t8].xyz, t46 * (_uCB10_0[t8].xyz - _uCB10_3[t8].xyz) + _uCB10_3[t8].xyz, t35), t48);
	float3 t3 = float3(i.texcoord1.x * t21.x + i.texcoord1.y * t21.y + i.texcoord1.z * t22, i.texcoord2.x * t21.x + i.texcoord2.y * t21.y + i.texcoord2.z * t22, i.texcoord3.x * t21.x + i.texcoord3.y * t21.y + i.texcoord3.z * t22);
	float t51 = t32.x;
	float t5 = t32.w;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t6 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t52 = t37 * _pad[11].x * _uCB10_5[t8].x + _uCB10_4[t8].xyz + saturate(float3(t6 * float2(1, 0.353591293) * _uCB10_7[t8].ww, 0));
	float t53 = 1 - t5;
	clip(UnityPerCamera.Sample(_s4, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	t0 = 7 * t0;
	float t54 = saturate(lerp(t1.x * _uCB4_9.z + t1.y * _uCB4_10.z + t1.z * _uCB4_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t55;
	if (_uCB6_0.x == 1) {
		float3 t56 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t57 = max(0.25 * t56.x * _uCB6_5.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		float2 t58 = t56.yz * _uCB6_5.yz;
		t55 = _t7.Sample(_s1, float3(t57, t58));
	} else {
		t55 = _uCB9_6[t0].w;
	}
	float t60 = _t4.Sample(_s2, i.texcoord6.xy / i.texcoord6.w).x;
	float t61 = lerp(t60, saturate(dot(_uCB2_46, t55)), t54);
	float3 t59 = normalize(t3);
	float3 t62 = reflect(-t4, t59);
	float3 t63 = t61 * _pad[2].xyz;
	float3 t64;
	if (_uCB6_0.x == 1) {
		float3 t65 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t66 = clamp(0.25 * t65.x * _uCB6_5.x, 0.5 * _uCB6_0.z, -0.5 * _uCB6_0.z + 0.25);
		float2 t67 = t66 + float2(0.25, 0.5);
		float2 t68 = t65.yz * _uCB6_5.yz;
		float4 t69 = _t7.Sample(_s1, float3(t67.x, t68));
		float4 t70 = _t7.Sample(_s1, float3(t67.y, t68));
		float4 t71 = _t7.Sample(_s1, float3(t66, t68));
		t64 = float3(dot(t71, float4(t59, 1)), dot(t69, float4(t59, 1)), dot(t70, float4(t59, 1)));
	} else {
		t64 = float3(dot(_uCB9_0[t0], float4(t59, 1)), dot(_uCB9_1[t0], float4(t59, 1)), dot(_uCB9_2[t0], float4(t59, 1)));
	}
	float3 t72 = max(t64 + i.texcoord4, 0);
	float3 t73;
	if (_uCB5_2.w > 0) {
		float3 t74 = normalize(t62);
		float t75 = min(t74.z > 0 ? (_uCB5_0.z - i.texcoord3.w) / t74.z : (_uCB5_1.z - i.texcoord3.w) / t74.z, min(t74.y > 0 ? (_uCB5_0.y - i.texcoord2.w) / t74.y : (_uCB5_1.y - i.texcoord2.w) / t74.y, t74.x > 0 ? (_uCB5_0.x - i.texcoord1.w) / t74.x : (_uCB5_1.x - i.texcoord1.w) / t74.x));
		t73 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_2.xyz + t74 * t75;
	} else {
		t73 = t62;
	}
	float t76 = 6 * ((-0.699999988 * t53 + 1.70000005) * t53);
	float4 t78 = _t5.SampleLevel(_s0, t73, t76);
	float3 t79 = t78.xyz;
	float t77 = pow(_uCB5_3.w * (t78.w - 1) + 1, _uCB5_3.y) * _uCB5_3.x;
	float3 t80 = t77 * t78.xyz;
	if (_uCB5_1.w < 0.999989986) {
		if (_uCB5_6.w > 0) {
			float3 t81 = normalize(t62);
			float t82 = min(t81.z > 0 ? (_uCB5_4.z - i.texcoord3.w) / t81.z : (_uCB5_5.z - i.texcoord3.w) / t81.z, min(t81.y > 0 ? (_uCB5_4.y - i.texcoord2.w) / t81.y : (_uCB5_5.y - i.texcoord2.w) / t81.y, t81.x > 0 ? (_uCB5_4.x - i.texcoord1.w) / t81.x : (_uCB5_5.x - i.texcoord1.w) / t81.x));
			t62 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_6.xyz + t81 * t82;
		}
		float4 t83 = _t6.SampleLevel(_s0, t62, t76);
		float t84 = pow(_uCB5_7.w * (t83.w - 1) + 1, _uCB5_7.y) * _uCB5_7.x;
		t80 = lerp(t83.xyz * t84, t77 * t79, _uCB5_1.w);
	}
	float t85 = dot(t59, t4);
	float t86 = 1 - abs(t85);
	float t87 = t86 * t86;
	float t88 = t86 * (t87 * t87);
	float t89 = saturate(dot(_pad[0].xyz, t59));
	float t90 = 1 - t89;
	float t91 = t90 * t90;
	float t92 = max(t53 * t53, 0.00200000009);
	float t93 = 1 / (t92 * t92 + 1);
	float3 t94 = t51 * (t50 - 0.0399999991) + 0.0399999991;
	float3 t95 = t1 * t2 + _pad[0].xyz;
	float3 t96 = t95 * rsqrt(max(dot(t95, t95), 0.00100000005));
	float t97 = saturate(dot(t59, t96));
	float t98 = (t97 * (t92 * t92) - t97) * t97 + 1;
	float t99 = max(t89 * (3.14159274 * (0.5 / (t89 * lerp(t92, 1, abs(t85)) + abs(t85) * lerp(t92, 1, t89) + 0.00000999999975) * (0.318309873 * (t92 * t92) / (t98 * t98 + 0.000000100000001)))), 0) * (dot(t94, t94) != 0 ? 1.0 : 0);
	float t100 = saturate(dot(_pad[0].xyz, t96));
	float t101 = t100 * t100;
	float t102 = dot((float2)t101, (float2)t53) - 0.5;
	float t103 = t89 * ((t102 * t88 + 1) * (t102 * (t90 * (t91 * t91)) + 1));
	float t104 = 1 - t100;
	float t105 = t104 * t104;
	float t106 = t104 * (t105 * t105);
	float t107 = -0.959999979 * t51 + 0.959999979;
	float t108 = saturate(t5 - t107 + 1);
	return float4(t107 * t50 * (t63 * t103 + t72) + t63 * t99 * lerp(t94, 1, t106) + t80 * t93 * lerp(t94, t108, t88) + t52, 1);
}
