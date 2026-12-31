Shader "UltimateWater/Underwater/Base IME"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _SubsurfaceScattering ("SubsurfaceScattering", 2D) = "white" {}
        _UnderwaterAbsorptionGradient ("UnderwaterAbsorptionGradient", 2D) = "white" {}
        _UnderwaterMask ("UnderwaterMask", 2D) = "white" {}
        _DistortionTex ("DistortionTex", 2D) = "white" {}
        _UnderwaterMask2 ("UnderwaterMask2", 2D) = "white" {}
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
};

Texture2D _MainTex;

SamplerState sampler__MainTex;

float4 _MainTex_TexelSize;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);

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
	o.texcoord1 = float2(i.texcoord.x, cb0[0].y < 0 ? 1 - i.texcoord.y : i.texcoord.y);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float2 r0;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy).xy;
	r0.y = (float)0;
	o.x = -(r0.y) + r0.x;
	o.yzw = float3(0, 0, 1);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;
Texture2D _SubsurfaceScattering;
Texture2D _UnderwaterAbsorptionGradient;
Texture2D _UnderwaterMask;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;
SamplerState sampler__SubsurfaceScattering;
SamplerState sampler__UnderwaterAbsorptionGradient;
SamplerState sampler__UnderwaterMask;

float4 _MainTex_TexelSize;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _Color;
float4x4 UNITY_MATRIX_VP_INVERSE;
float4 _LocalMapsCoords;
float4 _SurfaceOffset;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _UnderwaterLightFadeScale;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);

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
	o.texcoord1 = float2(i.texcoord.x, cb0[0].y < 0 ? 1 - i.texcoord.y : i.texcoord.y);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[19];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(_Color.x, _Color.y, _Color.z, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(UNITY_MATRIX_VP_INVERSE[0][0], UNITY_MATRIX_VP_INVERSE[1][0], UNITY_MATRIX_VP_INVERSE[2][0], UNITY_MATRIX_VP_INVERSE[3][0]);
cb0[4] = float4(UNITY_MATRIX_VP_INVERSE[0][1], UNITY_MATRIX_VP_INVERSE[1][1], UNITY_MATRIX_VP_INVERSE[2][1], UNITY_MATRIX_VP_INVERSE[3][1]);
cb0[5] = float4(UNITY_MATRIX_VP_INVERSE[0][2], UNITY_MATRIX_VP_INVERSE[1][2], UNITY_MATRIX_VP_INVERSE[2][2], UNITY_MATRIX_VP_INVERSE[3][2]);
cb0[6] = float4(UNITY_MATRIX_VP_INVERSE[0][3], UNITY_MATRIX_VP_INVERSE[1][3], UNITY_MATRIX_VP_INVERSE[2][3], UNITY_MATRIX_VP_INVERSE[3][3]);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = _LocalMapsCoords;
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = _SurfaceOffset;

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

float4 cb2[13];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
cb2[12] = float4(0.0, 0.0, _UnderwaterLightFadeScale.x, 0.0);


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	int4 r3;
	int4 r4;
	float4 r5;
	float3 r6;
	float3 r7;
	float4 r8;
	r0.x = _UnderwaterMask.Sample(sampler__UnderwaterMask, i.texcoord1).x;
	r0.y = _MainTex.Sample(sampler__MainTex, i.texcoord.xy).xyz;
	r0.zw = float2(0, 0);
	r1.xy = asint(i.texcoord1.xy * float2(2, 2) + float2(-1, -1));
	r2 = asfloat(r1.y) * cb0[4];
	r2 = cb0[3] * asfloat(r1.x) + r2;
	r2 = r2 + cb0[6];
	r2.xyz = r2.xyz / r2.www;
	r3.xyz = asint(r2.xyz + -(cb1[4].xyz));
	r1.z = asint(dot(asfloat(r3.xyz), asfloat(r3.xyz)));
	r1.z = asint(rsqrt(asfloat(r1.z)));
	r3.xyz = asint(asfloat(r1.zzz) * asfloat(r3.xyz));
	r3.xyz = asint(asfloat(r3.xyz) * float3(3, -3, 3));
	r1.z = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord1).x);
	r1.z = asint(cb1[7].z * asfloat(r1.z) + cb1[7].w);
	r1.z = asint(1 / asfloat(r1.z));
	r1.w = asint(-(r2.y) + cb0[18].y);
	r2.w = asfloat(r1.z) * asfloat(r3.y);
	r1.w = asint(r2.w * 0.5 + asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) * 0.00166666671);
	r4.x = asint(_UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, asfloat(r1.ww)).xyz);
	r4.yz = asint(float2(0, 0));
	r2.xz = r2.xz + cb0[18].xz;
	r5.xyz = r2.xyz;
	r6 = float3(0, 0, 0);
	r1.w = 1061158912;
	r2.w = 0;
	r3.w = 0;
	while (true) {
		r4.w = (r3.w >= 10) ? -1 : 0;
		if (r4.w != 0) break;
		r5.xyz = -(asfloat(r3.xyz)) * asfloat(r1.www) + r5.xyz;
		r2.w = asfloat(r1.w) + r2.w;
		r1.w = asint(asfloat(r1.w) * 1.5);
		r7.xy = r5.xz * cb0[12].zz + cb0[12].xy;
		r4.w = asint((float)0);
		r7.x = _SubsurfaceScattering.SampleLevel(sampler__SubsurfaceScattering, r7.xy, 3).xyz;
		r7.yz = float2(0, 0);
		r4.w = asint(-(asfloat(r4.w)) + r5.y);
		r5.w = asfloat(r4.w) * -0.00166666671;
		r8.x = _UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, r5.ww);
		r8.yzw = float3(0, 0, 1);
		r7 = r7.xyz * r8.www;
		r7 = asfloat(r1.www) * r7.xyz;
		r4.w = asint(asfloat(r4.w) * cb2[12].z);
		r4.w = asint(min(asfloat(r4.w), 0));
		r4.w = asint(-(r2.w) + asfloat(r4.w));
		r8.xyz = asfloat(r4.www) * r8.xyz;
		r8.xyz = r8.xyz * float3(1.44269502, 1.44269502, 1.44269502);
		r8.xyz = exp2(r8.xyz);
		r6 = r7.xyz * r8.xyz + r6.xyz;
		r3.w = r3.w + 1;
	}
	r2.xyz = r6.xyz * cb0[1].xyz;
	r3.xyz = asint(asfloat(r1.zzz) * -(asfloat(r4.xyz)));
	r3.xyz = asint(asfloat(r3.xyz) * float3(1.44269502, 1.44269502, 1.44269502));
	r3.xyz = asint(exp2(asfloat(r3.xyz)));
	r3.xyz = asint(-(asfloat(r3.xyz)) + float3(1, 1, 1));
	r3.xyz = asint(r0.xxx * asfloat(r3.xyz));
	r1.w = asint(cb1[5].z * 0.980000019);
	r1.z = (asfloat(r1.z) >= asfloat(r1.w)) ? -1 : 0;
	r3.xyz = (r1.zzz != 0) ? asint(r0.xxx) : r3.xyz;
	r0.x = dot(r2.xyz, r2.xyz);
	r0.x = sqrt(r0.x);
	r0.x = r0.x + 1;
	r0.x = 1 / r0.x;
	r0.x = r0.x * 2 + -1;
	r0.x = r0.x * r0.x;
	r1.x = asint(dot(asfloat(r1.xy), float2(23.1406918, 2.66514421)));
	r1.x = asint(cos(asfloat(r1.x)));
	r1.x = asint(asfloat(r1.x) * 123456);
	r1.x = asint(frac(asfloat(r1.x)));
	r0.x = r0.x * asfloat(r1.x);
	r0.x = r0.x * 0.0500000007 + 1;
	r1.xyz = asint(saturate(r0.xxx * asfloat(r3.xyz)));
	r2.xyz = cb0[1].xyz * r6.xyz + -(r0.yzw);
	o.xyz = asfloat(r1.xyz) * r2.xyz + r0.yzw;
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
};

