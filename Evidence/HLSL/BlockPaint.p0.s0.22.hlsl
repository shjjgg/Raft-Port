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
	float3 t13 = pow(abs(t12), _pad_cb0[9].x);
	float t14 = t13.y + t13.x + t13.z + 0.00000999999975;
	float3 t15 = t13 / t14;
	float t16 = 0.666000009 * t11.z;
	float2 t17 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
	float2 t18 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float2 t19 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t20 = _t0.Sample(_s3, t19).xyw;
	float2 t21 = 2 * float2(t20.x * t20.z, t20.y) - 1;
	float t22 = sqrt(1 - min(dot(t21, t21), 1));
	float3 t23 = _t1.Sample(_s4, t17).xyz;
	float t24 = step(t23.z, t23.y);
	float2 t25 = lerp(t23.zy, t23.yz, t24);
	float t26 = step(t25.x, t23.x);
	float3 t27 = float3(lerp(t25.x, t23.x, t26), lerp(t25.y, t25.y, t26), lerp(t23.x, t25.x, t26));
	float t28 = t27.x - min(t27.y, t27.z);
	float t29 = 0.400000006 * (t28 / (t27.x + 0.000000000100000001)) - 0.429999977;
	float t30 = (t27.z - t27.y) / (6 * t28 + 0.000000000100000001) + lerp(0.666666687 - t24, t24 - 1, t26);
	float t31 = 1.57999992 * (0.600000024 * t27.x + 0.200000003);
	float4 t32 = _t2.Sample(_s6, t18);
	float t33 = saturate(t32.z);
	float t34 = 1 - t33;
	float t35 = lerp(t33, t32.z, t8.x);
	float t36 = t33 * ((_uCB9_7[t6].x > 3 ? -1.0 : 0.0) + (_uCB9_6[t6].w > 3 ? 1.0 : 0)) + (_uCB9_7[t6].x > 3 ? 1.0 : 0);
	float3 t37 = _t3.Sample(_s7, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
	float3 t38 = (float3)sign(t12);
	float2 t39 = float2(0.666000009 * t11.x * -t38.z, 0.666000009 * t11.y);
	float3 t40 = 0.666000009 * float3(t11.z * t38.x, t11.y, t11.x * t38.y);
	float4 t41 = _t8.Sample(_s5, float3(t39, t36));
	float4 t42 = _t8.Sample(_s5, float3(t40.xy, t36));
	float4 t43 = _t8.Sample(_s5, float3(t40.z, t16, t36));
	float4 t44 = t42 * t15.x + t15.y * t43 + t41 * t15.z;
	float t45 = lerp(lerp(lerp(t44.x, t44.y, t9 > 0 ? 1.0 : 0), t44.z, t9 > 1 ? 1.0 : 0), t44.w, t9 > 2 ? 1.0 : 0);
	float t46 = lerp(t45, 0, t8.x);
	float t47 = lerp(lerp(lerp(t44.x, t44.y, t10 > 0 ? 1.0 : 0), t44.z, t10 > 1 ? 1.0 : 0), t44.w, t10 > 2 ? 1.0 : 0);
	float t48 = (saturate(t33 * (1 - _uCB9_5[t6].w) + (1 - _uCB9_5[t6].z) * t34 + lerp(_uCB9_7[t6].z * (-2 * t47 + 1) + t47, _uCB9_6[t6].x * (-2 * t45 + 1) + t45, t33)) * lerp(t7.y * (-t7.x * t33 + t34) + t33 * t7.x, 1, t7.z) + lerp((_uCB9_6[t6].z > 1 ? 1.0 : 0) * (1 - t32.z - t8.y * t32.z) + t32.z * t8.y, 1, _uCB9_6[t6].z > 2 ? 1.0 : 0)) * (t32.y + _pad_cb0[9].y);
	float t49 = lerp(t47, 0, t8.x);
	float3 t50 = lerp(t23, (t29 * (saturate(abs(6 * frac(0.100000001 * abs(t30) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t31 * lerp(t49 * (_uCB9_2[t6].xyz - _uCB9_1[t6].xyz) + _uCB9_1[t6].xyz, t46 * (_uCB9_0[t6].xyz - _uCB9_3[t6].xyz) + _uCB9_3[t6].xyz, t35), t48);
	float3 t3 = float3(i.texcoord1.x * t21.x + i.texcoord1.y * t21.y + i.texcoord1.z * t22, i.texcoord2.x * t21.x + i.texcoord2.y * t21.y + i.texcoord2.z * t22, i.texcoord3.x * t21.x + i.texcoord3.y * t21.y + i.texcoord3.z * t22);
	float t51 = t32.x;
	float t0 = t32.w;
	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t52 = 1 - t0;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t5 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t53 = t37 * _pad_cb0[11].x * _uCB9_5[t6].x + _uCB9_4[t6].xyz + saturate(float3(t5 * float2(1, 0.353591293) * _uCB9_7[t6].ww, 0));
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	float t54 = saturate(lerp(t1.x * _uCB4_9.z + t1.y * _uCB4_10.z + t1.z * _uCB4_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t55;
	if (_uCB6_0.x == 1) {
		float3 t56 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t57 = max(0.25 * t56.x * _uCB6_5.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		float2 t58 = t56.yz * _uCB6_5.yz;
		t55 = _t7.Sample(_s1, float3(t57, t58));
	} else {
		t55 = 1;
	}
	float t60 = _t4.Sample(_s2, i.texcoord6.xy / i.texcoord6.w).x;
	float t61 = lerp(t60, saturate(dot(_uCB2_46, t55)), t54);
	float3 t59 = normalize(t3);
	float3 t62 = reflect(-t4, t59);
	float3 t63 = t61 * _pad_cb0[2].xyz;
	float3 t64;
	if (_uCB5_2.w > 0) {
		float3 t65 = normalize(t62);
		float t66 = min(t65.z > 0 ? (_uCB5_0.z - i.texcoord3.w) / t65.z : (_uCB5_1.z - i.texcoord3.w) / t65.z, min(t65.y > 0 ? (_uCB5_0.y - i.texcoord2.w) / t65.y : (_uCB5_1.y - i.texcoord2.w) / t65.y, t65.x > 0 ? (_uCB5_0.x - i.texcoord1.w) / t65.x : (_uCB5_1.x - i.texcoord1.w) / t65.x));
		t64 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_2.xyz + t65 * t66;
	} else {
		t64 = t62;
	}
	float t67 = 6 * ((-0.699999988 * t52 + 1.70000005) * t52);
	float4 t69 = _t5.SampleLevel(_s0, t64, t67);
	float3 t70 = t69.xyz;
	float t68 = pow(_uCB5_3.w * (t69.w - 1) + 1, _uCB5_3.y) * _uCB5_3.x;
	float3 t71 = t68 * t69.xyz;
	if (_uCB5_1.w < 0.999989986) {
		if (_uCB5_6.w > 0) {
			float3 t72 = normalize(t62);
			float t73 = min(t72.z > 0 ? (_uCB5_4.z - i.texcoord3.w) / t72.z : (_uCB5_5.z - i.texcoord3.w) / t72.z, min(t72.y > 0 ? (_uCB5_4.y - i.texcoord2.w) / t72.y : (_uCB5_5.y - i.texcoord2.w) / t72.y, t72.x > 0 ? (_uCB5_4.x - i.texcoord1.w) / t72.x : (_uCB5_5.x - i.texcoord1.w) / t72.x));
			t62 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_6.xyz + t72 * t73;
		}
		float4 t74 = _t6.SampleLevel(_s0, t62, t67);
		float t75 = pow(_uCB5_7.w * (t74.w - 1) + 1, _uCB5_7.y) * _uCB5_7.x;
		t71 = lerp(t74.xyz * t75, t68 * t70, _uCB5_1.w);
	}
	float t76 = dot(t59, t4);
	float t77 = 1 - abs(t76);
	float t78 = t77 * t77;
	float t79 = t77 * (t78 * t78);
	float t80 = saturate(dot(_pad_cb2[0].xyz, t59));
	float t81 = 1 - t80;
	float t82 = t81 * t81;
	float t83 = max(t52 * t52, 0.00200000009);
	float t84 = 1 / (t83 * t83 + 1);
	float3 t85 = t51 * (t50 - 0.0399999991) + 0.0399999991;
	float3 t86 = t1 * t2 + _pad_cb2[0].xyz;
	float3 t87 = t86 * rsqrt(max(dot(t86, t86), 0.00100000005));
	float t88 = saturate(dot(t59, t87));
	float t89 = (t88 * (t83 * t83) - t88) * t88 + 1;
	float t90 = max(t80 * (3.14159274 * (0.5 / (t80 * lerp(t83, 1, abs(t76)) + abs(t76) * lerp(t83, 1, t80) + 0.00000999999975) * (0.318309873 * (t83 * t83) / (t89 * t89 + 0.000000100000001)))), 0) * (dot(t85, t85) != 0 ? 1.0 : 0);
	float t91 = saturate(dot(_pad_cb2[0].xyz, t87));
	float t92 = t91 * t91;
	float t93 = dot((float2)t92, (float2)t52) - 0.5;
	float t94 = t80 * ((t93 * t79 + 1) * (t93 * (t81 * (t82 * t82)) + 1));
	float t95 = 1 - t91;
	float t96 = t95 * t95;
	float t97 = t95 * (t96 * t96);
	float t98 = -0.959999979 * t51 + 0.959999979;
	float t99 = saturate(t0 - t98 + 1);
	return float4(t98 * t50 * (t94 * t63) + t63 * t90 * lerp(t85, 1, t97) + t71 * t84 * lerp(t85, t99, t79) + t53, 1);
}
