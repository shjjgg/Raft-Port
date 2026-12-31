Shader "AirPocket_WaterPlane"
{
    Properties
{
		_Smoothness ("Smoothness", Range(0, 1)) = 0.7
		_FoamTexture ("FoamTexture", 2D) = "white" {}
		_WarpTexture ("WarpTexture", 2D) = "white" {}
		_Warp_Distance ("Warp_Distance", Range(0, 2)) = 1
		_Warp_Intensity ("Warp_Intensity", Range(0, 1)) = 0
		_Warp_Tiling ("Warp_Tiling", Range(0, 5)) = 1
		_Normal ("Normal", 2D) = "white" {}
		_NormalTiling ("NormalTiling", Range(0, 1)) = 1
		_NormalStrength ("NormalStrength", Range(0, 1)) = 0
		_Color ("Color", Vector) = (0.263261,0.6072127,0.6415094,0)
		_FresnelColor ("FresnelColor", Vector) = (0.263261,0.6072127,0.6415094,0)
		_FoamColor ("FoamColor", Vector) = (1,1,1,0)
		_Emission ("Emission", Vector) = (0,0,0,0)
		_EmissionAmount ("EmissionAmount", Float) = 0
		_FresnelPower ("FresnelPower", Float) = 2
		_FresnelScale ("FresnelScale", Float) = 1.5
		_FoamDistance ("FoamDistance", Float) = 1
		_FoamTiling ("FoamTiling", Float) = 1
		_FoamHardness ("FoamHardness", Float) = 0
		_FoamStrength ("FoamStrength", Range(0, 1)) = 1
		_ElectricityColor ("ElectricityColor", Vector) = (0,0,0,0)
		_ElectricityTiling ("ElectricityTiling", Float) = 1
		_ElectricityEmissionAmount ("ElectricityEmissionAmount", Float) = 3
		_ElectricityTexture ("ElectricityTexture", 2D) = "white" {}
		_ElectricityAmount ("ElectricityAmount", Range(0, 1)) = 0
		_WorldPosition0_UV1 ("WorldPosition0_UV1", Range(0, 1)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "IsEmissive" = "true" "QUEUE" = "Transparent" "RenderType" = "Opaque" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
			ZWrite Off
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
};

Texture2D _CameraDepthTexture;
Texture2D _ElectricityTexture;
Texture2D _FoamTexture;
Texture2D _Normal;
Texture2D _WarpTexture;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__ElectricityTexture;
SamplerState sampler__FoamTexture;
SamplerState sampler__Normal;
SamplerState sampler__WarpTexture;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _texcoord_ST;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 unity_LODFade;
float4 unity_WorldTransformParams;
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
float4 _LightColor0;
float4 _NormalStrength;
float4 _Warp_Distance;
float4 _WorldPosition0_UV1;
float4 _NormalTiling;
float4 _Warp_Tiling;
float4 _Warp_Intensity;
float4 _Color;
float4 _FresnelColor;
float4 _FresnelScale;
float4 _FresnelPower;
float4 _FoamColor;
float4 _FoamDistance;
float4 _FoamTiling;
float4 _FoamHardness;
float4 _FoamStrength;
float4 _ElectricityColor;
float4 _ElectricityEmissionAmount;
float4 _ElectricityTiling;
float4 _ElectricityAmount;
float4 _Emission;
float4 _EmissionAmount;
float4 _Smoothness;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_ProbePosition;
float4 unity_SpecCube1_HDR;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;

VS_OUT vert(VS_IN i)
{
float4 cb0[17];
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
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = _texcoord_ST;

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[10];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb2[8] = unity_LODFade;
cb2[9] = unity_WorldTransformParams;

float4 cb3[21];
cb3[0] = glstate_lightmodel_ambient;
cb3[1] = unity_AmbientSky;
cb3[2] = unity_AmbientEquator;
cb3[3] = unity_AmbientGround;
cb3[4] = unity_IndirectSpecColor;
cb3[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb3[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb3[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb3[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb3[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb3[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb3[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb3[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float4 t1 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2];
	float4 t2 = t1 + cb2[3];
	float t3 = i.tangent.w * cb2[9].w;
	float4 t4 = t2.x * cb3[17] + t2.y * cb3[18] + t2.z * cb3[19];
	float t5 = 0.5 * (t2.w * cb3[20].w + t4.w);
	float3 t6 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t2.w * cb3[20] + t4;
	o.texcoord = i.texcoord.xy * cb0[16].xy + cb0[16].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t3 * (normalize(t0.xzy).y * normalize(t6).x - normalize(t0.xzy).z * normalize(t6).y), normalize(t6).z, i.position.w * cb2[3].x + t1.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t3 * (normalize(t0.xzy).x * normalize(t6).y - normalize(t0.xzy).y * normalize(t6).z), normalize(t6).x, i.position.w * cb2[3].y + t1.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t3 * (normalize(t0.xzy).z * normalize(t6).z - normalize(t0.xzy).x * normalize(t6).x), normalize(t6).y, i.position.w * cb2[3].z + t1.z);
	o.texcoord4 = float4(0.5 * (t2.w * cb3[20].x + t4.x) + t5, 0.5 * (t2.w * cb3[20].y + t4.y) * cb1[5].x + t5, t2.w * cb3[20].zw + t4.zw);
	o.texcoord7 = 0;
	o.texcoord8 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_NormalStrength.x, _Warp_Distance.x, _WorldPosition0_UV1.x, _NormalTiling.x);
cb0[5] = float4(_Warp_Tiling.x, _Warp_Intensity.x, 0.0, 0.0);
cb0[6] = _Color;
cb0[7] = _FresnelColor;
cb0[8] = float4(_FresnelScale.x, _FresnelPower.x, 0.0, 0.0);
cb0[9] = _FoamColor;
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(_FoamDistance.x, _FoamTiling.x, _FoamHardness.x, _FoamStrength.x);
cb0[12] = _ElectricityColor;
cb0[13] = float4(_ElectricityEmissionAmount.x, _ElectricityTiling.x, _ElectricityAmount.x, 0.0);
cb0[14] = _Emission;
cb0[15] = float4(_EmissionAmount.x, _Smoothness.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = unity_SpecCube0_BoxMax;
cb1[1] = unity_SpecCube0_BoxMin;
cb1[2] = unity_SpecCube0_ProbePosition;
cb1[3] = unity_SpecCube0_HDR;
cb1[4] = unity_SpecCube1_BoxMax;
cb1[5] = unity_SpecCube1_BoxMin;
cb1[6] = unity_SpecCube1_ProbePosition;
cb1[7] = unity_SpecCube1_HDR;

float4 cb2[47];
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
cb2[12] = float4(0.0, 0.0, 0.0, 0.0);
cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
cb2[17] = float4(0.0, 0.0, 0.0, 0.0);
cb2[18] = float4(0.0, 0.0, 0.0, 0.0);
cb2[19] = float4(0.0, 0.0, 0.0, 0.0);
cb2[20] = float4(0.0, 0.0, 0.0, 0.0);
cb2[21] = float4(0.0, 0.0, 0.0, 0.0);
cb2[22] = float4(0.0, 0.0, 0.0, 0.0);
cb2[23] = float4(0.0, 0.0, 0.0, 0.0);
cb2[24] = float4(0.0, 0.0, 0.0, 0.0);
cb2[25] = float4(0.0, 0.0, 0.0, 0.0);
cb2[26] = float4(0.0, 0.0, 0.0, 0.0);
cb2[27] = float4(0.0, 0.0, 0.0, 0.0);
cb2[28] = float4(0.0, 0.0, 0.0, 0.0);
cb2[29] = float4(0.0, 0.0, 0.0, 0.0);
cb2[30] = float4(0.0, 0.0, 0.0, 0.0);
cb2[31] = float4(0.0, 0.0, 0.0, 0.0);
cb2[32] = float4(0.0, 0.0, 0.0, 0.0);
cb2[33] = float4(0.0, 0.0, 0.0, 0.0);
cb2[34] = float4(0.0, 0.0, 0.0, 0.0);
cb2[35] = float4(0.0, 0.0, 0.0, 0.0);
cb2[36] = float4(0.0, 0.0, 0.0, 0.0);
cb2[37] = float4(0.0, 0.0, 0.0, 0.0);
cb2[38] = float4(0.0, 0.0, 0.0, 0.0);
cb2[39] = float4(0.0, 0.0, 0.0, 0.0);
cb2[40] = float4(0.0, 0.0, 0.0, 0.0);
cb2[41] = float4(0.0, 0.0, 0.0, 0.0);
cb2[42] = float4(0.0, 0.0, 0.0, 0.0);
cb2[43] = float4(0.0, 0.0, 0.0, 0.0);
cb2[44] = float4(0.0, 0.0, 0.0, 0.0);
cb2[45] = float4(0.0, 0.0, 0.0, 0.0);
cb2[46] = float4(0.0, 0.0, 0.0, 0.0);

float4 cb3[8];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;
cb3[7] = _ZBufferParams;

float4 cb4[7];
cb4[0] = _WorldSpaceLightPos0;
cb4[1] = _LightPositionRangeLocal;
cb4[2] = _LightProjectionParams;
cb4[3] = unity_4LightPosX0;
cb4[4] = unity_4LightPosY0;
cb4[5] = unity_4LightPosZ0;
cb4[6] = unity_4LightAtten0;


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	int4 r3;
	int4 r4;
	float3 r5;
	float4 r6;
	float3 r7;
	float4 r8;
	float3 r9;
	float3 r10;
	int3 r11;
	float3 r12;
	int3 r13;
	r0.x = i.texcoord1.w;
	r0.y = i.texcoord2.w;
	r0.z = i.texcoord3.w;
	r1.xyz = asint(-(r0.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = r0.www * asfloat(r1.xyz);
	r3 = asint(-(r0.xzxz) + i.texcoord.xyxy);
	r4.x = asint(cb0[4].z * asfloat(r3.x) + i.texcoord1.w);
	r4.y = asint(cb0[4].z * asfloat(r3.y) + i.texcoord3.w);
	r3.xy = asint(asfloat(r4.xy) * cb0[4].ww);
	r1.w = asint(cb0[4].y * cb1[0].y);
	r4.xy = asint(asfloat(r1.ww) * float2(0.400000006, -0.600000024) + asfloat(r3.xy));
	r4.xy = asint(asfloat(r4.xy) * cb0[5].xx);
	r1.w = asint(_WarpTexture.Sample(sampler__WarpTexture, asfloat(r4.xy)).x);
	r4.xy = asint(cb1[0].yy * float2(0.0400000028, 0.00800000038));
	r4.zw = asint(cb1[0].yy * float2(0.0500000007, 0.0200000014) + asfloat(r3.xy));
	r3.xy = asint(asfloat(r3.xy) * float2(2.20000005, 2.20000005) + asfloat(r4.xy));
	r4.xy = asint(asfloat(r1.ww) * cb0[5].yy + asfloat(r4.zw));
	r4.x = asint(_Normal.Sample(sampler__Normal, asfloat(r4.xy)).xyw);
	r4.yz = asint(float2(0, 1));
	r4.x = asint(asfloat(r4.z) * asfloat(r4.x));
	r4.xy = asint(asfloat(r4.xy) * float2(2, 2) + float2(-1, -1));
	r4.zw = asint(asfloat(r4.xy) * cb0[4].xx);
	r2.w = dot(asfloat(r4.zw), asfloat(r4.zw));
	r2.w = min(r2.w, 1);
	r2.w = -(r2.w) + 1;
	r2.w = sqrt(r2.w);
	r3.xy = asint(asfloat(r1.ww) * cb0[5].yy + asfloat(r3.xy));
	r5.x = _Normal.Sample(sampler__Normal, asfloat(r3.xy)).xyw;
	r5.yz = float2(0, 1);
	r5.x = r5.z * r5.x;
	r3.xy = asint(r5.xy * float2(2, 2) + float2(-1, -1));
	r3.xy = asint(asfloat(r3.xy) * cb0[4].xx);
	r1.w = asint(dot(asfloat(r3.xy), asfloat(r3.xy)));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(sqrt(asfloat(r1.w)));
	r4.xy = asint(asfloat(r4.xy) * cb0[4].xx + asfloat(r3.xy));
	r4.z = asint(asfloat(r1.w) * r2.w);
	r1.w = asint(dot(asfloat(r4.xyz), asfloat(r4.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r4.xyz = asint(asfloat(r1.www) * asfloat(r4.xyz));
	r5.x = dot(i.texcoord1.xyz, asfloat(r4.xyz));
	r5.y = dot(i.texcoord2.xyz, asfloat(r4.xyz));
	r5.z = dot(i.texcoord3.xyz, asfloat(r4.xyz));
	r1.w = asint(dot(r5.xyz, r2.xyz));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[8].y);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[8].x);
	r4.xyz = asint(-(cb0[6].xyz) + cb0[7].xyz);
	r4.xyz = asint(asfloat(r1.www) * asfloat(r4.xyz) + cb0[6].xyz);
	r2.w = i.texcoord4.w + 0.00000000000999999996;
	r6.xyz = i.texcoord4.zxy / r2.www;
	r2.w = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, r6.yz).x;
	r2.w = cb1[7].z * r2.w + cb1[7].w;
	r2.w = 1 / r2.w;
	r3.x = asint(cb1[7].z * r6.x + cb1[7].w);
	r3.x = asint(1 / asfloat(r3.x));
	r2.w = r2.w + -(asfloat(r3.x));
	r2.w = r2.w / cb0[11].x;
	r2.w = min(abs(r2.w), 1);
	r3.xy = asint(cb0[4].zz * asfloat(r3.zw) + r0.xz);
	r6.xyz = cb1[0].yyy * float3(0.200000003, 0.300000012, 5);
	r3.xy = asint(asfloat(r3.xy) * cb0[11].yy + r6.xy);
	r3.zw = asint(-(r2.ww) + float2(1, 0.5));
	r3.x = asint(_FoamTexture.Sample(sampler__FoamTexture, asfloat(r3.xy)).xw);
	r3.y = asint((float)1);
	r2.w = dot(float2(2, -0.5), asfloat(r3.xy));
	r3.x = (0.5 < asfloat(r3.z)) ? -1 : 0;
	r3.yz = asint(asfloat(r3.zw) * float2(2, 2) + r2.ww);
	r2.w = asfloat(r3.y) + -1;
	r2.w = saturate((r3.x != 0) ? r2.w : asfloat(r3.z));
	r2.w = saturate(r2.w * cb0[11].z);
	r3.x = asint(r2.w * cb0[11].w);
	r3.yzw = asint(-(asfloat(r4.xyz)) + cb0[9].xyz);
	r3.xyz = asint(asfloat(r3.xxx) * asfloat(r3.yzw) + asfloat(r4.xyz));
	r4.xy = asint(i.texcoord.xy * float2(2, 2) + float2(-1, -1));
	r4.xy = asint(asfloat(r4.xy) * asfloat(r4.xy));
	r3.w = asint(asfloat(r4.y) + asfloat(r4.x));
	r4.x = asint(cb0[13].z * 0.5);
	r3.w = asint(asfloat(r3.w) * asfloat(r3.w) + asfloat(r4.x));
	r3.w = asint(asfloat(r3.w) * cb0[13].z);
	r3.w = asint(asfloat(r3.w) * 5);
	r3.w = asint(asfloat(r3.w) * asfloat(r3.w));
	r3.w = asint(saturate(asfloat(r3.w) * asfloat(r3.w)));
	r1.w = asint(saturate(r2.w * cb0[11].w + asfloat(r1.w)));
	r4.xyz = asint(cb0[12].xyz * cb0[13].xxx);
	r4.w = asint(ceil(r6.z));
	r4.w = asint(asfloat(r4.w) * 0.300000012);
	r6.xy = r0.xz * cb0[13].yy + asfloat(r4.ww);
	r4.w = asint(_ElectricityTexture.Sample(sampler__ElectricityTexture, r6.xy).x);
	r2.w = r2.w * cb0[11].w + asfloat(r4.w);
	r4.xyz = asint(r2.www * asfloat(r4.xyz));
	r6.xyz = cb0[14].xyz * cb0[15].xxx;
	r6.xyz = asfloat(r1.www) * r6.xyz;
	r4.xyz = asint(asfloat(r4.xyz) * asfloat(r3.www) + r6.xyz);
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r6.xyz = i.texcoord2.www * cb4[2].xyz;
		r6.xyz = cb4[1].xyz * i.texcoord1.www + r6.xyz;
		r6.xyz = cb4[3].xyz * i.texcoord3.www + r6.xyz;
		r6.xyz = r6.xyz + cb4[4].xyz;
		r6.xyz = (r1.www != 0) ? r6.xyz : r0.xyz;
		r6.xyz = r6.xyz + -(cb4[6].xyz);
		r6.yzw = r6.xyz * cb4[5].xyz;
		r1.w = asint(r6.y * 0.25 + 0.75);
		r2.w = cb4[0].z * 0.5 + 0.75;
		r6.x = max(asfloat(r1.w), r2.w);
		r6.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r6.xzw);
		r6.yzw = float3(0, 0, 1);
	} else {
		r6 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r6, cb2[46])));
	r2.w = dot(r5.xyz, r5.xyz);
	r2.w = rsqrt(r2.w);
	r5 = r2.www * r5.xyz;
	r2.w = -(cb0[15].y) + 1;
	r3.w = asint(dot(-(r2.xyz), r5.xyz));
	r3.w = asint(asfloat(r3.w) + asfloat(r3.w));
	r6.xyz = r5.xyz * -(asfloat(r3.www)) + -(r2.xyz);
	r7 = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r6.xyz, r6.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r8.xyz = asfloat(r1.www) * r6.xyz;
		r9 = -(r0.xyz) + cb3[0].xyz;
		r9 = r9.xyz / r8.xyz;
		r10 = -(r0.xyz) + cb3[1].xyz;
		r10 = r10.xyz / r8.xyz;
		r11 = (float3(0, 0, 0) < r8.xyz) ? -1 : 0;
		r9 = (r11.xyz != 0) ? r9.xyz : r10.xyz;
		r1.w = asint(min(r9.y, r9.x));
		r1.w = asint(min(r9.z, asfloat(r1.w)));
		r9 = r0.xyz + -(cb3[2].xyz);
		r8.xyz = r8.xyz * asfloat(r1.www) + r9.xyz;
	} else {
		r8.xyz = r6.xyz;
	}
	r1.w = asint(-(r2.w) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * r2.w);
	r1.w = asint(asfloat(r1.w) * 6);
	r8.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r8.xyz, asfloat(r1.w));
	r8.yzw = float3(0, 0, 1);
	r3.w = asint(r8.w + -1);
	r3.w = asint(cb3[3].w * asfloat(r3.w) + 1);
	r3.w = asint(log2(asfloat(r3.w)));
	r3.w = asint(asfloat(r3.w) * cb3[3].y);
	r3.w = asint(exp2(asfloat(r3.w)));
	r3.w = asint(asfloat(r3.w) * cb3[3].x);
	r9 = r8.xyz * asfloat(r3.www);
	r4.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r4.w != 0) {
		r4.w = (0 < cb3[6].w) ? -1 : 0;
		if (r4.w != 0) {
			r4.w = asint(dot(r6.xyz, r6.xyz));
			r4.w = asint(rsqrt(asfloat(r4.w)));
			r10 = asfloat(r4.www) * r6.xyz;
			r11 = asint(-(r0.xyz) + cb3[4].xyz);
			r11 = asint(asfloat(r11.xyz) / r10.xyz);
			r12 = -(r0.xyz) + cb3[5].xyz;
			r12 = r12.xyz / r10.xyz;
			r13 = (float3(0, 0, 0) < r10.xyz) ? -1 : 0;
			r11 = (r13.xyz != 0) ? r11.xyz : asint(r12.xyz);
			r4.w = asint(min(asfloat(r11.y), asfloat(r11.x)));
			r4.w = asint(min(asfloat(r11.z), asfloat(r4.w)));
			r0.xyz = r0.xyz + -(cb3[6].xyz);
			r6.xyz = r10.xyz * asfloat(r4.www) + r0.xyz;
		}
		r6.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r6.xyz, asfloat(r1.w));
		r6.yzw = float3(0, 0, 1);
		r0.x = r6.w + -1;
		r0.x = cb3[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb3[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb3[7].x;
		r0.xyz = r6.xyz * r0.xxx;
		r6.xyz = asfloat(r3.www) * r8.xyz + -(r0.xyz);
		r9 = cb3[1].www * r6.xyz + r0.xyz;
	}
	r0.xyz = asfloat(r3.xyz) * float3(0.959999979, 0.959999979, 0.959999979);
	r1.xyz = asint(asfloat(r1.xyz) * r0.www + cb2[0].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r0.w = dot(r5.xyz, r2.xyz);
	r1.w = asint(saturate(dot(r5.xyz, cb2[0].xyz)));
	r2.x = saturate(dot(r5.xyz, asfloat(r1.xyz)));
	r1.x = asint(saturate(dot(cb2[0].xyz, asfloat(r1.xyz))));
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(dot(asfloat(r1.yy), r2.ww));
	r1.y = asint(asfloat(r1.y) + -0.5);
	r1.z = asint(-(asfloat(r1.w)) + 1);
	r2.y = asfloat(r1.z) * asfloat(r1.z);
	r2.y = r2.y * r2.y;
	r1.z = asint(asfloat(r1.z) * r2.y);
	r1.z = asint(asfloat(r1.y) * asfloat(r1.z) + 1);
	r2.y = -(abs(r0.w)) + 1;
	r2.z = r2.y * r2.y;
	r2.z = r2.z * r2.z;
	r2.y = r2.y * r2.z;
	r1.y = asint(asfloat(r1.y) * r2.y + 1);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r1.y = asint(asfloat(r1.w) * asfloat(r1.y));
	r1.z = asint(r2.w * r2.w);
	r1.z = asint(max(asfloat(r1.z), 0.00200000009));
	r2.z = -(asfloat(r1.z)) + 1;
	r2.w = abs(r0.w) * r2.z + asfloat(r1.z);
	r2.z = asfloat(r1.w) * r2.z + asfloat(r1.z);
	r0.w = abs(r0.w) * r2.z;
	r0.w = asfloat(r1.w) * r2.w + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r2.z = asfloat(r1.z) * asfloat(r1.z);
	r2.w = r2.x * r2.z + -(r2.x);
	r2.x = r2.w * r2.x + 1;
	r2.z = r2.z * 0.318309873;
	r2.x = r2.x * r2.x + 0.000000100000001;
	r2.x = r2.z / r2.x;
	r0.w = r0.w * r2.x;
	r0.w = r0.w * 3.14159274;
	r0.w = asfloat(r1.w) * r0.w;
	r0.w = max(r0.w, 0);
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z) + 1);
	r1.z = asint(1 / asfloat(r1.z));
	r1.w = asint(saturate(cb0[15].y + 0.0400000215));
	r2.xzw = asfloat(r1.yyy) * r7.xyz;
	r3.xyz = asint(r7.xyz * r0.www);
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r0.w = r0.w * 0.959999979 + 0.0399999991;
	r3.xyz = asint(r0.www * asfloat(r3.xyz));
	r0.xyz = r0.xyz * r2.xzw + asfloat(r3.xyz);
	r1.xyz = asint(r9.xyz * asfloat(r1.zzz));
	r0.w = asfloat(r1.w) + -0.0399999991;
	r0.w = r2.y * r0.w + 0.0399999991;
	r0.xyz = asfloat(r1.xyz) * r0.www + r0.xyz;
	o.xyz = asfloat(r4.xyz) + r0.xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ForwardAdd" }
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float4 texcoord5 : TEXCOORD5;
	float3 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

Texture2D _CameraDepthTexture;
Texture2D _FoamTexture;
Texture2D _LightTexture0;
Texture2D _Normal;
Texture2D _WarpTexture;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__FoamTexture;
SamplerState sampler__LightTexture0;
SamplerState sampler__Normal;
SamplerState sampler__WarpTexture;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _texcoord_ST;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 unity_LODFade;
float4 unity_WorldTransformParams;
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
float4 _LightColor0;
float4 _NormalStrength;
float4 _Warp_Distance;
float4 _WorldPosition0_UV1;
float4 _NormalTiling;
float4 _Warp_Tiling;
float4 _Warp_Intensity;
float4 _Color;
float4 _FresnelColor;
float4 _FresnelScale;
float4 _FresnelPower;
float4 _FoamColor;
float4 _FoamDistance;
float4 _FoamTiling;
float4 _FoamHardness;
float4 _FoamStrength;
float4 _Smoothness;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 _ScreenParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[21];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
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
cb0[20] = _texcoord_ST;

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[10];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb2[8] = unity_LODFade;
cb2[9] = unity_WorldTransformParams;

float4 cb3[21];
cb3[0] = glstate_lightmodel_ambient;
cb3[1] = unity_AmbientSky;
cb3[2] = unity_AmbientEquator;
cb3[3] = unity_AmbientGround;
cb3[4] = unity_IndirectSpecColor;
cb3[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb3[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb3[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb3[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb3[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb3[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb3[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb3[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float4 t1 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2];
	float4 t2 = t1 + cb2[3];
	float4 t3 = i.position.w * cb2[3] + t1;
	float t4 = i.tangent.w * cb2[9].w;
	float4 t5 = t2.x * cb3[17] + t2.y * cb3[18] + t2.z * cb3[19];
	float t6 = 0.5 * (t2.w * cb3[20].w + t5.w);
	float3 t7 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t2.w * cb3[20] + t5;
	o.texcoord = i.texcoord.xy * cb0[20].xy + cb0[20].zw;
	o.texcoord1 = float3(normalize(t0.xzy).x, t4 * (normalize(t0.xzy).y * normalize(t7).x - normalize(t0.xzy).z * normalize(t7).y), normalize(t7).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t4 * (normalize(t0.xzy).x * normalize(t7).y - normalize(t0.xzy).y * normalize(t7).z), normalize(t7).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t4 * (normalize(t0.xzy).z * normalize(t7).z - normalize(t0.xzy).x * normalize(t7).x), normalize(t7).y);
	o.texcoord4 = i.position.w * cb2[3].xyz + t1.xyz;
	o.texcoord5 = float4(0.5 * (t2.w * cb3[20].x + t5.x) + t6, 0.5 * (t2.w * cb3[20].y + t5.y) * cb1[5].x + t6, t2.w * cb3[20].zw + t5.zw);
	o.texcoord6 = t3.x * cb0[2].xyz + t3.y * cb0[3].xyz + t3.z * cb0[4].xyz + t3.w * cb0[5].xyz;
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[20];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(_NormalStrength.x, _Warp_Distance.x, _WorldPosition0_UV1.x, _NormalTiling.x);
cb0[9] = float4(_Warp_Tiling.x, _Warp_Intensity.x, 0.0, 0.0);
cb0[10] = _Color;
cb0[11] = _FresnelColor;
cb0[12] = float4(_FresnelScale.x, _FresnelPower.x, 0.0, 0.0);
cb0[13] = _FoamColor;
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(_FoamDistance.x, _FoamTiling.x, _FoamHardness.x, _FoamStrength.x);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, _Smoothness.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;
cb1[5] = unity_4LightPosZ0;
cb1[6] = unity_4LightAtten0;
cb1[7] = unity_LightColor[0];

float4 cb2[47];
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
cb2[12] = float4(0.0, 0.0, 0.0, 0.0);
cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
cb2[17] = float4(0.0, 0.0, 0.0, 0.0);
cb2[18] = float4(0.0, 0.0, 0.0, 0.0);
cb2[19] = float4(0.0, 0.0, 0.0, 0.0);
cb2[20] = float4(0.0, 0.0, 0.0, 0.0);
cb2[21] = float4(0.0, 0.0, 0.0, 0.0);
cb2[22] = float4(0.0, 0.0, 0.0, 0.0);
cb2[23] = float4(0.0, 0.0, 0.0, 0.0);
cb2[24] = float4(0.0, 0.0, 0.0, 0.0);
cb2[25] = float4(0.0, 0.0, 0.0, 0.0);
cb2[26] = float4(0.0, 0.0, 0.0, 0.0);
cb2[27] = float4(0.0, 0.0, 0.0, 0.0);
cb2[28] = float4(0.0, 0.0, 0.0, 0.0);
cb2[29] = float4(0.0, 0.0, 0.0, 0.0);
cb2[30] = float4(0.0, 0.0, 0.0, 0.0);
cb2[31] = float4(0.0, 0.0, 0.0, 0.0);
cb2[32] = float4(0.0, 0.0, 0.0, 0.0);
cb2[33] = float4(0.0, 0.0, 0.0, 0.0);
cb2[34] = float4(0.0, 0.0, 0.0, 0.0);
cb2[35] = float4(0.0, 0.0, 0.0, 0.0);
cb2[36] = float4(0.0, 0.0, 0.0, 0.0);
cb2[37] = float4(0.0, 0.0, 0.0, 0.0);
cb2[38] = float4(0.0, 0.0, 0.0, 0.0);
cb2[39] = float4(0.0, 0.0, 0.0, 0.0);
cb2[40] = float4(0.0, 0.0, 0.0, 0.0);
cb2[41] = float4(0.0, 0.0, 0.0, 0.0);
cb2[42] = float4(0.0, 0.0, 0.0, 0.0);
cb2[43] = float4(0.0, 0.0, 0.0, 0.0);
cb2[44] = float4(0.0, 0.0, 0.0, 0.0);
cb2[45] = float4(0.0, 0.0, 0.0, 0.0);
cb2[46] = float4(0.0, 0.0, 0.0, 0.0);

float4 cb3[7];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	float3 r5;
	float4 r6;
	r0.xyz = -(i.texcoord4.xyz) + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xyz = asint(-(i.texcoord4.xyz) + cb1[4].xyz);
	r1.w = asint(dot(asfloat(r2.xyz), asfloat(r2.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asint(asfloat(r1.www) * asfloat(r2.xyz));
	r3 = i.texcoord.xyxy + -(i.texcoord4.xzxz);
	r3 = cb0[8].z * r3 + i.texcoord4.xzxz;
	r3.xy = r3.xy * cb0[8].ww;
	r1.w = asint(cb0[8].y * cb1[0].y);
	r4.xy = asfloat(r1.ww) * float2(0.400000006, -0.600000024) + r3.xy;
	r4.xy = r4.xy * cb0[9].xx;
	r1.w = asint(_WarpTexture.Sample(sampler__WarpTexture, r4.xy).x);
	r4.xy = cb1[0].yy * float2(0.0400000028, 0.00800000038);
	r4.zw = cb1[0].yy * float2(0.0500000007, 0.0200000014) + r3.xy;
	r3.xy = r3.xy * float2(2.20000005, 2.20000005) + r4.xy;
	r4.xy = asfloat(r1.ww) * cb0[9].yy + r4.zw;
	r4.x = _Normal.Sample(sampler__Normal, r4.xy).xyw;
	r4.yz = float2(0, 1);
	r4.x = r4.z * r4.x;
	r4.xy = r4.xy * float2(2, 2) + float2(-1, -1);
	r4.zw = r4.xy * cb0[8].xx;
	r2.w = asint(dot(r4.zw, r4.zw));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r2.w = asint(sqrt(asfloat(r2.w)));
	r3.xy = asfloat(r1.ww) * cb0[9].yy + r3.xy;
	r5.x = _Normal.Sample(sampler__Normal, r3.xy).xyw;
	r5.yz = float2(0, 1);
	r5.x = r5.z * r5.x;
	r3.xy = r5.xy * float2(2, 2) + float2(-1, -1);
	r3.xy = r3.xy * cb0[8].xx;
	r1.w = asint(dot(r3.xy, r3.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(sqrt(asfloat(r1.w)));
	r4.xy = r4.xy * cb0[8].xx + r3.xy;
	r4.z = asfloat(r1.w) * asfloat(r2.w);
	r1.w = asint(dot(r4.xyz, r4.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r4.xyz = asfloat(r1.www) * r4.xyz;
	r5.x = dot(i.texcoord1.xyz, r4.xyz);
	r5.y = dot(i.texcoord2.xyz, r4.xyz);
	r5.z = dot(i.texcoord3.xyz, r4.xyz);
	r1.w = asint(dot(r5.xyz, asfloat(r2.xyz)));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[12].y);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[12].x);
	r4.xyz = -(cb0[10].xyz) + cb0[11].xyz;
	r4.xyz = asfloat(r1.www) * r4.xyz + cb0[10].xyz;
	r1.w = asint(i.texcoord5.w + 0.00000000000999999996);
	r6.xyz = i.texcoord5.zxy / asfloat(r1.www);
	r1.w = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, r6.yz).x);
	r1.w = asint(cb1[7].z * asfloat(r1.w) + cb1[7].w);
	r1.w = asint(1 / asfloat(r1.w));
	r2.w = asint(cb1[7].z * r6.x + cb1[7].w);
	r2.w = asint(1 / asfloat(r2.w));
	r1.w = asint(asfloat(r1.w) + -(asfloat(r2.w)));
	r1.w = asint(asfloat(r1.w) / cb0[15].x);
	r1.w = asint(min(abs(asfloat(r1.w)), 1));
	r3.xy = r3.zw * cb0[15].yy;
	r3.xy = cb1[0].yy * float2(0.200000003, 0.300000012) + r3.xy;
	r3.zw = -(asfloat(r1.ww)) + float2(1, 0.5);
	r3.x = _FoamTexture.Sample(sampler__FoamTexture, r3.xy).xw;
	r3.y = (float)1;
	r1.w = asint(dot(float2(2, -0.5), r3.xy));
	r2.w = (0.5 < r3.z) ? -1 : 0;
	r3.xy = r3.zw * float2(2, 2) + asfloat(r1.ww);
	r1.w = asint(r3.x + -1);
	r1.w = asint(saturate((r2.w != 0) ? asfloat(r1.w) : r3.y));
	r1.w = asint(saturate(asfloat(r1.w) * cb0[15].z));
	r1.w = asint(asfloat(r1.w) * cb0[15].w);
	r3.xyz = -(r4.xyz) + cb0[13].xyz;
	r3.xyz = asfloat(r1.www) * r3.xyz + r4.xyz;
	r4.xyz = i.texcoord4.yyy * cb0[3].xyz;
	r4.xyz = cb0[2].xyz * i.texcoord4.xxx + r4.xyz;
	r4.xyz = cb0[4].xyz * i.texcoord4.zzz + r4.xyz;
	r4.xyz = r4.xyz + cb0[5].xyz;
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r6.xyz = i.texcoord4.yyy * cb3[2].xyz;
		r6.xyz = cb3[1].xyz * i.texcoord4.xxx + r6.xyz;
		r6.xyz = cb3[3].xyz * i.texcoord4.zzz + r6.xyz;
		r6.xyz = r6.xyz + cb3[4].xyz;
		r6.xyz = (r1.www != 0) ? r6.xyz : i.texcoord4.xyz;
		r6.xyz = r6.xyz + -(cb3[6].xyz);
		r6.yzw = r6.xyz * cb3[5].xyz;
		r1.w = asint(r6.y * 0.25 + 0.75);
		r2.w = asint(cb3[0].z * 0.5 + 0.75);
		r6.x = max(asfloat(r1.w), asfloat(r2.w));
		r6.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r6.xzw);
		r6.yzw = float3(0, 0, 1);
	} else {
		r6 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r6, cb2[46])));
	r2.w = asint(dot(r4.xyz, r4.xyz));
	r2.w = asint(_LightTexture0.Sample(sampler__LightTexture0, asfloat(r2.ww)).x);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w));
	r2.w = asint(dot(r5.xyz, r5.xyz));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r4.xyz = asfloat(r2.www) * r5.xyz;
	r5 = asfloat(r1.www) * cb0[6].xyz;
	r3.xyz = r3.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r1.w = asint(-(cb0[19].y) + 1);
	r0.xyz = r0.xyz * r0.www + asfloat(r2.xyz);
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r4.xyz, asfloat(r2.xyz));
	r2.x = asint(saturate(dot(r4.xyz, asfloat(r1.xyz))));
	r2.y = asint(saturate(dot(r4.xyz, r0.xyz)));
	r0.x = saturate(dot(asfloat(r1.xyz), r0.xyz));
	r0.y = r0.x * r0.x;
	r0.y = dot(r0.yy, asfloat(r1.ww));
	r0.y = r0.y + -0.5;
	r0.z = -(asfloat(r2.x)) + 1;
	r1.x = asint(r0.z * r0.z);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.z = r0.z * asfloat(r1.x);
	r0.z = r0.y * r0.z + 1;
	r1.x = asint(-(abs(r0.w)) + 1);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.y));
	r0.y = r0.y * asfloat(r1.x) + 1;
	r0.y = r0.y * r0.z;
	r0.z = asfloat(r1.w) * asfloat(r1.w);
	r0.z = max(r0.z, 0.00200000009);
	r1.x = asint(-(r0.z) + 1);
	r1.y = asint(abs(r0.w) * asfloat(r1.x) + r0.z);
	r1.x = asint(asfloat(r2.x) * asfloat(r1.x) + r0.z);
	r0.w = abs(r0.w) * asfloat(r1.x);
	r0.w = asfloat(r2.x) * asfloat(r1.y) + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r0.z = r0.z * r0.z;
	r1.x = asint(asfloat(r2.y) * r0.z + -(asfloat(r2.y)));
	r1.x = asint(asfloat(r1.x) * asfloat(r2.y) + 1);
	r0.z = r0.z * 0.318309873;
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x) + 0.000000100000001);
	r0.z = r0.z / asfloat(r1.x);
	r0.z = r0.z * r0.w;
	r0.z = r0.z * 3.14159274;
	r0.yz = asfloat(r2.xx) * r0.yz;
	r0.z = max(r0.z, 0);
	r1.xyz = asint(r0.yyy * r5.xyz);
	r0.yzw = r5.xyz * r0.zzz;
	r0.x = -(r0.x) + 1;
	r1.w = asint(r0.x * r0.x);
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = r0.x * asfloat(r1.w);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	o.xyz = r3.xyz * asfloat(r1.xyz) + r0.xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float3 position : POSITION;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 color : COLOR;
	float4 sv_position : SV_Position;
};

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
	o.color = saturate(i.color);
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return i.color;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ShadowCaster" }
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord5 : TEXCOORD5;
};

float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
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
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
#if defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)
float4 unity_ShadowSplitSpheres[4];
#endif
float4 unity_ShadowSplitSqRadii;
float4 unity_LightShadowBias;
float4 _LightSplitsNear;
float4 _LightSplitsFar;
float4x4 unity_WorldToShadow[4];

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;

float4 cb1[1];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);

