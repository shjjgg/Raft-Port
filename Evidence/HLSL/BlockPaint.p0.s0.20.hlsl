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
	float4 _pad_cb3[23];
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
SamplerState _s5;
SamplerState _s6;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture2D<float> _t3;
TextureCube<float> _t4;
TextureCube<float> _t5;
Texture3D<float> _t6;
Texture2DArray<float> _t7;

struct VS_IN
{
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	nointerpolation uint sv_instanceid : SV_InstanceID;
};

float4 main(VS_IN i) : SV_Target
{
	int t6 = (i.sv_instanceid + asint(_uCB5_0.x)) * 8;
	float3 t7 = _uCB7_5[t6].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t8 = _uCB7_6[t6].z > float2(0.5, 0) ? 1.0 : 0;
	float t9 = _uCB7_6[t6].w + (_uCB7_6[t6].w > 3 ? -4.0 : 0);
	float t10 = _uCB7_7[t6].x + (_uCB7_7[t6].x > 3 ? -4.0 : 0);
	float3 t11 = _uCB6_4[t6].xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_5[t6].xyz + _uCB6_6[t6].xyz * i.texcoord3.w + _uCB6_7[t6].xyz;
	float3 t12 = _uCB6_4[t6].xyz * i.texcoord1.z + i.texcoord2.z * _uCB6_5[t6].xyz + _uCB6_6[t6].xyz * i.texcoord3.z;
	float3 t13 = pow(abs(t12), _pad_cb0[9].x);
	float t14 = t13.y + t13.x + t13.z + 0.00000999999975;
	float3 t15 = t13 / t14;
	float t16 = 0.666000009 * t11.z;
	float2 t17 = i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw;
	float2 t18 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float2 t19 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t20 = _t0.Sample(_s2, t19).xyw;
	float2 t21 = 2 * float2(t20.x * t20.z, t20.y) - 1;
	float t22 = sqrt(1 - min(dot(t21, t21), 1));
	float3 t23 = _t1.Sample(_s3, t17).xyz;
	float t24 = step(t23.z, t23.y);
	float2 t25 = lerp(t23.zy, t23.yz, t24);
	float t26 = step(t25.x, t23.x);
	float3 t27 = float3(lerp(t25.x, t23.x, t26), lerp(t25.y, t25.y, t26), lerp(t23.x, t25.x, t26));
	float t28 = t27.x - min(t27.y, t27.z);
	float t29 = 0.400000006 * (t28 / (t27.x + 0.000000000100000001)) - 0.429999977;
	float t30 = (t27.z - t27.y) / (6 * t28 + 0.000000000100000001) + lerp(0.666666687 - t24, t24 - 1, t26);
	float t31 = 1.57999992 * (0.600000024 * t27.x + 0.200000003);
	float4 t32 = _t2.Sample(_s5, t18);
	float t33 = saturate(t32.z);
	float t34 = 1 - t33;
	float t35 = lerp(t33, t32.z, t8.x);
	float t36 = t33 * ((_uCB7_7[t6].x > 3 ? -1.0 : 0.0) + (_uCB7_6[t6].w > 3 ? 1.0 : 0)) + (_uCB7_7[t6].x > 3 ? 1.0 : 0);
	float3 t37 = _t3.Sample(_s6, i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw).xyz;
	float3 t38 = (float3)sign(t12);
	float2 t39 = float2(0.666000009 * t11.x * -t38.z, 0.666000009 * t11.y);
	float3 t40 = 0.666000009 * float3(t11.z * t38.x, t11.y, t11.x * t38.y);
	float4 t41 = _t7.Sample(_s4, float3(t39, t36));
	float4 t42 = _t7.Sample(_s4, float3(t40.xy, t36));
	float4 t43 = _t7.Sample(_s4, float3(t40.z, t16, t36));
	float4 t44 = t42 * t15.x + t15.y * t43 + t41 * t15.z;
	float t45 = lerp(lerp(lerp(t44.x, t44.y, t9 > 0 ? 1.0 : 0), t44.z, t9 > 1 ? 1.0 : 0), t44.w, t9 > 2 ? 1.0 : 0);
	float t46 = lerp(t45, 0, t8.x);
	float t47 = lerp(lerp(lerp(t44.x, t44.y, t10 > 0 ? 1.0 : 0), t44.z, t10 > 1 ? 1.0 : 0), t44.w, t10 > 2 ? 1.0 : 0);
	float t48 = (saturate(t33 * (1 - _uCB7_5[t6].w) + (1 - _uCB7_5[t6].z) * t34 + lerp(_uCB7_7[t6].z * (-2 * t47 + 1) + t47, _uCB7_6[t6].x * (-2 * t45 + 1) + t45, t33)) * lerp(t7.y * (-t7.x * t33 + t34) + t33 * t7.x, 1, t7.z) + lerp((_uCB7_6[t6].z > 1 ? 1.0 : 0) * (1 - t32.z - t8.y * t32.z) + t32.z * t8.y, 1, _uCB7_6[t6].z > 2 ? 1.0 : 0)) * (t32.y + _pad_cb0[9].y);
	float t49 = lerp(t47, 0, t8.x);
	float3 t50 = lerp(t23, (t29 * (saturate(abs(6 * frac(0.100000001 * abs(t30) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t31 * lerp(t49 * (_uCB7_2[t6].xyz - _uCB7_1[t6].xyz) + _uCB7_1[t6].xyz, t46 * (_uCB7_0[t6].xyz - _uCB7_3[t6].xyz) + _uCB7_3[t6].xyz, t35), t48);
	float3 t3 = float3(i.texcoord1.x * t21.x + i.texcoord1.y * t21.y + i.texcoord1.z * t22, i.texcoord2.x * t21.x + i.texcoord2.y * t21.y + i.texcoord2.z * t22, i.texcoord3.x * t21.x + i.texcoord3.y * t21.y + i.texcoord3.z * t22);
	float t51 = t32.x;
	float t0 = t32.w;
	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t52 = 1 - t0;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t5 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t53 = t37 * _pad_cb0[11].x * _uCB7_5[t6].x + _uCB7_4[t6].xyz + saturate(float3(t5 * float2(1, 0.353591293) * _uCB7_7[t6].ww, 0));
	clip(_t1.Sample(_s3, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	float4 t54;
	if (_uCB4_0.x == 1) {
		float3 t55 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
		float t56 = max(0.25 * t55.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
		float2 t57 = t55.yz * _uCB4_5.yz;
		t54 = _t6.Sample(_s1, float3(t56, t57));
	} else {
		t54 = 1;
	}
	float t59 = saturate(dot(_uCB2_46, t54));
	float3 t58 = normalize(t3);
	float3 t60 = reflect(-t4, t58);
	float3 t61 = t59 * _pad_cb0[2].xyz;
	float3 t62;
	if (_pad_cb3[2].w > 0) {
		float3 t63 = normalize(t60);
		float t64 = min(t63.z > 0 ? (_pad_cb3[0].z - i.texcoord3.w) / t63.z : (_pad_cb3[1].z - i.texcoord3.w) / t63.z, min(t63.y > 0 ? (_pad_cb3[0].y - i.texcoord2.w) / t63.y : (_pad_cb3[1].y - i.texcoord2.w) / t63.y, t63.x > 0 ? (_pad_cb3[0].x - i.texcoord1.w) / t63.x : (_pad_cb3[1].x - i.texcoord1.w) / t63.x));
		t62 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t63 * t64;
	} else {
		t62 = t60;
	}
	float t65 = 6 * ((-0.699999988 * t52 + 1.70000005) * t52);
	float4 t67 = _t4.SampleLevel(_s0, t62, t65);
	float3 t68 = t67.xyz;
	float t66 = pow(_pad_cb3[3].w * (t67.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
	float3 t69 = t66 * t67.xyz;
	if (_pad_cb3[1].w < 0.999989986) {
		if (_pad_cb3[6].w > 0) {
			float3 t70 = normalize(t60);
			float t71 = min(t70.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t70.z : (_pad_cb3[5].z - i.texcoord3.w) / t70.z, min(t70.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t70.y : (_pad_cb3[5].y - i.texcoord2.w) / t70.y, t70.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t70.x : (_pad_cb3[5].x - i.texcoord1.w) / t70.x));
			t60 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t70 * t71;
		}
		float4 t72 = _t5.SampleLevel(_s0, t60, t65);
		float t73 = pow(_pad_cb3[7].w * (t72.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
		t69 = lerp(t72.xyz * t73, t66 * t68, _pad_cb3[1].w);
	}
	float t74 = dot(t58, t4);
	float t75 = 1 - abs(t74);
	float t76 = t75 * t75;
	float t77 = t75 * (t76 * t76);
	float t78 = saturate(dot(_pad_cb2[0].xyz, t58));
	float t79 = 1 - t78;
	float t80 = t79 * t79;
	float t81 = max(t52 * t52, 0.00200000009);
	float t82 = 1 / (t81 * t81 + 1);
	float3 t83 = t51 * (t50 - 0.0399999991) + 0.0399999991;
	float3 t84 = t1 * t2 + _pad_cb2[0].xyz;
	float3 t85 = t84 * rsqrt(max(dot(t84, t84), 0.00100000005));
	float t86 = saturate(dot(t58, t85));
	float t87 = (t86 * (t81 * t81) - t86) * t86 + 1;
	float t88 = max(t78 * (3.14159274 * (0.5 / (t78 * lerp(t81, 1, abs(t74)) + abs(t74) * lerp(t81, 1, t78) + 0.00000999999975) * (0.318309873 * (t81 * t81) / (t87 * t87 + 0.000000100000001)))), 0) * (dot(t83, t83) != 0 ? 1.0 : 0);
	float t89 = saturate(dot(_pad_cb2[0].xyz, t85));
	float t90 = t89 * t89;
	float t91 = dot((float2)t90, (float2)t52) - 0.5;
	float t92 = t78 * ((t91 * t77 + 1) * (t91 * (t79 * (t80 * t80)) + 1));
	float t93 = 1 - t89;
	float t94 = t93 * t93;
	float t95 = t93 * (t94 * t94);
	float t96 = -0.959999979 * t51 + 0.959999979;
	float t97 = saturate(t0 - t96 + 1);
	return float4(t96 * t50 * (t92 * t61) + t61 * t88 * lerp(t83, 1, t95) + t69 * t82 * lerp(t83, t97, t77) + t53, 1);
}
