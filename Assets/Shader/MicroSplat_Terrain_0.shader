Shader "MicroSplat/Terrain"
{
    Properties
{
		[HideInInspector] _Control0 ("Control0", 2D) = "red" {}
		[HideInInspector] _Control1 ("Control1", 2D) = "black" {}
		[NoScaleOffset] _Diffuse ("Diffuse Array", 2DArray) = "white" {}
		[NoScaleOffset] _NormalSAO ("Normal Array", 2DArray) = "bump" {}
		[NoScaleOffset] _PerTexProps ("Per Texture Properties", 2D) = "black" {}
		[HideInInspector] _TerrainHolesTexture ("Holes Map (RGB)", 2D) = "white" {}
		[HideInInspector] _PerPixelNormal ("Per Pixel Normal", 2D) = "bump" {}
		_Contrast ("Blend Contrast", Range(0.01, 0.99)) = 0.4
		_UVScale ("UV Scales", Vector) = (45,45,0,0)
		_MainTex ("Unity Bug", 2D) = "white" {}
		_TerrainHeightmapTexture ("", 2D) = "black" {}
		_TerrainNormalmapTexture ("", 2D) = "bump" {}
		_AlphaData ("Alpha Params", Vector) = (0,0,0,0)
		_TriplanarContrast ("Triplanar Contrast", Range(1, 8)) = 4
		_TriplanarUVScale ("Triplanar UV Scale", Vector) = (1,1,0,0)
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "False" "QUEUE" = "Geometry+100" "RenderType" = "Opaque" "SplatCount" = "8" "TerrainCompatible" = "true" }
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
	float4 texcoord : TEXCOORD;
	uint sv_instanceid : SV_InstanceID;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
	float4 texcoord8 : TEXCOORD8;
	float4 texcoord11 : TEXCOORD11;
	uint sv_instanceid : SV_InstanceID;
};

struct PS_IN
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
	float4 texcoord8 : TEXCOORD8;
	float4 texcoord11 : TEXCOORD11;
};

Texture2D _TerrainHeightmapTexture;
Texture2D _Control0;
Texture2D _Control1;
Texture2DArray _Diffuse;
Texture2DArray _NormalSAO;
Texture2D _PerTexProps;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__TerrainHeightmapTexture;
SamplerState sampler__Control0;
SamplerState sampler__Control1;
SamplerState sampler__Diffuse;
SamplerState sampler__NormalSAO;
SamplerState sampler__PerTexProps;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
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
float4 unity_BaseInstanceID;
float4 _LightColor0;
float4 _UVScale;
float4 _Contrast;
float4 _Control0_TexelSize;
float4 _PerTexProps_TexelSize;
float4 _AlphaData;
float4 _TriplanarContrast;
float4 _TriplanarUVScale;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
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
float4 cb0[18];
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
cb0[16] = _TerrainHeightmapRecipSize;
cb0[17] = _TerrainHeightmapScale;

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

float4 cb3[1];
cb3[0] = float4(unity_BaseInstanceID.x, 0.0, 0.0, 0.0);

float4 cb4[64];
cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
cb4[2] = float4(0.0, 0.0, 0.0, 0.0);
cb4[3] = float4(0.0, 0.0, 0.0, 0.0);
cb4[4] = float4(0.0, 0.0, 0.0, 0.0);
cb4[5] = float4(0.0, 0.0, 0.0, 0.0);
cb4[6] = float4(0.0, 0.0, 0.0, 0.0);
cb4[7] = float4(0.0, 0.0, 0.0, 0.0);
cb4[8] = float4(0.0, 0.0, 0.0, 0.0);
cb4[9] = float4(0.0, 0.0, 0.0, 0.0);
cb4[10] = float4(0.0, 0.0, 0.0, 0.0);
cb4[11] = float4(0.0, 0.0, 0.0, 0.0);
cb4[12] = float4(0.0, 0.0, 0.0, 0.0);
cb4[13] = float4(0.0, 0.0, 0.0, 0.0);
cb4[14] = float4(0.0, 0.0, 0.0, 0.0);
cb4[15] = float4(0.0, 0.0, 0.0, 0.0);
cb4[16] = float4(0.0, 0.0, 0.0, 0.0);
cb4[17] = float4(0.0, 0.0, 0.0, 0.0);
cb4[18] = float4(0.0, 0.0, 0.0, 0.0);
cb4[19] = float4(0.0, 0.0, 0.0, 0.0);
cb4[20] = float4(0.0, 0.0, 0.0, 0.0);
cb4[21] = float4(0.0, 0.0, 0.0, 0.0);
cb4[22] = float4(0.0, 0.0, 0.0, 0.0);
cb4[23] = float4(0.0, 0.0, 0.0, 0.0);
cb4[24] = float4(0.0, 0.0, 0.0, 0.0);
cb4[25] = float4(0.0, 0.0, 0.0, 0.0);
cb4[26] = float4(0.0, 0.0, 0.0, 0.0);
cb4[27] = float4(0.0, 0.0, 0.0, 0.0);
cb4[28] = float4(0.0, 0.0, 0.0, 0.0);
cb4[29] = float4(0.0, 0.0, 0.0, 0.0);
cb4[30] = float4(0.0, 0.0, 0.0, 0.0);
cb4[31] = float4(0.0, 0.0, 0.0, 0.0);
cb4[32] = float4(0.0, 0.0, 0.0, 0.0);
cb4[33] = float4(0.0, 0.0, 0.0, 0.0);
cb4[34] = float4(0.0, 0.0, 0.0, 0.0);
cb4[35] = float4(0.0, 0.0, 0.0, 0.0);
cb4[36] = float4(0.0, 0.0, 0.0, 0.0);
cb4[37] = float4(0.0, 0.0, 0.0, 0.0);
cb4[38] = float4(0.0, 0.0, 0.0, 0.0);
cb4[39] = float4(0.0, 0.0, 0.0, 0.0);
cb4[40] = float4(0.0, 0.0, 0.0, 0.0);
cb4[41] = float4(0.0, 0.0, 0.0, 0.0);
cb4[42] = float4(0.0, 0.0, 0.0, 0.0);
cb4[43] = float4(0.0, 0.0, 0.0, 0.0);
cb4[44] = float4(0.0, 0.0, 0.0, 0.0);
cb4[45] = float4(0.0, 0.0, 0.0, 0.0);
cb4[46] = float4(0.0, 0.0, 0.0, 0.0);
cb4[47] = float4(0.0, 0.0, 0.0, 0.0);
cb4[48] = float4(0.0, 0.0, 0.0, 0.0);
cb4[49] = float4(0.0, 0.0, 0.0, 0.0);
cb4[50] = float4(0.0, 0.0, 0.0, 0.0);
cb4[51] = float4(0.0, 0.0, 0.0, 0.0);
cb4[52] = float4(0.0, 0.0, 0.0, 0.0);
cb4[53] = float4(0.0, 0.0, 0.0, 0.0);
cb4[54] = float4(0.0, 0.0, 0.0, 0.0);
cb4[55] = float4(0.0, 0.0, 0.0, 0.0);
cb4[56] = float4(0.0, 0.0, 0.0, 0.0);
cb4[57] = float4(0.0, 0.0, 0.0, 0.0);
cb4[58] = float4(0.0, 0.0, 0.0, 0.0);
cb4[59] = float4(0.0, 0.0, 0.0, 0.0);
cb4[60] = float4(0.0, 0.0, 0.0, 0.0);
cb4[61] = float4(0.0, 0.0, 0.0, 0.0);
cb4[62] = float4(0.0, 0.0, 0.0, 0.0);
cb4[63] = float4(0.0, 0.0, 0.0, 0.0);


	VS_OUT o;

	int4 r0;
	float4 r1;
	r0.x = i.sv_instanceid + asint(cb3[0].x);
	r0.yz = asint(i.position.xy + cb4[r0.x].xy);
	r0.xy = asint(asfloat(r0.yz) * cb4[r0.x].zz);
	r0.zw = asint(asfloat(r0.xy) * cb0[16].zw);
	r0.xy = asint(asfloat(r0.xy) * cb0[17].xz);
	r1.xy = asfloat(r0.zw) / cb0[16].zw;
	o.texccoord3.xy = asfloat(r0.zw);
	r0.zw = asint(r1.xy + float2(0.5, 0.5));
	r0.zw = asint(asfloat(r0.zw) * cb0[16].xy);
	r1.x = _TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, asfloat(r0.zw), 0);
	r1.yzw = float3(0, 0, 1);
	r0.z = asint(r1.x * cb0[17].y);
	r1 = asfloat(r0.z) * cb1[1];
	r1 = cb1[0] * asfloat(r0.x) + r1;
	r0 = asint(cb1[2] * asfloat(r0.y) + r1);
	r1 = asfloat(r0) + cb1[3];
	o.texcoord = cb1[3].xyz * i.position.www + asfloat(r0.xyz);
	r0 = asint(r1.y * cb2[18]);
	r0 = asint(cb2[17] * r1.x + asfloat(r0));
	r0 = asint(cb2[19] * r1.z + asfloat(r0));
	o.sv_position = cb2[20] * r1.w + asfloat(r0);
	r0.x = asint(dot(cb1[1].xyz, cb1[1].xyz));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r0.xyz = asint(asfloat(r0.xxx) * cb1[1].xyz);
	o.texcoord1 = asfloat(r0.xyz);
	r1.xyz = asfloat(r0.zxy) * float3(0, 1, 0);
	o.texcoord2.xyz = asfloat(r0.yzx) * float3(1, 0, 0) + -(r1.xyz);
	o.texcoord2.w = -1;
	o.texccoord3.zw = i.texcoord.zw;
	o.texcoord8 = float4(0, 0, 0, 0);
	o.texcoord11 = float4(0, 0, 0, 0);
	o.sv_instanceid = i.sv_instanceid;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[13];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _UVScale;
cb0[7] = float4(_Contrast.x, 0.0, 0.0, 0.0);
cb0[8] = _Control0_TexelSize;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = _PerTexProps_TexelSize;
cb0[11] = float4(_AlphaData.x, _AlphaData.y, _TriplanarContrast.x, 0.0);
cb0[12] = _TriplanarUVScale;

