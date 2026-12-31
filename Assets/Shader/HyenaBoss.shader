Shader "HyenaBoss"
{
    Properties
{
		_Diffuse ("Diffuse", 2D) = "white" {}
		_Color ("Color", Vector) = (1,1,1,0)
		_MetallicRSmoothnesA ("Metallic(R) Smoothnes(A)", 2D) = "black" {}
		_Smoothness_Multiplyer ("Smoothness_Multiplyer", Range(0, 1)) = 1
		_Normal ("Normal", 2D) = "bump" {}
		_Emission ("Emission", 2D) = "black" {}
		_EmissionIntensity ("EmissionIntensity", Float) = 1
		_Diffuse_Damaged ("Diffuse_Damaged", 2D) = "white" {}
		_MetallicRSmoothnesA_Damaged ("Metallic(R) Smoothnes(A)_Damaged", 2D) = "black" {}
		_Normal_Damaged ("Normal_Damaged", 2D) = "bump" {}
		_Emission_Damaged ("Emission_Damaged", 2D) = "black" {}
		_Dither ("Dither", Float) = 1
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Dissolve ("Dissolve", Range(0, 1)) = 1
		_Damaged_HP ("Damaged_HP", Range(0, 1)) = 5
		_Invulnarable_Color ("Invulnarable_Color", Vector) = (0.945098,1,0.5490196,0)
		_Invulnarable_Color2 ("Invulnarable_Color2", Vector) = (0.945098,1,0.5490196,0)
		_Invulnarable_Intensity ("Invulnarable_Intensity", Float) = 0
		_Invulnarable_Speed ("Invulnarable_Speed", Float) = 1
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IsEmissive" = "true" "QUEUE" = "Geometry+0" "RenderType" = "TransparentCutout" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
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
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
};

Texture2D _Diffuse;
Texture2D _Diffuse_Damaged;
Texture2D _Emission;
Texture2D _Emission_Damaged;
Texture2D _MetallicRSmoothnesA;
Texture2D _MetallicRSmoothnesA_Damaged;
Texture2D _Normal;
Texture2D _Normal_Damaged;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__Diffuse_Damaged;
SamplerState sampler__Emission;
SamplerState sampler__Emission_Damaged;
SamplerState sampler__MetallicRSmoothnesA;
SamplerState sampler__MetallicRSmoothnesA_Damaged;
SamplerState sampler__Normal;
SamplerState sampler__Normal_Damaged;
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
float4 _Normal_ST;
float4 _Normal_Damaged_ST;
float4 _MetallicRSmoothnesA_ST;
float4 _Diffuse_ST;
float4 _Diffuse_Damaged_ST;
float4 _Color;
float4 _Emission_ST;
float4 _Emission_Damaged_ST;
float4 _EmissionIntensity;
float4 _Invulnarable_Color;
float4 _Invulnarable_Color2;
float4 _Invulnarable_Speed;
float4 _Invulnarable_Intensity;
float4 _MetallicRSmoothnesA_Damaged_ST;
float4 _Smoothness_Multiplyer;
float4 _Dither;
float4 _Dissolve;
float4 _Cutoff;
float4 unity_ProbeVolumeParams;
float4x4 unity_ProbeVolumeWorldToObject;
float4 unity_ProbeVolumeSizeInv;
float4 unity_ProbeVolumeMin;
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

static const float4 icb[16] =
{
	float4(1, 0, 0, 0),
	float4(9, 0, 0, 0),
	float4(3, 0, 0, 0),
	float4(11, 0, 0, 0),
	float4(13, 0, 0, 0),
	float4(5, 0, 0, 0),
	float4(15, 0, 0, 0),
	float4(7, 0, 0, 0),
	float4(4, 0, 0, 0),
	float4(12, 0, 0, 0),
	float4(2, 0, 0, 0),
	float4(10, 0, 0, 0),
	float4(16, 0, 0, 0),
	float4(8, 0, 0, 0),
	float4(14, 0, 0, 0),
	float4(6, 0, 0, 0),
};

VS_OUT vert(VS_IN i)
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
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = _texcoord_ST;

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
	o.texcoord = i.texcoord.xy * cb0[18].xy + cb0[18].zw;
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
float4 cb0[18];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _Normal_ST;
cb0[5] = _Normal_Damaged_ST;
cb0[6] = _MetallicRSmoothnesA_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = _Diffuse_Damaged_ST;
cb0[9] = _Color;
cb0[10] = _Emission_ST;
cb0[11] = _Emission_Damaged_ST;
cb0[12] = float4(_EmissionIntensity.x, 0.0, 0.0, 0.0);
cb0[13] = _Invulnarable_Color;
cb0[14] = _Invulnarable_Color2;
cb0[15] = float4(_Invulnarable_Speed.x, _Invulnarable_Intensity.x, 0.0, 0.0);
cb0[16] = _MetallicRSmoothnesA_Damaged_ST;
cb0[17] = float4(_Smoothness_Multiplyer.x, _Dither.x, _Dissolve.x, _Cutoff.x);

float4 cb1[7];
cb1[0] = unity_ProbeVolumeParams;
cb1[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);
cb1[2] = float4(unity_ProbeVolumeWorldToObject[0][1], unity_ProbeVolumeWorldToObject[1][1], unity_ProbeVolumeWorldToObject[2][1], unity_ProbeVolumeWorldToObject[3][1]);
cb1[3] = float4(unity_ProbeVolumeWorldToObject[0][2], unity_ProbeVolumeWorldToObject[1][2], unity_ProbeVolumeWorldToObject[2][2], unity_ProbeVolumeWorldToObject[3][2]);
cb1[4] = float4(unity_ProbeVolumeWorldToObject[0][3], unity_ProbeVolumeWorldToObject[1][3], unity_ProbeVolumeWorldToObject[2][3], unity_ProbeVolumeWorldToObject[3][3]);
cb1[5] = float4(unity_ProbeVolumeSizeInv.x, unity_ProbeVolumeSizeInv.y, unity_ProbeVolumeSizeInv.z, 0.0);
cb1[6] = float4(unity_ProbeVolumeMin.x, unity_ProbeVolumeMin.y, unity_ProbeVolumeMin.z, 0.0);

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
cb3[0] = unity_SpecCube0_BoxMax;
cb3[1] = unity_SpecCube0_BoxMin;
cb3[2] = unity_SpecCube0_ProbePosition;
cb3[3] = unity_SpecCube0_HDR;
cb3[4] = unity_SpecCube1_BoxMax;
cb3[5] = unity_SpecCube1_BoxMin;
cb3[6] = unity_SpecCube1_ProbePosition;
cb3[7] = unity_SpecCube1_HDR;

float4 cb4[8];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;
cb4[7] = _ZBufferParams;

float4 cb5[7];
cb5[0] = _WorldSpaceLightPos0;
cb5[1] = _LightPositionRangeLocal;
cb5[2] = _LightProjectionParams;
cb5[3] = unity_4LightPosX0;
cb5[4] = unity_4LightPosY0;
cb5[5] = unity_4LightPosZ0;
cb5[6] = unity_4LightAtten0;

float4 cb6[1];
cb6[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float4 r6;
	int4 r7;
	float4 r8;
	float3 r9;
	float4 r10;
	float3 r11;
	float3 r12;
	int3 r13;
	float3 r14;
	int3 r15;
	r0.x = i.texcoord1.w;
	r0.y = i.texcoord2.w;
	r0.z = i.texcoord3.w;
	r1.xyz = asint(-(r0.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = asint(r0.www * asfloat(r1.xyz));
	r3.xy = i.texcoord.xy * cb0[4].xy + cb0[4].zw;
	r3.zw = i.texcoord.xy * cb0[5].xy + cb0[5].zw;
	r4.xy = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r4.x = asint(_MetallicRSmoothnesA.Sample(sampler__MetallicRSmoothnesA, asfloat(r4.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r1.w = (cb6[0].x < asfloat(r4.y)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.x = _Normal.Sample(sampler__Normal, r3.xy);
	r5.yzw = float3(0, 0, 1);
	r5.x = r5.w * r5.x;
	r5.xy = r5.xy * float2(2, 2) + float2(-1, -1);
	r2.w = asint(dot(r5.xy, r5.xy));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r5.z = sqrt(asfloat(r2.w));
	r3.x = _Normal_Damaged.Sample(sampler__Normal_Damaged, r3.zw);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r2.w = asint(dot(r3.xy, r3.xy));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r3.z = sqrt(asfloat(r2.w));
	r3.xyz = -(r5.xyz) + r3.xyz;
	r3.xyz = asfloat(r1.www) * r3.xyz + r5.xyz;
	r5.xy = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	r5.x = _Diffuse.Sample(sampler__Diffuse, r5.xy);
	r5.yzw = float3(0, 0, 1);
	r6.xy = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r6.x = _Diffuse_Damaged.Sample(sampler__Diffuse_Damaged, r6.xy);
	r6.yzw = float3(0, 0, 1);
	r6.xyz = -(r5.xyz) + r6.xyz;
	r5.xyz = asfloat(r1.www) * r6.xyz + r5.xyz;
	r6.xyz = r5.xyz * cb0[9].xyz;
	r7.xy = asint(i.texcoord.xy * cb0[10].xy + cb0[10].zw);
	r7.zw = asint(i.texcoord.xy * cb0[11].xy + cb0[11].zw);
	r8.x = _Emission.Sample(sampler__Emission, asfloat(r7.xy));
	r8.yzw = float3(0, 0, 1);
	r7.x = asint(_Emission_Damaged.Sample(sampler__Emission_Damaged, asfloat(r7.zw)));
	r7.yzw = asint(float3(0, 0, 1));
	r7.xyz = asint(-(r8.xyz) + asfloat(r7.xyz));
	r7.xyz = asint(asfloat(r1.www) * asfloat(r7.xyz) + r8.xyz);
	r2.w = asint(i.texcoord2.w * cb3[5].z);
	r2.w = asint(cb3[4].z * i.texcoord1.w + asfloat(r2.w));
	r2.w = asint(cb3[6].z * i.texcoord3.w + asfloat(r2.w));
	r2.w = asint(asfloat(r2.w) + cb3[7].z);
	r2.w = asint(cb1[0].y * cb0[15].x + asfloat(r2.w));
	r2.w = asint(asfloat(r2.w) * 1.57079637);
	r2.w = asint(sin(asfloat(r2.w)));
	r8.xyz = -(cb0[13].xyz) + cb0[14].xyz;
	r8.xyz = asfloat(r2.www) * r8.xyz + cb0[13].xyz;
	r2.w = asint(asfloat(r2.w) * 0.5 + 0.5);
	r9.x = dot(i.texcoord1.xyz, r3.xyz);
	r9.y = dot(i.texcoord2.xyz, r3.xyz);
	r9.z = dot(i.texcoord3.xyz, r3.xyz);
	r3.x = dot(r9.xyz, asfloat(r2.xyz));
	r3.x = -(r3.x) + 1;
	r3.y = r3.x * r3.x;
	r3.y = r3.y * r3.y;
	r3.x = r3.y * r3.x;
	r3.yzw = asfloat(r2.www) * r8.xyz;
	r2.w = asint(r3.x * 0.5 + asfloat(r4.z));
	r3.xyz = asfloat(r2.www) * r3.yzw;
	r3.xyz = r3.xyz * cb0[15].yyy;
	r3.xyz = asfloat(r7.xyz) * cb0[12].xxx + r3.xyz;
	r4.yz = asint(i.texcoord.xy * cb0[16].xy + cb0[16].zw);
	r7.x = asint(_MetallicRSmoothnesA_Damaged.Sample(sampler__MetallicRSmoothnesA_Damaged, asfloat(r4.yz)));
	r7.yzw = asint(float3(0, 0, 1));
	r4.yz = asint(-(asfloat(r4.xw)) + asfloat(r7.xw));
	r4.xy = asint(asfloat(r1.ww) * asfloat(r4.yz) + asfloat(r4.xw));
	r4.zw = asint(i.texcoord4.xy / i.texcoord4.ww);
	r4.zw = asint(asfloat(r4.zw) * cb1[6].xy);
	r4.zw = asint(asfloat(r4.zw) * float2(0.25, 0.25));
	r7.xy = (asfloat(r4.zw) >= -(asfloat(r4.zw))) ? -1 : 0;
	r4.zw = asint(frac(abs(asfloat(r4.zw))));
	r4.zw = (r7.xy != 0) ? r4.zw : asint(-(asfloat(r4.zw)));
	r4.zw = asint(asfloat(r4.zw) * float2(4, 4));
	r4.zw = (uint2)asfloat(r4.zw);
	r1.w = r4.w << 2;
	r1.w = r4.z + r1.w;
	r1.w = asint(0.0625 * icb[r1.w].x);
	r7.x = asint(i.texcoord1.w * cb0[17].y);
	r7.y = asint(i.texcoord3.w * cb0[17].y);
	r2.w = asint(dot(asfloat(r7.xy), float2(0.366025418, 0.366025418)));
	r4.zw = asint(asfloat(r2.ww) + asfloat(r7.xy));
	r4.zw = asint(floor(asfloat(r4.zw)));
	r7.xy = asint(-(asfloat(r4.zw)) + asfloat(r7.xy));
	r2.w = asint(dot(asfloat(r4.zw), float2(0.211324871, 0.211324871)));
	r7.xy = asint(asfloat(r2.ww) + asfloat(r7.xy));
	r2.w = (asfloat(r7.y) < asfloat(r7.x)) ? -1 : 0;
	r8 = asfloat(r7.xyxy) + float4(0.211324871, 0.211324871, -0.577350259, -0.577350259);
	r10 = (r2.w != 0) ? float4(0, 1, -1, 0) : float4(1, 0, 0, -1);
	r8.xy = r8.xy + r10.zw;
	r7.zw = asint(asfloat(r4.zw) * float2(0.00346020772, 0.00346020772));
	r7.zw = asint(floor(asfloat(r7.zw)));
	r4.zw = asint(-(asfloat(r7.zw)) * float2(289, 289) + asfloat(r4.zw));
	r11.xz = float2(0, 1);
	r11.y = r10.x;
	r11 = asfloat(r4.www) + r11.xyz;
	r12 = r11.xyz * float3(34, 34, 34) + float3(1, 1, 1);
	r11 = r11.xyz * r12.xyz;
	r12 = r11.xyz * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r12 = floor(r12.xyz);
	r11 = -(r12.xyz) * float3(289, 289, 289) + r11.xyz;
	r11 = asfloat(r4.zzz) + r11.xyz;
	r10.xz = float2(0, 1);
	r10.xyz = r10.xyz + r11.xyz;
	r11 = r10.xyz * float3(34, 34, 34) + float3(1, 1, 1);
	r10.xyz = r10.xyz * r11.xyz;
	r11 = r10.xyz * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r11 = floor(r11.xyz);
	r10.xyz = -(r11.xyz) * float3(289, 289, 289) + r10.xyz;
	r11.x = dot(asfloat(r7.xy), asfloat(r7.xy));
	r11.y = dot(r8.xy, r8.xy);
	r11.z = dot(r8.zw, r8.zw);
	r11 = -(r11.xyz) + float3(0.5, 0.5, 0.5);
	r11 = max(r11.xyz, float3(0, 0, 0));
	r11 = r11.xyz * r11.xyz;
	r11 = r11.xyz * r11.xyz;
	r10.xyz = r10.xyz * float3(0.0243902430, 0.0243902430, 0.0243902430);
	r10.xyz = frac(r10.xyz);
	r12 = r10.xyz * float3(2, 2, 2) + float3(-1, -1, -1);
	r13 = asint(abs(r12.xyz) + float3(-0.5, -0.5, -0.5));
	r10.xyz = r10.xyz * float3(2, 2, 2) + float3(-0.5, -0.5, -0.5);
	r10.xyz = floor(r10.xyz);
	r10.xyz = -(r10.xyz) + r12.xyz;
	r12 = asfloat(r13.xyz) * asfloat(r13.xyz);
	r12 = r10.xyz * r10.xyz + r12.xyz;
	r12 = -(r12.xyz) * float3(0.853734732, 0.853734732, 0.853734732) + float3(1.79284286, 1.79284286, 1.79284286);
	r11 = r11.xyz * r12.xyz;
	r2.w = asint(asfloat(r7.y) * asfloat(r13.x));
	r7.x = asint(r10.x * asfloat(r7.x) + asfloat(r2.w));
	r4.zw = asint(r8.yw * asfloat(r13.yz));
	r7.yz = asint(r10.yz * r8.xz + asfloat(r4.zw));
	r2.w = asint(dot(r11.xyz, asfloat(r7.xyz)));
	r2.w = asint(saturate(asfloat(r2.w) * 130));
	r3.w = cb0[17].z * 2 + -1;
	r2.w = asint(asfloat(r2.w) + r3.w);
	r1.w = (asfloat(r2.w) >= asfloat(r1.w)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r1.w = asint(asfloat(r1.w) * r5.w + -(cb0[17].w));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r1.w = (cb5[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb5[0].y == 1) ? -1 : 0;
		r7.xyz = asint(i.texcoord2.www * cb5[2].xyz);
		r7.xyz = asint(cb5[1].xyz * i.texcoord1.www + asfloat(r7.xyz));
		r7.xyz = asint(cb5[3].xyz * i.texcoord3.www + asfloat(r7.xyz));
		r7.xyz = asint(asfloat(r7.xyz) + cb5[4].xyz);
		r7.xyz = (r1.www != 0) ? r7.xyz : asint(r0.xyz);
		r7.xyz = asint(asfloat(r7.xyz) + -(cb5[6].xyz));
		r7.yzw = asint(asfloat(r7.xyz) * cb5[5].xyz);
		r1.w = asint(asfloat(r7.y) * 0.25 + 0.75);
		r2.w = asint(cb5[0].z * 0.5 + 0.75);
		r7.x = asint(max(asfloat(r1.w), asfloat(r2.w)));
		r7.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r7.xzw)));
		r7.yzw = asint(float3(0, 0, 1));
	} else {
		r7 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r1.w = asint(saturate(dot(asfloat(r7), cb2[46])));
	r2.w = asint(dot(r9.xyz, r9.xyz));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r7.xyz = asint(asfloat(r2.www) * r9.xyz);
	r2.w = asint(-(asfloat(r4.y)) * cb0[17].x + 1);
	r3.w = dot(-(asfloat(r2.xyz)), asfloat(r7.xyz));
	r3.w = r3.w + r3.w;
	r8.xyz = asfloat(r7.xyz) * -(r3.www) + -(asfloat(r2.xyz));
	r9 = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb4[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r8.xyz, r8.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r10.xyz = asfloat(r1.www) * r8.xyz;
		r11 = -(r0.xyz) + cb4[0].xyz;
		r11 = r11.xyz / r10.xyz;
		r12 = -(r0.xyz) + cb4[1].xyz;
		r12 = r12.xyz / r10.xyz;
		r13 = (float3(0, 0, 0) < r10.xyz) ? -1 : 0;
		r11 = (r13.xyz != 0) ? r11.xyz : r12.xyz;
		r1.w = asint(min(r11.y, r11.x));
		r1.w = asint(min(r11.z, asfloat(r1.w)));
		r11 = r0.xyz + -(cb4[2].xyz);
		r10.xyz = r10.xyz * asfloat(r1.www) + r11.xyz;
	} else {
		r10.xyz = r8.xyz;
	}
	r1.w = asint(-(asfloat(r2.w)) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w));
	r1.w = asint(asfloat(r1.w) * 6);
	r10.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r10.xyz, asfloat(r1.w));
	r10.yzw = float3(0, 0, 1);
	r3.w = r10.w + -1;
	r3.w = cb4[3].w * r3.w + 1;
	r3.w = log2(r3.w);
	r3.w = r3.w * cb4[3].y;
	r3.w = exp2(r3.w);
	r3.w = r3.w * cb4[3].x;
	r11 = r10.xyz * r3.www;
	r4.z = (cb4[1].w < 0.999989986) ? -1 : 0;
	if (r4.z != 0) {
		r4.z = (0 < cb4[6].w) ? -1 : 0;
		if (r4.z != 0) {
			r4.z = asint(dot(r8.xyz, r8.xyz));
			r4.z = asint(rsqrt(asfloat(r4.z)));
			r12 = asfloat(r4.zzz) * r8.xyz;
			r13 = asint(-(r0.xyz) + cb4[4].xyz);
			r13 = asint(asfloat(r13.xyz) / r12.xyz);
			r14 = -(r0.xyz) + cb4[5].xyz;
			r14 = r14.xyz / r12.xyz;
			r15 = (float3(0, 0, 0) < r12.xyz) ? -1 : 0;
			r13 = (r15.xyz != 0) ? r13.xyz : asint(r14.xyz);
			r4.z = asint(min(asfloat(r13.y), asfloat(r13.x)));
			r4.z = asint(min(asfloat(r13.z), asfloat(r4.z)));
			r0.xyz = r0.xyz + -(cb4[6].xyz);
			r8.xyz = r12.xyz * asfloat(r4.zzz) + r0.xyz;
		}
		r8.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r8.xyz, asfloat(r1.w));
		r8.yzw = float3(0, 0, 1);
		r0.x = r8.w + -1;
		r0.x = cb4[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb4[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb4[7].x;
		r0.xyz = r8.xyz * r0.xxx;
		r8.xyz = r3.www * r10.xyz + -(r0.xyz);
		r11 = cb4[1].www * r8.xyz + r0.xyz;
	}
	r0.xyz = r5.xyz * cb0[9].xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r0.xyz = asfloat(r4.xxx) * r0.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r1.w = asint(-(asfloat(r4.x)) * 0.959999979 + 0.959999979);
	r4.xzw = asint(asfloat(r1.www) * r6.xyz);
	r1.xyz = asint(asfloat(r1.xyz) * r0.www + cb2[0].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r0.w = dot(asfloat(r7.xyz), asfloat(r2.xyz));
	r2.x = asint(saturate(dot(asfloat(r7.xyz), cb2[0].xyz)));
	r2.y = asint(saturate(dot(asfloat(r7.xyz), asfloat(r1.xyz))));
	r1.x = asint(saturate(dot(cb2[0].xyz, asfloat(r1.xyz))));
	r1.y = asint(asfloat(r1.x) + asfloat(r1.x));
	r1.y = asint(asfloat(r1.x) * asfloat(r1.y));
	r1.y = asint(asfloat(r1.y) * asfloat(r2.w) + -0.5);
	r1.z = asint(-(asfloat(r2.x)) + 1);
	r2.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.y) * asfloat(r1.z) + 1);
	r2.z = asint(-(abs(r0.w)) + 1);
	r3.w = asfloat(r2.z) * asfloat(r2.z);
	r3.w = r3.w * r3.w;
	r2.z = asint(asfloat(r2.z) * r3.w);
	r1.y = asint(asfloat(r1.y) * asfloat(r2.z) + 1);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r1.y = asint(asfloat(r2.x) * asfloat(r1.y));
	r1.z = asint(asfloat(r2.w) * asfloat(r2.w));
	r1.z = asint(max(asfloat(r1.z), 0.00200000009));
	r2.w = asint(-(asfloat(r1.z)) + 1);
	r3.w = abs(r0.w) * asfloat(r2.w) + asfloat(r1.z);
	r2.w = asint(asfloat(r2.x) * asfloat(r2.w) + asfloat(r1.z));
	r0.w = abs(r0.w) * asfloat(r2.w);
	r0.w = asfloat(r2.x) * r3.w + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r2.w = asint(asfloat(r1.z) * asfloat(r1.z));
	r3.w = asfloat(r2.y) * asfloat(r2.w) + -(asfloat(r2.y));
	r2.y = asint(r3.w * asfloat(r2.y) + 1);
	r2.w = asint(asfloat(r2.w) * 0.318309873);
	r2.y = asint(asfloat(r2.y) * asfloat(r2.y) + 0.000000100000001);
	r2.y = asint(asfloat(r2.w) / asfloat(r2.y));
	r0.w = r0.w * asfloat(r2.y);
	r0.w = r0.w * 3.14159274;
	r0.w = asfloat(r2.x) * r0.w;
	r0.w = max(r0.w, 0);
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z) + 1);
	r1.z = asint(1 / asfloat(r1.z));
	r2.x = asint(dot(r0.xyz, r0.xyz));
	r2.x = (asfloat(r2.x) != 0) ? -1 : 0;
	r2.x = r2.x & 1065353216;
	r0.w = r0.w * asfloat(r2.x);
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(saturate(asfloat(r4.y) * cb0[17].x + asfloat(r1.w)));
	r2.xyw = asint(asfloat(r1.yyy) * r9.xyz);
	r5.xyz = r9.xyz * r0.www;
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r6.xyz = -(r0.xyz) + float3(1, 1, 1);
	r6.xyz = r6.xyz * r0.www + r0.xyz;
	r5.xyz = r5.xyz * r6.xyz;
	r2.xyw = asint(asfloat(r4.xzw) * asfloat(r2.xyw) + r5.xyz);
	r1.xyz = asint(r11.xyz * asfloat(r1.zzz));
	r4.xyz = asint(-(r0.xyz) + asfloat(r1.www));
	r0.xyz = asfloat(r2.zzz) * asfloat(r4.xyz) + r0.xyz;
	r0.xyz = asfloat(r1.xyz) * r0.xyz + asfloat(r2.xyw);
	o.xyz = r3.xyz + r0.xyz;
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

Texture2D _Diffuse;
Texture2D _Diffuse_Damaged;
Texture2D _LightTexture0;
Texture2D _MetallicRSmoothnesA;
Texture2D _MetallicRSmoothnesA_Damaged;
Texture2D _Normal;
Texture2D _Normal_Damaged;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__Diffuse_Damaged;
SamplerState sampler__LightTexture0;
SamplerState sampler__MetallicRSmoothnesA;
SamplerState sampler__MetallicRSmoothnesA_Damaged;
SamplerState sampler__Normal;
SamplerState sampler__Normal_Damaged;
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
float4 _Normal_ST;
float4 _Normal_Damaged_ST;
float4 _MetallicRSmoothnesA_ST;
float4 _Diffuse_ST;
float4 _Diffuse_Damaged_ST;
float4 _Color;
float4 _MetallicRSmoothnesA_Damaged_ST;
float4 _Smoothness_Multiplyer;
float4 _Dither;
float4 _Dissolve;
float4 _Cutoff;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 _ScreenParams;
float4 unity_ProbeVolumeParams;

static const float4 icb[16] =
{
	float4(1, 0, 0, 0),
	float4(9, 0, 0, 0),
	float4(3, 0, 0, 0),
	float4(11, 0, 0, 0),
	float4(13, 0, 0, 0),
	float4(5, 0, 0, 0),
	float4(15, 0, 0, 0),
	float4(7, 0, 0, 0),
	float4(4, 0, 0, 0),
	float4(12, 0, 0, 0),
	float4(2, 0, 0, 0),
	float4(10, 0, 0, 0),
	float4(16, 0, 0, 0),
	float4(8, 0, 0, 0),
	float4(14, 0, 0, 0),
	float4(6, 0, 0, 0),
};

VS_OUT vert(VS_IN i)
{
float4 cb0[23];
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
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = _texcoord_ST;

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
	o.texcoord = i.texcoord.xy * cb0[22].xy + cb0[22].zw;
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
float4 cb0[22];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _Normal_ST;
cb0[9] = _Normal_Damaged_ST;
cb0[10] = _MetallicRSmoothnesA_ST;
cb0[11] = _Diffuse_ST;
cb0[12] = _Diffuse_Damaged_ST;
cb0[13] = _Color;
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = _MetallicRSmoothnesA_Damaged_ST;
cb0[21] = float4(_Smoothness_Multiplyer.x, _Dither.x, _Dissolve.x, _Cutoff.x);

float4 cb1[7];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;
cb1[5] = unity_4LightPosZ0;
cb1[6] = unity_4LightAtten0;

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

float4 cb4[1];
cb4[0] = unity_ProbeVolumeParams;


	float4 o;

	int4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float4 r6;
	int4 r7;
	float4 r8;
	float4 r9;
	float3 r10;
	float3 r11;
	float3 r12;
	r0.xyz = asint(-(i.texcoord4.xyz) + cb2[0].xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r1.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r2.xyz = asint(-(i.texcoord4.xyz) + cb1[4].xyz);
	r1.w = asint(dot(asfloat(r2.xyz), asfloat(r2.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asint(asfloat(r1.www) * asfloat(r2.xyz));
	r3.xy = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r3.zw = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r4.xy = asint(i.texcoord.xy * cb0[10].xy + cb0[10].zw);
	r4.x = asint(_MetallicRSmoothnesA.Sample(sampler__MetallicRSmoothnesA, asfloat(r4.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r1.w = (cb4[0].x < asfloat(r4.y)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.x = _Normal.Sample(sampler__Normal, r3.xy);
	r5.yzw = float3(0, 0, 1);
	r5.x = r5.w * r5.x;
	r5.xy = r5.xy * float2(2, 2) + float2(-1, -1);
	r2.w = asint(dot(r5.xy, r5.xy));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r5.z = sqrt(asfloat(r2.w));
	r3.x = _Normal_Damaged.Sample(sampler__Normal_Damaged, r3.zw);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r2.w = asint(dot(r3.xy, r3.xy));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r3.z = sqrt(asfloat(r2.w));
	r3.xyz = -(r5.xyz) + r3.xyz;
	r3.xyz = asfloat(r1.www) * r3.xyz + r5.xyz;
	r4.yz = asint(i.texcoord.xy * cb0[11].xy + cb0[11].zw);
	r5.x = _Diffuse.Sample(sampler__Diffuse, asfloat(r4.yz));
	r5.yzw = float3(0, 0, 1);
	r4.yz = asint(i.texcoord.xy * cb0[12].xy + cb0[12].zw);
	r6.x = _Diffuse_Damaged.Sample(sampler__Diffuse_Damaged, asfloat(r4.yz));
	r6.yzw = float3(0, 0, 1);
	r6.xyz = -(r5.xyz) + r6.xyz;
	r5.xyz = asfloat(r1.www) * r6.xyz + r5.xyz;
	r6.xyz = r5.xyz * cb0[13].xyz;
	r4.yz = asint(i.texcoord.xy * cb0[20].xy + cb0[20].zw);
	r7.x = asint(_MetallicRSmoothnesA_Damaged.Sample(sampler__MetallicRSmoothnesA_Damaged, asfloat(r4.yz)));
	r7.yzw = asint(float3(0, 0, 1));
	r4.yz = asint(-(asfloat(r4.xw)) + asfloat(r7.xw));
	r4.xy = asint(asfloat(r1.ww) * asfloat(r4.yz) + asfloat(r4.xw));
	r4.zw = asint(i.texcoord5.xy / i.texcoord5.ww);
	r4.zw = asint(asfloat(r4.zw) * cb1[6].xy);
	r4.zw = asint(asfloat(r4.zw) * float2(0.25, 0.25));
	r7.xy = (asfloat(r4.zw) >= -(asfloat(r4.zw))) ? -1 : 0;
	r4.zw = asint(frac(abs(asfloat(r4.zw))));
	r4.zw = (r7.xy != 0) ? r4.zw : asint(-(asfloat(r4.zw)));
	r4.zw = asint(asfloat(r4.zw) * float2(4, 4));
	r4.zw = (uint2)asfloat(r4.zw);
	r1.w = r4.w << 2;
	r1.w = r4.z + r1.w;
	r1.w = asint(0.0625 * icb[r1.w].x);
	r4.zw = asint(i.texcoord4.xz * cb0[21].yy);
	r2.w = asint(dot(asfloat(r4.zw), float2(0.366025418, 0.366025418)));
	r4.zw = asint(i.texcoord4.xz * cb0[21].yy + asfloat(r2.ww));
	r4.zw = asint(floor(asfloat(r4.zw)));
	r7.xy = asint(i.texcoord4.xz * cb0[21].yy + -(asfloat(r4.zw)));
	r2.w = asint(dot(asfloat(r4.zw), float2(0.211324871, 0.211324871)));
	r7.xy = asint(asfloat(r2.ww) + asfloat(r7.xy));
	r2.w = (asfloat(r7.y) < asfloat(r7.x)) ? -1 : 0;
	r8 = asfloat(r7.xyxy) + float4(0.211324871, 0.211324871, -0.577350259, -0.577350259);
	r9 = (r2.w != 0) ? float4(0, 1, -1, 0) : float4(1, 0, 0, -1);
	r8.xy = r8.xy + r9.zw;
	r7.zw = asint(asfloat(r4.zw) * float2(0.00346020772, 0.00346020772));
	r7.zw = asint(floor(asfloat(r7.zw)));
	r4.zw = asint(-(asfloat(r7.zw)) * float2(289, 289) + asfloat(r4.zw));
	r10.xz = float2(0, 1);
	r10.y = r9.x;
	r10 = asfloat(r4.www) + r10.xyz;
	r11 = r10.xyz * float3(34, 34, 34) + float3(1, 1, 1);
	r10 = r10.xyz * r11.xyz;
	r11 = r10.xyz * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r11 = floor(r11.xyz);
	r10 = -(r11.xyz) * float3(289, 289, 289) + r10.xyz;
	r10 = asfloat(r4.zzz) + r10.xyz;
	r9.xz = float2(0, 1);
	r9.xyz = r9.xyz + r10.xyz;
	r10 = r9.xyz * float3(34, 34, 34) + float3(1, 1, 1);
	r9.xyz = r9.xyz * r10.xyz;
	r10 = r9.xyz * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r10 = floor(r10.xyz);
	r9.xyz = -(r10.xyz) * float3(289, 289, 289) + r9.xyz;
	r10.x = dot(asfloat(r7.xy), asfloat(r7.xy));
	r10.y = dot(r8.xy, r8.xy);
	r10.z = dot(r8.zw, r8.zw);
	r10 = -(r10.xyz) + float3(0.5, 0.5, 0.5);
	r10 = max(r10.xyz, float3(0, 0, 0));
	r10 = r10.xyz * r10.xyz;
	r10 = r10.xyz * r10.xyz;
	r9.xyz = r9.xyz * float3(0.0243902430, 0.0243902430, 0.0243902430);
	r9.xyz = frac(r9.xyz);
	r11 = r9.xyz * float3(2, 2, 2) + float3(-1, -1, -1);
	r12 = abs(r11.xyz) + float3(-0.5, -0.5, -0.5);
	r9.xyz = r9.xyz * float3(2, 2, 2) + float3(-0.5, -0.5, -0.5);
	r9.xyz = floor(r9.xyz);
	r9.xyz = -(r9.xyz) + r11.xyz;
	r11 = r12.xyz * r12.xyz;
	r11 = r9.xyz * r9.xyz + r11.xyz;
	r11 = -(r11.xyz) * float3(0.853734732, 0.853734732, 0.853734732) + float3(1.79284286, 1.79284286, 1.79284286);
	r10 = r10.xyz * r11.xyz;
	r2.w = asint(asfloat(r7.y) * r12.x);
	r7.x = asint(r9.x * asfloat(r7.x) + asfloat(r2.w));
	r4.zw = asint(r8.yw * r12.yz);
	r7.yz = asint(r9.yz * r8.xz + asfloat(r4.zw));
	r2.w = asint(dot(r10.xyz, asfloat(r7.xyz)));
	r2.w = asint(saturate(asfloat(r2.w) * 130));
	r3.w = cb0[21].z * 2 + -1;
	r2.w = asint(asfloat(r2.w) + r3.w);
	r1.w = (asfloat(r2.w) >= asfloat(r1.w)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r1.w = asint(asfloat(r1.w) * r5.w + -(cb0[21].w));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r7.xyz = asint(i.texcoord4.yyy * cb0[3].xyz);
	r7.xyz = asint(cb0[2].xyz * i.texcoord4.xxx + asfloat(r7.xyz));
	r7.xyz = asint(cb0[4].xyz * i.texcoord4.zzz + asfloat(r7.xyz));
	r7.xyz = asint(asfloat(r7.xyz) + cb0[5].xyz);
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r8.xyz = i.texcoord4.yyy * cb3[2].xyz;
		r8.xyz = cb3[1].xyz * i.texcoord4.xxx + r8.xyz;
		r8.xyz = cb3[3].xyz * i.texcoord4.zzz + r8.xyz;
		r8.xyz = r8.xyz + cb3[4].xyz;
		r8.xyz = (r1.www != 0) ? r8.xyz : i.texcoord4.xyz;
		r8.xyz = r8.xyz + -(cb3[6].xyz);
		r8.yzw = r8.xyz * cb3[5].xyz;
		r1.w = asint(r8.y * 0.25 + 0.75);
		r2.w = asint(cb3[0].z * 0.5 + 0.75);
		r8.x = max(asfloat(r1.w), asfloat(r2.w));
		r8.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r8.xzw);
		r8.yzw = float3(0, 0, 1);
	} else {
		r8 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r8, cb2[46])));
	r2.w = asint(dot(asfloat(r7.xyz), asfloat(r7.xyz)));
	r7.x = asint(_LightTexture0.Sample(sampler__LightTexture0, asfloat(r2.ww)));
	r7.yzw = asint(float3(0, 0, 1));
	r1.w = asint(asfloat(r1.w) * asfloat(r7.x));
	r7.x = asint(dot(i.texcoord1.xyz, r3.xyz));
	r7.y = asint(dot(i.texcoord2.xyz, r3.xyz));
	r7.z = asint(dot(i.texcoord3.xyz, r3.xyz));
	r2.w = asint(dot(asfloat(r7.xyz), asfloat(r7.xyz)));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r3.xyz = asfloat(r2.www) * asfloat(r7.xyz);
	r7.xyz = asint(asfloat(r1.www) * cb0[6].xyz);
	r5.xyz = r5.xyz * cb0[13].xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r5.xyz = asfloat(r4.xxx) * r5.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r1.w = asint(-(asfloat(r4.x)) * 0.959999979 + 0.959999979);
	r4.xzw = asint(asfloat(r1.www) * r6.xyz);
	r1.w = asint(-(asfloat(r4.y)) * cb0[21].x + 1);
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r0.www) + asfloat(r2.xyz));
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r0.w = asint(dot(r3.xyz, asfloat(r2.xyz)));
	r2.x = asint(saturate(dot(r3.xyz, asfloat(r1.xyz))));
	r2.y = asint(saturate(dot(r3.xyz, asfloat(r0.xyz))));
	r0.x = asint(saturate(dot(asfloat(r1.xyz), asfloat(r0.xyz))));
	r0.y = asint(asfloat(r0.x) * asfloat(r0.x));
	r0.y = asint(dot(asfloat(r0.yy), asfloat(r1.ww)));
	r0.y = asint(asfloat(r0.y) + -0.5);
	r0.z = asint(-(asfloat(r2.x)) + 1);
	r1.x = asint(asfloat(r0.z) * asfloat(r0.z));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.z = asint(asfloat(r0.z) * asfloat(r1.x));
	r0.z = asint(asfloat(r0.y) * asfloat(r0.z) + 1);
	r1.x = asint(-(abs(asfloat(r0.w))) + 1);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.y));
	r0.y = asint(asfloat(r0.y) * asfloat(r1.x) + 1);
	r0.y = asint(asfloat(r0.y) * asfloat(r0.z));
	r0.z = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.z = asint(max(asfloat(r0.z), 0.00200000009));
	r1.x = asint(-(asfloat(r0.z)) + 1);
	r1.y = asint(abs(asfloat(r0.w)) * asfloat(r1.x) + asfloat(r0.z));
	r1.x = asint(asfloat(r2.x) * asfloat(r1.x) + asfloat(r0.z));
	r0.w = asint(abs(asfloat(r0.w)) * asfloat(r1.x));
	r0.w = asint(asfloat(r2.x) * asfloat(r1.y) + asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) + 0.00000999999975);
	r0.w = asint(0.5 / asfloat(r0.w));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
	r1.x = asint(asfloat(r2.y) * asfloat(r0.z) + -(asfloat(r2.y)));
	r1.x = asint(asfloat(r1.x) * asfloat(r2.y) + 1);
	r0.z = asint(asfloat(r0.z) * 0.318309873);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x) + 0.000000100000001);
	r0.z = asint(asfloat(r0.z) / asfloat(r1.x));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r0.z = asint(asfloat(r0.z) * 3.14159274);
	r0.yz = asint(asfloat(r2.xx) * asfloat(r0.yz));
	r0.z = asint(max(asfloat(r0.z), 0));
	r0.w = asint(dot(r5.xyz, r5.xyz));
	r0.w = (asfloat(r0.w) != 0) ? -1 : 0;
	r0.w = r0.w & 1065353216;
	r0.z = asint(asfloat(r0.w) * asfloat(r0.z));
	r1.xyz = asint(asfloat(r0.yyy) * asfloat(r7.xyz));
	r0.yzw = asint(asfloat(r7.xyz) * asfloat(r0.zzz));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r1.w = asint(asfloat(r0.x) * asfloat(r0.x));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = asint(asfloat(r0.x) * asfloat(r1.w));
	r2.xyz = asint(-(r5.xyz) + float3(1, 1, 1));
	r2.xyz = asint(asfloat(r2.xyz) * asfloat(r0.xxx) + r5.xyz);
	r0.xyz = asint(asfloat(r0.yzw) * asfloat(r2.xyz));
	o.xyz = asfloat(r4.xzw) * asfloat(r1.xyz) + asfloat(r0.xyz);
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "Deferred" }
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
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord6 : TEXCOORD6;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _Diffuse;
Texture2D _Diffuse_Damaged;
Texture2D _Emission;
Texture2D _Emission_Damaged;
Texture2D _MetallicRSmoothnesA;
Texture2D _MetallicRSmoothnesA_Damaged;
Texture2D _Normal;
Texture2D _Normal_Damaged;

SamplerState sampler__Diffuse;
SamplerState sampler__Diffuse_Damaged;
SamplerState sampler__Emission;
SamplerState sampler__Emission_Damaged;
SamplerState sampler__MetallicRSmoothnesA;
SamplerState sampler__MetallicRSmoothnesA_Damaged;
SamplerState sampler__Normal;
SamplerState sampler__Normal_Damaged;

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
float4 _Normal_ST;
float4 _Normal_Damaged_ST;
float4 _MetallicRSmoothnesA_ST;
float4 _Diffuse_ST;
float4 _Diffuse_Damaged_ST;
float4 _Color;
float4 _Emission_ST;
float4 _Emission_Damaged_ST;
float4 _EmissionIntensity;
float4 _Invulnarable_Color;
float4 _Invulnarable_Color2;
float4 _Invulnarable_Speed;
float4 _Invulnarable_Intensity;
float4 _MetallicRSmoothnesA_Damaged_ST;
float4 _Smoothness_Multiplyer;
float4 _Dither;
float4 _Dissolve;
float4 _Cutoff;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _Damaged_HP;

static const float4 icb[16] =
{
	float4(1, 0, 0, 0),
	float4(9, 0, 0, 0),
	float4(3, 0, 0, 0),
	float4(11, 0, 0, 0),
	float4(13, 0, 0, 0),
	float4(5, 0, 0, 0),
	float4(15, 0, 0, 0),
	float4(7, 0, 0, 0),
	float4(4, 0, 0, 0),
	float4(12, 0, 0, 0),
	float4(2, 0, 0, 0),
	float4(10, 0, 0, 0),
	float4(16, 0, 0, 0),
	float4(8, 0, 0, 0),
	float4(14, 0, 0, 0),
	float4(6, 0, 0, 0),
};

VS_OUT vert(VS_IN i)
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
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = _texcoord_ST;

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
	o.texcoord = i.texcoord.xy * cb0[18].xy + cb0[18].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t3 * (normalize(t0.xzy).y * normalize(t6).x - normalize(t0.xzy).z * normalize(t6).y), normalize(t6).z, i.position.w * cb2[3].x + t1.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t3 * (normalize(t0.xzy).x * normalize(t6).y - normalize(t0.xzy).y * normalize(t6).z), normalize(t6).x, i.position.w * cb2[3].y + t1.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t3 * (normalize(t0.xzy).z * normalize(t6).z - normalize(t0.xzy).x * normalize(t6).x), normalize(t6).y, i.position.w * cb2[3].z + t1.z);
	o.texcoord4 = float4(0.5 * (t2.w * cb3[20].x + t4.x) + t5, 0.5 * (t2.w * cb3[20].y + t4.y) * cb1[5].x + t5, t2.w * cb3[20].zw + t4.zw);
	o.texcoord6 = 0;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[18];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _Normal_ST;
