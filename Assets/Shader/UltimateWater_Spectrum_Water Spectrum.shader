Shader "UltimateWater/Spectrum/Water Spectrum"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
		_TileSizeLookup ("", 2D) = "" {}
		_Gravity ("", Float) = 9.81
		_PlaneSizeInv ("", Float) = 0.01
		_TargetResolution ("", Vector) = (256,256,256,256)
		_LoopDuration ("", Float) = 10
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
Texture2D _TileSizeLookup;

SamplerState sampler__MainTex;
SamplerState sampler__TileSizeLookup;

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
float4 _RenderTime;
float4 _Gravity;
float4 _TargetResolution;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _MainTex_TexelSize;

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
	o.texcoord = 2 * (-0.5 * cb0[3].xy + i.texcoord);
	o.texcoord1 = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(_RenderTime.x, _Gravity.x, _TargetResolution.x, _TargetResolution.y);
cb0[3] = _MainTex_TexelSize;


	float4 o;

	int4 r0;
	float4 r1;
	float r2;
	float4 r3;
	r0.xy = asint(i.texcoord.xy + float2(0.5, 0.5));
	r0.xy = asint(frac(asfloat(r0.xy)));
	r0.xy = asint(asfloat(r0.xy) + float2(-0.5, -0.5));
	r0.zw = (i.texcoord1.xy >= float2(0.5, 0.5)) ? -1 : 0;
	r0.zw = r0.zw & int2(1065353216, 1065353216);
	r1.x = _TileSizeLookup.Sample(sampler__TileSizeLookup, asfloat(r0.zw));
	r1.yzw = float3(0, 0, 1);
	r1.zw = r1.zz * cb0[2].zw;
	r1.xy = r1.xy + -(i.texcoord1.xy);
	r1.xy = r1.xy + cb0[3].xy;
	r0.xy = asint(asfloat(r0.xy) * r1.zw);
	r0.xy = asint(asfloat(r0.xy) * float2(6.28318548, 6.28318548));
	r0.x = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * cb0[2].y);
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * cb0[2].x);
	float angle0 = asfloat(r0.x);
	r0.x = asint(sin(angle0));
	r2 = cos(angle0);
	r1.zw = r1.xy + r1.xy;
	r1.zw = floor(r1.zw);
	r0.yz = (asfloat(r0.zw) != r1.zw) ? -1 : 0;
	r0.yz = asint((r0.yz != 0) ? i.texcoord1.xy : r1.xy);
	r1.x = _MainTex.Sample(sampler__MainTex, asfloat(r0.yz));
	r1.yzw = float3(0, 0, 1);
	r3.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r3.yzw = float3(0, 0, 1);
	r0.yz = asint(r1.xy + r3.xy);
	r1.xy = -(r1.xy) + r3.xy;
	r0.z = asint(asfloat(r0.x) * asfloat(r0.z));
	o.x = asfloat(r0.y) * r2.x + -(asfloat(r0.z));
	r0.y = asint(r2.x * r1.y);
	o.y = r1.x * asfloat(r0.x) + asfloat(r0.y);
	o.zw = float2(0, 1);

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

Texture2D _MainTex;
Texture2D _TileSizeLookup;

SamplerState sampler__MainTex;
SamplerState sampler__TileSizeLookup;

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
float4 _RenderTime;
float4 _Gravity;
float4 _TargetResolution;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _MainTex_TexelSize;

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
	o.texcoord = 2 * (-0.5 * cb0[3].xy + i.texcoord);
	o.texcoord1 = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(_RenderTime.x, _Gravity.x, _TargetResolution.x, _TargetResolution.y);