float4 cb1[5];
cb1[0] = unity_SpecCube0_BoxMax;
cb1[1] = unity_SpecCube0_BoxMin;
cb1[2] = unity_SpecCube0_ProbePosition;
cb1[3] = unity_SpecCube0_HDR;
cb1[4] = unity_SpecCube1_BoxMax;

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
	int4 r5;
	int4 r6;
	int4 r7;
	int4 r8;
	int4 r9;
	int4 r10;
	int4 r11;
	int4 r12;
	float4 r13;
	int4 r14;
	float4 r15;
	float4 r16;
	float4 r17;
	int4 r18;
	int4 r19;
	float4 r20;
	int4 r21;
	int4 r22;
	int4 r23;
	int4 r24;
	int4 r25;
	int4 r26;
	int4 r27;
	int4 r28;
	int4 r29;
	int4 r30;
	float4 r31;
	float4 r32;
	float4 r33;
	float4 r34;
	float4 r35;
	float4 r36;
	float4 r37;
	float4 r38;
	int4 r39;
	int3 r40;
	int4 r41;
	int4 r42;
	int4 r43;
	int4 r44;
	int4 r45;
	int4 r46;
	float4 r47;
	float3 r48;
	r0.xyz = i.texcoord1.yzx * i.texcoord2.zxy;
	r0.xyz = i.texcoord2.yzx * i.texcoord1.zxy + -(r0.xyz);
	r0.xyz = r0.xyz * i.texcoord2.www;
	r1.xyz = asint(-(i.texcoord.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = r0.www * asfloat(r1.xyz);
	r3.xy = asint(cb0[8].zw + float2(-1, -1));
	r3.xy = asint(i.texccoord3.xy * asfloat(r3.xy) + float2(0.5, 0.5));
	r3.xy = asint(asfloat(r3.xy) * cb0[8].xy);
	r4.y = asint(_Control0.Sample(sampler__Control0, asfloat(r3.xy)).wxyz);
	r4.xzw = asint(float3(1, 0, 0));
	r3.y = asint(_Control1.Sample(sampler__Control1, asfloat(r3.xy)).wxyz);
	r3.xzw = asint(float3(1, 0, 0));
	r5.xy = asint(i.texccoord3.xy * cb0[6].xy + cb0[6].zw);
	r1.w = (asfloat(r4.y) >= 0) ? -1 : 0;
	r6.y = r4.y & r1.w;
	r6.zw = int2(0, 0);
	r7.x = r4.y;
	r7.yzw = int3(0, 0, 0);
	r8.z = r1.w & r7.x;
	r8.xyw = int3(0, 0, 0);
	r8.yz = (r1.ww != 0) ? r7.xw : r8.yz;
	r7 = (r1.w != 0) ? r7 : r8;
	r6.xy = (r1.ww != 0) ? int2(0, 0) : r6.yw;
	r8.y = 0;
	r9.xyz = (asfloat(r4.zzz) >= asfloat(r7.xyz)) ? -1 : 0;
	r1.w = (asfloat(r4.z) >= asfloat(r6.x)) ? -1 : 0;
	r10.x = r4.z;
	r10.zw = int2(1065353216, 0);
	r6.yw = (r1.ww != 0) ? r10.xz : r6.xy;
	r10.y = r7.z;
	r6.x = r10.y;
	r6 = (r9.z != 0) ? r10.yxzw : r6.yxzw;
	r8.xzw = r6.xzw;
	r8 = (r9.y != 0) ? r10.yzww : r8;
	r6.x = r10.x;
	r6.z = r7.y;
	r7.yz = (r9.yy != 0) ? r6.xz : r6.zy;
	r6.y = r7.x;
	r6.w = 1065353216;
	r6 = (r9.x != 0) ? r6.xwyz : r7.xwyz;
	r7 = (r9.x != 0) ? r10.ywww : r8.xzyw;
	r8.xyz = (asfloat(r4.www) >= asfloat(r6.xzw)) ? -1 : 0;
	r1.w = (asfloat(r4.w) >= asfloat(r7.x)) ? -1 : 0;
	r9.x = r4.w;
	r9.z = 1073741824;
	r10.yw = (r1.ww != 0) ? r9.xz : r7.xw;
	r9.y = r6.w;
	r9.w = r7.y;
	r10.xz = r9.yw;
	r10 = (r8.z != 0) ? r9.yxzw : r10.yxzw;
	r7.xyw = r9.yzw;
	r11.xzw = r10.xzw;
	r11.y = r7.z;
	r11 = (r8.y != 0) ? r7 : r11;
	r10.x = r9.x;
	r10.z = r6.z;
	r6.zw = (r8.yy != 0) ? r10.xz : r10.zy;
	r10.y = r6.x;
	r10.w = 1073741824;
	r9 = (r8.x != 0) ? r10.xwyz : r6;
	r6.xzw = r7.xzw;
	r6 = (r8.x != 0) ? r6.xzyw : r11.xzyw;
	r7.xyz = (asfloat(r4.xxx) >= asfloat(r9.xzw)) ? -1 : 0;
	r1.w = (asfloat(r4.x) >= asfloat(r6.x)) ? -1 : 0;
	r4.z = 1077936128;
	r8.yw = (r1.ww != 0) ? r4.xz : r6.xw;
	r4.y = r9.w;
	r4.w = r6.y;
	r8.xz = r4.yw;
	r8 = (r7.z != 0) ? r4.yxzw : r8.yxzw;
	r6.xyw = r4.yzw;
	r10.xzw = r8.xzw;
	r10.y = r6.z;
	r10 = (r7.y != 0) ? r6 : r10;
	r8.x = r4.x;
	r8.z = r9.z;
	r9.zw = (r7.yy != 0) ? r8.xz : r8.zy;
	r8.y = r9.x;
	r8.w = 1077936128;
	r4 = (r7.x != 0) ? r8.xwyz : r9;
	r9.xzw = r6.xzw;
	r6 = (r7.x != 0) ? r9.xzyw : r10.xzyw;
	r7.xyz = (asfloat(r3.yyy) >= asfloat(r4.xzw)) ? -1 : 0;
	r1.w = (asfloat(r3.y) >= asfloat(r6.x)) ? -1 : 0;
	r8.x = r3.y;
	r8.z = 1082130432;
	r9.yw = (r1.ww != 0) ? r8.xz : r6.xw;
	r8.y = r4.w;
	r8.w = r6.y;
	r9.xz = r8.yw;
	r9 = (r7.z != 0) ? r8.yxzw : r9.yxzw;
	r6.xyw = r8.yzw;
	r10.xzw = r9.xzw;
	r10.y = r6.z;
	r10 = (r7.y != 0) ? r6 : r10;
	r9.x = r8.x;
	r9.z = r4.z;
	r4.zw = (r7.yy != 0) ? r9.xz : r9.zy;
	r9.y = r4.x;
	r9.w = 1082130432;
	r8 = (r7.x != 0) ? r9.xwyz : r4;
	r4.xzw = r6.xzw;
	r4 = (r7.x != 0) ? r4.xzyw : r10.xzyw;
	r6.xyz = (asfloat(r3.zzz) >= asfloat(r8.xzw)) ? -1 : 0;
	r1.w = (asfloat(r3.z) >= asfloat(r4.x)) ? -1 : 0;
	r7.x = r3.z;
	r7.z = 1084227584;
	r9.yw = (r1.ww != 0) ? r7.xz : r4.xw;
	r7.y = r8.w;
	r7.w = r4.y;
	r9.xz = r7.yw;
	r9 = (r6.z != 0) ? r7.yxzw : r9.yxzw;
	r4.xyw = r7.yzw;
	r10.xzw = r9.xzw;
	r10.y = r4.z;
	r10 = (r6.y != 0) ? r4 : r10;
	r9.x = r7.x;
	r9.z = r8.z;
	r8.zw = (r6.yy != 0) ? r9.xz : r9.zy;
	r9.y = r8.x;
	r9.w = 1084227584;
	r7 = (r6.x != 0) ? r9.xwyz : r8;
	r8.xzw = r4.xzw;
	r4 = (r6.x != 0) ? r8.xzyw : r10.xzyw;
	r6.xyz = (asfloat(r3.www) >= asfloat(r7.xzw)) ? -1 : 0;
	r1.w = (asfloat(r3.w) >= asfloat(r4.x)) ? -1 : 0;
	r8.x = r3.w;
	r8.z = 1086324736;
	r9.yw = (r1.ww != 0) ? r8.xz : r4.xw;
	r8.y = r7.w;
	r8.w = r4.y;
	r9.xz = r8.yw;
	r9 = (r6.z != 0) ? r8.yxzw : r9.yxzw;
	r4.xyw = r8.yzw;
	r10.xzw = r9.xzw;
	r10.y = r4.z;
	r10 = (r6.y != 0) ? r4 : r10;
	r9.x = r8.x;
	r9.z = r7.z;
	r7.zw = (r6.yy != 0) ? r9.xz : r9.zy;
	r9.y = r7.x;
	r9.w = 1086324736;
	r8 = (r6.x != 0) ? r9.xwyz : r7;
	r7.xzw = r4.xzw;
	r4 = (r6.x != 0) ? r7 : r10;
	r6.xyz = (asfloat(r3.xxx) >= asfloat(r8.xzw)) ? -1 : 0;
	r1.w = (asfloat(r3.x) >= asfloat(r4.x)) ? -1 : 0;
	r3.z = 1088421888;
	r7.yw = (r1.ww != 0) ? r3.xz : r4.xw;
	r3.y = r8.w;
	r3.w = r4.z;
	r7.xz = r3.yw;
	r7 = (r6.z != 0) ? r3 : r7;
	r9.xw = r3.xy;
	r9.yz = r8.xz;
	r10.xy = r9.yz;
	r10.zw = r7.xy;
	r10.yzw = (r6.yyy != 0) ? r9.xzw : r10.yzw;
	r8.xw = r3.zw;
	r8.z = r4.y;
	r7.y = r8.z;
	r3.yzw = (r6.yyy != 0) ? r8.xzw : r7.yzw;
	r3.x = r8.y;
	r3 = (r6.x != 0) ? r8 : r3;
	r4 = (r6.x != 0) ? r9 : r10;
	r1.w = (0 >= asfloat(r4.x)) ? -1 : 0;
	r4 = (r1.w != 0) ? int4(1065353216, 0, 0, 0) : r4;
	r1.w = asint(dot(asfloat(r4), asfloat(r4)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r4 = asint(asfloat(r1.w) * asfloat(r4));
	r1.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r6 = asint(asfloat(r1.w) * i.texcoord1.xyzz);
	r7.xyz = asint(log2(abs(asfloat(r6.xyw))));
	r7.xyz = asint(asfloat(r7.xyz) * abs(cb0[11].xxx));
	r7.xyz = asint(exp2(asfloat(r7.xyz)));
	r1.w = asint(asfloat(r7.y) + asfloat(r7.x));
	r1.w = asint(asfloat(r7.z) + asfloat(r1.w));
	r1.w = asint(max(asfloat(r1.w), 0.00100000005));
	r1.w = asint(1 / asfloat(r1.w));
	r7.xyz = asint(asfloat(r1.www) * asfloat(r7.xyz));
	r6 = (asfloat(r6) < float4(0, 0, 0, 0)) ? -1 : 0;
	r6 = (r6 != 0) ? int4(-1082130432, -1082130432, 1065353216, -1082130432) : int4(1065353216, 1065353216, -1082130432, 1065353216);
	r8.xy = asint(cb0[12].xy * float2(0.100000001, 0.100000001));
	r8.zw = asint(i.texcoord.xz * float2(-1, 1));
	r9.yz = asint(asfloat(r8.zw) * asfloat(r8.xy) + cb0[12].zw);
	r8 = asint(i.texcoord.zxyy * asfloat(r8.xxyy) + cb0[12].zzww);
	r9.x = asint(asfloat(r6.y) * asfloat(r9.y));
	r8.xy = asint(asfloat(r6.xz) * asfloat(r8.xy));
	r10.xy = asint(ddx(asfloat(r8.xz)));
	r10.zw = asint(ddy(asfloat(r8.xz)));
	r11.xy = asint(ddx(asfloat(r9.xz)));
	r11.zw = asint(ddy(asfloat(r9.xz)));
	r12.xy = asint(ddx(asfloat(r8.yw)));
	r12.zw = asint(ddy(asfloat(r8.yw)));
	r13 = asfloat(r3.xywz) * cb0[10].x;
	r14.x = asint(r13.x);
	r14.yzw = asint(cb0[10].yyy * float3(0.5, 9.5, 1.5));
	r15.x = _PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r14.xy), 0);
	r15.yzw = float3(0, 0, 1);
	r16.z = r13.y;
	r16.xw = cb0[10].yy * float2(0.5, 1.5);
	r17.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r16.zx, 0);
	r17.yzw = float3(0, 0, 1);
	r18.x = asint(r13.w);
	r18.yw = asint(cb0[10].yy * float2(0.5, 1.5));
	r19.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r18.xy), 0));
	r19.yzw = asint(float3(0, 0, 1));
	r13.xw = cb0[10].yy * float2(0.5, 1.5);
	r20.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r13.zx, 0);
	r20.yzw = float3(0, 0, 1);
	r21.xy = asint(asfloat(r8.xz) * r15.xy + r15.zw);
	r22.xy = asint(asfloat(r9.xz) * r15.xy + r15.zw);
	r23.xy = asint(asfloat(r8.yw) * r15.xy + r15.zw);
	r24.xy = asint(asfloat(r8.xz) * r17.xy + r17.zw);
	r25.xy = asint(asfloat(r9.xz) * r17.xy + r17.zw);
	r26.xy = asint(asfloat(r8.yw) * r17.xy + r17.zw);
	r27.xy = asint(asfloat(r8.xz) * asfloat(r19.xy) + asfloat(r19.zw));
	r28.xy = asint(asfloat(r9.xz) * asfloat(r19.xy) + asfloat(r19.zw));
	r29.xy = asint(asfloat(r8.yw) * asfloat(r19.xy) + asfloat(r19.zw));
	r30.xy = asint(asfloat(r8.xz) * r20.xy + r20.zw);
	r9.xy = asint(asfloat(r9.xz) * r20.xy + r20.zw);
	r8.xy = asint(asfloat(r8.yw) * r20.xy + r20.zw);
	r31 = asfloat(r10) * r15.xyxy;
	r32 = asfloat(r10) * r17.xyxy;
	r33 = asfloat(r4.y) * r32;
	r33 = r31 * asfloat(r4.x) + r33;
	r34 = asfloat(r10) * asfloat(r19.xyxy);
	r33 = r34 * asfloat(r4.z) + r33;
	r10 = asint(asfloat(r10) * r20.xyxy);
	r33 = asfloat(r10) * asfloat(r4.w) + r33;
	r35 = asfloat(r11) * r15.xyxy;
	r36 = asfloat(r11) * r17.xyxy;
	r37 = asfloat(r4.y) * r36;
	r37 = r35 * asfloat(r4.x) + r37;
	r38 = asfloat(r11) * asfloat(r19.xyxy);
	r37 = r38 * asfloat(r4.z) + r37;
	r11 = asint(asfloat(r11) * r20.xyxy);
	r37 = asfloat(r11) * asfloat(r4.w) + r37;
	r15 = asfloat(r12) * r15.xyxy;
	r17 = asfloat(r12) * r17.xyxy;
	r39 = asint(asfloat(r4.y) * r17);
	r39 = asint(r15 * asfloat(r4.x) + asfloat(r39));
	r19 = asint(asfloat(r12) * asfloat(r19.xyxy));
	r39 = asint(asfloat(r19) * asfloat(r4.z) + asfloat(r39));
	r12 = asint(asfloat(r12) * r20.xyxy);
	r20 = asfloat(r12) * asfloat(r4.w) + asfloat(r39);
	r39.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r14.xz), 0));
	r39.yzw = asint(float3(0, 0, 1));
	r14.yz = (float2(0.660000026, 0.330000013) < asfloat(r39.xx)) ? -1 : 0;
	r1.w = asint(asfloat(r7.z) + asfloat(r7.x));
	r1.w = asint(max(asfloat(r1.w), 0.00100000005));
	r1.w = asint(1 / asfloat(r1.w));
	r39.xz = asint(asfloat(r1.ww) * asfloat(r7.xz));
	r39.y = 0;
	r40 = (r14.zzz != 0) ? r39.xyz : r7.xyz;
	r40 = (r14.yyy != 0) ? int3(0, 1065353216, 0) : r40.xyz;
	r41.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r40.xyz)) ? -1 : 0;
	if (r41.x != 0) {
		r21.z = r3.x;
		r42.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r21.xyz), r33.xyx, r33.zwz));
		r42.yzw = asint(float3(0, 0, 1));
	} else {
		r42 = int4(0, 0, 0, 0);
	}
	if (r41.y != 0) {
		r22.z = r3.x;
		r43.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r22.xyz), r37.xyx, r37.zwz));
		r43.yzw = asint(float3(0, 0, 1));
	} else {
		r43 = int4(0, 0, 0, 0);
	}
	if (r41.z != 0) {
		r23.z = r3.x;
		r41.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r23.xyz), r20.xyx, r20.zwz));
		r41.yzw = asint(float3(0, 0, 1));
	} else {
		r41 = int4(0, 0, 0, 0);
	}
	r1.w = asint(dot(asfloat(r40.xyz), float3(1, 1, 1)));
	r40 = asint(asfloat(r40.xyz) / asfloat(r1.www));
	r44.x = r42.w;
	r44.y = r43.w;
	r44.z = r41.w;
	r40 = asint(asfloat(r40.xyz) * float3(3, 3, 3) + asfloat(r44.xyz));
	r1.w = asint(max(asfloat(r40.y), asfloat(r40.x)));
	r1.w = asint(max(asfloat(r40.z), asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) + -(cb0[7].x));
	r40 = asint(-(asfloat(r1.www)) + asfloat(r40.xyz));
	r40 = asint(max(asfloat(r40.xyz), float3(0, 0, 0)));
	r1.w = asint(dot(asfloat(r40.xyz), float3(1, 1, 1)));
	r40 = asint(asfloat(r40.xyz) / asfloat(r1.www));
	r43 = asint(asfloat(r40.y) * asfloat(r43));
	r42 = asint(asfloat(r42) * asfloat(r40.x) + asfloat(r43));
	r41 = asint(asfloat(r41) * asfloat(r40.z) + asfloat(r42));
	r42.xyz = (float3(0, 0, 0) < asfloat(r4.yzw)) ? -1 : 0;
	if (r42.x != 0) {
		r16.y = cb0[10].y * 9.5;
		r43.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r16.zy, 0));
		r43.yzw = asint(float3(0, 0, 1));
		r14.yz = (float2(0.660000026, 0.330000013) < asfloat(r43.xx)) ? -1 : 0;
		r43.xyz = (r14.zzz != 0) ? r39.xyz : r7.xyz;
		r43.xyz = (r14.yyy != 0) ? int3(0, 1065353216, 0) : r43.xyz;
		r44.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r43.xyz)) ? -1 : 0;
		if (r44.x != 0) {
			r24.z = r3.y;
			r45.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r24.xyz), r33.xyx, r33.zwz));
			r45.yzw = asint(float3(0, 0, 1));
		} else {
			r45 = int4(0, 0, 0, 0);
		}
		if (r44.y != 0) {
			r25.z = r3.y;
			r46.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r25.xyz), r37.xyx, r37.zwz));
			r46.yzw = asint(float3(0, 0, 1));
		} else {
			r46 = int4(0, 0, 0, 0);
		}
		if (r44.z != 0) {
			r26.z = r3.y;
			r44.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r26.xyz), r20.xyx, r20.zwz));
			r44.yzw = asint(float3(0, 0, 1));
		} else {
			r44 = int4(0, 0, 0, 0);
		}
		r1.w = asint(dot(asfloat(r43.xyz), float3(1, 1, 1)));
		r43.xyz = asint(asfloat(r43.xyz) / asfloat(r1.www));
		r47.x = asfloat(r45.w);
		r47.y = asfloat(r46.w);
		r47.z = asfloat(r44.w);
		r43.xyz = asint(asfloat(r43.xyz) * float3(3, 3, 3) + r47.xyz);
		r1.w = asint(max(asfloat(r43.y), asfloat(r43.x)));
		r1.w = asint(max(asfloat(r43.z), asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) + -(cb0[7].x));
		r43.xyz = asint(-(asfloat(r1.www)) + asfloat(r43.xyz));
		r43.xyz = asint(max(asfloat(r43.xyz), float3(0, 0, 0)));
		r1.w = asint(dot(asfloat(r43.xyz), float3(1, 1, 1)));
		r43.xyz = asint(asfloat(r43.xyz) / asfloat(r1.www));
		r46 = asint(asfloat(r43.y) * asfloat(r46));
		r45 = asint(asfloat(r45) * asfloat(r43.x) + asfloat(r46));
		r44 = asint(asfloat(r44) * asfloat(r43.z) + asfloat(r45));
	} else {
		r43.xyz = r7.xyz;
		r44 = int4(0, 0, 0, 0);
	}
	if (r42.y != 0) {
		r18.z = asint(cb0[10].y * 9.5);
		r45.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r18.xz), 0));
		r45.yzw = asint(float3(0, 0, 1));
		r14.yz = (float2(0.660000026, 0.330000013) < asfloat(r45.xx)) ? -1 : 0;
		r42.xyw = (r14.zzz != 0) ? r39.xyz : r7.xyz;
		r42.xyw = (r14.yyy != 0) ? int3(0, 1065353216, 0) : r42.xyw;
		r45.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r42.xyw)) ? -1 : 0;
		if (r45.x != 0) {
			r27.z = r3.z;
			r46.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r27.xyz), r33.xyx, r33.zwz));
			r46.yzw = asint(float3(0, 0, 1));
		} else {
			r46 = int4(0, 0, 0, 0);
		}
		if (r45.y != 0) {
			r28.z = r3.z;
			r47.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r28.xyz), r37.xyx, r37.zwz);
			r47.yzw = float3(0, 0, 1);
		} else {
			r47 = float4(0, 0, 0, 0);
		}
		if (r45.z != 0) {
			r29.z = r3.z;
			r45.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r29.xyz), r20.xyx, r20.zwz));
			r45.yzw = asint(float3(0, 0, 1));
		} else {
			r45 = int4(0, 0, 0, 0);
		}
		r1.w = asint(dot(asfloat(r42.xyw), float3(1, 1, 1)));
		r42.xyw = asint(asfloat(r42.xyw) / asfloat(r1.www));
		r48.x = asfloat(r46.w);
		r48.y = r47.w;
		r48.z = asfloat(r45.w);
		r42.xyw = asint(asfloat(r42.xyw) * float3(3, 3, 3) + r48.xyz);
		r1.w = asint(max(asfloat(r42.y), asfloat(r42.x)));
		r1.w = asint(max(asfloat(r42.w), asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) + -(cb0[7].x));
		r42.xyw = asint(-(asfloat(r1.www)) + asfloat(r42.xyw));
		r42.xyw = asint(max(asfloat(r42.xyw), float3(0, 0, 0)));
		r1.w = asint(dot(asfloat(r42.xyw), float3(1, 1, 1)));
		r42.xyw = asint(asfloat(r42.xyw) / asfloat(r1.www));
		r47 = asfloat(r42.y) * r47;
		r46 = asint(asfloat(r46) * asfloat(r42.x) + r47);
		r45 = asint(asfloat(r45) * asfloat(r42.w) + asfloat(r46));
	} else {
		r42.xyw = r7.xyz;
		r45 = int4(0, 0, 0, 0);
	}
	if (r42.z != 0) {
		r13.y = cb0[10].y * 9.5;
		r46.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r13.zy, 0));
		r46.yzw = asint(float3(0, 0, 1));
		r14.yz = (float2(0.660000026, 0.330000013) < asfloat(r46.xx)) ? -1 : 0;
		r39.xyz = (r14.zzz != 0) ? r39.xyz : r7.xyz;
		r39.xyz = (r14.yyy != 0) ? int3(0, 1065353216, 0) : r39.xyz;
		r46.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r39.xyz)) ? -1 : 0;
		if (r46.x != 0) {
			r30.z = r3.w;
			r33.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r30.xyz), r33.xyx, r33.zwz);
			r33.yzw = float3(0, 0, 1);
		} else {
			r33 = float4(0, 0, 0, 0);
		}
		if (r46.y != 0) {
			r9.z = r3.w;
			r37.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r9.xyz), r37.xyx, r37.zwz);
			r37.yzw = float3(0, 0, 1);
		} else {
			r37 = float4(0, 0, 0, 0);
		}
		if (r46.z != 0) {
			r8.z = r3.w;
			r20.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r8.xyz), r20.xyx, r20.zwz);
			r20.yzw = float3(0, 0, 1);
		} else {
			r20 = float4(0, 0, 0, 0);
		}
		r1.w = asint(dot(asfloat(r39.xyz), float3(1, 1, 1)));
		r39.xyz = asint(asfloat(r39.xyz) / asfloat(r1.www));
		r46.x = asint(r33.w);
		r46.y = asint(r37.w);
		r46.z = asint(r20.w);
		r39.xyz = asint(asfloat(r39.xyz) * float3(3, 3, 3) + asfloat(r46.xyz));
		r1.w = asint(max(asfloat(r39.y), asfloat(r39.x)));
		r1.w = asint(max(asfloat(r39.z), asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) + -(cb0[7].x));
		r39.xyz = asint(-(asfloat(r1.www)) + asfloat(r39.xyz));
		r39.xyz = asint(max(asfloat(r39.xyz), float3(0, 0, 0)));
		r1.w = asint(dot(asfloat(r39.xyz), float3(1, 1, 1)));
		r7.xyz = asint(asfloat(r39.xyz) / asfloat(r1.www));
		r37 = asfloat(r7.y) * r37;
		r33 = r33 * asfloat(r7.x) + r37;
		r20 = r20 * asfloat(r7.z) + r33;
	} else {
		r20 = float4(0, 0, 0, 0);
	}
	r33.x = _PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r14.xw), 0);
	r33.yzw = float3(0, 0, 1);
	r37.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r16.zw, 0);
	r37.yzw = float3(0, 0, 1);
	r39.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r18.xw), 0));
	r39.yzw = asint(float3(0, 0, 1));
	r46.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r13.zw, 0));
	r46.yzw = asint(float3(0, 0, 1));
	r46.x = asint(r33.w);
	r46.y = asint(r37.w);
	r46.z = r39.w;
	r33 = asfloat(r46) + cb0[7].x;
	r33 = max(r33, float4(0.0000999999975, 0.0000999999975, 0.0000999999975, 0.0000999999975));
	r33 = min(r33, float4(1, 1, 1, 1));
	r1.w = asint(dot(r33, asfloat(r4)));
	r2.w = max(asfloat(r41.w), 0.00100000005);
	r33.x = r2.w * asfloat(r4.x);
	r2.w = max(asfloat(r44.w), 0.00100000005);
	r33.y = r2.w * asfloat(r4.y);
	r2.w = max(asfloat(r45.w), 0.00100000005);
	r33.z = r2.w * asfloat(r4.z);
	r2.w = max(r20.w, 0.00100000005);
	r33.w = r2.w * asfloat(r4.w);
	r2.w = max(r33.z, r33.y);
	r2.w = max(r2.w, r33.x);
	r2.w = max(r33.w, r2.w);
	r1.w = asint(asfloat(r1.w) * r2.w);
	r1.w = asint(max(asfloat(r1.w), 0.0000999999975));
	r2.w = -(asfloat(r1.w)) + r2.w;
	r1.w = asint(1 / asfloat(r1.w));
	r4 = asint(-(r2.w) + r33);
	r4 = asint(saturate(asfloat(r1.w) * asfloat(r4)));
	r1.w = asint(asfloat(r4.y) + asfloat(r4.x));
	r1.w = asint(asfloat(r4.z) + asfloat(r1.w));
	r1.w = asint(asfloat(r4.w) + asfloat(r1.w));
	r1.w = asint(max(asfloat(r1.w), 0.00100000005));
	r1.w = asint(1 / asfloat(r1.w));
	r4 = asint(asfloat(r1.w) * asfloat(r4));
	r32 = asfloat(r4.y) * r32;
	r31 = r31 * asfloat(r4.x) + r32;
	r31 = r34 * asfloat(r4.z) + r31;
	r10 = asint(asfloat(r10) * asfloat(r4.w) + r31);
	r31 = asfloat(r4.y) * r36;
	r31 = r35 * asfloat(r4.x) + r31;
	r31 = r38 * asfloat(r4.z) + r31;
	r11 = asint(asfloat(r11) * asfloat(r4.w) + r31);
	r17 = asfloat(r4.y) * r17;
	r15 = r15 * asfloat(r4.x) + r17;
	r15 = asfloat(r19) * asfloat(r4.z) + r15;
	r12 = asint(asfloat(r12) * asfloat(r4.w) + r15);
	r14.yzw = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r40.xyz)) ? -1 : 0;
	if (r14.y != 0) {
		r21.w = r3.x;
		r15.z = _NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r21.xyw), asfloat(r10.xyx), asfloat(r10.zwz)).wyxz;
		r15.xyw = float3(1, 0, 0);
	} else {
		r15 = float4(0.5, 0.5, 0, 1);
	}
	if (r14.z != 0) {
		r22.w = r3.x;
		r17.z = _NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r22.xyw), asfloat(r11.xyx), asfloat(r11.zwz)).wyxz;
		r17.xyw = float3(1, 0, 0);
	} else {
		r17 = float4(0.5, 0.5, 0, 1);
	}
	if (r14.w != 0) {
		r23.w = r3.x;
		r19.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r23.xyw), asfloat(r12.xyx), asfloat(r12.zwz)).wyxz);
		r19.xyw = asint(float3(1, 0, 0));
	} else {
		r19 = int4(1056964608, 1056964608, 0, 1065353216);
	}
	r21.yz = asint(r15.xy * float2(2, 2) + float2(-1, -1));
	r22.yz = asint(r17.xy * float2(2, 2) + float2(-1, -1));
	r23.yz = asint(asfloat(r19.xy) * float2(2, 2) + float2(-1, -1));
	r21.x = asint(asfloat(r6.x) * asfloat(r21.y));
	r22.x = asint(asfloat(r6.y) * asfloat(r22.y));
	r23.x = asint(asfloat(r6.z) * asfloat(r23.y));
	r14.yz = asint(i.texcoord1.zy);
	r14.w = asint(abs(i.texcoord1.x));
	r14.yzw = asint(asfloat(r14.yzw) + float3(0, 0, 1));
	r18.yz = asint(-(asfloat(r21.xz)));
	r18.w = 1065353216;
	r1.w = asint(dot(asfloat(r14.yzw), asfloat(r18.yzw)));
	r21.xyz = asint(asfloat(r1.www) * asfloat(r14.yzw));
	r21.xyz = asint(asfloat(r21.xyz) / asfloat(r14.www));
	r21.yzw = asint(-(asfloat(r18.yzw)) + asfloat(r21.xyz));
	r31.xy = i.texcoord1.xz;
	r31.z = abs(i.texcoord1.y);
	r18.yzw = asint(r31.xyz + float3(0, 0, 1));
	r22.xy = asint(asfloat(r22.xz) * float2(1, -1));
	r22.z = 1065353216;
	r1.w = asint(dot(asfloat(r18.yzw), asfloat(r22.xyz)));
	r31.xyz = asfloat(r1.www) * asfloat(r18.yzw);
	r31.xyz = r31.xyz / asfloat(r18.www);
	r22.xyz = asint(-(asfloat(r22.xyz)) + r31.xyz);
	r31.xy = i.texcoord1.xy;
	r31.z = abs(i.texcoord1.z);
	r31.xyz = r31.xyz + float3(0, 0, 1);
	r23.xy = asint(-(asfloat(r23.xz)));
	r23.z = 1065353216;
	r1.w = asint(dot(r31.xyz, asfloat(r23.xyz)));
	r32.xyz = asfloat(r1.www) * r31.xyz;
	r32.xyz = r32.xyz / r31.zzz;
	r23.xyz = asint(-(asfloat(r23.xyz)) + r32.xyz);
	r21.x = asint(asfloat(r6.x) * asfloat(r21.w));
	r22.w = asint(asfloat(r6.y) * asfloat(r22.z));
	r23.w = asint(asfloat(r6.w) * asfloat(r23.z));
	r22.xyz = asint(asfloat(r40.yyy) * asfloat(r22.xwy));
	r21.xyz = asint(asfloat(r21.xzy) * asfloat(r40.xxx) + asfloat(r22.xyz));
	r21.xyz = asint(asfloat(r23.xyw) * asfloat(r40.zzz) + asfloat(r21.xyz));
	r15.x = dot(i.texcoord2.xyz, asfloat(r21.xyz));
	r15.y = dot(-(r0.xyz), asfloat(r21.xyz));
	r17.xy = asfloat(r40.yy) * r17.zw;
	r15.zw = r15.zw * asfloat(r40.xx) + r17.xy;
	r17.zw = asfloat(r19.zw) * asfloat(r40.zz) + r15.zw;
	r19.xyz = (float3(0, 0, 0) < asfloat(r4.yzw)) ? -1 : 0;
	if (r19.x != 0) {
		r21.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r43.xyz)) ? -1 : 0;
		if (r21.x != 0) {
			r24.w = r3.y;
			r22.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r24.xyw), asfloat(r10.xyx), asfloat(r10.zwz)).wyxz);
			r22.xyw = asint(float3(1, 0, 0));
		} else {
			r22 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r21.y != 0) {
			r25.w = r3.y;
			r23.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r25.xyw), asfloat(r11.xyx), asfloat(r11.zwz)).wyxz);
			r23.xyw = asint(float3(1, 0, 0));
		} else {
			r23 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r21.z != 0) {
			r26.w = r3.y;
			r21.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r26.xyw), asfloat(r12.xyx), asfloat(r12.zwz)).wyxz);
			r21.xyw = asint(float3(1, 0, 0));
		} else {
			r21 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		r24.yz = asint(asfloat(r22.xy) * float2(2, 2) + float2(-1, -1));
		r25.yz = asint(asfloat(r23.xy) * float2(2, 2) + float2(-1, -1));
		r26.yz = asint(asfloat(r21.xy) * float2(2, 2) + float2(-1, -1));
		r24.x = asint(asfloat(r6.x) * asfloat(r24.y));
		r25.x = asint(asfloat(r6.y) * asfloat(r25.y));
		r26.x = asint(asfloat(r6.z) * asfloat(r26.y));
		r24.yz = asint(-(asfloat(r24.xz)));
		r24.w = 1065353216;
		r1.w = asint(dot(asfloat(r14.yzw), asfloat(r24.yzw)));
		r32.xyz = asfloat(r1.www) * asfloat(r14.yzw);
		r32.xyz = r32.xyz / asfloat(r14.www);
		r24.yzw = asint(-(asfloat(r24.yzw)) + r32.xyz);
		r25.xy = asint(asfloat(r25.xz) * float2(1, -1));
		r25.z = 1065353216;
		r1.w = asint(dot(asfloat(r18.yzw), asfloat(r25.xyz)));
		r32.xyz = asfloat(r1.www) * asfloat(r18.yzw);
		r32.xyz = r32.xyz / asfloat(r18.www);
		r25.xyz = asint(-(asfloat(r25.xyz)) + r32.xyz);
		r26.xy = asint(-(asfloat(r26.xz)));
		r26.z = 1065353216;
		r1.w = asint(dot(r31.xyz, asfloat(r26.xyz)));
		r32.xyz = asfloat(r1.www) * r31.xyz;
		r32.xyz = r32.xyz / r31.zzz;
		r26.xyz = asint(-(asfloat(r26.xyz)) + r32.xyz);
		r24.x = asint(asfloat(r6.x) * asfloat(r24.w));
		r25.w = asint(asfloat(r6.y) * asfloat(r25.z));
		r26.w = asint(asfloat(r6.w) * asfloat(r26.z));
		r25.xyz = asint(asfloat(r43.yyy) * asfloat(r25.xwy));
		r24.xyz = asint(asfloat(r24.xzy) * asfloat(r43.xxx) + asfloat(r25.xyz));
		r24.xyz = asint(asfloat(r26.xyw) * asfloat(r43.zzz) + asfloat(r24.xyz));
		r21.x = asint(dot(i.texcoord2.xyz, asfloat(r24.xyz)));
		r21.y = asint(dot(-(r0.xyz), asfloat(r24.xyz)));
		r15.zw = asfloat(r43.yy) * asfloat(r23.zw);
		r15.zw = asfloat(r22.zw) * asfloat(r43.xx) + r15.zw;
		r22.zw = asint(asfloat(r21.zw) * asfloat(r43.zz) + r15.zw);
	} else {
		r21.xy = int2(0, 0);
		r22.zw = int2(0, 1065353216);
	}
	if (r19.y != 0) {
		r19.xyw = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r42.xyw)) ? -1 : 0;
		if (r19.x != 0) {
			r27.w = r3.z;
			r23.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r27.xyw), asfloat(r10.xyx), asfloat(r10.zwz)).wyxz);
			r23.xyw = asint(float3(1, 0, 0));
		} else {
			r23 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r19.y != 0) {
			r28.w = r3.z;
			r24.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r28.xyw), asfloat(r11.xyx), asfloat(r11.zwz)).wyxz);
			r24.xyw = asint(float3(1, 0, 0));
		} else {
			r24 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r19.w != 0) {
			r29.w = r3.z;
			r25.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r29.xyw), asfloat(r12.xyx), asfloat(r12.zwz)).wyxz);
			r25.xyw = asint(float3(1, 0, 0));
		} else {
			r25 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		r26.yz = asint(asfloat(r23.xy) * float2(2, 2) + float2(-1, -1));
		r27.yz = asint(asfloat(r24.xy) * float2(2, 2) + float2(-1, -1));
		r28.yz = asint(asfloat(r25.xy) * float2(2, 2) + float2(-1, -1));
		r26.x = asint(asfloat(r6.x) * asfloat(r26.y));
		r27.x = asint(asfloat(r6.y) * asfloat(r27.y));
		r28.x = asint(asfloat(r6.z) * asfloat(r28.y));
		r26.yz = asint(-(asfloat(r26.xz)));
		r26.w = 1065353216;
		r1.w = asint(dot(asfloat(r14.yzw), asfloat(r26.yzw)));
		r19.xyw = asint(asfloat(r1.www) * asfloat(r14.yzw));
		r19.xyw = asint(asfloat(r19.xyw) / asfloat(r14.www));
		r26.yzw = asint(-(asfloat(r26.yzw)) + asfloat(r19.xyw));
		r27.xy = asint(asfloat(r27.xz) * float2(1, -1));
		r27.z = 1065353216;
		r1.w = asint(dot(asfloat(r18.yzw), asfloat(r27.xyz)));
		r19.xyw = asint(asfloat(r1.www) * asfloat(r18.yzw));
		r19.xyw = asint(asfloat(r19.xyw) / asfloat(r18.www));
		r27.xyz = asint(-(asfloat(r27.xyz)) + asfloat(r19.xyw));
		r28.xy = asint(-(asfloat(r28.xz)));
		r28.z = 1065353216;
		r1.w = asint(dot(r31.xyz, asfloat(r28.xyz)));
		r19.xyw = asint(asfloat(r1.www) * r31.xyz);
		r19.xyw = asint(asfloat(r19.xyw) / r31.zzz);
		r28.xyz = asint(-(asfloat(r28.xyz)) + asfloat(r19.xyw));
		r26.x = asint(asfloat(r6.x) * asfloat(r26.w));
		r27.w = asint(asfloat(r6.y) * asfloat(r27.z));
		r28.w = asint(asfloat(r6.w) * asfloat(r28.z));
		r19.xyw = asint(asfloat(r42.yyy) * asfloat(r27.xwy));
		r19.xyw = asint(asfloat(r26.xzy) * asfloat(r42.xxx) + asfloat(r19.xyw));
		r19.xyw = asint(asfloat(r28.xyw) * asfloat(r42.www) + asfloat(r19.xyw));
		r23.x = asint(dot(i.texcoord2.xyz, asfloat(r19.xyw)));
		r23.y = asint(dot(-(r0.xyz), asfloat(r19.xyw)));
		r3.yz = asint(asfloat(r42.yy) * asfloat(r24.zw));
		r3.yz = asint(asfloat(r23.zw) * asfloat(r42.xx) + asfloat(r3.yz));
		r24.zw = asint(asfloat(r25.zw) * asfloat(r42.ww) + asfloat(r3.yz));
	} else {
		r23.xy = int2(0, 0);
		r24.zw = int2(0, 1065353216);
	}
	if (r19.z != 0) {
		r19.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r7.xyz)) ? -1 : 0;
		if (r19.x != 0) {
			r30.w = r3.w;
			r10.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r30.xyw), asfloat(r10.xyx), asfloat(r10.zwz)).wyxz);
			r10.xyw = asint(float3(1, 0, 0));
		} else {
			r10 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r19.y != 0) {
			r9.w = r3.w;
			r9.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r9.xyw), asfloat(r11.xyx), asfloat(r11.zwz)).wyxz);
			r9.xyw = asint(float3(1, 0, 0));
		} else {
			r9 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r19.z != 0) {
			r8.w = r3.w;
			r8.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r8.xyw), asfloat(r12.xyx), asfloat(r12.zwz)).wyxz);
			r8.xyw = asint(float3(1, 0, 0));
		} else {
			r8 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		r11.yz = asint(asfloat(r10.xy) * float2(2, 2) + float2(-1, -1));
		r12.yz = asint(asfloat(r9.xy) * float2(2, 2) + float2(-1, -1));
		r19.yz = asint(asfloat(r8.xy) * float2(2, 2) + float2(-1, -1));
		r11.x = asint(asfloat(r6.x) * asfloat(r11.y));
		r12.x = asint(asfloat(r6.y) * asfloat(r12.y));
		r19.x = asint(asfloat(r6.z) * asfloat(r19.y));
		r3.yz = asint(-(asfloat(r11.xz)));
		r3.w = 1065353216;
		r1.w = asint(dot(asfloat(r14.yzw), asfloat(r3.yzw)));
		r11.xyz = asint(asfloat(r1.www) * asfloat(r14.yzw));
		r11.xyz = asint(asfloat(r11.xyz) / asfloat(r14.www));
		r11.yzw = asint(-(asfloat(r3.yzw)) + asfloat(r11.xyz));
		r12.xy = asint(asfloat(r12.xz) * float2(1, -1));
		r12.z = 1065353216;
		r1.w = asint(dot(asfloat(r18.yzw), asfloat(r12.xyz)));
		r3.yzw = asint(asfloat(r1.www) * asfloat(r18.yzw));
		r3.yzw = asint(asfloat(r3.yzw) / asfloat(r18.www));
		r12.xyz = asint(-(asfloat(r12.xyz)) + asfloat(r3.yzw));
		r19.xy = asint(-(asfloat(r19.xz)));
		r19.z = 1065353216;
		r1.w = asint(dot(r31.xyz, asfloat(r19.xyz)));
		r3.yzw = asint(asfloat(r1.www) * r31.xyz);
		r3.yzw = asint(asfloat(r3.yzw) / r31.zzz);
		r19.xyz = asint(-(asfloat(r19.xyz)) + asfloat(r3.yzw));
		r11.x = asint(asfloat(r6.x) * asfloat(r11.w));
		r12.w = asint(asfloat(r6.y) * asfloat(r12.z));
		r19.w = asint(asfloat(r6.w) * asfloat(r19.z));
		r3.yzw = asint(asfloat(r7.yyy) * asfloat(r12.xwy));
		r3.yzw = asint(asfloat(r11.xzy) * asfloat(r7.xxx) + asfloat(r3.yzw));
		r3.yzw = asint(asfloat(r19.xyw) * asfloat(r7.zzz) + asfloat(r3.yzw));
		r6.x = asint(dot(i.texcoord2.xyz, asfloat(r3.yzw)));
		r6.y = asint(dot(-(r0.xyz), asfloat(r3.yzw)));
		r3.yz = asint(asfloat(r7.yy) * asfloat(r9.zw));
		r3.yz = asint(asfloat(r10.zw) * asfloat(r7.xx) + asfloat(r3.yz));
		r7.zw = asint(asfloat(r8.zw) * asfloat(r7.zz) + asfloat(r3.yz));
	} else {
		r6.xy = int2(0, 0);
		r7.zw = int2(0, 1065353216);
	}
	r16.x = asfloat(r14.x);
	r16.yw = cb0[10].yy * float2(2.5, 2.5);
	r8.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r16.xy, 0));
	r8.yzw = asint(float3(0, 0, 1));
	r9.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r16.zw, 0));
	r9.yzw = asint(float3(0, 0, 1));
	r13.x = asfloat(r18.x);
	r13.yw = cb0[10].yy * float2(2.5, 2.5);
	r10.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r13.xy, 0));
	r10.yzw = asint(float3(0, 0, 1));
	r11.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r13.zw, 0));
	r11.yzw = asint(float3(0, 0, 1));
	r17.xy = asfloat(r8.xx) * r15.xy;
	r22.xy = asint(asfloat(r9.xx) * asfloat(r21.xy));
	r24.xy = asint(asfloat(r10.xx) * asfloat(r23.xy));
	r7.xy = asint(asfloat(r6.xy) * asfloat(r11.xx));
	r3.yzw = asint(asfloat(r4.yyy) * asfloat(r44.xyz));
	r3.yzw = asint(asfloat(r41.xyz) * asfloat(r4.xxx) + asfloat(r3.yzw));
	r3.yzw = asint(asfloat(r45.xyz) * asfloat(r4.zzz) + asfloat(r3.yzw));
	r3.yzw = asint(r20.xyz * asfloat(r4.www) + asfloat(r3.yzw));
	r6 = asint(asfloat(r4.y) * asfloat(r22));
	r6 = asint(r17 * asfloat(r4.x) + asfloat(r6));
	r6 = asint(asfloat(r24) * asfloat(r4.z) + asfloat(r6));
	r4 = asint(asfloat(r7) * asfloat(r4.w) + asfloat(r6));
	r1.w = asint(dot(asfloat(r4.xy), asfloat(r4.xy)));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r6.z = asint(sqrt(asfloat(r1.w)));
	r5.z = r3.x;
	r7.x = asint(_Diffuse.SampleLevel(sampler__Diffuse, asfloat(r5.xyz), 11));
	r7.yzw = asint(float3(0, 0, 1));
	r1.w = asint(saturate(asfloat(r7.x) + 2));
	r5.x = asint(_NormalSAO.SampleLevel(sampler__NormalSAO, asfloat(r5.xyz), 11));
	r5.yzw = asint(float3(0, 0, 1));
	r2.w = saturate(asfloat(r5.x) + 2);
	r1.w = asint(asfloat(r1.w) * r2.w);
	r3.xyz = asint(asfloat(r1.www) * asfloat(r3.yzw));
	r6.xy = r4.xy;
	r5.xyz = asint(asfloat(r1.www) * asfloat(r6.xyz));
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r6.xyz = asint(i.texcoord.yyy * cb4[2].xyz);
		r6.xyz = asint(cb4[1].xyz * i.texcoord.xxx + asfloat(r6.xyz));
		r6.xyz = asint(cb4[3].xyz * i.texcoord.zzz + asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r6.xyz) + cb4[4].xyz);
		r6.xyz = (r1.www != 0) ? r6.xyz : asint(i.texcoord.xyz);
		r6.xyz = asint(asfloat(r6.xyz) + -(cb4[6].xyz));
		r6.yzw = asint(asfloat(r6.xyz) * cb4[5].xyz);
		r1.w = asint(asfloat(r6.y) * 0.25 + 0.75);
		r2.w = cb4[0].z * 0.5 + 0.75;
		r6.x = asint(max(asfloat(r1.w), r2.w));
		r6.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r6.xzw)));
		r6.yzw = asint(float3(0, 0, 1));
	} else {
		r6 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r1.w = asint(saturate(dot(asfloat(r6), cb2[46])));
	r0.xyz = -(r0.xyz) * asfloat(r5.yyy);
	r0.xyz = asfloat(r5.xxx) * i.texcoord2.xyz + r0.xyz;
	r0.xyz = asfloat(r5.zzz) * i.texcoord1.xyz + r0.xyz;
	r2.w = dot(r0.xyz, r0.xyz);
	r2.w = rsqrt(r2.w);
	r0.xyz = r0.xyz * r2.www;
	r2.w = -(asfloat(r4.z)) + 1;
	r3.w = asint(dot(-(r2.xyz), r0.xyz));
	r3.w = asint(asfloat(r3.w) + asfloat(r3.w));
	r5.xyz = asint(r0.xyz * -(asfloat(r3.www)) + -(r2.xyz));
	r6.xyz = asint(asfloat(r1.www) * cb0[2].xyz);
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r7.xyz = asint(asfloat(r1.www) * asfloat(r5.xyz));
		r8.xyz = asint(-(i.texcoord.xyz) + cb3[0].xyz);
		r8.xyz = asint(asfloat(r8.xyz) / asfloat(r7.xyz));
		r9.xyz = asint(-(i.texcoord.xyz) + cb3[1].xyz);
		r9.xyz = asint(asfloat(r9.xyz) / asfloat(r7.xyz));
		r10.xyz = (float3(0, 0, 0) < asfloat(r7.xyz)) ? -1 : 0;
		r8.xyz = (r10.xyz != 0) ? r8.xyz : r9.xyz;
		r1.w = asint(min(asfloat(r8.y), asfloat(r8.x)));
		r1.w = asint(min(asfloat(r8.z), asfloat(r1.w)));
		r8.xyz = asint(i.texcoord.xyz + -(cb3[2].xyz));
		r7.xyz = asint(asfloat(r7.xyz) * asfloat(r1.www) + asfloat(r8.xyz));
	} else {
		r7.xyz = r5.xyz;
	}
	r1.w = asint(-(r2.w) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * r2.w);
	r1.w = asint(asfloat(r1.w) * 6);
	r7.x = asint(unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, asfloat(r7.xyz), asfloat(r1.w)));
	r7.yzw = asint(float3(0, 0, 1));
	r3.w = asint(asfloat(r7.w) + -1);
	r3.w = asint(cb3[3].w * asfloat(r3.w) + 1);
	r3.w = asint(log2(asfloat(r3.w)));
	r3.w = asint(asfloat(r3.w) * cb3[3].y);
	r3.w = asint(exp2(asfloat(r3.w)));
	r3.w = asint(asfloat(r3.w) * cb3[3].x);
	r8.xyz = asint(asfloat(r7.xyz) * asfloat(r3.www));
	r4.x = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r4.x != 0) {
		r4.x = (0 < cb3[6].w) ? -1 : 0;
		if (r4.x != 0) {
			r4.x = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
			r4.x = asint(rsqrt(asfloat(r4.x)));
			r9.xyz = asint(asfloat(r4.xxx) * asfloat(r5.xyz));
			r10.xyz = asint(-(i.texcoord.xyz) + cb3[4].xyz);
			r10.xyz = asint(asfloat(r10.xyz) / asfloat(r9.xyz));
			r11.xyz = asint(-(i.texcoord.xyz) + cb3[5].xyz);
			r11.xyz = asint(asfloat(r11.xyz) / asfloat(r9.xyz));
			r12.xyz = (float3(0, 0, 0) < asfloat(r9.xyz)) ? -1 : 0;
			r10.xyz = (r12.xyz != 0) ? r10.xyz : r11.xyz;
			r4.x = asint(min(asfloat(r10.y), asfloat(r10.x)));
			r4.x = asint(min(asfloat(r10.z), asfloat(r4.x)));
			r10.xyz = asint(i.texcoord.xyz + -(cb3[6].xyz));
			r5.xyz = asint(asfloat(r9.xyz) * asfloat(r4.xxx) + asfloat(r10.xyz));
		}
		r5.x = asint(unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, asfloat(r5.xyz), asfloat(r1.w)));
		r5.yzw = asint(float3(0, 0, 1));
		r1.w = asint(asfloat(r5.w) + -1);
		r1.w = asint(cb3[7].w * asfloat(r1.w) + 1);
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * cb3[7].y);
		r1.w = asint(exp2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * cb3[7].x);
		r5.xyz = asint(asfloat(r5.xyz) * asfloat(r1.www));
		r7.xyz = asint(asfloat(r3.www) * asfloat(r7.xyz) + -(asfloat(r5.xyz)));
		r8.xyz = asint(cb3[1].www * asfloat(r7.xyz) + asfloat(r5.xyz));
	}
	r4.xyw = asint(asfloat(r4.www) * asfloat(r8.xyz));
	r3.xyz = asint(asfloat(r3.xyz) * float3(0.959999979, 0.959999979, 0.959999979));
	r1.xyz = asint(asfloat(r1.xyz) * r0.www + cb2[0].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r0.w = dot(r0.xyz, r2.xyz);
	r1.w = asint(saturate(dot(r0.xyz, cb2[0].xyz)));
	r0.x = saturate(dot(r0.xyz, asfloat(r1.xyz)));
	r0.y = saturate(dot(cb2[0].xyz, asfloat(r1.xyz)));
	r0.z = r0.y * r0.y;
	r0.z = dot(r0.zz, r2.ww);
	r0.z = r0.z + -0.5;
	r1.x = asint(-(asfloat(r1.w)) + 1);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.y));
	r1.x = asint(r0.z * asfloat(r1.x) + 1);
	r1.y = asint(-(abs(r0.w)) + 1);
	r1.z = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r0.z = r0.z * asfloat(r1.y) + 1;
	r0.z = r0.z * asfloat(r1.x);
	r1.x = asint(r2.w * r2.w);
	r1.x = asint(max(asfloat(r1.x), 0.00200000009));
	r1.z = asint(-(asfloat(r1.x)) + 1);
	r2.x = abs(r0.w) * asfloat(r1.z) + asfloat(r1.x);
	r1.z = asint(asfloat(r1.w) * asfloat(r1.z) + asfloat(r1.x));
	r0.w = abs(r0.w) * asfloat(r1.z);
	r0.w = asfloat(r1.w) * r2.x + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r1.z = asint(asfloat(r1.x) * asfloat(r1.x));
	r2.x = r0.x * asfloat(r1.z) + -(r0.x);
	r0.x = r2.x * r0.x + 1;
	r1.z = asint(asfloat(r1.z) * 0.318309873);
	r0.x = r0.x * r0.x + 0.000000100000001;
	r0.x = asfloat(r1.z) / r0.x;
	r0.x = r0.x * r0.w;
	r0.x = r0.x * 3.14159274;
	r0.xz = asfloat(r1.ww) * r0.xz;
	r0.x = max(r0.x, 0);
	r0.w = asfloat(r1.x) * asfloat(r1.x) + 1;
	r0.w = 1 / r0.w;
	r1.x = asint(saturate(asfloat(r4.z) + 0.0400000215));
	r2.xyz = r0.zzz * asfloat(r6.xyz);
	r5.xyz = asint(asfloat(r6.xyz) * r0.xxx);
	r0.x = -(r0.y) + 1;
	r0.y = r0.x * r0.x;
	r0.y = r0.y * r0.y;
	r0.x = r0.x * r0.y;
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * asfloat(r5.xyz);
	r0.xyz = asfloat(r3.xyz) * r2.xyz + r0.xyz;
	r2.xyz = asfloat(r4.xyw) * r0.www;
	r0.w = asfloat(r1.x) + -0.0399999991;
	r0.w = asfloat(r1.y) * r0.w + 0.0399999991;
	o.xyz = r2.xyz * r0.www + r0.xyz;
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
	float4 texcoord : TEXCOORD;
	uint sv_instanceid : SV_InstanceID;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
	float3 texcoord8 : TEXCOORD8;
	float4 texcoord9 : TEXCOORD9;
	uint sv_instanceid : SV_InstanceID;
};

