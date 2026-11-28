float _pad[13];
float _LightColor0;
float _Normal_ST;
float _Diffuse_ST;
float _MetallicRPaintMaskGSmoothnessA_ST;
float _TriplanarFalloff;
float _PaintMaskOverride;
float _Emission_ST;
float _EmissionMultiplier;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float _pad[9] : packoffset(c0);
	float _WorldSpaceCameraPos : packoffset(c4);
};

cbuffer UnityLighting : register(b2)
{
	float _WorldSpaceLightPos0 : packoffset(c0);
	float _pad[48] : packoffset(c0);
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

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
Texture2D<float> $Globals;
Texture2D<float> UnityPerCamera;
Texture2D<float> UnityLighting;
Texture2D<float> _t3;
Texture2DArray<float> _t4;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord5 : TEXCOORD5;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	float3 t0 = UnityPerCamera.Sample(_s1, i.texcoord * _pad[7].xy + _pad[7].zw).xyz;
	clip(UnityPerCamera.Sample(_s1, i.texcoord * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	float3 t1 = _pad[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad[5].xyz + _pad[6].xyz * i.texcoord3.w + _pad[7].xyz;
	float3 t2 = _pad[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad[5].xyz + _pad[6].xyz * i.texcoord3.z;
	float3 t3 = pow(abs(t2), _pad[9].x);
	float t4 = t3.y + t3.x + t3.z + 0.00000999999975;
	float3 t5 = t3 / t4;
	float t6 = 0.666000009 * t1.z;
	float2 t7 = i.texcoord * _pad[8].xy + _pad[8].zw;
	float3 t8 = _pad[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t9 = i.texcoord * _pad[10].xy + _pad[10].zw;
	float t10 = _pad[7].x + (_pad[7].x > 3 ? -4.0 : 0);
	float2 t11 = i.texcoord * _pad[6].xy + _pad[6].zw;
	float3 t12 = $Globals.Sample(_s0, t11).xyw;
	float2 t13 = 2 * float2(t12.x * t12.z, t12.y) - 1;
	float t14 = sqrt(1 - min(dot(t13, t13), 1));
	float t15 = i.texcoord1.x * t13.x + i.texcoord1.y * t13.y + i.texcoord1.z * t14;
	float t16 = i.texcoord2.x * t13.x + i.texcoord2.y * t13.y + i.texcoord2.z * t14;
	float t17 = i.texcoord3.x * t13.x + i.texcoord3.y * t13.y + i.texcoord3.z * t14;
	float t18 = pow(1 - (t15 * normalize(t8).x + t16 * normalize(t8).y + t17 * normalize(t8).z), 1.21000004) + 0.300000012;
	float2 t19 = _pad[6].zw > float2(0.5, 3) ? float2(1, -4) : 0;
	float t20 = t19.y + _pad[6].w;
	float t21 = step(t0.z, t0.y);
	float t22 = lerp(t0.z, t0.y, t21);
	float t23 = step(t22, t0.x);
	float t24 = lerp(t0.y, t0.z, t21);
	float t25 = lerp(t22, t0.x, t23);
	float t26 = t25 - min(lerp(t24, t24, t23), lerp(t0.x, t22, t23));
	float t27 = 0.400000006 * (t26 / (t25 + 0.000000000100000001)) - 0.429999977;
	float t28 = (lerp(t0.x, t22, t23) - lerp(t24, t24, t23)) / (6 * t26 + 0.000000000100000001) + lerp(0.666666687 - t21, t21 - 1, t23);
	float t29 = 1.57999992 * (0.600000024 * t25 + 0.200000003);
	float3 t30 = UnityLighting.Sample(_s3, t7).xyz;
	float t31 = -0.959999979 * t30.x + 0.959999979;
	float t32 = saturate(t30.z);
	float t33 = 1 - t32;
	float t34 = lerp(t32, t30.z, t19.x);
	float t35 = t32 * ((_pad[7].x > 3 ? -1.0 : 0.0) + (_pad[6].w > 3 ? 1.0 : 0)) + (_pad[7].x > 3 ? 1.0 : 0);
	float3 t36 = normalize(float3(t15, t16, t17));
	float3 t37 = (float3)sign(t2);
	float2 t38 = float2(-t37.z, 0.666000009) * (t1.xy * float2(0.666000009, 1));
	float3 t39 = 0.666000009 * float3(t37.x * t1.z, t1.y, t37.y * t1.x);
	float4 t40 = _t4.Sample(_s2, float3(t38, t35));
	float4 t41 = _t4.Sample(_s2, float3(t39.xy, t35));
	float4 t42 = _t4.Sample(_s2, float3(t39.z, t6, t35));
	float4 t43 = t41 * t5.x + t5.y * t42 + t40 * t5.z;
	float t44 = lerp(lerp(lerp(t43.x, t43.y, t20 > 0 ? 1.0 : 0), t43.z, t20 > 1 ? 1.0 : 0), t43.w, t20 > 2 ? 1.0 : 0);
	float t45 = lerp(t44, 0, t19.x);
	float t46 = lerp(lerp(lerp(t43.x, t43.y, t10 > 0 ? 1.0 : 0), t43.z, t10 > 1 ? 1.0 : 0), t43.w, t10 > 2 ? 1.0 : 0);
	float t47 = (t30.y + _pad[9].y) * (saturate(t32 * (1 - _pad[5].w) + (1 - _pad[5].z) * t33 + lerp(lerp(t46, 1 - t46, _pad[7].z), lerp(t44, 1 - t44, _pad[6].x), t32)) * lerp((_pad[5].y > 1 ? 1.0 : 0) * (-(_pad[5].y > 0 ? 1.0 : 0) * t32 + t33) + t32 * (_pad[5].y > 0 ? 1.0 : 0), 1, _pad[5].y > 2 ? 1.0 : 0) + lerp((_pad[6].z > 1 ? 1.0 : 0) * (1 - t30.z - (_pad[6].z > 0 ? 1.0 : 0) * t30.z) + t30.z * (_pad[6].z > 0 ? 1.0 : 0), 1, _pad[6].z > 2 ? 1.0 : 0));
	float t48 = lerp(t46, 0, t19.x);
	float3 t49 = lerp(t0, (t27 * (saturate(abs(6 * frac(0.100000001 * abs(t28) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t29 * lerp(lerp(_pad[1].xyz, _pad[2].xyz, t48), lerp(_pad[3].xyz, unity_SpecCube0_BoxMax.xyz, t45), t34), t47);
	float3 t50 = _t3.Sample(_s4, t9).xyz * _pad[11].x * _pad[5].x + _pad[4].xyz;
	o.sv_target = float4(t31 * t49, 1);
	o.sv_target1 = float4(t30.x * (t49 - 0.0399999991) + 0.0399999991, UnityLighting.Sample(_s3, t7).w);
	o.sv_target2 = float4(0.5 * t36 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(saturate(t18 * _pad[7].w) + t50.x)), exp2(-(saturate(0.353591293 * (t18 * _pad[7].w)) + t50.y)), exp2(-(saturate(0) + t50.z)), 1);

	return o;
}
