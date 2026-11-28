float4 _pad_cb0[12];
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _ShimmerColor;
float4 _MetallicRSmoothnessA_ST;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float4 _Time : packoffset(c0);
	float4 _pad_cb1[9] : packoffset(c0);
	float3 _WorldSpaceCameraPos : packoffset(c4);
};

cbuffer UnityLighting : register(b2)
{
	float4 _WorldSpaceLightPos0 : packoffset(c0);
	float4 _pad_cb2[48] : packoffset(c0);
	float4 unity_OcclusionMaskSelector : packoffset(c46);
};

cbuffer UnityReflectionProbes : register(b3)
{
	float4 unity_SpecCube0_BoxMax : packoffset(c0);
	float4 _pad_cb3[8] : packoffset(c0);
	float4 unity_SpecCube0_BoxMin : packoffset(c1);
	float4 unity_SpecCube0_ProbePosition : packoffset(c2);
	float4 unity_SpecCube0_HDR : packoffset(c3);
	float4 unity_SpecCube1_BoxMax : packoffset(c4);
	float4 unity_SpecCube1_BoxMin : packoffset(c5);
	float4 unity_SpecCube1_ProbePosition : packoffset(c6);
	float4 unity_SpecCube1_HDR : packoffset(c7);
};

cbuffer UnityProbeVolume : register(b4)
{
	float4 unity_ProbeVolumeParams : packoffset(c0);
	float4 _pad_cb4[7] : packoffset(c0);
	row_major float4x4 unity_ProbeVolumeWorldToObject : packoffset(c1);
	float3 unity_ProbeVolumeSizeInv : packoffset(c5);
	float3 unity_ProbeVolumeMin : packoffset(c6);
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
Texture3D<float> _t5;
TextureCube<float> _t6;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float texcoord5 : TEXCOORD5;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

float4 main(PS_IN i) : SV_Target
{
	float2 t4 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t5 = t0 * t1;
	float3 t2 = _pad_cb1[4].xyz - i.texcoord4;
	float3 t6 = normalize(t2);
	float2 t3 = 2 * float2(_t0.Sample(_s4, t4).x * _t0.Sample(_s4, t4).w, _t0.Sample(_s4, t4).y) - 1;
	float t7 = sqrt(1 - min(dot(t3, t3), 1));
	float3 t8 = _t1.Sample(_s5, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).xyz;
	float2 t9 = _t2.Sample(_s6, i.texcoord * _uCB0_13.xy + _uCB0_13.zw).xw;
	clip(_t1.Sample(_s5, i.texcoord * _pad_cb0[11].xy + _pad_cb0[11].zw).w - _uCB0_14.x);
	float3 t10 = _pad_cb0[2].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[3].xyz + _pad_cb0[4].xyz * i.texcoord4.z + _pad_cb0[5].xyz;
	float t11 = saturate(lerp(t2.x * _uCB4_9.z + t2.y * _uCB4_10.z + t2.z * _uCB4_11.z, length(i.texcoord4 - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t12;
	if (_uCB5_0.x == 1) {
		float3 t13 = ((_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord4.z + _uCB5_4.xyz : i.texcoord4) - _uCB5_6.xyz) * _uCB5_5.xyz;
		float t14 = max(0.25 * t13.x + 0.75, 0.5 * _uCB5_0.z + 0.75);
		t12 = _t5.Sample(_s0, float3(t14, t13.yz));
	} else {
		t12 = 1;
	}
	t12.x = saturate(dot(_pad_cb2[46], t12));
	float t15;
	if (t11 < 0.990000010) {
		float3 t16 = i.texcoord4 - _pad_cb2[1].xyz;
		float t17 = 1 - (_pad_cb2[2].y / (max(max(abs(t16.z), max(abs(t16.y), abs(t16.x))) - _pad_cb2[2].z, 0.00000999999975) * _pad_cb2[2].w) - _pad_cb2[2].x);
		float t18 = _t6.SampleCmpLevelZero(_s1, t16 + 0.0078125, t17).x;
		float t19 = _t6.SampleCmpLevelZero(_s1, t16 + float3(-0.0078125, -0.0078125, 0.0078125), t17).x;
		float t20 = _t6.SampleCmpLevelZero(_s1, t16 + float3(-0.0078125, 0.0078125, -0.0078125), t17).x;
		float t21 = _t6.SampleCmpLevelZero(_s1, t16 + float3(0.0078125, -0.0078125, -0.0078125), t17).x;
		t15 = lerp(_uCB3_24.x, 1, 0.25 * t18 + 0.25 * t19 + 0.25 * t20 + 0.25 * t21);
	} else {
		t15 = 1;
	}
	float t22 = dot(i.texcoord1.xy, t3) + i.texcoord1.z * t7;
	float t23 = dot(i.texcoord2.xy, t3) + i.texcoord2.z * t7;
	float t24 = dot(i.texcoord3.xy, t3) + i.texcoord3.z * t7;
	float3 t25 = normalize(float3(t22, t23, t24));
	float t26 = dot(t25, t6);
	float t27 = 1 - abs(t26);
	float t28 = t27 * t27;
	float t29 = saturate(dot(t25, t5));
	float t30 = 1 - t29;
	float t31 = t30 * t30;
	float t32 = max((1 - t9.y) * (1 - t9.y), 0.00200000009);
	float3 t33 = t9.x * (t8 - 0.0399999991) + 0.0399999991;
	float3 t34 = t0 * t1 + t6;
	float3 t35 = t34 * rsqrt(max(dot(t34, t34), 0.00100000005));
	float t36 = saturate(dot(t25, t35));
	float t37 = (t36 * (t32 * t32) - t36) * t36 + 1;
	float t38 = (dot(t33, t33) != 0 ? 1.0 : 0) * max(t29 * (3.14159274 * (0.318309873 * (t32 * t32) / (t37 * t37 + 0.000000100000001) * (0.5 / (t29 * lerp(t32, 1, abs(t26)) + abs(t26) * lerp(t32, 1, t29) + 0.00000999999975)))), 0);
	float t39 = saturate(dot(t5, t35));
	float t40 = t39 * t39;
	float t41 = dot((float2)t40, (float2)(1 - t9.y)) - 0.5;
	float t42 = t29 * ((t41 * (t27 * (t28 * t28)) + 1) * (t41 * (t30 * (t31 * t31)) + 1));
	float t43 = 1 - t39;
	float t44 = t43 * t43;
	float t45 = t43 * (t44 * t44);
	float t46 = _t3.Sample(_s3, dot(t10, t10)).x;
	float t47 = lerp(t15, t12.x, t11) * (t46 * _t4.Sample(_s2, t10).w);
	float3 t48 = t47 * _pad_cb0[6].xyz;
	return float4((-0.959999979 * t9.x + 0.959999979) * t8 * (t42 * t48) + t48 * t38 * lerp(t33, 1, t45), 1);
}