struct PS_IN
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
	float3 texcoord8 : TEXCOORD8;
	float4 texcoord9 : TEXCOORD9;
};

Texture2D _TerrainHeightmapTexture;
Texture2D _Control0;
Texture2D _Control1;
Texture2DArray _Diffuse;
Texture2D _LightTexture0;
Texture2DArray _NormalSAO;
Texture2D _PerTexProps;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__TerrainHeightmapTexture;
SamplerState sampler__Control0;
SamplerState sampler__Control1;
SamplerState sampler__Diffuse;
SamplerState sampler__LightTexture0;
SamplerState sampler__NormalSAO;
SamplerState sampler__PerTexProps;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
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
float4 unity_BaseInstanceID;
float4 _LightColor0;
float4 _UVScale;
float4 _Contrast;
float4 _Control0_TexelSize;
float4 _PerTexProps_TexelSize;
float4 _AlphaData;
float4 _TriplanarContrast;
float4 _TriplanarUVScale;
float4 unity_ProbeVolumeParams;
float4x4 unity_ProbeVolumeWorldToObject;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 unity_LightPosition[8];
float4 unity_LightAtten[8];
float4 unity_SpotDirection[8];
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4 unity_OcclusionMaskSelector;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[22];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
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
cb0[20] = _TerrainHeightmapRecipSize;
cb0[21] = _TerrainHeightmapScale;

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

float4 cb3[1];
cb3[0] = float4(unity_BaseInstanceID.x, 0.0, 0.0, 0.0);

float4 cb4[64];
cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
cb4[2] = float4(0.0, 0.0, 0.0, 0.0);
cb4[3] = float4(0.0, 0.0, 0.0, 0.0);
cb4[4] = float4(0.0, 0.0, 0.0, 0.0);
cb4[5] = float4(0.0, 0.0, 0.0, 0.0);
cb4[6] = float4(0.0, 0.0, 0.0, 0.0);
cb4[7] = float4(0.0, 0.0, 0.0, 0.0);
cb4[8] = float4(0.0, 0.0, 0.0, 0.0);
cb4[9] = float4(0.0, 0.0, 0.0, 0.0);
cb4[10] = float4(0.0, 0.0, 0.0, 0.0);
cb4[11] = float4(0.0, 0.0, 0.0, 0.0);
cb4[12] = float4(0.0, 0.0, 0.0, 0.0);
cb4[13] = float4(0.0, 0.0, 0.0, 0.0);
cb4[14] = float4(0.0, 0.0, 0.0, 0.0);
cb4[15] = float4(0.0, 0.0, 0.0, 0.0);
cb4[16] = float4(0.0, 0.0, 0.0, 0.0);
cb4[17] = float4(0.0, 0.0, 0.0, 0.0);
cb4[18] = float4(0.0, 0.0, 0.0, 0.0);
cb4[19] = float4(0.0, 0.0, 0.0, 0.0);
cb4[20] = float4(0.0, 0.0, 0.0, 0.0);
cb4[21] = float4(0.0, 0.0, 0.0, 0.0);
cb4[22] = float4(0.0, 0.0, 0.0, 0.0);
cb4[23] = float4(0.0, 0.0, 0.0, 0.0);
cb4[24] = float4(0.0, 0.0, 0.0, 0.0);
cb4[25] = float4(0.0, 0.0, 0.0, 0.0);
cb4[26] = float4(0.0, 0.0, 0.0, 0.0);
cb4[27] = float4(0.0, 0.0, 0.0, 0.0);
cb4[28] = float4(0.0, 0.0, 0.0, 0.0);
cb4[29] = float4(0.0, 0.0, 0.0, 0.0);
cb4[30] = float4(0.0, 0.0, 0.0, 0.0);
cb4[31] = float4(0.0, 0.0, 0.0, 0.0);
cb4[32] = float4(0.0, 0.0, 0.0, 0.0);
cb4[33] = float4(0.0, 0.0, 0.0, 0.0);
cb4[34] = float4(0.0, 0.0, 0.0, 0.0);
cb4[35] = float4(0.0, 0.0, 0.0, 0.0);
cb4[36] = float4(0.0, 0.0, 0.0, 0.0);
cb4[37] = float4(0.0, 0.0, 0.0, 0.0);
cb4[38] = float4(0.0, 0.0, 0.0, 0.0);
cb4[39] = float4(0.0, 0.0, 0.0, 0.0);
cb4[40] = float4(0.0, 0.0, 0.0, 0.0);
cb4[41] = float4(0.0, 0.0, 0.0, 0.0);
cb4[42] = float4(0.0, 0.0, 0.0, 0.0);
cb4[43] = float4(0.0, 0.0, 0.0, 0.0);
cb4[44] = float4(0.0, 0.0, 0.0, 0.0);
cb4[45] = float4(0.0, 0.0, 0.0, 0.0);
cb4[46] = float4(0.0, 0.0, 0.0, 0.0);
cb4[47] = float4(0.0, 0.0, 0.0, 0.0);
cb4[48] = float4(0.0, 0.0, 0.0, 0.0);
cb4[49] = float4(0.0, 0.0, 0.0, 0.0);
cb4[50] = float4(0.0, 0.0, 0.0, 0.0);
cb4[51] = float4(0.0, 0.0, 0.0, 0.0);
cb4[52] = float4(0.0, 0.0, 0.0, 0.0);
cb4[53] = float4(0.0, 0.0, 0.0, 0.0);
cb4[54] = float4(0.0, 0.0, 0.0, 0.0);
cb4[55] = float4(0.0, 0.0, 0.0, 0.0);
cb4[56] = float4(0.0, 0.0, 0.0, 0.0);
cb4[57] = float4(0.0, 0.0, 0.0, 0.0);
cb4[58] = float4(0.0, 0.0, 0.0, 0.0);
cb4[59] = float4(0.0, 0.0, 0.0, 0.0);
cb4[60] = float4(0.0, 0.0, 0.0, 0.0);
cb4[61] = float4(0.0, 0.0, 0.0, 0.0);
cb4[62] = float4(0.0, 0.0, 0.0, 0.0);
cb4[63] = float4(0.0, 0.0, 0.0, 0.0);


	VS_OUT o;

	int4 r0;
	float4 r1;
	float4 r2;
	r0.x = i.sv_instanceid + asint(cb3[0].x);
	r0.yz = asint(i.position.xy + cb4[r0.x].xy);
	r0.xy = asint(asfloat(r0.yz) * cb4[r0.x].zz);
	r0.zw = asint(asfloat(r0.xy) * cb0[20].zw);
	r0.xy = asint(asfloat(r0.xy) * cb0[21].xz);
	r1.xy = asfloat(r0.zw) / cb0[20].zw;
	o.texccoord3.xy = asfloat(r0.zw);
	r0.zw = asint(r1.xy + float2(0.5, 0.5));
	r0.zw = asint(asfloat(r0.zw) * cb0[20].xy);
	r1.x = _TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, asfloat(r0.zw), 0);
	r1.yzw = float3(0, 0, 1);
	r0.z = asint(r1.x * cb0[21].y);
	r1 = asfloat(r0.z) * cb1[1];
	r1 = cb1[0] * asfloat(r0.x) + r1;
	r0 = asint(cb1[2] * asfloat(r0.y) + r1);
	r1 = asfloat(r0) + cb1[3];
	r2 = r1.y * cb2[18];
	r2 = cb2[17] * r1.x + r2;
	r2 = cb2[19] * r1.z + r2;
	o.sv_position = cb2[20] * r1.w + r2;
	o.texcoord = cb1[3].xyz * i.position.www + asfloat(r0.xyz);
	r0 = asint(cb1[3] * i.position.w + asfloat(r0));
	r1.x = dot(cb1[1].xyz, cb1[1].xyz);
	r1.x = rsqrt(r1.x);
	r1.xyz = r1.xxx * cb1[1].xyz;
	o.texcoord1 = r1.xyz;
	r2.xyz = r1.zxy * float3(0, 1, 0);
	o.texcoord2.xyz = r1.yzx * float3(1, 0, 0) + -(r2.xyz);
	o.texcoord2.w = -1;
	o.texccoord3.zw = i.texcoord.zw;
	r1.xyz = asfloat(r0.yyy) * cb0[5].xyz;
	r1.xyz = cb0[4].xyz * asfloat(r0.xxx) + r1.xyz;
	r0.xyz = asint(cb0[6].xyz * asfloat(r0.zzz) + r1.xyz);
	o.texcoord8 = cb0[7].xyz * asfloat(r0.www) + asfloat(r0.xyz);
	o.texcoord9 = float4(0, 0, 0, 0);
	o.sv_instanceid = i.sv_instanceid;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[17];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = _UVScale;
