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

cbuffer UnityProbeVolume : register(b4)
{
	float unity_ProbeVolumeParams : packoffset(c0);
	float _pad[7] : packoffset(c0);
};

struct PS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	uint sv_instanceid : SV_InstanceID;
};

struct PS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
	uint sv_instanceid : SV_InstanceID;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	int t0 = i.sv_instanceid + asint(unity_ProbeVolumeParams.x);
	int t1 = t0 * 8;
	float3 t2 = _uCB5_0[t1].xyz * i.tangent.x + i.tangent.y * _uCB5_1[t1].xyz + _uCB5_2[t1].xyz * i.tangent.z;
	float t3 = 2 * sin(6.28318548 * ((_pad[0].y * _uCB7_7[t1].y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad[4].y), i.position.y, _pad[4].x) + 1000 * length(float3(_uCB5_0[t1].x, _uCB5_1[t1].x, _uCB5_2[t1].x))) * _uCB7_6[t1].y)) - 1;
	float3 t4 = t3 * float3(_pad[5].x, _pad[4].zw);
	float3 t5 = (t4.yzx * i.color.y * _pad[5].y + t4.yzx * i.color.x * _pad[5].z) + i.position.xyz;
	int t6 = 7 * t0;
	float t7 = i.tangent.w * _pad[9].w;
	float4 t8 = _uCB5_0[t1] * t5.x + t5.y * _uCB5_1[t1];
	float3 t9 = _uCB5_2[t1].xyz * t5.z + t8.xyz;
	float4 t10 = float4(t9, _uCB5_2[t1].w * t5.z + t8.w) + _uCB5_3[t1];
	float4 t11 = _uCB3_17 * t10.x + t10.y * _uCB3_18 + _uCB3_19 * t10.z;
	float t12 = 0.5 * (_uCB3_20.w * t10.w + t11.w);
	float3 t13 = float3(dot(i.normal, _uCB5_5[t1].xyz), dot(i.normal, _uCB5_6[t1].xyz), dot(i.normal, _uCB5_4[t1].xyz));
	float t14 = normalize(t13).z * normalize(t13).z - normalize(t13).x * normalize(t13).x;
	float4 t15 = normalize(t13).xyzz * normalize(t13).zxzy;
	o.sv_position = _uCB3_20 * t10.w + t11;
	o.texcoord = i.texcoord.xy * _pad[12].xy + _pad[12].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, (normalize(t13).x * normalize(t2.xzy).y - normalize(t2.xzy).z * normalize(t13).y) * t7, normalize(t13).z, _uCB5_3[t1].x * i.position.w + t9.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, (normalize(t13).y * normalize(t2.xzy).x - normalize(t2.xzy).y * normalize(t13).z) * t7, normalize(t13).x, _uCB5_3[t1].y * i.position.w + t9.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, (normalize(t13).z * normalize(t2.xzy).z - normalize(t2.xzy).x * normalize(t13).x) * t7, normalize(t13).y, _uCB5_3[t1].z * i.position.w + t9.z);
	o.texcoord4 = float3(_uCB6_3[t6].x * t15.x + _uCB6_3[t6].y * t15.y + _uCB6_3[t6].z * t15.z + _uCB6_3[t6].w * t15.w, _uCB6_4[t6].x * t15.x + _uCB6_4[t6].y * t15.y + _uCB6_4[t6].z * t15.z + _uCB6_4[t6].w * t15.w, _uCB6_5[t6].x * t15.x + _uCB6_5[t6].y * t15.y + _uCB6_5[t6].z * t15.z + _uCB6_5[t6].w * t15.w) + _uCB6_6[t6].xyz * t14;
	o.texcoord6 = float4(t12 + 0.5 * (_uCB3_20.x * t10.w + t11.x), t12 + 0.5 * (_uCB3_20.y * t10.w + t11.y) * _pad[5].x, _uCB3_20.zw * t10.w + t11.zw);
	o.texcoord7 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