float4 cb2[6];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
cb2[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);

float4 cb3[10];
cb3[0] = _WorldSpaceLightPos0;
cb3[1] = _LightPositionRangeLocal;
cb3[2] = _LightProjectionParams;
cb3[3] = unity_4LightPosX0;
cb3[4] = unity_4LightPosY0;
cb3[5] = unity_4LightPosZ0;
cb3[6] = unity_4LightAtten0;
cb3[7] = unity_LightColor[0];
cb3[8] = unity_LightColor[1];
cb3[9] = unity_LightColor[2];

float4 cb4[21];
cb4[0] = unity_ShadowSplitSpheres[0];
cb4[1] = unity_ShadowSplitSpheres[1];
cb4[2] = unity_ShadowSplitSpheres[2];
cb4[3] = unity_ShadowSplitSpheres[3];
cb4[4] = unity_ShadowSplitSqRadii;
cb4[5] = unity_LightShadowBias;
cb4[6] = _LightSplitsNear;
cb4[7] = _LightSplitsFar;
cb4[8] = float4(unity_WorldToShadow[0][0][0], unity_WorldToShadow[0][1][0], unity_WorldToShadow[0][2][0], unity_WorldToShadow[0][3][0]);
cb4[9] = float4(unity_WorldToShadow[0][0][1], unity_WorldToShadow[0][1][1], unity_WorldToShadow[0][2][1], unity_WorldToShadow[0][3][1]);
cb4[10] = float4(unity_WorldToShadow[0][0][2], unity_WorldToShadow[0][1][2], unity_WorldToShadow[0][2][2], unity_WorldToShadow[0][3][2]);
cb4[11] = float4(unity_WorldToShadow[0][0][3], unity_WorldToShadow[0][1][3], unity_WorldToShadow[0][2][3], unity_WorldToShadow[0][3][3]);
cb4[12] = float4(unity_WorldToShadow[1][0][0], unity_WorldToShadow[1][1][0], unity_WorldToShadow[1][2][0], unity_WorldToShadow[1][3][0]);
cb4[13] = float4(unity_WorldToShadow[1][0][1], unity_WorldToShadow[1][1][1], unity_WorldToShadow[1][2][1], unity_WorldToShadow[1][3][1]);
cb4[14] = float4(unity_WorldToShadow[1][0][2], unity_WorldToShadow[1][1][2], unity_WorldToShadow[1][2][2], unity_WorldToShadow[1][3][2]);
cb4[15] = float4(unity_WorldToShadow[1][0][3], unity_WorldToShadow[1][1][3], unity_WorldToShadow[1][2][3], unity_WorldToShadow[1][3][3]);
cb4[16] = float4(unity_WorldToShadow[2][0][0], unity_WorldToShadow[2][1][0], unity_WorldToShadow[2][2][0], unity_WorldToShadow[2][3][0]);
cb4[17] = float4(unity_WorldToShadow[2][0][1], unity_WorldToShadow[2][1][1], unity_WorldToShadow[2][2][1], unity_WorldToShadow[2][3][1]);
cb4[18] = float4(unity_WorldToShadow[2][0][2], unity_WorldToShadow[2][1][2], unity_WorldToShadow[2][2][2], unity_WorldToShadow[2][3][2]);
cb4[19] = float4(unity_WorldToShadow[2][0][3], unity_WorldToShadow[2][1][3], unity_WorldToShadow[2][2][3], unity_WorldToShadow[2][3][3]);
cb4[20] = float4(unity_WorldToShadow[3][0][0], unity_WorldToShadow[3][1][0], unity_WorldToShadow[3][2][0], unity_WorldToShadow[3][3][0]);


	VS_OUT o;

	float4 t0 = i.position.x * cb3[0] + i.position.y * cb3[1] + i.position.z * cb3[2] + i.position.w * cb3[3];
	float3 t1 = cb1[0].xyz - t0.xyz * cb1[0].w;
	float3 t2 = i.tangent.x * cb3[0].xyz + i.tangent.y * cb3[1].xyz + i.tangent.z * cb3[2].xyz;
	float t3 = dot(i.normal, cb3[6].xyz);
	float t4 = dot(i.normal, cb3[4].xyz);
	float t5 = dot(i.normal, cb3[5].xyz);
	float t6 = dot(normalize(float3(t4, t5, t3)), normalize(t1));
	float t7 = sqrt(1 - t6 * t6) * cb2[5].z;
	float3 t8 = cb2[5].z != 0 ? t0.xyz - t7 * normalize(float3(t4, t5, t3)) : t0.xyz;
	float4 t9 = t8.x * cb4[17] + t8.y * cb4[18] + t8.z * cb4[19];
	float4 t10 = t0.w * cb4[20];
	float t11 = i.tangent.w * cb3[9].w;
	float2 t12 = t9.zw + t10.zw;
	float t13 = t12.x + max(min(cb2[5].x / t12.y, 0), -1);
	float t14 = 0.5 * t12.y;
	float t15 = lerp(t13, min(t12.y, t13), cb2[5].y);
	float3 t16 = i.position.x * cb3[0].xyz + i.position.y * cb3[1].xyz + i.position.z * cb3[2].xyz;
	o.sv_position = float4(t9.xy + t10.xy, t15, t12.y);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = float4(0.5 * (t9.x + t10.x) + t14, 0.5 * (t9.y + t10.y) * cb0[5].x + t14, t15, t12.y);
	o.texcoord3 = float4(normalize(t2.xzy).x, t11 * (normalize(float3(t3, t4, t5)).z * normalize(t2.xzy).y - normalize(float3(t3, t4, t5)).x * normalize(t2.xzy).z), normalize(float3(t3, t4, t5)).y, i.position.w * cb3[3].x + t16.x);
	o.texcoord4 = float4(normalize(t2.xzy).z, t11 * (normalize(float3(t3, t4, t5)).x * normalize(t2.xzy).x - normalize(float3(t3, t4, t5)).y * normalize(t2.xzy).y), normalize(float3(t3, t4, t5)).z, i.position.w * cb3[3].y + t16.y);
	o.texcoord5 = float4(normalize(t2.xzy).y, t11 * (normalize(float3(t3, t4, t5)).y * normalize(t2.xzy).z - normalize(float3(t3, t4, t5)).z * normalize(t2.xzy).x), normalize(float3(t3, t4, t5)).x, i.position.w * cb3[3].z + t16.z);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return 0;

}
            ENDCG
        }
    }
    Fallback Off
}