cb0[11] = float4(_Contrast.x, 0.0, 0.0, 0.0);
cb0[12] = _Control0_TexelSize;
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = _PerTexProps_TexelSize;
cb0[15] = float4(_AlphaData.x, _AlphaData.y, _TriplanarContrast.x, 0.0);
cb0[16] = _TriplanarUVScale;

float4 cb1[5];
cb1[0] = unity_ProbeVolumeParams;
cb1[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);
cb1[2] = float4(unity_ProbeVolumeWorldToObject[0][1], unity_ProbeVolumeWorldToObject[1][1], unity_ProbeVolumeWorldToObject[2][1], unity_ProbeVolumeWorldToObject[3][1]);
cb1[3] = float4(unity_ProbeVolumeWorldToObject[0][2], unity_ProbeVolumeWorldToObject[1][2], unity_ProbeVolumeWorldToObject[2][2], unity_ProbeVolumeWorldToObject[3][2]);
cb1[4] = float4(unity_ProbeVolumeWorldToObject[0][3], unity_ProbeVolumeWorldToObject[1][3], unity_ProbeVolumeWorldToObject[2][3], unity_ProbeVolumeWorldToObject[3][3]);

float4 cb2[47];
cb2[0] = _WorldSpaceLightPos0;
cb2[1] = _LightPositionRangeLocal;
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
cb2[25] = unity_LightAtten[2];
cb2[26] = unity_LightAtten[3];
cb2[27] = unity_LightAtten[4];
cb2[28] = unity_LightAtten[5];
cb2[29] = unity_LightAtten[6];
cb2[30] = unity_LightAtten[7];
cb2[31] = unity_SpotDirection[0];
cb2[32] = unity_SpotDirection[1];
cb2[33] = unity_SpotDirection[2];
cb2[34] = unity_SpotDirection[3];
cb2[35] = unity_SpotDirection[4];
cb2[36] = unity_SpotDirection[5];
cb2[37] = unity_SpotDirection[6];
cb2[38] = unity_SpotDirection[7];
cb2[39] = unity_SHAr;
cb2[40] = unity_SHAg;
cb2[41] = unity_SHAb;
cb2[42] = unity_SHBr;
cb2[43] = unity_SHBg;
cb2[44] = unity_SHBb;
cb2[45] = unity_SHC;
cb2[46] = unity_OcclusionMaskSelector;

