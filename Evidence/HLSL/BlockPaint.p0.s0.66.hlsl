float _pad[13];
float _LightColor0;

cbuffer UnityPerCamera : register(b1)
{
	float _pad[9];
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
};

cbuffer UnityProbeVolume : register(b4)
{
	float unity_ProbeVolumeParams : packoffset(c0);
	float _pad[7] : packoffset(c0);
	float unity_ProbeVolumeWorldToObject : packoffset(c1);
	float unity_ProbeVolumeSizeInv : packoffset(c5);
	float unity_ProbeVolumeMin : packoffset(c6);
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
	float2 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	float3 t0 = unity_ProbeVolumeParams.xyz * i.tangent.x + i.tangent.y * _pad[1].xyz + _pad[2].xyz * i.tangent.z;
	float t1 = dot(_pad[6].xyz, i.normal);
	float t2 = dot(_pad[4].xyz, i.normal);
	float t3 = dot(_pad[5].xyz, i.normal);
	float t4 = 2 * sin(6.28318548 * ((_pad[0].y * _uCB6_7.y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad[4].y), i.position.y, _pad[4].x) + 1000 * length(float3(unity_ProbeVolumeParams.x, _pad[1].x, _pad[2].x))) * _uCB6_6.y)) - 1;
	float3 t5 = t4 * float3(_pad[5].x, _pad[4].zw);
	float3 t6 = (t5.yzx * i.color.y * _pad[5].y + t5.yzx * i.color.x * _pad[5].z) + i.position.xyz;
	float4 t7 = unity_ProbeVolumeParams * t6.x + t6.y * _pad[1] + _pad[2] * t6.z + _pad[3] * i.position.w;
	float3 t8 = -t7.xyz * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
	float t9 = dot(normalize(float3(t2, t3, t1)), normalize(t8));
	float t10 = sqrt(-t9 * t9 + 1) * _pad[5].z;
	float3 t11 = _pad[5].z != 0 ? -normalize(float3(t2, t3, t1)) * t10 + t7.xyz : t7.xyz;
	float4 t12 = _uCB5_17 * t11.x + t11.y * _uCB5_18 + _uCB5_19 * t11.z;
	float t13 = i.tangent.w * _uCB4_9.w;
	float4 t14 = _uCB5_20 * t7.w;
	float t15 = t14.z + t12.z + max(min(_pad[5].x / (t14.w + t12.w), 0), -1);
	float3 t16 = unity_ProbeVolumeParams.xyz * t6.x + t6.y * _pad[1].xyz + _pad[2].xyz * t6.z;
	o.sv_position = float4(t14.xy + t12.xy, lerp(t15, min(t14.w + t12.w, t15), _pad[5].y), t14.w + t12.w);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = float4(normalize(t0.xzy).x, t13 * (normalize(float3(t1, t2, t3)).z * normalize(t0.xzy).y - normalize(t0.xzy).z * normalize(float3(t1, t2, t3)).x), normalize(float3(t1, t2, t3)).y, _pad[3].x * i.position.w + t16.x);
	o.texcoord3 = float4(normalize(t0.xzy).z, t13 * (normalize(float3(t1, t2, t3)).x * normalize(t0.xzy).x - normalize(t0.xzy).y * normalize(float3(t1, t2, t3)).y), normalize(float3(t1, t2, t3)).z, _pad[3].y * i.position.w + t16.y);
	o.texcoord4 = float4(normalize(t0.xzy).y, t13 * (normalize(float3(t1, t2, t3)).y * normalize(t0.xzy).z - normalize(t0.xzy).x * normalize(float3(t1, t2, t3)).z), normalize(float3(t1, t2, t3)).x, _pad[3].z * i.position.w + t16.z);

	return o;
}
