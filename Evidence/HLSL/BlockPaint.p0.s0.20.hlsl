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
	float3 t13 = pow(abs(t12), _pad[9].x);
	float t14 = t13.y + t13.x + t13.z + 0.00000999999975;
	float3 t15 = t13 / t14;
	float t16 = 0.666000009 * t11.z;
	float2 t17 = i.texcoord * _pad[7].xy + _pad[7].zw;
	float2 t18 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t19 = $Globals.Sample(_s2, t18).xyw;
	float2 t20 = 2 * float2(t19.x * t19.z, t19.y) - 1;
	float t21 = sqrt(1 - min(dot(t20, t20), 1));
	float3 t22 = UnityPerCamera.Sample(_s3, t17).xyz;
	float t23 = step(t22.z, t22.y);
	float2 t24 = lerp(t22.zy, t22.yz, t23);
	float t25 = step(t24.x, t22.x);
	float3 t26 = float3(lerp(t24.x, t22.x, t25), lerp(t24.y, t24.y, t25), lerp(t22.x, t24.x, t25));
	float t27 = t26.x - min(t26.y, t26.z);
	float t28 = 0.400000006 * (t27 / (t26.x + 0.000000000100000001)) - 0.429999977;
	float t29 = (t26.z - t26.y) / (6 * t27 + 0.000000000100000001) + lerp(0.666666687 - t23, t23 - 1, t25);
	float t30 = 1.57999992 * (0.600000024 * t26.x + 0.200000003);
	float4 t31 = _t2.Sample(_s5, i.texcoord * _pad[8].xy + _pad[8].zw);
	float t32 = saturate(t31.z);
	float t33 = 1 - t32;
	float t34 = lerp(t32, t31.z, t8.x);
	float t35 = t32 * ((_uCB7_7[t6].x > 3 ? -1.0 : 0.0) + (_uCB7_6[t6].w > 3 ? 1.0 : 0)) + (_uCB7_7[t6].x > 3 ? 1.0 : 0);
	float3 t36 = _t3.Sample(_s6, i.texcoord * _pad[10].xy + _pad[10].zw).xyz;
	float3 t37 = (float3)sign(t12);
	float2 t38 = float2(0.666000009 * t11.x * -t37.z, 0.666000009 * t11.y);
	float3 t39 = 0.666000009 * float3(t11.z * t37.x, t11.y, t11.x * t37.y);
	float4 t40 = _t7.Sample(_s4, float3(t38, t35));
	float4 t41 = _t7.Sample(_s4, float3(t39.xy, t35));
	float4 t42 = _t7.Sample(_s4, float3(t39.z, t16, t35));
	float4 t43 = t41 * t15.x + t15.y * t42 + t40 * t15.z;
	float t44 = lerp(lerp(lerp(t43.x, t43.y, t9 > 0 ? 1.0 : 0), t43.z, t9 > 1 ? 1.0 : 0), t43.w, t9 > 2 ? 1.0 : 0);
	float t45 = lerp(t44, 0, t8.x);
	float t46 = lerp(lerp(lerp(t43.x, t43.y, t10 > 0 ? 1.0 : 0), t43.z, t10 > 1 ? 1.0 : 0), t43.w, t10 > 2 ? 1.0 : 0);
	float t47 = (saturate(t32 * (1 - _uCB7_5[t6].w) + (1 - _uCB7_5[t6].z) * t33 + lerp(_uCB7_7[t6].z * (-2 * t46 + 1) + t46, _uCB7_6[t6].x * (-2 * t44 + 1) + t44, t32)) * lerp(t7.y * (-t7.x * t32 + t33) + t32 * t7.x, 1, t7.z) + lerp((_uCB7_6[t6].z > 1 ? 1.0 : 0) * (1 - t31.z - t8.y * t31.z) + t31.z * t8.y, 1, _uCB7_6[t6].z > 2 ? 1.0 : 0)) * (t31.y + _pad[9].y);
	float t48 = lerp(t46, 0, t8.x);
	float3 t49 = lerp(t22, (t28 * (saturate(abs(6 * frac(0.100000001 * abs(t29) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t30 * lerp(t48 * (_uCB7_2[t6].xyz - _uCB7_1[t6].xyz) + _uCB7_1[t6].xyz, t45 * (_uCB7_0[t6].xyz - _uCB7_3[t6].xyz) + _uCB7_3[t6].xyz, t34), t47);
	float3 t3 = float3(i.texcoord1.x * t20.x + i.texcoord1.y * t20.y + i.texcoord1.z * t21, i.texcoord2.x * t20.x + i.texcoord2.y * t20.y + i.texcoord2.z * t21, i.texcoord3.x * t20.x + i.texcoord3.y * t20.y + i.texcoord3.z * t21);
	float t50 = t31.x;
	float t0 = t31.w;
	float3 t1 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float t51 = 1 - t0;
	float t2 = 1 / length(t1);
	float3 t4 = t1 * t2;
	float t5 = pow(1 - dot(t3, t4), 1.21000004) + 0.300000012;
	float3 t52 = t36 * _pad[11].x * _uCB7_5[t6].x + _uCB7_4[t6].xyz + saturate(float3(t5 * float2(1, 0.353591293) * _uCB7_7[t6].ww, 0));
	clip(UnityPerCamera.Sample(_s3, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	float4 t53;
	if (_uCB4_0.x == 1) {
		float3 t54 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
		float t55 = max(0.25 * t54.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
		float2 t56 = t54.yz * _uCB4_5.yz;
		t53 = _t6.Sample(_s1, float3(t55, t56));
	} else {
		t53 = 1;
	}
	float t58 = saturate(dot(_uCB2_46, t53));
	float3 t57 = normalize(t3);
	float3 t59 = reflect(-t4, t57);
	float3 t60 = t58 * _pad[2].xyz;
	float3 t61;
	if (_pad[2].w > 0) {
		float3 t62 = normalize(t59);
		float t63 = min(t62.z > 0 ? (_pad[0].z - i.texcoord3.w) / t62.z : (_pad[1].z - i.texcoord3.w) / t62.z, min(t62.y > 0 ? (_pad[0].y - i.texcoord2.w) / t62.y : (_pad[1].y - i.texcoord2.w) / t62.y, t62.x > 0 ? (_pad[0].x - i.texcoord1.w) / t62.x : (_pad[1].x - i.texcoord1.w) / t62.x));
		t61 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad[2].xyz + t62 * t63;
	} else {
		t61 = t59;
	}
	float t64 = 6 * ((-0.699999988 * t51 + 1.70000005) * t51);
	float4 t66 = _t4.SampleLevel(_s0, t61, t64);
	float3 t67 = t66.xyz;
	float t65 = pow(_pad[3].w * (t66.w - 1) + 1, _pad[3].y) * _pad[3].x;
	float3 t68 = t65 * t66.xyz;
	if (_pad[1].w < 0.999989986) {
		if (_pad[6].w > 0) {
			float3 t69 = normalize(t59);
			float t70 = min(t69.z > 0 ? (_pad[4].z - i.texcoord3.w) / t69.z : (_pad[5].z - i.texcoord3.w) / t69.z, min(t69.y > 0 ? (_pad[4].y - i.texcoord2.w) / t69.y : (_pad[5].y - i.texcoord2.w) / t69.y, t69.x > 0 ? (_pad[4].x - i.texcoord1.w) / t69.x : (_pad[5].x - i.texcoord1.w) / t69.x));
			t59 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad[6].xyz + t69 * t70;
		}
		float4 t71 = _t5.SampleLevel(_s0, t59, t64);
		float t72 = pow(_pad[7].w * (t71.w - 1) + 1, _pad[7].y) * _pad[7].x;
		t68 = lerp(t71.xyz * t72, t65 * t67, _pad[1].w);
	}
	float t73 = dot(t57, t4);
	float t74 = 1 - abs(t73);
	float t75 = t74 * t74;
	float t76 = t74 * (t75 * t75);
	float t77 = saturate(dot(_pad[0].xyz, t57));
	float t78 = 1 - t77;
	float t79 = t78 * t78;
	float t80 = max(t51 * t51, 0.00200000009);
	float t81 = 1 / (t80 * t80 + 1);
	float3 t82 = t50 * (t49 - 0.0399999991) + 0.0399999991;
	float3 t83 = t1 * t2 + _pad[0].xyz;
	float3 t84 = t83 * rsqrt(max(dot(t83, t83), 0.00100000005));
	float t85 = saturate(dot(t57, t84));
	float t86 = (t85 * (t80 * t80) - t85) * t85 + 1;
	float t87 = max(t77 * (3.14159274 * (0.5 / (t77 * lerp(t80, 1, abs(t73)) + abs(t73) * lerp(t80, 1, t77) + 0.00000999999975) * (0.318309873 * (t80 * t80) / (t86 * t86 + 0.000000100000001)))), 0) * (dot(t82, t82) != 0 ? 1.0 : 0);
	float t88 = saturate(dot(_pad[0].xyz, t84));
	float t89 = t88 * t88;
	float t90 = dot((float2)t89, (float2)t51) - 0.5;
	float t91 = t77 * ((t90 * t76 + 1) * (t90 * (t78 * (t79 * t79)) + 1));
	float t92 = 1 - t88;
	float t93 = t92 * t92;
	float t94 = t92 * (t93 * t93);
	float t95 = -0.959999979 * t50 + 0.959999979;
	float t96 = saturate(t0 - t95 + 1);
	return float4(t95 * t49 * (t91 * t60) + t60 * t87 * lerp(t82, 1, t94) + t68 * t81 * lerp(t82, t96, t76) + t52, 1);
}