float4 cb3[7];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;


	float4 o;

	int4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	int4 r4;
	int4 r5;
	int4 r6;
	int4 r7;
	int4 r8;
	int4 r9;
	float4 r10;
	float4 r11;
	int4 r12;
	int4 r13;
	float4 r14;
	float4 r15;
	int4 r16;
	float4 r17;
	float4 r18;
	int4 r19;
	int4 r20;
	int4 r21;
	int4 r22;
	int4 r23;
	int4 r24;
	int4 r25;
	int4 r26;
	int4 r27;
	int4 r28;
	float4 r29;
	float4 r30;
	float4 r31;
	float4 r32;
	float4 r33;
	float4 r34;
	float4 r35;
	float4 r36;
	int4 r37;
	int3 r38;
	int4 r39;
	int4 r40;
	int4 r41;
	int4 r42;
	int4 r43;
	int4 r44;
	float4 r45;
	float3 r46;
	r0.xyz = asint(i.texcoord1.yzx * i.texcoord2.zxy);
	r0.xyz = asint(i.texcoord2.yzx * i.texcoord1.zxy + -(asfloat(r0.xyz)));
	r0.xyz = asint(asfloat(r0.xyz) * i.texcoord2.www);
	r1.xy = asint(cb0[12].zw + float2(-1, -1));
	r1.xy = asint(i.texccoord3.xy * asfloat(r1.xy) + float2(0.5, 0.5));
	r1.xy = asint(asfloat(r1.xy) * cb0[12].xy);
	r2.y = asint(_Control0.Sample(sampler__Control0, asfloat(r1.xy)).wxyz);
	r2.xzw = asint(float3(1, 0, 0));
	r1.y = asint(_Control1.Sample(sampler__Control1, asfloat(r1.xy)).wxyz);
	r1.xzw = asint(float3(1, 0, 0));
	r3.xy = asint(i.texccoord3.xy * cb0[10].xy + cb0[10].zw);
	r0.w = (asfloat(r2.y) >= 0) ? -1 : 0;
	r4.y = r2.y & r0.w;
	r4.zw = int2(0, 0);
	r5.x = r2.y;
	r5.yzw = int3(0, 0, 0);
	r6.z = r0.w & r5.x;
	r6.xyw = int3(0, 0, 0);
	r6.yz = (r0.ww != 0) ? r5.xw : r6.yz;
	r5 = (r0.w != 0) ? r5 : r6;
	r4.xy = (r0.ww != 0) ? int2(0, 0) : r4.yw;
	r6.y = 0;
	r7.xyz = (asfloat(r2.zzz) >= asfloat(r5.xyz)) ? -1 : 0;
	r0.w = (asfloat(r2.z) >= asfloat(r4.x)) ? -1 : 0;
	r8.x = r2.z;
	r8.zw = int2(1065353216, 0);
	r4.yw = (r0.ww != 0) ? r8.xz : r4.xy;
	r8.y = r5.z;
	r4.x = r8.y;
	r4 = (r7.z != 0) ? r8.yxzw : r4.yxzw;
	r6.xzw = r4.xzw;
	r6 = (r7.y != 0) ? r8.yzww : r6;
	r4.x = r8.x;
	r4.z = r5.y;
	r5.yz = (r7.yy != 0) ? r4.xz : r4.zy;
	r4.y = r5.x;
	r4.w = 1065353216;
	r4 = (r7.x != 0) ? r4.xwyz : r5.xwyz;
	r5 = (r7.x != 0) ? r8.ywww : r6.xzyw;
	r6.xyz = (asfloat(r2.www) >= asfloat(r4.xzw)) ? -1 : 0;
	r0.w = (asfloat(r2.w) >= asfloat(r5.x)) ? -1 : 0;
	r7.x = r2.w;
	r7.z = 1073741824;
	r8.yw = (r0.ww != 0) ? r7.xz : r5.xw;
	r7.y = r4.w;
	r7.w = r5.y;
	r8.xz = r7.yw;
	r8 = (r6.z != 0) ? r7.yxzw : r8.yxzw;
	r5.xyw = r7.yzw;
	r9.xzw = r8.xzw;
	r9.y = r5.z;
	r9 = (r6.y != 0) ? r5 : r9;
	r8.x = r7.x;
	r8.z = r4.z;
	r4.zw = (r6.yy != 0) ? r8.xz : r8.zy;
	r8.y = r4.x;
	r8.w = 1073741824;
	r7 = (r6.x != 0) ? r8.xwyz : r4;
	r4.xzw = r5.xzw;
	r4 = (r6.x != 0) ? r4.xzyw : r9.xzyw;
	r5.xyz = (asfloat(r2.xxx) >= asfloat(r7.xzw)) ? -1 : 0;
	r0.w = (asfloat(r2.x) >= asfloat(r4.x)) ? -1 : 0;
	r2.z = 1077936128;
	r6.yw = (r0.ww != 0) ? r2.xz : r4.xw;
	r2.y = r7.w;
	r2.w = r4.y;
	r6.xz = r2.yw;
	r6 = (r5.z != 0) ? r2.yxzw : r6.yxzw;
	r4.xyw = r2.yzw;
	r8.xzw = r6.xzw;
	r8.y = r4.z;
	r8 = (r5.y != 0) ? r4 : r8;
	r6.x = r2.x;
	r6.z = r7.z;
	r7.zw = (r5.yy != 0) ? r6.xz : r6.zy;
	r6.y = r7.x;
	r6.w = 1077936128;
	r2 = (r5.x != 0) ? r6.xwyz : r7;
	r7.xzw = r4.xzw;
	r4 = (r5.x != 0) ? r7.xzyw : r8.xzyw;
	r5.xyz = (asfloat(r1.yyy) >= asfloat(r2.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.y) >= asfloat(r4.x)) ? -1 : 0;
	r6.x = r1.y;
	r6.z = 1082130432;
	r7.yw = (r0.ww != 0) ? r6.xz : r4.xw;
	r6.y = r2.w;
	r6.w = r4.y;
	r7.xz = r6.yw;
	r7 = (r5.z != 0) ? r6.yxzw : r7.yxzw;
	r4.xyw = r6.yzw;
	r8.xzw = r7.xzw;
	r8.y = r4.z;
	r8 = (r5.y != 0) ? r4 : r8;
	r7.x = r6.x;
	r7.z = r2.z;
	r2.zw = (r5.yy != 0) ? r7.xz : r7.zy;
	r7.y = r2.x;
	r7.w = 1082130432;
	r6 = (r5.x != 0) ? r7.xwyz : r2;
	r2.xzw = r4.xzw;
	r2 = (r5.x != 0) ? r2.xzyw : r8.xzyw;
	r4.xyz = (asfloat(r1.zzz) >= asfloat(r6.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.z) >= asfloat(r2.x)) ? -1 : 0;
	r5.x = r1.z;
	r5.z = 1084227584;
	r7.yw = (r0.ww != 0) ? r5.xz : r2.xw;
	r5.y = r6.w;
	r5.w = r2.y;
	r7.xz = r5.yw;
	r7 = (r4.z != 0) ? r5.yxzw : r7.yxzw;
	r2.xyw = r5.yzw;
	r8.xzw = r7.xzw;
	r8.y = r2.z;
	r8 = (r4.y != 0) ? r2 : r8;
	r7.x = r5.x;
	r7.z = r6.z;
	r6.zw = (r4.yy != 0) ? r7.xz : r7.zy;
	r7.y = r6.x;
	r7.w = 1084227584;
	r5 = (r4.x != 0) ? r7.xwyz : r6;
	r6.xzw = r2.xzw;
	r2 = (r4.x != 0) ? r6.xzyw : r8.xzyw;
	r4.xyz = (asfloat(r1.www) >= asfloat(r5.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.w) >= asfloat(r2.x)) ? -1 : 0;
	r6.x = r1.w;
	r6.z = 1086324736;
	r7.yw = (r0.ww != 0) ? r6.xz : r2.xw;
	r6.y = r5.w;
	r6.w = r2.y;
	r7.xz = r6.yw;
	r7 = (r4.z != 0) ? r6.yxzw : r7.yxzw;
	r2.xyw = r6.yzw;
	r8.xzw = r7.xzw;
	r8.y = r2.z;
	r8 = (r4.y != 0) ? r2 : r8;
	r7.x = r6.x;
	r7.z = r5.z;
	r5.zw = (r4.yy != 0) ? r7.xz : r7.zy;
	r7.y = r5.x;
	r7.w = 1086324736;
	r6 = (r4.x != 0) ? r7.xwyz : r5;
	r5.xzw = r2.xzw;
	r2 = (r4.x != 0) ? r5 : r8;
	r4.xyz = (asfloat(r1.xxx) >= asfloat(r6.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.x) >= asfloat(r2.x)) ? -1 : 0;
	r1.z = 1088421888;
	r5.yw = (r0.ww != 0) ? r1.xz : r2.xw;
	r1.y = r6.w;
	r1.w = r2.z;
	r5.xz = r1.yw;
	r5 = (r4.z != 0) ? r1 : r5;
	r7.xw = r1.xy;
	r7.yz = r6.xz;
	r8.xy = r7.yz;
	r8.zw = r5.xy;
	r8.yzw = (r4.yyy != 0) ? r7.xzw : r8.yzw;
	r6.xw = r1.zw;
	r6.z = r2.y;
	r5.y = r6.z;
	r1.yzw = (r4.yyy != 0) ? r6.xzw : r5.yzw;
	r1.x = r6.y;
	r1 = (r4.x != 0) ? r6 : r1;
	r2 = (r4.x != 0) ? r7 : r8;
	r0.w = (0 >= asfloat(r2.x)) ? -1 : 0;
	r2 = (r0.w != 0) ? int4(1065353216, 0, 0, 0) : r2;
	r0.w = asint(dot(asfloat(r2), asfloat(r2)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r2 = asint(asfloat(r0.w) * asfloat(r2));
	r0.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r4 = asint(asfloat(r0.w) * i.texcoord1.xyzz);
	r5.xyz = asint(log2(abs(asfloat(r4.xyw))));
	r5.xyz = asint(asfloat(r5.xyz) * abs(cb0[15].xxx));
	r5.xyz = asint(exp2(asfloat(r5.xyz)));
	r0.w = asint(asfloat(r5.y) + asfloat(r5.x));
	r0.w = asint(asfloat(r5.z) + asfloat(r0.w));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(1 / asfloat(r0.w));
	r5.xyz = asint(asfloat(r0.www) * asfloat(r5.xyz));
	r4 = (asfloat(r4) < float4(0, 0, 0, 0)) ? -1 : 0;
	r4 = (r4 != 0) ? int4(-1082130432, -1082130432, 1065353216, -1082130432) : int4(1065353216, 1065353216, -1082130432, 1065353216);
	r6 = asint(cb0[16].xyxy * float4(0.100000001, 0.100000001, 0.100000001, 0.100000001));
	r0.w = asint(asfloat(r6.z) * i.texcoord.x);
	r3.w = asint(i.texcoord.z);
	r7.y = asint(asfloat(r0.w) * -1);
	r7.z = asint(asfloat(r6.w) * asfloat(r3.w));
	r7.yz = asint(asfloat(r7.yz) + cb0[16].zw);
	r6 = asint(i.texcoord.zxyy * asfloat(r6.xzyw) + cb0[16].zzww);
	r7.x = asint(asfloat(r4.y) * asfloat(r7.y));
	r6.xy = asint(asfloat(r4.xz) * asfloat(r6.xy));
	r8.xy = asint(ddx(asfloat(r6.xz)));
	r8.zw = asint(ddy(asfloat(r6.xz)));
	r9.xy = asint(ddx(asfloat(r7.xz)));
	r9.zw = asint(ddy(asfloat(r7.xz)));
	r10.xy = ddx(asfloat(r6.yw));
	r10.zw = ddy(asfloat(r6.yw));
	r11 = asfloat(r1.xywz) * cb0[14].x;
	r12.x = asint(r11.x);
	r12.yzw = asint(cb0[14].yyy * float3(0.5, 9.5, 1.5));
	r13.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r12.xy), 0));
	r13.yzw = asint(float3(0, 0, 1));
	r14.z = r11.y;
	r14.xw = cb0[14].yy * float2(0.5, 1.5);
	r15.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r14.zx, 0);
	r15.yzw = float3(0, 0, 1);
	r16.x = asint(r11.w);
	r16.yw = asint(cb0[14].yy * float2(0.5, 1.5));
	r17.x = _PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r16.xy), 0);
	r17.yzw = float3(0, 0, 1);
	r11.xw = cb0[14].yy * float2(0.5, 1.5);
	r18.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r11.zx, 0);
	r18.yzw = float3(0, 0, 1);
	r19.xy = asint(asfloat(r6.xz) * asfloat(r13.xy) + asfloat(r13.zw));
	r20.xy = asint(asfloat(r7.xz) * asfloat(r13.xy) + asfloat(r13.zw));
	r21.xy = asint(asfloat(r6.yw) * asfloat(r13.xy) + asfloat(r13.zw));
	r22.xy = asint(asfloat(r6.xz) * r15.xy + r15.zw);
	r23.xy = asint(asfloat(r7.xz) * r15.xy + r15.zw);
	r24.xy = asint(asfloat(r6.yw) * r15.xy + r15.zw);
	r25.xy = asint(asfloat(r6.xz) * r17.xy + r17.zw);
	r26.xy = asint(asfloat(r7.xz) * r17.xy + r17.zw);
	r27.xy = asint(asfloat(r6.yw) * r17.xy + r17.zw);
	r28.xy = asint(asfloat(r6.xz) * r18.xy + r18.zw);
	r7.xy = asint(asfloat(r7.xz) * r18.xy + r18.zw);
	r6.xy = asint(asfloat(r6.yw) * r18.xy + r18.zw);
	r29 = asfloat(r8) * asfloat(r13.xyxy);
	r30 = asfloat(r8) * r15.xyxy;
	r31 = asfloat(r2.y) * r30;
	r31 = r29 * asfloat(r2.x) + r31;
	r32 = asfloat(r8) * r17.xyxy;
	r31 = r32 * asfloat(r2.z) + r31;
	r8 = asint(asfloat(r8) * r18.xyxy);
	r31 = asfloat(r8) * asfloat(r2.w) + r31;
	r33 = asfloat(r9) * asfloat(r13.xyxy);
	r34 = asfloat(r9) * r15.xyxy;
	r35 = asfloat(r2.y) * r34;
	r35 = r33 * asfloat(r2.x) + r35;
	r36 = asfloat(r9) * r17.xyxy;
	r35 = r36 * asfloat(r2.z) + r35;
	r9 = asint(asfloat(r9) * r18.xyxy);
	r35 = asfloat(r9) * asfloat(r2.w) + r35;
	r13 = asint(r10 * asfloat(r13.xyxy));
	r15 = r10 * r15.xyxy;
	r37 = asint(asfloat(r2.y) * r15);
	r37 = asint(asfloat(r13) * asfloat(r2.x) + asfloat(r37));
	r17 = r10 * r17.xyxy;
	r37 = asint(r17 * asfloat(r2.z) + asfloat(r37));
	r10 = r10 * r18.xyxy;
	r18 = r10 * asfloat(r2.w) + asfloat(r37);
	r37.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r12.xz), 0));
	r37.yzw = asint(float3(0, 0, 1));
	r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r37.xx)) ? -1 : 0;
	r0.w = asint(asfloat(r5.z) + asfloat(r5.x));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(1 / asfloat(r0.w));
	r37.xz = asint(asfloat(r0.ww) * asfloat(r5.xz));
	r37.y = 0;
	r38 = (r12.zzz != 0) ? r37.xyz : r5.xyz;
	r38 = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r38.xyz;
	r39.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r38.xyz)) ? -1 : 0;
	if (r39.x != 0) {
		r19.z = r1.x;
		r40.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r19.xyz), r31.xyx, r31.zwz));
		r40.yzw = asint(float3(0, 0, 1));
	} else {
		r40 = int4(0, 0, 0, 0);
	}
	if (r39.y != 0) {
		r20.z = r1.x;
		r41.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r20.xyz), r35.xyx, r35.zwz));
		r41.yzw = asint(float3(0, 0, 1));
	} else {
		r41 = int4(0, 0, 0, 0);
	}
	if (r39.z != 0) {
		r21.z = r1.x;
		r39.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r21.xyz), r18.xyx, r18.zwz));
		r39.yzw = asint(float3(0, 0, 1));
	} else {
		r39 = int4(0, 0, 0, 0);
	}
	r0.w = asint(dot(asfloat(r38.xyz), float3(1, 1, 1)));
	r38 = asint(asfloat(r38.xyz) / asfloat(r0.www));
	r42.x = r40.w;
	r42.y = r41.w;
	r42.z = r39.w;
	r38 = asint(asfloat(r38.xyz) * float3(3, 3, 3) + asfloat(r42.xyz));
	r0.w = asint(max(asfloat(r38.y), asfloat(r38.x)));
	r0.w = asint(max(asfloat(r38.z), asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) + -(cb0[11].x));
	r38 = asint(-(asfloat(r0.www)) + asfloat(r38.xyz));
	r38 = asint(max(asfloat(r38.xyz), float3(0, 0, 0)));
	r0.w = asint(dot(asfloat(r38.xyz), float3(1, 1, 1)));
	r38 = asint(asfloat(r38.xyz) / asfloat(r0.www));
	r41 = asint(asfloat(r38.y) * asfloat(r41));
	r40 = asint(asfloat(r40) * asfloat(r38.x) + asfloat(r41));
	r39 = asint(asfloat(r39) * asfloat(r38.z) + asfloat(r40));
	r40.xyz = (float3(0, 0, 0) < asfloat(r2.yzw)) ? -1 : 0;
	if (r40.x != 0) {
		r14.y = cb0[14].y * 9.5;
		r41.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r14.zy, 0));
		r41.yzw = asint(float3(0, 0, 1));
		r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r41.xx)) ? -1 : 0;
		r41.xyz = (r12.zzz != 0) ? r37.xyz : r5.xyz;
		r41.xyz = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r41.xyz;
		r42.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r41.xyz)) ? -1 : 0;
		if (r42.x != 0) {
			r22.z = r1.y;
			r43.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r22.xyz), r31.xyx, r31.zwz));
			r43.yzw = asint(float3(0, 0, 1));
		} else {
			r43 = int4(0, 0, 0, 0);
		}
		if (r42.y != 0) {
			r23.z = r1.y;
			r44.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r23.xyz), r35.xyx, r35.zwz));
			r44.yzw = asint(float3(0, 0, 1));
		} else {
			r44 = int4(0, 0, 0, 0);
		}
		if (r42.z != 0) {
			r24.z = r1.y;
			r42.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r24.xyz), r18.xyx, r18.zwz));
			r42.yzw = asint(float3(0, 0, 1));
		} else {
			r42 = int4(0, 0, 0, 0);
		}
		r0.w = asint(dot(asfloat(r41.xyz), float3(1, 1, 1)));
		r41.xyz = asint(asfloat(r41.xyz) / asfloat(r0.www));
		r45.x = asfloat(r43.w);
		r45.y = asfloat(r44.w);
		r45.z = asfloat(r42.w);
		r41.xyz = asint(asfloat(r41.xyz) * float3(3, 3, 3) + r45.xyz);
		r0.w = asint(max(asfloat(r41.y), asfloat(r41.x)));
		r0.w = asint(max(asfloat(r41.z), asfloat(r0.w)));
		r0.w = asint(asfloat(r0.w) + -(cb0[11].x));
		r41.xyz = asint(-(asfloat(r0.www)) + asfloat(r41.xyz));
		r41.xyz = asint(max(asfloat(r41.xyz), float3(0, 0, 0)));
		r0.w = asint(dot(asfloat(r41.xyz), float3(1, 1, 1)));
		r41.xyz = asint(asfloat(r41.xyz) / asfloat(r0.www));
		r44 = asint(asfloat(r41.y) * asfloat(r44));
		r43 = asint(asfloat(r43) * asfloat(r41.x) + asfloat(r44));
		r42 = asint(asfloat(r42) * asfloat(r41.z) + asfloat(r43));
	} else {
		r41.xyz = r5.xyz;
		r42 = int4(0, 0, 0, 0);
	}
	if (r40.y != 0) {
		r16.z = asint(cb0[14].y * 9.5);
		r43.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r16.xz), 0));
		r43.yzw = asint(float3(0, 0, 1));
		r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r43.xx)) ? -1 : 0;
		r40.xyw = (r12.zzz != 0) ? r37.xyz : r5.xyz;
		r40.xyw = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r40.xyw;
		r43.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r40.xyw)) ? -1 : 0;
		if (r43.x != 0) {
			r25.z = r1.z;
			r44.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r25.xyz), r31.xyx, r31.zwz));
			r44.yzw = asint(float3(0, 0, 1));
		} else {
			r44 = int4(0, 0, 0, 0);
		}
		if (r43.y != 0) {
			r26.z = r1.z;
			r45.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r26.xyz), r35.xyx, r35.zwz);
			r45.yzw = float3(0, 0, 1);
		} else {
			r45 = float4(0, 0, 0, 0);
		}
		if (r43.z != 0) {
			r27.z = r1.z;
			r43.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r27.xyz), r18.xyx, r18.zwz));
			r43.yzw = asint(float3(0, 0, 1));
		} else {
			r43 = int4(0, 0, 0, 0);
		}
		r0.w = asint(dot(asfloat(r40.xyw), float3(1, 1, 1)));
		r40.xyw = asint(asfloat(r40.xyw) / asfloat(r0.www));
		r46.x = asfloat(r44.w);
		r46.y = r45.w;
		r46.z = asfloat(r43.w);
		r40.xyw = asint(asfloat(r40.xyw) * float3(3, 3, 3) + r46.xyz);
		r0.w = asint(max(asfloat(r40.y), asfloat(r40.x)));
		r0.w = asint(max(asfloat(r40.w), asfloat(r0.w)));
		r0.w = asint(asfloat(r0.w) + -(cb0[11].x));
		r40.xyw = asint(-(asfloat(r0.www)) + asfloat(r40.xyw));
		r40.xyw = asint(max(asfloat(r40.xyw), float3(0, 0, 0)));
		r0.w = asint(dot(asfloat(r40.xyw), float3(1, 1, 1)));
		r40.xyw = asint(asfloat(r40.xyw) / asfloat(r0.www));
		r45 = asfloat(r40.y) * r45;
		r44 = asint(asfloat(r44) * asfloat(r40.x) + r45);
		r43 = asint(asfloat(r43) * asfloat(r40.w) + asfloat(r44));
	} else {
		r40.xyw = r5.xyz;
		r43 = int4(0, 0, 0, 0);
	}
	if (r40.z != 0) {
		r11.y = cb0[14].y * 9.5;
		r44.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.zy, 0));
		r44.yzw = asint(float3(0, 0, 1));
		r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r44.xx)) ? -1 : 0;
		r37.xyz = (r12.zzz != 0) ? r37.xyz : r5.xyz;
		r37.xyz = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r37.xyz;
		r44.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r37.xyz)) ? -1 : 0;
		if (r44.x != 0) {
			r28.z = r1.w;
			r31.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r28.xyz), r31.xyx, r31.zwz);
			r31.yzw = float3(0, 0, 1);
		} else {
			r31 = float4(0, 0, 0, 0);
		}
		if (r44.y != 0) {
			r7.z = r1.w;
			r35.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r7.xyz), r35.xyx, r35.zwz);
			r35.yzw = float3(0, 0, 1);
		} else {
			r35 = float4(0, 0, 0, 0);
		}
		if (r44.z != 0) {
			r6.z = r1.w;
			r18.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r6.xyz), r18.xyx, r18.zwz);
			r18.yzw = float3(0, 0, 1);
		} else {
			r18 = float4(0, 0, 0, 0);
		}
		r0.w = asint(dot(asfloat(r37.xyz), float3(1, 1, 1)));
		r37.xyz = asint(asfloat(r37.xyz) / asfloat(r0.www));
		r44.x = asint(r31.w);
		r44.y = asint(r35.w);
		r44.z = asint(r18.w);
		r37.xyz = asint(asfloat(r37.xyz) * float3(3, 3, 3) + asfloat(r44.xyz));
		r0.w = asint(max(asfloat(r37.y), asfloat(r37.x)));
		r0.w = asint(max(asfloat(r37.z), asfloat(r0.w)));
		r0.w = asint(asfloat(r0.w) + -(cb0[11].x));
		r37.xyz = asint(-(asfloat(r0.www)) + asfloat(r37.xyz));
		r37.xyz = asint(max(asfloat(r37.xyz), float3(0, 0, 0)));
		r0.w = asint(dot(asfloat(r37.xyz), float3(1, 1, 1)));
		r5.xyz = asint(asfloat(r37.xyz) / asfloat(r0.www));
		r35 = asfloat(r5.y) * r35;
		r31 = r31 * asfloat(r5.x) + r35;
		r18 = r18 * asfloat(r5.z) + r31;
	} else {
		r18 = float4(0, 0, 0, 0);
	}
	r31.x = _PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r12.xw), 0);
	r31.yzw = float3(0, 0, 1);
	r35.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r14.zw, 0);
	r35.yzw = float3(0, 0, 1);
	r37.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r16.xw), 0));
	r37.yzw = asint(float3(0, 0, 1));
	r44.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.zw, 0));
	r44.yzw = asint(float3(0, 0, 1));
	r44.x = asint(r31.w);
	r44.y = asint(r35.w);
	r44.z = r37.w;
	r31 = asfloat(r44) + cb0[11].x;
	r31 = max(r31, float4(0.0000999999975, 0.0000999999975, 0.0000999999975, 0.0000999999975));
	r31 = min(r31, float4(1, 1, 1, 1));
	r0.w = asint(dot(r31, asfloat(r2)));
	r3.w = asint(max(asfloat(r39.w), 0.00100000005));
	r31.x = asfloat(r2.x) * asfloat(r3.w);
	r2.x = asint(max(asfloat(r42.w), 0.00100000005));
	r31.y = asfloat(r2.x) * asfloat(r2.y);
	r2.x = asint(max(asfloat(r43.w), 0.00100000005));
	r31.z = asfloat(r2.x) * asfloat(r2.z);
	r2.x = asint(max(r18.w, 0.00100000005));
	r31.w = asfloat(r2.x) * asfloat(r2.w);
	r2.x = asint(max(r31.z, r31.y));
	r2.x = asint(max(asfloat(r2.x), r31.x));
	r2.x = asint(max(r31.w, asfloat(r2.x)));
	r0.w = asint(asfloat(r0.w) * asfloat(r2.x));
	r0.w = asint(max(asfloat(r0.w), 0.0000999999975));
	r2.x = asint(-(asfloat(r0.w)) + asfloat(r2.x));
	r0.w = asint(1 / asfloat(r0.w));
	r2 = asint(-(asfloat(r2.x)) + r31);
	r2 = asint(saturate(asfloat(r0.w) * asfloat(r2)));
	r0.w = asint(asfloat(r2.y) + asfloat(r2.x));
	r0.w = asint(asfloat(r2.z) + asfloat(r0.w));
	r0.w = asint(asfloat(r2.w) + asfloat(r0.w));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(1 / asfloat(r0.w));
	r2 = asint(asfloat(r0.w) * asfloat(r2));
	r30 = asfloat(r2.y) * r30;
	r29 = r29 * asfloat(r2.x) + r30;
	r29 = r32 * asfloat(r2.z) + r29;
	r8 = asint(asfloat(r8) * asfloat(r2.w) + r29);
	r29 = asfloat(r2.y) * r34;
	r29 = r33 * asfloat(r2.x) + r29;
	r29 = r36 * asfloat(r2.z) + r29;
	r9 = asint(asfloat(r9) * asfloat(r2.w) + r29);
	r15 = asfloat(r2.y) * r15;
	r13 = asint(asfloat(r13) * asfloat(r2.x) + r15);
	r13 = asint(r17 * asfloat(r2.z) + asfloat(r13));
	r10 = r10 * asfloat(r2.w) + asfloat(r13);
	r12.yzw = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r38.xyz)) ? -1 : 0;
	if (r12.y != 0) {
		r19.w = r1.x;
		r13.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r19.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz);
		r13.xyw = asint(float3(1, 0, 0));
	} else {
		r13.xyz = int3(1056964608, 1056964608, 0);
	}
	if (r12.z != 0) {
		r20.w = r1.x;
		r15.z = _NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r20.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz;
		r15.xyw = float3(1, 0, 0);
	} else {
		r15.xyz = float3(0.5, 0.5, 0);
	}
	if (r12.w != 0) {
		r21.w = r1.x;
		r17.z = _NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r21.xyw), r10.xyx, r10.zwz).wyxz;
		r17.xyw = float3(1, 0, 0);
	} else {
		r17.xyz = float3(0.5, 0.5, 0);
	}
	r19.yz = asint(asfloat(r13.xy) * float2(2, 2) + float2(-1, -1));
	r20.yz = asint(r15.xy * float2(2, 2) + float2(-1, -1));
	r21.yz = asint(r17.xy * float2(2, 2) + float2(-1, -1));
	r19.x = asint(asfloat(r4.x) * asfloat(r19.y));
	r20.x = asint(asfloat(r4.y) * asfloat(r20.y));
	r21.x = asint(asfloat(r4.z) * asfloat(r21.y));
	r12.yz = asint(i.texcoord1.zy);
	r12.w = asint(abs(i.texcoord1.x));
	r12.yzw = asint(asfloat(r12.yzw) + float3(0, 0, 1));
	r16.yz = asint(-(asfloat(r19.xz)));
	r16.w = 1065353216;
	r0.w = asint(dot(asfloat(r12.yzw), asfloat(r16.yzw)));
	r13.xyw = asint(asfloat(r0.www) * asfloat(r12.yzw));
	r13.xyw = asint(asfloat(r13.xyw) / asfloat(r12.www));
	r19.yzw = asint(-(asfloat(r16.yzw)) + asfloat(r13.xyw));
	r29.xy = i.texcoord1.xz;
	r29.z = abs(i.texcoord1.y);
	r13.xyw = asint(r29.xyz + float3(0, 0, 1));
	r20.xy = asint(asfloat(r20.xz) * float2(1, -1));
	r20.z = 1065353216;
	r0.w = asint(dot(asfloat(r13.xyw), asfloat(r20.xyz)));
	r15.xyw = asfloat(r0.www) * asfloat(r13.xyw);
	r15.xyw = r15.xyw / asfloat(r13.www);
	r20.xyz = asint(-(asfloat(r20.xyz)) + r15.xyw);
	r29.xy = i.texcoord1.xy;
	r29.z = abs(i.texcoord1.z);
	r15.xyw = r29.xyz + float3(0, 0, 1);
	r21.xy = asint(-(asfloat(r21.xz)));
	r21.z = 1065353216;
	r0.w = asint(dot(r15.xyw, asfloat(r21.xyz)));
	r16.yzw = asint(asfloat(r0.www) * r15.xyw);
	r16.yzw = asint(asfloat(r16.yzw) / r15.www);
	r21.xyz = asint(-(asfloat(r21.xyz)) + asfloat(r16.yzw));
	r19.x = asint(asfloat(r4.x) * asfloat(r19.w));
	r20.w = asint(asfloat(r4.y) * asfloat(r20.z));
	r21.w = asint(asfloat(r4.w) * asfloat(r21.z));
	r16.yzw = asint(asfloat(r38.yyy) * asfloat(r20.xwy));
	r16.yzw = asint(asfloat(r19.xzy) * asfloat(r38.xxx) + asfloat(r16.yzw));
	r16.yzw = asint(asfloat(r21.xyw) * asfloat(r38.zzz) + asfloat(r16.yzw));
	r17.x = dot(i.texcoord2.xyz, asfloat(r16.yzw));
	r17.y = dot(-(asfloat(r0.xyz)), asfloat(r16.yzw));
	r0.w = asint(asfloat(r38.y) * r15.z);
	r0.w = asint(asfloat(r13.z) * asfloat(r38.x) + asfloat(r0.w));
	r19.z = asint(r17.z * asfloat(r38.z) + asfloat(r0.w));
	r16.yzw = (float3(0, 0, 0) < asfloat(r2.yzw)) ? -1 : 0;
	if (r16.y != 0) {
		r20.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r41.xyz)) ? -1 : 0;
		if (r20.x != 0) {
			r22.w = r1.y;
			r21.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r22.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz);
			r21.xyw = asint(float3(1, 0, 0));
		} else {
			r21.xyz = int3(1056964608, 1056964608, 0);
		}
		if (r20.y != 0) {
			r23.w = r1.y;
			r22.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r23.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz);
			r22.xyw = asint(float3(1, 0, 0));
		} else {
			r22.xyz = int3(1056964608, 1056964608, 0);
		}
		if (r20.z != 0) {
			r24.w = r1.y;
			r20.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r24.xyw), r10.xyx, r10.zwz).wyxz);
			r20.xyw = asint(float3(1, 0, 0));
		} else {
			r20.xyz = int3(1056964608, 1056964608, 0);
		}
		r23.yz = asint(asfloat(r21.xy) * float2(2, 2) + float2(-1, -1));
		r24.yz = asint(asfloat(r22.xy) * float2(2, 2) + float2(-1, -1));
		r29.yz = asfloat(r20.xy) * float2(2, 2) + float2(-1, -1);
		r23.x = asint(asfloat(r4.x) * asfloat(r23.y));
		r24.x = asint(asfloat(r4.y) * asfloat(r24.y));
		r29.x = asfloat(r4.z) * r29.y;
		r23.yz = asint(-(asfloat(r23.xz)));
		r23.w = 1065353216;
		r0.w = asint(dot(asfloat(r12.yzw), asfloat(r23.yzw)));
		r20.xyw = asint(asfloat(r0.www) * asfloat(r12.yzw));
		r20.xyw = asint(asfloat(r20.xyw) / asfloat(r12.www));
		r23.yzw = asint(-(asfloat(r23.yzw)) + asfloat(r20.xyw));
		r24.xy = asint(asfloat(r24.xz) * float2(1, -1));
		r24.z = 1065353216;
		r0.w = asint(dot(asfloat(r13.xyw), asfloat(r24.xyz)));
		r20.xyw = asint(asfloat(r0.www) * asfloat(r13.xyw));
		r20.xyw = asint(asfloat(r20.xyw) / asfloat(r13.www));
		r24.xyz = asint(-(asfloat(r24.xyz)) + asfloat(r20.xyw));
		r29.xy = -(r29.xz);
		r29.z = 1;
		r0.w = asint(dot(r15.xyw, r29.xyz));
		r20.xyw = asint(asfloat(r0.www) * r15.xyw);
		r20.xyw = asint(asfloat(r20.xyw) / r15.www);
		r29.xyz = -(r29.xyz) + asfloat(r20.xyw);
		r23.x = asint(asfloat(r4.x) * asfloat(r23.w));
		r24.w = asint(asfloat(r4.y) * asfloat(r24.z));
		r29.w = asfloat(r4.w) * r29.z;
		r20.xyw = asint(asfloat(r41.yyy) * asfloat(r24.xwy));
		r20.xyw = asint(asfloat(r23.xzy) * asfloat(r41.xxx) + asfloat(r20.xyw));
		r20.xyw = asint(r29.xyw * asfloat(r41.zzz) + asfloat(r20.xyw));
		r21.x = asint(dot(i.texcoord2.xyz, asfloat(r20.xyw)));
		r21.y = asint(dot(-(asfloat(r0.xyz)), asfloat(r20.xyw)));
		r0.w = asint(asfloat(r41.y) * asfloat(r22.z));
		r0.w = asint(asfloat(r21.z) * asfloat(r41.x) + asfloat(r0.w));
		r20.z = asint(asfloat(r20.z) * asfloat(r41.z) + asfloat(r0.w));
	} else {
		r21.xy = int2(0, 0);
		r20.z = 0;
	}
	if (r16.z != 0) {
		r22.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r40.xyw)) ? -1 : 0;
		if (r22.x != 0) {
			r25.w = r1.z;
			r23.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r25.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz);
			r23.xyw = asint(float3(1, 0, 0));
		} else {
			r23.xyz = int3(1056964608, 1056964608, 0);
		}
		if (r22.y != 0) {
			r26.w = r1.z;
			r24.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r26.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz);
			r24.xyw = asint(float3(1, 0, 0));
		} else {
			r24.xyz = int3(1056964608, 1056964608, 0);
		}
		if (r22.z != 0) {
			r27.w = r1.z;
			r22.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r27.xyw), r10.xyx, r10.zwz).wyxz);
			r22.xyw = asint(float3(1, 0, 0));
		} else {
			r22.xyz = int3(1056964608, 1056964608, 0);
		}
		r25.yz = asint(asfloat(r23.xy) * float2(2, 2) + float2(-1, -1));
		r26.yz = asint(asfloat(r24.xy) * float2(2, 2) + float2(-1, -1));
		r27.yz = asint(asfloat(r22.xy) * float2(2, 2) + float2(-1, -1));
		r25.x = asint(asfloat(r4.x) * asfloat(r25.y));
		r26.x = asint(asfloat(r4.y) * asfloat(r26.y));
		r27.x = asint(asfloat(r4.z) * asfloat(r27.y));
		r25.yz = asint(-(asfloat(r25.xz)));
		r25.w = 1065353216;
		r0.w = asint(dot(asfloat(r12.yzw), asfloat(r25.yzw)));
		r22.xyw = asint(asfloat(r0.www) * asfloat(r12.yzw));
		r22.xyw = asint(asfloat(r22.xyw) / asfloat(r12.www));
		r25.yzw = asint(-(asfloat(r25.yzw)) + asfloat(r22.xyw));
		r26.xy = asint(asfloat(r26.xz) * float2(1, -1));
		r26.z = 1065353216;
		r0.w = asint(dot(asfloat(r13.xyw), asfloat(r26.xyz)));
		r22.xyw = asint(asfloat(r0.www) * asfloat(r13.xyw));
		r22.xyw = asint(asfloat(r22.xyw) / asfloat(r13.www));
		r26.xyz = asint(-(asfloat(r26.xyz)) + asfloat(r22.xyw));
		r27.xy = asint(-(asfloat(r27.xz)));
		r27.z = 1065353216;
		r0.w = asint(dot(r15.xyw, asfloat(r27.xyz)));
		r22.xyw = asint(asfloat(r0.www) * r15.xyw);
		r22.xyw = asint(asfloat(r22.xyw) / r15.www);
		r27.xyz = asint(-(asfloat(r27.xyz)) + asfloat(r22.xyw));
		r25.x = asint(asfloat(r4.x) * asfloat(r25.w));
		r26.w = asint(asfloat(r4.y) * asfloat(r26.z));
		r27.w = asint(asfloat(r4.w) * asfloat(r27.z));
		r22.xyw = asint(asfloat(r40.yyy) * asfloat(r26.xwy));
		r22.xyw = asint(asfloat(r25.xzy) * asfloat(r40.xxx) + asfloat(r22.xyw));
		r22.xyw = asint(asfloat(r27.xyw) * asfloat(r40.www) + asfloat(r22.xyw));
		r23.x = asint(dot(i.texcoord2.xyz, asfloat(r22.xyw)));
		r23.y = asint(dot(-(asfloat(r0.xyz)), asfloat(r22.xyw)));
		r0.w = asint(asfloat(r40.y) * asfloat(r24.z));
		r0.w = asint(asfloat(r23.z) * asfloat(r40.x) + asfloat(r0.w));
		r22.z = asint(asfloat(r22.z) * asfloat(r40.w) + asfloat(r0.w));
	} else {
		r23.xy = int2(0, 0);
		r22.z = 0;
	}
	if (r16.w != 0) {
		r16.yzw = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r5.xyz)) ? -1 : 0;
		if (r16.y != 0) {
			r28.w = r1.w;
			r8.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r28.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz);
			r8.xyw = asint(float3(1, 0, 0));
		} else {
			r8.xyz = int3(1056964608, 1056964608, 0);
		}
		if (r16.z != 0) {
			r7.w = r1.w;
			r7.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r7.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz);
			r7.xyw = asint(float3(1, 0, 0));
		} else {
			r7.xyz = int3(1056964608, 1056964608, 0);
		}
		if (r16.w != 0) {
			r6.w = r1.w;
			r6.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r6.xyw), r10.xyx, r10.zwz).wyxz);
			r6.xyw = asint(float3(1, 0, 0));
		} else {
			r6.xyz = int3(1056964608, 1056964608, 0);
		}
		r9.yz = asint(asfloat(r8.xy) * float2(2, 2) + float2(-1, -1));
		r10.yz = asfloat(r7.xy) * float2(2, 2) + float2(-1, -1);
		r24.yz = asint(asfloat(r6.xy) * float2(2, 2) + float2(-1, -1));
		r9.x = asint(asfloat(r4.x) * asfloat(r9.y));
		r10.x = asfloat(r4.y) * r10.y;
		r24.x = asint(asfloat(r4.z) * asfloat(r24.y));
		r1.yz = asint(-(asfloat(r9.xz)));
		r1.w = 1065353216;
		r0.w = asint(dot(asfloat(r12.yzw), asfloat(r1.yzw)));
		r6.xyw = asint(asfloat(r0.www) * asfloat(r12.yzw));
		r6.xyw = asint(asfloat(r6.xyw) / asfloat(r12.www));
		r9.yzw = asint(-(asfloat(r1.yzw)) + asfloat(r6.xyw));
		r10.xy = r10.xz * float2(1, -1);
		r10.z = 1;
		r0.w = asint(dot(asfloat(r13.xyw), r10.xyz));
		r1.yzw = asint(asfloat(r0.www) * asfloat(r13.xyw));
		r1.yzw = asint(asfloat(r1.yzw) / asfloat(r13.www));
		r10.xyz = -(r10.xyz) + asfloat(r1.yzw);
		r13.xy = asint(-(asfloat(r24.xz)));
		r13.z = 1065353216;
		r0.w = asint(dot(r15.xyw, asfloat(r13.xyz)));
		r1.yzw = asint(asfloat(r0.www) * r15.xyw);
		r1.yzw = asint(asfloat(r1.yzw) / r15.www);
		r13.xyz = asint(-(asfloat(r13.xyz)) + asfloat(r1.yzw));
		r9.x = asint(asfloat(r4.x) * asfloat(r9.w));
		r10.w = asfloat(r4.y) * r10.z;
		r13.w = asint(asfloat(r4.w) * asfloat(r13.z));
		r1.yzw = asint(asfloat(r5.yyy) * r10.xwy);
		r1.yzw = asint(asfloat(r9.xzy) * asfloat(r5.xxx) + asfloat(r1.yzw));
		r1.yzw = asint(asfloat(r13.xyw) * asfloat(r5.zzz) + asfloat(r1.yzw));
		r4.x = asint(dot(i.texcoord2.xyz, asfloat(r1.yzw)));
		r4.y = asint(dot(-(asfloat(r0.xyz)), asfloat(r1.yzw)));
		r0.w = asint(asfloat(r5.y) * asfloat(r7.z));
		r0.w = asint(asfloat(r8.z) * asfloat(r5.x) + asfloat(r0.w));
		r5.z = asint(asfloat(r6.z) * asfloat(r5.z) + asfloat(r0.w));
	} else {
		r4.xy = int2(0, 0);
		r5.z = 0;
	}
	r14.x = asfloat(r12.x);
	r14.yw = cb0[14].yy * float2(2.5, 2.5);
	r6.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r14.xy, 0));
	r6.yzw = asint(float3(0, 0, 1));
	r7.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r14.zw, 0));
	r7.yzw = asint(float3(0, 0, 1));
	r11.x = asfloat(r16.x);
	r11.yw = cb0[14].yy * float2(2.5, 2.5);
	r8.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.xy, 0));
	r8.yzw = asint(float3(0, 0, 1));
	r9.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.zw, 0));
	r9.yzw = asint(float3(0, 0, 1));
	r19.xy = asint(asfloat(r6.xx) * r17.xy);
	r20.xy = asint(asfloat(r7.xx) * asfloat(r21.xy));
	r22.xy = asint(asfloat(r8.xx) * asfloat(r23.xy));
	r5.xy = asint(asfloat(r4.xy) * asfloat(r9.xx));
	r1.yzw = asint(asfloat(r2.yyy) * asfloat(r42.xyz));
	r1.yzw = asint(asfloat(r39.xyz) * asfloat(r2.xxx) + asfloat(r1.yzw));
	r1.yzw = asint(asfloat(r43.xyz) * asfloat(r2.zzz) + asfloat(r1.yzw));
	r1.yzw = asint(r18.xyz * asfloat(r2.www) + asfloat(r1.yzw));
	r4.xyz = asint(asfloat(r2.yyy) * asfloat(r20.xyz));
	r4.xyz = asint(asfloat(r19.xyz) * asfloat(r2.xxx) + asfloat(r4.xyz));
	r2.xyz = asint(asfloat(r22.xyz) * asfloat(r2.zzz) + asfloat(r4.xyz));
	r2.xyz = asint(asfloat(r5.xyz) * asfloat(r2.www) + asfloat(r2.xyz));
	r0.w = asint(dot(asfloat(r2.xy), asfloat(r2.xy)));
	r0.w = asint(min(asfloat(r0.w), 1));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r2.w = asint(sqrt(asfloat(r0.w)));
	r3.z = r1.x;
	r4.x = asint(_Diffuse.SampleLevel(sampler__Diffuse, asfloat(r3.xyz), 11));
	r4.yzw = asint(float3(0, 0, 1));
	r0.w = asint(saturate(asfloat(r4.x) + 2));
	r3.x = asint(_NormalSAO.SampleLevel(sampler__NormalSAO, asfloat(r3.xyz), 11));
	r3.yzw = asint(float3(0, 0, 1));
	r1.x = asint(saturate(asfloat(r3.x) + 2));
	r0.w = asint(asfloat(r0.w) * asfloat(r1.x));
	r1.xyz = asint(asfloat(r0.www) * asfloat(r1.yzw));
	r2.xyw = asint(asfloat(r0.www) * asfloat(r2.xyw));
	r3.xyz = asint(-(i.texcoord.xyz) + cb2[0].xyz);
	r0.w = asint(dot(asfloat(r3.xyz), asfloat(r3.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r4.xyz = asint(asfloat(r0.www) * asfloat(r3.xyz));
	r5.xyz = asint(-(i.texcoord.xyz) + cb1[4].xyz);
	r1.w = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r5.xyz = asint(asfloat(r1.www) * asfloat(r5.xyz));
	r0.xyz = asint(-(asfloat(r0.xyz)) * asfloat(r2.yyy));
	r0.xyz = asint(asfloat(r2.xxx) * i.texcoord2.xyz + asfloat(r0.xyz));
	r0.xyz = asint(asfloat(r2.www) * i.texcoord1.xyz + asfloat(r0.xyz));
	r1.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r1.www));
	r2.xyw = asint(i.texcoord.yyy * cb0[5].xyz);
	r2.xyw = asint(cb0[4].xyz * i.texcoord.xxx + asfloat(r2.xyw));
	r2.xyw = asint(cb0[6].xyz * i.texcoord.zzz + asfloat(r2.xyw));
	r2.xyw = asint(asfloat(r2.xyw) + cb0[7].xyz);
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r6.xyz = asint(i.texcoord.yyy * cb3[2].xyz);
		r6.xyz = asint(cb3[1].xyz * i.texcoord.xxx + asfloat(r6.xyz));
		r6.xyz = asint(cb3[3].xyz * i.texcoord.zzz + asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r6.xyz) + cb3[4].xyz);
		r6.xyz = (r1.www != 0) ? r6.xyz : asint(i.texcoord.xyz);
		r6.xyz = asint(asfloat(r6.xyz) + -(cb3[6].xyz));
		r6.yzw = asint(asfloat(r6.xyz) * cb3[5].xyz);
		r1.w = asint(asfloat(r6.y) * 0.25 + 0.75);
		r3.w = asint(cb3[0].z * 0.5 + 0.75);
		r6.x = asint(max(asfloat(r1.w), asfloat(r3.w)));
		r6.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r6.xzw)));
		r6.yzw = asint(float3(0, 0, 1));
	} else {
		r6 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r1.w = asint(saturate(dot(asfloat(r6), cb2[46])));
	r2.x = asint(dot(asfloat(r2.xyw), asfloat(r2.xyw)));
	r6.x = asint(_LightTexture0.Sample(sampler__LightTexture0, asfloat(r2.xx)));
	r6.yzw = asint(float3(0, 0, 1));
	r1.w = asint(asfloat(r1.w) * asfloat(r6.x));
	r2.xyw = asint(asfloat(r1.www) * cb0[2].xyz);
	r1.w = asint(-(asfloat(r2.z)) + 1);
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r0.www) + asfloat(r5.xyz));
	r0.w = asint(dot(asfloat(r3.xyz), asfloat(r3.xyz)));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r3.xyz = asint(asfloat(r0.www) * asfloat(r3.xyz));
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r5.xyz)));
	r2.z = asint(saturate(dot(asfloat(r0.xyz), asfloat(r4.xyz))));
	r0.x = asint(saturate(dot(asfloat(r0.xyz), asfloat(r3.xyz))));
	r0.y = asint(saturate(dot(asfloat(r4.xyz), asfloat(r3.xyz))));
	r0.z = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.z = asint(dot(asfloat(r0.zz), asfloat(r1.ww)));
	r0.z = asint(asfloat(r0.z) + -0.5);
	r3.x = asint(-(asfloat(r2.z)) + 1);
	r3.y = asint(asfloat(r3.x) * asfloat(r3.x));
	r3.y = asint(asfloat(r3.y) * asfloat(r3.y));
	r3.x = asint(asfloat(r3.x) * asfloat(r3.y));
	r3.x = asint(asfloat(r0.z) * asfloat(r3.x) + 1);
	r3.y = asint(-(abs(asfloat(r0.w))) + 1);
	r3.z = asint(asfloat(r3.y) * asfloat(r3.y));
	r3.z = asint(asfloat(r3.z) * asfloat(r3.z));
	r3.y = asint(asfloat(r3.y) * asfloat(r3.z));
	r0.z = asint(asfloat(r0.z) * asfloat(r3.y) + 1);
	r0.z = asint(asfloat(r0.z) * asfloat(r3.x));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r1.w = asint(max(asfloat(r1.w), 0.00200000009));
	r3.x = asint(-(asfloat(r1.w)) + 1);
	r3.y = asint(abs(asfloat(r0.w)) * asfloat(r3.x) + asfloat(r1.w));
	r3.x = asint(asfloat(r2.z) * asfloat(r3.x) + asfloat(r1.w));
	r0.w = asint(abs(asfloat(r0.w)) * asfloat(r3.x));
	r0.w = asint(asfloat(r2.z) * asfloat(r3.y) + asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) + 0.00000999999975);
	r0.w = asint(0.5 / asfloat(r0.w));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r3.x = asint(asfloat(r0.x) * asfloat(r1.w) + -(asfloat(r0.x)));
	r0.x = asint(asfloat(r3.x) * asfloat(r0.x) + 1);
	r1 = asint(asfloat(r1) * float4(0.959999979, 0.959999979, 0.959999979, 0.318309873));
	r0.x = asint(asfloat(r0.x) * asfloat(r0.x) + 0.000000100000001);
	r0.x = asint(asfloat(r1.w) / asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * asfloat(r0.w));
	r0.x = asint(asfloat(r0.x) * 3.14159274);
	r0.xz = asint(asfloat(r2.zz) * asfloat(r0.xz));
	r0.x = asint(max(asfloat(r0.x), 0));
	r3.xyz = asint(asfloat(r0.zzz) * asfloat(r2.xyw));
	r0.xzw = asint(asfloat(r2.xyw) * asfloat(r0.xxx));
	r0.y = asint(-(asfloat(r0.y)) + 1);
	r1.w = asint(asfloat(r0.y) * asfloat(r0.y));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.y = asint(asfloat(r0.y) * asfloat(r1.w));
	r0.y = asint(asfloat(r0.y) * 0.959999979 + 0.0399999991);
	r0.xyz = asint(asfloat(r0.yyy) * asfloat(r0.xzw));
	o.xyz = asfloat(r1.xyz) * asfloat(r3.xyz) + asfloat(r0.xyz);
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
	float4 texcoord : TEXCOORD;
	uint sv_instanceid : SV_InstanceID;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
	float4 texcoord9 : TEXCOORD9;
	uint sv_instanceid : SV_InstanceID;
};

