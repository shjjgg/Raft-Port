float4 _pad_cb0[12];
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

cbuffer UnityPerCamera : register(b1)
{
	float4 _Time : packoffset(c0);
	float4 _pad_cb1[9] : packoffset(c0);
};

cbuffer UnityPerDraw : register(b2)
{
	float4 _pad_cb2[11];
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
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 color : COLOR;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float3 t0 = _uCB4_0.xyz * i.tangent.x + i.tangent.y * _uCB4_1.xyz + _uCB4_2.xyz * i.tangent.z;
	float t1 = dot(_uCB4_6.xyz, i.normal);
	float t2 = dot(_uCB4_4.xyz, i.normal);
	float t3 = dot(_uCB4_5.xyz, i.normal);
	float t4 = 2 * sin(6.28318548 * ((_Time.y * _uCB6_0.y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB6_0.x)) - 1;
	float3 t5 = t4 * _pad_cb0[4].yzw;
	float3 t6 = (t5 * i.color.y * _pad_cb0[5].x + t5 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
	float4 t7 = _uCB4_0 * t6.x + t6.y * _uCB4_1 + _uCB4_2 * t6.z;
	float4 t8 = _uCB4_3 * i.position.w + t7;
	float3 t9 = -t8.xyz * _pad_cb2[0].w + _pad_cb2[0].xyz;
	float t10 = dot(normalize(float3(t2, t3, t1)), normalize(t9));
	float t11 = sqrt(-t10 * t10 + 1) * _pad_cb3[5].z;
	float3 t12 = _pad_cb3[5].z != 0 ? -normalize(float3(t2, t3, t1)) * t11 + t8.xyz : t8.xyz;
	float4 t13 = _uCB5_17 * t12.x + t12.y * _uCB5_18 + _uCB5_19 * t12.z;
	float t14 = i.tangent.w * _uCB4_9.w;
	float4 t15 = _uCB5_20 * t8.w;
	float t16 = t15.z + t13.z + max(min(_pad_cb3[5].x / (t15.w + t13.w), 0), -1);
	float4 t17 = t7 + _uCB4_3;
	o.sv_position = float4(t15.xy + t13.xy, lerp(t16, min(t15.w + t13.w, t16), _pad_cb3[5].y), t15.w + t13.w);
	o.texcoord1 = float3(i.texcoord.xy, -(_uCB5_9.z * t17.x + t17.y * _uCB5_10.z + _uCB5_11.z * t17.z + _uCB5_12.z * t17.w));
	o.texcoord2 = float4(normalize(t0.xzy).x, t14 * (normalize(float3(t1, t2, t3)).z * normalize(t0.xzy).y - normalize(t0.xzy).z * normalize(float3(t1, t2, t3)).x), normalize(float3(t1, t2, t3)).y, _uCB4_3.x * i.position.w + t7.x);
	o.texcoord3 = float4(normalize(t0.xzy).z, t14 * (normalize(float3(t1, t2, t3)).x * normalize(t0.xzy).x - normalize(t0.xzy).y * normalize(float3(t1, t2, t3)).y), normalize(float3(t1, t2, t3)).z, _uCB4_3.y * i.position.w + t7.y);
	o.texcoord4 = float4(normalize(t0.xzy).y, t14 * (normalize(float3(t1, t2, t3)).y * normalize(t0.xzy).z - normalize(t0.xzy).x * normalize(float3(t1, t2, t3)).z), normalize(float3(t1, t2, t3)).x, _uCB4_3.z * i.position.w + t7.z);
	o.color = i.color;

	return o;
}