cb0[5] = _Normal_Damaged_ST;
cb0[6] = _MetallicRSmoothnesA_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = _Diffuse_Damaged_ST;
cb0[9] = _Color;
cb0[10] = _Emission_ST;
cb0[11] = _Emission_Damaged_ST;
cb0[12] = float4(_EmissionIntensity.x, 0.0, 0.0, 0.0);
cb0[13] = _Invulnarable_Color;
cb0[14] = _Invulnarable_Color2;
cb0[15] = float4(_Invulnarable_Speed.x, _Invulnarable_Intensity.x, 0.0, 0.0);
cb0[16] = _MetallicRSmoothnesA_Damaged_ST;
cb0[17] = float4(_Smoothness_Multiplyer.x, _Dither.x, _Dissolve.x, _Cutoff.x);

float4 cb1[7];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

float4 cb2[8];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;
cb2[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb2[5] = _ProjectionParams;
cb2[6] = _ScreenParams;
cb2[7] = _ZBufferParams;

float4 cb3[1];
cb3[0] = float4(_Damaged_HP.x, 0.0, 0.0, 0.0);


	PS_OUT o;

	int4 r0;
	int4 r1;
	float4 r2;
	int4 r3;
	float3 r4;
	float3 r5;
	float4 r6;
	r0.xz = int2(0, 1065353216);
	r1.x = asint(i.texcoord1.w * cb0[17].y);
	r1.y = asint(i.texcoord3.w * cb0[17].y);
	r0.w = asint(dot(asfloat(r1.xy), float2(0.366025418, 0.366025418)));
	r1.zw = asint(asfloat(r0.ww) + asfloat(r1.xy));
	r1.zw = asint(floor(asfloat(r1.zw)));
	r2.xy = asfloat(r1.zw) * float2(0.00346020772, 0.00346020772);
	r2.xy = floor(r2.xy);
	r2.xy = -(r2.xy) * float2(289, 289) + asfloat(r1.zw);
	r1.xy = asint(-(asfloat(r1.zw)) + asfloat(r1.xy));
	r0.w = asint(dot(asfloat(r1.zw), float2(0.211324871, 0.211324871)));
	r1.xy = asint(asfloat(r0.ww) + asfloat(r1.xy));
	r0.w = (asfloat(r1.y) < asfloat(r1.x)) ? -1 : 0;
	r3 = (r0.w != 0) ? int4(1065353216, 0, -1082130432, -2147483648) : int4(0, 1065353216, -2147483648, -1082130432);
	r0.y = r3.y;
	r0.xyz = asint(asfloat(r0.xyz) + r2.yyy);
	r2.yzw = asfloat(r0.xyz) * float3(34, 34, 34) + float3(1, 1, 1);
	r0.xyz = asint(asfloat(r0.xyz) * r2.yzw);
	r2.yzw = asfloat(r0.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r2.yzw = floor(r2.yzw);
	r0.xyz = asint(-(r2.yzw) * float3(289, 289, 289) + asfloat(r0.xyz));
	r0.xyz = asint(r2.xxx + asfloat(r0.xyz));
	r2.xz = float2(0, 1);
	r2.y = asfloat(r3.x);
	r0.xyz = asint(asfloat(r0.xyz) + r2.xyz);
	r2.xyz = asfloat(r0.xyz) * float3(34, 34, 34) + float3(1, 1, 1);
	r0.xyz = asint(asfloat(r0.xyz) * r2.xyz);
	r2.xyz = asfloat(r0.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r2.xyz = floor(r2.xyz);
	r0.xyz = asint(-(r2.xyz) * float3(289, 289, 289) + asfloat(r0.xyz));
	r0.xyz = asint(asfloat(r0.xyz) * float3(0.0243902430, 0.0243902430, 0.0243902430));
	r0.xyz = asint(frac(asfloat(r0.xyz)));
	r2.xyz = asfloat(r0.xyz) * float3(2, 2, 2) + float3(-0.5, -0.5, -0.5);
	r0.xyz = asint(asfloat(r0.xyz) * float3(2, 2, 2) + float3(-1, -1, -1));
	r2.xyz = floor(r2.xyz);
	r2.xyz = asfloat(r0.xyz) + -(r2.xyz);
	r0.xyz = asint(abs(asfloat(r0.xyz)) + float3(-0.5, -0.5, -0.5));
	r4 = asfloat(r0.xyz) * asfloat(r0.xyz);
	r4 = r2.xyz * r2.xyz + r4.xyz;
	r4 = -(r4.xyz) * float3(0.853734732, 0.853734732, 0.853734732) + float3(1.79284286, 1.79284286, 1.79284286);
	r5.x = dot(asfloat(r1.xy), asfloat(r1.xy));
	r6 = asfloat(r1.xyxy) + float4(0.211324871, 0.211324871, -0.577350259, -0.577350259);
	r6.xy = asfloat(r3.zw) + r6.xy;
	r5.y = dot(r6.xy, r6.xy);
	r5.z = dot(r6.zw, r6.zw);
	r3.xyz = asint(-(r5.xyz) + float3(0.5, 0.5, 0.5));
	r3.xyz = asint(max(asfloat(r3.xyz), float3(0, 0, 0)));
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r3.xyz));
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r3.xyz));
	r3.xyz = asint(r4.xyz * asfloat(r3.xyz));
	r0.x = asint(asfloat(r1.y) * asfloat(r0.x));
	r0.yz = asint(asfloat(r0.yz) * r6.yw);
	r4.yz = r2.yz * r6.xz + asfloat(r0.yz);
	r4.x = r2.x * asfloat(r1.x) + asfloat(r0.x);
	r0.x = asint(dot(asfloat(r3.xyz), r4.xyz));
	r0.x = asint(saturate(asfloat(r0.x) * 130));
	r0.y = asint(cb0[17].z * 2 + -1);
	r0.x = asint(asfloat(r0.y) + asfloat(r0.x));
	r0.yz = asint(i.texcoord4.xy / i.texcoord4.ww);
	r0.yz = asint(asfloat(r0.yz) * cb1[6].xy);
	r0.yz = asint(asfloat(r0.yz) * float2(0.25, 0.25));
	r1.xy = (asfloat(r0.yz) >= -(asfloat(r0.yz))) ? -1 : 0;
	r0.yz = asint(frac(abs(asfloat(r0.yz))));
	r0.yz = (r1.xy != 0) ? r0.yz : asint(-(asfloat(r0.yz)));
	r0.yz = asint(asfloat(r0.yz) * float2(4, 4));
	r0.yz = (uint2)asfloat(r0.yz);
	r0.z = r0.z << 2;
	r0.y = r0.y + r0.z;
	r0.y = asint(0.0625 * icb[r0.y].x);
	r0.x = (asfloat(r0.x) >= asfloat(r0.y)) ? -1 : 0;
	r0.x = r0.x & 1065353216;
	r0.yz = asint(i.texcoord.xy * cb0[7].xy + cb0[7].zw);
	r1.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.x) * asfloat(r1.w) + -(cb0[17].w));
	r0.x = (asfloat(r0.x) < 0) ? -1 : 0;
	if (r0.x != 0) discard;
	r0.xy = asint(i.texcoord.xy * cb0[8].xy + cb0[8].zw);
	r0.x = asint(_Diffuse_Damaged.Sample(sampler__Diffuse_Damaged, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.xyz = asint(-(asfloat(r1.xyz)) + asfloat(r0.xyz));
	r2.xy = i.texcoord.xy * cb0[6].xy + cb0[6].zw;
	r2.x = _MetallicRSmoothnesA.Sample(sampler__MetallicRSmoothnesA, r2.xy);
	r2.yzw = float3(0, 0, 1);
	r0.w = (cb3[0].x < r2.y) ? -1 : 0;
	r0.w = r0.w & 1065353216;
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz) + asfloat(r1.xyz));
	r1.xyz = asint(asfloat(r0.xyz) * cb0[9].xyz);
	r0.xyz = asint(asfloat(r0.xyz) * cb0[9].xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991));
	r3.xy = asint(i.texcoord.xy * cb0[16].xy + cb0[16].zw);
	r3.x = asint(_MetallicRSmoothnesA_Damaged.Sample(sampler__MetallicRSmoothnesA_Damaged, asfloat(r3.xy)));
	r3.yzw = asint(float3(0, 0, 1));
	r3.xy = asint(-(r2.xw) + asfloat(r3.xw));
	r2.xy = asfloat(r0.ww) * asfloat(r3.xy) + r2.xw;
	r1.w = asint(-(r2.x) * 0.959999979 + 0.959999979);
	o.sv_target.xyz = asfloat(r1.www) * asfloat(r1.xyz);
	o.sv_target.w = 1;
	o.sv_target1.xyz = r2.xxx * asfloat(r0.xyz) + float3(0.0399999991, 0.0399999991, 0.0399999991);
	o.sv_target1.w = r2.y * cb0[17].x;
	r0.xy = asint(i.texcoord.xy * cb0[5].xy + cb0[5].zw);
	r1.x = asint(_Normal_Damaged.Sample(sampler__Normal_Damaged, asfloat(r0.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = asint(asfloat(r1.w) * asfloat(r1.x));
	r0.xy = asint(asfloat(r1.xy) * float2(2, 2) + float2(-1, -1));
	r1.x = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r1.x = asint(min(asfloat(r1.x), 1));
	r1.x = asint(-(asfloat(r1.x)) + 1);
	r0.z = asint(sqrt(asfloat(r1.x)));
	r1.xy = asint(i.texcoord.xy * cb0[4].xy + cb0[4].zw);
	r1.x = asint(_Normal.Sample(sampler__Normal, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = asint(asfloat(r1.w) * asfloat(r1.x));
	r1.xy = asint(asfloat(r1.xy) * float2(2, 2) + float2(-1, -1));
	r1.w = asint(dot(asfloat(r1.xy), asfloat(r1.xy)));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.z = asint(sqrt(asfloat(r1.w)));
	r0.xyz = asint(asfloat(r0.xyz) + -(asfloat(r1.xyz)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz) + asfloat(r1.xyz));
	r1.x = asint(dot(i.texcoord1.xyz, asfloat(r0.xyz)));
	r1.y = asint(dot(i.texcoord2.xyz, asfloat(r0.xyz)));
	r1.z = asint(dot(i.texcoord3.xyz, asfloat(r0.xyz)));
	r0.x = asint(dot(asfloat(r1.xyz), asfloat(r1.xyz)));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r0.xyz = asint(asfloat(r0.xxx) * asfloat(r1.xyz));
	o.sv_target2.xyz = asfloat(r0.xyz) * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target2.w = 1;
	r0.x = asint(i.texcoord1.w);
	r0.y = asint(i.texcoord2.w);
	r0.z = asint(i.texcoord3.w);
	r0.xyz = asint(-(asfloat(r0.xyz)) + cb1[4].xyz);
	r1.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r1.www));
	r0.x = asint(dot(asfloat(r1.xyz), asfloat(r0.xyz)));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.y = asint(asfloat(r0.x) * asfloat(r0.x));
	r0.y = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.x = asint(asfloat(r0.y) * asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * 0.5 + r2.z);
	r0.y = asint(i.texcoord2.w * cb2[5].z);
	r0.y = asint(cb2[4].z * i.texcoord1.w + asfloat(r0.y));
	r0.y = asint(cb2[6].z * i.texcoord3.w + asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) + cb2[7].z);
	r0.y = asint(cb1[0].y * cb0[15].x + asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * 1.57079637);
	r0.y = asint(sin(asfloat(r0.y)));
	r1.xyz = asint(-(cb0[13].xyz) + cb0[14].xyz);
	r1.xyz = asint(asfloat(r0.yyy) * asfloat(r1.xyz) + cb0[13].xyz);
	r0.y = asint(asfloat(r0.y) * 0.5 + 0.5);
	r1.xyz = asint(asfloat(r0.yyy) * asfloat(r1.xyz));
	r0.xyz = asint(asfloat(r0.xxx) * asfloat(r1.xyz));
	r0.xyz = asint(asfloat(r0.xyz) * cb0[15].yyy);
	r1.xy = asint(i.texcoord.xy * cb0[11].xy + cb0[11].zw);
	r1.x = asint(_Emission_Damaged.Sample(sampler__Emission_Damaged, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r2.xy = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r2.x = _Emission.Sample(sampler__Emission, r2.xy);
	r2.yzw = float3(0, 0, 1);
	r1.xyz = asint(asfloat(r1.xyz) + -(r2.xyz));
	r1.xyz = asint(asfloat(r0.www) * asfloat(r1.xyz) + r2.xyz);
	r0.xyz = asint(asfloat(r1.xyz) * cb0[12].xxx + asfloat(r0.xyz));
	o.sv_target3.xyz = exp2(-(asfloat(r0.xyz)));
	o.sv_target3.w = 1;

	return o;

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

Texture2D _Diffuse;

SamplerState sampler__Diffuse;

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
float4 _Diffuse_ST;
float4 _Dither;
float4 _Dissolve;
float4 _Cutoff;
float4 _ScreenParams;

static const float4 icb[16] =
{
	float4(1, 0, 0, 0),
	float4(9, 0, 0, 0),
	float4(3, 0, 0, 0),
	float4(11, 0, 0, 0),
	float4(13, 0, 0, 0),
	float4(5, 0, 0, 0),
	float4(15, 0, 0, 0),
	float4(7, 0, 0, 0),
	float4(4, 0, 0, 0),
	float4(12, 0, 0, 0),
	float4(2, 0, 0, 0),
	float4(10, 0, 0, 0),
	float4(16, 0, 0, 0),
	float4(8, 0, 0, 0),
	float4(14, 0, 0, 0),
	float4(6, 0, 0, 0),
};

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

	float4 t0 = i.position.x * cb3[0] + i.position.y * cb3[1] + i.position.z * cb3[2];
	float4 t1 = i.position.w * cb3[3] + t0;
	float3 t2 = cb1[0].xyz - t1.xyz * cb1[0].w;
	float4 t3 = t0 + cb3[3];
	float3 t4 = i.tangent.x * cb3[0].xyz + i.tangent.y * cb3[1].xyz + i.tangent.z * cb3[2].xyz;
	float t5 = dot(i.normal, cb3[6].xyz);
	float t6 = dot(i.normal, cb3[4].xyz);
	float t7 = dot(i.normal, cb3[5].xyz);
	float t8 = dot(normalize(float3(t6, t7, t5)), normalize(t2));
	float t9 = sqrt(1 - t8 * t8) * cb2[5].z;
	float3 t10 = cb2[5].z != 0 ? t1.xyz - t9 * normalize(float3(t6, t7, t5)) : t1.xyz;
	float4 t11 = t10.x * cb4[17] + t10.y * cb4[18] + t10.z * cb4[19];
	float t12 = i.tangent.w * cb3[9].w;
	float4 t13 = t1.w * cb4[20];
	float2 t14 = t11.zw + t13.zw;
	float t15 = t14.x + max(min(cb2[5].x / t14.y, 0), -1);
	float4 t16 = t3.x * cb4[17] + t3.y * cb4[18] + t3.z * cb4[19];
	float t17 = 0.5 * (t3.w * cb4[20].w + t16.w);
	float2 t18 = t3.w * cb4[20].xy + t16.xy;
	o.sv_position = float4(t11.xy + t13.xy, lerp(t15, min(t14.y, t15), cb2[5].y), t14.y);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = float4(0.5 * t18.x + t17, 0.5 * t18.y * cb0[5].x + t17, t3.w * cb4[20].zw + t16.zw);
	o.texcoord3 = float4(normalize(t4.xzy).x, t12 * (normalize(float3(t5, t6, t7)).z * normalize(t4.xzy).y - normalize(float3(t5, t6, t7)).x * normalize(t4.xzy).z), normalize(float3(t5, t6, t7)).y, i.position.w * cb3[3].x + t0.x);
	o.texcoord4 = float4(normalize(t4.xzy).z, t12 * (normalize(float3(t5, t6, t7)).x * normalize(t4.xzy).x - normalize(float3(t5, t6, t7)).y * normalize(t4.xzy).y), normalize(float3(t5, t6, t7)).z, i.position.w * cb3[3].y + t0.y);
	o.texcoord5 = float4(normalize(t4.xzy).y, t12 * (normalize(float3(t5, t6, t7)).y * normalize(t4.xzy).z - normalize(float3(t5, t6, t7)).z * normalize(t4.xzy).x), normalize(float3(t5, t6, t7)).x, i.position.w * cb3[3].z + t0.z);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[18];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = _Diffuse_ST;
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, _Dither.x, _Dissolve.x, _Cutoff.x);

float4 cb1[7];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	int4 r3;
	float3 r4;
	float3 r5;
	float4 r6;
	r0.xz = int2(0, 1065353216);
	r1.x = asint(i.texcoord3.w * cb0[17].y);
	r1.y = asint(i.texcoord5.w * cb0[17].y);
	r0.w = asint(dot(asfloat(r1.xy), float2(0.366025418, 0.366025418)));
	r1.zw = asint(asfloat(r0.ww) + asfloat(r1.xy));
	r1.zw = asint(floor(asfloat(r1.zw)));
	r2.xy = asfloat(r1.zw) * float2(0.00346020772, 0.00346020772);
	r2.xy = floor(r2.xy);
	r2.xy = -(r2.xy) * float2(289, 289) + asfloat(r1.zw);
	r1.xy = asint(-(asfloat(r1.zw)) + asfloat(r1.xy));
	r0.w = asint(dot(asfloat(r1.zw), float2(0.211324871, 0.211324871)));
	r1.xy = asint(asfloat(r0.ww) + asfloat(r1.xy));
	r0.w = (asfloat(r1.y) < asfloat(r1.x)) ? -1 : 0;
	r3 = (r0.w != 0) ? int4(1065353216, 0, -1082130432, -2147483648) : int4(0, 1065353216, -2147483648, -1082130432);
	r0.y = r3.y;
	r0.xyz = asint(asfloat(r0.xyz) + r2.yyy);
	r2.yzw = asfloat(r0.xyz) * float3(34, 34, 34) + float3(1, 1, 1);
	r0.xyz = asint(asfloat(r0.xyz) * r2.yzw);
	r2.yzw = asfloat(r0.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r2.yzw = floor(r2.yzw);
	r0.xyz = asint(-(r2.yzw) * float3(289, 289, 289) + asfloat(r0.xyz));
	r0.xyz = asint(r2.xxx + asfloat(r0.xyz));
	r2.xz = float2(0, 1);
	r2.y = asfloat(r3.x);
	r0.xyz = asint(asfloat(r0.xyz) + r2.xyz);
	r2.xyz = asfloat(r0.xyz) * float3(34, 34, 34) + float3(1, 1, 1);
	r0.xyz = asint(asfloat(r0.xyz) * r2.xyz);
	r2.xyz = asfloat(r0.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r2.xyz = floor(r2.xyz);
	r0.xyz = asint(-(r2.xyz) * float3(289, 289, 289) + asfloat(r0.xyz));
	r0.xyz = asint(asfloat(r0.xyz) * float3(0.0243902430, 0.0243902430, 0.0243902430));
	r0.xyz = asint(frac(asfloat(r0.xyz)));
	r2.xyz = asfloat(r0.xyz) * float3(2, 2, 2) + float3(-0.5, -0.5, -0.5);
	r0.xyz = asint(asfloat(r0.xyz) * float3(2, 2, 2) + float3(-1, -1, -1));
	r2.xyz = floor(r2.xyz);
	r2.xyz = asfloat(r0.xyz) + -(r2.xyz);
	r0.xyz = asint(abs(asfloat(r0.xyz)) + float3(-0.5, -0.5, -0.5));
	r4 = asfloat(r0.xyz) * asfloat(r0.xyz);
	r4 = r2.xyz * r2.xyz + r4.xyz;
	r4 = -(r4.xyz) * float3(0.853734732, 0.853734732, 0.853734732) + float3(1.79284286, 1.79284286, 1.79284286);
	r5.x = dot(asfloat(r1.xy), asfloat(r1.xy));
	r6 = asfloat(r1.xyxy) + float4(0.211324871, 0.211324871, -0.577350259, -0.577350259);
	r6.xy = asfloat(r3.zw) + r6.xy;
	r5.y = dot(r6.xy, r6.xy);
	r5.z = dot(r6.zw, r6.zw);
	r3.xyz = asint(-(r5.xyz) + float3(0.5, 0.5, 0.5));
	r3.xyz = asint(max(asfloat(r3.xyz), float3(0, 0, 0)));
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r3.xyz));
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r3.xyz));
	r3.xyz = asint(r4.xyz * asfloat(r3.xyz));
	r0.x = asint(asfloat(r1.y) * asfloat(r0.x));
	r0.yz = asint(asfloat(r0.yz) * r6.yw);
	r4.yz = r2.yz * r6.xz + asfloat(r0.yz);
	r4.x = r2.x * asfloat(r1.x) + asfloat(r0.x);
	r0.x = asint(dot(asfloat(r3.xyz), r4.xyz));
	r0.x = asint(saturate(asfloat(r0.x) * 130));
	r0.x = asint(cb0[17].z * 2 + asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) + -1);
	r0.yz = asint(i.texcoord2.xy / i.texcoord2.ww);
	r0.yz = asint(asfloat(r0.yz) * cb1[6].xy);
	r0.yz = asint(asfloat(r0.yz) * float2(0.25, 0.25));
	r1.xy = (asfloat(r0.yz) >= -(asfloat(r0.yz))) ? -1 : 0;
	r0.yz = asint(frac(abs(asfloat(r0.yz))));
	r0.yz = (r1.xy != 0) ? r0.yz : asint(-(asfloat(r0.yz)));
	r0.yz = asint(asfloat(r0.yz) * float2(4, 4));
	r0.yz = (uint2)asfloat(r0.yz);
	r0.z = r0.z << 2;
	r0.y = r0.y + r0.z;
	r0.y = asint(0.0625 * icb[r0.y].x);
	r0.x = (asfloat(r0.x) >= asfloat(r0.y)) ? -1 : 0;
	r0.x = r0.x & 1065353216;
	r0.yz = asint(i.texcoord1.xy * cb0[7].xy + cb0[7].zw);
	r1.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.x) * asfloat(r1.w) + -(cb0[17].w));
	r0.x = (asfloat(r0.x) < 0) ? -1 : 0;
	if (r0.x != 0) discard;
	o = float4(0, 0, 0, 0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
