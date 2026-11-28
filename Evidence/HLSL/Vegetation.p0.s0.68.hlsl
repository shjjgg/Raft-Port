float _pad[12];
float _LightColor0;

cbuffer UnityPerCamera : register(b1)
{
	float _Time : packoffset(c0);
	float _pad[9] : packoffset(c0);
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
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 color : COLOR;
	uint sv_instanceid : SV_InstanceID;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	int t2 = i.sv_instanceid + asint(_uCB6_0.x);
	int t18 = t2 * 8;
	float t3 = 2 * sin(6.28318548 * ((_Time.y * _uCB8_0[t2].y + lerp(i.texcoord.x, i.texcoord.y, _pad[4].x)) * _uCB8_0[t2].x)) - 1;
	float3 t4 = t3 * _pad[4].yzw;
	float3 t5 = (t4 * i.color.y * _pad[5].x + t4 * i.color.x * _pad[5].y) + i.position.xyz;
	int t6 = t18;
	float t7 = dot(i.normal, _uCB7_4[t6].xyz);
	float t8 = dot(i.normal, _uCB7_5[t6].xyz);
	float t9 = dot(i.normal, _uCB7_6[t6].xyz);
	float4 t10 = _uCB7_0[t6] * t5.x + t5.y * _uCB7_1[t6];
	float4 t17 = _uCB7_2[t6] * t5.z + t10;
	float3 t11 = t17.xyz;
	float3 t12 = _uCB7_3[t6].xyz * i.position.w + t11;
	float3 t13 = t12;
	float3 t0 = normalize(float3(t7, t8, t9));
	float3 t1 = normalize(_uCB7_0[t6].xyz * i.tangent.x + i.tangent.y * _uCB7_1[t6].xyz + _uCB7_2[t6].xyz * i.tangent.z);
	float3 t14 = i.tangent.w * _uCB4_9.w * cross(t0, t1);
	float3 t15 = t12;
	float t16 = _uCB7_3[t6].w * i.position.w + t17.w;
	o.texcoord1.z = -(_uCB5_9.z * (t11.x + _uCB7_3[t18].x) + (t11.y + _uCB7_3[t18].y) * _uCB5_10.z + _uCB5_11.z * (t11.z + _uCB7_3[t18].z) + _uCB5_12.z * (t17.w + _uCB7_3[t18].w));
	if (_pad[5].z != 0) {
		float3 t19 = normalize(-t13 * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz);
		float t20 = dot(t0, t19);
		float t21 = sqrt(-t20 * t20 + 1) * _pad[5].z;
		t13 = t13 - t0 * t21;
	}
	float4 t22 = _uCB5_17 * t13.x + t13.y * _uCB5_18 + _uCB5_19 * t13.z;
	float4 t23 = _uCB5_20 * t16;
	float t24 = t23.z + t22.z + max(min(_pad[5].x / (t23.w + t22.w), 0), -1);
	o.sv_position = float4(t23.xy + t22.xy, lerp(t24, min(t23.w + t22.w, t24), _pad[5].y), t23.w + t22.w);
	o.texcoord1.xy = i.texcoord.xy;
	o.texcoord2 = float4(t1.x, t14.x, t0.x, t15.x);
	o.texcoord3 = float4(t1.y, t14.y, t0.y, t15.y);
	o.texcoord4 = float4(t1.z, t14.z, t0.z, t15.z);
	o.color = i.color;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
