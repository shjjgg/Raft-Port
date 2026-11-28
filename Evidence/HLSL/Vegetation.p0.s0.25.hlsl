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
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float texcoord5 : TEXCOORD5;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord7 : TEXCOORD7;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float t0 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_0.y + lerp(i.texcoord.x, i.texcoord.y, _pad[4].x)) * _uCB4_0.x)) - 1;
	float3 t1 = t0 * _pad[4].yzw;
	float3 t2 = (t1 * i.color.y * _pad[5].x + t1 * i.color.x * _pad[5].y) + i.position.xyz;
	float3 t3 = _pad[0].xyz * i.tangent.x + i.tangent.y * _pad[1].xyz + _pad[2].xyz * i.tangent.z;
	float t4 = i.tangent.w * _pad[9].w;
	float4 t5 = _pad[0] * t2.x + t2.y * _pad[1];
	float3 t6 = _pad[2].xyz * t2.z + t5.xyz;
	float4 t7 = float4(t6, _pad[2].w * t2.z + t5.w) + _pad[3];
	float3 t8 = float3(dot(_pad[5].xyz, i.normal), dot(_pad[6].xyz, i.normal), dot(_pad[4].xyz, i.normal));
	o.sv_position = _pad[17] * t7.x + t7.y * _pad[18] + _pad[19] * t7.z + _pad[20] * t7.w;
	o.texcoord = i.texcoord.xy * _pad[11].xy + _pad[11].zw;
	o.texcoord5 = -(_pad[9].z * t7.x + t7.y * _pad[10].z + _pad[11].z * t7.z + _pad[12].z * t7.w);
	o.texcoord1 = float3(normalize(t3.xzy).x, t4 * (normalize(t8).x * normalize(t3.xzy).y - normalize(t8).y * normalize(t3.xzy).z), normalize(t8).z);
	o.texcoord2 = float3(normalize(t3.xzy).z, t4 * (normalize(t8).y * normalize(t3.xzy).x - normalize(t8).z * normalize(t3.xzy).y), normalize(t8).x);
	o.texcoord3 = float3(normalize(t3.xzy).y, t4 * (normalize(t8).z * normalize(t3.xzy).z - normalize(t8).x * normalize(t3.xzy).x), normalize(t8).y);
	o.texcoord4 = _pad[3].xyz * i.position.w + t6;
	o.texcoord7 = 0;

	return o;
}
