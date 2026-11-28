float _pad[12];
float _LightColor0;
float _Normal_ST;
float _Diffuse_ST;
float _ShimmerColor;
float _MetallicRSmoothnessA_ST;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float _Time : packoffset(c0);
	float _pad[9] : packoffset(c0);
	float _WorldSpaceCameraPos : packoffset(c4);
};

cbuffer UnityLighting : register(b2)
{
	float _WorldSpaceLightPos0 : packoffset(c0);
	float _pad[48] : packoffset(c0);
	float unity_OcclusionMaskSelector : packoffset(c46);
};

cbuffer UnityReflectionProbes : register(b3)
{
	float unity_SpecCube0_BoxMax : packoffset(c0);
	float _pad[8] : packoffset(c0);
	float unity_SpecCube0_BoxMin : packoffset(c1);
	float unity_SpecCube0_ProbePosition : packoffset(c2);
	float unity_SpecCube0_HDR : packoffset(c3);
	float unity_SpecCube1_BoxMax : packoffset(c4);
	float unity_SpecCube1_BoxMin : packoffset(c5);
	float unity_SpecCube1_ProbePosition : packoffset(c6);
	float unity_SpecCube1_HDR : packoffset(c7);
};

cbuffer UnityProbeVolume : register(b4)
{
	float unity_ProbeVolumeParams : packoffset(c0);
	float _pad[7] : packoffset(c0);
	float unity_ProbeVolumeWorldToObject : packoffset(c1);
	float unity_ProbeVolumeSizeInv : packoffset(c5);
	float unity_ProbeVolumeMin : packoffset(c6);
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
SamplerState _s5;
Texture2D<float> $Globals;
Texture2D<float> UnityPerCamera;
Texture2D<float> UnityLighting;
Texture2D<float> _t3;
Texture2D<float> _t4;
Texture3D<float> _t5;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float texcoord5 : TEXCOORD5;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float2 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

float4 main(PS_IN i) : SV_Target
{
	float2 t3 = i.texcoord * _pad[10].xy + _pad[10].zw;
	float3 t0 = _pad[4].xyz - i.texcoord4;
	float t1 = 1 / length(t0);
	float3 t4 = t0 * t1;
	float2 t2 = 2 * float2($Globals.Sample(_s3, t3).x * $Globals.Sample(_s3, t3).w, $Globals.Sample(_s3, t3).y) - 1;
	float t5 = sqrt(1 - min(dot(t2, t2), 1));
	float3 t6 = UnityPerCamera.Sample(_s4, i.texcoord * _pad[11].xy + _pad[11].zw).xyz;
	float2 t7 = UnityLighting.Sample(_s5, i.texcoord * _uCB0_13.xy + _uCB0_13.zw).xw;
	clip(UnityPerCamera.Sample(_s4, i.texcoord * _pad[11].xy + _pad[11].zw).w - _uCB0_14.x);
	float2 t8 = _pad[2].xy * i.texcoord4.x + i.texcoord4.y * _pad[3].xy + _pad[4].xy * i.texcoord4.z + _pad[5].xy;
	float t9 = saturate(lerp(t0.x * _uCB4_9.z + t0.y * _uCB4_10.z + t0.z * _uCB4_11.z, length(i.texcoord4 - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t10;
	if (_uCB5_0.x == 1) {
		float3 t11 = ((_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord4.z + _uCB5_4.xyz : i.texcoord4) - _uCB5_6.xyz) * _uCB5_5.xyz;
		float t12 = max(0.25 * t11.x + 0.75, 0.5 * _uCB5_0.z + 0.75);
		t10 = _t5.Sample(_s0, float3(t12, t11.yz));
	} else {
		t10 = 1;
	}
	float t13 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t5;
	float t14 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t5;
	float t15 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t5;
	float3 t16 = normalize(float3(t13, t14, t15));
	float t17 = dot(t16, t4);
	float t18 = 1 - abs(t17);
	float t19 = t18 * t18;
	float t20 = saturate(dot(_WorldSpaceLightPos0.xyz, t16));
	float t21 = 1 - t20;
	float t22 = t21 * t21;
	float t23 = max((1 - t7.y) * (1 - t7.y), 0.00200000009);
	float3 t24 = t7.x * (t6 - 0.0399999991) + 0.0399999991;
	float3 t25 = t0 * t1 + _WorldSpaceLightPos0.xyz;
	float3 t26 = t25 * rsqrt(max(dot(t25, t25), 0.00100000005));
	float t27 = saturate(dot(t16, t26));
	float t28 = (t27 * (t23 * t23) - t27) * t27 + 1;
	float t29 = (dot(t24, t24) != 0 ? 1.0 : 0) * max(t20 * (3.14159274 * (0.318309873 * (t23 * t23) / (t28 * t28 + 0.000000100000001) * (0.5 / (t20 * lerp(t23, 1, abs(t17)) + abs(t17) * lerp(t23, 1, t20) + 0.00000999999975)))), 0);
	float t30 = saturate(dot(_WorldSpaceLightPos0.xyz, t26));
	float t31 = t30 * t30;
	float t32 = dot((float2)t31, (float2)(1 - t7.y)) - 0.5;
	float t33 = t20 * ((t32 * (t18 * (t19 * t19)) + 1) * (t32 * (t21 * (t22 * t22)) + 1));
	float t34 = 1 - t30;
	float t35 = t34 * t34;
	float t36 = t34 * (t35 * t35);
	float t37 = _t3.Sample(_s1, i.texcoord7.xy / i.texcoord7.w).x;
	float t38 = lerp(t37, saturate(dot(_pad[46], t10)), t9) * _t4.Sample(_s2, t8).w;
	float3 t39 = t38 * _pad[6].xyz;
	return float4((-0.959999979 * t7.x + 0.959999979) * t6 * (t33 * t39) + t39 * t29 * lerp(t24, 1, t36), 1);
}
