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
	float _ProjectionParams : packoffset(c5);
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
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
	uint sv_instanceid : SV_InstanceID;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	int t0 = i.sv_instanceid + asint(unity_ProbeVolumeParams.x);
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB6_0[t0].y + lerp(i.texcoord.x, i.texcoord.y, _pad[4].x)) * _uCB6_0[t0].x)) - 1;
	float3 t2 = t1 * _pad[4].yzw;
	float3 t3 = (t2 * i.color.y * _pad[5].x + t2 * i.color.x * _pad[5].y) + i.position.xyz;
	int t4 = t0 * 8;
	float3 t5 = _uCB5_0[t4].xyz * i.tangent.x + i.tangent.y * _uCB5_1[t4].xyz + _uCB5_2[t4].xyz * i.tangent.z;
	float t6 = i.tangent.w * _pad[9].w;
	float4 t7 = _uCB5_0[t4] * t3.x + t3.y * _uCB5_1[t4];
	float3 t8 = _uCB5_2[t4].xyz * t3.z + t7.xyz;
	float4 t9 = float4(t8, _uCB5_2[t4].w * t3.z + t7.w) + _uCB5_3[t4];
	float4 t10 = _uCB3_17 * t9.x + t9.y * _uCB3_18 + _uCB3_19 * t9.z;
	float t11 = 0.5 * (_uCB3_20.w * t9.w + t10.w);
	float3 t12 = float3(dot(i.normal, _uCB5_5[t4].xyz), dot(i.normal, _uCB5_6[t4].xyz), dot(i.normal, _uCB5_4[t4].xyz));
	o.sv_position = _uCB3_20 * t9.w + t10;
	o.texcoord = i.texcoord.xy * _pad[11].xy + _pad[11].zw;
	o.texcoord4 = -(_uCB3_9.z * t9.x + t9.y * _uCB3_10.z + _uCB3_11.z * t9.z + _uCB3_12.z * t9.w);
	o.texcoord1 = float4(normalize(t5.xzy).x, t6 * (normalize(t12).x * normalize(t5.xzy).y - normalize(t12).y * normalize(t5.xzy).z), normalize(t12).z, _uCB5_3[t4].x * i.position.w + t8.x);
	o.texcoord2 = float4(normalize(t5.xzy).z, t6 * (normalize(t12).y * normalize(t5.xzy).x - normalize(t12).z * normalize(t5.xzy).y), normalize(t12).x, _uCB5_3[t4].y * i.position.w + t8.y);
	o.texcoord3 = float4(normalize(t5.xzy).y, t6 * (normalize(t12).z * normalize(t5.xzy).z - normalize(t12).x * normalize(t5.xzy).x), normalize(t12).y, _uCB5_3[t4].z * i.position.w + t8.z);
	o.color = i.color;
	o.texcoord7 = float4(t11 + 0.5 * (_uCB3_20.x * t9.w + t10.x), t11 + 0.5 * (_uCB3_20.y * t9.w + t10.y) * _pad[5].x, _uCB3_20.zw * t9.w + t10.zw);
	o.texcoord8 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
