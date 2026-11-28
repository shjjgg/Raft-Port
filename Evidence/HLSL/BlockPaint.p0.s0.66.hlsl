float4 _pad_cb0[13];
float _UV_VertexPos_Switch;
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
	float2 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
};

VS_OUT main(VS_IN i)
{
	VS_OUT o;

	float3 t0 = _uCB4_0.xyz * i.tangent.x + i.tangent.y * _uCB4_1.xyz + _uCB4_2.xyz * i.tangent.z;
	float t1 = dot(_uCB4_6.xyz, i.normal);
	float t2 = dot(_uCB4_4.xyz, i.normal);
	float t3 = dot(_uCB4_5.xyz, i.normal);
	float t4 = 2 * sin(6.28318548 * ((_Time.y * _uCB6_7.y + lerp(lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].y), i.position.y, _pad_cb0[4].x) + 1000 * length(float3(_uCB4_0.x, _uCB4_1.x, _uCB4_2.x))) * _uCB6_6.y)) - 1;
	float3 t5 = t4 * float3(_pad_cb0[5].x, _pad_cb0[4].zw);
	float3 t6 = (t5.yzx * i.color.y * _pad_cb0[5].y + t5.yzx * i.color.x * _pad_cb0[5].z) + i.position.xyz;
	float4 t7 = _uCB4_0 * t6.x + t6.y * _uCB4_1 + _uCB4_2 * t6.z + _uCB4_3 * i.position.w;
	float3 t8 = -t7.xyz * _pad_cb2[0].w + _pad_cb2[0].xyz;
	float t9 = dot(normalize(float3(t2, t3, t1)), normalize(t8));
	float t10 = sqrt(-t9 * t9 + 1) * _pad_cb3[5].z;
	float3 t11 = _pad_cb3[5].z != 0 ? -normalize(float3(t2, t3, t1)) * t10 + t7.xyz : t7.xyz;
	float4 t12 = _uCB5_17 * t11.x + t11.y * _uCB5_18 + _uCB5_19 * t11.z;
	float t13 = i.tangent.w * _uCB4_9.w;
	float4 t14 = _uCB5_20 * t7.w;
	float t15 = t14.z + t12.z + max(min(_pad_cb3[5].x / (t14.w + t12.w), 0), -1);
	float3 t16 = _uCB4_0.xyz * t6.x + t6.y * _uCB4_1.xyz + _uCB4_2.xyz * t6.z;
	o.sv_position = float4(t14.xy + t12.xy, lerp(t15, min(t14.w + t12.w, t15), _pad_cb3[5].y), t14.w + t12.w);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = float4(normalize(t0.xzy).x, t13 * (normalize(float3(t1, t2, t3)).z * normalize(t0.xzy).y - normalize(t0.xzy).z * normalize(float3(t1, t2, t3)).x), normalize(float3(t1, t2, t3)).y, _uCB4_3.x * i.position.w + t16.x);
	o.texcoord3 = float4(normalize(t0.xzy).z, t13 * (normalize(float3(t1, t2, t3)).x * normalize(t0.xzy).x - normalize(t0.xzy).y * normalize(float3(t1, t2, t3)).y), normalize(float3(t1, t2, t3)).z, _uCB4_3.y * i.position.w + t16.y);
	o.texcoord4 = float4(normalize(t0.xzy).y, t13 * (normalize(float3(t1, t2, t3)).y * normalize(t0.xzy).z - normalize(t0.xzy).x * normalize(float3(t1, t2, t3)).z), normalize(float3(t1, t2, t3)).x, _uCB4_3.z * i.position.w + t16.z);

	return o;
}
