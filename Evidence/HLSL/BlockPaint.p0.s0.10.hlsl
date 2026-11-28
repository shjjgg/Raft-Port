float4 _pad_cb0[13];
float _UV_VertexPos_Switch;
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;
float4 _texcoord_ST;

cbuffer UnityPerCamera : register(b1)
{
	float4 _Time : packoffset(c0);
	float4 _pad_cb1[9] : packoffset(c0);
};

cbuffer UnityPerDraw : register(b2)
{
	float4 _pad_cb2[11] : packoffset(c0);
	float4 unity_WorldTransformParams : packoffset(c9);
};

cbuffer UnityPerFrame : register(b3)
{
	float4 _pad_cb3[23] : packoffset(c0);
	row_major float4x4 unity_MatrixVP : packoffset(c17);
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
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
	uint sv_instanceid : SV_InstanceID;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	int t0 = (i.sv_instanceid + asint(_uCB4_0.x)) * 8;
	float3 t1 = _uCB5_0[t0].xyz * i.tangent.x + i.tangent.y * _uCB5_1[t0].xyz + _uCB5_2[t0].xyz * i.tangent.z;
	float t2 = 2 * sin(6.28318548 * ((_Time.y * _uCB6_7[t0].y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].y), i.position.y, _pad_cb0[4].x) + 1000 * length(float3(_uCB5_0[t0].x, _uCB5_1[t0].x, _uCB5_2[t0].x))) * _uCB6_6[t0].y)) - 1;
	float3 t3 = t2 * float3(_pad_cb0[5].x, _pad_cb0[4].zw);
	float3 t4 = (t3.yzx * i.color.y * _pad_cb0[5].y + t3.yzx * i.color.x * _pad_cb0[5].z) + i.position.xyz;
	float t5 = i.tangent.w * _pad_cb2[9].w;
	float4 t6 = _uCB5_0[t0] * t4.x + t4.y * _uCB5_1[t0];
	float3 t7 = _uCB5_2[t0].xyz * t4.z + t6.xyz;
	float4 t8 = float4(t7, _uCB5_2[t0].w * t4.z + t6.w) + _uCB5_3[t0];
	float4 t9 = _pad_cb3[17] * t8.x + t8.y * _pad_cb3[18] + _pad_cb3[19] * t8.z;
	float t10 = 0.5 * (_pad_cb3[20].w * t8.w + t9.w);
	float3 t11 = float3(dot(i.normal, _uCB5_5[t0].xyz), dot(i.normal, _uCB5_6[t0].xyz), dot(i.normal, _uCB5_4[t0].xyz));
	o.sv_position = _pad_cb3[20] * t8.w + t9;
	o.texcoord = i.texcoord.xy * _pad_cb0[12].xy + _pad_cb0[12].zw;
	o.texcoord1 = float4(normalize(t1.xzy).x, t5 * (normalize(t11).x * normalize(t1.xzy).y - normalize(t11).y * normalize(t1.xzy).z), normalize(t11).z, _uCB5_3[t0].x * i.position.w + t7.x);
	o.texcoord2 = float4(normalize(t1.xzy).z, t5 * (normalize(t11).y * normalize(t1.xzy).x - normalize(t11).z * normalize(t1.xzy).y), normalize(t11).x, _uCB5_3[t0].y * i.position.w + t7.y);
	o.texcoord3 = float4(normalize(t1.xzy).y, t5 * (normalize(t11).z * normalize(t1.xzy).z - normalize(t11).x * normalize(t1.xzy).x), normalize(t11).y, _uCB5_3[t0].z * i.position.w + t7.z);
	o.texcoord6 = float4(t10 + 0.5 * (_pad_cb3[20].x * t8.w + t9.x), t10 + 0.5 * (_pad_cb3[20].y * t8.w + t9.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t8.w + t9.zw);
	o.texcoord7 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
