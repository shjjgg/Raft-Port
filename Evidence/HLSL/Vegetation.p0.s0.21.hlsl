float4 _pad_cb0[12];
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
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
TextureCube<float> _t3;
TextureCube<float> _t4;
Texture3D<float> _t5;

struct VS_IN
{
	float2 texcoord : TEXCOORD;
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float3 texcoord5 : TEXCOORD5;
	nointerpolation uint sv_instanceid : SV_InstanceID;
};

float4 main(VS_IN i) : SV_Target
{
	float t8 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
	float2 t10 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	int t11 = i.sv_instanceid + asint(_uCB5_0.x);
	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t0 = 2 * float2(_t0.Sample(_s2, t10).x * _t0.Sample(_s2, t10).w, _t0.Sample(_s2, t10).y) - 1;
	float t12 = sqrt(1 - min(dot(t0, t0), 1));
	float3 t13 = _t1.Sample(_s3, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	float2 t14 = _t2.Sample(_s4, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
	float t2 = 1 / length(t1);
	float t5 = t1.x * t2;
	float t4 = t1.y * t2;
	float t3 = t1.z * t2;
	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
	float t7 = t6 * t6 * t6;
	float3 t15 = t7 * (t8 * (t9 * _pad_cb0[8].xyz)) * i.color.z;
	clip(_t1.Sample(_s3, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	int t16 = 7 * t11;
	float4 t17;
	if (_uCB4_0.x == 1) {
		float3 t18 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
		float t19 = max(0.25 * t18.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
		float2 t20 = t18.yz * _uCB4_5.yz;
		t17 = _t5.Sample(_s1, float3(t19, t20));
	} else {
		t17 = _uCB6_6[t16].w;
	}
	float t22 = dot(i.texcoord1.xyz, float3(t0, t12));
	float t23 = dot(i.texcoord2.xyz, float3(t0, t12));
	float t24 = dot(i.texcoord3.xyz, float3(t0, t12));
	float t25 = saturate(dot(_uCB2_46, t17));
	float t26 = 1 - t14.y;
	float3 t21 = normalize(float3(t22, t23, t24));
	float3 t27 = reflect(-float3(t5, t4, t3), t21);
	float3 t28 = t25 * _pad_cb0[2].xyz;
	float3 t29;
	if (_uCB4_0.x == 1) {
		float3 t30 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
		float t31 = clamp(0.5 * _uCB4_0.z, 0.25 * t30.x * _uCB4_5.x, -0.5 * _uCB4_0.z + 0.25);
		float2 t32 = t31 + float2(0.25, 0.5);
		float2 t33 = t30.yz * _uCB4_5.yz;
		float4 t34 = _t5.Sample(_s1, float3(t32.x, t33));
		float4 t35 = _t5.Sample(_s1, float3(t32.y, t33));
		float4 t36 = _t5.Sample(_s1, float3(t31, t33));
		t29 = float3(dot(t36, float4(t21, 1)), dot(t34, float4(t21, 1)), dot(t35, float4(t21, 1)));
	} else {
		t29 = float3(dot(_uCB6_0[t16], float4(t21, 1)), dot(_uCB6_1[t16], float4(t21, 1)), dot(_uCB6_2[t16], float4(t21, 1)));
	}
	float3 t37 = max(t29 + i.texcoord5, 0);
	float3 t38;
	if (_pad_cb3[2].w > 0) {
		float3 t39 = normalize(t27);
		float t40 = min(t39.z > 0 ? (_pad_cb3[0].z - i.texcoord3.w) / t39.z : (_pad_cb3[1].z - i.texcoord3.w) / t39.z, min(t39.y > 0 ? (_pad_cb3[0].y - i.texcoord2.w) / t39.y : (_pad_cb3[1].y - i.texcoord2.w) / t39.y, t39.x > 0 ? (_pad_cb3[0].x - i.texcoord1.w) / t39.x : (_pad_cb3[1].x - i.texcoord1.w) / t39.x));
		t38 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t39 * t40;
	} else {
		t38 = t27;
	}
	float t41 = 6 * ((-0.699999988 * t26 + 1.70000005) * t26);
	float4 t43 = _t3.SampleLevel(_s0, t38, t41);
	float3 t44 = t43.xyz;
	float t42 = pow(_pad_cb3[3].w * (t43.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
	float3 t45 = t42 * t43.xyz;
	if (_pad_cb3[1].w < 0.999989986) {
		if (_pad_cb3[6].w > 0) {
			float3 t46 = normalize(t27);
			float t47 = min(t46.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t46.z : (_pad_cb3[5].z - i.texcoord3.w) / t46.z, min(t46.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t46.y : (_pad_cb3[5].y - i.texcoord2.w) / t46.y, t46.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t46.x : (_pad_cb3[5].x - i.texcoord1.w) / t46.x));
			t27 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t46 * t47;
		}
		float4 t48 = _t4.SampleLevel(_s0, t27, t41);
		float t49 = pow(_pad_cb3[7].w * (t48.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
		t45 = lerp(t48.xyz * t49, t42 * t44, _pad_cb3[1].w);
	}
	float t50 = t21.x * t5 + t21.y * t4 + t21.z * t3;
	float t51 = 1 - abs(t50);
	float t52 = t51 * t51;
	float t53 = t51 * (t52 * t52);
	float t54 = saturate(dot(_pad_cb2[0].xyz, t21));
	float t55 = 1 - t54;
	float t56 = t55 * t55;
	float t57 = max(t26 * t26, 0.00200000009);
	float t58 = 1 / (t57 * t57 + 1);
	float3 t59 = t14.x * (t13 - 0.0399999991) + 0.0399999991;
	float3 t60 = t1 * t2 + _pad_cb2[0].xyz;
	float3 t61 = t60 * rsqrt(max(dot(t60, t60), 0.00100000005));
	float t62 = saturate(dot(t21, t61));
	float t63 = (t62 * (t57 * t57) - t62) * t62 + 1;
	float t64 = max(t54 * (3.14159274 * (0.5 / (t54 * lerp(t57, 1, abs(t50)) + abs(t50) * lerp(t57, 1, t54) + 0.00000999999975) * (0.318309873 * (t57 * t57) / (t63 * t63 + 0.000000100000001)))), 0) * (dot(t59, t59) != 0 ? 1.0 : 0);
	float t65 = saturate(dot(_pad_cb2[0].xyz, t61));
	float t66 = t65 * (2 * t65) * t26 - 0.5;
	float t67 = t54 * ((t66 * t53 + 1) * (t66 * (t55 * (t56 * t56)) + 1));
	float t68 = 1 - t65;
	float t69 = t68 * t68;
	float t70 = t68 * (t69 * t69);
	float2 t71 = t14 * float2(-0.959999979, 1) + float2(0.959999979, 0);
	float t72 = saturate(1 - t71.x + t71.y);
	return float4(t71.x * t13 * (t28 * t67 + t37) + t28 * t64 * lerp(t59, 1, t70) + t45 * t58 * lerp(t59, t72, t53) + t15 * _uCB7_0[t11].z, 1);
}
