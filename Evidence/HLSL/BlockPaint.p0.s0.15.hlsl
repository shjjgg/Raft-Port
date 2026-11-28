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
	float4 _pad_cb3[23];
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
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
	uint sv_instanceid : SV_InstanceID;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	int t0 = i.sv_instanceid + asint(_uCB5_0.x);
	int t1 = t0 * 8;
	float3 t2 = _uCB6_0[t1].xyz * i.tangent.x + i.tangent.y * _uCB6_1[t1].xyz + _uCB6_2[t1].xyz * i.tangent.z;
	float t3 = 2 * sin(6.28318548 * ((_Time.y * _uCB8_7[t1].y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].y), i.position.y, _pad_cb0[4].x) + 1000 * length(float3(_uCB6_0[t1].x, _uCB6_1[t1].x, _uCB6_2[t1].x))) * _uCB8_6[t1].y)) - 1;
	float3 t4 = t3 * float3(_pad_cb0[5].x, _pad_cb0[4].zw);
	float3 t5 = (t4.yzx * i.color.y * _pad_cb0[5].y + t4.yzx * i.color.x * _pad_cb0[5].z) + i.position.xyz;
	int t6 = 7 * t0;
	float t7 = i.tangent.w * _pad_cb3[9].w;
	float3 t8 = _uCB6_3[t1].xyz * i.position.w;
	float4 t9 = _uCB6_0[t1] * t5.x + t5.y * _uCB6_1[t1];
	float3 t10 = _uCB6_2[t1].xyz * t5.z + t9.xyz;
	float4 t11 = _pad_cb2[3] - (t8.x + t10.x);
	float4 t12 = _pad_cb2[4] - (t8.y + t10.y);
	float4 t13 = _pad_cb2[5] - (t8.z + t10.z);
	float4 t14 = max((t11 * t11 + t12 * t12 + t13 * t13), 0.000000999999997);
	float4 t15 = float4(t10, _uCB6_2[t1].w * t5.z + t9.w) + _uCB6_3[t1];
	float4 t16 = _uCB4_17 * t15.x + t15.y * _uCB4_18 + _uCB4_19 * t15.z;
	float t17 = 0.5 * (_uCB4_20.w * t15.w + t16.w);
	float3 t18 = float3(dot(i.normal, _uCB6_5[t1].xyz), dot(i.normal, _uCB6_6[t1].xyz), dot(i.normal, _uCB6_4[t1].xyz));
	float t19 = normalize(t18).z * normalize(t18).z - normalize(t18).x * normalize(t18).x;
	float4 t20 = normalize(t18).xyzz * normalize(t18).zxzy;
	float4 t21 = 1 / (t14 * _pad_cb2[6] + 1) * max((t11 * normalize(t18).z + normalize(t18).x * t12 + t13 * normalize(t18).yyzy) * rsqrt(t14), 0);
	o.sv_position = _uCB4_20 * t15.w + t16;
	o.texcoord = i.texcoord.xy * _pad_cb0[12].xy + _pad_cb0[12].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, (normalize(t18).x * normalize(t2.xzy).y - normalize(t2.xzy).z * normalize(t18).y) * t7, normalize(t18).z, t8.x + t10.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, (normalize(t18).y * normalize(t2.xzy).x - normalize(t2.xzy).y * normalize(t18).z) * t7, normalize(t18).x, t8.y + t10.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, (normalize(t18).z * normalize(t2.xzy).z - normalize(t2.xzy).x * normalize(t18).x) * t7, normalize(t18).y, t8.z + t10.z);
	o.texcoord4 = float3(_uCB7_3[t6].x * t20.x + _uCB7_3[t6].y * t20.y + _uCB7_3[t6].z * t20.z + _uCB7_3[t6].w * t20.w, _uCB7_4[t6].x * t20.x + _uCB7_4[t6].y * t20.y + _uCB7_4[t6].z * t20.z + _uCB7_4[t6].w * t20.w, _uCB7_5[t6].x * t20.x + _uCB7_5[t6].y * t20.y + _uCB7_5[t6].z * t20.z + _uCB7_5[t6].w * t20.w) + _uCB7_6[t6].xyz * t19 + (_pad_cb2[7].xyz * t21.x + t21.y * _pad_cb2[8].xyz + _pad_cb2[9].xyz * t21.z + _pad_cb2[10].xyz * t21.w);
	o.texcoord6 = float4(t17 + 0.5 * (_uCB4_20.x * t15.w + t16.x), t17 + 0.5 * (_uCB4_20.y * t15.w + t16.y) * _pad_cb1[5].x, _uCB4_20.zw * t15.w + t16.zw);
	o.texcoord7 = 0;
	o.sv_instanceid = i.sv_instanceid;

	return o;
}
