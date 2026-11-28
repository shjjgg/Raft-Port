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
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
	uint sv_instanceid : SV_InstanceID;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	int t0 = (i.sv_instanceid + asint(unity_ProbeVolumeParams.x)) * 8;
	float3 t1 = _uCB5_0[t0].xyz * i.tangent.x + i.tangent.y * _uCB5_1[t0].xyz + _uCB5_2[t0].xyz * i.tangent.z;
	float t2 = 2 * sin(6.28318548 * ((_pad[0].y * _uCB6_7[t0].y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad[4].y), i.position.y, _pad[4].x) + 1000 * length(float3(_uCB5_0[t0].x, _uCB5_1[t0].x, _uCB5_2[t0].x))) * _uCB6_6[t0].y)) - 1;
	float3 t3 = t2 * float3(_pad[5].x, _pad[4].zw);
	float3 t4 = (t3.yzx * i.color.y * _pad[5].y + t3.yzx * i.color.x * _pad[5].z) + i.position.xyz;
	float t5 = i.tangent.w * _pad[9].w;
	float4 t6 = _uCB5_0[t0] * t4.x + t4.y * _uCB5_1[t0];
	float3 t7 = _uCB5_2[t0].xyz * t4.z + t6.xyz;
	float4 t8 = float4(t7, _uCB5_2[t0].w * t4.z + t6.w) + _uCB5_3[t0];
	float4 t9 = _uCB3_17 * t8.x + t8.y * _uCB3_18 + _uCB3_19 * t8.z;
	float t10 = 0.5 * (_uCB3_20.w * t8.w + t9.w);
	float3 t11 = float3(dot(i.normal, _uCB5_5[t0].xyz), dot(i.normal, _uCB5_6[t0].xyz), dot(i.normal, _uCB5_4[t0].xyz));
	o.sv_position = _uCB3_20 * t8.w + t9;
	o.texcoord = i.texcoord.xy * _pad[12].xy + _pad[12].zw;
	o.texcoord1 = float4(normalize(t1.xzy).x, t5 * (normalize(t11).x * normalize(t1.xzy).y - normalize(t11).y * normalize(t1.xzy).z), normalize(t11).z, _uCB5_3[t0].x * i.position.w + t7.x);
	o.texcoord2 = float4(normalize(t1.xzy).z, t5 * (normalize(t11).y * normalize(t1.xzy).x - normalize(t11).z * normalize(t1.xzy).y), normalize(t11).x, _uCB5_3[t0].y * i.position.w + t7.y);
	o.texcoord3 = float4(normalize(t1.xzy).y, t5 * (normalize(t11).z * normalize(t1.xzy).z - normalize(t11).x * normalize(t1.xzy).x), normalize(t11).y, _uCB5_3[t0].z * i.position.w + t7.z);
	o.texcoord6 = float4(t10 + 0.5 * (_uCB3_20.x * t8.w + t9.x), t10 + 0.5 * (_uCB3_20.y * t8.w + t9.y) * _pad[5].x, _uCB3_20.zw * t8.w + t9.zw);
	o.texcoord7 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
