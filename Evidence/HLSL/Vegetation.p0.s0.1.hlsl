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
	float3 texcoord5 : TEXCOORD5;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float3 t0 = _pad_cb3[0].xyz * i.tangent.x + i.tangent.y * _pad_cb3[1].xyz + _pad_cb3[2].xyz * i.tangent.z;
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB5_0.y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB5_0.x)) - 1;
	float3 t2 = t1 * _pad_cb0[4].yzw;
	float3 t3 = (t2 * i.color.y * _pad_cb0[5].x + t2 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
	float t4 = i.tangent.w * _pad_cb3[9].w;
	float4 t5 = _pad_cb3[0] * t3.x + t3.y * _pad_cb3[1];
	float3 t6 = _pad_cb3[2].xyz * t3.z + t5.xyz;
	float4 t7 = float4(t6, _pad_cb3[2].w * t3.z + t5.w) + _pad_cb3[3];
	float3 t8 = float3(dot(_pad_cb3[5].xyz, i.normal), dot(_pad_cb3[6].xyz, i.normal), dot(_pad_cb3[4].xyz, i.normal));
	float t9 = normalize(t8).z * normalize(t8).z - normalize(t8).x * normalize(t8).x;
	float4 t10 = normalize(t8).xyzz * normalize(t8).zxzy;
	o.sv_position = _uCB4_17 * t7.x + t7.y * _uCB4_18 + _uCB4_19 * t7.z + _uCB4_20 * t7.w;
	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
	o.texcoord4 = -(_uCB4_9.z * t7.x + t7.y * _uCB4_10.z + _uCB4_11.z * t7.z + _uCB4_12.z * t7.w);
	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t0.xzy).z * normalize(t8).y), normalize(t8).z, _pad_cb3[3].x * i.position.w + t6.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t0.xzy).y * normalize(t8).z), normalize(t8).x, _pad_cb3[3].y * i.position.w + t6.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t0.xzy).x * normalize(t8).x), normalize(t8).y, _pad_cb3[3].z * i.position.w + t6.z);
	o.color = i.color;
	o.texcoord5 = float3(_uCB2_42.x * t10.x + _uCB2_42.y * t10.y + _uCB2_42.z * t10.z + _uCB2_42.w * t10.w, _uCB2_43.x * t10.x + _uCB2_43.y * t10.y + _uCB2_43.z * t10.z + _uCB2_43.w * t10.w, _uCB2_44.x * t10.x + _uCB2_44.y * t10.y + _uCB2_44.z * t10.z + _uCB2_44.w * t10.w) + _uCB2_45.xyz * t9;
	o.texcoord7 = 0;
	o.texcoord8 = 0;

	return o;
}