struct PS_IN
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
	float4 texcoord9 : TEXCOORD9;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _TerrainHeightmapTexture;
Texture2D _Control0;
Texture2D _Control1;
Texture2DArray _Diffuse;
Texture2DArray _NormalSAO;
Texture2D _PerTexProps;

SamplerState sampler__TerrainHeightmapTexture;
SamplerState sampler__Control0;
SamplerState sampler__Control1;
SamplerState sampler__Diffuse;
SamplerState sampler__NormalSAO;
SamplerState sampler__PerTexProps;

float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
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
float4 unity_BaseInstanceID;
float4 _UVScale;
float4 _Contrast;
float4 _Control0_TexelSize;
float4 _PerTexProps_TexelSize;
float4 _AlphaData;
float4 _TriplanarContrast;
float4 _TriplanarUVScale;

VS_OUT vert(VS_IN i)
{
float4 cb0[18];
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
cb0[16] = _TerrainHeightmapRecipSize;
cb0[17] = _TerrainHeightmapScale;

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

float4 cb3[1];
cb3[0] = float4(unity_BaseInstanceID.x, 0.0, 0.0, 0.0);

float4 cb4[64];
cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
cb4[2] = float4(0.0, 0.0, 0.0, 0.0);
cb4[3] = float4(0.0, 0.0, 0.0, 0.0);
cb4[4] = float4(0.0, 0.0, 0.0, 0.0);
cb4[5] = float4(0.0, 0.0, 0.0, 0.0);
cb4[6] = float4(0.0, 0.0, 0.0, 0.0);
cb4[7] = float4(0.0, 0.0, 0.0, 0.0);
cb4[8] = float4(0.0, 0.0, 0.0, 0.0);
cb4[9] = float4(0.0, 0.0, 0.0, 0.0);
cb4[10] = float4(0.0, 0.0, 0.0, 0.0);
cb4[11] = float4(0.0, 0.0, 0.0, 0.0);
cb4[12] = float4(0.0, 0.0, 0.0, 0.0);
cb4[13] = float4(0.0, 0.0, 0.0, 0.0);
cb4[14] = float4(0.0, 0.0, 0.0, 0.0);
cb4[15] = float4(0.0, 0.0, 0.0, 0.0);
cb4[16] = float4(0.0, 0.0, 0.0, 0.0);
cb4[17] = float4(0.0, 0.0, 0.0, 0.0);
cb4[18] = float4(0.0, 0.0, 0.0, 0.0);
cb4[19] = float4(0.0, 0.0, 0.0, 0.0);
cb4[20] = float4(0.0, 0.0, 0.0, 0.0);
cb4[21] = float4(0.0, 0.0, 0.0, 0.0);
cb4[22] = float4(0.0, 0.0, 0.0, 0.0);
cb4[23] = float4(0.0, 0.0, 0.0, 0.0);
cb4[24] = float4(0.0, 0.0, 0.0, 0.0);
cb4[25] = float4(0.0, 0.0, 0.0, 0.0);
cb4[26] = float4(0.0, 0.0, 0.0, 0.0);
cb4[27] = float4(0.0, 0.0, 0.0, 0.0);
cb4[28] = float4(0.0, 0.0, 0.0, 0.0);
cb4[29] = float4(0.0, 0.0, 0.0, 0.0);
cb4[30] = float4(0.0, 0.0, 0.0, 0.0);
cb4[31] = float4(0.0, 0.0, 0.0, 0.0);
cb4[32] = float4(0.0, 0.0, 0.0, 0.0);
cb4[33] = float4(0.0, 0.0, 0.0, 0.0);
cb4[34] = float4(0.0, 0.0, 0.0, 0.0);
cb4[35] = float4(0.0, 0.0, 0.0, 0.0);
cb4[36] = float4(0.0, 0.0, 0.0, 0.0);
cb4[37] = float4(0.0, 0.0, 0.0, 0.0);
cb4[38] = float4(0.0, 0.0, 0.0, 0.0);
cb4[39] = float4(0.0, 0.0, 0.0, 0.0);
cb4[40] = float4(0.0, 0.0, 0.0, 0.0);
cb4[41] = float4(0.0, 0.0, 0.0, 0.0);
cb4[42] = float4(0.0, 0.0, 0.0, 0.0);
cb4[43] = float4(0.0, 0.0, 0.0, 0.0);
cb4[44] = float4(0.0, 0.0, 0.0, 0.0);
cb4[45] = float4(0.0, 0.0, 0.0, 0.0);
cb4[46] = float4(0.0, 0.0, 0.0, 0.0);
cb4[47] = float4(0.0, 0.0, 0.0, 0.0);
cb4[48] = float4(0.0, 0.0, 0.0, 0.0);
cb4[49] = float4(0.0, 0.0, 0.0, 0.0);
cb4[50] = float4(0.0, 0.0, 0.0, 0.0);
cb4[51] = float4(0.0, 0.0, 0.0, 0.0);
cb4[52] = float4(0.0, 0.0, 0.0, 0.0);
cb4[53] = float4(0.0, 0.0, 0.0, 0.0);
cb4[54] = float4(0.0, 0.0, 0.0, 0.0);
cb4[55] = float4(0.0, 0.0, 0.0, 0.0);
cb4[56] = float4(0.0, 0.0, 0.0, 0.0);
cb4[57] = float4(0.0, 0.0, 0.0, 0.0);
cb4[58] = float4(0.0, 0.0, 0.0, 0.0);
cb4[59] = float4(0.0, 0.0, 0.0, 0.0);
cb4[60] = float4(0.0, 0.0, 0.0, 0.0);
cb4[61] = float4(0.0, 0.0, 0.0, 0.0);
cb4[62] = float4(0.0, 0.0, 0.0, 0.0);
cb4[63] = float4(0.0, 0.0, 0.0, 0.0);


	VS_OUT o;

	int4 r0;
	float4 r1;
	r0.x = i.sv_instanceid + asint(cb3[0].x);
	r0.yz = asint(i.position.xy + cb4[r0.x].xy);
	r0.xy = asint(asfloat(r0.yz) * cb4[r0.x].zz);
	r0.zw = asint(asfloat(r0.xy) * cb0[16].zw);
	r0.xy = asint(asfloat(r0.xy) * cb0[17].xz);
	r1.xy = asfloat(r0.zw) / cb0[16].zw;
	o.texccoord3.xy = asfloat(r0.zw);
	r0.zw = asint(r1.xy + float2(0.5, 0.5));
	r0.zw = asint(asfloat(r0.zw) * cb0[16].xy);
	r1.x = _TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, asfloat(r0.zw), 0);
	r1.yzw = float3(0, 0, 1);
	r0.z = asint(r1.x * cb0[17].y);
	r1 = asfloat(r0.z) * cb1[1];
	r1 = cb1[0] * asfloat(r0.x) + r1;
	r0 = asint(cb1[2] * asfloat(r0.y) + r1);
	r1 = asfloat(r0) + cb1[3];
	o.texcoord = cb1[3].xyz * i.position.www + asfloat(r0.xyz);
	r0 = asint(r1.y * cb2[18]);
	r0 = asint(cb2[17] * r1.x + asfloat(r0));
	r0 = asint(cb2[19] * r1.z + asfloat(r0));
	o.sv_position = cb2[20] * r1.w + asfloat(r0);
	r0.x = asint(dot(cb1[1].xyz, cb1[1].xyz));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r0.xyz = asint(asfloat(r0.xxx) * cb1[1].xyz);
	o.texcoord1 = asfloat(r0.xyz);
	r1.xyz = asfloat(r0.zxy) * float3(0, 1, 0);
	o.texcoord2.xyz = asfloat(r0.yzx) * float3(1, 0, 0) + -(r1.xyz);
	o.texcoord2.w = -1;
	o.texccoord3.zw = i.texcoord.zw;
	o.texcoord9 = float4(0, 0, 0, 0);
	o.sv_instanceid = i.sv_instanceid;

	return o;

}

