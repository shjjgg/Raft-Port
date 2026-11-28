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
Texture2D<float> _t4;
Texture3D<float> _t5;
Texture2D<float> _t6;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float texcoord5 : TEXCOORD5;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

float4 main(PS_IN i) : SV_Target
{
	float2 t4 = i.texcoord * _uCB0_15.xy + _uCB0_15.zw;
	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t5 = t0 * t1;
	float3 t2 = _pad_cb1[4].xyz - i.texcoord4;
	float3 t6 = normalize(t2);
	float2 t3 = 2 * float2(_t0.Sample(_s4, t4).x * _t0.Sample(_s4, t4).w, _t0.Sample(_s4, t4).y) - 1;
	float t7 = sqrt(1 - min(dot(t3, t3), 1));
	float3 t8 = _t1.Sample(_s5, i.texcoord * _uCB0_16.xy + _uCB0_16.zw).xyz;
	float2 t9 = _t2.Sample(_s6, i.texcoord * _uCB0_18.xy + _uCB0_18.zw).xw;
	clip(_t1.Sample(_s5, i.texcoord * _uCB0_16.xy + _uCB0_16.zw).w - _uCB0_19.x);
	float4 t10 = _pad_cb0[7] * i.texcoord4.x + i.texcoord4.y * _pad_cb0[8] + _pad_cb0[9] * i.texcoord4.z + _pad_cb0[10];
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
		float4 t16 = _uCB3_8 * i.texcoord4.x + i.texcoord4.y * _uCB3_9 + _uCB3_10 * i.texcoord4.z + _uCB3_11;
		float3 t17 = t16.xyz / t16.w;
		float2 t18 = floor(t17.xy * _pad_cb0[6].zw + 0.5);
		float2 t19 = t17.xy * _pad_cb0[6].zw - t18;
		float2 t20 = max(t19, 0);
		float2 t21 = min(t19, 0);
		float2 t22 = t19 + 0.5;
		float2 t23 = t22 * t22;
		float t24 = 0.444440007 * (0.5 * t23.y - t19.y);
		float2 t25 = t18 * _pad_cb0[6].xy;
		float2 t26 = 1 - t19;
		float4 t27 = float4(0.222220004, 0.444440007, 0.222220004, 0.444440007) * float4(t23.y, t19.y + 1 - t20.y * t20.y, t23.x, -t21.y * t21.y + t26.y);
		float2 t28 = float2(t24, t27.y) + t27.wx;
		float2 t29 = (t27.wx / t28 + float2(-1.5, 0.5)) * _pad_cb0[6].y;
		float3 t30 = 0.444440007 * float3(0.5 * t23.x - t19.x, -t21.x * t21.x + t26.x, t19.x + 1 - t20.x * t20.x);
		float2 t31 = float2(t30.y, t27.z) + t30.xz;
		float2 t32 = (float2(t30.y, t27.z) / t31 + float2(-1.5, 0.5)) * _pad_cb0[6].x;
		float t33 = _t6.SampleCmpLevelZero(_s1, t25 + float2(t32.x, t29.x), t17.z).x;
		float t34 = _t6.SampleCmpLevelZero(_s1, t25 + float2(t32.x, t29.y), t17.z).x;
		float t35 = _t6.SampleCmpLevelZero(_s1, t25 + float2(t32.y, t29.x), t17.z).x;
		float t36 = _t6.SampleCmpLevelZero(_s1, t25 + float2(t32.y, t29.y), t17.z).x;
		t15 = lerp(_uCB3_24.x, 1, (t30.y + t30.x) * (t27.w + t24) * t33 + t35 * ((t27.z + t30.z) * t28.x) + t31.x * (t27.x + t27.y) * t34 + t31.y * t28.y * t36);
	} else {
		t15 = 1;
	}
	float t37 = dot(i.texcoord1.xy, t3) + i.texcoord1.z * t7;
	float t38 = dot(i.texcoord2.xy, t3) + i.texcoord2.z * t7;
	float t39 = dot(i.texcoord3.xy, t3) + i.texcoord3.z * t7;
	float3 t40 = normalize(float3(t37, t38, t39));
	float t41 = dot(t40, t6);
	float t42 = 1 - abs(t41);
	float t43 = t42 * t42;
	float t44 = saturate(dot(t40, t5));
	float t45 = 1 - t44;
	float t46 = t45 * t45;
	float t47 = max((1 - t9.y) * (1 - t9.y), 0.00200000009);
	float3 t48 = t9.x * (t8 - 0.0399999991) + 0.0399999991;
	float3 t49 = t0 * t1 + t6;
	float3 t50 = t49 * rsqrt(max(dot(t49, t49), 0.00100000005));
	float t51 = saturate(dot(t40, t50));
	float t52 = (t51 * (t47 * t47) - t51) * t51 + 1;
	float t53 = (dot(t48, t48) != 0 ? 1.0 : 0) * max(t44 * (3.14159274 * (0.318309873 * (t47 * t47) / (t52 * t52 + 0.000000100000001) * (0.5 / (t44 * lerp(t47, 1, abs(t41)) + abs(t41) * lerp(t47, 1, t44) + 0.00000999999975)))), 0);
	float t54 = saturate(dot(t5, t50));
	float t55 = t54 * t54;
	float t56 = dot((float2)t55, (float2)(1 - t9.y)) - 0.5;
	float t57 = t44 * ((t56 * (t42 * (t43 * t43)) + 1) * (t56 * (t45 * (t46 * t46)) + 1));
	float t58 = 1 - t54;
	float t59 = t58 * t58;
	float t60 = t58 * (t59 * t59);
	float t61 = _t3.Sample(_s2, t10.xy / t10.w + 0.5).w;
	float t62 = _t4.Sample(_s3, dot(t10.xyz, t10.xyz)).x;
	float t63 = lerp(t15, t12.x, t11) * ((t10.z > 0 ? 1.0 : 0) * t61 * t62);
	float3 t64 = t63 * _pad_cb0[11].xyz;
	return float4((-0.959999979 * t9.x + 0.959999979) * t8 * (t57 * t64) + t64 * t53 * lerp(t48, 1, t60), 1);
}
