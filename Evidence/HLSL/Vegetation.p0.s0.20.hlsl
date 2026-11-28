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
	float4 t16;
	if (_uCB4_0.x == 1) {
		float3 t17 = (_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
		float t18 = max(0.25 * t17.x * _uCB4_5.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
		float2 t19 = t17.yz * _uCB4_5.yz;
		t16 = _t5.Sample(_s1, float3(t18, t19));
	} else {
		t16 = 1;
	}
	float t20 = dot(i.texcoord1.xyz, float3(t0, t12));
	float t21 = dot(i.texcoord2.xyz, float3(t0, t12));
	float t22 = dot(i.texcoord3.xyz, float3(t0, t12));
	float t23 = saturate(dot(_uCB2_46, t16));
	t0 = normalize(float3(t20, t21, t22)).xy;
	t12 = normalize(float3(t20, t21, t22)).z;
	float t24 = 1 - t14.y;
	float3 t25 = reflect(-float3(t5, t4, t3), float3(t0, t12));
	float3 t26 = t23 * _pad_cb0[2].xyz;
	float3 t27;
	if (_pad_cb3[2].w > 0) {
		float3 t28 = normalize(t25);
		float t29 = min(t28.z > 0 ? (_pad_cb3[0].z - i.texcoord3.w) / t28.z : (_pad_cb3[1].z - i.texcoord3.w) / t28.z, min(t28.y > 0 ? (_pad_cb3[0].y - i.texcoord2.w) / t28.y : (_pad_cb3[1].y - i.texcoord2.w) / t28.y, t28.x > 0 ? (_pad_cb3[0].x - i.texcoord1.w) / t28.x : (_pad_cb3[1].x - i.texcoord1.w) / t28.x));
		t27 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t28 * t29;
	} else {
		t27 = t25;
	}
	float t30 = 6 * ((-0.699999988 * t24 + 1.70000005) * t24);
	float4 t32 = _t3.SampleLevel(_s0, t27, t30);
	float3 t33 = t32.xyz;
	float t31 = pow(_pad_cb3[3].w * (t32.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
	float3 t34 = t31 * t32.xyz;
	if (_pad_cb3[1].w < 0.999989986) {
		if (_pad_cb3[6].w > 0) {
			float3 t35 = normalize(t25);
			float t36 = min(t35.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t35.z : (_pad_cb3[5].z - i.texcoord3.w) / t35.z, min(t35.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t35.y : (_pad_cb3[5].y - i.texcoord2.w) / t35.y, t35.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t35.x : (_pad_cb3[5].x - i.texcoord1.w) / t35.x));
			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t35 * t36;
		}
		float4 t37 = _t4.SampleLevel(_s0, t25, t30);
		float t38 = pow(_pad_cb3[7].w * (t37.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
		t34 = lerp(t37.xyz * t38, t31 * t33, _pad_cb3[1].w);
	}
	float t39 = t0.x * t5 + t0.y * t4 + t12 * t3;
	float t40 = 1 - abs(t39);
	float t41 = t40 * t40;
	float t42 = t40 * (t41 * t41);
	float t43 = saturate(dot(_pad_cb2[0].xyz, float3(t0, t12)));
	float t44 = 1 - t43;
	float t45 = t44 * t44;
	float t46 = max(t24 * t24, 0.00200000009);
	float t47 = 1 / (t46 * t46 + 1);
	float3 t48 = t14.x * (t13 - 0.0399999991) + 0.0399999991;
	float3 t49 = t1 * t2 + _pad_cb2[0].xyz;
	float3 t50 = t49 * rsqrt(max(dot(t49, t49), 0.00100000005));
	float t51 = saturate(dot(float3(t0, t12), t50));
	float t52 = (t51 * (t46 * t46) - t51) * t51 + 1;
	float t53 = max(t43 * (3.14159274 * (0.5 / (t43 * lerp(t46, 1, abs(t39)) + abs(t39) * lerp(t46, 1, t43) + 0.00000999999975) * (0.318309873 * (t46 * t46) / (t52 * t52 + 0.000000100000001)))), 0) * (dot(t48, t48) != 0 ? 1.0 : 0);
	float t54 = saturate(dot(_pad_cb2[0].xyz, t50));
	float t55 = t54 * (2 * t54) * t24 - 0.5;
	float t56 = t43 * ((t55 * t42 + 1) * (t55 * (t44 * (t45 * t45)) + 1));
	float t57 = 1 - t54;
	float t58 = t57 * t57;
	float t59 = t57 * (t58 * t58);
	float2 t60 = t14 * float2(-0.959999979, 1) + float2(0.959999979, 0);
	float t61 = saturate(1 - t60.x + t60.y);
	return float4(t60.x * t13 * (t56 * t26) + t26 * t53 * lerp(t48, 1, t59) + t34 * t47 * lerp(t48, t61, t42) + t15 * _uCB6_0[t11].z, 1);
}