PS_OUT frag(PS_IN i)
{
float4 cb0[13];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _UVScale;
cb0[7] = float4(_Contrast.x, 0.0, 0.0, 0.0);
cb0[8] = _Control0_TexelSize;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = _PerTexProps_TexelSize;
cb0[11] = float4(_AlphaData.x, _AlphaData.y, _TriplanarContrast.x, 0.0);
cb0[12] = _TriplanarUVScale;


	PS_OUT o;

	int4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	int4 r4;
	int4 r5;
	int4 r6;
	int4 r7;
	int4 r8;
	int4 r9;
	float4 r10;
	float4 r11;
	int4 r12;
	float4 r13;
	float4 r14;
	float4 r15;
	int4 r16;
	int4 r17;
	float4 r18;
	int4 r19;
	int4 r20;
	int4 r21;
	int4 r22;
	int4 r23;
	int4 r24;
	int4 r25;
	int4 r26;
	int4 r27;
	int4 r28;
	float4 r29;
	float4 r30;
	float4 r31;
	float4 r32;
	float4 r33;
	float4 r34;
	float4 r35;
	float4 r36;
	int4 r37;
	int3 r38;
	int4 r39;
	int4 r40;
	int4 r41;
	int4 r42;
	int4 r43;
	int4 r44;
	float4 r45;
	float3 r46;
	r0.xyz = asint(i.texcoord1.yzx * i.texcoord2.zxy);
	r0.xyz = asint(i.texcoord2.yzx * i.texcoord1.zxy + -(asfloat(r0.xyz)));
	r0.xyz = asint(asfloat(r0.xyz) * i.texcoord2.www);
	r1.xy = asint(cb0[8].zw + float2(-1, -1));
	r1.xy = asint(i.texccoord3.xy * asfloat(r1.xy) + float2(0.5, 0.5));
	r1.xy = asint(asfloat(r1.xy) * cb0[8].xy);
	r2.y = asint(_Control0.Sample(sampler__Control0, asfloat(r1.xy)).wxyz);
	r2.xzw = asint(float3(1, 0, 0));
	r1.y = asint(_Control1.Sample(sampler__Control1, asfloat(r1.xy)).wxyz);
	r1.xzw = asint(float3(1, 0, 0));
	r3.xy = asint(i.texccoord3.xy * cb0[6].xy + cb0[6].zw);
	r0.w = (asfloat(r2.y) >= 0) ? -1 : 0;
	r4.y = r2.y & r0.w;
	r4.zw = int2(0, 0);
	r5.x = r2.y;
	r5.yzw = int3(0, 0, 0);
	r6.z = r0.w & r5.x;
	r6.xyw = int3(0, 0, 0);
	r6.yz = (r0.ww != 0) ? r5.xw : r6.yz;
	r5 = (r0.w != 0) ? r5 : r6;
	r4.xy = (r0.ww != 0) ? int2(0, 0) : r4.yw;
	r6.y = 0;
	r7.xyz = (asfloat(r2.zzz) >= asfloat(r5.xyz)) ? -1 : 0;
	r0.w = (asfloat(r2.z) >= asfloat(r4.x)) ? -1 : 0;
	r8.x = r2.z;
	r8.zw = int2(1065353216, 0);
	r4.yw = (r0.ww != 0) ? r8.xz : r4.xy;
	r8.y = r5.z;
	r4.x = r8.y;
	r4 = (r7.z != 0) ? r8.yxzw : r4.yxzw;
	r6.xzw = r4.xzw;
	r6 = (r7.y != 0) ? r8.yzww : r6;
	r4.x = r8.x;
	r4.z = r5.y;
	r5.yz = (r7.yy != 0) ? r4.xz : r4.zy;
	r4.y = r5.x;
	r4.w = 1065353216;
	r4 = (r7.x != 0) ? r4.xwyz : r5.xwyz;
	r5 = (r7.x != 0) ? r8.ywww : r6.xzyw;
	r6.xyz = (asfloat(r2.www) >= asfloat(r4.xzw)) ? -1 : 0;
	r0.w = (asfloat(r2.w) >= asfloat(r5.x)) ? -1 : 0;
	r7.x = r2.w;
	r7.z = 1073741824;
	r8.yw = (r0.ww != 0) ? r7.xz : r5.xw;
	r7.y = r4.w;
	r7.w = r5.y;
	r8.xz = r7.yw;
	r8 = (r6.z != 0) ? r7.yxzw : r8.yxzw;
	r5.xyw = r7.yzw;
	r9.xzw = r8.xzw;
	r9.y = r5.z;
	r9 = (r6.y != 0) ? r5 : r9;
	r8.x = r7.x;
	r8.z = r4.z;
	r4.zw = (r6.yy != 0) ? r8.xz : r8.zy;
	r8.y = r4.x;
	r8.w = 1073741824;
	r7 = (r6.x != 0) ? r8.xwyz : r4;
	r4.xzw = r5.xzw;
	r4 = (r6.x != 0) ? r4.xzyw : r9.xzyw;
	r5.xyz = (asfloat(r2.xxx) >= asfloat(r7.xzw)) ? -1 : 0;
	r0.w = (asfloat(r2.x) >= asfloat(r4.x)) ? -1 : 0;
	r2.z = 1077936128;
	r6.yw = (r0.ww != 0) ? r2.xz : r4.xw;
	r2.y = r7.w;
	r2.w = r4.y;
	r6.xz = r2.yw;
	r6 = (r5.z != 0) ? r2.yxzw : r6.yxzw;
	r4.xyw = r2.yzw;
	r8.xzw = r6.xzw;
	r8.y = r4.z;
	r8 = (r5.y != 0) ? r4 : r8;
	r6.x = r2.x;
	r6.z = r7.z;
	r7.zw = (r5.yy != 0) ? r6.xz : r6.zy;
	r6.y = r7.x;
	r6.w = 1077936128;
	r2 = (r5.x != 0) ? r6.xwyz : r7;
	r7.xzw = r4.xzw;
	r4 = (r5.x != 0) ? r7.xzyw : r8.xzyw;
	r5.xyz = (asfloat(r1.yyy) >= asfloat(r2.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.y) >= asfloat(r4.x)) ? -1 : 0;
	r6.x = r1.y;
	r6.z = 1082130432;
	r7.yw = (r0.ww != 0) ? r6.xz : r4.xw;
	r6.y = r2.w;
	r6.w = r4.y;
	r7.xz = r6.yw;
	r7 = (r5.z != 0) ? r6.yxzw : r7.yxzw;
	r4.xyw = r6.yzw;
	r8.xzw = r7.xzw;
	r8.y = r4.z;
	r8 = (r5.y != 0) ? r4 : r8;
	r7.x = r6.x;
	r7.z = r2.z;
	r2.zw = (r5.yy != 0) ? r7.xz : r7.zy;
	r7.y = r2.x;
	r7.w = 1082130432;
	r6 = (r5.x != 0) ? r7.xwyz : r2;
	r2.xzw = r4.xzw;
	r2 = (r5.x != 0) ? r2.xzyw : r8.xzyw;
	r4.xyz = (asfloat(r1.zzz) >= asfloat(r6.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.z) >= asfloat(r2.x)) ? -1 : 0;
	r5.x = r1.z;
	r5.z = 1084227584;
	r7.yw = (r0.ww != 0) ? r5.xz : r2.xw;
	r5.y = r6.w;
	r5.w = r2.y;
	r7.xz = r5.yw;
	r7 = (r4.z != 0) ? r5.yxzw : r7.yxzw;
	r2.xyw = r5.yzw;
	r8.xzw = r7.xzw;
	r8.y = r2.z;
	r8 = (r4.y != 0) ? r2 : r8;
	r7.x = r5.x;
	r7.z = r6.z;
	r6.zw = (r4.yy != 0) ? r7.xz : r7.zy;
	r7.y = r6.x;
	r7.w = 1084227584;
	r5 = (r4.x != 0) ? r7.xwyz : r6;
	r6.xzw = r2.xzw;
	r2 = (r4.x != 0) ? r6.xzyw : r8.xzyw;
	r4.xyz = (asfloat(r1.www) >= asfloat(r5.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.w) >= asfloat(r2.x)) ? -1 : 0;
	r6.x = r1.w;
	r6.z = 1086324736;
	r7.yw = (r0.ww != 0) ? r6.xz : r2.xw;
	r6.y = r5.w;
	r6.w = r2.y;
	r7.xz = r6.yw;
	r7 = (r4.z != 0) ? r6.yxzw : r7.yxzw;
	r2.xyw = r6.yzw;
	r8.xzw = r7.xzw;
	r8.y = r2.z;
	r8 = (r4.y != 0) ? r2 : r8;
	r7.x = r6.x;
	r7.z = r5.z;
	r5.zw = (r4.yy != 0) ? r7.xz : r7.zy;
	r7.y = r5.x;
	r7.w = 1086324736;
	r6 = (r4.x != 0) ? r7.xwyz : r5;
	r5.xzw = r2.xzw;
	r2 = (r4.x != 0) ? r5 : r8;
	r4.xyz = (asfloat(r1.xxx) >= asfloat(r6.xzw)) ? -1 : 0;
	r0.w = (asfloat(r1.x) >= asfloat(r2.x)) ? -1 : 0;
	r1.z = 1088421888;
	r5.yw = (r0.ww != 0) ? r1.xz : r2.xw;
	r1.y = r6.w;
	r1.w = r2.z;
	r5.xz = r1.yw;
	r5 = (r4.z != 0) ? r1 : r5;
	r7.xw = r1.xy;
	r7.yz = r6.xz;
	r8.xy = r7.yz;
	r8.zw = r5.xy;
	r8.yzw = (r4.yyy != 0) ? r7.xzw : r8.yzw;
	r6.xw = r1.zw;
	r6.z = r2.y;
	r5.y = r6.z;
	r1.yzw = (r4.yyy != 0) ? r6.xzw : r5.yzw;
	r1.x = r6.y;
	r1 = (r4.x != 0) ? r6 : r1;
	r2 = (r4.x != 0) ? r7 : r8;
	r0.w = (0 >= asfloat(r2.x)) ? -1 : 0;
	r2 = (r0.w != 0) ? int4(1065353216, 0, 0, 0) : r2;
	r0.w = asint(dot(asfloat(r2), asfloat(r2)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r2 = asint(asfloat(r0.w) * asfloat(r2));
	r0.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r4 = asint(asfloat(r0.w) * i.texcoord1.xyzz);
	r5.xyz = asint(log2(abs(asfloat(r4.xyw))));
	r5.xyz = asint(asfloat(r5.xyz) * abs(cb0[11].xxx));
	r5.xyz = asint(exp2(asfloat(r5.xyz)));
	r0.w = asint(asfloat(r5.y) + asfloat(r5.x));
	r0.w = asint(asfloat(r5.z) + asfloat(r0.w));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(1 / asfloat(r0.w));
	r5.xyz = asint(asfloat(r0.www) * asfloat(r5.xyz));
	r4 = (asfloat(r4) < float4(0, 0, 0, 0)) ? -1 : 0;
	r4 = (r4 != 0) ? int4(-1082130432, -1082130432, 1065353216, -1082130432) : int4(1065353216, 1065353216, -1082130432, 1065353216);
	r6 = asint(cb0[12].xyxy * float4(0.100000001, 0.100000001, 0.100000001, 0.100000001));
	r0.w = asint(asfloat(r6.z) * i.texcoord.x);
	r3.w = asint(i.texcoord.z);
	r7.y = asint(asfloat(r0.w) * -1);
	r7.z = asint(asfloat(r6.w) * asfloat(r3.w));
	r7.yz = asint(asfloat(r7.yz) + cb0[12].zw);
	r6 = asint(i.texcoord.zxyy * asfloat(r6.xzyw) + cb0[12].zzww);
	r7.x = asint(asfloat(r4.y) * asfloat(r7.y));
	r6.xy = asint(asfloat(r4.xz) * asfloat(r6.xy));
	r8.xy = asint(ddx(asfloat(r6.xz)));
	r8.zw = asint(ddy(asfloat(r6.xz)));
	r9.xy = asint(ddx(asfloat(r7.xz)));
	r9.zw = asint(ddy(asfloat(r7.xz)));
	r10.xy = ddx(asfloat(r6.yw));
	r10.zw = ddy(asfloat(r6.yw));
	r11 = asfloat(r1.xywz) * cb0[10].x;
	r12.x = asint(r11.x);
	r12.yzw = asint(cb0[10].yyy * float3(0.5, 9.5, 1.5));
	r13.x = _PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r12.xy), 0);
	r13.yzw = float3(0, 0, 1);
	r14.z = r11.y;
	r14.xw = cb0[10].yy * float2(0.5, 1.5);
	r15.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r14.zx, 0);
	r15.yzw = float3(0, 0, 1);
	r16.x = asint(r11.w);
	r16.yw = asint(cb0[10].yy * float2(0.5, 1.5));
	r17.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r16.xy), 0));
	r17.yzw = asint(float3(0, 0, 1));
	r11.xw = cb0[10].yy * float2(0.5, 1.5);
	r18.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r11.zx, 0);
	r18.yzw = float3(0, 0, 1);
	r19.xy = asint(asfloat(r6.xz) * r13.xy + r13.zw);
	r20.xy = asint(asfloat(r7.xz) * r13.xy + r13.zw);
	r21.xy = asint(asfloat(r6.yw) * r13.xy + r13.zw);
	r22.xy = asint(asfloat(r6.xz) * r15.xy + r15.zw);
	r23.xy = asint(asfloat(r7.xz) * r15.xy + r15.zw);
	r24.xy = asint(asfloat(r6.yw) * r15.xy + r15.zw);
	r25.xy = asint(asfloat(r6.xz) * asfloat(r17.xy) + asfloat(r17.zw));
	r26.xy = asint(asfloat(r7.xz) * asfloat(r17.xy) + asfloat(r17.zw));
	r27.xy = asint(asfloat(r6.yw) * asfloat(r17.xy) + asfloat(r17.zw));
	r28.xy = asint(asfloat(r6.xz) * r18.xy + r18.zw);
	r7.xy = asint(asfloat(r7.xz) * r18.xy + r18.zw);
	r6.xy = asint(asfloat(r6.yw) * r18.xy + r18.zw);
	r29 = asfloat(r8) * r13.xyxy;
	r30 = asfloat(r8) * r15.xyxy;
	r31 = asfloat(r2.y) * r30;
	r31 = r29 * asfloat(r2.x) + r31;
	r32 = asfloat(r8) * asfloat(r17.xyxy);
	r31 = r32 * asfloat(r2.z) + r31;
	r8 = asint(asfloat(r8) * r18.xyxy);
	r31 = asfloat(r8) * asfloat(r2.w) + r31;
	r33 = asfloat(r9) * r13.xyxy;
	r34 = asfloat(r9) * r15.xyxy;
	r35 = asfloat(r2.y) * r34;
	r35 = r33 * asfloat(r2.x) + r35;
	r36 = asfloat(r9) * asfloat(r17.xyxy);
	r35 = r36 * asfloat(r2.z) + r35;
	r9 = asint(asfloat(r9) * r18.xyxy);
	r35 = asfloat(r9) * asfloat(r2.w) + r35;
	r13 = r10 * r13.xyxy;
	r15 = r10 * r15.xyxy;
	r37 = asint(asfloat(r2.y) * r15);
	r37 = asint(r13 * asfloat(r2.x) + asfloat(r37));
	r17 = asint(r10 * asfloat(r17.xyxy));
	r37 = asint(asfloat(r17) * asfloat(r2.z) + asfloat(r37));
	r10 = r10 * r18.xyxy;
	r18 = r10 * asfloat(r2.w) + asfloat(r37);
	r37.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r12.xz), 0));
	r37.yzw = asint(float3(0, 0, 1));
	r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r37.xx)) ? -1 : 0;
	r0.w = asint(asfloat(r5.z) + asfloat(r5.x));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(1 / asfloat(r0.w));
	r37.xz = asint(asfloat(r0.ww) * asfloat(r5.xz));
	r37.y = 0;
	r38 = (r12.zzz != 0) ? r37.xyz : r5.xyz;
	r38 = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r38.xyz;
	r39.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r38.xyz)) ? -1 : 0;
	if (r39.x != 0) {
		r19.z = r1.x;
		r40.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r19.xyz), r31.xyx, r31.zwz));
		r40.yzw = asint(float3(0, 0, 1));
	} else {
		r40 = int4(0, 0, 0, 0);
	}
	if (r39.y != 0) {
		r20.z = r1.x;
		r41.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r20.xyz), r35.xyx, r35.zwz));
		r41.yzw = asint(float3(0, 0, 1));
	} else {
		r41 = int4(0, 0, 0, 0);
	}
	if (r39.z != 0) {
		r21.z = r1.x;
		r39.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r21.xyz), r18.xyx, r18.zwz));
		r39.yzw = asint(float3(0, 0, 1));
	} else {
		r39 = int4(0, 0, 0, 0);
	}
	r0.w = asint(dot(asfloat(r38.xyz), float3(1, 1, 1)));
	r38 = asint(asfloat(r38.xyz) / asfloat(r0.www));
	r42.x = r40.w;
	r42.y = r41.w;
	r42.z = r39.w;
	r38 = asint(asfloat(r38.xyz) * float3(3, 3, 3) + asfloat(r42.xyz));
	r0.w = asint(max(asfloat(r38.y), asfloat(r38.x)));
	r0.w = asint(max(asfloat(r38.z), asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) + -(cb0[7].x));
	r38 = asint(-(asfloat(r0.www)) + asfloat(r38.xyz));
	r38 = asint(max(asfloat(r38.xyz), float3(0, 0, 0)));
	r0.w = asint(dot(asfloat(r38.xyz), float3(1, 1, 1)));
	r38 = asint(asfloat(r38.xyz) / asfloat(r0.www));
	r41 = asint(asfloat(r38.y) * asfloat(r41));
	r40 = asint(asfloat(r40) * asfloat(r38.x) + asfloat(r41));
	r39 = asint(asfloat(r39) * asfloat(r38.z) + asfloat(r40));
	r40.xyz = (float3(0, 0, 0) < asfloat(r2.yzw)) ? -1 : 0;
	if (r40.x != 0) {
		r14.y = cb0[10].y * 9.5;
		r41.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r14.zy, 0));
		r41.yzw = asint(float3(0, 0, 1));
		r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r41.xx)) ? -1 : 0;
		r41.xyz = (r12.zzz != 0) ? r37.xyz : r5.xyz;
		r41.xyz = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r41.xyz;
		r42.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r41.xyz)) ? -1 : 0;
		if (r42.x != 0) {
			r22.z = r1.y;
			r43.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r22.xyz), r31.xyx, r31.zwz));
			r43.yzw = asint(float3(0, 0, 1));
		} else {
			r43 = int4(0, 0, 0, 0);
		}
		if (r42.y != 0) {
			r23.z = r1.y;
			r44.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r23.xyz), r35.xyx, r35.zwz));
			r44.yzw = asint(float3(0, 0, 1));
		} else {
			r44 = int4(0, 0, 0, 0);
		}
		if (r42.z != 0) {
			r24.z = r1.y;
			r42.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r24.xyz), r18.xyx, r18.zwz));
			r42.yzw = asint(float3(0, 0, 1));
		} else {
			r42 = int4(0, 0, 0, 0);
		}
		r0.w = asint(dot(asfloat(r41.xyz), float3(1, 1, 1)));
		r41.xyz = asint(asfloat(r41.xyz) / asfloat(r0.www));
		r45.x = asfloat(r43.w);
		r45.y = asfloat(r44.w);
		r45.z = asfloat(r42.w);
		r41.xyz = asint(asfloat(r41.xyz) * float3(3, 3, 3) + r45.xyz);
		r0.w = asint(max(asfloat(r41.y), asfloat(r41.x)));
		r0.w = asint(max(asfloat(r41.z), asfloat(r0.w)));
		r0.w = asint(asfloat(r0.w) + -(cb0[7].x));
		r41.xyz = asint(-(asfloat(r0.www)) + asfloat(r41.xyz));
		r41.xyz = asint(max(asfloat(r41.xyz), float3(0, 0, 0)));
		r0.w = asint(dot(asfloat(r41.xyz), float3(1, 1, 1)));
		r41.xyz = asint(asfloat(r41.xyz) / asfloat(r0.www));
		r44 = asint(asfloat(r41.y) * asfloat(r44));
		r43 = asint(asfloat(r43) * asfloat(r41.x) + asfloat(r44));
		r42 = asint(asfloat(r42) * asfloat(r41.z) + asfloat(r43));
	} else {
		r41.xyz = r5.xyz;
		r42 = int4(0, 0, 0, 0);
	}
	if (r40.y != 0) {
		r16.z = asint(cb0[10].y * 9.5);
		r43.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r16.xz), 0));
		r43.yzw = asint(float3(0, 0, 1));
		r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r43.xx)) ? -1 : 0;
		r40.xyw = (r12.zzz != 0) ? r37.xyz : r5.xyz;
		r40.xyw = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r40.xyw;
		r43.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r40.xyw)) ? -1 : 0;
		if (r43.x != 0) {
			r25.z = r1.z;
			r44.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r25.xyz), r31.xyx, r31.zwz));
			r44.yzw = asint(float3(0, 0, 1));
		} else {
			r44 = int4(0, 0, 0, 0);
		}
		if (r43.y != 0) {
			r26.z = r1.z;
			r45.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r26.xyz), r35.xyx, r35.zwz);
			r45.yzw = float3(0, 0, 1);
		} else {
			r45 = float4(0, 0, 0, 0);
		}
		if (r43.z != 0) {
			r27.z = r1.z;
			r43.x = asint(_Diffuse.SampleGrad(sampler__Diffuse, asfloat(r27.xyz), r18.xyx, r18.zwz));
			r43.yzw = asint(float3(0, 0, 1));
		} else {
			r43 = int4(0, 0, 0, 0);
		}
		r0.w = asint(dot(asfloat(r40.xyw), float3(1, 1, 1)));
		r40.xyw = asint(asfloat(r40.xyw) / asfloat(r0.www));
		r46.x = asfloat(r44.w);
		r46.y = r45.w;
		r46.z = asfloat(r43.w);
		r40.xyw = asint(asfloat(r40.xyw) * float3(3, 3, 3) + r46.xyz);
		r0.w = asint(max(asfloat(r40.y), asfloat(r40.x)));
		r0.w = asint(max(asfloat(r40.w), asfloat(r0.w)));
		r0.w = asint(asfloat(r0.w) + -(cb0[7].x));
		r40.xyw = asint(-(asfloat(r0.www)) + asfloat(r40.xyw));
		r40.xyw = asint(max(asfloat(r40.xyw), float3(0, 0, 0)));
		r0.w = asint(dot(asfloat(r40.xyw), float3(1, 1, 1)));
		r40.xyw = asint(asfloat(r40.xyw) / asfloat(r0.www));
		r45 = asfloat(r40.y) * r45;
		r44 = asint(asfloat(r44) * asfloat(r40.x) + r45);
		r43 = asint(asfloat(r43) * asfloat(r40.w) + asfloat(r44));
	} else {
		r40.xyw = r5.xyz;
		r43 = int4(0, 0, 0, 0);
	}
	if (r40.z != 0) {
		r11.y = cb0[10].y * 9.5;
		r44.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.zy, 0));
		r44.yzw = asint(float3(0, 0, 1));
		r12.yz = (float2(0.660000026, 0.330000013) < asfloat(r44.xx)) ? -1 : 0;
		r37.xyz = (r12.zzz != 0) ? r37.xyz : r5.xyz;
		r37.xyz = (r12.yyy != 0) ? int3(0, 1065353216, 0) : r37.xyz;
		r44.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r37.xyz)) ? -1 : 0;
		if (r44.x != 0) {
			r28.z = r1.w;
			r31.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r28.xyz), r31.xyx, r31.zwz);
			r31.yzw = float3(0, 0, 1);
		} else {
			r31 = float4(0, 0, 0, 0);
		}
		if (r44.y != 0) {
			r7.z = r1.w;
			r35.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r7.xyz), r35.xyx, r35.zwz);
			r35.yzw = float3(0, 0, 1);
		} else {
			r35 = float4(0, 0, 0, 0);
		}
		if (r44.z != 0) {
			r6.z = r1.w;
			r18.x = _Diffuse.SampleGrad(sampler__Diffuse, asfloat(r6.xyz), r18.xyx, r18.zwz);
			r18.yzw = float3(0, 0, 1);
		} else {
			r18 = float4(0, 0, 0, 0);
		}
		r0.w = asint(dot(asfloat(r37.xyz), float3(1, 1, 1)));
		r37.xyz = asint(asfloat(r37.xyz) / asfloat(r0.www));
		r44.x = asint(r31.w);
		r44.y = asint(r35.w);
		r44.z = asint(r18.w);
		r37.xyz = asint(asfloat(r37.xyz) * float3(3, 3, 3) + asfloat(r44.xyz));
		r0.w = asint(max(asfloat(r37.y), asfloat(r37.x)));
		r0.w = asint(max(asfloat(r37.z), asfloat(r0.w)));
		r0.w = asint(asfloat(r0.w) + -(cb0[7].x));
		r37.xyz = asint(-(asfloat(r0.www)) + asfloat(r37.xyz));
		r37.xyz = asint(max(asfloat(r37.xyz), float3(0, 0, 0)));
		r0.w = asint(dot(asfloat(r37.xyz), float3(1, 1, 1)));
		r5.xyz = asint(asfloat(r37.xyz) / asfloat(r0.www));
		r35 = asfloat(r5.y) * r35;
		r31 = r31 * asfloat(r5.x) + r35;
		r18 = r18 * asfloat(r5.z) + r31;
	} else {
		r18 = float4(0, 0, 0, 0);
	}
	r31.x = _PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r12.xw), 0);
	r31.yzw = float3(0, 0, 1);
	r35.x = _PerTexProps.SampleLevel(sampler__PerTexProps, r14.zw, 0);
	r35.yzw = float3(0, 0, 1);
	r37.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, asfloat(r16.xw), 0));
	r37.yzw = asint(float3(0, 0, 1));
	r44.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.zw, 0));
	r44.yzw = asint(float3(0, 0, 1));
	r44.x = asint(r31.w);
	r44.y = asint(r35.w);
	r44.z = r37.w;
	r31 = asfloat(r44) + cb0[7].x;
	r31 = max(r31, float4(0.0000999999975, 0.0000999999975, 0.0000999999975, 0.0000999999975));
	r31 = min(r31, float4(1, 1, 1, 1));
	r0.w = asint(dot(r31, asfloat(r2)));
	r3.w = asint(max(asfloat(r39.w), 0.00100000005));
	r31.x = asfloat(r2.x) * asfloat(r3.w);
	r2.x = asint(max(asfloat(r42.w), 0.00100000005));
	r31.y = asfloat(r2.x) * asfloat(r2.y);
	r2.x = asint(max(asfloat(r43.w), 0.00100000005));
	r31.z = asfloat(r2.x) * asfloat(r2.z);
	r2.x = asint(max(r18.w, 0.00100000005));
	r31.w = asfloat(r2.x) * asfloat(r2.w);
	r2.x = asint(max(r31.z, r31.y));
	r2.x = asint(max(asfloat(r2.x), r31.x));
	r2.x = asint(max(r31.w, asfloat(r2.x)));
	r0.w = asint(asfloat(r0.w) * asfloat(r2.x));
	r0.w = asint(max(asfloat(r0.w), 0.0000999999975));
	r2.x = asint(-(asfloat(r0.w)) + asfloat(r2.x));
	r0.w = asint(1 / asfloat(r0.w));
	r2 = asint(-(asfloat(r2.x)) + r31);
	r2 = asint(saturate(asfloat(r0.w) * asfloat(r2)));
	r0.w = asint(asfloat(r2.y) + asfloat(r2.x));
	r0.w = asint(asfloat(r2.z) + asfloat(r0.w));
	r0.w = asint(asfloat(r2.w) + asfloat(r0.w));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(1 / asfloat(r0.w));
	r2 = asint(asfloat(r0.w) * asfloat(r2));
	r30 = asfloat(r2.y) * r30;
	r29 = r29 * asfloat(r2.x) + r30;
	r29 = r32 * asfloat(r2.z) + r29;
	r8 = asint(asfloat(r8) * asfloat(r2.w) + r29);
	r29 = asfloat(r2.y) * r34;
	r29 = r33 * asfloat(r2.x) + r29;
	r29 = r36 * asfloat(r2.z) + r29;
	r9 = asint(asfloat(r9) * asfloat(r2.w) + r29);
	r15 = asfloat(r2.y) * r15;
	r13 = r13 * asfloat(r2.x) + r15;
	r13 = asfloat(r17) * asfloat(r2.z) + r13;
	r10 = r10 * asfloat(r2.w) + r13;
	r12.yzw = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r38.xyz)) ? -1 : 0;
	if (r12.y != 0) {
		r19.w = r1.x;
		r13.z = _NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r19.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz;
		r13.xyw = float3(1, 0, 0);
	} else {
		r13 = float4(0.5, 0.5, 0, 1);
	}
	if (r12.z != 0) {
		r20.w = r1.x;
		r15.z = _NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r20.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz;
		r15.xyw = float3(1, 0, 0);
	} else {
		r15 = float4(0.5, 0.5, 0, 1);
	}
	if (r12.w != 0) {
		r21.w = r1.x;
		r17.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r21.xyw), r10.xyx, r10.zwz).wyxz);
		r17.xyw = asint(float3(1, 0, 0));
	} else {
		r17 = int4(1056964608, 1056964608, 0, 1065353216);
	}
	r19.yz = asint(r13.xy * float2(2, 2) + float2(-1, -1));
	r20.yz = asint(r15.xy * float2(2, 2) + float2(-1, -1));
	r21.yz = asint(asfloat(r17.xy) * float2(2, 2) + float2(-1, -1));
	r19.x = asint(asfloat(r4.x) * asfloat(r19.y));
	r20.x = asint(asfloat(r4.y) * asfloat(r20.y));
	r21.x = asint(asfloat(r4.z) * asfloat(r21.y));
	r12.yz = asint(i.texcoord1.zy);
	r12.w = asint(abs(i.texcoord1.x));
	r12.yzw = asint(asfloat(r12.yzw) + float3(0, 0, 1));
	r16.yz = asint(-(asfloat(r19.xz)));
	r16.w = 1065353216;
	r0.w = asint(dot(asfloat(r12.yzw), asfloat(r16.yzw)));
	r19.xyz = asint(asfloat(r0.www) * asfloat(r12.yzw));
	r19.xyz = asint(asfloat(r19.xyz) / asfloat(r12.www));
	r19.yzw = asint(-(asfloat(r16.yzw)) + asfloat(r19.xyz));
	r29.xy = i.texcoord1.xz;
	r29.z = abs(i.texcoord1.y);
	r16.yzw = asint(r29.xyz + float3(0, 0, 1));
	r20.xy = asint(asfloat(r20.xz) * float2(1, -1));
	r20.z = 1065353216;
	r0.w = asint(dot(asfloat(r16.yzw), asfloat(r20.xyz)));
	r29.xyz = asfloat(r0.www) * asfloat(r16.yzw);
	r29.xyz = r29.xyz / asfloat(r16.www);
	r20.xyz = asint(-(asfloat(r20.xyz)) + r29.xyz);
	r29.xy = i.texcoord1.xy;
	r29.z = abs(i.texcoord1.z);
	r29.xyz = r29.xyz + float3(0, 0, 1);
	r21.xy = asint(-(asfloat(r21.xz)));
	r21.z = 1065353216;
	r0.w = asint(dot(r29.xyz, asfloat(r21.xyz)));
	r30.xyz = asfloat(r0.www) * r29.xyz;
	r30.xyz = r30.xyz / r29.zzz;
	r21.xyz = asint(-(asfloat(r21.xyz)) + r30.xyz);
	r19.x = asint(asfloat(r4.x) * asfloat(r19.w));
	r20.w = asint(asfloat(r4.y) * asfloat(r20.z));
	r21.w = asint(asfloat(r4.w) * asfloat(r21.z));
	r20.xyz = asint(asfloat(r38.yyy) * asfloat(r20.xwy));
	r19.xyz = asint(asfloat(r19.xzy) * asfloat(r38.xxx) + asfloat(r20.xyz));
	r19.xyz = asint(asfloat(r21.xyw) * asfloat(r38.zzz) + asfloat(r19.xyz));
	r13.x = dot(i.texcoord2.xyz, asfloat(r19.xyz));
	r13.y = dot(-(asfloat(r0.xyz)), asfloat(r19.xyz));
	r15.xy = asfloat(r38.yy) * r15.zw;
	r13.zw = r13.zw * asfloat(r38.xx) + r15.xy;
	r15.zw = asfloat(r17.zw) * asfloat(r38.zz) + r13.zw;
	r17.xyz = (float3(0, 0, 0) < asfloat(r2.yzw)) ? -1 : 0;
	if (r17.x != 0) {
		r19.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r41.xyz)) ? -1 : 0;
		if (r19.x != 0) {
			r22.w = r1.y;
			r20.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r22.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz);
			r20.xyw = asint(float3(1, 0, 0));
		} else {
			r20 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r19.y != 0) {
			r23.w = r1.y;
			r21.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r23.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz);
			r21.xyw = asint(float3(1, 0, 0));
		} else {
			r21 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r19.z != 0) {
			r24.w = r1.y;
			r19.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r24.xyw), r10.xyx, r10.zwz).wyxz);
			r19.xyw = asint(float3(1, 0, 0));
		} else {
			r19 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		r22.yz = asint(asfloat(r20.xy) * float2(2, 2) + float2(-1, -1));
		r23.yz = asint(asfloat(r21.xy) * float2(2, 2) + float2(-1, -1));
		r24.yz = asint(asfloat(r19.xy) * float2(2, 2) + float2(-1, -1));
		r22.x = asint(asfloat(r4.x) * asfloat(r22.y));
		r23.x = asint(asfloat(r4.y) * asfloat(r23.y));
		r24.x = asint(asfloat(r4.z) * asfloat(r24.y));
		r22.yz = asint(-(asfloat(r22.xz)));
		r22.w = 1065353216;
		r0.w = asint(dot(asfloat(r12.yzw), asfloat(r22.yzw)));
		r30.xyz = asfloat(r0.www) * asfloat(r12.yzw);
		r30.xyz = r30.xyz / asfloat(r12.www);
		r22.yzw = asint(-(asfloat(r22.yzw)) + r30.xyz);
		r23.xy = asint(asfloat(r23.xz) * float2(1, -1));
		r23.z = 1065353216;
		r0.w = asint(dot(asfloat(r16.yzw), asfloat(r23.xyz)));
		r30.xyz = asfloat(r0.www) * asfloat(r16.yzw);
		r30.xyz = r30.xyz / asfloat(r16.www);
		r23.xyz = asint(-(asfloat(r23.xyz)) + r30.xyz);
		r24.xy = asint(-(asfloat(r24.xz)));
		r24.z = 1065353216;
		r0.w = asint(dot(r29.xyz, asfloat(r24.xyz)));
		r30.xyz = asfloat(r0.www) * r29.xyz;
		r30.xyz = r30.xyz / r29.zzz;
		r24.xyz = asint(-(asfloat(r24.xyz)) + r30.xyz);
		r22.x = asint(asfloat(r4.x) * asfloat(r22.w));
		r23.w = asint(asfloat(r4.y) * asfloat(r23.z));
		r24.w = asint(asfloat(r4.w) * asfloat(r24.z));
		r23.xyz = asint(asfloat(r41.yyy) * asfloat(r23.xwy));
		r22.xyz = asint(asfloat(r22.xzy) * asfloat(r41.xxx) + asfloat(r23.xyz));
		r22.xyz = asint(asfloat(r24.xyw) * asfloat(r41.zzz) + asfloat(r22.xyz));
		r19.x = asint(dot(i.texcoord2.xyz, asfloat(r22.xyz)));
		r19.y = asint(dot(-(asfloat(r0.xyz)), asfloat(r22.xyz)));
		r13.zw = asfloat(r41.yy) * asfloat(r21.zw);
		r13.zw = asfloat(r20.zw) * asfloat(r41.xx) + r13.zw;
		r20.zw = asint(asfloat(r19.zw) * asfloat(r41.zz) + r13.zw);
	} else {
		r19.xy = int2(0, 0);
		r20.zw = int2(0, 1065353216);
	}
	if (r17.y != 0) {
		r17.xyw = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r40.xyw)) ? -1 : 0;
		if (r17.x != 0) {
			r25.w = r1.z;
			r21.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r25.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz);
			r21.xyw = asint(float3(1, 0, 0));
		} else {
			r21 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r17.y != 0) {
			r26.w = r1.z;
			r22.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r26.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz);
			r22.xyw = asint(float3(1, 0, 0));
		} else {
			r22 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r17.w != 0) {
			r27.w = r1.z;
			r23.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r27.xyw), r10.xyx, r10.zwz).wyxz);
			r23.xyw = asint(float3(1, 0, 0));
		} else {
			r23 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		r24.yz = asint(asfloat(r21.xy) * float2(2, 2) + float2(-1, -1));
		r25.yz = asint(asfloat(r22.xy) * float2(2, 2) + float2(-1, -1));
		r26.yz = asint(asfloat(r23.xy) * float2(2, 2) + float2(-1, -1));
		r24.x = asint(asfloat(r4.x) * asfloat(r24.y));
		r25.x = asint(asfloat(r4.y) * asfloat(r25.y));
		r26.x = asint(asfloat(r4.z) * asfloat(r26.y));
		r24.yz = asint(-(asfloat(r24.xz)));
		r24.w = 1065353216;
		r0.w = asint(dot(asfloat(r12.yzw), asfloat(r24.yzw)));
		r17.xyw = asint(asfloat(r0.www) * asfloat(r12.yzw));
		r17.xyw = asint(asfloat(r17.xyw) / asfloat(r12.www));
		r24.yzw = asint(-(asfloat(r24.yzw)) + asfloat(r17.xyw));
		r25.xy = asint(asfloat(r25.xz) * float2(1, -1));
		r25.z = 1065353216;
		r0.w = asint(dot(asfloat(r16.yzw), asfloat(r25.xyz)));
		r17.xyw = asint(asfloat(r0.www) * asfloat(r16.yzw));
		r17.xyw = asint(asfloat(r17.xyw) / asfloat(r16.www));
		r25.xyz = asint(-(asfloat(r25.xyz)) + asfloat(r17.xyw));
		r26.xy = asint(-(asfloat(r26.xz)));
		r26.z = 1065353216;
		r0.w = asint(dot(r29.xyz, asfloat(r26.xyz)));
		r17.xyw = asint(asfloat(r0.www) * r29.xyz);
		r17.xyw = asint(asfloat(r17.xyw) / r29.zzz);
		r26.xyz = asint(-(asfloat(r26.xyz)) + asfloat(r17.xyw));
		r24.x = asint(asfloat(r4.x) * asfloat(r24.w));
		r25.w = asint(asfloat(r4.y) * asfloat(r25.z));
		r26.w = asint(asfloat(r4.w) * asfloat(r26.z));
		r17.xyw = asint(asfloat(r40.yyy) * asfloat(r25.xwy));
		r17.xyw = asint(asfloat(r24.xzy) * asfloat(r40.xxx) + asfloat(r17.xyw));
		r17.xyw = asint(asfloat(r26.xyw) * asfloat(r40.www) + asfloat(r17.xyw));
		r21.x = asint(dot(i.texcoord2.xyz, asfloat(r17.xyw)));
		r21.y = asint(dot(-(asfloat(r0.xyz)), asfloat(r17.xyw)));
		r1.yz = asint(asfloat(r40.yy) * asfloat(r22.zw));
		r1.yz = asint(asfloat(r21.zw) * asfloat(r40.xx) + asfloat(r1.yz));
		r22.zw = asint(asfloat(r23.zw) * asfloat(r40.ww) + asfloat(r1.yz));
	} else {
		r21.xy = int2(0, 0);
		r22.zw = int2(0, 1065353216);
	}
	if (r17.z != 0) {
		r17.xyz = (float3(0.00100000005, 0.00100000005, 0.00100000005) < asfloat(r5.xyz)) ? -1 : 0;
		if (r17.x != 0) {
			r28.w = r1.w;
			r8.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r28.xyw), asfloat(r8.xyx), asfloat(r8.zwz)).wyxz);
			r8.xyw = asint(float3(1, 0, 0));
		} else {
			r8 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r17.y != 0) {
			r7.w = r1.w;
			r7.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r7.xyw), asfloat(r9.xyx), asfloat(r9.zwz)).wyxz);
			r7.xyw = asint(float3(1, 0, 0));
		} else {
			r7 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		if (r17.z != 0) {
			r6.w = r1.w;
			r6.z = asint(_NormalSAO.SampleGrad(sampler__NormalSAO, asfloat(r6.xyw), r10.xyx, r10.zwz).wyxz);
			r6.xyw = asint(float3(1, 0, 0));
		} else {
			r6 = int4(1056964608, 1056964608, 0, 1065353216);
		}
		r9.yz = asint(asfloat(r8.xy) * float2(2, 2) + float2(-1, -1));
		r10.yz = asfloat(r7.xy) * float2(2, 2) + float2(-1, -1);
		r17.yz = asint(asfloat(r6.xy) * float2(2, 2) + float2(-1, -1));
		r9.x = asint(asfloat(r4.x) * asfloat(r9.y));
		r10.x = asfloat(r4.y) * r10.y;
		r17.x = asint(asfloat(r4.z) * asfloat(r17.y));
		r1.yz = asint(-(asfloat(r9.xz)));
		r1.w = 1065353216;
		r0.w = asint(dot(asfloat(r12.yzw), asfloat(r1.yzw)));
		r9.xyz = asint(asfloat(r0.www) * asfloat(r12.yzw));
		r9.xyz = asint(asfloat(r9.xyz) / asfloat(r12.www));
		r9.yzw = asint(-(asfloat(r1.yzw)) + asfloat(r9.xyz));
		r10.xy = r10.xz * float2(1, -1);
		r10.z = 1;
		r0.w = asint(dot(asfloat(r16.yzw), r10.xyz));
		r1.yzw = asint(asfloat(r0.www) * asfloat(r16.yzw));
		r1.yzw = asint(asfloat(r1.yzw) / asfloat(r16.www));
		r10.xyz = -(r10.xyz) + asfloat(r1.yzw);
		r17.xy = asint(-(asfloat(r17.xz)));
		r17.z = 1065353216;
		r0.w = asint(dot(r29.xyz, asfloat(r17.xyz)));
		r1.yzw = asint(asfloat(r0.www) * r29.xyz);
		r1.yzw = asint(asfloat(r1.yzw) / r29.zzz);
		r17.xyz = asint(-(asfloat(r17.xyz)) + asfloat(r1.yzw));
		r9.x = asint(asfloat(r4.x) * asfloat(r9.w));
		r10.w = asfloat(r4.y) * r10.z;
		r17.w = asint(asfloat(r4.w) * asfloat(r17.z));
		r1.yzw = asint(asfloat(r5.yyy) * r10.xwy);
		r1.yzw = asint(asfloat(r9.xzy) * asfloat(r5.xxx) + asfloat(r1.yzw));
		r1.yzw = asint(asfloat(r17.xyw) * asfloat(r5.zzz) + asfloat(r1.yzw));
		r4.x = asint(dot(i.texcoord2.xyz, asfloat(r1.yzw)));
		r4.y = asint(dot(-(asfloat(r0.xyz)), asfloat(r1.yzw)));
		r1.yz = asint(asfloat(r5.yy) * asfloat(r7.zw));
		r1.yz = asint(asfloat(r8.zw) * asfloat(r5.xx) + asfloat(r1.yz));
		r5.zw = asint(asfloat(r6.zw) * asfloat(r5.zz) + asfloat(r1.yz));
	} else {
		r4.xy = int2(0, 0);
		r5.zw = int2(0, 1065353216);
	}
	r14.x = asfloat(r12.x);
	r14.yw = cb0[10].yy * float2(2.5, 2.5);
	r6.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r14.xy, 0));
	r6.yzw = asint(float3(0, 0, 1));
	r7.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r14.zw, 0));
	r7.yzw = asint(float3(0, 0, 1));
	r11.x = asfloat(r16.x);
	r11.yw = cb0[10].yy * float2(2.5, 2.5);
	r8.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.xy, 0));
	r8.yzw = asint(float3(0, 0, 1));
	r9.x = asint(_PerTexProps.SampleLevel(sampler__PerTexProps, r11.zw, 0));
	r9.yzw = asint(float3(0, 0, 1));
	r15.xy = asfloat(r6.xx) * r13.xy;
	r20.xy = asint(asfloat(r7.xx) * asfloat(r19.xy));
	r22.xy = asint(asfloat(r8.xx) * asfloat(r21.xy));
	r5.xy = asint(asfloat(r4.xy) * asfloat(r9.xx));
	r1.yzw = asint(asfloat(r2.yyy) * asfloat(r42.xyz));
	r1.yzw = asint(asfloat(r39.xyz) * asfloat(r2.xxx) + asfloat(r1.yzw));
	r1.yzw = asint(asfloat(r43.xyz) * asfloat(r2.zzz) + asfloat(r1.yzw));
	r1.yzw = asint(r18.xyz * asfloat(r2.www) + asfloat(r1.yzw));
	r4 = asint(asfloat(r2.y) * asfloat(r20));
	r4 = asint(r15 * asfloat(r2.x) + asfloat(r4));
	r4 = asint(asfloat(r22) * asfloat(r2.z) + asfloat(r4));
	r2 = asint(asfloat(r5) * asfloat(r2.w) + asfloat(r4));
	r0.w = asint(dot(asfloat(r2.xy), asfloat(r2.xy)));
	r0.w = asint(min(asfloat(r0.w), 1));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r4.z = asint(sqrt(asfloat(r0.w)));
	r3.z = r1.x;
	r5.x = asint(_Diffuse.SampleLevel(sampler__Diffuse, asfloat(r3.xyz), 11));
	r5.yzw = asint(float3(0, 0, 1));
	r0.w = asint(saturate(asfloat(r5.x) + 2));
	r3.x = asint(_NormalSAO.SampleLevel(sampler__NormalSAO, asfloat(r3.xyz), 11));
	r3.yzw = asint(float3(0, 0, 1));
	r1.x = asint(saturate(asfloat(r3.x) + 2));
	r0.w = asint(asfloat(r0.w) * asfloat(r1.x));
	r1.xyz = asint(asfloat(r0.www) * asfloat(r1.yzw));
	r4.xy = r2.xy;
	r3.xyz = asint(asfloat(r0.www) * asfloat(r4.xyz));
	r0.xyz = asint(-(asfloat(r0.xyz)) * asfloat(r3.yyy));
	r0.xyz = asint(asfloat(r3.xxx) * i.texcoord2.xyz + asfloat(r0.xyz));
	r0.xyz = asint(asfloat(r3.zzz) * i.texcoord1.xyz + asfloat(r0.xyz));
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	o.sv_target.xyz = asfloat(r1.xyz) * float3(0.959999979, 0.959999979, 0.959999979);
	o.sv_target2.xyz = asfloat(r0.xyz) * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target.w = asfloat(r2.w);
	o.sv_target1.xyz = float3(0.0399999991, 0.0399999991, 0.0399999991);
	o.sv_target1.w = asfloat(r2.z);
	o.sv_target2.w = 1;
	o.sv_target3 = float4(1, 1, 1, 1);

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
	float4 texcoord : TEXCOORD;
	uint sv_instanceid : SV_InstanceID;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
	uint sv_instanceid : SV_InstanceID;
};