Texture2D _DistortionTex;
Texture2D _MainTex;
Texture2D _UnderwaterMask;

SamplerState sampler__DistortionTex;
SamplerState sampler__MainTex;
SamplerState sampler__UnderwaterMask;

float4 _MainTex_TexelSize;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _DistortionIntensity;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);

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
	o.texcoord1 = float2(i.texcoord.x, cb0[0].y < 0 ? 1 - i.texcoord.y : i.texcoord.y);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[1];
cb0[0] = float4(0.0, 0.0, _DistortionIntensity.x, 0.0);


	float4 o;

	float3 r0;
	r0.x = _DistortionTex.Sample(sampler__DistortionTex, i.texcoord.xy).xy;
	r0.y = (float)0;
	r0.xy = r0.xy + float2(-0.75, -0.75);
	r0.z = _UnderwaterMask.Sample(sampler__UnderwaterMask, i.texcoord1).x;
	r0.xy = r0.zz * r0.xy;
	r0.xy = r0.xy * cb0[0].zz + i.texcoord.xy;
	o.x = _MainTex.Sample(sampler__MainTex, r0.xy);
	o.yzw = float3(0, 0, 1);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
};

Texture2D _UnderwaterMask2;

SamplerState sampler__UnderwaterMask2;

float4 _MainTex_TexelSize;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);


	VS_OUT o;

	o.sv_position = i.position;
	o.texcoord = i.texcoord;
	o.texcoord1 = -2 * cb0[0].xy + i.texcoord;
	o.texcoord2 = 2 * cb0[0].xy + i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	int3 r0;
	float3 r1;
	float3 r2;
	r0.x = asint(_UnderwaterMask2.Sample(sampler__UnderwaterMask2, i.texcoord.xy).x);
	r0.y = asint(_UnderwaterMask2.Sample(sampler__UnderwaterMask2, i.texcoord1).x);
	r0.z = asint(_UnderwaterMask2.Sample(sampler__UnderwaterMask2, i.texcoord2.xy).x);
	r1 = asfloat(r0.xyz) * float3(255, 255, 255);
	r0 = asint(asfloat(r0.xyz) * float3(510, 510, 510));
	r0 = (asfloat(r0.xyz) >= -(asfloat(r0.xyz))) ? -1 : 0;
	r2 = (r0.xyz != 0) ? float3(0.5, 0.5, 0.5) : float3(-0.5, -0.5, -0.5);
	r0 = (r0.xyz != 0) ? int3(1073741824, 1073741824, 1073741824) : int3(-1073741824, -1073741824, -1073741824);
	r1 = r1.xyz * r2.xyz;
	r1 = frac(r1.xyz);
	r0 = asint(asfloat(r0.xyz) * r1.xyz);
	r0.x = asint(dot(asfloat(r0.xyz), float3(1, 1, 1)));
	r0.x = (asfloat(r0.x) < 1.5) ? -1 : 0;
	o = (r0.x != 0) ? float4(0, 0, 0, 0) : float4(1, 1, 1, 1);

	return o;

}
            ENDCG
        }
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
};

