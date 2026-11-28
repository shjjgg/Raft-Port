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
	uint sv_instanceid : SV_InstanceID;
};

struct PS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	uint sv_instanceid : SV_InstanceID;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	int t2 = (i.sv_instanceid + asint(_uCB6_0.x)) * 8;
	float t3 = dot(i.normal, _uCB7_4[t2].xyz);
	float t4 = dot(i.normal, _uCB7_5[t2].xyz);
	float t5 = dot(i.normal, _uCB7_6[t2].xyz);
	float t6 = 2 * sin(6.28318548 * ((_pad[0].y * _uCB8_7[t2].y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad[4].y), i.position.y, _pad[4].x) + 1000 * length(float3(_uCB7_0[t2].x, _uCB7_1[t2].x, _uCB7_2[t2].x))) * _uCB8_6[t2].y)) - 1;
	float3 t7 = t6 * float3(_pad[5].x, _pad[4].zw);
	float3 t8 = (t7.yzx * i.color.y * _pad[5].y + t7.yzx * i.color.x * _pad[5].z) + i.position.xyz;
	float4 t9 = _uCB7_0[t2] * t8.x + t8.y * _uCB7_1[t2] + _uCB7_2[t2] * t8.z;
	float3 t10 = _uCB7_3[t2].xyz * i.position.w + t9.xyz;
	float3 t11 = t10;
	float3 t12 = t10;
	float3 t0 = normalize(float3(t3, t4, t5));
	float3 t1 = normalize(_uCB7_0[t2].xyz * i.tangent.x + i.tangent.y * _uCB7_1[t2].xyz + _uCB7_2[t2].xyz * i.tangent.z);
	float3 t13 = i.tangent.w * _uCB4_9.w * cross(t0, t1);
	float t14 = _uCB7_3[t2].w * i.position.w + t9.w;
	if (_pad[5].z != 0) {
		float3 t15 = normalize(-t11 * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz);
		float t16 = dot(t0, t15);
		float t17 = sqrt(-t16 * t16 + 1) * _pad[5].z;
		t11 = t11 - t0 * t17;
	}
	float4 t18 = _uCB5_17 * t11.x + t11.y * _uCB5_18 + _uCB5_19 * t11.z;
	float4 t19 = _uCB5_20 * t14;
	float t20 = t19.z + t18.z + max(min(_pad[5].x / (t19.w + t18.w), 0), -1);
	o.sv_position = float4(t19.xy + t18.xy, lerp(t20, min(t19.w + t18.w, t20), _pad[5].y), t19.w + t18.w);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = float4(t1.x, t13.x, t0.x, t12.x);
	o.texcoord3 = float4(t1.y, t13.y, t0.y, t12.y);
	o.texcoord4 = float4(t1.z, t13.z, t0.z, t12.z);
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
