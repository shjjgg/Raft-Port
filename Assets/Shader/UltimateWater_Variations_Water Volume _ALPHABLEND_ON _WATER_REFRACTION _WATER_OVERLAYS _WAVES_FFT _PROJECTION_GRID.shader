Shader "UltimateWater/Variations/Water Volume _ALPHABLEND_ON _WATER_REFRACTION _WATER_OVERLAYS _WAVES_FFT _PROJECTION_GRID"
{
    Properties
{
		_Color ("Color", Vector) = (1,1,1,1)
		_MainTex ("Albedo", 2D) = "white" {}
		_DepthColor ("Depth Color", Vector) = (0,0.012,0.05,1)
		_Cutoff ("Alpha Cutoff", Range(0, 1)) = 0.5
		_Glossiness ("Smoothness", Range(0, 1)) = 0.5
		_SpecColor ("Specular", Vector) = (0.2,0.2,0.2,1)
		_BumpScale ("Bump Scale", Vector) = (1,1,0,0)
		_BumpMap ("Normal Map", 2D) = "bump" {}
		_DisplacementNormalsIntensity ("Displacement Normals Intensity", Float) = 1.4
		_GlobalNormalMap ("", 2D) = "black" {}
		_GlobalNormalMap1 ("", 2D) = "black" {}
		_GlobalNormalMap2 ("", 2D) = "black" {}
		_GlobalNormalMap3 ("", 2D) = "black" {}
		_GlobalDisplacementMap ("", 2D) = "black" {}
		_GlobalDisplacementMap1 ("", 2D) = "black" {}
		_GlobalDisplacementMap2 ("", 2D) = "black" {}
		_GlobalDisplacementMap3 ("", 2D) = "black" {}
		_DisplacementDeltaMap ("", 2D) = "black" {}
		_DisplacementDeltaMap1 ("", 2D) = "black" {}
		_DisplacementDeltaMap2 ("", 2D) = "black" {}
		_DisplacementDeltaMap3 ("", 2D) = "black" {}
		_DisplacementsScale ("Horizontal Displacement Scale", Float) = 1
		_EmissionColor ("Color", Vector) = (0,0,0,1)
		_EmissionMap ("Emission", 2D) = "white" {}
		_DetailAlbedoMap ("Detail Albedo x2", 2D) = "grey" {}
		_DetailNormalMapScale ("Scale", Float) = 1
		_DetailNormalMap ("Normal Map", 2D) = "bump" {}
		_DetailFadeFactor ("", Float) = 2
		_PlanarReflectionTex ("Planar Reflection", 2D) = "black" {}
		_PlanarReflectionPack ("Planar reflection (distortion, intensity, offset Y, unused)", Vector) = (1,0.45,-0.3,0)
		_LightSmoothnessMul ("Light Smoothness Multiplier", Float) = 1
		_SubsurfaceScatteringShoreColor ("", Vector) = (1.4,3,3,1)
		_WrapSubsurfaceScatteringPack ("Wrap SSS", Vector) = (0.2,0.833333,0.5,0.66666)
		_RefractionDistortion ("Refraction Distortion", Float) = 0.55
		_RefractionMaxDepth ("Refraction Max Depth", Float) = -1
		_WaterTileSize ("Heightmap Tile Size", Vector) = (180,18,600,1800)
		_WaterTileSizeInv ("Heightmap Tile Size Inv", Vector) = (0.0055,0.055,0.0016,0.00055)
		_WaterTileSizeScales ("", Vector) = (0.63241,0.113151,3.165131,10.265131)
		_FoamTex ("Foam texture ", 2D) = "black" {}
		_FoamNormalMap ("Foam Normal Map", 2D) = "bump" {}
		_FoamNormalScale ("Foam Normal Scale", Float) = 2.2
		_FoamTiling ("Foam Tiling", Vector) = (5.4,5.4,1,1)
		_FoamDiffuseColor ("Foam Diffuse Color", Vector) = (0.8,0.8,0.8,1)
		_FoamSpecularColor ("Foam Specular Color", Vector) = (1,1,1,1)
		_EdgeBlendFactorInv ("Edge Blend Factor", Float) = 0.3333
		_FoamMap ("", 2D) = "black" {}
		_LocalDiffuseMap ("", 2D) = "black" {}
		_AbsorptionColor ("", Vector) = (0.35,0.04,0.001,1)
		_ReflectionColor ("", Vector) = (1,1,1,1)
		_LocalDisplacementMap ("", 2D) = "black" {}
		_LocalNormalMap ("", 2D) = "black" {}
		_FoamParameters ("", Vector) = (0,0,10000,0)
		_SlopeVariance ("", 3D) = "black" {}
		_TesselationFactor ("Tesselation Factor", Float) = 14
		_MaxDisplacement ("", Float) = 10
		_SurfaceOffset ("", Vector) = (0,0,0,0)
		_WaterId ("", Vector) = (128,256,0,0)
		_WaterStencilId ("", Float) = 0
		_WaterStencilIdInv ("", Float) = 0
		[HideInInspector] _Cull ("_Cull", Float) = 2
		[HideInInspector] _Mode ("__mode", Float) = 0
		[HideInInspector] _SrcBlend ("__src", Float) = 1
		[HideInInspector] _DstBlend ("__dst", Float) = 0
	
        _RefractionTex2 ("RefractionTex2", 2D) = "white" {}
        _SubsurfaceScattering ("SubsurfaceScattering", 2D) = "white" {}
        _WaterlessDepthTexture ("WaterlessDepthTexture", 2D) = "white" {}
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "CustomType" = "WaterVolume" "PerformanceChecks" = "False" "QUEUE" = "Transparent" "RenderType" = "Opaque" }
        LOD 200
        GrabPass { "_RefractionTex2" }
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull [_Cull]
			ZWrite On
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord5 : TEXCOORD5;
	float4 texcoord6 : TEXCOORD6;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _FoamMap;
Texture2D _FoamNormalMap;
Texture2D _FoamTex;
Texture2D _LocalDiffuseMap;
Texture2D _RefractionTex2;
Texture2D _SubsurfaceScattering;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__FoamMap;
SamplerState sampler__FoamNormalMap;
SamplerState sampler__FoamTex;
SamplerState sampler__LocalDiffuseMap;
SamplerState sampler__RefractionTex2;
SamplerState sampler__SubsurfaceScattering;
SamplerState sampler__WaterlessDepthTexture;

float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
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
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _LightColor0;
float4 _SpecColor;
float4 _LocalMapsCoords;
float4 _Color;
float4 _Glossiness;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];

