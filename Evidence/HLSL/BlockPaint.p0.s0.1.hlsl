float _pad[13];
float _UV_VertexPos_Switch;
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
	float _pad[23];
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
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float3 t0 = _pad[0].xyz * i.tangent.x + i.tangent.y * _pad[1].xyz + _pad[2].xyz * i.tangent.z;
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB5_7.y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad[4].y), i.position.y, _pad[4].x) + 1000 * length(float3(_pad[0].x, _pad[1].x, _pad[2].x))) * _uCB5_6.y)) - 1;
	float3 t2 = t1 * float3(_pad[5].x, _pad[4].zw);
	float3 t3 = (t2.yzx * i.color.y * _pad[5].y + t2.yzx * i.color.x * _pad[5].z) + i.position.xyz;
	float t4 = i.tangent.w * _pad[9].w;
	float4 t5 = _pad[0] * t3.x + t3.y * _pad[1];
	float3 t6 = _pad[2].xyz * t3.z + t5.xyz;
	float4 t7 = float4(t6, _pad[2].w * t3.z + t5.w) + _pad[3];
	float3 t8 = float3(dot(_pad[5].xyz, i.normal), dot(_pad[6].xyz, i.normal), dot(_pad[4].xyz, i.normal));
	float t9 = normalize(t8).z * normalize(t8).z - normalize(t8).x * normalize(t8).x;
	float4 t10 = normalize(t8).xyzz * normalize(t8).zxzy;
	o.sv_position = _uCB4_17 * t7.x + t7.y * _uCB4_18 + _uCB4_19 * t7.z + _uCB4_20 * t7.w;
	o.texcoord = i.texcoord.xy * _pad[12].xy + _pad[12].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t0.xzy).z * normalize(t8).y), normalize(t8).z, _pad[3].x * i.position.w + t6.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t0.xzy).y * normalize(t8).z), normalize(t8).x, _pad[3].y * i.position.w + t6.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t0.xzy).x * normalize(t8).x), normalize(t8).y, _pad[3].z * i.position.w + t6.z);
	o.texcoord4 = float3(_uCB2_42.x * t10.x + _uCB2_42.y * t10.y + _uCB2_42.z * t10.z + _uCB2_42.w * t10.w, _uCB2_43.x * t10.x + _uCB2_43.y * t10.y + _uCB2_43.z * t10.z + _uCB2_43.w * t10.w, _uCB2_44.x * t10.x + _uCB2_44.y * t10.y + _uCB2_44.z * t10.z + _uCB2_44.w * t10.w) + _uCB2_45.xyz * t9;
	o.texcoord6 = 0;
	o.texcoord7 = 0;

	return o;
}
