Shader "Sandbox/VolumetricLight"
{
    Properties
{
		[HideInInspector]_MainTex ("Texture", 2D) = "white" {}
		[HideInInspector]_ZTest ("ZTest", Float) = 0
		[HideInInspector]_LightColor("_LightColor", Color) = (1,1,1,1)
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _DitherTexture ("DitherTexture", 2D) = "white" {}
        _LightTextureB0 ("LightTextureB0", 2D) = "white" {}
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
        _CascadeShadowMapTexture ("CascadeShadowMapTexture", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" }
        LOD 200
        Pass
        {
			Cull Front
			ZWrite Off
			ZTest Always
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

struct PS_IN
{
	noperspective float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _DitherTexture;
Texture2D _LightTextureB0;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__DitherTexture;
SamplerState sampler__LightTextureB0;

float4x4 _WorldViewProj;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _LightPos;
float4 _LightColor;
float4 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
float4 _SampleCount;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[19];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;


	VS_OUT o;

	float4 t0 = position.x * cb0[15] + position.y * cb0[16] + position.z * cb0[17];
	float t1 = 0.5 * (position.w * cb0[18].w + t0.w);
	o.sv_position = position.w * cb0[18] + t0;
	o.texcoord = float4(0.5 * (position.w * cb0[18].x + t0.x) + t1, 0.5 * (position.w * cb0[18].y + t0.y) * cb1[5].x + t1, position.w * cb0[18].zw + t0.zw);
	o.texcoord1 = position.x * cb2[0].xyz + position.y * cb2[1].xyz + position.z * cb2[2].xyz + position.w * cb2[3].xyz;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[34];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _LightPos;
cb0[5] = _LightColor;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
cb0[28] = _VolumetricLight;
cb0[29] = _MieG;
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, _SampleCount.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	float4 r3;
	int4 r4;
	float3 r5;
	float4 r6;
	r0.xy = i.texcoord.xy / i.texcoord.ww;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, r0.xy);
	r0.yzw = float3(0, 0, 1);
	r0.yzw = i.texcoord1.xyz + -(cb1[4].xyz);
	r1.x = asint(dot(r0.yzw, r0.yzw));
	r1.x = asint(sqrt(asfloat(r1.x)));
	r0.yzw = r0.yzw / asfloat(r1.xxx);
	r0.x = cb1[7].z * r0.x + cb1[7].w;
	r0.x = 1 / r0.x;
	r1.y = asint(dot(cb0[27].xyz, r0.yzw));
	r0.x = r0.x / asfloat(r1.y);
	r0.x = min(r0.x, asfloat(r1.x));
	r1.xy = asint(floor(i.sv_position.xy));
	r1.xy = asint(asfloat(r1.xy) * float2(0.125, 0.125));
	r1.zw = (asfloat(r1.xy) >= -(asfloat(r1.xy))) ? -1 : 0;
	r1.xy = asint(frac(abs(asfloat(r1.xy))));
	r1.xy = (r1.zw != 0) ? r1.xy : asint(-(asfloat(r1.xy)));
	r1.xy = asint(asfloat(r1.xy) + float2(0.0625, 0.0625));
	r1.x = asint(_DitherTexture.Sample(sampler__DitherTexture, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = asint((float)asint(cb0[33].y));
	r0.x = r0.x / asfloat(r1.x);
	r1.xyz = asint(r0.xxx * r0.yzw);
	r1.xyz = asint(asfloat(r1.xyz) * asfloat(r1.www) + cb1[4].xyz);
	r2.xyz = -(asfloat(r1.xyz)) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(sqrt(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[28].y);
	r1.w = asint(asfloat(r1.w) * 0.5);
	r2.x = r0.x * cb0[28].x;
	r2.yzw = asfloat(r1.xyz);
	r3.xyz = float3(0, 0, 0);
	r3.w = asfloat(r1.w);
	r4.x = 0;
	[loop]
	while (true) {
		r4.y = (r4.x >= asint(cb0[33].y)) ? -1 : 0;
		if (r4.y != 0) break;
		r4.yzw = asint(r2.yzw + -(cb0[4].xyz));
		r5.x = dot(asfloat(r4.yzw), asfloat(r4.yzw));
		r5.y = r5.x * cb0[4].w;
		r6.x = _LightTextureB0.Sample(sampler__LightTextureB0, r5.yy);
		r6.yzw = float3(0, 0, 1);
		r3.w = cb0[28].y * r0.x + r3.w;
		r5.y = r2.x * r6.x;
		r5.z = r3.w * -1.44269502;
		r5.z = exp2(r5.z);
		r5.y = r5.z * r5.y;
		r5.x = rsqrt(r5.x);
		r4.yzw = asint(asfloat(r4.yzw) * r5.xxx);
		r4.y = asint(dot(asfloat(r4.yzw), -(r0.yzw)));
		r4.y = asint(-(cb0[29].z) * asfloat(r4.y) + cb0[29].y);
		r4.y = asint(log2(asfloat(r4.y)));
		r4.y = asint(asfloat(r4.y) * 1.5);
		r4.y = asint(exp2(asfloat(r4.y)));
		r4.y = asint(cb0[29].x / asfloat(r4.y));
		r4.y = asint(asfloat(r4.y) * cb0[29].w);
		r3.xyz = r5.yyy * asfloat(r4.yyy) + r3.xyz;
		r2.yzw = r0.yzw * r0.xxx + r2.yzw;
		r4.x = r4.x + 1;
	}
	r0.xyz = r3.xyz * cb0[5].xyz;
	o.xyz = max(r0.xyz, float3(0, 0, 0));
	o.w = 0;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Front
			ZWrite Off
			ZTest Always
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

struct PS_IN
{
	noperspective float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _DitherTexture;
Texture2D _LightTexture0;
Texture2D _LightTextureB0;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__DitherTexture;
SamplerState sampler__LightTexture0;
SamplerState sampler__LightTextureB0;

float4x4 _WorldViewProj;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _LightPos;
float4 _LightColor;
float4x4 _MyLightMatrix0;
float4 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
float4 _SampleCount;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[19];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;


	VS_OUT o;

	float4 t0 = position.x * cb0[15] + position.y * cb0[16] + position.z * cb0[17];
	float t1 = 0.5 * (position.w * cb0[18].w + t0.w);
	o.sv_position = position.w * cb0[18] + t0;
	o.texcoord = float4(0.5 * (position.w * cb0[18].x + t0.x) + t1, 0.5 * (position.w * cb0[18].y + t0.y) * cb1[5].x + t1, position.w * cb0[18].zw + t0.zw);
	o.texcoord1 = position.x * cb2[0].xyz + position.y * cb2[1].xyz + position.z * cb2[2].xyz + position.w * cb2[3].xyz;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[34];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _LightPos;
cb0[5] = _LightColor;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(_MyLightMatrix0[0][0], _MyLightMatrix0[1][0], _MyLightMatrix0[2][0], _MyLightMatrix0[3][0]);
cb0[20] = float4(_MyLightMatrix0[0][1], _MyLightMatrix0[1][1], _MyLightMatrix0[2][1], _MyLightMatrix0[3][1]);
cb0[21] = float4(_MyLightMatrix0[0][2], _MyLightMatrix0[1][2], _MyLightMatrix0[2][2], _MyLightMatrix0[3][2]);
cb0[22] = float4(_MyLightMatrix0[0][3], _MyLightMatrix0[1][3], _MyLightMatrix0[2][3], _MyLightMatrix0[3][3]);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
cb0[28] = _VolumetricLight;
cb0[29] = _MieG;
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, _SampleCount.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	float4 r3;
	int4 r4;
	int3 r5;
	float4 r6;
	r0.xy = i.texcoord.xy / i.texcoord.ww;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, r0.xy);
	r0.yzw = float3(0, 0, 1);
	r0.yzw = i.texcoord1.xyz + -(cb1[4].xyz);
	r1.x = asint(dot(r0.yzw, r0.yzw));
	r1.x = asint(sqrt(asfloat(r1.x)));
	r0.yzw = r0.yzw / asfloat(r1.xxx);
	r0.x = cb1[7].z * r0.x + cb1[7].w;
	r0.x = 1 / r0.x;
	r1.y = asint(dot(cb0[27].xyz, r0.yzw));
	r0.x = r0.x / asfloat(r1.y);
	r0.x = min(r0.x, asfloat(r1.x));
	r1.xy = asint(floor(i.sv_position.xy));
	r1.xy = asint(asfloat(r1.xy) * float2(0.125, 0.125));
	r1.zw = (asfloat(r1.xy) >= -(asfloat(r1.xy))) ? -1 : 0;
	r1.xy = asint(frac(abs(asfloat(r1.xy))));
	r1.xy = (r1.zw != 0) ? r1.xy : asint(-(asfloat(r1.xy)));
	r1.xy = asint(asfloat(r1.xy) + float2(0.0625, 0.0625));
	r1.x = asint(_DitherTexture.Sample(sampler__DitherTexture, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = asint((float)asint(cb0[33].y));
	r0.x = r0.x / asfloat(r1.x);
	r1.xyz = asint(r0.xxx * r0.yzw);
	r1.xyz = asint(asfloat(r1.xyz) * asfloat(r1.www) + cb1[4].xyz);
	r2.xyz = -(asfloat(r1.xyz)) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(sqrt(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[28].y);
	r1.w = asint(asfloat(r1.w) * 0.5);
	r2.x = r0.x * cb0[28].x;
	r2.yzw = float3(0, 0, 0);
	r3 = asfloat(r1);
	r4.x = 0;
	[loop]
	while (true) {
		r4.y = (r4.x >= asint(cb0[33].y)) ? -1 : 0;
		if (r4.y != 0) break;
		r4.yzw = asint(-(r3.xyz) + cb0[4].xyz);
		r5 = asint(r3.yyy * cb0[20].xyw);
		r5 = asint(cb0[19].xyw * r3.xxx + asfloat(r5.xyz));
		r5 = asint(cb0[21].xyw * r3.zzz + asfloat(r5.xyz));
		r5 = asint(asfloat(r5.xyz) + cb0[22].xyw);
		r5.xy = asint(asfloat(r5.xy) / asfloat(r5.zz));
		r6.x = _LightTexture0.SampleBias(sampler__LightTexture0, asfloat(r5.xy), -8);
		r6.yzw = float3(0, 0, 1);
		r5.x = (asfloat(r5.z) < 0) ? -1 : 0;
		r5.x = r5.x & 1065353216;
		r5.x = asint(asfloat(r5.x) * r6.w);
		r4.y = asint(dot(asfloat(r4.yzw), asfloat(r4.yzw)));
		r4.y = asint(asfloat(r4.y) * cb0[4].w);
		r6.x = _LightTextureB0.Sample(sampler__LightTextureB0, asfloat(r4.yy));
		r6.yzw = float3(0, 0, 1);
		r4.y = asint(asfloat(r5.x) * r6.x);
		r3.w = cb0[28].y * r0.x + r3.w;
		r4.y = asint(r2.x * asfloat(r4.y));
		r4.z = asint(r3.w * -1.44269502);
		r4.z = asint(exp2(asfloat(r4.z)));
		r4.y = asint(asfloat(r4.z) * asfloat(r4.y));
		r5 = asint(r3.xyz + -(cb0[4].xyz));
		r4.z = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
		r4.z = asint(rsqrt(asfloat(r4.z)));
		r5 = asint(asfloat(r4.zzz) * asfloat(r5.xyz));
		r4.z = asint(dot(asfloat(r5.xyz), -(r0.yzw)));
		r4.z = asint(-(cb0[29].z) * asfloat(r4.z) + cb0[29].y);
		r4.z = asint(log2(asfloat(r4.z)));
		r4.z = asint(asfloat(r4.z) * 1.5);
		r4.z = asint(exp2(asfloat(r4.z)));
		r4.z = asint(cb0[29].x / asfloat(r4.z));
		r4.z = asint(asfloat(r4.z) * cb0[29].w);
		r2.yzw = asfloat(r4.yyy) * asfloat(r4.zzz) + r2.yzw;
		r3.xyz = r0.yzw * r0.xxx + r3.xyz;
		r4.x = r4.x + 1;
	}
	r0.xyz = r2.yzw * cb0[5].xyz;
	o.xyz = max(r0.xyz, float3(0, 0, 0));
	o.w = 0;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest [_ZTest]
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

struct PS_IN
{
	noperspective float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _DitherTexture;
Texture2D _LightTextureB0;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__DitherTexture;
SamplerState sampler__LightTextureB0;

float4x4 _WorldViewProj;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _LightPos;
float4 _LightColor;
float4 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
float4 _SampleCount;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[19];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;


	VS_OUT o;

	float4 t0 = position.x * cb0[15] + position.y * cb0[16] + position.z * cb0[17];
	float t1 = 0.5 * (position.w * cb0[18].w + t0.w);
	o.sv_position = position.w * cb0[18] + t0;
	o.texcoord = float4(0.5 * (position.w * cb0[18].x + t0.x) + t1, 0.5 * (position.w * cb0[18].y + t0.y) * cb1[5].x + t1, position.w * cb0[18].zw + t0.zw);
	o.texcoord1 = position.x * cb2[0].xyz + position.y * cb2[1].xyz + position.z * cb2[2].xyz + position.w * cb2[3].xyz;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[34];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _LightPos;
cb0[5] = _LightColor;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
cb0[28] = _VolumetricLight;
cb0[29] = _MieG;
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, _SampleCount.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float3 r5;
	float4 r6;
	r0.xy = i.texcoord.xy / i.texcoord.ww;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, r0.xy);
	r0.yzw = float3(0, 0, 1);
	r0.yzw = i.texcoord1.xyz + -(cb1[4].xyz);
	r1.x = dot(r0.yzw, r0.yzw);
	r1.x = sqrt(r1.x);
	r0.yzw = r0.yzw / r1.xxx;
	r1.xyz = -(cb0[4].xyz) + cb1[4].xyz;
	r1.w = dot(r0.yzw, r1.xyz);
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = -(cb0[28].z) * cb0[28].z + r1.x;
	r1.x = r1.w * r1.w + -(r1.x);
	r1.x = sqrt(r1.x);
	r1.y = -(r1.x) + -(r1.w);
	r1.x = r1.x + -(r1.w);
	r0.x = cb1[7].z * r0.x + cb1[7].w;
	r0.x = 1 / r0.x;
	r1.z = dot(cb0[27].xyz, r0.yzw);
	r0.x = r0.x / r1.z;
	r0.x = min(r0.x, r1.x);
	r1.xzw = r0.yzw * r1.yyy + cb1[4].xyz;
	r0.x = -(r1.y) + r0.x;
	r2.xy = asint(floor(i.sv_position.xy));
	r2.xy = asint(asfloat(r2.xy) * float2(0.125, 0.125));
	r2.zw = (asfloat(r2.xy) >= -(asfloat(r2.xy))) ? -1 : 0;
	r2.xy = asint(frac(abs(asfloat(r2.xy))));
	r2.xy = (r2.zw != 0) ? r2.xy : asint(-(asfloat(r2.xy)));
	r2.xy = asint(asfloat(r2.xy) + float2(0.0625, 0.0625));
	r2.x = asint(_DitherTexture.Sample(sampler__DitherTexture, asfloat(r2.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r1.y = (float)asint(cb0[33].y);
	r0.x = r0.x / r1.y;
	r2.xyz = asint(r0.xxx * r0.yzw);
	r1.xyz = asfloat(r2.xyz) * asfloat(r2.www) + r1.xzw;
	r2.xyz = asint(-(r1.xyz) + cb1[4].xyz);
	r1.w = dot(asfloat(r2.xyz), asfloat(r2.xyz));
	r1.w = sqrt(r1.w);
	r1.w = r1.w * cb0[28].y;
	r1.w = r1.w * 0.5;
	r2.x = asint(r0.x * cb0[28].x);
	r2.yzw = asint(r1.xyz);
	r3.xyz = float3(0, 0, 0);
	r3.w = r1.w;
	r4.x = 0;
	[loop]
	while (true) {
		r4.y = (r4.x >= asint(cb0[33].y)) ? -1 : 0;
		if (r4.y != 0) break;
		r4.yzw = asint(asfloat(r2.yzw) + -(cb0[4].xyz));
		r5.x = dot(asfloat(r4.yzw), asfloat(r4.yzw));
		r5.y = r5.x * cb0[4].w;
		r6.x = _LightTextureB0.Sample(sampler__LightTextureB0, r5.yy);
		r6.yzw = float3(0, 0, 1);
		r3.w = cb0[28].y * r0.x + r3.w;
		r5.y = asfloat(r2.x) * r6.x;
		r5.z = r3.w * -1.44269502;
		r5.z = exp2(r5.z);
		r5.y = r5.z * r5.y;
		r5.x = rsqrt(r5.x);
		r4.yzw = asint(asfloat(r4.yzw) * r5.xxx);
		r4.y = asint(dot(asfloat(r4.yzw), -(r0.yzw)));
		r4.y = asint(-(cb0[29].z) * asfloat(r4.y) + cb0[29].y);
		r4.y = asint(log2(asfloat(r4.y)));
		r4.y = asint(asfloat(r4.y) * 1.5);
		r4.y = asint(exp2(asfloat(r4.y)));
		r4.y = asint(cb0[29].x / asfloat(r4.y));
		r4.y = asint(asfloat(r4.y) * cb0[29].w);
		r3.xyz = r5.yyy * asfloat(r4.yyy) + r3.xyz;
		r2.yzw = asint(r0.yzw * r0.xxx + asfloat(r2.yzw));
		r4.x = r4.x + 1;
	}
	r0.xyz = r3.xyz * cb0[5].xyz;
	o.xyz = max(r0.xyz, float3(0, 0, 0));
	o.w = 0;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest [_ZTest]
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

struct PS_IN
{
	noperspective float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _DitherTexture;
Texture2D _LightTexture0;
Texture2D _LightTextureB0;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__DitherTexture;
SamplerState sampler__LightTexture0;
SamplerState sampler__LightTextureB0;

float4x4 _WorldViewProj;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _LightPos;
float4 _LightColor;
float4x4 _MyLightMatrix0;
float4 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
float4 _SampleCount;
float4 _CosAngle;
float4 _ConeAxis;
float4 _ConeApex;
float4 _PlaneD;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[19];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;


	VS_OUT o;

	float4 t0 = position.x * cb0[15] + position.y * cb0[16] + position.z * cb0[17];
	float t1 = 0.5 * (position.w * cb0[18].w + t0.w);
	o.sv_position = position.w * cb0[18] + t0;
	o.texcoord = float4(0.5 * (position.w * cb0[18].x + t0.x) + t1, 0.5 * (position.w * cb0[18].y + t0.y) * cb1[5].x + t1, position.w * cb0[18].zw + t0.zw);
	o.texcoord1 = position.x * cb2[0].xyz + position.y * cb2[1].xyz + position.z * cb2[2].xyz + position.w * cb2[3].xyz;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[37];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _LightPos;
cb0[5] = _LightColor;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(_MyLightMatrix0[0][0], _MyLightMatrix0[1][0], _MyLightMatrix0[2][0], _MyLightMatrix0[3][0]);
cb0[20] = float4(_MyLightMatrix0[0][1], _MyLightMatrix0[1][1], _MyLightMatrix0[2][1], _MyLightMatrix0[3][1]);
cb0[21] = float4(_MyLightMatrix0[0][2], _MyLightMatrix0[1][2], _MyLightMatrix0[2][2], _MyLightMatrix0[3][2]);
cb0[22] = float4(_MyLightMatrix0[0][3], _MyLightMatrix0[1][3], _MyLightMatrix0[2][3], _MyLightMatrix0[3][3]);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
cb0[28] = _VolumetricLight;
cb0[29] = _MieG;
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, _SampleCount.x, _CosAngle.x, 0.0);
cb0[34] = _ConeAxis;
cb0[35] = _ConeApex;
cb0[36] = float4(_PlaneD.x, 0.0, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	int4 r4;
	int3 r5;
	float4 r6;
	r0.xy = i.texcoord.xy / i.texcoord.ww;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, r0.xy);
	r0.yzw = float3(0, 0, 1);
	r0.yzw = i.texcoord1.xyz + -(cb1[4].xyz);
	r1.x = asint(dot(r0.yzw, r0.yzw));
	r1.x = asint(sqrt(asfloat(r1.x)));
	r0.yzw = r0.yzw / asfloat(r1.xxx);
	r1.yzw = asint(r0.yzw * float3(0.00100000005, 0.00100000005, 0.00100000005) + i.texcoord1.xyz);
	r2.x = asint(dot(cb0[34].xyz, r0.yzw));
	r2.y = asint(dot(cb0[34].xyz, asfloat(r1.yzw)));
	r2.y = asint(asfloat(r2.y) + cb0[36].x);
	r2.y = asint(-(asfloat(r2.y)) / asfloat(r2.x));
	r2.z = (asfloat(r2.y) < 0) ? -1 : 0;
	r2.y = (r2.z != 0) ? 1203982336 : r2.y;
	r1.yzw = asint(asfloat(r1.yzw) + -(cb0[35].xyz));
	r2.z = asint(dot(r0.yzw, r0.yzw));
	r2.w = asint(dot(asfloat(r1.yzw), cb0[34].xyz));
	r3.x = asint(dot(asfloat(r1.yzw), r0.yzw));
	r1.y = asint(dot(asfloat(r1.yzw), asfloat(r1.yzw)));
	r1.z = asint(cb0[33].z * cb0[33].z);
	r1.w = asint(asfloat(r1.z) * asfloat(r2.z));
	r1.w = asint(asfloat(r2.x) * asfloat(r2.x) + -(asfloat(r1.w)));
	r2.z = asint(asfloat(r1.z) * asfloat(r3.x));
	r2.z = asint(asfloat(r2.w) * asfloat(r2.x) + -(asfloat(r2.z)));
	r2.z = asint(asfloat(r2.z) + asfloat(r2.z));
	r1.y = asint(asfloat(r1.z) * asfloat(r1.y));
	r1.y = asint(asfloat(r2.w) * asfloat(r2.w) + -(asfloat(r1.y)));
	r1.y = asint(asfloat(r1.w) * asfloat(r1.y));
	r1.y = asint(asfloat(r1.y) * 4);
	r1.y = asint(asfloat(r2.z) * asfloat(r2.z) + -(asfloat(r1.y)));
	r1.z = (0 < asfloat(r1.y)) ? -1 : 0;
	r3.y = asint(sqrt(asfloat(r1.y)));
	r1.y = (0 < asfloat(r1.w)) ? -1 : 0;
	r3.z = (asfloat(r1.w) < 0) ? -1 : 0;
	r1.y = -(r1.y) + r3.z;
	r1.y = asint((float)r1.y);
	r3.x = asint(-(asfloat(r3.y)));
	r3.xy = asint(asfloat(r1.yy) * asfloat(r3.xy) + -(asfloat(r2.zz)));
	r1.y = asint(asfloat(r1.w) + asfloat(r1.w));
	r1.yw = asint(asfloat(r3.xy) / asfloat(r1.yy));
	r2.xz = asint(asfloat(r2.xx) * asfloat(r1.yw) + asfloat(r2.ww));
	r2.xz = (float2(0, 0) < asfloat(r2.xz)) ? -1 : 0;
	r3.xy = (float2(0, 0) < asfloat(r1.yw)) ? -1 : 0;
	r2.xz = r2.xz & r3.xy;
	r3.xy = r2.xz & int2(1065353216, 1065353216);
	r2.xz = (r2.xz != 0) ? int2(0, 0) : int2(1176256512, 1176256512);
	r1.yw = asint(asfloat(r1.yw) * asfloat(r3.xy) + asfloat(r2.xz));
	r1.yz = (r1.zz != 0) ? r1.yw : int2(1176256512, 1176256512);
	r0.x = cb1[7].z * r0.x + cb1[7].w;
	r0.x = 1 / r0.x;
	r1.w = asint(dot(cb0[27].xyz, r0.yzw));
	r0.x = r0.x / asfloat(r1.w);
	r0.x = -(asfloat(r1.x)) + r0.x;
	r1.x = asint(min(asfloat(r1.z), asfloat(r1.y)));
	r1.x = asint(min(asfloat(r1.x), asfloat(r2.y)));
	r0.x = min(r0.x, asfloat(r1.x));
	r1.xy = asint(floor(i.sv_position.xy));
	r1.xy = asint(asfloat(r1.xy) * float2(0.125, 0.125));
	r1.zw = (asfloat(r1.xy) >= -(asfloat(r1.xy))) ? -1 : 0;
	r1.xy = asint(frac(abs(asfloat(r1.xy))));
	r1.xy = (r1.zw != 0) ? r1.xy : asint(-(asfloat(r1.xy)));
	r1.xy = asint(asfloat(r1.xy) + float2(0.0625, 0.0625));
	r1.x = asint(_DitherTexture.Sample(sampler__DitherTexture, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = asint((float)asint(cb0[33].y));
	r0.x = r0.x / asfloat(r1.x);
	r1.xyz = asint(r0.xxx * r0.yzw);
	r1.xyz = asint(asfloat(r1.xyz) * asfloat(r1.www) + i.texcoord1.xyz);
	r2.xyz = asint(-(asfloat(r1.xyz)) + cb1[4].xyz);
	r1.w = asint(dot(asfloat(r2.xyz), asfloat(r2.xyz)));
	r1.w = asint(sqrt(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[28].y);
	r1.w = asint(asfloat(r1.w) * 0.5);
	r2.x = asint(r0.x * cb0[28].x);
	r2.yzw = int3(0, 0, 0);
	r3 = r1;
	r4.x = 0;
	[loop]
	while (true) {
		r4.y = (r4.x >= asint(cb0[33].y)) ? -1 : 0;
		if (r4.y != 0) break;
		r4.yzw = asint(-(asfloat(r3.xyz)) + cb0[4].xyz);
		r5 = asint(asfloat(r3.yyy) * cb0[20].xyw);
		r5 = asint(cb0[19].xyw * asfloat(r3.xxx) + asfloat(r5.xyz));
		r5 = asint(cb0[21].xyw * asfloat(r3.zzz) + asfloat(r5.xyz));
		r5 = asint(asfloat(r5.xyz) + cb0[22].xyw);
		r5.xy = asint(asfloat(r5.xy) / asfloat(r5.zz));
		r6.x = _LightTexture0.SampleBias(sampler__LightTexture0, asfloat(r5.xy), -8);
		r6.yzw = float3(0, 0, 1);
		r5.x = (asfloat(r5.z) < 0) ? -1 : 0;
		r5.x = r5.x & 1065353216;
		r5.x = asint(asfloat(r5.x) * r6.w);
		r4.y = asint(dot(asfloat(r4.yzw), asfloat(r4.yzw)));
		r4.y = asint(asfloat(r4.y) * cb0[4].w);
		r6.x = _LightTextureB0.Sample(sampler__LightTextureB0, asfloat(r4.yy));
		r6.yzw = float3(0, 0, 1);
		r4.y = asint(asfloat(r5.x) * r6.x);
		r3.w = asint(cb0[28].y * r0.x + asfloat(r3.w));
		r4.y = asint(asfloat(r2.x) * asfloat(r4.y));
		r4.z = asint(asfloat(r3.w) * -1.44269502);
		r4.z = asint(exp2(asfloat(r4.z)));
		r4.y = asint(asfloat(r4.z) * asfloat(r4.y));
		r5 = asint(asfloat(r3.xyz) + -(cb0[4].xyz));
		r4.z = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
		r4.z = asint(rsqrt(asfloat(r4.z)));
		r5 = asint(asfloat(r4.zzz) * asfloat(r5.xyz));
		r4.z = asint(dot(asfloat(r5.xyz), -(r0.yzw)));
		r4.z = asint(-(cb0[29].z) * asfloat(r4.z) + cb0[29].y);
		r4.z = asint(log2(asfloat(r4.z)));
		r4.z = asint(asfloat(r4.z) * 1.5);
		r4.z = asint(exp2(asfloat(r4.z)));
		r4.z = asint(cb0[29].x / asfloat(r4.z));
		r4.z = asint(asfloat(r4.z) * cb0[29].w);
		r2.yzw = asint(asfloat(r4.yyy) * asfloat(r4.zzz) + asfloat(r2.yzw));
		r3.xyz = asint(r0.yzw * r0.xxx + asfloat(r3.xyz));
		r4.x = r4.x + 1;
	}
	r0.xyz = asfloat(r2.yzw) * cb0[5].xyz;
	o.xyz = max(r0.xyz, float3(0, 0, 0));
	o.w = 0;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

struct PS_IN
{
	noperspective float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _CascadeShadowMapTexture;
Texture2D _DitherTexture;

SamplerState sampler__CameraDepthTexture;
SamplerComparisonState sampler__CascadeShadowMapTexture;
SamplerState sampler__DitherTexture;

float4 _FrustumCorners[4];
float4x4 unity_ObjectToWorld;
float4 glstate_lightmodel_ambient;
float4 unity_AmbientSky;
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
float4x4 glstate_matrix_projection;
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4x4 unity_MatrixVP;
float4 _LightDir;
float4 _LightColor;
float4 _VolumetricLight;
float4 _MieG;
float4 _MaxRayLength;
float4 _SampleCount;
float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _WorldSpaceLightPos0;
float4 _LightPositionRange;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 unity_LightPosition[8];
float4 unity_LightAtten[8];

VS_OUT vert(VS_IN i)
{
float4 cb0[64];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _FrustumCorners[0];
cb0[12] = _FrustumCorners[1];
cb0[13] = _FrustumCorners[2];
cb0[14] = _FrustumCorners[3];
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(0.0, 0.0, 0.0, 0.0);
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, 0.0, 0.0, 0.0);
cb0[59] = float4(0.0, 0.0, 0.0, 0.0);
cb0[60] = float4(0.0, 0.0, 0.0, 0.0);
cb0[61] = float4(0.0, 0.0, 0.0, 0.0);
cb0[62] = float4(0.0, 0.0, 0.0, 0.0);
cb0[63] = float4(0.0, 0.0, 0.0, 0.0);

float4 cb1[4];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb2[21];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
cb2[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb2[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb2[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb2[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb2[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb2[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb2[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb2[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb2[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb2[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb2[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb2[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb2[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb2[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb2[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb2[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	VS_OUT o;

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2] + cb1[3];
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord = i.texcoord;
	o.texcoord1 = cb0[11 + (uint)((uint)(2 * i.texcoord.y + i.texcoord.x))].xyz;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[34];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _LightDir;
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _LightColor;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = _VolumetricLight;
cb0[29] = _MieG;
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(_MaxRayLength.x, _SampleCount.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

float4 cb2[25];
cb2[0] = _WorldSpaceLightPos0;
cb2[1] = _LightPositionRange;
cb2[2] = _LightProjectionParams;
cb2[3] = unity_4LightPosX0;
cb2[4] = unity_4LightPosY0;
cb2[5] = unity_4LightPosZ0;
cb2[6] = unity_4LightAtten0;
cb2[7] = unity_LightColor[0];
cb2[8] = unity_LightColor[1];
cb2[9] = unity_LightColor[2];
cb2[10] = unity_LightColor[3];
cb2[11] = unity_LightColor[4];
cb2[12] = unity_LightColor[5];
cb2[13] = unity_LightColor[6];
cb2[14] = unity_LightColor[7];
cb2[15] = unity_LightPosition[0];
cb2[16] = unity_LightPosition[1];
cb2[17] = unity_LightPosition[2];
cb2[18] = unity_LightPosition[3];
cb2[19] = unity_LightPosition[4];
cb2[20] = unity_LightPosition[5];
cb2[21] = unity_LightPosition[6];
cb2[22] = unity_LightPosition[7];
cb2[23] = unity_LightAtten[0];
cb2[24] = unity_LightAtten[1];


	float4 o;

	int4 r0;
	float4 r1;
	int4 r2;
	int4 r4;
	int4 r3;
	int4 r5;
	int4 r6;
	float3 r7;
	float3 r8;
	float3 r9;
	r0.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(cb1[7].x * asfloat(r0.x) + cb1[7].y);
	r0.x = asint(1 / asfloat(r0.x));
	r0.yzw = asint(i.texcoord1.xyz + -(cb1[4].xyz));
	r0.yzw = asint(asfloat(r0.xxx) * asfloat(r0.yzw));
	r1.x = dot(asfloat(r0.yzw), asfloat(r0.yzw));
	r1.x = sqrt(r1.x);
	r0.yzw = asint(asfloat(r0.yzw) / r1.xxx);
	r1.x = min(r1.x, cb0[33].x);
	r1.yz = floor(i.sv_position.xy);
	r1.yz = r1.yz * float2(0.125, 0.125);
	r2.xy = (r1.yz >= -(r1.yz)) ? -1 : 0;
	r1.yz = frac(abs(r1.yz));
	r1.yz = (r2.xy != 0) ? r1.yz : -(r1.yz);
	r1.yz = r1.yz + float2(0.0625, 0.0625);
	r2.x = asint(_DitherTexture.Sample(sampler__DitherTexture, r1.yz));
	r2.yzw = asint(float3(0, 0, 1));
	r1.y = (float)asint(cb0[33].y);
	r1.x = r1.x / r1.y;
	r1.yzw = asfloat(r0.yzw) * r1.xxx;
	r1.yzw = r1.yzw * asfloat(r2.www) + cb1[4].xyz;
	r2.x = asint(dot(cb0[3].xyz, -(asfloat(r0.yzw))));
	r2.y = asint(-(cb2[24].x) + 1);
	r2.z = asint(r1.x * cb0[28].x);
	r4.xyz = asint(r1.yzw);
	r2.w = 0;
	r3 = int4(0, 0, 0, 0);
	while (true) {
		r4.w = (r3.w >= asint(cb0[33].y)) ? -1 : 0;
		if (r4.w != 0) break;
		r5.xyz = asint(asfloat(r4.xyz) + -(cb2[0].xyz));
		r6.xyz = asint(asfloat(r4.xyz) + -(cb2[1].xyz));
		r7 = asfloat(r4.xyz) + -(cb2[2].xyz);
		r8 = asfloat(r4.xyz) + -(cb2[3].xyz);
		r5.x = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
		r5.y = asint(dot(asfloat(r6.xyz), asfloat(r6.xyz)));
		r5.z = asint(dot(r7.xyz, r7.xyz));
		r5.w = asint(dot(r8.xyz, r8.xyz));
		r5 = (asfloat(r5) < cb2[4]) ? -1 : 0;
		r6 = r5 & int4(1065353216, 1065353216, 1065353216, 1065353216);
		r5.xyz = (r5.xyz != 0) ? int3(-1082130432, -1082130432, -1082130432) : int3(-2147483648, -2147483648, -2147483648);
		r5.xyz = asint(asfloat(r5.xyz) + asfloat(r6.yzw));
		r6.yzw = asint(max(asfloat(r5.xyz), float3(0, 0, 0)));
		r4.w = asint(dot(asfloat(r6), float4(1, 1, 1, 1)));
		r5.x = (asfloat(r4.w) < 4) ? -1 : 0;
		r5.yzw = asint(asfloat(r4.yyy) * cb2[9].xyz);
		r5.yzw = asint(cb2[8].xyz * asfloat(r4.xxx) + asfloat(r5.yzw));
		r5.yzw = asint(cb2[10].xyz * asfloat(r4.zzz) + asfloat(r5.yzw));
		r5.yzw = asint(asfloat(r5.yzw) + cb2[11].xyz);
		r7 = asfloat(r4.yyy) * cb2[13].xyz;
		r7 = cb2[12].xyz * asfloat(r4.xxx) + r7.xyz;
		r7 = cb2[14].xyz * asfloat(r4.zzz) + r7.xyz;
		r7 = r7.xyz + cb2[15].xyz;
		r8 = asfloat(r4.yyy) * cb2[17].xyz;
		r8 = cb2[16].xyz * asfloat(r4.xxx) + r8.xyz;
		r8 = cb2[18].xyz * asfloat(r4.zzz) + r8.xyz;
		r8 = r8.xyz + cb2[19].xyz;
		r9 = asfloat(r4.yyy) * cb2[21].xyz;
		r9 = cb2[20].xyz * asfloat(r4.xxx) + r9.xyz;
		r9 = cb2[22].xyz * asfloat(r4.zzz) + r9.xyz;
		r9 = r9.xyz + cb2[23].xyz;
		r7 = asfloat(r6.yyy) * r7.xyz;
		r5.yzw = asint(asfloat(r5.yzw) * asfloat(r6.xxx) + r7.xyz);
		r5.yzw = asint(r8.xyz * asfloat(r6.zzz) + asfloat(r5.yzw));
		r5.yzw = asint(r9.xyz * asfloat(r6.www) + asfloat(r5.yzw));
		r4.w = asint(-(asfloat(r4.w)) + asfloat(r5.w));
		r4.w = asint(asfloat(r4.w) + 1);
		r4.w = asint(_CascadeShadowMapTexture.SampleCmpLevelZero(sampler__CascadeShadowMapTexture, asfloat(r5.yz), asfloat(r4.w)));
		r4.w = (r5.x != 0) ? r4.w : 1065353216;
		r4.w = asint(asfloat(r4.w) * asfloat(r2.y) + cb2[24].x);
		r2.w = asint(cb0[28].y * r1.x + asfloat(r2.w));
		r4.w = asint(asfloat(r2.z) * asfloat(r4.w));
		r5.x = asint(asfloat(r2.w) * -1.44269502);
		r5.x = asint(exp2(asfloat(r5.x)));
		r3.xyz = asint(asfloat(r4.www) * asfloat(r5.xxx) + asfloat(r3.xyz));
		r4.xyz = asint(asfloat(r0.yzw) * r1.xxx + asfloat(r4.xyz));
		r3.w = r3.w + 1;
	}
	r0.y = asint(-(cb0[29].z) * asfloat(r2.x) + cb0[29].y);
	r0.y = asint(log2(asfloat(r0.y)));
	r0.y = asint(asfloat(r0.y) * 1.5);
	r0.y = asint(exp2(asfloat(r0.y)));
	r0.y = asint(cb0[29].x / asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * cb0[29].w);
	r0.yzw = asint(asfloat(r0.yyy) * asfloat(r3.xyz));
	r0.yzw = asint(asfloat(r0.yzw) * cb0[5].xyz);
	o.xyz = max(asfloat(r0.yzw), float3(0, 0, 0));
	r0.y = asint(asfloat(r2.w) * -1.44269502);
	r0.y = asint(exp2(asfloat(r0.y)));
	r0.x = (0.999998987 < asfloat(r0.x)) ? -1 : 0;
	r0.z = asint(-(asfloat(r0.y)) + 1);
	r0.z = asint(cb0[28].w * asfloat(r0.z) + asfloat(r0.y));
	o.w = (r0.x != 0) ? asfloat(r0.z) : asfloat(r0.y);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