VS_OUT vert(VS_IN i)
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[7];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	float3 r6;
	int3 r7;
	float4 r8;
	r0 = i.position.y * cb2[1];
	r0 = cb2[0] * i.position.x + r0;
	r0 = cb2[2] * i.position.z + r0;
	r0 = cb2[3] * i.position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.y * cb0[13];
	r2 = cb0[12] * r0.x + r2;
	r2 = cb0[14] * r0.z + r2;
	r2 = cb0[15] * r0.w + r2;
	r3.xz = float2(0.5, 0.5);
	r3.y = cb1[5].x;
	r4.xyz = r2.xyw * r3.zyz;
	r4.w = r4.y * 0.5;
	o.texcoord.xy = r4.zz + r4.xw;
	r4 = r0.xzxz + cb0[11].xzxz;
	r5 = r4.zwzw * cb0[8].xxyy;
	r4 = r4 * cb0[8].zzww;
	r6 = float3(1, 1, 1) / r1.xyz;
	r6 = r6.xyz + float3(-1, -1, -1);
	r7 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r7.x != 0) {
		r8.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r5.xy, r6.x);
		r8.yzw = float3(0, 0, 1);
		r8.xyz = r1.xxx * r8.xyz;
	} else {
		r8.xyz = float3(0, 0, 0);
	}
	if (r7.y != 0) {
		r5.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r5.zw, r6.y);
		r5.yzw = float3(0, 0, 1);
		r8.xyz = r5.xyz * r1.yyy + r8.xyz;
	}
	if (r7.z != 0) {
		r5.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r4.xy, r6.z);
		r5.yzw = float3(0, 0, 1);
		r8.xyz = r5.xyz * r1.zzz + r8.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r4.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r8.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1.x = dot(i.normal.xyz, cb2[4].xyz);
	r1.y = dot(i.normal.xyz, cb2[5].xyz);
	r1.z = dot(i.normal.xyz, cb2[6].xyz);
	r1.w = dot(r1.xyz, r1.xyz);
	r1.w = rsqrt(r1.w);
	o.texcoord5.xyz = r1.www * r1.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	r1 = cb3[20] * r0.w + r1;
	r3.xyz = r3.xyz * r1.xyw;
	r3.w = r3.y * 0.5;
	o.texcoord3.xy = r3.zz + r3.xw;
	o.texcoord1.xyz = r0.xyz + -(cb1[4].xyz);
	o.sv_position = r1;
	o.texcoord.zw = r2.zw;
	o.texcoord1.w = 0;
	o.texcoord3.zw = r1.zw;
	o.texcoord4 = float4(0, 0, 0, 0);
	o.texcoord5.w = 0;
	o.texcoord6.x = 0;
	o.texcoord6.yzw = r0.xyz;
	o.texcoord2 = float2(0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[59];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = _SpecColor;
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _LocalMapsCoords;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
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
cb0[53] = _Color;
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, _Glossiness.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

float4 cb2[1];
cb2[0] = unity_CameraWorldClipPlanes[0];

float4 cb3[13];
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
cb3[10] = unity_LightColor[3];
cb3[11] = unity_LightColor[4];
cb3[12] = unity_LightColor[5];


	float4 o;

	int4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	float4 r4;
	float4 r5;
	float3 r6;
	float3 r7;
	r0 = asint(i.texcoord6.ywyw + cb0[11].xzxz);
	r0 = asint(asfloat(r0) * cb0[8].xxyy);
	r1 = r0;
	r2.xyz = int3(0, 0, 0);
	while (true) {
		r2.w = (r2.z >= 3) ? -1 : 0;
		if (r2.w != 0) break;
		r3.x = asint(_GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, asfloat(r1.xy), 0));
		r3.yzw = asint(float3(0, 0, 1));
		r4.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, asfloat(r1.zw), 0);
		r4.yzw = float3(0, 0, 1);
		r3.xy = asint(asfloat(r3.xz) + r4.xz);
		r2.xy = asint(-(asfloat(r2.xy)) + asfloat(r3.xy));
		r1 = asint(-(asfloat(r2.xyxy)) * cb0[8].xxyy + asfloat(r1));
		r2.z = r2.z + 1;
	}
	r0.x = asint(_GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, asfloat(r1.xy), 0));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = asint(_GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, asfloat(r1.zw), 0));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = r0.y;
	r0.x = asint(dot(asfloat(r1.xy), float2(1, 1)));
	r0.x = asint(asfloat(r0.x) + cb0[11].y);
	r0.x = asint(asfloat(r0.x) + 0.0399999991);
	r0.x = (asfloat(r0.x) >= i.texcoord6.z) ? -1 : 0;
	o.w = asfloat(r0.x & 1065353216);
	if (r0.x == 0) discard;
	r0.xyz = asint(i.texcoord3.zxy / i.texcoord3.www);
	r0.x = asint(cb1[7].z * asfloat(r0.x) + cb1[7].w);
	r0.x = asint(1 / asfloat(r0.x));
	r1.x = asint(_WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.y = asint(cb1[7].z * asfloat(r1.x) + cb1[7].w);
	r0.y = asint(1 / asfloat(r0.y));
	r0.z = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r1.xyz = asint(asfloat(r0.zzz) * i.texcoord1.xyz);
	r0.w = asint(dot(i.texcoord5.xyz, i.texcoord5.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r2.xyz = asint(asfloat(r0.www) * i.texcoord5.xyz);
	r0.w = (cb3[12].w == 1) ? -1 : 0;
	r2.xyz = (r0.www != 0) ? asint(-(asfloat(r2.xyz))) : r2.xyz;
	r3.xy = asint(i.texcoord.xy / i.texcoord.ww);
	r4.x = _FoamMap.Sample(sampler__FoamMap, asfloat(r3.xy));
	r4.yzw = float3(0, 0, 1);
	r4.zw = i.texcoord2.xy * cb3[8].yz;
	r0.w = asint(cb3[7].z + 1);
	r0.x = asint(-(asfloat(r0.x)) + asfloat(r0.y));
	r0.y = asint(max(asfloat(r0.x), 0));
	r0.y = asint(asfloat(r0.y) + 1);
	r0.y = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.y = asint(asfloat(r0.w) / asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * cb3[8].x);
	r5.x = _FoamTex.Sample(sampler__FoamTex, r4.zw);
	r5.yzw = float3(0, 0, 1);
	r6 = r4.xxx + float3(0, -0.25, -0.800000012);
	r6 = saturate(r6.xyz * float3(3.33333325, 1.81818175, 5));
	r0.w = asint(saturate(dot(r5.xyz, r6.xyz)));
	r0.y = asint(asfloat(r0.y) * r5.x);
	r0.y = asint(r4.x * asfloat(r0.w) + asfloat(r0.y));
	r0.y = asint(saturate(r4.y + asfloat(r0.y)));
	r5.xyz = -(cb0[53].xyz) + cb3[10].xyz;
	r5.xyz = asfloat(r0.yyy) * r5.xyz + cb0[53].xyz;
	r6 = -(cb0[3].xyz) + cb3[11].xyz;
	r6 = asfloat(r0.yyy) * r6.xyz + cb0[3].xyz;
	r0.w = asint(-(cb0[58].y) + cb3[11].w);
	r0.w = asint(asfloat(r0.y) * asfloat(r0.w) + cb0[58].y);
	r1.w = (asfloat(r3.y) < 0) ? -1 : 0;
	r2.w = asint(-(asfloat(r3.y)) + 1);
	r3.z = (r1.w != 0) ? r2.w : r3.y;
	r3.x = asint(_LocalDiffuseMap.Sample(sampler__LocalDiffuseMap, asfloat(r3.xz)));
	r3.yzw = asint(float3(0, 0, 1));
	r5.xyz = asfloat(r3.xyz) + r5.xyz;
	r1.w = asint(dot(asfloat(r3.xyz), asfloat(r3.xyz)));
	r1.w = asint(sqrt(asfloat(r1.w)));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r3.x = asint(_FoamNormalMap.Sample(sampler__FoamNormalMap, r4.zw));
	r3.yzw = asint(float3(0, 0, 1));
	r2.w = asint(asfloat(r0.y) * cb3[9].w);
	r3.xy = asint(asfloat(r3.wy) * float2(2, 2) + float2(-1, -1));
	r3.xz = asint(asfloat(r2.ww) * asfloat(r3.xy));
	r3.y = 0;
	r2.xyz = asint(asfloat(r2.xyz) + asfloat(r3.xyz));
	r2.w = asint(dot(asfloat(r2.xyz), asfloat(r2.xyz)));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r2.xyz = asint(asfloat(r2.www) * asfloat(r2.xyz));
	r0.y = asint(-(asfloat(r0.y)) + 1);
	r0.y = asint(asfloat(r0.y) * asfloat(r1.w));
	r1.w = asint(max(r6.y, r6.x));
	r1.w = asint(max(r6.z, asfloat(r1.w)));
	r2.w = asint(dot(asfloat(r2.xyz), cb2[0].xyz));
	r3.x = asint(max(asfloat(r2.w), 0));
	r3.yz = asint(i.texcoord6.yw * cb0[5].zz + cb0[5].xy);
	r4.x = _SubsurfaceScattering.Sample(sampler__SubsurfaceScattering, asfloat(r3.yz));
	r4.yzw = float3(0, 0, 1);
	r3.y = asint(dot(cb2[0].xyz, asfloat(r1.xyz)));
	r3.z = (asfloat(r3.y) < 0) ? -1 : 0;
	r3.w = asint(asfloat(r3.y) * -0.25);
	r3.y = (r3.z != 0) ? r3.w : r3.y;
	r3.z = asint(asfloat(r3.y) * asfloat(r3.y));
	r3.y = asint(asfloat(r3.y) * asfloat(r3.z));
	r3.y = asint(asfloat(r3.y) * 0.860000014 + 0.140000001);
	r2.w = asint(abs(asfloat(r2.w)) * 0.524999976 + 1.22500002);
	r2.w = asint(asfloat(r2.w) * asfloat(r3.y));
	r3.yzw = asint(cb3[1].xyz * float3(-2.88539004, -2.88539004, -2.88539004));
	r3.yzw = asint(exp2(asfloat(r3.yzw)));
	r3.yzw = asint(asfloat(r2.www) * asfloat(r3.yzw));
	r3.yzw = asint(asfloat(r3.yzw) * cb0[2].xyz);
	r3.yzw = asint(asfloat(r3.yzw) * cb3[4].www);
	r3.yzw = asint(r4.xyz * r4.www + asfloat(r3.yzw));
	r2.w = asint(-(asfloat(r0.w)) * cb3[12].y + 1);
	r4.xyz = -(i.texcoord1.xyz) * asfloat(r0.zzz) + cb2[0].xyz;
	r0.z = asint(dot(r4.xyz, r4.xyz));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r4.xyz = asfloat(r0.zzz) * r4.xyz;
	r0.z = asint(dot(asfloat(r2.xyz), r4.xyz));
	r0.z = asint(max(asfloat(r0.z), 0));
	r1.x = asint(dot(asfloat(r2.xyz), -(asfloat(r1.xyz))));
	r1.y = asint(dot(cb2[0].xyz, r4.xyz));
	r1.xy = asint(max(asfloat(r1.xy), float2(0, 0)));
	r1.z = asint(asfloat(r3.x) + cb3[5].x);
	r2.x = asint(asfloat(r1.z) * cb3[5].y);
	r2.y = asint(asfloat(r2.w) * 0.797884583);
	r2.z = asint(-(asfloat(r2.w)) * 0.797884583 + 1);
	r3.x = asint(asfloat(r2.x) * asfloat(r2.z) + asfloat(r2.y));
	r2.y = asint(asfloat(r1.x) * asfloat(r2.z) + asfloat(r2.y));
	r2.y = asint(asfloat(r3.x) * asfloat(r2.y) + 0.00000999999975);
	r2.y = asint(1 / asfloat(r2.y));
	r2.y = asint(asfloat(r2.y) * 0.25);
	r2.z = asint(asfloat(r2.w) * asfloat(r2.w));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r2.z = asint(max(asfloat(r2.z), 0.0000999999975));
	r2.z = asint(2 / asfloat(r2.z));
	r2.z = asint(asfloat(r2.z) + -2);
	r2.z = asint(max(asfloat(r2.z), 0.0000999999975));
	r3.x = asint(asfloat(r2.z) + 2);
	r3.x = asint(asfloat(r3.x) * 0.159154937);
	r0.z = asint(log2(asfloat(r0.z)));
	r0.z = asint(asfloat(r0.z) * asfloat(r2.z));
	r0.z = asint(exp2(asfloat(r0.z)));
	r0.z = asint(asfloat(r3.x) * asfloat(r0.z));
	r1.z = asint(-(asfloat(r1.z)) * cb3[5].y + 1);
	r2.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.z) * asfloat(r2.z));
	r1.xw = asint(-(asfloat(r1.xw)) + float2(1, 1));
	r2.z = asint(asfloat(r1.x) * asfloat(r1.x));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.x = asint(asfloat(r1.x) * asfloat(r2.z));
	r2.z = asint(asfloat(r1.y) * asfloat(r1.y));
	r2.z = asint(dot(asfloat(r2.zz), asfloat(r2.ww)));
	r2.z = asint(asfloat(r2.z) + -0.5);
	r1.z = asint(asfloat(r2.z) * asfloat(r1.z) + 1);
	r2.z = asint(asfloat(r2.z) * asfloat(r1.x) + 1);
	r1.z = asint(asfloat(r1.z) * asfloat(r2.z));
	r0.z = asint(asfloat(r0.z) * asfloat(r2.y));
	r0.z = asint(asfloat(r0.z) * 12.5663710);
	r0.z = asint(asfloat(r2.x) * asfloat(r0.z));
	r0.z = asint(max(asfloat(r0.z), 0));
	r1.z = asint(asfloat(r2.x) * asfloat(r1.z));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r0.w = asint(saturate(asfloat(r0.w) * cb3[12].y + asfloat(r1.w)));
	r2.xyz = asint(asfloat(r0.xxx) * -(cb3[1].xyz));
	r2.xyz = asint(asfloat(r2.xyz) * float3(1.44269502, 1.44269502, 1.44269502));
	r2.xyz = asint(exp2(asfloat(r2.xyz)));
	r2.xyz = asint(min(asfloat(r2.xyz), float3(1, 1, 1)));
	r0.x = (cb1[5].x >= 0) ? -1 : 0;
	r1.w = asint(-(i.texcoord3.y) + i.texcoord3.w);
	r4.y = (r0.x != 0) ? asfloat(r1.w) : i.texcoord3.y;
	r4.x = i.texcoord3.x;
	r4.xy = r4.xy / i.texcoord3.ww;
	r4.x = _RefractionTex2.Sample(sampler__RefractionTex2, r4.xy);
	r4.yzw = float3(0, 0, 1);
	r4.xyz = asfloat(r2.xyz) * r4.xyz;
	r7 = -(r6.xyz) + asfloat(r0.www);
	r7 = asfloat(r1.xxx) * r7.xyz + r6.xyz;
	r3.xyz = asint(asfloat(r3.yzw) * r5.xyz);
	r2.xyz = asint(-(asfloat(r2.xyz)) + float3(1, 1, 1));
	r2.xyz = asint(asfloat(r3.xyz) * asfloat(r2.xyz) + r4.xyz);
	r3.xyz = asint(-(r7.xyz) + float3(1, 1, 1));
	r4.xyz = r5.xyz * cb0[2].xyz;
	r1.xzw = asint(asfloat(r1.zzz) * r4.xyz);
	r2.xyz = asint(asfloat(r2.xyz) * asfloat(r3.xyz) + -(asfloat(r1.xzw)));
	r0.xyw = asint(asfloat(r0.yyy) * asfloat(r2.xyz) + asfloat(r1.xzw));
	r1.xzw = asint(asfloat(r0.zzz) * cb0[2].xyz);
	r2.xyz = asint(-(r6.xyz) + float3(1, 1, 1));
	r0.z = asint(-(asfloat(r1.y)) + 1);
	r1.y = asint(asfloat(r0.z) * asfloat(r0.z));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r0.z = asint(asfloat(r0.z) * asfloat(r1.y));
	r2.xyz = asint(asfloat(r2.xyz) * asfloat(r0.zzz) + r6.xyz);
	o.xyz = asfloat(r1.xzw) * asfloat(r2.xyz) + asfloat(r0.xyw);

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
			Blend [_SrcBlend] One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float4 texcoord5 : TEXCOORD5;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
	float2 texcoord8 : TEXCOORD8;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _FoamMap;
Texture2D _FoamNormalMap;
Texture2D _FoamTex;
Texture2D _LightTexture0;
Texture2D _LocalDiffuseMap;
Texture2D _RefractionTex2;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__FoamMap;
SamplerState sampler__FoamNormalMap;
SamplerState sampler__FoamTex;
SamplerState sampler__LightTexture0;
SamplerState sampler__LocalDiffuseMap;
SamplerState sampler__RefractionTex2;
SamplerState sampler__WaterlessDepthTexture;

float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
float4x4 unity_WorldToLight;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 unity_LightPosition[8];
float4 _LightColor0;
float4 _SpecColor;
float4 _Color;
float4 _Glossiness;
float4 _ZBufferParams;
float4 _AbsorptionColor;
float4 _SubsurfaceScatteringShoreColor;
float4 _WrapSubsurfaceScatteringPack;
float4 _FoamParameters;
float4 _FoamShoreIntensity;
float4 _FoamTiling;
float4 _FoamNormalScale;
float4 _FoamDiffuseColor;
float4 _FoamSpecularColor;
float4 _LightSmoothnessMul;
float4 _Cull;

VS_OUT vert(VS_IN i)
{
float4 cb0[64];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);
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
cb0[60] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[61] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[62] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[63] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[1];
cb2[0] = glstate_lightmodel_ambient;

float4 cb3[7];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;

float4 cb4[21];
cb4[0] = _WorldSpaceLightPos0;
cb4[1] = _LightPositionRangeLocal;
cb4[2] = _LightProjectionParams;
cb4[3] = unity_4LightPosX0;
cb4[4] = unity_4LightPosY0;
cb4[5] = unity_4LightPosZ0;
cb4[6] = unity_4LightAtten0;
cb4[7] = unity_LightColor[0];
cb4[8] = unity_LightColor[1];
cb4[9] = unity_LightColor[2];
cb4[10] = unity_LightColor[3];
cb4[11] = unity_LightColor[4];
cb4[12] = unity_LightColor[5];
cb4[13] = unity_LightColor[6];
cb4[14] = unity_LightColor[7];
cb4[15] = unity_LightPosition[0];
cb4[16] = unity_LightPosition[1];
cb4[17] = unity_LightPosition[2];
cb4[18] = unity_LightPosition[3];
cb4[19] = unity_LightPosition[4];
cb4[20] = unity_LightPosition[5];


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	float3 r6;
	int3 r7;
	float4 r8;
	r0 = i.position.y * cb3[1];
	r0 = cb3[0] * i.position.x + r0;
	r0 = cb3[2] * i.position.z + r0;
	r0 = cb3[3] * i.position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.y * cb0[13];
	r2 = cb0[12] * r0.x + r2;
	r2 = cb0[14] * r0.z + r2;
	r2 = cb0[15] * r0.w + r2;
	r3.xz = float2(0.5, 0.5);
	r3.y = cb1[5].x;
	r4.xyz = r2.xyw * r3.zyz;
	r4.w = r4.y * 0.5;
	o.texcoord.xy = r4.zz + r4.xw;
	r4 = r0.xzxz + cb0[11].xzxz;
	r5 = r4.zwzw * cb0[8].xxyy;
	r4 = r4 * cb0[8].zzww;
	r6 = float3(1, 1, 1) / r1.xyz;
	r6 = r6.xyz + float3(-1, -1, -1);
	r7 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r7.x != 0) {
		r8.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r5.xy, r6.x);
		r8.yzw = float3(0, 0, 1);
		r8.xyz = r1.xxx * r8.xyz;
	} else {
		r8.xyz = float3(0, 0, 0);
	}
	if (r7.y != 0) {
		r5.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r5.zw, r6.y);
		r5.yzw = float3(0, 0, 1);
		r8.xyz = r5.xyz * r1.yyy + r8.xyz;
	}
	if (r7.z != 0) {
		r5.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r4.xy, r6.z);
		r5.yzw = float3(0, 0, 1);
		r8.xyz = r5.xyz * r1.zzz + r8.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r4.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r8.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1.x = dot(i.normal.xyz, cb3[4].xyz);
	r1.y = dot(i.normal.xyz, cb3[5].xyz);
	r1.z = dot(i.normal.xyz, cb3[6].xyz);
	r1.w = dot(r1.xyz, r1.xyz);
	r1.w = rsqrt(r1.w);
	o.texcoord6.xyz = r1.www * r1.xyz;
	r1 = r0.y * cb4[18];
	r1 = cb4[17] * r0.x + r1;
	r1 = cb4[19] * r0.z + r1;
	r1 = cb4[20] * r0.w + r1;
	r3.xyz = r3.xyz * r1.xyw;
	r3.w = r3.y * 0.5;
	o.texcoord7.xy = r3.zz + r3.xw;
	o.texcoord1.xyz = r0.xyz + -(cb1[4].xyz);
	r3.xyz = r0.yyy * cb0[61].xyz;
	r3.xyz = cb0[60].xyz * r0.xxx + r3.xyz;
	r3.xyz = cb0[62].xyz * r0.zzz + r3.xyz;
	o.texcoord3 = cb0[63].xyz * r0.www + r3.xyz;
	o.texcoord2.xyz = -(r0.xyz) * cb2[0].www + cb2[0].xyz;
	o.sv_position = r1;
	o.texcoord.zw = r2.zw;
	o.texcoord1.w = 0;
	o.texcoord2.w = 0;
	o.texcoord5.x = 0;
	o.texcoord5.yzw = r0.xyz;
	o.texcoord6.w = 0;
	o.texcoord7.zw = r1.zw;
	o.texcoord8 = float2(0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[59];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = _SpecColor;
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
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
cb0[53] = _Color;
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, _Glossiness.x, 0.0, 0.0);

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
cb2[1] = float4(_AbsorptionColor.x, _AbsorptionColor.y, _AbsorptionColor.z, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = _SubsurfaceScatteringShoreColor;
cb2[5] = _WrapSubsurfaceScatteringPack;
cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
cb2[7] = _FoamParameters;
cb2[8] = float4(_FoamShoreIntensity.x, _FoamTiling.x, _FoamTiling.y, 0.0);
cb2[9] = float4(0.0, 0.0, 0.0, _FoamNormalScale.x);
cb2[10] = float4(_FoamDiffuseColor.x, _FoamDiffuseColor.y, _FoamDiffuseColor.z, 0.0);
cb2[11] = _FoamSpecularColor;
cb2[12] = float4(0.0, _LightSmoothnessMul.x, 0.0, _Cull.x);


	float4 o;

	int4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float3 r6;
	float3 r7;
	float3 r8;
	r0 = asint(i.texcoord5.ywyw + cb0[11].xzxz);
	r0 = asint(asfloat(r0) * cb0[8].xxyy);
	r1 = r0;
	r2.xyz = int3(0, 0, 0);
	while (true) {
		r2.w = (r2.z >= 3) ? -1 : 0;
		if (r2.w != 0) break;
		r3.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, asfloat(r1.xy), 0);
		r3.yzw = float3(0, 0, 1);
		r4.x = asint(_GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, asfloat(r1.zw), 0));
		r4.yzw = asint(float3(0, 0, 1));
		r3.xy = r3.xz + asfloat(r4.xz);
		r2.xy = asint(-(asfloat(r2.xy)) + r3.xy);
		r1 = asint(-(asfloat(r2.xyxy)) * cb0[8].xxyy + asfloat(r1));
		r2.z = r2.z + 1;
	}
	r0.x = asint(_GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, asfloat(r1.xy), 0));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = asint(_GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, asfloat(r1.zw), 0));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = r0.y;
	r0.x = asint(dot(asfloat(r1.xy), float2(1, 1)));
	r0.x = asint(asfloat(r0.x) + cb0[11].y);
	r0.x = asint(asfloat(r0.x) + 0.0399999991);
	r0.x = (asfloat(r0.x) >= i.texcoord5.z) ? -1 : 0;
	o.w = asfloat(r0.x & 1065353216);
	if (r0.x == 0) discard;
	r0.xyz = asint(i.texcoord7.zxy / i.texcoord7.www);
	r0.x = asint(cb1[7].z * asfloat(r0.x) + cb1[7].w);
	r0.x = asint(1 / asfloat(r0.x));
	r1.x = asint(_WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.y = asint(cb1[7].z * asfloat(r1.x) + cb1[7].w);
	r0.y = asint(1 / asfloat(r0.y));
	r0.z = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r1.xyz = asint(asfloat(r0.zzz) * i.texcoord1.xyz);
	r0.z = asint(dot(i.texcoord6.xyz, i.texcoord6.xyz));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r2.xyz = asint(asfloat(r0.zzz) * i.texcoord6.xyz);
	r0.z = (cb2[12].w == 1) ? -1 : 0;
	r2.xyz = (r0.zzz != 0) ? asint(-(asfloat(r2.xyz))) : r2.xyz;
	r3.xy = i.texcoord.xy / i.texcoord.ww;
	r4.x = asint(_FoamMap.Sample(sampler__FoamMap, r3.xy));
	r4.yzw = asint(float3(0, 0, 1));
	r0.zw = asint(i.texcoord8.xy * cb2[8].yz);
	r1.w = asint(cb2[7].z + 1);
	r0.x = asint(-(asfloat(r0.x)) + asfloat(r0.y));
	r0.y = asint(max(asfloat(r0.x), 0));
	r0.y = asint(asfloat(r0.y) + 1);
	r0.y = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.y = asint(asfloat(r1.w) / asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * cb2[8].x);
	r5.x = _FoamTex.Sample(sampler__FoamTex, asfloat(r0.zw));
	r5.yzw = float3(0, 0, 1);
	r6 = asfloat(r4.xxx) + float3(0, -0.25, -0.800000012);
	r6 = saturate(r6.xyz * float3(3.33333325, 1.81818175, 5));
	r1.w = asint(saturate(dot(r5.xyz, r6.xyz)));
	r0.y = asint(asfloat(r0.y) * r5.x);
	r0.y = asint(asfloat(r4.x) * asfloat(r1.w) + asfloat(r0.y));
	r0.y = asint(saturate(asfloat(r4.y) + asfloat(r0.y)));
	r4.xyz = asint(-(cb0[53].xyz) + cb2[10].xyz);
	r4.xyz = asint(asfloat(r0.yyy) * asfloat(r4.xyz) + cb0[53].xyz);
	r5.xyz = -(cb0[3].xyz) + cb2[11].xyz;
	r5.xyz = asfloat(r0.yyy) * r5.xyz + cb0[3].xyz;
	r1.w = asint(-(cb0[58].y) + cb2[11].w);
	r1.w = asint(asfloat(r0.y) * asfloat(r1.w) + cb0[58].y);
	r2.w = (r3.y < 0) ? -1 : 0;
	r3.w = -(r3.y) + 1;
	r3.z = (r2.w != 0) ? r3.w : r3.y;
	r3.x = _LocalDiffuseMap.Sample(sampler__LocalDiffuseMap, r3.xz);
	r3.yzw = float3(0, 0, 1);
	r3.xyz = r3.xyz + asfloat(r4.xyz);
	r4.x = asint(_FoamNormalMap.Sample(sampler__FoamNormalMap, asfloat(r0.zw)));
	r4.yzw = asint(float3(0, 0, 1));
	r0.y = asint(asfloat(r0.y) * cb2[9].w);
	r0.zw = asint(asfloat(r4.wy) * float2(2, 2) + float2(-1, -1));
	r4.xz = asint(asfloat(r0.yy) * asfloat(r0.zw));
	r4.y = 0;
	r0.yzw = asint(asfloat(r2.xyz) + asfloat(r4.xyz));
	r2.x = asint(dot(asfloat(r0.yzw), asfloat(r0.yzw)));
	r2.x = asint(rsqrt(asfloat(r2.x)));
	r0.yzw = asint(asfloat(r0.yzw) * asfloat(r2.xxx));
	r2.x = asint(max(r5.y, r5.x));
	r2.x = asint(max(r5.z, asfloat(r2.x)));
	r2.x = asint(-(asfloat(r2.x)) + 1);
	r2.y = asint(dot(i.texcoord3.xyz, i.texcoord3.xyz));
	r4.x = asint(_LightTexture0.Sample(sampler__LightTexture0, asfloat(r2.yy)));
	r4.yzw = asint(float3(0, 0, 1));
	r2.y = asint(dot(i.texcoord2.xyz, i.texcoord2.xyz));
	r2.y = asint(rsqrt(asfloat(r2.y)));
	r4.yzw = asint(asfloat(r2.yyy) * i.texcoord2.xyz);
	r2.z = asint(dot(asfloat(r0.yzw), asfloat(r4.yzw)));
	r2.w = asint(max(asfloat(r2.z), 0));
	r6 = asfloat(r4.xxx) * cb0[2].xyz;
	r3.w = dot(asfloat(r4.yzw), asfloat(r1.xyz));
	r4.x = (r3.w < 0) ? -1 : 0;
	r5.w = r3.w * -0.25;
	r3.w = (r4.x != 0) ? r5.w : r3.w;
	r4.x = asint(r3.w * r3.w);
	r3.w = r3.w * asfloat(r4.x);
	r3.w = r3.w * 0.860000014 + 0.140000001;
	r2.z = asint(abs(asfloat(r2.z)) * 0.524999976 + 1.22500002);
	r2.z = asint(asfloat(r2.z) * r3.w);
	r7 = cb2[1].xyz * float3(-2.88539004, -2.88539004, -2.88539004);
	r7 = exp2(r7.xyz);
	r7 = asfloat(r2.zzz) * r7.xyz;
	r7 = r6.xyz * r7.xyz;
	r7 = r3.xyz * r7.xyz;
	r7 = r7.xyz * cb2[4].www;
	r2.z = asint(-(asfloat(r1.w)) * cb2[12].y + 1);
	r8 = i.texcoord2.xyz * asfloat(r2.yyy) + -(asfloat(r1.xyz));
	r2.y = asint(dot(r8.xyz, r8.xyz));
	r2.y = asint(rsqrt(asfloat(r2.y)));
	r8 = asfloat(r2.yyy) * r8.xyz;
	r2.y = asint(dot(asfloat(r0.yzw), r8.xyz));
	r2.y = asint(max(asfloat(r2.y), 0));
	r0.y = asint(dot(asfloat(r0.yzw), -(asfloat(r1.xyz))));
	r0.z = asint(dot(asfloat(r4.yzw), r8.xyz));
	r0.yz = asint(max(asfloat(r0.yz), float2(0, 0)));
	r0.w = asint(asfloat(r2.w) + cb2[5].z);
	r0.w = asint(asfloat(r0.w) * cb2[5].w);
	r1.x = asint(asfloat(r2.z) * 0.797884583);
	r1.y = asint(-(asfloat(r2.z)) * 0.797884583 + 1);
	r1.z = asint(asfloat(r0.w) * asfloat(r1.y) + asfloat(r1.x));
	r1.x = asint(asfloat(r0.y) * asfloat(r1.y) + asfloat(r1.x));
	r1.x = asint(asfloat(r1.z) * asfloat(r1.x) + 0.00000999999975);
	r1.x = asint(1 / asfloat(r1.x));
	r1.y = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.y = asint(max(asfloat(r1.y), 0.0000999999975));
	r1.y = asint(2 / asfloat(r1.y));
	r1.y = asint(asfloat(r1.y) + -2);
	r1.y = asint(max(asfloat(r1.y), 0.0000999999975));
	r1.z = asint(asfloat(r1.y) + 2);
	r1.xz = asint(asfloat(r1.xz) * float2(0.25, 0.159154937));
	r2.y = asint(log2(asfloat(r2.y)));
	r1.y = asint(asfloat(r1.y) * asfloat(r2.y));
	r1.y = asint(exp2(asfloat(r1.y)));
	r1.y = asint(asfloat(r1.z) * asfloat(r1.y));
	r0.yz = asint(-(asfloat(r0.yz)) + float2(1, 1));
	r1.z = asint(asfloat(r0.y) * asfloat(r0.y));
	r1.xz = asint(asfloat(r1.yz) * asfloat(r1.xz));
	r1.x = asint(asfloat(r1.x) * 12.5663710);
	r0.yw = asint(asfloat(r0.yw) * asfloat(r1.zx));
	r0.w = asint(max(asfloat(r0.w), 0));
	r1.x = asint(asfloat(r1.w) * cb2[12].y + -(asfloat(r2.x)));
	r1.x = asint(saturate(asfloat(r1.x) + 1));
	r1.yzw = asint(asfloat(r0.xxx) * -(cb2[1].xyz));
	r1.yzw = asint(asfloat(r1.yzw) * float3(1.44269502, 1.44269502, 1.44269502));
	r1.yzw = asint(exp2(asfloat(r1.yzw)));
	r1.yzw = asint(min(asfloat(r1.yzw), float3(1, 1, 1)));
	r0.x = (cb1[5].x >= 0) ? -1 : 0;
	r2.x = asint(-(i.texcoord7.y) + i.texcoord7.w);
	r2.y = (r0.x != 0) ? r2.x : asint(i.texcoord7.y);
	r2.x = asint(i.texcoord7.x);
	r2.xy = asint(asfloat(r2.xy) / i.texcoord7.ww);
	r2.x = asint(_RefractionTex2.Sample(sampler__RefractionTex2, asfloat(r2.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r2.xyz = asint(asfloat(r1.yzw) * asfloat(r2.xyz));
	r4.xyz = asint(-(r5.xyz) + asfloat(r1.xxx));
	r4.xyz = asint(asfloat(r0.yyy) * asfloat(r4.xyz) + r5.xyz);
	r3.xyz = r3.xyz * r7.xyz;
	r1.xyz = asint(-(asfloat(r1.yzw)) + float3(1, 1, 1));
	r1.xyz = asint(r3.xyz * asfloat(r1.xyz) + asfloat(r2.xyz));
	r2.xyz = asint(-(asfloat(r4.xyz)) + float3(1, 1, 1));
	r0.xyw = asint(r6.xyz * asfloat(r0.www));
	r3.xyz = -(r5.xyz) + float3(1, 1, 1);
	r1.w = asint(asfloat(r0.z) * asfloat(r0.z));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.z = asint(asfloat(r0.z) * asfloat(r1.w));
	r3.xyz = r3.xyz * asfloat(r0.zzz) + r5.xyz;
	r0.xyz = asint(asfloat(r0.xyw) * r3.xyz);
	o.xyz = asfloat(r1.xyz) * asfloat(r2.xyz) + asfloat(r0.xyz);

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ShadowCaster" }
			Cull [_Cull]
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;

float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
#if defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)
float4 unity_ShadowSplitSpheres[4];
#endif
float4 unity_ShadowSplitSqRadii;
float4 unity_LightShadowBias;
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

float4 vert(float4 position : POSITION) : SV_Position
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;

float4 cb1[5];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);

float4 cb2[1];
cb2[0] = _WorldSpaceLightPos0;

float4 cb3[6];
cb3[0] = unity_ShadowSplitSpheres[0];
cb3[1] = unity_ShadowSplitSpheres[1];
cb3[2] = unity_ShadowSplitSpheres[2];
cb3[3] = unity_ShadowSplitSpheres[3];
cb3[4] = unity_ShadowSplitSqRadii;
cb3[5] = unity_LightShadowBias;

float4 cb4[7];
cb4[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb4[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb4[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb4[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb4[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb4[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb4[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

float4 cb5[21];
cb5[0] = glstate_lightmodel_ambient;
cb5[1] = unity_AmbientSky;
cb5[2] = unity_AmbientEquator;
cb5[3] = unity_AmbientGround;
cb5[4] = unity_IndirectSpecColor;
cb5[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb5[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb5[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb5[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb5[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb5[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb5[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb5[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb5[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb5[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb5[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb5[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb5[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb5[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb5[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb5[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	float4 o;

	int4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	int3 r5;
	float4 r6;
	r0.xyz = asint(position.yyy * cb4[1].xyz);
	r0.xyz = asint(cb4[0].xyz * position.xxx + asfloat(r0.xyz));
	r0.xyz = asint(cb4[2].xyz * position.zzz + asfloat(r0.xyz));
	r0.xyz = asint(cb4[3].xyz * position.www + asfloat(r0.xyz));
	r1.xyz = -(asfloat(r0.xyz)) + cb1[4].xyz;
	r0.w = asint(dot(r1.xyz, r1.xyz));
	r0.w = asint(sqrt(asfloat(r0.w)));
	r1.xyz = asfloat(r0.www) * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = asfloat(r0.xzxz) + cb0[11].xzxz;
	r3 = r2.zwzw * cb0[8].xxyy;
	r2 = r2 * cb0[8].zzww;
	r4 = float3(1, 1, 1) / r1.xyz;
	r4 = r4.xyz + float3(-1, -1, -1);
	r5 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r5.x != 0) {
		r6.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r3.xy, r4.x);
		r6.yzw = float3(0, 0, 1);
		r6.xyz = r1.xxx * r6.xyz;
	} else {
		r6.xyz = float3(0, 0, 0);
	}
	if (r5.y != 0) {
		r3.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r3.zw, r4.y);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.yyy + r6.xyz;
	}
	if (r5.z != 0) {
		r3.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r2.xy, r4.z);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.zzz + r6.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r2.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r6.xyz;
	r0.xyz = asint(r1.xyz * cb0[11].www + asfloat(r0.xyz));
	r0.w = (cb3[5].z != 0) ? -1 : 0;
	r1.x = cb4[4].y;
	r1.y = cb4[5].y;
	r1.z = cb4[6].y;
	r1.w = dot(r1.xyz, r1.xyz);
	r1.w = rsqrt(r1.w);
	r1.xyz = r1.www * r1.xyz;
	r2.xyz = -(asfloat(r0.xyz)) * cb2[0].www + cb2[0].xyz;
	r1.w = dot(r2.xyz, r2.xyz);
	r1.w = rsqrt(r1.w);
	r2.xyz = r1.www * r2.xyz;
	r1.w = dot(r1.xyz, r2.xyz);
	r1.w = -(r1.w) * r1.w + 1;
	r1.w = sqrt(r1.w);
	r1.w = r1.w * cb3[5].z;
	r1.xyz = -(r1.xyz) * r1.www + asfloat(r0.xyz);
	r2 = r1.y * cb5[18];
	r2 = cb5[17] * r1.x + r2;
	r1 = cb5[19] * r1.z + r2;
	r1 = r1 + cb5[20];
	r2 = asfloat(r0.y) * cb5[18];
	r2 = cb5[17] * asfloat(r0.x) + r2;
	r2 = cb5[19] * asfloat(r0.z) + r2;
	r2 = r2 + cb5[20];
	r0 = asint((r0.w != 0) ? r1 : r2);
	r1.x = cb3[5].x / asfloat(r0.w);
	r1.x = min(r1.x, 0);
	r1.x = max(r1.x, -1);
	r0.z = asint(asfloat(r0.z) + r1.x);
	r1.x = min(asfloat(r0.w), asfloat(r0.z));
	r1.x = -(asfloat(r0.z)) + r1.x;
	o.z = cb3[5].y * r1.x + asfloat(r0.z);
	o.xyw = asfloat(r0.xyw);

	return o;

}

float4 frag(float4 sv_position : SV_Position) : SV_Target
{


	return 0;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "Deferred" }
			Cull [_Cull]
			ZWrite On
			ZTest Less
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord5 : TEXCOORD5;
	float3 texcoord6 : TEXCOORD6;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _FoamMap;
Texture2D _FoamNormalMap;
Texture2D _FoamTex;
Texture2D _LocalDiffuseMap;
Texture2D _SubsurfaceScattering;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__FoamMap;
SamplerState sampler__FoamNormalMap;
SamplerState sampler__FoamTex;
SamplerState sampler__LocalDiffuseMap;
SamplerState sampler__SubsurfaceScattering;
SamplerState sampler__WaterlessDepthTexture;

float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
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
float4 _SpecColor;
float4 _LocalMapsCoords;
float4 _Color;
float4 _Glossiness;
float4 _ZBufferParams;
float4 _FoamParameters;
float4 _FoamShoreIntensity;
float4 _FoamTiling;
float4 _FoamNormalScale;
float4 _FoamDiffuseColor;
float4 _FoamSpecularColor;
float4 _LightSmoothnessMul;
float4 _Cull;
float4 _WaterId;

VS_OUT vert(VS_IN i)
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[7];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;
cb2[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb2[5] = _ProjectionParams;
cb2[6] = _ScreenParams;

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

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	float3 r6;
	int3 r7;
	float4 r8;
	r0 = i.position.y * cb2[1];
	r0 = cb2[0] * i.position.x + r0;
	r0 = cb2[2] * i.position.z + r0;
	r0 = cb2[3] * i.position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.y * cb0[13];
	r2 = cb0[12] * r0.x + r2;
	r2 = cb0[14] * r0.z + r2;
	r2 = cb0[15] * r0.w + r2;
	r3.xz = float2(0.5, 0.5);
	r3.y = cb1[5].x;
	r4.xyz = r2.xyw * r3.zyz;
	r4.w = r4.y * 0.5;
	o.texcoord.xy = r4.zz + r4.xw;
	r4 = r0.xzxz + cb0[11].xzxz;
	r5 = r4.zwzw * cb0[8].xxyy;
	r4 = r4 * cb0[8].zzww;
	r6 = float3(1, 1, 1) / r1.xyz;
	r6 = r6.xyz + float3(-1, -1, -1);
	r7 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r7.x != 0) {
		r8.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r5.xy, r6.x);
		r8.yzw = float3(0, 0, 1);
		r8.xyz = r1.xxx * r8.xyz;
	} else {
		r8.xyz = float3(0, 0, 0);
	}
	if (r7.y != 0) {
		r5.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r5.zw, r6.y);
		r5.yzw = float3(0, 0, 1);
		r8.xyz = r5.xyz * r1.yyy + r8.xyz;
	}
	if (r7.z != 0) {
		r5.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r4.xy, r6.z);
		r5.yzw = float3(0, 0, 1);
		r8.xyz = r5.xyz * r1.zzz + r8.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r4.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r8.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	r1 = cb3[20] * r0.w + r1;
	r3.xyz = r3.xyz * r1.xyw;
	r3.w = r3.y * 0.5;
	o.texcoord4.xy = r3.zz + r3.xw;
	r3.x = dot(i.normal.xyz, cb2[4].xyz);
	r3.y = dot(i.normal.xyz, cb2[5].xyz);
	r3.z = dot(i.normal.xyz, cb2[6].xyz);
	r0.w = dot(r3.xyz, r3.xyz);
	r0.w = rsqrt(r0.w);
	o.texcoord3.xyz = r0.www * r3.xyz;
	o.texcoord1 = r0.xyz + -(cb1[4].xyz);
	o.sv_position = r1;
	o.texcoord.zw = r2.zw;
	o.texcoord3.w = 0;
	o.texcoord4.zw = r1.zw;
	o.texcoord5 = float4(0, 0, 0, 0);
	o.texcoord6 = r0.xyz;
	o.texcoord2 = float2(0, 0);

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[59];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _SpecColor;
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _LocalMapsCoords;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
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
cb0[53] = _Color;
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, _Glossiness.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

float4 cb2[14];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
cb2[7] = _FoamParameters;
cb2[8] = float4(_FoamShoreIntensity.x, _FoamTiling.x, _FoamTiling.y, 0.0);
cb2[9] = float4(0.0, 0.0, 0.0, _FoamNormalScale.x);
cb2[10] = float4(_FoamDiffuseColor.x, _FoamDiffuseColor.y, _FoamDiffuseColor.z, 0.0);
cb2[11] = _FoamSpecularColor;
cb2[12] = float4(0.0, _LightSmoothnessMul.x, 0.0, _Cull.x);
cb2[13] = float4(0.0, _WaterId.x, _WaterId.y, _WaterId.z);


	PS_OUT o;

	int4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	float3 r6;
	r0 = asint(i.texcoord6.xzxz + cb0[11].xzxz);
	r0 = asint(asfloat(r0) * cb0[8].xxyy);
	r1 = r0;
	r2.xyz = int3(0, 0, 0);
	while (true) {
		r2.w = (r2.z >= 3) ? -1 : 0;
		if (r2.w != 0) break;
		r3.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, asfloat(r1.xy), 0);
		r3.yzw = float3(0, 0, 1);
		r4.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, asfloat(r1.zw), 0);
		r4.yzw = float3(0, 0, 1);
		r3.xy = r3.xz + r4.xz;
		r2.xy = asint(-(asfloat(r2.xy)) + r3.xy);
		r1 = asint(-(asfloat(r2.xyxy)) * cb0[8].xxyy + asfloat(r1));
		r2.z = r2.z + 1;
	}
	r0.x = asint(_GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, asfloat(r1.xy), 0));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = asint(_GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, asfloat(r1.zw), 0));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = r0.y;
	r0.x = asint(dot(asfloat(r1.xy), float2(1, 1)));
	r0.x = asint(asfloat(r0.x) + cb0[11].y);
	r0.x = asint(asfloat(r0.x) + 0.0399999991);
	r0.x = (asfloat(r0.x) >= i.texcoord6.y) ? -1 : 0;
	r0.yzw = asint(i.texcoord4.xyz / i.texcoord4.www);
	r1.x = asint(_WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.y = (asfloat(r0.w) < asfloat(r1.x)) ? -1 : 0;
	r0.x = (r0.x == 0) ? -1 : 0;
	r0.x = r0.x | r0.y;
	if (r0.x != 0) discard;
	r0.x = asint(cb1[7].z * asfloat(r0.w) + cb1[7].w);
	r0.x = asint(1 / asfloat(r0.x));
	r0.y = asint(cb1[7].z * asfloat(r1.x) + cb1[7].w);
	r0.y = asint(1 / asfloat(r0.y));
	r0.z = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r1.xyz = asint(asfloat(r0.zzz) * i.texcoord1.xyz);
	r0.z = asint(dot(i.texcoord3.xyz, i.texcoord3.xyz));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r2.xyz = asint(asfloat(r0.zzz) * i.texcoord3.xyz);
	r0.z = (cb2[12].w == 1) ? -1 : 0;
	r2.xyz = (r0.zzz != 0) ? asint(-(asfloat(r2.xyz))) : r2.xyz;
	r3.xy = i.texcoord.xy / i.texcoord.ww;
	r4.x = _FoamMap.Sample(sampler__FoamMap, r3.xy);
	r4.yzw = float3(0, 0, 1);
	r0.zw = asint(i.texcoord2.xy * cb2[8].yz);
	r1.w = asint(cb2[7].z + 1);
	r0.x = asint(-(asfloat(r0.x)) + asfloat(r0.y));
	r0.x = asint(max(asfloat(r0.x), 0));
	r0.x = asint(asfloat(r0.x) + 1);
	r0.x = asint(asfloat(r0.x) * asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * asfloat(r0.x));
	r0.x = asint(asfloat(r1.w) / asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * cb2[8].x);
	r5.x = _FoamTex.Sample(sampler__FoamTex, asfloat(r0.zw));
	r5.yzw = float3(0, 0, 1);
	r6 = r4.xxx + float3(0, -0.25, -0.800000012);
	r6 = saturate(r6.xyz * float3(3.33333325, 1.81818175, 5));
	r0.y = asint(saturate(dot(r5.xyz, r6.xyz)));
	r0.x = asint(asfloat(r0.x) * r5.x);
	r0.x = asint(r4.x * asfloat(r0.y) + asfloat(r0.x));
	r0.x = asint(saturate(r4.y + asfloat(r0.x)));
	r4.xyz = -(cb0[53].xyz) + cb2[10].xyz;
	r4.xyz = asfloat(r0.xxx) * r4.xyz + cb0[53].xyz;
	r5.xyz = -(cb0[3].xyz) + cb2[11].xyz;
	r5.xyz = asfloat(r0.xxx) * r5.xyz + cb0[3].xyz;
	r0.y = asint(-(cb0[58].y) + cb2[11].w);
	r5.w = asfloat(r0.x) * asfloat(r0.y) + cb0[58].y;
	r0.y = (r3.y < 0) ? -1 : 0;
	r1.w = asint(-(r3.y) + 1);
	r3.z = (r0.y != 0) ? asfloat(r1.w) : r3.y;
	r3.x = _LocalDiffuseMap.Sample(sampler__LocalDiffuseMap, r3.xz);
	r3.yzw = float3(0, 0, 1);
	r4.xyz = r3.xyz + r4.xyz;
	r0.y = asint(dot(r3.xyz, r3.xyz));
	r0.y = asint(sqrt(asfloat(r0.y)));
	r0.y = asint(min(asfloat(r0.y), 1));
	r0.y = asint(-(asfloat(r0.y)) + 1);
	r3.x = _FoamNormalMap.Sample(sampler__FoamNormalMap, asfloat(r0.zw));
	r3.yzw = float3(0, 0, 1);
	r0.z = asint(asfloat(r0.x) * cb2[9].w);
	r3.xy = r3.wy * float2(2, 2) + float2(-1, -1);
	r3.xz = asfloat(r0.zz) * r3.xy;
	r3.y = 0;
	r2.xyz = asint(asfloat(r2.xyz) + r3.xyz);
	r0.z = asint(dot(asfloat(r2.xyz), asfloat(r2.xyz)));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r2.xyz = asint(asfloat(r0.zzz) * asfloat(r2.xyz));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.x = asint(asfloat(r0.x) * asfloat(r0.y));
	r0.y = asint(max(r5.y, r5.x));
	r0.y = asint(max(r5.z, asfloat(r0.y)));
	r0.y = asint(-(asfloat(r0.y)) + 1);
	r0.zw = asint(i.texcoord6.xz * cb0[5].zz + cb0[5].xy);
	r3.x = _SubsurfaceScattering.Sample(sampler__SubsurfaceScattering, asfloat(r0.zw));
	r3.yzw = float3(0, 0, 1);
	r3.xyz = r3.www * r3.xyz;
	r0.z = asint(dot(asfloat(r2.xyz), -(asfloat(r1.xyz))));
	r0.z = asint(max(asfloat(r0.z), 0));
	r0.y = asint(r5.w * cb2[12].y + -(asfloat(r0.y)));
	r0.y = asint(saturate(asfloat(r0.y) + 1));
	r0.z = asint(-(asfloat(r0.z)) + 1);
	r0.w = asint(asfloat(r0.z) * asfloat(r0.z));
	r0.w = asint(asfloat(r0.w) * asfloat(r0.w));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r1.xyz = asint(-(r5.xyz) + asfloat(r0.yyy));
	r0.yzw = asint(asfloat(r0.zzz) * asfloat(r1.xyz) + r5.xyz);
	r1.xyz = asint(r3.xyz * r4.xyz);
	r0.yzw = asint(-(asfloat(r0.yzw)) + float3(1, 1, 1));
	r0.yzw = asint(asfloat(r0.yzw) * asfloat(r1.xyz));
	r0.yzw = asint(asfloat(r0.yzw) * asfloat(r0.xxx));
	o.sv_target3.xyz = exp2(-(asfloat(r0.yzw)));
	o.sv_target2.xyz = asfloat(r2.xyz) * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target.yz = r4.yz;
	o.sv_target.w = cb2[13].w;
	o.sv_target.x = asfloat(r0.x);
	o.sv_target1 = r5;
	o.sv_target2.w = 1;
	o.sv_target3.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "VertexLMRGBM" }
			Cull [_Cull]
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;

float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4 _CosTime;
float4 unity_DeltaTime;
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

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;

float4 cb1[5];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;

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

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	int3 r5;
	float4 r6;
	r0 = position.y * cb2[1];
	r0 = cb2[0] * position.x + r0;
	r0 = cb2[2] * position.z + r0;
	r0 = cb2[3] * position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.xzxz + cb0[11].xzxz;
	r3 = r2.zwzw * cb0[8].xxyy;
	r2 = r2 * cb0[8].zzww;
	r4 = float3(1, 1, 1) / r1.xyz;
	r4 = r4.xyz + float3(-1, -1, -1);
	r5 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r5.x != 0) {
		r6.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r3.xy, r4.x);
		r6.yzw = float3(0, 0, 1);
		r6.xyz = r1.xxx * r6.xyz;
	} else {
		r6.xyz = float3(0, 0, 0);
	}
	if (r5.y != 0) {
		r3.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r3.zw, r4.y);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.yyy + r6.xyz;
	}
	if (r5.z != 0) {
		r3.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r2.xy, r4.z);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.zzz + r6.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r2.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r6.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	r0 = cb3[20] * r0.w + r1;
	o.sv_position = r0;
	o.texcoord = r0.zw;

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