Texture2D _MainTex;

SamplerState sampler__MainTex;

float4 _MainTex_TexelSize;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);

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
	o.texcoord1 = float2(i.texcoord.x, cb0[0].y < 0 ? 1 - i.texcoord.y : i.texcoord.y);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float2 r0;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy).xy;
	r0.y = (float)0;
	o.x = -(r0.y) + r0.x;
	o.yzw = float3(0, 0, 1);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;
Texture2D _SubsurfaceScattering;
Texture2D _UnderwaterAbsorptionGradient;
Texture2D _UnderwaterMask;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;
SamplerState sampler__SubsurfaceScattering;
SamplerState sampler__UnderwaterAbsorptionGradient;
SamplerState sampler__UnderwaterMask;

float4 _MainTex_TexelSize;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _Color;
float4x4 UNITY_MATRIX_VP_INVERSE;
float4 _LocalMapsCoords;
float4 _SurfaceOffset;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _UnderwaterLightFadeScale;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);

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
	o.texcoord1 = float2(i.texcoord.x, cb0[0].y < 0 ? 1 - i.texcoord.y : i.texcoord.y);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[19];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(_Color.x, _Color.y, _Color.z, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(UNITY_MATRIX_VP_INVERSE[0][0], UNITY_MATRIX_VP_INVERSE[1][0], UNITY_MATRIX_VP_INVERSE[2][0], UNITY_MATRIX_VP_INVERSE[3][0]);
cb0[4] = float4(UNITY_MATRIX_VP_INVERSE[0][1], UNITY_MATRIX_VP_INVERSE[1][1], UNITY_MATRIX_VP_INVERSE[2][1], UNITY_MATRIX_VP_INVERSE[3][1]);
cb0[5] = float4(UNITY_MATRIX_VP_INVERSE[0][2], UNITY_MATRIX_VP_INVERSE[1][2], UNITY_MATRIX_VP_INVERSE[2][2], UNITY_MATRIX_VP_INVERSE[3][2]);
cb0[6] = float4(UNITY_MATRIX_VP_INVERSE[0][3], UNITY_MATRIX_VP_INVERSE[1][3], UNITY_MATRIX_VP_INVERSE[2][3], UNITY_MATRIX_VP_INVERSE[3][3]);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = _LocalMapsCoords;
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = _SurfaceOffset;

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

float4 cb2[13];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
cb2[12] = float4(0.0, 0.0, _UnderwaterLightFadeScale.x, 0.0);


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	int4 r3;
	int4 r4;
	float4 r5;
	float3 r6;
	float3 r7;
	float4 r8;
	r0.x = _UnderwaterMask.Sample(sampler__UnderwaterMask, i.texcoord1).x;
	r0.y = _MainTex.Sample(sampler__MainTex, i.texcoord.xy).xyz;
	r0.zw = float2(0, 0);
	r1.xy = asint(i.texcoord1.xy * float2(2, 2) + float2(-1, -1));
	r2 = asfloat(r1.y) * cb0[4];
	r2 = cb0[3] * asfloat(r1.x) + r2;
	r2 = r2 + cb0[6];
	r2.xyz = r2.xyz / r2.www;
	r3.xyz = asint(r2.xyz + -(cb1[4].xyz));
	r1.z = asint(dot(asfloat(r3.xyz), asfloat(r3.xyz)));
	r1.z = asint(rsqrt(asfloat(r1.z)));
	r3.xyz = asint(asfloat(r1.zzz) * asfloat(r3.xyz));
	r3.xyz = asint(asfloat(r3.xyz) * float3(3, -3, 3));
	r1.z = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord1).x);
	r1.z = asint(cb1[7].z * asfloat(r1.z) + cb1[7].w);
	r1.z = asint(1 / asfloat(r1.z));
	r1.w = asint(-(r2.y) + cb0[18].y);
	r2.w = asfloat(r1.z) * asfloat(r3.y);
	r1.w = asint(r2.w * 0.5 + asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) * 0.00166666671);
	r4.x = asint(_UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, asfloat(r1.ww)).xyz);
	r4.yz = asint(float2(0, 0));
	r2.xz = r2.xz + cb0[18].xz;
	r5.xyz = r2.xyz;
	r6 = float3(0, 0, 0);
	r1.w = 1061158912;
	r2.w = 0;
	r3.w = 0;
	while (true) {
		r4.w = (r3.w >= 10) ? -1 : 0;
		if (r4.w != 0) break;
		r5.xyz = -(asfloat(r3.xyz)) * asfloat(r1.www) + r5.xyz;
		r2.w = asfloat(r1.w) + r2.w;
		r1.w = asint(asfloat(r1.w) * 1.5);
		r7.xy = r5.xz * cb0[12].zz + cb0[12].xy;
		r4.w = asint((float)0);
		r7.x = _SubsurfaceScattering.SampleLevel(sampler__SubsurfaceScattering, r7.xy, 3).xyz;
		r7.yz = float2(0, 0);
		r4.w = asint(-(asfloat(r4.w)) + r5.y);
		r5.w = asfloat(r4.w) * -0.00166666671;
		r8.x = _UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, r5.ww);
		r8.yzw = float3(0, 0, 1);
		r7 = r7.xyz * r8.www;
		r7 = asfloat(r1.www) * r7.xyz;
		r4.w = asint(asfloat(r4.w) * cb2[12].z);
		r4.w = asint(min(asfloat(r4.w), 0));
		r4.w = asint(-(r2.w) + asfloat(r4.w));
		r8.xyz = asfloat(r4.www) * r8.xyz;
		r8.xyz = r8.xyz * float3(1.44269502, 1.44269502, 1.44269502);
		r8.xyz = exp2(r8.xyz);
		r6 = r7.xyz * r8.xyz + r6.xyz;
		r3.w = r3.w + 1;
	}
	r2.xyz = r6.xyz * cb0[1].xyz;
	r3.xyz = asint(asfloat(r1.zzz) * -(asfloat(r4.xyz)));
	r3.xyz = asint(asfloat(r3.xyz) * float3(1.44269502, 1.44269502, 1.44269502));
	r3.xyz = asint(exp2(asfloat(r3.xyz)));
	r3.xyz = asint(-(asfloat(r3.xyz)) + float3(1, 1, 1));
	r3.xyz = asint(r0.xxx * asfloat(r3.xyz));
	r1.w = asint(cb1[5].z * 0.980000019);
	r1.z = (asfloat(r1.z) >= asfloat(r1.w)) ? -1 : 0;
	r3.xyz = (r1.zzz != 0) ? asint(r0.xxx) : r3.xyz;
	r0.x = dot(r2.xyz, r2.xyz);
	r0.x = sqrt(r0.x);
	r0.x = r0.x + 1;
	r0.x = 1 / r0.x;
	r0.x = r0.x * 2 + -1;
	r0.x = r0.x * r0.x;
	r1.x = asint(dot(asfloat(r1.xy), float2(23.1406918, 2.66514421)));
	r1.x = asint(cos(asfloat(r1.x)));
	r1.x = asint(asfloat(r1.x) * 123456);
	r1.x = asint(frac(asfloat(r1.x)));
	r0.x = r0.x * asfloat(r1.x);
	r0.x = r0.x * 0.0500000007 + 1;
	r1.xyz = asint(saturate(r0.xxx * asfloat(r3.xyz)));
	r2.xyz = cb0[1].xyz * r6.xyz + -(r0.yzw);
	o.xyz = asfloat(r1.xyz) * r2.xyz + r0.yzw;
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
};

