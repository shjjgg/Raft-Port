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
	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB7_0[t0].y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB7_0[t0].x)) - 1;
	float3 t2 = t1 * _pad_cb0[4].yzw;
	float3 t3 = (t2 * i.color.y * _pad_cb0[5].x + t2 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
	int t4 = t0 * 8;
	float3 t5 = _uCB5_0[t4].xyz * i.tangent.x + i.tangent.y * _uCB5_1[t4].xyz + _uCB5_2[t4].xyz * i.tangent.z;
	int t6 = 7 * t0;
	float t7 = i.tangent.w * _pad_cb2[9].w;
	float4 t8 = _uCB5_0[t4] * t3.x + t3.y * _uCB5_1[t4];
	float3 t9 = _uCB5_2[t4].xyz * t3.z + t8.xyz;
	float4 t10 = float4(t9, _uCB5_2[t4].w * t3.z + t8.w) + _uCB5_3[t4];
	float4 t11 = _pad_cb3[17] * t10.x + t10.y * _pad_cb3[18] + _pad_cb3[19] * t10.z;
	float t12 = 0.5 * (_pad_cb3[20].w * t10.w + t11.w);
	float3 t13 = float3(dot(i.normal, _uCB5_5[t4].xyz), dot(i.normal, _uCB5_6[t4].xyz), dot(i.normal, _uCB5_4[t4].xyz));
	float t14 = normalize(t13).z * normalize(t13).z - normalize(t13).x * normalize(t13).x;
	float4 t15 = normalize(t13).xyzz * normalize(t13).zxzy;
	o.sv_position = _pad_cb3[20] * t10.w + t11;
	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
	o.texcoord4 = -(_pad_cb3[9].z * t10.x + t10.y * _pad_cb3[10].z + _pad_cb3[11].z * t10.z + _pad_cb3[12].z * t10.w);
	o.texcoord1 = float4(normalize(t5.xzy).x, t7 * (normalize(t13).x * normalize(t5.xzy).y - normalize(t5.xzy).z * normalize(t13).y), normalize(t13).z, _uCB5_3[t4].x * i.position.w + t9.x);
	o.texcoord2 = float4(normalize(t5.xzy).z, t7 * (normalize(t13).y * normalize(t5.xzy).x - normalize(t5.xzy).y * normalize(t13).z), normalize(t13).x, _uCB5_3[t4].y * i.position.w + t9.y);
	o.texcoord3 = float4(normalize(t5.xzy).y, t7 * (normalize(t13).z * normalize(t5.xzy).z - normalize(t5.xzy).x * normalize(t13).x), normalize(t13).y, _uCB5_3[t4].z * i.position.w + t9.z);
	o.color = i.color;
	o.texcoord5 = float3(_uCB6_3[t6].x * t15.x + _uCB6_3[t6].y * t15.y + _uCB6_3[t6].z * t15.z + _uCB6_3[t6].w * t15.w, _uCB6_4[t6].x * t15.x + _uCB6_4[t6].y * t15.y + _uCB6_4[t6].z * t15.z + _uCB6_4[t6].w * t15.w, _uCB6_5[t6].x * t15.x + _uCB6_5[t6].y * t15.y + _uCB6_5[t6].z * t15.z + _uCB6_5[t6].w * t15.w) + _uCB6_6[t6].xyz * t14;
	o.texcoord7 = float4(t12 + 0.5 * (_pad_cb3[20].x * t10.w + t11.x), t12 + 0.5 * (_pad_cb3[20].y * t10.w + t11.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t10.w + t11.zw);
	o.texcoord8 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