cb0[3] = _MainTex_TexelSize;


	float4 o;

	int4 r0;
	float4 r1;
	float4 r2;
	float r3;
	r0.xy = (i.texcoord1.xy >= float2(0.5, 0.5)) ? -1 : 0;
	r0.xy = r0.xy & int2(1065353216, 1065353216);
	r1.x = _TileSizeLookup.Sample(sampler__TileSizeLookup, asfloat(r0.xy));
	r1.yzw = float3(0, 0, 1);
	r0.zw = asint(r1.xy + -(i.texcoord1.xy));
	r1.xy = r1.zz * cb0[2].zw;
	r0.zw = asint(asfloat(r0.zw) + cb0[3].xy);
	r1.zw = asfloat(r0.zw) + asfloat(r0.zw);
	r1.zw = floor(r1.zw);
	r0.xy = (asfloat(r0.xy) != r1.zw) ? -1 : 0;
	r0.xy = (r0.xy != 0) ? asint(i.texcoord1.xy) : r0.zw;
	r0.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r0.zw = asint(-(asfloat(r0.xy)) + r2.xy);
	r0.xy = asint(asfloat(r0.xy) + r2.xy);
	r1.zw = i.texcoord.xy + float2(0.5, 0.5);
	r1.zw = frac(r1.zw);
	r1.zw = r1.zw + float2(-0.5, -0.5);
	r1.xy = r1.zw * r1.xy;
	r1.xy = r1.xy * float2(6.28318548, 6.28318548);
	r1.z = dot(r1.xy, r1.xy);
	r1.z = sqrt(r1.z);
	r1.z = r1.z * cb0[2].y;
	r1.z = sqrt(r1.z);
	r1.z = r1.z * cb0[2].x;
	r2.x = sin(r1.z);
	r3 = cos(r1.z);
	r0.w = asint(asfloat(r0.w) * r3.x);
	r0.z = asint(asfloat(r0.z) * r2.x + asfloat(r0.w));
	o.xz = r1.xy * -(asfloat(r0.zz));
	r0.y = asint(asfloat(r0.y) * r2.x);
	r0.x = asint(asfloat(r0.x) * r3.x + -(asfloat(r0.y)));
	o.yw = r1.xy * asfloat(r0.xx);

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

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
};

Texture2D _MainTex;
Texture2D _TileSizeLookup;

SamplerState sampler__MainTex;
SamplerState sampler__TileSizeLookup;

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
float4 _RenderTime;
float4 _Gravity;
float4 _TargetResolution;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _MainTex_TexelSize;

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
	o.texcoord = 2 * (-0.5 * cb0[3].xy + i.texcoord);
	o.texcoord1 = i.texcoord;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(_RenderTime.x, _Gravity.x, _TargetResolution.x, _TargetResolution.y);
cb0[3] = _MainTex_TexelSize;


	PS_OUT o;

	int4 r0;
	float4 r1;
	float4 r2;
	float r3;
	float r4;
	float2 r5;
	r0.xy = (i.texcoord1.xy >= float2(0.5, 0.5)) ? -1 : 0;
	r0.xy = r0.xy & int2(1065353216, 1065353216);
	r1.x = _TileSizeLookup.Sample(sampler__TileSizeLookup, asfloat(r0.xy));
	r1.yzw = float3(0, 0, 1);
	r0.zw = asint(r1.xy + -(i.texcoord1.xy));
	r1.xy = r1.zz * cb0[2].zw;
	r0.zw = asint(asfloat(r0.zw) + cb0[3].xy);
	r1.zw = asfloat(r0.zw) + asfloat(r0.zw);
	r1.zw = floor(r1.zw);
	r0.xy = (asfloat(r0.xy) != r1.zw) ? -1 : 0;
	r0.xy = (r0.xy != 0) ? asint(i.texcoord1.xy) : r0.zw;
	r0.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r0.zw = asint(asfloat(r0.xy) + r2.xy);
	r0.xy = asint(-(asfloat(r0.xy)) + r2.xy);
	r1.zw = i.texcoord.xy + float2(0.5, 0.5);
	r1.zw = frac(r1.zw);
	r1.zw = r1.zw + float2(-0.5, -0.5);
	r1.xy = r1.zw * r1.xy;
	r1.xy = r1.xy * float2(6.28318548, 6.28318548);
	r1.z = dot(r1.xy, r1.xy);
	r1.w = sqrt(r1.z);
	r1.z = rsqrt(r1.z);
	r2.xy = r1.zz * r1.xy;
	r1.z = r1.w * cb0[2].y;
	r1.z = sqrt(r1.z);
	r1.z = r1.z * cb0[2].x;
	r3 = sin(r1.z);
	r4 = cos(r1.z);
	r0.w = asint(asfloat(r0.w) * r3.x);
	r5.x = asfloat(r0.z) * r4.x + -(asfloat(r0.w));
	r0.y = asint(asfloat(r0.y) * r4.x);
	r5.y = asfloat(r0.x) * r3.x + asfloat(r0.y);
	o.sv_target.xy = r5.xy;
	o.sv_target.zw = float2(1, 1);
	o.sv_target1.xz = r1.xy * -(r5.yy);
	o.sv_target1.yw = r1.xy * r5.xx;
	r0.xy = asint(frac(i.texcoord.xy));
	r0.x = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = (asfloat(r0.x) < 0.000199999995) ? -1 : 0;
	r0.xy = (r0.xx != 0) ? int2(1060439287, 1060439287) : asint(r2.xy);
	o.sv_target2.xz = asfloat(r0.xy) * r5.yy;
	o.sv_target2.yw = asfloat(r0.xy) * -(r5.xx);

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

