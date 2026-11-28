float4 _pad_cb0[12];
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
	row_major float4x4 unity_MatrixV : packoffset(c9);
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
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_0.y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB4_0.x)) - 1;
	float3 t2 = t1 * _pad_cb0[4].yzw;
	float3 t3 = (t2 * i.color.y * _pad_cb0[5].x + t2 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
	float t4 = i.tangent.w * _pad_cb2[9].w;
	float4 t5 = _pad_cb2[0] * t3.x + t3.y * _pad_cb2[1];
	float3 t6 = _pad_cb2[2].xyz * t3.z + t5.xyz;
	float4 t7 = float4(t6, _pad_cb2[2].w * t3.z + t5.w) + _pad_cb2[3];
	float4 t8 = _pad_cb3[17] * t7.x + t7.y * _pad_cb3[18] + _pad_cb3[19] * t7.z;
	float t9 = 0.5 * (_pad_cb3[20].w * t7.w + t8.w);
	float3 t10 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
	o.sv_position = _pad_cb3[20] * t7.w + t8;
	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
	o.texcoord4 = -(_pad_cb3[9].z * t7.x + t7.y * _pad_cb3[10].z + _pad_cb3[11].z * t7.z + _pad_cb3[12].z * t7.w);
	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t10).x * normalize(t0.xzy).y - normalize(t10).y * normalize(t0.xzy).z), normalize(t10).z, _pad_cb2[3].x * i.position.w + t6.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t10).y * normalize(t0.xzy).x - normalize(t10).z * normalize(t0.xzy).y), normalize(t10).x, _pad_cb2[3].y * i.position.w + t6.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t10).z * normalize(t0.xzy).z - normalize(t10).x * normalize(t0.xzy).x), normalize(t10).y, _pad_cb2[3].z * i.position.w + t6.z);
	o.color = i.color;
	o.texcoord7 = float4(t9 + 0.5 * (_pad_cb3[20].x * t7.w + t8.x), t9 + 0.5 * (_pad_cb3[20].y * t7.w + t8.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t7.w + t8.zw);
	o.texcoord8 = 0;

	return o;
}