struct PS_IN
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texccoord3 : TEXCCOORD3;
};

Texture2D _TerrainHeightmapTexture;
Texture2D _Control0;

SamplerState sampler__TerrainHeightmapTexture;
SamplerState sampler__Control0;

float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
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
#if defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)
float4 unity_ShadowSplitSpheres[4];
#endif
float4 unity_ShadowSplitSqRadii;
float4 unity_LightShadowBias;
float4 _LightSplitsNear;
float4 _LightSplitsFar;
float4x4 unity_WorldToShadow[4];
float4 unity_BaseInstanceID;

VS_OUT vert(VS_IN i)
{
float4 cb0[18];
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
cb0[16] = _TerrainHeightmapRecipSize;
cb0[17] = _TerrainHeightmapScale;

float4 cb1[1];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);

float4 cb2[6];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
cb2[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);

float4 cb3[4];
cb3[0] = _WorldSpaceLightPos0;
cb3[1] = _LightPositionRangeLocal;
cb3[2] = _LightProjectionParams;
cb3[3] = unity_4LightPosX0;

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

float4 cb5[1];
cb5[0] = float4(unity_BaseInstanceID.x, 0.0, 0.0, 0.0);

float4 cb6[64];
cb6[0] = float4(0.0, 0.0, 0.0, 0.0);
cb6[1] = float4(0.0, 0.0, 0.0, 0.0);
cb6[2] = float4(0.0, 0.0, 0.0, 0.0);
cb6[3] = float4(0.0, 0.0, 0.0, 0.0);
cb6[4] = float4(0.0, 0.0, 0.0, 0.0);
cb6[5] = float4(0.0, 0.0, 0.0, 0.0);
cb6[6] = float4(0.0, 0.0, 0.0, 0.0);
cb6[7] = float4(0.0, 0.0, 0.0, 0.0);
cb6[8] = float4(0.0, 0.0, 0.0, 0.0);
cb6[9] = float4(0.0, 0.0, 0.0, 0.0);
cb6[10] = float4(0.0, 0.0, 0.0, 0.0);
cb6[11] = float4(0.0, 0.0, 0.0, 0.0);
cb6[12] = float4(0.0, 0.0, 0.0, 0.0);
cb6[13] = float4(0.0, 0.0, 0.0, 0.0);
cb6[14] = float4(0.0, 0.0, 0.0, 0.0);
cb6[15] = float4(0.0, 0.0, 0.0, 0.0);
cb6[16] = float4(0.0, 0.0, 0.0, 0.0);
cb6[17] = float4(0.0, 0.0, 0.0, 0.0);
cb6[18] = float4(0.0, 0.0, 0.0, 0.0);
cb6[19] = float4(0.0, 0.0, 0.0, 0.0);
cb6[20] = float4(0.0, 0.0, 0.0, 0.0);
cb6[21] = float4(0.0, 0.0, 0.0, 0.0);
cb6[22] = float4(0.0, 0.0, 0.0, 0.0);
cb6[23] = float4(0.0, 0.0, 0.0, 0.0);
cb6[24] = float4(0.0, 0.0, 0.0, 0.0);
cb6[25] = float4(0.0, 0.0, 0.0, 0.0);
cb6[26] = float4(0.0, 0.0, 0.0, 0.0);
cb6[27] = float4(0.0, 0.0, 0.0, 0.0);
cb6[28] = float4(0.0, 0.0, 0.0, 0.0);
cb6[29] = float4(0.0, 0.0, 0.0, 0.0);
cb6[30] = float4(0.0, 0.0, 0.0, 0.0);
cb6[31] = float4(0.0, 0.0, 0.0, 0.0);
cb6[32] = float4(0.0, 0.0, 0.0, 0.0);
cb6[33] = float4(0.0, 0.0, 0.0, 0.0);
cb6[34] = float4(0.0, 0.0, 0.0, 0.0);
cb6[35] = float4(0.0, 0.0, 0.0, 0.0);
cb6[36] = float4(0.0, 0.0, 0.0, 0.0);
cb6[37] = float4(0.0, 0.0, 0.0, 0.0);
cb6[38] = float4(0.0, 0.0, 0.0, 0.0);
cb6[39] = float4(0.0, 0.0, 0.0, 0.0);
cb6[40] = float4(0.0, 0.0, 0.0, 0.0);
cb6[41] = float4(0.0, 0.0, 0.0, 0.0);
cb6[42] = float4(0.0, 0.0, 0.0, 0.0);
cb6[43] = float4(0.0, 0.0, 0.0, 0.0);
cb6[44] = float4(0.0, 0.0, 0.0, 0.0);
cb6[45] = float4(0.0, 0.0, 0.0, 0.0);
cb6[46] = float4(0.0, 0.0, 0.0, 0.0);
cb6[47] = float4(0.0, 0.0, 0.0, 0.0);
cb6[48] = float4(0.0, 0.0, 0.0, 0.0);
cb6[49] = float4(0.0, 0.0, 0.0, 0.0);
cb6[50] = float4(0.0, 0.0, 0.0, 0.0);
cb6[51] = float4(0.0, 0.0, 0.0, 0.0);
cb6[52] = float4(0.0, 0.0, 0.0, 0.0);
cb6[53] = float4(0.0, 0.0, 0.0, 0.0);
cb6[54] = float4(0.0, 0.0, 0.0, 0.0);
cb6[55] = float4(0.0, 0.0, 0.0, 0.0);
cb6[56] = float4(0.0, 0.0, 0.0, 0.0);
cb6[57] = float4(0.0, 0.0, 0.0, 0.0);
cb6[58] = float4(0.0, 0.0, 0.0, 0.0);
cb6[59] = float4(0.0, 0.0, 0.0, 0.0);
cb6[60] = float4(0.0, 0.0, 0.0, 0.0);
cb6[61] = float4(0.0, 0.0, 0.0, 0.0);
cb6[62] = float4(0.0, 0.0, 0.0, 0.0);
cb6[63] = float4(0.0, 0.0, 0.0, 0.0);


	VS_OUT o;

	int4 r0;
	int4 r1;
	float3 r2;
	r0.x = i.sv_instanceid + asint(cb5[0].x);
	r0.yz = asint(i.position.xy + cb6[r0.x].xy);
	r0.xy = asint(asfloat(r0.yz) * cb6[r0.x].zz);
	r0.zw = asint(asfloat(r0.xy) * cb0[16].zw);
	r0.xy = asint(asfloat(r0.xy) * cb0[17].xz);
	r1.xy = asint(asfloat(r0.zw) / cb0[16].zw);
	o.texccoord3.xy = asfloat(r0.zw);
	r0.zw = asint(asfloat(r1.xy) + float2(0.5, 0.5));
	r0.zw = asint(asfloat(r0.zw) * cb0[16].xy);
	r1.x = asint(_TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, asfloat(r0.zw), 0));
	r1.yzw = asint(float3(0, 0, 1));
	r0.z = asint(asfloat(r1.x) * cb0[17].y);
	r1 = asint(asfloat(r0.z) * cb3[1]);
	r2 = asfloat(r0.zzz) * cb3[1].xyz;
	r2 = cb3[0].xyz * asfloat(r0.xxx) + r2.xyz;
	r2 = cb3[2].xyz * asfloat(r0.yyy) + r2.xyz;
	o.texcoord = cb3[3].xyz * i.position.www + r2.xyz;
	r1 = asint(cb3[0] * asfloat(r0.x) + asfloat(r1));
	r0 = asint(cb3[2] * asfloat(r0.y) + asfloat(r1));
	r0 = asint(cb3[3] * i.position.w + asfloat(r0));
	r1.xyz = asint(-(asfloat(r0.xyz)) * cb1[0].www + cb1[0].xyz);
	r1.w = asint(dot(asfloat(r1.xyz), asfloat(r1.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r1.xyz = asint(asfloat(r1.www) * asfloat(r1.xyz));
	r1.w = asint(dot(cb3[1].xyz, cb3[1].xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2 = asfloat(r1.www) * cb3[1].xyz;
	r1.x = asint(dot(r2.xyz, asfloat(r1.xyz)));
	r1.x = asint(-(asfloat(r1.x)) * asfloat(r1.x) + 1);
	r1.x = asint(sqrt(asfloat(r1.x)));
	r1.x = asint(asfloat(r1.x) * cb2[5].z);
	r1.xyz = asint(-(r2.xyz) * asfloat(r1.xxx) + asfloat(r0.xyz));
	r1.w = (cb2[5].z != 0) ? -1 : 0;
	r0.xyz = (r1.www != 0) ? r1.xyz : r0.xyz;
	r1 = asint(asfloat(r0.y) * cb4[18]);
	r1 = asint(cb4[17] * asfloat(r0.x) + asfloat(r1));
	r1 = asint(cb4[19] * asfloat(r0.z) + asfloat(r1));
	r0 = asint(cb4[20] * asfloat(r0.w) + asfloat(r1));
	r1.x = asint(cb2[5].x / asfloat(r0.w));
	r1.x = asint(min(asfloat(r1.x), 0));
	r1.x = asint(max(asfloat(r1.x), -1));
	r0.z = asint(asfloat(r0.z) + asfloat(r1.x));
	r1.x = asint(min(asfloat(r0.w), asfloat(r0.z)));
	o.sv_position.xyw = asfloat(r0.xyw);
	r0.x = asint(-(asfloat(r0.z)) + asfloat(r1.x));
	o.sv_position.z = cb2[5].y * asfloat(r0.x) + asfloat(r0.z);
	o.texcoord1 = r2.xyz;
	r0.xyz = asint(r2.zxy * float3(0, 1, 0));
	o.texcoord2.xyz = r2.yzx * float3(1, 0, 0) + -(asfloat(r0.xyz));
	o.texcoord2.w = -1;
	o.texccoord3.zw = i.texcoord.zw;
	o.sv_instanceid = i.sv_instanceid;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{


	float4 o;

	int4 r0;
	r0.x = asint(_Control0.Sample(sampler__Control0, i.texccoord3.xy));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = (asfloat(r0.x) < 0.5) ? -1 : 0;
	if (r0.x != 0) discard;
	o = float4(0, 0, 0, 0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
