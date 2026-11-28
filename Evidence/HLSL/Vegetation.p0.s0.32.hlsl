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
};

struct PS_OUT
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

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	float3 t0 = _WorldSpaceLightPos0.xyz * i.tangent.x + i.tangent.y * _pad[1].xyz + _pad[2].xyz * i.tangent.z;
	float t1 = 2 * sin(6.28318548 * ((_Time.y * unity_ProbeVolumeParams.y + lerp(i.texcoord.x, i.texcoord.y, _pad[8].x)) * unity_ProbeVolumeParams.x)) - 1;
	float3 t2 = t1 * _pad[8].yzw;
	float3 t3 = (t2 * i.color.y * _pad[9].x + t2 * i.color.x * _pad[9].y) + i.position.xyz;
	float4 t4 = _WorldSpaceLightPos0 * t3.x + t3.y * _pad[1] + _pad[2] * t3.z;
	float4 t5 = _pad[3] * i.position.w + t4;
	float4 t6 = t4 + _pad[3];
	float t7 = i.tangent.w * _pad[9].w;
	float4 t8 = _uCB3_17 * t6.x + t6.y * _uCB3_18 + _uCB3_19 * t6.z;
	float t9 = 0.5 * (_uCB3_20.w * t6.w + t8.w);
	float3 t10 = float3(dot(_pad[5].xyz, i.normal), dot(_pad[6].xyz, i.normal), dot(_pad[4].xyz, i.normal));
	o.sv_position = _uCB3_20 * t6.w + t8;
	o.texcoord = i.texcoord.xy * _uCB0_15.xy + _uCB0_15.zw;
	o.texcoord5 = -(_uCB3_9.z * t6.x + t6.y * _uCB3_10.z + _uCB3_11.z * t6.z + _uCB3_12.z * t6.w);
	o.texcoord1 = float3(normalize(t0.xzy).x, t7 * (normalize(t10).x * normalize(t0.xzy).y - normalize(t10).y * normalize(t0.xzy).z), normalize(t10).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t7 * (normalize(t10).y * normalize(t0.xzy).x - normalize(t10).z * normalize(t0.xzy).y), normalize(t10).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t7 * (normalize(t10).z * normalize(t0.xzy).z - normalize(t10).x * normalize(t0.xzy).x), normalize(t10).y);
	o.texcoord4 = _pad[3].xyz * i.position.w + t4.xyz;
	o.texcoord6 = _pad[2].xy * t5.x + t5.y * _pad[3].xy + _pad[4].xy * t5.z + _pad[5].xy * t5.w;
	o.texcoord7 = float4(t9 + 0.5 * (_uCB3_20.x * t6.w + t8.x), t9 + 0.5 * (_uCB3_20.y * t6.w + t8.y) * _pad[5].x, _uCB3_20.zw * t6.w + t8.zw);

	return o;
}