Texture2D _DistortionTex;
Texture2D _MainTex;
Texture2D _UnderwaterMask;

SamplerState sampler__DistortionTex;
SamplerState sampler__MainTex;
SamplerState sampler__UnderwaterMask;

float4 _MainTex_TexelSize;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _DistortionIntensity;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);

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
	o.texcoord1 = float2(i.texcoord.x, cb0[0].y < 0 ? 1 - i.texcoord.y : i.texcoord.y);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[1];
cb0[0] = float4(0.0, 0.0, _DistortionIntensity.x, 0.0);


	float4 o;

	float3 r0;
	r0.x = _DistortionTex.Sample(sampler__DistortionTex, i.texcoord.xy).xy;
	r0.y = (float)0;
	r0.xy = r0.xy + float2(-0.75, -0.75);
	r0.z = _UnderwaterMask.Sample(sampler__UnderwaterMask, i.texcoord1).x;
	r0.xy = r0.zz * r0.xy;
	r0.xy = r0.xy * cb0[0].zz + i.texcoord.xy;
	o.x = _MainTex.Sample(sampler__MainTex, r0.xy);
	o.yzw = float3(0, 0, 1);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
};

Texture2D _UnderwaterMask2;

SamplerState sampler__UnderwaterMask2;

float4 _MainTex_TexelSize;

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);


	VS_OUT o;

	o.sv_position = i.position;
	o.texcoord = i.texcoord;
	o.texcoord1 = -2 * cb0[0].xy + i.texcoord;
	o.texcoord2 = 2 * cb0[0].xy + i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	int3 r0;
	float3 r1;
	float3 r2;
	r0.x = asint(_UnderwaterMask2.Sample(sampler__UnderwaterMask2, i.texcoord.xy).x);
	r0.y = asint(_UnderwaterMask2.Sample(sampler__UnderwaterMask2, i.texcoord1).x);
	r0.z = asint(_UnderwaterMask2.Sample(sampler__UnderwaterMask2, i.texcoord2.xy).x);
	r1 = asfloat(r0.xyz) * float3(255, 255, 255);
	r0 = asint(asfloat(r0.xyz) * float3(510, 510, 510));
	r0 = (asfloat(r0.xyz) >= -(asfloat(r0.xyz))) ? -1 : 0;
	r2 = (r0.xyz != 0) ? float3(0.5, 0.5, 0.5) : float3(-0.5, -0.5, -0.5);
	r0 = (r0.xyz != 0) ? int3(1073741824, 1073741824, 1073741824) : int3(-1073741824, -1073741824, -1073741824);
	r1 = r1.xyz * r2.xyz;
	r1 = frac(r1.xyz);
	r0 = asint(asfloat(r0.xyz) * r1.xyz);
	r0.x = asint(dot(asfloat(r0.xyz), float3(1, 1, 1)));
	r0.x = (asfloat(r0.x) < 1.5) ? -1 : 0;
	o = (r0.x != 0) ? float4(0, 0, 0, 0) : float4(1, 1, 1, 1);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
