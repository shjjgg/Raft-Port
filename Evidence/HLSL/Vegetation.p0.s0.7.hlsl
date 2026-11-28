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
	float3 t5 = _pad_cb3[3].xyz * i.position.w;
	float4 t6 = _pad_cb3[0] * t3.x + t3.y * _pad_cb3[1];
	float3 t7 = _pad_cb3[2].xyz * t3.z + t6.xyz;
	float4 t8 = _pad_cb2[3] - (t5.x + t7.x);
	float4 t9 = _pad_cb2[4] - (t5.y + t7.y);
	float4 t10 = _pad_cb2[5] - (t5.z + t7.z);
	float4 t11 = max((t8 * t8 + t9 * t9 + t10 * t10), 0.000000999999997);
	float4 t12 = float4(t7, _pad_cb3[2].w * t3.z + t6.w) + _pad_cb3[3];
	float4 t13 = _uCB4_17 * t12.x + t12.y * _uCB4_18 + _uCB4_19 * t12.z;
	float t14 = 0.5 * (_uCB4_20.w * t12.w + t13.w);
	float3 t15 = float3(dot(_pad_cb3[5].xyz, i.normal), dot(_pad_cb3[6].xyz, i.normal), dot(_pad_cb3[4].xyz, i.normal));
	float4 t16 = 1 / (t11 * _pad_cb2[6] + 1) * max((t8 * normalize(t15).z + normalize(t15).x * t9 + t10 * normalize(t15).yyzy) * rsqrt(t11), 0);
	float t17 = normalize(t15).z * normalize(t15).z - normalize(t15).x * normalize(t15).x;
	float4 t18 = normalize(t15).xyzz * normalize(t15).zxzy;
	o.sv_position = _uCB4_20 * t12.w + t13;
	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
	o.texcoord4 = -(_uCB4_9.z * t12.x + t12.y * _uCB4_10.z + _uCB4_11.z * t12.z + _uCB4_12.z * t12.w);
	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t15).x * normalize(t0.xzy).y - normalize(t0.xzy).z * normalize(t15).y), normalize(t15).z, t5.x + t7.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t15).y * normalize(t0.xzy).x - normalize(t0.xzy).y * normalize(t15).z), normalize(t15).x, t5.y + t7.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t15).z * normalize(t0.xzy).z - normalize(t0.xzy).x * normalize(t15).x), normalize(t15).y, t5.z + t7.z);
	o.color = i.color;
	o.texcoord5 = _pad_cb2[7].xyz * t16.x + t16.y * _pad_cb2[8].xyz + _pad_cb2[9].xyz * t16.z + _pad_cb2[10].xyz * t16.w + (float3(_uCB2_42.x * t18.x + _uCB2_42.y * t18.y + _uCB2_42.z * t18.z + _uCB2_42.w * t18.w, _uCB2_43.x * t18.x + _uCB2_43.y * t18.y + _uCB2_43.z * t18.z + _uCB2_43.w * t18.w, _uCB2_44.x * t18.x + _uCB2_44.y * t18.y + _uCB2_44.z * t18.z + _uCB2_44.w * t18.w) + _uCB2_45.xyz * t17);
	o.texcoord7 = float4(t14 + 0.5 * (_uCB4_20.x * t12.w + t13.x), t14 + 0.5 * (_uCB4_20.y * t12.w + t13.y) * _pad_cb1[5].x, _uCB4_20.zw * t12.w + t13.zw);
	o.texcoord8 = 0;

	return o;
}
