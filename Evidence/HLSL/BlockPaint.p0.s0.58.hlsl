float4 _pad_cb0[13];
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _MetallicRPaintMaskGSmoothnessA_ST;
float _TriplanarFalloff;
float _PaintMaskOverride;
float4 _Emission_ST;
float _EmissionMultiplier;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float4 _pad_cb1[9] : packoffset(c0);
	float3 _WorldSpaceCameraPos : packoffset(c4);
};

cbuffer UnityLighting : register(b2)
{
	float4 _WorldSpaceLightPos0 : packoffset(c0);
	float4 _pad_cb2[48] : packoffset(c0);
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

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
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

	float3 t0 = _t1.Sample(_s1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	clip(_t1.Sample(_s1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	float3 t1 = _pad_cb2[4].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb2[5].xyz + _pad_cb2[6].xyz * i.texcoord3.w + _pad_cb2[7].xyz;
	float3 t2 = _pad_cb2[4].xyz * i.texcoord1.z + i.texcoord2.z * _pad_cb2[5].xyz + _pad_cb2[6].xyz * i.texcoord3.z;
	float3 t3 = pow(abs(t2), _pad_cb0[9].x);
	float t4 = t3.y + t3.x + t3.z + 0.00000999999975;
	float3 t5 = t3 / t4;
	float t6 = 0.666000009 * t1.z;
	float2 t7 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
	float3 t8 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t9 = i.texcoord * _pad_cb0[10].xy + _pad_cb0[10].zw;
	float t10 = _pad_cb3[7].x + (_pad_cb3[7].x > 3 ? -4.0 : 0);
	float2 t11 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t12 = _t0.Sample(_s0, t11).xyw;
	float2 t13 = 2 * float2(t12.x * t12.z, t12.y) - 1;
	float t14 = sqrt(1 - min(dot(t13, t13), 1));
	float t15 = i.texcoord1.x * t13.x + i.texcoord1.y * t13.y + i.texcoord1.z * t14;
	float t16 = i.texcoord2.x * t13.x + i.texcoord2.y * t13.y + i.texcoord2.z * t14;
	float t17 = i.texcoord3.x * t13.x + i.texcoord3.y * t13.y + i.texcoord3.z * t14;
	float t18 = pow(1 - (t15 * normalize(t8).x + t16 * normalize(t8).y + t17 * normalize(t8).z), 1.21000004) + 0.300000012;
	float t19 = step(t0.z, t0.y);
	float t20 = lerp(t0.z, t0.y, t19);
	float t21 = step(t20, t0.x);
	float t22 = lerp(t0.y, t0.z, t19);
	float t23 = lerp(t20, t0.x, t21);
	float t24 = t23 - min(lerp(t22, t22, t21), lerp(t0.x, t20, t21));
	float t25 = 0.400000006 * (t24 / (t23 + 0.000000000100000001)) - 0.429999977;
	float t26 = (lerp(t0.x, t20, t21) - lerp(t22, t22, t21)) / (6 * t24 + 0.000000000100000001) + lerp(0.666666687 - t19, t19 - 1, t21);
	float t27 = 1.57999992 * (0.600000024 * t23 + 0.200000003);
	float2 t28 = _pad_cb3[6].wz > float2(3, 0) ? float2(-4, 1) : 0;
	float2 t29 = float2(_pad_cb3[6].z > 0.5, t28.x);
	float t30 = t29.y + _pad_cb3[6].w;
	float t31 = _pad_cb3[5].y > 0 ? 1.0 : 0;
	float3 t32 = _t2.Sample(_s3, t7).xyz;
	float t33 = -0.959999979 * t32.x + 0.959999979;
	float t34 = saturate(t32.z);
	float t35 = 1 - t34;
	float t36 = lerp(t34, t32.z, t29.x);
	float t37 = t34 * ((_pad_cb3[7].x > 3 ? -1.0 : 0.0) + (_pad_cb3[6].w > 3 ? 1.0 : 0)) + (_pad_cb3[7].x > 3 ? 1.0 : 0);
	float3 t38 = normalize(float3(t15, t16, t17));
	float3 t39 = (float3)sign(t2);
	float2 t40 = float2(-t39.z, 0.666000009) * (t1.xy * float2(0.666000009, 1));
	float3 t41 = 0.666000009 * float3(t39.x * t1.z, t1.y, t39.y * t1.x);
	float4 t42 = _t4.Sample(_s2, float3(t40, t37));
	float4 t43 = _t4.Sample(_s2, float3(t41.xy, t37));
	float4 t44 = _t4.Sample(_s2, float3(t41.z, t6, t37));
	float4 t45 = t43 * t5.x + t5.y * t44 + t42 * t5.z;
	float t46 = lerp(lerp(lerp(t45.x, t45.y, t30 > 0 ? 1.0 : 0), t45.z, t30 > 1 ? 1.0 : 0), t45.w, t30 > 2 ? 1.0 : 0);
	float t47 = lerp(t46, 0, t29.x);
	float t48 = lerp(lerp(lerp(t45.x, t45.y, t10 > 0 ? 1.0 : 0), t45.z, t10 > 1 ? 1.0 : 0), t45.w, t10 > 2 ? 1.0 : 0);
	float t49 = (t32.y + _pad_cb0[9].y) * (saturate(t34 * (1 - _pad_cb3[5].w) + (1 - _pad_cb3[5].z) * t35 + lerp(lerp(t48, 1 - t48, _pad_cb3[7].z), lerp(t46, 1 - t46, _pad_cb3[6].x), t34)) * lerp((_pad_cb3[5].y > 1 ? 1.0 : 0) * (-t31 * t34 + t35) + t34 * t31, 1, _pad_cb3[5].y > 2 ? 1.0 : 0) + lerp((_pad_cb3[6].z > 1 ? 1.0 : 0) * (1 - t32.z - t28.y * t32.z) + t32.z * t28.y, 1, _pad_cb3[6].z > 2 ? 1.0 : 0));
	float t50 = lerp(t48, 0, t29.x);
	float3 t51 = lerp(t0, (t25 * (saturate(abs(6 * frac(0.100000001 * abs(t26) + float3(2.04500008, 1.71166670, 1.37833333)) - 3) - 1) - 1) + 1) * t27 * lerp(lerp(_pad_cb3[1].xyz, _pad_cb3[2].xyz, t50), lerp(_pad_cb3[3].xyz, unity_SpecCube0_BoxMax.xyz, t47), t36), t49);
	float3 t52 = _t3.Sample(_s4, t9).xyz * _pad_cb0[11].x * _pad_cb3[5].x + _pad_cb3[4].xyz;
	o.sv_target = float4(t33 * t51, 1);
	o.sv_target1 = float4(t32.x * (t51 - 0.0399999991) + 0.0399999991, _t2.Sample(_s3, t7).w);
	o.sv_target2 = float4(0.5 * t38 + 0.5, 1);
	o.sv_target3 = float4(exp2(-(saturate(t18 * _pad_cb3[7].w) + t52.x)), exp2(-(saturate(0.353591293 * (t18 * _pad_cb3[7].w)) + t52.y)), exp2(-(saturate(0) + t52.z)), 1);

	return o;
}
