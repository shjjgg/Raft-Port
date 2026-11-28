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
	float4 _pad_cb3[23] : packoffset(c0);
	row_major float4x4 unity_MatrixV : packoffset(c9);
	row_major float4x4 unity_MatrixVP : packoffset(c17);
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
SamplerState _s5;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture2D<float> _t3;
TextureCube<float> _t4;
TextureCube<float> _t5;
Texture3D<float> _t6;

struct VS_IN
{
	float2 texcoord : TEXCOORD;
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float3 texcoord5 : TEXCOORD5;
	float4 texcoord7 : TEXCOORD7;
	nointerpolation uint sv_instanceid : SV_InstanceID;
};

float4 main(VS_IN i) : SV_Target
{
	float t8 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
	float2 t10 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	int t11 = i.sv_instanceid + asint(_uCB7_0.x);
	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t0 = 2 * float2(_t0.Sample(_s3, t10).x * _t0.Sample(_s3, t10).w, _t0.Sample(_s3, t10).y) - 1;
	float t12 = sqrt(1 - min(dot(t0, t0), 1));
	float3 t13 = _t1.Sample(_s4, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	float2 t14 = _t2.Sample(_s5, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
	float t2 = 1 / length(t1);
	float t5 = t1.x * t2;
	float t4 = t1.y * t2;
	float t3 = t1.z * t2;
	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
	float t7 = t6 * t6 * t6;
	float3 t15 = t7 * (t8 * (t9 * _pad_cb0[8].xyz)) * i.color.z;
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	int t16 = 7 * t11;
	float t17 = saturate(lerp(t1.x * _uCB4_9.z + t1.y * _uCB4_10.z + t1.z * _uCB4_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t18;
	if (_uCB6_0.x == 1) {
		float3 t19 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t20 = max(0.25 * t19.x * _uCB6_5.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		float2 t21 = t19.yz * _uCB6_5.yz;
		t18 = _t6.Sample(_s1, float3(t20, t21));
	} else {
		t18 = _uCB8_6[t16].w;
	}
	float t24 = dot(i.texcoord1.xyz, float3(t0, t12));
	float t25 = dot(i.texcoord2.xyz, float3(t0, t12));
	float t26 = dot(i.texcoord3.xyz, float3(t0, t12));
	float t28 = 1 - t14.y;
	float3 t22 = normalize(float3(t24, t25, t26));
	float3 t29 = reflect(-float3(t5, t4, t3), t22);
	float2 t23 = i.texcoord7.xy / i.texcoord7.w;
	float t27 = lerp(_t3.Sample(_s2, t23).x, saturate(dot(_uCB2_46, t18)), t17);
	float3 t30 = t27 * _pad_cb0[2].xyz;
	float3 t31;
	if (_uCB6_0.x == 1) {
		float3 t32 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t33 = clamp(0.25 * t32.x * _uCB6_5.x, 0.5 * _uCB6_0.z, -0.5 * _uCB6_0.z + 0.25);
		float2 t34 = t33 + float2(0.25, 0.5);
		float2 t35 = t32.yz * _uCB6_5.yz;
		float4 t36 = _t6.Sample(_s1, float3(t34.x, t35));
		float4 t37 = _t6.Sample(_s1, float3(t34.y, t35));
		float4 t38 = _t6.Sample(_s1, float3(t33, t35));
		t31 = float3(dot(t38, float4(t22, 1)), dot(t36, float4(t22, 1)), dot(t37, float4(t22, 1)));
	} else {
		t31 = float3(dot(_uCB8_0[t16], float4(t22, 1)), dot(_uCB8_1[t16], float4(t22, 1)), dot(_uCB8_2[t16], float4(t22, 1)));
	}
	float3 t39 = max(t31 + i.texcoord5, 0);
	float3 t40;
	if (_uCB5_2.w > 0) {
		float3 t41 = normalize(t29);
		float t42 = min(t41.z > 0 ? (_uCB5_0.z - i.texcoord3.w) / t41.z : (_uCB5_1.z - i.texcoord3.w) / t41.z, min(t41.y > 0 ? (_uCB5_0.y - i.texcoord2.w) / t41.y : (_uCB5_1.y - i.texcoord2.w) / t41.y, t41.x > 0 ? (_uCB5_0.x - i.texcoord1.w) / t41.x : (_uCB5_1.x - i.texcoord1.w) / t41.x));
		t40 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_2.xyz + t41 * t42;
	} else {
		t40 = t29;
	}
	float t43 = 6 * ((-0.699999988 * t28 + 1.70000005) * t28);
	float4 t45 = _t4.SampleLevel(_s0, t40, t43);
	float3 t46 = t45.xyz;
	float t44 = pow(_uCB5_3.w * (t45.w - 1) + 1, _uCB5_3.y) * _uCB5_3.x;
	float3 t47 = t44 * t45.xyz;
	if (_uCB5_1.w < 0.999989986) {
		if (_uCB5_6.w > 0) {
			float3 t48 = normalize(t29);
			float t49 = min(t48.z > 0 ? (_uCB5_4.z - i.texcoord3.w) / t48.z : (_uCB5_5.z - i.texcoord3.w) / t48.z, min(t48.y > 0 ? (_uCB5_4.y - i.texcoord2.w) / t48.y : (_uCB5_5.y - i.texcoord2.w) / t48.y, t48.x > 0 ? (_uCB5_4.x - i.texcoord1.w) / t48.x : (_uCB5_5.x - i.texcoord1.w) / t48.x));
			t29 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_6.xyz + t48 * t49;
		}
		float4 t50 = _t5.SampleLevel(_s0, t29, t43);
		float t51 = pow(_uCB5_7.w * (t50.w - 1) + 1, _uCB5_7.y) * _uCB5_7.x;
		t47 = lerp(t50.xyz * t51, t44 * t46, _uCB5_1.w);
	}
	float t52 = t22.x * t5 + t22.y * t4 + t22.z * t3;
	float t53 = 1 - abs(t52);
	float t54 = t53 * t53;
	float t55 = t53 * (t54 * t54);
	float t56 = saturate(dot(_pad_cb2[0].xyz, t22));
	float t57 = 1 - t56;
	float t58 = t57 * t57;
	float t59 = max(t28 * t28, 0.00200000009);
	float t60 = 1 / (t59 * t59 + 1);
	float3 t61 = t14.x * (t13 - 0.0399999991) + 0.0399999991;
	float3 t62 = t1 * t2 + _pad_cb2[0].xyz;
	float3 t63 = t62 * rsqrt(max(dot(t62, t62), 0.00100000005));
	float t64 = saturate(dot(t22, t63));
	float t65 = (t64 * (t59 * t59) - t64) * t64 + 1;
	float t66 = max(t56 * (3.14159274 * (0.5 / (t56 * lerp(t59, 1, abs(t52)) + abs(t52) * lerp(t59, 1, t56) + 0.00000999999975) * (0.318309873 * (t59 * t59) / (t65 * t65 + 0.000000100000001)))), 0) * (dot(t61, t61) != 0 ? 1.0 : 0);
	float t67 = saturate(dot(_pad_cb2[0].xyz, t63));
	float t68 = t67 * (2 * t67) * t28 - 0.5;
	float t69 = t56 * ((t68 * t55 + 1) * (t68 * (t57 * (t58 * t58)) + 1));
	float t70 = 1 - t67;
	float t71 = t70 * t70;
	float t72 = t70 * (t71 * t71);
	float2 t73 = t14 * float2(-0.959999979, 1) + float2(0.959999979, 0);
	float t74 = saturate(t73.y - t73.x + 1);
	return float4(t73.x * t13 * (t30 * t69 + t39) + t30 * t66 * lerp(t61, 1, t72) + t47 * t60 * lerp(t61, t74, t55) + t15 * _uCB9_0[t11].z, 1);
}
