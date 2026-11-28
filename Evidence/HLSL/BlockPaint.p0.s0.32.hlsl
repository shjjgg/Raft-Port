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
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float2 texcoord5 : TEXCOORD5;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_7.y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[8].y), i.position.y, _pad_cb0[8].x) + 1000 * length(float3(_pad_cb2[0].x, _pad_cb2[1].x, _pad_cb2[2].x))) * _uCB4_6.y)) - 1;
	float3 t2 = t1 * float3(_pad_cb0[9].x, _pad_cb0[8].zw);
	float3 t3 = (t2.yzx * i.color.y * _pad_cb0[9].y + t2.yzx * i.color.x * _pad_cb0[9].z) + i.position.xyz;
	float4 t4 = _pad_cb2[0] * t3.x + t3.y * _pad_cb2[1] + _pad_cb2[2] * t3.z;
	float4 t5 = _pad_cb2[3] * i.position.w + t4;
	float4 t6 = t4 + _pad_cb2[3];
	float t7 = i.tangent.w * _pad_cb2[9].w;
	float4 t8 = _pad_cb3[17] * t6.x + t6.y * _pad_cb3[18] + _pad_cb3[19] * t6.z;
	float t9 = 0.5 * (_pad_cb3[20].w * t6.w + t8.w);
	float3 t10 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
	o.sv_position = _pad_cb3[20] * t6.w + t8;
	o.texcoord = i.texcoord.xy * _uCB0_16.xy + _uCB0_16.zw;
	o.texcoord5 = _pad_cb0[2].xy * t5.x + t5.y * _pad_cb0[3].xy + _pad_cb0[4].xy * t5.z + _pad_cb0[5].xy * t5.w;
	o.texcoord1 = float3(normalize(t0.xzy).x, t7 * (normalize(t10).x * normalize(t0.xzy).y - normalize(t10).y * normalize(t0.xzy).z), normalize(t10).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t7 * (normalize(t10).y * normalize(t0.xzy).x - normalize(t10).z * normalize(t0.xzy).y), normalize(t10).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t7 * (normalize(t10).z * normalize(t0.xzy).z - normalize(t10).x * normalize(t0.xzy).x), normalize(t10).y);
	o.texcoord4 = _pad_cb2[3].xyz * i.position.w + t4.xyz;
	o.texcoord6 = float4(t9 + 0.5 * (_pad_cb3[20].x * t6.w + t8.x), t9 + 0.5 * (_pad_cb3[20].y * t6.w + t8.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t6.w + t8.zw);

	return o;
}
