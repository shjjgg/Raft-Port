float _pad[12];
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;
float _texcoord_ST;

cbuffer UnityPerCamera : register(b1)
{
	float _Time : packoffset(c0);
	float _pad[9] : packoffset(c0);
};

cbuffer UnityPerDraw : register(b2)
{
	float _pad[11] : packoffset(c0);
	float unity_WorldTransformParams : packoffset(c9);
};

cbuffer UnityPerFrame : register(b3)
{
	float _pad[23] : packoffset(c0);
	float unity_MatrixV : packoffset(c9);
	float unity_MatrixVP : packoffset(c17);
};

struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
	float4 color : COLOR;
	uint sv_instanceid : SV_InstanceID;
};

struct VS_OUT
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

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	int t0 = i.sv_instanceid + asint(_uCB4_0.x);
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB7_0[t0].y + lerp(i.texcoord.x, i.texcoord.y, _pad[4].x)) * _uCB7_0[t0].x)) - 1;
	float3 t2 = t1 * _pad[4].yzw;
	float3 t3 = (t2 * i.color.y * _pad[5].x + t2 * i.color.x * _pad[5].y) + i.position.xyz;
	int t4 = t0 * 8;
	float3 t5 = _uCB5_0[t4].xyz * i.tangent.x + i.tangent.y * _uCB5_1[t4].xyz + _uCB5_2[t4].xyz * i.tangent.z;
	int t6 = 7 * t0;
	float t7 = i.tangent.w * _pad[9].w;
	float4 t8 = _uCB5_0[t4] * t3.x + t3.y * _uCB5_1[t4];
	float3 t9 = _uCB5_2[t4].xyz * t3.z + t8.xyz;
	float4 t10 = float4(t9, _uCB5_2[t4].w * t3.z + t8.w) + _uCB5_3[t4];
	float3 t11 = float3(dot(i.normal, _uCB5_5[t4].xyz), dot(i.normal, _uCB5_6[t4].xyz), dot(i.normal, _uCB5_4[t4].xyz));
	float t12 = normalize(t11).z * normalize(t11).z - normalize(t11).x * normalize(t11).x;
	float4 t13 = normalize(t11).xyzz * normalize(t11).zxzy;
	o.sv_position = _pad[17] * t10.x + t10.y * _pad[18] + _pad[19] * t10.z + _pad[20] * t10.w;
	o.texcoord = i.texcoord.xy * _pad[11].xy + _pad[11].zw;
	o.texcoord4 = -(_pad[9].z * t10.x + t10.y * _pad[10].z + _pad[11].z * t10.z + _pad[12].z * t10.w);
	o.texcoord1 = float4(normalize(t5.xzy).x, t7 * (normalize(t11).x * normalize(t5.xzy).y - normalize(t5.xzy).z * normalize(t11).y), normalize(t11).z, _uCB5_3[t4].x * i.position.w + t9.x);
	o.texcoord2 = float4(normalize(t5.xzy).z, t7 * (normalize(t11).y * normalize(t5.xzy).x - normalize(t5.xzy).y * normalize(t11).z), normalize(t11).x, _uCB5_3[t4].y * i.position.w + t9.y);
	o.texcoord3 = float4(normalize(t5.xzy).y, t7 * (normalize(t11).z * normalize(t5.xzy).z - normalize(t5.xzy).x * normalize(t11).x), normalize(t11).y, _uCB5_3[t4].z * i.position.w + t9.z);
	o.color = i.color;
	o.texcoord5 = float3(_uCB6_3[t6].x * t13.x + _uCB6_3[t6].y * t13.y + _uCB6_3[t6].z * t13.z + _uCB6_3[t6].w * t13.w, _uCB6_4[t6].x * t13.x + _uCB6_4[t6].y * t13.y + _uCB6_4[t6].z * t13.z + _uCB6_4[t6].w * t13.w, _uCB6_5[t6].x * t13.x + _uCB6_5[t6].y * t13.y + _uCB6_5[t6].z * t13.z + _uCB6_5[t6].w * t13.w) + _uCB6_6[t6].xyz * t12;
	o.texcoord7 = 0;
	o.texcoord8 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
