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
	float _pad[23];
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
	float3 texcoord4 : TEXCOORD4;
	nointerpolation uint sv_instanceid : SV_InstanceID;
};

float4 main(VS_IN i) : SV_Target
{
	float2 t7 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float2 t19 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t20 = $Globals.Sample(_s2, t19).xyw;
	float2 t21 = 2 * float2(t20.x * t20.z, t20.y) - 1;
	float t22 = sqrt(1 - min(dot(t21, t21), 1));
	float3 t23 = UnityPerCamera.Sample(_s3, t7).xyz;
	float t24 = step(t23.z, t23.y);
	float2 t25 = lerp(t23.zy, t23.yz, t24);
	float t26 = step(t25.x, t23.x);
	float3 t27 = float3(lerp(t25.x, t23.x, t26), lerp(t25.y, t25.y, t26), lerp(t23.x, t25.x, t26));
	float t28 = t27.x - min(t27.y, t27.z);
	float t29 = 0.400000006 * (t28 / (t27.x + 0.000000000100000001)) - 0.429999977;
	float t30 = (t27.z - t27.y) / (6 * t28 + 0.000000000100000001) + lerp(0.666666687 - t24, t24 - 1, t26);
	float t31 = 1.57999992 * (0.600000024 * t27.x + 0.200000003);
	float4 t32 = _t2.Sample(_s5, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t33 = saturate(t32.z);
	float t34 = 1 - t33;
	float3 t37 = _t3.Sample(_s6, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	int t0 = i.sv_instanceid + asint(_uCB5_0.x);
	int t8 = t0 * 8;
	float3 t9 = _uCB8_5[t8].y > float3(0, 1, 2) ? 1.0 : 0;
	float2 t10 = _uCB8_6[t8].z > float2(0.5, 0) ? 1.0 : 0;
	float t11 = _uCB8_6[t8].w + (_uCB8_6[t8].w > 3 ? -4.0 : 0);
	float t12 = _uCB8_7[t8].x + (_uCB8_7[t8].x > 3 ? -4.0 : 0);
	float3 t13 = _uCB6_4[t8].xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_5[t8].xyz + _uCB6_6[t8].xyz * i.texcoord3.w + _uCB6_7[t8].xyz;
	float3 t14 = _uCB6_4[t8].xyz * i.texcoord1.z + i.texcoord2.z * _uCB6_5[t8].xyz + _uCB6_6[t8].xyz * i.texcoord3.z;
	float3 t15 = pow(abs(t14), _pad[9].x);
	float t16 = t15.y + t15.x + t15.z + 0.00000999999975;
	float3 t17 = t15 / t16;
	float t18 = 0.666000009 * t13.z;
	float t35 = lerp(t33, t32.z, t10.x);
	float t36 = t33 * ((_uCB8_7[t8].x > 3 ? -1.0 : 0.0) + (_uCB8_6[t8].w > 3 ? 1.0 : 0)) + (_uCB8_7[t8].x > 3 ? 1.0 : 0);
	float3 t38 = (float3)sign(t14);
	float2 t39 = float2(0.666000009 * t13.x * -t38.z, 0.666000009 * t13.y);
	float3 t40 = 0.666000009 * float3(t13.z * t38.x, t13.y, t13.x * t38.y);
	float4 t41 = _t7.Sample(_s4, float3(t39, t36));
	float4 t42 = _t7.Sample(_s4, float3(t40.xy, t36));
	float4 t43 = _t7.Sample(_s4, float3(t40.z, t18, t36));
	float4 t44 = t42 * t17.x + t17.y * t43 + t41 * t17.z;
	float t45 = lerp(lerp(lerp(t44.x, t44.y, t11 > 0 ? 1.0 : 0), t44.z, t11 > 1 ? 1.0 : 0), t44.w, t11 > 2 ? 1.0 : 0);
	float t46 = lerp(t45, 0, t10.x);
	float t47 = lerp(lerp(lerp(t44.x, t44.y, t12 > 0 ? 1.0 : 0), t44.z, t12 > 1 ? 1.0 : 0), t44.w, t12 > 2 ? 1.0 : 0);
	float t48 = (saturate(t33 * (1 - _uCB8_5[t8].w) + (1 - _uCB8_5[t8].z) * t34 + lerp(lerp(t47, 1 - t47, _uCB8_7[t8].z), lerp(t45, 1 - t45, _uCB8_6[t8].x), t33)) * lerp(t9.y * (-t9.x * t33 + t34) + t33 * t9.x, 1, t9.z) + lerp((_uCB8_6[t8].z > 1 ? 1.0 : 0) * (1 - t32.z - t10.y * t32.z) + t32.z * t10.y, 1, _uCB8_6[t8].z > 2 ? 1.0 : 0)) * (t32.y + _pad[9].y);
	float t49 = lerp(t47, 0, t10.x);
	float3 t1 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float3 t50 = lerp(t23, (t29 * (saturate(abs(6 * frac(0.100000001 * abs(t30) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t31 * lerp(t49 * (_uCB8_2[t8].xyz - _uCB8_1[t8].xyz) + _uCB8_1[t8].xyz, t46 * (_uCB8_0[t8].xyz - _uCB8_3[t8].xyz) + _uCB8_3[t8].xyz, t35), t48);
	float3 t3 = float3(i.texcoord1.x * t21.x + i.texcoord1.y * t21.y + i.texcoord1.z * t22, i.texcoord2.x * t21.x + i.texcoord2.y * t21.y + i.texcoord2.z * t22, i.texcoord3.x * t21.x + i.texcoord3.y * t21.y + i.texcoord3.z * t22);
	float t51 = t32.x;
	float t5 = t32.w;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t6 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t52 = t37 * _pad[11].x * _uCB8_5[t8].x + _uCB8_4[t8].xyz + saturate(float3(t6 * float2(1, 0.353591293) * _uCB8_7[t8].ww, 0));
	float t53 = 1 - t5;
	clip(UnityPerCamera.Sample(_s3, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	t0 = 7 * t0;
	float4 t54;
	if (_uCB4_0.x == 1) {
		float3 t55 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
		float t56 = max(0.25 * t55.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
		float2 t57 = t55.yz * _uCB4_5.yz;
		t54 = _t6.Sample(_s1, float3(t56, t57));
	} else {
		t54 = _uCB7_6[t0].w;
	}
	float t59 = saturate(dot(_uCB2_46, t54));
	float3 t58 = normalize(t3);
	float3 t60 = reflect(-t4, t58);
	float3 t61 = t59 * _pad[2].xyz;
	float3 t62;
	if (_uCB4_0.x == 1) {
		float3 t63 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
		float t64 = clamp(0.25 * t63.x * _uCB4_5.x, 0.5 * _uCB4_0.z, -0.5 * _uCB4_0.z + 0.25);
		float2 t65 = t64 + float2(0.25, 0.5);
		float2 t66 = t63.yz * _uCB4_5.yz;
		float4 t67 = _t6.Sample(_s1, float3(t65.x, t66));
		float4 t68 = _t6.Sample(_s1, float3(t65.y, t66));
		float4 t69 = _t6.Sample(_s1, float3(t64, t66));
		t62 = float3(dot(t69, float4(t58, 1)), dot(t67, float4(t58, 1)), dot(t68, float4(t58, 1)));
	} else {
		t62 = float3(dot(_uCB7_0[t0], float4(t58, 1)), dot(_uCB7_1[t0], float4(t58, 1)), dot(_uCB7_2[t0], float4(t58, 1)));
	}
	float3 t70 = max(t62 + i.texcoord4, 0);
	float3 t71;
	if (_pad[2].w > 0) {
		float3 t72 = normalize(t60);
		float t73 = min(t72.z > 0 ? (_pad[0].z - i.texcoord3.w) / t72.z : (_pad[1].z - i.texcoord3.w) / t72.z, min(t72.y > 0 ? (_pad[0].y - i.texcoord2.w) / t72.y : (_pad[1].y - i.texcoord2.w) / t72.y, t72.x > 0 ? (_pad[0].x - i.texcoord1.w) / t72.x : (_pad[1].x - i.texcoord1.w) / t72.x));
		t71 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad[2].xyz + t72 * t73;
	} else {
		t71 = t60;
	}
	float t74 = 6 * ((-0.699999988 * t53 + 1.70000005) * t53);
	float4 t76 = _t4.SampleLevel(_s0, t71, t74);
	float3 t77 = t76.xyz;
	float t75 = pow(_pad[3].w * (t76.w - 1) + 1, _pad[3].y) * _pad[3].x;
	float3 t78 = t75 * t76.xyz;
	if (_pad[1].w < 0.999989986) {
		if (_pad[6].w > 0) {
			float3 t79 = normalize(t60);
			float t80 = min(t79.z > 0 ? (_pad[4].z - i.texcoord3.w) / t79.z : (_pad[5].z - i.texcoord3.w) / t79.z, min(t79.y > 0 ? (_pad[4].y - i.texcoord2.w) / t79.y : (_pad[5].y - i.texcoord2.w) / t79.y, t79.x > 0 ? (_pad[4].x - i.texcoord1.w) / t79.x : (_pad[5].x - i.texcoord1.w) / t79.x));
			t60 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad[6].xyz + t79 * t80;
		}
		float4 t81 = _t5.SampleLevel(_s0, t60, t74);
		float t82 = pow(_pad[7].w * (t81.w - 1) + 1, _pad[7].y) * _pad[7].x;
		t78 = lerp(t81.xyz * t82, t75 * t77, _pad[1].w);
	}
	float t83 = dot(t58, t4);
	float t84 = 1 - abs(t83);
	float t85 = t84 * t84;
	float t86 = t84 * (t85 * t85);
	float t87 = saturate(dot(_pad[0].xyz, t58));
	float t88 = 1 - t87;
	float t89 = t88 * t88;
	float t90 = max(t53 * t53, 0.00200000009);
	float t91 = 1 / (t90 * t90 + 1);
	float3 t92 = t51 * (t50 - 0.0399999991) + 0.0399999991;
	float3 t93 = t1 * t2 + _pad[0].xyz;
	float3 t94 = t93 * rsqrt(max(dot(t93, t93), 0.00100000005));
	float t95 = saturate(dot(t58, t94));
	float t96 = (t95 * (t90 * t90) - t95) * t95 + 1;
	float t97 = max(t87 * (3.14159274 * (0.5 / (t87 * lerp(t90, 1, abs(t83)) + abs(t83) * lerp(t90, 1, t87) + 0.00000999999975) * (0.318309873 * (t90 * t90) / (t96 * t96 + 0.000000100000001)))), 0) * (dot(t92, t92) != 0 ? 1.0 : 0);
	float t98 = saturate(dot(_pad[0].xyz, t94));
	float t99 = t98 * t98;
	float t100 = dot((float2)t99, (float2)t53) - 0.5;
	float t101 = t87 * ((t100 * t86 + 1) * (t100 * (t88 * (t89 * t89)) + 1));
	float t102 = 1 - t98;
	float t103 = t102 * t102;
	float t104 = t102 * (t103 * t103);
	float t105 = -0.959999979 * t51 + 0.959999979;
	float t106 = saturate(t5 - t105 + 1);
	return float4(t105 * t50 * (t61 * t101 + t70) + t61 * t97 * lerp(t92, 1, t104) + t78 * t91 * lerp(t92, t106, t86) + t52, 1);
}
