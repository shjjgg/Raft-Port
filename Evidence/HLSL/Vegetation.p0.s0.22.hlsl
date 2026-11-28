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
	float t16 = saturate(lerp(t1.x * _uCB4_9.z + t1.y * _uCB4_10.z + t1.z * _uCB4_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t17;
	if (_uCB6_0.x == 1) {
		float3 t18 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t19 = max(0.25 * t18.x * _uCB6_5.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		float2 t20 = t18.yz * _uCB6_5.yz;
		t17 = _t6.Sample(_s1, float3(t19, t20));
	} else {
		t17 = 1;
	}
	float t22 = dot(i.texcoord1.xyz, float3(t0, t12));
	float t23 = dot(i.texcoord2.xyz, float3(t0, t12));
	float t24 = dot(i.texcoord3.xyz, float3(t0, t12));
	t0 = normalize(float3(t22, t23, t24)).xy;
	t12 = normalize(float3(t22, t23, t24)).z;
	float t26 = 1 - t14.y;
	float3 t27 = reflect(-float3(t5, t4, t3), float3(t0, t12));
	float2 t21 = i.texcoord7.xy / i.texcoord7.w;
	float t25 = lerp(_t3.Sample(_s2, t21).x, saturate(dot(_uCB2_46, t17)), t16);
	float3 t28 = t25 * _pad_cb0[2].xyz;
	float3 t29;
	if (_uCB5_2.w > 0) {
		float3 t30 = normalize(t27);
		float t31 = min(t30.z > 0 ? (_uCB5_0.z - i.texcoord3.w) / t30.z : (_uCB5_1.z - i.texcoord3.w) / t30.z, min(t30.y > 0 ? (_uCB5_0.y - i.texcoord2.w) / t30.y : (_uCB5_1.y - i.texcoord2.w) / t30.y, t30.x > 0 ? (_uCB5_0.x - i.texcoord1.w) / t30.x : (_uCB5_1.x - i.texcoord1.w) / t30.x));
		t29 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_2.xyz + t30 * t31;
	} else {
		t29 = t27;
	}
	float t32 = 6 * ((-0.699999988 * t26 + 1.70000005) * t26);
	float4 t34 = _t4.SampleLevel(_s0, t29, t32);
	float3 t35 = t34.xyz;
	float t33 = pow(_uCB5_3.w * (t34.w - 1) + 1, _uCB5_3.y) * _uCB5_3.x;
	float3 t36 = t33 * t34.xyz;
	if (_uCB5_1.w < 0.999989986) {
		if (_uCB5_6.w > 0) {
			float3 t37 = normalize(t27);
			float t38 = min(t37.z > 0 ? (_uCB5_4.z - i.texcoord3.w) / t37.z : (_uCB5_5.z - i.texcoord3.w) / t37.z, min(t37.y > 0 ? (_uCB5_4.y - i.texcoord2.w) / t37.y : (_uCB5_5.y - i.texcoord2.w) / t37.y, t37.x > 0 ? (_uCB5_4.x - i.texcoord1.w) / t37.x : (_uCB5_5.x - i.texcoord1.w) / t37.x));
			t27 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_6.xyz + t37 * t38;
		}
		float4 t39 = _t5.SampleLevel(_s0, t27, t32);
		float t40 = pow(_uCB5_7.w * (t39.w - 1) + 1, _uCB5_7.y) * _uCB5_7.x;
		t36 = lerp(t39.xyz * t40, t33 * t35, _uCB5_1.w);
	}
	float t41 = t0.x * t5 + t0.y * t4 + t12 * t3;
	float t42 = 1 - abs(t41);
	float t43 = t42 * t42;
	float t44 = t42 * (t43 * t43);
	float t45 = saturate(dot(_pad_cb2[0].xyz, float3(t0, t12)));
	float t46 = 1 - t45;
	float t47 = t46 * t46;
	float t48 = max(t26 * t26, 0.00200000009);
	float t49 = 1 / (t48 * t48 + 1);
	float3 t50 = t14.x * (t13 - 0.0399999991) + 0.0399999991;
	float3 t51 = t1 * t2 + _pad_cb2[0].xyz;
	float3 t52 = t51 * rsqrt(max(dot(t51, t51), 0.00100000005));
	float t53 = saturate(dot(float3(t0, t12), t52));
	float t54 = (t53 * (t48 * t48) - t53) * t53 + 1;
	float t55 = max(t45 * (3.14159274 * (0.5 / (t45 * lerp(t48, 1, abs(t41)) + abs(t41) * lerp(t48, 1, t45) + 0.00000999999975) * (0.318309873 * (t48 * t48) / (t54 * t54 + 0.000000100000001)))), 0) * (dot(t50, t50) != 0 ? 1.0 : 0);
	float t56 = saturate(dot(_pad_cb2[0].xyz, t52));
	float t57 = t56 * (2 * t56) * t26 - 0.5;
	float t58 = t45 * ((t57 * t44 + 1) * (t57 * (t46 * (t47 * t47)) + 1));
	float t59 = 1 - t56;
	float t60 = t59 * t59;
	float t61 = t59 * (t60 * t60);
	float2 t62 = t14 * float2(-0.959999979, 1) + float2(0.959999979, 0);
	float t63 = saturate(t62.y - t62.x + 1);
	return float4(t62.x * t13 * (t58 * t28) + t28 * t55 * lerp(t50, 1, t61) + t36 * t49 * lerp(t50, t63, t44) + t15 * _uCB8_0[t11].z, 1);
}
