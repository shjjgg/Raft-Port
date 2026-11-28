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
	float2 texcoord : TEXCOORD;
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float3 texcoord5 : TEXCOORD5;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
	uint sv_instanceid : SV_InstanceID;
};

PS_OUT main(PS_IN i)
{
	PS_OUT o;

	int t0 = i.sv_instanceid + asint(_uCB5_0.x);
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB8_0[t0].y + lerp(i.texcoord.x, i.texcoord.y, _pad[4].x)) * _uCB8_0[t0].x)) - 1;
	float3 t2 = t1 * _pad[4].yzw;
	float3 t3 = (t2 * i.color.y * _pad[5].x + t2 * i.color.x * _pad[5].y) + i.position.xyz;
	int t4 = t0 * 8;
	float3 t5 = _uCB6_0[t4].xyz * i.tangent.x + i.tangent.y * _uCB6_1[t4].xyz + _uCB6_2[t4].xyz * i.tangent.z;
	int t6 = 7 * t0;
	float t7 = i.tangent.w * _uCB3_9.w;
	float3 t8 = _uCB6_3[t4].xyz * i.position.w;
	float4 t9 = _uCB6_0[t4] * t3.x + t3.y * _uCB6_1[t4];
	float3 t10 = _uCB6_2[t4].xyz * t3.z + t9.xyz;
	float4 t11 = _pad[3] - (t8.x + t10.x);
	float4 t12 = _pad[4] - (t8.y + t10.y);
	float4 t13 = _pad[5] - (t8.z + t10.z);
	float4 t14 = max((t11 * t11 + t12 * t12 + t13 * t13), 0.000000999999997);
	float4 t15 = float4(t10, _uCB6_2[t4].w * t3.z + t9.w) + _uCB6_3[t4];
	float4 t16 = _uCB4_17 * t15.x + t15.y * _uCB4_18 + _uCB4_19 * t15.z;
	float t17 = 0.5 * (_uCB4_20.w * t15.w + t16.w);
	float3 t18 = float3(dot(i.normal, _uCB6_5[t4].xyz), dot(i.normal, _uCB6_6[t4].xyz), dot(i.normal, _uCB6_4[t4].xyz));
	float t19 = normalize(t18).z * normalize(t18).z - normalize(t18).x * normalize(t18).x;
	float4 t20 = normalize(t18).xyzz * normalize(t18).zxzy;
	float4 t21 = 1 / (t14 * _pad[6] + 1) * max((t11 * normalize(t18).z + normalize(t18).x * t12 + t13 * normalize(t18).yyzy) * rsqrt(t14), 0);
	o.sv_position = _uCB4_20 * t15.w + t16;
	o.texcoord = i.texcoord.xy * _pad[11].xy + _pad[11].zw;
	o.texcoord4 = -(_uCB4_9.z * t15.x + t15.y * _uCB4_10.z + _uCB4_11.z * t15.z + _uCB4_12.z * t15.w);
	o.texcoord1 = float4(normalize(t5.xzy).x, t7 * (normalize(t18).x * normalize(t5.xzy).y - normalize(t5.xzy).z * normalize(t18).y), normalize(t18).z, t8.x + t10.x);
	o.texcoord2 = float4(normalize(t5.xzy).z, t7 * (normalize(t18).y * normalize(t5.xzy).x - normalize(t5.xzy).y * normalize(t18).z), normalize(t18).x, t8.y + t10.y);
	o.texcoord3 = float4(normalize(t5.xzy).y, t7 * (normalize(t18).z * normalize(t5.xzy).z - normalize(t5.xzy).x * normalize(t18).x), normalize(t18).y, t8.z + t10.z);
	o.color = i.color;
	o.texcoord5 = float3(_uCB7_3[t6].x * t20.x + _uCB7_3[t6].y * t20.y + _uCB7_3[t6].z * t20.z + _uCB7_3[t6].w * t20.w, _uCB7_4[t6].x * t20.x + _uCB7_4[t6].y * t20.y + _uCB7_4[t6].z * t20.z + _uCB7_4[t6].w * t20.w, _uCB7_5[t6].x * t20.x + _uCB7_5[t6].y * t20.y + _uCB7_5[t6].z * t20.z + _uCB7_5[t6].w * t20.w) + _uCB7_6[t6].xyz * t19 + (_pad[7].xyz * t21.x + t21.y * _pad[8].xyz + _pad[9].xyz * t21.z + _pad[10].xyz * t21.w);
	o.texcoord7 = float4(t17 + 0.5 * (_uCB4_20.x * t15.w + t16.x), t17 + 0.5 * (_uCB4_20.y * t15.w + t16.y) * _pad[5].x, _uCB4_20.zw * t15.w + t16.zw);
	o.texcoord8 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