Texture2D _MainTex;
Texture2D _TileSizeLookup;

SamplerState sampler__MainTex;
SamplerState sampler__TileSizeLookup;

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
float4 _TargetResolution;
float4 _WindDirection;
float4 _Directionality;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _MainTex_TexelSize;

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
	o.texcoord = 2 * (-0.5 * cb0[3].xy + i.texcoord);
	o.texcoord1 = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, _TargetResolution.x, _TargetResolution.y);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, _WindDirection.x, _WindDirection.y);
cb0[5] = float4(_Directionality.x, 0.0, 0.0, 0.0);


	float4 o;

	int4 r0;
	float4 r1;
	r0.xy = (i.texcoord1.xy >= float2(0.5, 0.5)) ? -1 : 0;
	r0.xy = r0.xy & int2(1065353216, 1065353216);
	r0.x = asint(_TileSizeLookup.Sample(sampler__TileSizeLookup, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.xy = asint(asfloat(r0.zz) * cb0[2].zw);
	r0.zw = asint(i.texcoord.xy + float2(0.5, 0.5));
	r0.zw = asint(frac(asfloat(r0.zw)));
	r0.zw = asint(asfloat(r0.zw) + float2(-0.5, -0.5));
	r0.xy = asint(asfloat(r0.zw) * asfloat(r0.xy));
	r0.xy = asint(asfloat(r0.xy) * float2(6.28318548, 6.28318548));
	r0.z = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r0.xy = asint(asfloat(r0.zz) * asfloat(r0.xy));
	r0.zw = asint(frac(i.texcoord.xy));
	r0.z = asint(dot(asfloat(r0.zw), asfloat(r0.zw)));
	r0.z = asint(sqrt(asfloat(r0.z)));
	r0.z = (asfloat(r0.z) < 0.000199999995) ? -1 : 0;
	r0.xy = (r0.zz != 0) ? asint(cb0[4].zw) : r0.xy;
	r0.x = asint(dot(cb0[4].zw, asfloat(r0.xy)));
	r0.y = (asfloat(r0.x) < 0) ? -1 : 0;
	r0.x = asint(dot(asfloat(r0.xx), asfloat(r0.xx)));
	r0.x = asint(asfloat(r0.x) + -1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r1.yzw = float3(0, 0, 1);
	r0.x = asint(r1.z * asfloat(r0.x) + 1);
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.z = asint(asfloat(r0.x) * cb0[5].x);
	r0.x = (r0.y != 0) ? r0.z : r0.x;
	o.xy = asfloat(r0.xx) * r1.xy;
	o.zw = float2(0, 1);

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
};

Texture2D _MainTex;

SamplerState sampler__MainTex;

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
float4 _Weight;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb1[21];
cb1[0] = glstate_lightmodel_ambient;
cb1[1] = unity_AmbientSky;
cb1[2] = unity_AmbientEquator;
cb1[3] = unity_AmbientGround;
cb1[4] = unity_IndirectSpecColor;
cb1[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb1[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb1[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb1[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb1[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb1[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb1[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb1[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb1[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb1[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb1[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb1[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb1[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb1[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb1[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb1[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	VS_OUT o;

	float4 t0 = i.position.x * cb0[0] + i.position.y * cb0[1] + i.position.z * cb0[2] + cb0[3];
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_Weight.x, 0.0, 0.0, 0.0);


	float4 o;

	float4 r0;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	o = r0 * cb0[4].x;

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

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
};

Texture2D _MainTex;
Texture2D _TileSizeLookup;

SamplerState sampler__MainTex;
SamplerState sampler__TileSizeLookup;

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
float4 _RenderTime;
float4 _Gravity;
float4 _TargetResolution;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _MainTex_TexelSize;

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
	o.texcoord = 2 * (-0.5 * cb0[3].xy + i.texcoord);
	o.texcoord1 = i.texcoord;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(_RenderTime.x, _Gravity.x, _TargetResolution.x, _TargetResolution.y);
cb0[3] = _MainTex_TexelSize;


	PS_OUT o;

	int4 r0;
	float4 r1;
	float4 r2;
	float r3;
	float2 r4;
	r0.xy = (i.texcoord1.xy >= float2(0.5, 0.5)) ? -1 : 0;
	r0.xy = r0.xy & int2(1065353216, 1065353216);
	r1.x = _TileSizeLookup.Sample(sampler__TileSizeLookup, asfloat(r0.xy));
	r1.yzw = float3(0, 0, 1);
	r0.zw = asint(r1.xy + -(i.texcoord1.xy));
	r1.xy = r1.zz * cb0[2].zw;
	r0.zw = asint(asfloat(r0.zw) + cb0[3].xy);
	r1.zw = asfloat(r0.zw) + asfloat(r0.zw);
	r1.zw = floor(r1.zw);
	r0.xy = (asfloat(r0.xy) != r1.zw) ? -1 : 0;
	r0.xy = (r0.xy != 0) ? asint(i.texcoord1.xy) : r0.zw;
	r0.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r0.zw = asint(asfloat(r0.xy) + r2.xy);
	r0.xy = asint(-(asfloat(r0.xy)) + r2.xy);
	r1.zw = i.texcoord.xy + float2(0.5, 0.5);
	r1.zw = frac(r1.zw);
	r1.zw = r1.zw + float2(-0.5, -0.5);
	r1.xy = r1.zw * r1.xy;
	r1.xy = r1.xy * float2(6.28318548, 6.28318548);
	r1.z = dot(r1.xy, r1.xy);
	r1.w = sqrt(r1.z);
	r1.z = rsqrt(r1.z);
	r1.xy = r1.zz * r1.xy;
	r1.z = r1.w * cb0[2].y;
	r1.z = sqrt(r1.z);
	r1.z = r1.z * cb0[2].x;
	r2.x = sin(r1.z);
	r3 = cos(r1.z);
	r0.w = asint(asfloat(r0.w) * r2.x);
	r4.x = asfloat(r0.z) * r3.x + -(asfloat(r0.w));
	r0.y = asint(asfloat(r0.y) * r3.x);
	r4.y = asfloat(r0.x) * r2.x + asfloat(r0.y);
	o.sv_target.xy = r4.xy;
	o.sv_target.zw = float2(1, 1);
	r0.xy = asint(frac(i.texcoord.xy));
	r0.x = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = (asfloat(r0.x) < 0.000199999995) ? -1 : 0;
	r0.xy = (r0.xx != 0) ? int2(1060439287, 1060439287) : asint(r1.xy);
	o.sv_target1.xz = asfloat(r0.xy) * r4.yy;
	o.sv_target1.yw = asfloat(r0.xy) * -(r4.xx);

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
	float2 texcoord1 : TEXCOORD1;
};

Texture2D _MainTex;
Texture2D _TileSizeLookup;

SamplerState sampler__MainTex;
SamplerState sampler__TileSizeLookup;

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
float4 _Gravity;
float4 _TargetResolution;
float4 _Weight;
float4 _WindDirection;
float4 _Directionality;
float4 _WeatherSystemOffset;
float4 _WeatherSystemRadius;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _MainTex_TexelSize;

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
	o.texcoord = 2 * (-0.5 * cb0[3].xy + i.texcoord);
	o.texcoord1 = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[7];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, _Gravity.x, _TargetResolution.x, _TargetResolution.y);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_Weight.x, 0.0, _WindDirection.x, _WindDirection.y);
cb0[5] = float4(_Directionality.x, _WeatherSystemOffset.x, _WeatherSystemOffset.y, _WeatherSystemOffset.z);
cb0[6] = float4(_WeatherSystemRadius.x, _WeatherSystemRadius.y, 0.0, 0.0);


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	r0.xy = asint(frac(i.texcoord.xy));
	r0.x = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = (asfloat(r0.x) < 0.000199999995) ? -1 : 0;
	if (r0.x != 0) {
		o = float4(0, 0, 0, 1);
		return o;
	}
	r0.xy = (i.texcoord1.xy >= float2(0.5, 0.5)) ? -1 : 0;
	r0.xy = r0.xy & int2(1065353216, 1065353216);
	r0.x = asint(_TileSizeLookup.Sample(sampler__TileSizeLookup, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.xy = asint(i.texcoord.xy + float2(0.5, 0.5));
	r0.xy = asint(frac(asfloat(r0.xy)));
	r0.xy = asint(asfloat(r0.xy) + float2(-0.5, -0.5));
	r0.zw = asint(asfloat(r0.zz) * cb0[2].zw);
	r0.xy = asint(asfloat(r0.xy) * asfloat(r0.zw));
	r0.xy = asint(asfloat(r0.xy) * float2(6.28318548, 6.28318548));
	r0.z = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.w = asint(rsqrt(asfloat(r0.z)));
	r0.xy = asint(asfloat(r0.ww) * asfloat(r0.xy));
	r1.xy = asint(asfloat(r0.xy) * cb0[5].yz);
	r1.xy = asint(asfloat(r1.xy) * float2(-2, -2));
	r0.w = asint(asfloat(r1.y) + asfloat(r1.x));
	r1.x = asint(dot(cb0[5].yz, cb0[5].yz));
	r1.x = asint(asfloat(r1.x) + -(cb0[6].y));
	r1.x = asint(asfloat(r1.x) * 4);
	r1.x = asint(asfloat(r0.w) * asfloat(r0.w) + -(asfloat(r1.x)));
	r1.y = (asfloat(r1.x) < 0) ? -1 : 0;
	if (r1.y != 0) {
		o = float4(0, 0, 0, 1);
		return o;
	}
	r1.x = asint(sqrt(asfloat(r1.x)));
	r1.y = asint(-(asfloat(r0.w)) + asfloat(r1.x));
	r0.w = asint(-(asfloat(r0.w)) + -(asfloat(r1.x)));
	r1.x = (0 < asfloat(r1.y)) ? -1 : 0;
	r1.z = (0 < asfloat(r0.w)) ? -1 : 0;
	r1.x = r1.z & r1.x;
	if (r1.x != 0) {
		o = float4(0, 0, 0, 1);
		return o;
	}
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r1.x = asint(dot(cb0[4].zw, asfloat(r0.xy)));
	r1.z = asint(dot(asfloat(r1.xx), asfloat(r1.xx)));
	r1.z = asint(asfloat(r1.z) + -1);
	r1.z = asint(r2.z * asfloat(r1.z) + 1);
	r1.z = asint(sqrt(asfloat(r1.z)));
	r1.x = (asfloat(r1.x) < 0) ? -1 : 0;
	r1.w = asint(asfloat(r1.z) * cb0[5].x);
	r1.x = (r1.x != 0) ? r1.w : r1.z;
	r1.z = asint(cb0[5].w * 0.0000454545443);
	r1.z = asint(log2(asfloat(r1.z)));
	r1.z = asint(asfloat(r1.z) * 0.400000006);
	r1.z = asint(exp2(asfloat(r1.z)));
	r1.z = asint(asfloat(r1.z) * 1.44269502);
	r1.w = asint(exp2(asfloat(r1.z)));
	r1.z = asint(exp2(-(asfloat(r1.z))));
	r2.z = -(asfloat(r1.z)) + asfloat(r1.w);
	r1.z = asint(asfloat(r1.z) + asfloat(r1.w));
	r1.z = asint(1 / asfloat(r1.z));
	r1.z = asint(asfloat(r1.z) * r2.z);
	r1.z = asint(log2(asfloat(r1.z)));
	r1.z = asint(asfloat(r1.z) * -0.75);
	r1.z = asint(exp2(asfloat(r1.z)));
	r1.z = asint(asfloat(r1.z) * 0.0600000024);
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r1.z = asint(asfloat(r1.z) * cb0[2].y);
	r0.z = asint(sqrt(asfloat(r0.z)));
	r1.y = asint(asfloat(r1.y) * 0.5);
	r0.w = asint(asfloat(r0.w) * 0.5);
	r2.zw = asfloat(r0.ww) * asfloat(r0.xy);
	r0.xy = asint(asfloat(r0.xy) * asfloat(r1.yy) + -(r2.zw));
	r0.x = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) / cb0[6].x);
	r0.y = asint(min(-(asfloat(r0.w)), -(asfloat(r1.y))));
	r0.w = asint(asfloat(r0.w) * asfloat(r1.y));
	r0.w = (0 >= asfloat(r0.w)) ? -1 : 0;
	r0.y = asint(asfloat(r0.y) * -0.000000999999997);
	r0.y = (r0.w != 0) ? -2147483648 : r0.y;
	r0.z = asint(asfloat(r0.z) / asfloat(r1.z));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
	r0.y = asint(asfloat(r0.z) * asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * 1.44269502);
	r0.y = asint(exp2(asfloat(r0.y)));
	r0.zw = asint(asfloat(r1.xx) * r2.xy);
	r0.xz = asint(asfloat(r0.xx) * asfloat(r0.zw));
	r0.xy = asint(asfloat(r0.yy) * asfloat(r0.xz));
	o.xy = asfloat(r0.xy) * cb0[4].xx;
	o.zw = float2(0, 1);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
