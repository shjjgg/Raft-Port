float4 _pad_cb0[13];
float _UV_VertexPos_Switch;
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

cbuffer UnityPerCamera : register(b1)
{
	float4 _Time : packoffset(c0);
	float4 _pad_cb1[9] : packoffset(c0);
};

cbuffer UnityPerDraw : register(b2)
{
	float4 _pad_cb2[11] : packoffset(c0);
	float4 unity_WorldTransformParams : packoffset(c9);
};

cbuffer UnityPerFrame : register(b3)
{
	float4 _pad_cb3[23] : packoffset(c0);
	row_major float4x4 unity_MatrixVP : packoffset(c17);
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
	float2 t7 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
	float2 t8 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float2 t20 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t21 = _t0.Sample(_s3, t20).xyw;
	float2 t22 = 2 * float2(t21.x * t21.z, t21.y) - 1;
	float t23 = sqrt(1 - min(dot(t22, t22), 1));
	float3 t24 = _t1.Sample(_s4, t7).xyz;
	float t25 = step(t24.z, t24.y);
	float2 t26 = lerp(t24.zy, t24.yz, t25);
	float t27 = step(t26.x, t24.x);
	float3 t28 = float3(lerp(t26.x, t24.x, t27), lerp(t26.y, t26.y, t27), lerp(t24.x, t26.x, t27));
	float t29 = t28.x - min(t28.y, t28.z);
	float t30 = 0.400000006 * (t29 / (t28.x + 0.000000000100000001)) - 0.429999977;
	float t31 = (t28.z - t28.y) / (6 * t29 + 0.000000000100000001) + lerp(0.666666687 - t25, t25 - 1, t27);
	float t32 = 1.57999992 * (0.600000024 * t28.x + 0.200000003);
	float4 t33 = _t2.Sample(_s6, t8);
	float t34 = saturate(t33.z);
	float t35 = 1 - t34;
	float3 t38 = _t3.Sample(_s7, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
	int t0 = i.sv_instanceid + asint(_uCB7_0.x);
	int t9 = t0 * 8;
	float3 t10 = _uCB10_5[t9].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t11 = _uCB10_6[t9].z > float2(0.5, 0) ? 1.0 : 0;
	float t12 = _uCB10_6[t9].w + (_uCB10_6[t9].w > 3 ? -4.0 : 0);
	float t13 = _uCB10_7[t9].x + (_uCB10_7[t9].x > 3 ? -4.0 : 0);
	float3 t14 = _uCB8_4[t9].xyz * i.texcoord1.w + i.texcoord2.w * _uCB8_5[t9].xyz + _uCB8_6[t9].xyz * i.texcoord3.w + _uCB8_7[t9].xyz;
	float3 t15 = _uCB8_4[t9].xyz * i.texcoord1.z + i.texcoord2.z * _uCB8_5[t9].xyz + _uCB8_6[t9].xyz * i.texcoord3.z;
	float3 t16 = pow(abs(t15), _pad_cb0[9].x);
	float t17 = t16.y + t16.x + t16.z + 0.00000999999975;
	float3 t18 = t16 / t17;
	float t19 = 0.666000009 * t14.z;
	float t36 = lerp(t34, t33.z, t11.x);
	float t37 = t34 * ((_uCB10_7[t9].x > 3 ? -1.0 : 0.0) + (_uCB10_6[t9].w > 3 ? 1.0 : 0)) + (_uCB10_7[t9].x > 3 ? 1.0 : 0);
	float3 t39 = (float3)sign(t15);
	float2 t40 = float2(0.666000009 * t14.x * -t39.z, 0.666000009 * t14.y);
	float3 t41 = 0.666000009 * float3(t14.z * t39.x, t14.y, t14.x * t39.y);
	float4 t42 = _t8.Sample(_s5, float3(t40, t37));
	float4 t43 = _t8.Sample(_s5, float3(t41.xy, t37));
	float4 t44 = _t8.Sample(_s5, float3(t41.z, t19, t37));
	float4 t45 = t43 * t18.x + t18.y * t44 + t42 * t18.z;
	float t46 = lerp(lerp(lerp(t45.x, t45.y, t12 > 0 ? 1.0 : 0), t45.z, t12 > 1 ? 1.0 : 0), t45.w, t12 > 2 ? 1.0 : 0);
	float t47 = lerp(t46, 0, t11.x);
	float t48 = lerp(lerp(lerp(t45.x, t45.y, t13 > 0 ? 1.0 : 0), t45.z, t13 > 1 ? 1.0 : 0), t45.w, t13 > 2 ? 1.0 : 0);
	float t49 = (saturate(t34 * (1 - _uCB10_5[t9].w) + (1 - _uCB10_5[t9].z) * t35 + lerp(lerp(t48, 1 - t48, _uCB10_7[t9].z), lerp(t46, 1 - t46, _uCB10_6[t9].x), t34)) * lerp(t10.y * (-t10.x * t34 + t35) + t34 * t10.x, 1, t10.z) + lerp((_uCB10_6[t9].z > 1 ? 1.0 : 0) * (1 - t33.z - t11.y * t33.z) + t33.z * t11.y, 1, _uCB10_6[t9].z > 2 ? 1.0 : 0)) * (t33.y + _pad_cb0[9].y);
	float t50 = lerp(t48, 0, t11.x);
	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float3 t51 = lerp(t24, (t30 * (saturate(abs(6 * frac(0.100000001 * abs(t31) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t32 * lerp(t50 * (_uCB10_2[t9].xyz - _uCB10_1[t9].xyz) + _uCB10_1[t9].xyz, t47 * (_uCB10_0[t9].xyz - _uCB10_3[t9].xyz) + _uCB10_3[t9].xyz, t36), t49);
	float3 t3 = float3(i.texcoord1.x * t22.x + i.texcoord1.y * t22.y + i.texcoord1.z * t23, i.texcoord2.x * t22.x + i.texcoord2.y * t22.y + i.texcoord2.z * t23, i.texcoord3.x * t22.x + i.texcoord3.y * t22.y + i.texcoord3.z * t23);
	float t52 = t33.x;
	float t5 = t33.w;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t6 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t53 = t38 * _pad_cb0[11].x * _uCB10_5[t9].x + _uCB10_4[t9].xyz + saturate(float3(t6 * float2(1, 0.353591293) * _uCB10_7[t9].ww, 0));
	float t54 = 1 - t5;
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	t0 = 7 * t0;
	float t55 = saturate(lerp(t1.x * _uCB4_9.z + t1.y * _uCB4_10.z + t1.z * _uCB4_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t56;
	if (_uCB6_0.x == 1) {
		float3 t57 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t58 = max(0.25 * t57.x * _uCB6_5.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		float2 t59 = t57.yz * _uCB6_5.yz;
		t56 = _t7.Sample(_s1, float3(t58, t59));
	} else {
		t56 = _uCB9_6[t0].w;
	}
	float t61 = _t4.Sample(_s2, i.texcoord6.xy / i.texcoord6.w).x;
	float t62 = lerp(t61, saturate(dot(_uCB2_46, t56)), t55);
	float3 t60 = normalize(t3);
	float3 t63 = reflect(-t4, t60);
	float3 t64 = t62 * _pad_cb0[2].xyz;
	float3 t65;
	if (_uCB6_0.x == 1) {
		float3 t66 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t67 = clamp(0.25 * t66.x * _uCB6_5.x, 0.5 * _uCB6_0.z, -0.5 * _uCB6_0.z + 0.25);
		float2 t68 = t67 + float2(0.25, 0.5);
		float2 t69 = t66.yz * _uCB6_5.yz;
		float4 t70 = _t7.Sample(_s1, float3(t68.x, t69));
		float4 t71 = _t7.Sample(_s1, float3(t68.y, t69));
		float4 t72 = _t7.Sample(_s1, float3(t67, t69));
		t65 = float3(dot(t72, float4(t60, 1)), dot(t70, float4(t60, 1)), dot(t71, float4(t60, 1)));
	} else {
		t65 = float3(dot(_uCB9_0[t0], float4(t60, 1)), dot(_uCB9_1[t0], float4(t60, 1)), dot(_uCB9_2[t0], float4(t60, 1)));
	}
	float3 t73 = max(t65 + i.texcoord4, 0);
	float3 t74;
	if (_uCB5_2.w > 0) {
		float3 t75 = normalize(t63);
		float t76 = min(t75.z > 0 ? (_uCB5_0.z - i.texcoord3.w) / t75.z : (_uCB5_1.z - i.texcoord3.w) / t75.z, min(t75.y > 0 ? (_uCB5_0.y - i.texcoord2.w) / t75.y : (_uCB5_1.y - i.texcoord2.w) / t75.y, t75.x > 0 ? (_uCB5_0.x - i.texcoord1.w) / t75.x : (_uCB5_1.x - i.texcoord1.w) / t75.x));
		t74 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_2.xyz + t75 * t76;
	} else {
		t74 = t63;
	}
	float t77 = 6 * ((-0.699999988 * t54 + 1.70000005) * t54);
	float4 t79 = _t5.SampleLevel(_s0, t74, t77);
	float3 t80 = t79.xyz;
	float t78 = pow(_uCB5_3.w * (t79.w - 1) + 1, _uCB5_3.y) * _uCB5_3.x;
	float3 t81 = t78 * t79.xyz;
	if (_uCB5_1.w < 0.999989986) {
		if (_uCB5_6.w > 0) {
			float3 t82 = normalize(t63);
			float t83 = min(t82.z > 0 ? (_uCB5_4.z - i.texcoord3.w) / t82.z : (_uCB5_5.z - i.texcoord3.w) / t82.z, min(t82.y > 0 ? (_uCB5_4.y - i.texcoord2.w) / t82.y : (_uCB5_5.y - i.texcoord2.w) / t82.y, t82.x > 0 ? (_uCB5_4.x - i.texcoord1.w) / t82.x : (_uCB5_5.x - i.texcoord1.w) / t82.x));
			t63 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_6.xyz + t82 * t83;
		}
		float4 t84 = _t6.SampleLevel(_s0, t63, t77);
		float t85 = pow(_uCB5_7.w * (t84.w - 1) + 1, _uCB5_7.y) * _uCB5_7.x;
		t81 = lerp(t84.xyz * t85, t78 * t80, _uCB5_1.w);
	}
	float t86 = dot(t60, t4);
	float t87 = 1 - abs(t86);
	float t88 = t87 * t87;
	float t89 = t87 * (t88 * t88);
	float t90 = saturate(dot(_pad_cb2[0].xyz, t60));
	float t91 = 1 - t90;
	float t92 = t91 * t91;
	float t93 = max(t54 * t54, 0.00200000009);
	float t94 = 1 / (t93 * t93 + 1);
	float3 t95 = t52 * (t51 - 0.0399999991) + 0.0399999991;
	float3 t96 = t1 * t2 + _pad_cb2[0].xyz;
	float3 t97 = t96 * rsqrt(max(dot(t96, t96), 0.00100000005));
	float t98 = saturate(dot(t60, t97));
	float t99 = (t98 * (t93 * t93) - t98) * t98 + 1;
	float t100 = max(t90 * (3.14159274 * (0.5 / (t90 * lerp(t93, 1, abs(t86)) + abs(t86) * lerp(t93, 1, t90) + 0.00000999999975) * (0.318309873 * (t93 * t93) / (t99 * t99 + 0.000000100000001)))), 0) * (dot(t95, t95) != 0 ? 1.0 : 0);
	float t101 = saturate(dot(_pad_cb2[0].xyz, t97));
	float t102 = t101 * t101;
	float t103 = dot((float2)t102, (float2)t54) - 0.5;
	float t104 = t90 * ((t103 * t89 + 1) * (t103 * (t91 * (t92 * t92)) + 1));
	float t105 = 1 - t101;
	float t106 = t105 * t105;
	float t107 = t105 * (t106 * t106);
	float t108 = -0.959999979 * t52 + 0.959999979;
	float t109 = saturate(t5 - t108 + 1);
	return float4(t108 * t51 * (t64 * t104 + t73) + t64 * t100 * lerp(t95, 1, t107) + t81 * t94 * lerp(t95, t109, t89) + t53, 1);
}
