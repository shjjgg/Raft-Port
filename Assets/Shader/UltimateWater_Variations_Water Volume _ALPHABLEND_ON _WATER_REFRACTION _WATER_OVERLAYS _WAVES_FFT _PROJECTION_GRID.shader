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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_TEXCOORD5 : TEXCOORD5;
    float4 f_TEXCOORD6 : TEXCOORD6;
};
float _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
float4 _LightColor0;
float4 _SpecColor;
float4 _LocalMapsCoords;
float4 _Color;
float _Glossiness;
float3 _AbsorptionColor;
float4 _SubsurfaceScatteringShoreColor;
float4 _WrapSubsurfaceScatteringPack;
float4 _FoamParameters;
float _FoamShoreIntensity;
float2 _FoamTiling;
float _FoamNormalScale;
float3 _FoamDiffuseColor;
float4 _FoamSpecularColor;
float _LightSmoothnessMul;
float _Cull;
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _FoamMap;
SamplerState sampler__FoamMap;
Texture2D _FoamTex;
SamplerState sampler__FoamTex;
Texture2D _LocalDiffuseMap;
SamplerState sampler__LocalDiffuseMap;
Texture2D _FoamNormalMap;
SamplerState sampler__FoamNormalMap;
Texture2D _SubsurfaceScattering;
SamplerState sampler__SubsurfaceScattering;
Texture2D _RefractionTex2;
SamplerState sampler__RefractionTex2;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[16];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
    cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
    cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
    cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[7];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    float4 cb3[21];
    cb3[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb3[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb3[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb3[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb3[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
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
    r0.xyzw = float4((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z), (v.a0.y * cb2[1].w));
    r0.xyzw = float4((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z), (cb2[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z), (cb2[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r1.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.x = sqrt(r1.x);
    r1.xyz = float3((r1.x * cb0[8].x + -1.0), (r1.x * cb0[8].y + -1.0), (r1.x * cb0[8].z + -1.0));
    r1.xyz = float3(saturate((r1.x * cb0[6].x)), saturate((r1.y * cb0[6].x)), saturate((r1.z * cb0[6].x)));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r2.xyzw = float4((r0.y * cb0[13].x), (r0.y * cb0[13].y), (r0.y * cb0[13].z), (r0.y * cb0[13].w));
    r2.xyzw = float4((cb0[12].x * r0.x + r2.x), (cb0[12].y * r0.x + r2.y), (cb0[12].z * r0.x + r2.z), (cb0[12].w * r0.x + r2.w));
    r2.xyzw = float4((cb0[14].x * r0.z + r2.x), (cb0[14].y * r0.z + r2.y), (cb0[14].z * r0.z + r2.z), (cb0[14].w * r0.z + r2.w));
    r2.xyzw = float4((cb0[15].x * r0.w + r2.x), (cb0[15].y * r0.w + r2.y), (cb0[15].z * r0.w + r2.z), (cb0[15].w * r0.w + r2.w));
    r3.xz = float2(0.5, 0.5);
    r3.y = cb1[5].x;
    r4.xyz = float3((r2.x * r3.z), (r2.y * r3.y), (r2.w * r3.z));
    r4.w = (r4.y * 0.5);
    o.f_TEXCOORD0.xy = float2((r4.z + r4.x), (r4.z + r4.w));
    r4.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r5.xyzw = float4((r4.z * cb0[8].x), (r4.w * cb0[8].x), (r4.z * cb0[8].y), (r4.w * cb0[8].y));
    r4.xyzw = float4((r4.x * cb0[8].z), (r4.y * cb0[8].z), (r4.z * cb0[8].w), (r4.w * cb0[8].w));
    r6.xyz = float3((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z));
    r6.xyz = float3((r6.x + -1.0), (r6.y + -1.0), (r6.z + -1.0));
    r7.xyz = float3(asfloat((((r1.x) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r7.x) != 0u) {
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r5.x, r5.y), r6.x);
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r1.x * r8.x), (r1.x * r8.y), (r1.x * r8.z));
    } else {
        r8.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r7.y) != 0u) {
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r5.z, r5.w), r6.y);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r5.x * r1.y + r8.x), (r5.y * r1.y + r8.y), (r5.z * r1.y + r8.z));
    }
    if (asuint(r7.z) != 0u) {
        _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r4.x, r4.y), r6.z);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r5.x * r1.z + r8.x), (r5.y * r1.z + r8.y), (r5.z * r1.z + r8.z));
    }
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r4.z, r4.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r8.x), (r1.y + r8.y), (r1.z + r8.z));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r1.x = ((v.a1.x * cb2[4].x) + (v.a1.y * cb2[4].y) + (v.a1.z * cb2[4].z));
    r1.y = ((v.a1.x * cb2[5].x) + (v.a1.y * cb2[5].y) + (v.a1.z * cb2[5].z));
    r1.z = ((v.a1.x * cb2[6].x) + (v.a1.y * cb2[6].y) + (v.a1.z * cb2[6].z));
    r1.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.w = rsqrt(r1.w);
    o.f_TEXCOORD5.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r1.xyzw = float4((r0.y * cb3[18].x), (r0.y * cb3[18].y), (r0.y * cb3[18].z), (r0.y * cb3[18].w));
    r1.xyzw = float4((cb3[17].x * r0.x + r1.x), (cb3[17].y * r0.x + r1.y), (cb3[17].z * r0.x + r1.z), (cb3[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb3[19].x * r0.z + r1.x), (cb3[19].y * r0.z + r1.y), (cb3[19].z * r0.z + r1.z), (cb3[19].w * r0.z + r1.w));
    r1.xyzw = float4((cb3[20].x * r0.w + r1.x), (cb3[20].y * r0.w + r1.y), (cb3[20].z * r0.w + r1.z), (cb3[20].w * r0.w + r1.w));
    r3.xyz = float3((r3.x * r1.x), (r3.y * r1.y), (r3.z * r1.w));
    r3.w = (r3.y * 0.5);
    o.f_TEXCOORD3.xy = float2((r3.z + r3.x), (r3.z + r3.w));
    o.f_TEXCOORD1.xyz = float3((r0.x + -(cb1[4].x)), (r0.y + -(cb1[4].y)), (r0.z + -(cb1[4].z)));
    o.f_SV_Position.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    o.f_TEXCOORD0.zw = float2(r2.z, r2.w);
    o.f_TEXCOORD1.w = 0.0;
    o.f_TEXCOORD3.zw = float2(r1.z, r1.w);
    o.f_TEXCOORD4.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    o.f_TEXCOORD5.w = 0.0;
    o.f_TEXCOORD6.x = 0.0;
    o.f_TEXCOORD6.yzw = float3(r0.x, r0.y, r0.z);
    o.f_TEXCOORD2.xy = float2(0.0, 0.0);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 cb0[59];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[3] = float4(_SpecColor.x, _SpecColor.y, _SpecColor.z, _SpecColor.w);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_LocalMapsCoords.x, _LocalMapsCoords.y, _LocalMapsCoords.z, _LocalMapsCoords.w);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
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
    cb0[53] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
    cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[58] = float4(0.0, _Glossiness, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[1];
    cb2[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
    float4 cb3[13];
    cb3[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb3[1] = float4(_AbsorptionColor.x, _AbsorptionColor.y, _AbsorptionColor.z, 0.0);
    cb3[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb3[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb3[4] = float4(_SubsurfaceScatteringShoreColor.x, _SubsurfaceScatteringShoreColor.y, _SubsurfaceScatteringShoreColor.z, _SubsurfaceScatteringShoreColor.w);
    cb3[5] = float4(_WrapSubsurfaceScatteringPack.x, _WrapSubsurfaceScatteringPack.y, _WrapSubsurfaceScatteringPack.z, _WrapSubsurfaceScatteringPack.w);
    cb3[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb3[7] = float4(_FoamParameters.x, _FoamParameters.y, _FoamParameters.z, _FoamParameters.w);
    cb3[8] = float4(_FoamShoreIntensity, _FoamTiling.x, _FoamTiling.y, 0.0);
    cb3[9] = float4(0.0, 0.0, 0.0, _FoamNormalScale);
    cb3[10] = float4(_FoamDiffuseColor.x, _FoamDiffuseColor.y, _FoamDiffuseColor.z, 0.0);
    cb3[11] = float4(_FoamSpecularColor.x, _FoamSpecularColor.y, _FoamSpecularColor.z, _FoamSpecularColor.w);
    cb3[12] = float4(0.0, _LightSmoothnessMul, 0.0, _Cull);
    r0.xyzw = float4((i.f_TEXCOORD6.y + cb0[11].x), (i.f_TEXCOORD6.w + cb0[11].z), (i.f_TEXCOORD6.y + cb0[11].x), (i.f_TEXCOORD6.w + cb0[11].z));
    r0.xyzw = float4((r0.x * cb0[8].x), (r0.y * cb0[8].x), (r0.z * cb0[8].y), (r0.w * cb0[8].y));
    r1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r2.xyz = float3(0.0, 0.0, 0.0);
    while (true) {
        r2.w = asfloat((((asint(r2.z)) >= (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r2.w) != 0u) break;
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r1.x, r1.y), 0.0);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r1.z, r1.w), 0.0);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r3.xy = float2((r3.x + r4.x), (r3.z + r4.z));
        r2.xy = float2((-(r2.x) + r3.x), (-(r2.y) + r3.y));
        r1.xyzw = float4((-(r2.x) * cb0[8].x + r1.x), (-(r2.y) * cb0[8].x + r1.y), (-(r2.x) * cb0[8].y + r1.z), (-(r2.y) * cb0[8].y + r1.w));
        r2.z = asfloat((asuint(r2.z) + asuint(1.401298464324817e-45)));
    }
    _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r1.x, r1.y), 0.0);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r1.z, r1.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = r0.y;
    r0.x = ((r1.x * 1.0) + (r1.y * 1.0));
    r0.x = (r0.x + cb0[11].y);
    r0.x = (r0.x + 0.03999999910593033);
    r0.x = asfloat((((r0.x) >= (i.f_TEXCOORD6.z)) ? 0xFFFFFFFFu : 0u));
    o0.w = asfloat((asuint(r0.x) & asuint(1.0)));
    if (asuint(r0.x) == 0u) discard;
    r0.xyz = float3((i.f_TEXCOORD3.z / i.f_TEXCOORD3.w), (i.f_TEXCOORD3.x / i.f_TEXCOORD3.w), (i.f_TEXCOORD3.y / i.f_TEXCOORD3.w));
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    _smp = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(r0.y, r0.z));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb1[7].z * r1.x + cb1[7].w);
    r0.y = (1.0 / r0.y);
    r0.z = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r0.z = rsqrt(r0.z);
    r1.xyz = float3((r0.z * i.f_TEXCOORD1.x), (r0.z * i.f_TEXCOORD1.y), (r0.z * i.f_TEXCOORD1.z));
    r0.w = ((i.f_TEXCOORD5.x * i.f_TEXCOORD5.x) + (i.f_TEXCOORD5.y * i.f_TEXCOORD5.y) + (i.f_TEXCOORD5.z * i.f_TEXCOORD5.z));
    r0.w = rsqrt(r0.w);
    r2.xyz = float3((r0.w * i.f_TEXCOORD5.x), (r0.w * i.f_TEXCOORD5.y), (r0.w * i.f_TEXCOORD5.z));
    r0.w = asfloat((((cb3[12].w) == (1.0)) ? 0xFFFFFFFFu : 0u));
    r2.xyz = float3(((asuint(r0.w) != 0u) ? -(r2.x) : r2.x), ((asuint(r0.w) != 0u) ? -(r2.y) : r2.y), ((asuint(r0.w) != 0u) ? -(r2.z) : r2.z));
    r3.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _FoamMap.Sample(sampler__FoamMap, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.zw = float2((i.f_TEXCOORD2.x * cb3[8].y), (i.f_TEXCOORD2.y * cb3[8].z));
    r0.w = (cb3[7].z + 1.0);
    r0.x = (-(r0.x) + r0.y);
    r0.y = max(r0.x, 0.0);
    r0.y = (r0.y + 1.0);
    r0.y = (r0.y * r0.y);
    r0.y = (r0.y * r0.y);
    r0.y = (r0.w / r0.y);
    r0.y = (r0.y * cb3[8].x);
    _smp = _FoamTex.Sample(sampler__FoamTex, float2(r4.z, r4.w));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r6.xyz = float3((r4.x + 0.0), (r4.x + -0.25), (r4.x + -0.800000011920929));
    r6.xyz = float3(saturate((r6.x * 3.3333332538604736)), saturate((r6.y * 1.8181817531585693)), saturate((r6.z * 5.0)));
    r0.w = saturate(((r5.x * r6.x) + (r5.y * r6.y) + (r5.z * r6.z)));
    r0.y = (r0.y * r5.x);
    r0.y = (r4.x * r0.w + r0.y);
    r0.y = saturate((r4.y + r0.y));
    r5.xyz = float3((-(cb0[53].x) + cb3[10].x), (-(cb0[53].y) + cb3[10].y), (-(cb0[53].z) + cb3[10].z));
    r5.xyz = float3((r0.y * r5.x + cb0[53].x), (r0.y * r5.y + cb0[53].y), (r0.y * r5.z + cb0[53].z));
    r6.xyz = float3((-(cb0[3].x) + cb3[11].x), (-(cb0[3].y) + cb3[11].y), (-(cb0[3].z) + cb3[11].z));
    r6.xyz = float3((r0.y * r6.x + cb0[3].x), (r0.y * r6.y + cb0[3].y), (r0.y * r6.z + cb0[3].z));
    r0.w = (-(cb0[58].y) + cb3[11].w);
    r0.w = (r0.y * r0.w + cb0[58].y);
    r1.w = asfloat((((r3.y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r2.w = (-(r3.y) + 1.0);
    r3.z = ((asuint(r1.w) != 0u) ? r2.w : r3.y);
    _smp = _LocalDiffuseMap.Sample(sampler__LocalDiffuseMap, float2(r3.x, r3.z));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r5.xyz = float3((r3.x + r5.x), (r3.y + r5.y), (r3.z + r5.z));
    r1.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r1.w = sqrt(r1.w);
    r1.w = min(r1.w, 1.0);
    r1.w = (-(r1.w) + 1.0);
    _smp = _FoamNormalMap.Sample(sampler__FoamNormalMap, float2(r4.z, r4.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.w = (r0.y * cb3[9].w);
    r3.xy = float2((r3.w * 2.0 + -1.0), (r3.y * 2.0 + -1.0));
    r3.xz = float2((r2.w * r3.x), (r2.w * r3.y));
    r3.y = 0.0;
    r2.xyz = float3((r2.x + r3.x), (r2.y + r3.y), (r2.z + r3.z));
    r2.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r2.w = rsqrt(r2.w);
    r2.xyz = float3((r2.w * r2.x), (r2.w * r2.y), (r2.w * r2.z));
    r0.y = (-(r0.y) + 1.0);
    r0.y = (r0.y * r1.w);
    r1.w = max(r6.y, r6.x);
    r1.w = max(r6.z, r1.w);
    r2.w = ((r2.x * cb2[0].x) + (r2.y * cb2[0].y) + (r2.z * cb2[0].z));
    r3.x = max(r2.w, 0.0);
    r3.yz = float2((i.f_TEXCOORD6.y * cb0[5].z + cb0[5].x), (i.f_TEXCOORD6.w * cb0[5].z + cb0[5].y));
    _smp = _SubsurfaceScattering.Sample(sampler__SubsurfaceScattering, float2(r3.y, r3.z));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.y = ((cb2[0].x * r1.x) + (cb2[0].y * r1.y) + (cb2[0].z * r1.z));
    r3.z = asfloat((((r3.y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r3.w = (r3.y * -0.25);
    r3.y = ((asuint(r3.z) != 0u) ? r3.w : r3.y);
    r3.z = (r3.y * r3.y);
    r3.y = (r3.y * r3.z);
    r3.y = (r3.y * 0.8600000143051147 + 0.14000000059604645);
    r2.w = (abs(r2.w) * 0.5249999761581421 + 1.225000023841858);
    r2.w = (r2.w * r3.y);
    r3.yzw = float3((cb3[1].x * -2.885390043258667), (cb3[1].y * -2.885390043258667), (cb3[1].z * -2.885390043258667));
    r3.yzw = float3(exp2(r3.y), exp2(r3.z), exp2(r3.w));
    r3.yzw = float3((r2.w * r3.y), (r2.w * r3.z), (r2.w * r3.w));
    r3.yzw = float3((r3.y * cb0[2].x), (r3.z * cb0[2].y), (r3.w * cb0[2].z));
    r3.yzw = float3((r3.y * cb3[4].w), (r3.z * cb3[4].w), (r3.w * cb3[4].w));
    r3.yzw = float3((r4.x * r4.w + r3.y), (r4.y * r4.w + r3.z), (r4.z * r4.w + r3.w));
    r2.w = (-(r0.w) * cb3[12].y + 1.0);
    r4.xyz = float3((-(i.f_TEXCOORD1.x) * r0.z + cb2[0].x), (-(i.f_TEXCOORD1.y) * r0.z + cb2[0].y), (-(i.f_TEXCOORD1.z) * r0.z + cb2[0].z));
    r0.z = ((r4.x * r4.x) + (r4.y * r4.y) + (r4.z * r4.z));
    r0.z = rsqrt(r0.z);
    r4.xyz = float3((r0.z * r4.x), (r0.z * r4.y), (r0.z * r4.z));
    r0.z = ((r2.x * r4.x) + (r2.y * r4.y) + (r2.z * r4.z));
    r0.z = max(r0.z, 0.0);
    r1.x = ((r2.x * -(r1.x)) + (r2.y * -(r1.y)) + (r2.z * -(r1.z)));
    r1.y = ((cb2[0].x * r4.x) + (cb2[0].y * r4.y) + (cb2[0].z * r4.z));
    r1.xy = float2(max(r1.x, 0.0), max(r1.y, 0.0));
    r1.z = (r3.x + cb3[5].x);
    r2.x = (r1.z * cb3[5].y);
    r2.y = (r2.w * 0.7978845834732056);
    r2.z = (-(r2.w) * 0.7978845834732056 + 1.0);
    r3.x = (r2.x * r2.z + r2.y);
    r2.y = (r1.x * r2.z + r2.y);
    r2.y = (r3.x * r2.y + 9.999999747378752e-06);
    r2.y = (1.0 / r2.y);
    r2.y = (r2.y * 0.25);
    r2.z = (r2.w * r2.w);
    r2.z = (r2.z * r2.z);
    r2.z = max(r2.z, 9.999999747378752e-05);
    r2.z = (2.0 / r2.z);
    r2.z = (r2.z + -2.0);
    r2.z = max(r2.z, 9.999999747378752e-05);
    r3.x = (r2.z + 2.0);
    r3.x = (r3.x * 0.15915493667125702);
    r0.z = log2(r0.z);
    r0.z = (r0.z * r2.z);
    r0.z = exp2(r0.z);
    r0.z = (r3.x * r0.z);
    r1.z = (-(r1.z) * cb3[5].y + 1.0);
    r2.z = (r1.z * r1.z);
    r2.z = (r2.z * r2.z);
    r1.z = (r1.z * r2.z);
    r1.xw = float2((-(r1.x) + 1.0), (-(r1.w) + 1.0));
    r2.z = (r1.x * r1.x);
    r2.z = (r2.z * r2.z);
    r1.x = (r1.x * r2.z);
    r2.z = (r1.y * r1.y);
    r2.z = ((r2.z * r2.w) + (r2.z * r2.w));
    r2.z = (r2.z + -0.5);
    r1.z = (r2.z * r1.z + 1.0);
    r2.z = (r2.z * r1.x + 1.0);
    r1.z = (r1.z * r2.z);
    r0.z = (r0.z * r2.y);
    r0.z = (r0.z * 12.566370964050293);
    r0.z = (r2.x * r0.z);
    r0.z = max(r0.z, 0.0);
    r1.z = (r2.x * r1.z);
    r1.w = (-(r1.w) + 1.0);
    r0.w = saturate((r0.w * cb3[12].y + r1.w));
    r2.xyz = float3((r0.x * -(cb3[1].x)), (r0.x * -(cb3[1].y)), (r0.x * -(cb3[1].z)));
    r2.xyz = float3((r2.x * 1.4426950216293335), (r2.y * 1.4426950216293335), (r2.z * 1.4426950216293335));
    r2.xyz = float3(exp2(r2.x), exp2(r2.y), exp2(r2.z));
    r2.xyz = float3(min(r2.x, 1.0), min(r2.y, 1.0), min(r2.z, 1.0));
    r0.x = asfloat((((cb1[5].x) >= (0.0)) ? 0xFFFFFFFFu : 0u));
    r1.w = (-(i.f_TEXCOORD3.y) + i.f_TEXCOORD3.w);
    r4.y = ((asuint(r0.x) != 0u) ? r1.w : i.f_TEXCOORD3.y);
    r4.x = i.f_TEXCOORD3.x;
    r4.xy = float2((r4.x / i.f_TEXCOORD3.w), (r4.y / i.f_TEXCOORD3.w));
    _smp = _RefractionTex2.Sample(sampler__RefractionTex2, float2(r4.x, r4.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.xyz = float3((r2.x * r4.x), (r2.y * r4.y), (r2.z * r4.z));
    r7.xyz = float3((-(r6.x) + r0.w), (-(r6.y) + r0.w), (-(r6.z) + r0.w));
    r7.xyz = float3((r1.x * r7.x + r6.x), (r1.x * r7.y + r6.y), (r1.x * r7.z + r6.z));
    r3.xyz = float3((r3.y * r5.x), (r3.z * r5.y), (r3.w * r5.z));
    r2.xyz = float3((-(r2.x) + 1.0), (-(r2.y) + 1.0), (-(r2.z) + 1.0));
    r2.xyz = float3((r3.x * r2.x + r4.x), (r3.y * r2.y + r4.y), (r3.z * r2.z + r4.z));
    r3.xyz = float3((-(r7.x) + 1.0), (-(r7.y) + 1.0), (-(r7.z) + 1.0));
    r4.xyz = float3((r5.x * cb0[2].x), (r5.y * cb0[2].y), (r5.z * cb0[2].z));
    r1.xzw = float3((r1.z * r4.x), (r1.z * r4.y), (r1.z * r4.z));
    r2.xyz = float3((r2.x * r3.x + -(r1.x)), (r2.y * r3.y + -(r1.z)), (r2.z * r3.z + -(r1.w)));
    r0.xyw = float3((r0.y * r2.x + r1.x), (r0.y * r2.y + r1.z), (r0.y * r2.z + r1.w));
    r1.xzw = float3((r0.z * cb0[2].x), (r0.z * cb0[2].y), (r0.z * cb0[2].z));
    r2.xyz = float3((-(r6.x) + 1.0), (-(r6.y) + 1.0), (-(r6.z) + 1.0));
    r0.z = (-(r1.y) + 1.0);
    r1.y = (r0.z * r0.z);
    r1.y = (r1.y * r1.y);
    r0.z = (r0.z * r1.y);
    r2.xyz = float3((r2.x * r0.z + r6.x), (r2.y * r0.z + r6.y), (r2.z * r0.z + r6.z));
    o0.xyz = float3((r1.x * r2.x + r0.x), (r1.z * r2.y + r0.y), (r1.w * r2.z + r0.w));
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD5 : TEXCOORD5;
    float4 f_TEXCOORD6 : TEXCOORD6;
    float4 f_TEXCOORD7 : TEXCOORD7;
    float4 f_TEXCOORD8 : TEXCOORD8;
};
float _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
float4x4 unity_WorldToLight;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
float4 _LightColor0;
float4 _SpecColor;
float4 _Color;
float _Glossiness;
float3 _AbsorptionColor;
float4 _SubsurfaceScatteringShoreColor;
float4 _WrapSubsurfaceScatteringPack;
float4 _FoamParameters;
float _FoamShoreIntensity;
float2 _FoamTiling;
float _FoamNormalScale;
float3 _FoamDiffuseColor;
float4 _FoamSpecularColor;
float _LightSmoothnessMul;
float _Cull;
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _FoamMap;
SamplerState sampler__FoamMap;
Texture2D _FoamTex;
SamplerState sampler__FoamTex;
Texture2D _LocalDiffuseMap;
SamplerState sampler__LocalDiffuseMap;
Texture2D _FoamNormalMap;
SamplerState sampler__FoamNormalMap;
Texture2D _LightTexture0;
SamplerState sampler__LightTexture0;
Texture2D _RefractionTex2;
SamplerState sampler__RefractionTex2;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[64];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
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
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[1];
    cb2[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
    float4 cb3[7];
    cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb3[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb3[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb3[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    float4 cb4[21];
    cb4[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb4[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb4[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb4[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb4[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb4[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb4[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb4[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb4[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb4[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb4[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb4[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb4[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb4[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb4[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb4[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb4[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb4[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb4[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb4[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb4[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    r0.xyzw = float4((v.a0.y * cb3[1].x), (v.a0.y * cb3[1].y), (v.a0.y * cb3[1].z), (v.a0.y * cb3[1].w));
    r0.xyzw = float4((cb3[0].x * v.a0.x + r0.x), (cb3[0].y * v.a0.x + r0.y), (cb3[0].z * v.a0.x + r0.z), (cb3[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb3[2].x * v.a0.z + r0.x), (cb3[2].y * v.a0.z + r0.y), (cb3[2].z * v.a0.z + r0.z), (cb3[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb3[3].x * v.a0.w + r0.x), (cb3[3].y * v.a0.w + r0.y), (cb3[3].z * v.a0.w + r0.z), (cb3[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r1.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.x = sqrt(r1.x);
    r1.xyz = float3((r1.x * cb0[8].x + -1.0), (r1.x * cb0[8].y + -1.0), (r1.x * cb0[8].z + -1.0));
    r1.xyz = float3(saturate((r1.x * cb0[6].x)), saturate((r1.y * cb0[6].x)), saturate((r1.z * cb0[6].x)));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r2.xyzw = float4((r0.y * cb0[13].x), (r0.y * cb0[13].y), (r0.y * cb0[13].z), (r0.y * cb0[13].w));
    r2.xyzw = float4((cb0[12].x * r0.x + r2.x), (cb0[12].y * r0.x + r2.y), (cb0[12].z * r0.x + r2.z), (cb0[12].w * r0.x + r2.w));
    r2.xyzw = float4((cb0[14].x * r0.z + r2.x), (cb0[14].y * r0.z + r2.y), (cb0[14].z * r0.z + r2.z), (cb0[14].w * r0.z + r2.w));
    r2.xyzw = float4((cb0[15].x * r0.w + r2.x), (cb0[15].y * r0.w + r2.y), (cb0[15].z * r0.w + r2.z), (cb0[15].w * r0.w + r2.w));
    r3.xz = float2(0.5, 0.5);
    r3.y = cb1[5].x;
    r4.xyz = float3((r2.x * r3.z), (r2.y * r3.y), (r2.w * r3.z));
    r4.w = (r4.y * 0.5);
    o.f_TEXCOORD0.xy = float2((r4.z + r4.x), (r4.z + r4.w));
    r4.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r5.xyzw = float4((r4.z * cb0[8].x), (r4.w * cb0[8].x), (r4.z * cb0[8].y), (r4.w * cb0[8].y));
    r4.xyzw = float4((r4.x * cb0[8].z), (r4.y * cb0[8].z), (r4.z * cb0[8].w), (r4.w * cb0[8].w));
    r6.xyz = float3((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z));
    r6.xyz = float3((r6.x + -1.0), (r6.y + -1.0), (r6.z + -1.0));
    r7.xyz = float3(asfloat((((r1.x) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r7.x) != 0u) {
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r5.x, r5.y), r6.x);
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r1.x * r8.x), (r1.x * r8.y), (r1.x * r8.z));
    } else {
        r8.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r7.y) != 0u) {
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r5.z, r5.w), r6.y);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r5.x * r1.y + r8.x), (r5.y * r1.y + r8.y), (r5.z * r1.y + r8.z));
    }
    if (asuint(r7.z) != 0u) {
        _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r4.x, r4.y), r6.z);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r5.x * r1.z + r8.x), (r5.y * r1.z + r8.y), (r5.z * r1.z + r8.z));
    }
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r4.z, r4.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r8.x), (r1.y + r8.y), (r1.z + r8.z));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r1.x = ((v.a1.x * cb3[4].x) + (v.a1.y * cb3[4].y) + (v.a1.z * cb3[4].z));
    r1.y = ((v.a1.x * cb3[5].x) + (v.a1.y * cb3[5].y) + (v.a1.z * cb3[5].z));
    r1.z = ((v.a1.x * cb3[6].x) + (v.a1.y * cb3[6].y) + (v.a1.z * cb3[6].z));
    r1.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.w = rsqrt(r1.w);
    o.f_TEXCOORD6.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r1.xyzw = float4((r0.y * cb4[18].x), (r0.y * cb4[18].y), (r0.y * cb4[18].z), (r0.y * cb4[18].w));
    r1.xyzw = float4((cb4[17].x * r0.x + r1.x), (cb4[17].y * r0.x + r1.y), (cb4[17].z * r0.x + r1.z), (cb4[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb4[19].x * r0.z + r1.x), (cb4[19].y * r0.z + r1.y), (cb4[19].z * r0.z + r1.z), (cb4[19].w * r0.z + r1.w));
    r1.xyzw = float4((cb4[20].x * r0.w + r1.x), (cb4[20].y * r0.w + r1.y), (cb4[20].z * r0.w + r1.z), (cb4[20].w * r0.w + r1.w));
    r3.xyz = float3((r3.x * r1.x), (r3.y * r1.y), (r3.z * r1.w));
    r3.w = (r3.y * 0.5);
    o.f_TEXCOORD7.xy = float2((r3.z + r3.x), (r3.z + r3.w));
    o.f_TEXCOORD1.xyz = float3((r0.x + -(cb1[4].x)), (r0.y + -(cb1[4].y)), (r0.z + -(cb1[4].z)));
    r3.xyz = float3((r0.y * cb0[61].x), (r0.y * cb0[61].y), (r0.y * cb0[61].z));
    r3.xyz = float3((cb0[60].x * r0.x + r3.x), (cb0[60].y * r0.x + r3.y), (cb0[60].z * r0.x + r3.z));
    r3.xyz = float3((cb0[62].x * r0.z + r3.x), (cb0[62].y * r0.z + r3.y), (cb0[62].z * r0.z + r3.z));
    o.f_TEXCOORD3.xyz = float3((cb0[63].x * r0.w + r3.x), (cb0[63].y * r0.w + r3.y), (cb0[63].z * r0.w + r3.z));
    o.f_TEXCOORD2.xyz = float3((-(r0.x) * cb2[0].w + cb2[0].x), (-(r0.y) * cb2[0].w + cb2[0].y), (-(r0.z) * cb2[0].w + cb2[0].z));
    o.f_SV_Position.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    o.f_TEXCOORD0.zw = float2(r2.z, r2.w);
    o.f_TEXCOORD1.w = 0.0;
    o.f_TEXCOORD2.w = 0.0;
    o.f_TEXCOORD5.x = 0.0;
    o.f_TEXCOORD5.yzw = float3(r0.x, r0.y, r0.z);
    o.f_TEXCOORD6.w = 0.0;
    o.f_TEXCOORD7.zw = float2(r1.z, r1.w);
    o.f_TEXCOORD8.xy = float2(0.0, 0.0);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    float4 cb0[59];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[3] = float4(_SpecColor.x, _SpecColor.y, _SpecColor.z, _SpecColor.w);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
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
    cb0[53] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
    cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[58] = float4(0.0, _Glossiness, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[13];
    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[1] = float4(_AbsorptionColor.x, _AbsorptionColor.y, _AbsorptionColor.z, 0.0);
    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[4] = float4(_SubsurfaceScatteringShoreColor.x, _SubsurfaceScatteringShoreColor.y, _SubsurfaceScatteringShoreColor.z, _SubsurfaceScatteringShoreColor.w);
    cb2[5] = float4(_WrapSubsurfaceScatteringPack.x, _WrapSubsurfaceScatteringPack.y, _WrapSubsurfaceScatteringPack.z, _WrapSubsurfaceScatteringPack.w);
    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[7] = float4(_FoamParameters.x, _FoamParameters.y, _FoamParameters.z, _FoamParameters.w);
    cb2[8] = float4(_FoamShoreIntensity, _FoamTiling.x, _FoamTiling.y, 0.0);
    cb2[9] = float4(0.0, 0.0, 0.0, _FoamNormalScale);
    cb2[10] = float4(_FoamDiffuseColor.x, _FoamDiffuseColor.y, _FoamDiffuseColor.z, 0.0);
    cb2[11] = float4(_FoamSpecularColor.x, _FoamSpecularColor.y, _FoamSpecularColor.z, _FoamSpecularColor.w);
    cb2[12] = float4(0.0, _LightSmoothnessMul, 0.0, _Cull);
    r0.xyzw = float4((i.f_TEXCOORD5.y + cb0[11].x), (i.f_TEXCOORD5.w + cb0[11].z), (i.f_TEXCOORD5.y + cb0[11].x), (i.f_TEXCOORD5.w + cb0[11].z));
    r0.xyzw = float4((r0.x * cb0[8].x), (r0.y * cb0[8].x), (r0.z * cb0[8].y), (r0.w * cb0[8].y));
    r1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r2.xyz = float3(0.0, 0.0, 0.0);
    while (true) {
        r2.w = asfloat((((asint(r2.z)) >= (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r2.w) != 0u) break;
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r1.x, r1.y), 0.0);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r1.z, r1.w), 0.0);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r3.xy = float2((r3.x + r4.x), (r3.z + r4.z));
        r2.xy = float2((-(r2.x) + r3.x), (-(r2.y) + r3.y));
        r1.xyzw = float4((-(r2.x) * cb0[8].x + r1.x), (-(r2.y) * cb0[8].x + r1.y), (-(r2.x) * cb0[8].y + r1.z), (-(r2.y) * cb0[8].y + r1.w));
        r2.z = asfloat((asuint(r2.z) + asuint(1.401298464324817e-45)));
    }
    _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r1.x, r1.y), 0.0);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r1.z, r1.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = r0.y;
    r0.x = ((r1.x * 1.0) + (r1.y * 1.0));
    r0.x = (r0.x + cb0[11].y);
    r0.x = (r0.x + 0.03999999910593033);
    r0.x = asfloat((((r0.x) >= (i.f_TEXCOORD5.z)) ? 0xFFFFFFFFu : 0u));
    o0.w = asfloat((asuint(r0.x) & asuint(1.0)));
    if (asuint(r0.x) == 0u) discard;
    r0.xyz = float3((i.f_TEXCOORD7.z / i.f_TEXCOORD7.w), (i.f_TEXCOORD7.x / i.f_TEXCOORD7.w), (i.f_TEXCOORD7.y / i.f_TEXCOORD7.w));
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    _smp = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(r0.y, r0.z));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb1[7].z * r1.x + cb1[7].w);
    r0.y = (1.0 / r0.y);
    r0.z = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r0.z = rsqrt(r0.z);
    r1.xyz = float3((r0.z * i.f_TEXCOORD1.x), (r0.z * i.f_TEXCOORD1.y), (r0.z * i.f_TEXCOORD1.z));
    r0.z = ((i.f_TEXCOORD6.x * i.f_TEXCOORD6.x) + (i.f_TEXCOORD6.y * i.f_TEXCOORD6.y) + (i.f_TEXCOORD6.z * i.f_TEXCOORD6.z));
    r0.z = rsqrt(r0.z);
    r2.xyz = float3((r0.z * i.f_TEXCOORD6.x), (r0.z * i.f_TEXCOORD6.y), (r0.z * i.f_TEXCOORD6.z));
    r0.z = asfloat((((cb2[12].w) == (1.0)) ? 0xFFFFFFFFu : 0u));
    r2.xyz = float3(((asuint(r0.z) != 0u) ? -(r2.x) : r2.x), ((asuint(r0.z) != 0u) ? -(r2.y) : r2.y), ((asuint(r0.z) != 0u) ? -(r2.z) : r2.z));
    r3.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _FoamMap.Sample(sampler__FoamMap, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((i.f_TEXCOORD8.x * cb2[8].y), (i.f_TEXCOORD8.y * cb2[8].z));
    r1.w = (cb2[7].z + 1.0);
    r0.x = (-(r0.x) + r0.y);
    r0.y = max(r0.x, 0.0);
    r0.y = (r0.y + 1.0);
    r0.y = (r0.y * r0.y);
    r0.y = (r0.y * r0.y);
    r0.y = (r1.w / r0.y);
    r0.y = (r0.y * cb2[8].x);
    _smp = _FoamTex.Sample(sampler__FoamTex, float2(r0.z, r0.w));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r6.xyz = float3((r4.x + 0.0), (r4.x + -0.25), (r4.x + -0.800000011920929));
    r6.xyz = float3(saturate((r6.x * 3.3333332538604736)), saturate((r6.y * 1.8181817531585693)), saturate((r6.z * 5.0)));
    r1.w = saturate(((r5.x * r6.x) + (r5.y * r6.y) + (r5.z * r6.z)));
    r0.y = (r0.y * r5.x);
    r0.y = (r4.x * r1.w + r0.y);
    r0.y = saturate((r4.y + r0.y));
    r4.xyz = float3((-(cb0[53].x) + cb2[10].x), (-(cb0[53].y) + cb2[10].y), (-(cb0[53].z) + cb2[10].z));
    r4.xyz = float3((r0.y * r4.x + cb0[53].x), (r0.y * r4.y + cb0[53].y), (r0.y * r4.z + cb0[53].z));
    r5.xyz = float3((-(cb0[3].x) + cb2[11].x), (-(cb0[3].y) + cb2[11].y), (-(cb0[3].z) + cb2[11].z));
    r5.xyz = float3((r0.y * r5.x + cb0[3].x), (r0.y * r5.y + cb0[3].y), (r0.y * r5.z + cb0[3].z));
    r1.w = (-(cb0[58].y) + cb2[11].w);
    r1.w = (r0.y * r1.w + cb0[58].y);
    r2.w = asfloat((((r3.y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r3.w = (-(r3.y) + 1.0);
    r3.z = ((asuint(r2.w) != 0u) ? r3.w : r3.y);
    _smp = _LocalDiffuseMap.Sample(sampler__LocalDiffuseMap, float2(r3.x, r3.z));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.xyz = float3((r3.x + r4.x), (r3.y + r4.y), (r3.z + r4.z));
    _smp = _FoamNormalMap.Sample(sampler__FoamNormalMap, float2(r0.z, r0.w));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (r0.y * cb2[9].w);
    r0.zw = float2((r4.w * 2.0 + -1.0), (r4.y * 2.0 + -1.0));
    r4.xz = float2((r0.y * r0.z), (r0.y * r0.w));
    r4.y = 0.0;
    r0.yzw = float3((r2.x + r4.x), (r2.y + r4.y), (r2.z + r4.z));
    r2.x = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r2.x = rsqrt(r2.x);
    r0.yzw = float3((r0.y * r2.x), (r0.z * r2.x), (r0.w * r2.x));
    r2.x = max(r5.y, r5.x);
    r2.x = max(r5.z, r2.x);
    r2.x = (-(r2.x) + 1.0);
    r2.y = ((i.f_TEXCOORD3.x * i.f_TEXCOORD3.x) + (i.f_TEXCOORD3.y * i.f_TEXCOORD3.y) + (i.f_TEXCOORD3.z * i.f_TEXCOORD3.z));
    _smp = _LightTexture0.Sample(sampler__LightTexture0, float2(r2.y, r2.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.y = ((i.f_TEXCOORD2.x * i.f_TEXCOORD2.x) + (i.f_TEXCOORD2.y * i.f_TEXCOORD2.y) + (i.f_TEXCOORD2.z * i.f_TEXCOORD2.z));
    r2.y = rsqrt(r2.y);
    r4.yzw = float3((r2.y * i.f_TEXCOORD2.x), (r2.y * i.f_TEXCOORD2.y), (r2.y * i.f_TEXCOORD2.z));
    r2.z = ((r0.y * r4.y) + (r0.z * r4.z) + (r0.w * r4.w));
    r2.w = max(r2.z, 0.0);
    r6.xyz = float3((r4.x * cb0[2].x), (r4.x * cb0[2].y), (r4.x * cb0[2].z));
    r3.w = ((r4.y * r1.x) + (r4.z * r1.y) + (r4.w * r1.z));
    r4.x = asfloat((((r3.w) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r5.w = (r3.w * -0.25);
    r3.w = ((asuint(r4.x) != 0u) ? r5.w : r3.w);
    r4.x = (r3.w * r3.w);
    r3.w = (r3.w * r4.x);
    r3.w = (r3.w * 0.8600000143051147 + 0.14000000059604645);
    r2.z = (abs(r2.z) * 0.5249999761581421 + 1.225000023841858);
    r2.z = (r2.z * r3.w);
    r7.xyz = float3((cb2[1].x * -2.885390043258667), (cb2[1].y * -2.885390043258667), (cb2[1].z * -2.885390043258667));
    r7.xyz = float3(exp2(r7.x), exp2(r7.y), exp2(r7.z));
    r7.xyz = float3((r2.z * r7.x), (r2.z * r7.y), (r2.z * r7.z));
    r7.xyz = float3((r6.x * r7.x), (r6.y * r7.y), (r6.z * r7.z));
    r7.xyz = float3((r3.x * r7.x), (r3.y * r7.y), (r3.z * r7.z));
    r7.xyz = float3((r7.x * cb2[4].w), (r7.y * cb2[4].w), (r7.z * cb2[4].w));
    r2.z = (-(r1.w) * cb2[12].y + 1.0);
    r8.xyz = float3((i.f_TEXCOORD2.x * r2.y + -(r1.x)), (i.f_TEXCOORD2.y * r2.y + -(r1.y)), (i.f_TEXCOORD2.z * r2.y + -(r1.z)));
    r2.y = ((r8.x * r8.x) + (r8.y * r8.y) + (r8.z * r8.z));
    r2.y = rsqrt(r2.y);
    r8.xyz = float3((r2.y * r8.x), (r2.y * r8.y), (r2.y * r8.z));
    r2.y = ((r0.y * r8.x) + (r0.z * r8.y) + (r0.w * r8.z));
    r2.y = max(r2.y, 0.0);
    r0.y = ((r0.y * -(r1.x)) + (r0.z * -(r1.y)) + (r0.w * -(r1.z)));
    r0.z = ((r4.y * r8.x) + (r4.z * r8.y) + (r4.w * r8.z));
    r0.yz = float2(max(r0.y, 0.0), max(r0.z, 0.0));
    r0.w = (r2.w + cb2[5].z);
    r0.w = (r0.w * cb2[5].w);
    r1.x = (r2.z * 0.7978845834732056);
    r1.y = (-(r2.z) * 0.7978845834732056 + 1.0);
    r1.z = (r0.w * r1.y + r1.x);
    r1.x = (r0.y * r1.y + r1.x);
    r1.x = (r1.z * r1.x + 9.999999747378752e-06);
    r1.x = (1.0 / r1.x);
    r1.y = (r2.z * r2.z);
    r1.y = (r1.y * r1.y);
    r1.y = max(r1.y, 9.999999747378752e-05);
    r1.y = (2.0 / r1.y);
    r1.y = (r1.y + -2.0);
    r1.y = max(r1.y, 9.999999747378752e-05);
    r1.z = (r1.y + 2.0);
    r1.xz = float2((r1.x * 0.25), (r1.z * 0.15915493667125702));
    r2.y = log2(r2.y);
    r1.y = (r1.y * r2.y);
    r1.y = exp2(r1.y);
    r1.y = (r1.z * r1.y);
    r0.yz = float2((-(r0.y) + 1.0), (-(r0.z) + 1.0));
    r1.z = (r0.y * r0.y);
    r1.xz = float2((r1.y * r1.x), (r1.z * r1.z));
    r1.x = (r1.x * 12.566370964050293);
    r0.yw = float2((r0.y * r1.z), (r0.w * r1.x));
    r0.w = max(r0.w, 0.0);
    r1.x = (r1.w * cb2[12].y + -(r2.x));
    r1.x = saturate((r1.x + 1.0));
    r1.yzw = float3((r0.x * -(cb2[1].x)), (r0.x * -(cb2[1].y)), (r0.x * -(cb2[1].z)));
    r1.yzw = float3((r1.y * 1.4426950216293335), (r1.z * 1.4426950216293335), (r1.w * 1.4426950216293335));
    r1.yzw = float3(exp2(r1.y), exp2(r1.z), exp2(r1.w));
    r1.yzw = float3(min(r1.y, 1.0), min(r1.z, 1.0), min(r1.w, 1.0));
    r0.x = asfloat((((cb1[5].x) >= (0.0)) ? 0xFFFFFFFFu : 0u));
    r2.x = (-(i.f_TEXCOORD7.y) + i.f_TEXCOORD7.w);
    r2.y = ((asuint(r0.x) != 0u) ? r2.x : i.f_TEXCOORD7.y);
    r2.x = i.f_TEXCOORD7.x;
    r2.xy = float2((r2.x / i.f_TEXCOORD7.w), (r2.y / i.f_TEXCOORD7.w));
    _smp = _RefractionTex2.Sample(sampler__RefractionTex2, float2(r2.x, r2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyz = float3((r1.y * r2.x), (r1.z * r2.y), (r1.w * r2.z));
    r4.xyz = float3((-(r5.x) + r1.x), (-(r5.y) + r1.x), (-(r5.z) + r1.x));
    r4.xyz = float3((r0.y * r4.x + r5.x), (r0.y * r4.y + r5.y), (r0.y * r4.z + r5.z));
    r3.xyz = float3((r3.x * r7.x), (r3.y * r7.y), (r3.z * r7.z));
    r1.xyz = float3((-(r1.y) + 1.0), (-(r1.z) + 1.0), (-(r1.w) + 1.0));
    r1.xyz = float3((r3.x * r1.x + r2.x), (r3.y * r1.y + r2.y), (r3.z * r1.z + r2.z));
    r2.xyz = float3((-(r4.x) + 1.0), (-(r4.y) + 1.0), (-(r4.z) + 1.0));
    r0.xyw = float3((r6.x * r0.w), (r6.y * r0.w), (r6.z * r0.w));
    r3.xyz = float3((-(r5.x) + 1.0), (-(r5.y) + 1.0), (-(r5.z) + 1.0));
    r1.w = (r0.z * r0.z);
    r1.w = (r1.w * r1.w);
    r0.z = (r0.z * r1.w);
    r3.xyz = float3((r3.x * r0.z + r5.x), (r3.y * r0.z + r5.y), (r3.z * r0.z + r5.z));
    r0.xyz = float3((r0.x * r3.x), (r0.y * r3.y), (r0.w * r3.z));
    o0.xyz = float3((r1.x * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.z * r2.z + r0.z));
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
};
float _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[12];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    float4 cb1[5];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    float4 cb2[1];
    cb2[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
    float4 cb3[6];
    cb3[0] = float4(unity_ShadowSplitSpheres[0].x, unity_ShadowSplitSpheres[0].y, unity_ShadowSplitSpheres[0].z, unity_ShadowSplitSpheres[0].w);
    cb3[1] = float4(unity_ShadowSplitSpheres[1].x, unity_ShadowSplitSpheres[1].y, unity_ShadowSplitSpheres[1].z, unity_ShadowSplitSpheres[1].w);
    cb3[2] = float4(unity_ShadowSplitSpheres[2].x, unity_ShadowSplitSpheres[2].y, unity_ShadowSplitSpheres[2].z, unity_ShadowSplitSpheres[2].w);
    cb3[3] = float4(unity_ShadowSplitSpheres[3].x, unity_ShadowSplitSpheres[3].y, unity_ShadowSplitSpheres[3].z, unity_ShadowSplitSpheres[3].w);
    cb3[4] = float4(unity_ShadowSplitSqRadii.x, unity_ShadowSplitSqRadii.y, unity_ShadowSplitSqRadii.z, unity_ShadowSplitSqRadii.w);
    cb3[5] = float4(unity_LightShadowBias.x, unity_LightShadowBias.y, unity_LightShadowBias.z, unity_LightShadowBias.w);
    float4 cb4[7];
    cb4[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb4[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb4[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb4[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb4[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb4[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb4[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    float4 cb5[21];
    cb5[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb5[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb5[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb5[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb5[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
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
    r0.xyz = float3((v.a0.y * cb4[1].x), (v.a0.y * cb4[1].y), (v.a0.y * cb4[1].z));
    r0.xyz = float3((cb4[0].x * v.a0.x + r0.x), (cb4[0].y * v.a0.x + r0.y), (cb4[0].z * v.a0.x + r0.z));
    r0.xyz = float3((cb4[2].x * v.a0.z + r0.x), (cb4[2].y * v.a0.z + r0.y), (cb4[2].z * v.a0.z + r0.z));
    r0.xyz = float3((cb4[3].x * v.a0.w + r0.x), (cb4[3].y * v.a0.w + r0.y), (cb4[3].z * v.a0.w + r0.z));
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.w = sqrt(r0.w);
    r1.xyz = float3((r0.w * cb0[8].x + -1.0), (r0.w * cb0[8].y + -1.0), (r0.w * cb0[8].z + -1.0));
    r1.xyz = float3(saturate((r1.x * cb0[6].x)), saturate((r1.y * cb0[6].x)), saturate((r1.z * cb0[6].x)));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r2.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r3.xyzw = float4((r2.z * cb0[8].x), (r2.w * cb0[8].x), (r2.z * cb0[8].y), (r2.w * cb0[8].y));
    r2.xyzw = float4((r2.x * cb0[8].z), (r2.y * cb0[8].z), (r2.z * cb0[8].w), (r2.w * cb0[8].w));
    r4.xyz = float3((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z));
    r4.xyz = float3((r4.x + -1.0), (r4.y + -1.0), (r4.z + -1.0));
    r5.xyz = float3(asfloat((((r1.x) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r5.x) != 0u) {
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r3.x, r3.y), r4.x);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r1.x * r6.x), (r1.x * r6.y), (r1.x * r6.z));
    } else {
        r6.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r5.y) != 0u) {
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r3.z, r3.w), r4.y);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.y + r6.x), (r3.y * r1.y + r6.y), (r3.z * r1.y + r6.z));
    }
    if (asuint(r5.z) != 0u) {
        _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r2.x, r2.y), r4.z);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.z + r6.x), (r3.y * r1.z + r6.y), (r3.z * r1.z + r6.z));
    }
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r2.z, r2.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r6.x), (r1.y + r6.y), (r1.z + r6.z));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r0.w = asfloat((((cb3[5].z) != (0.0)) ? 0xFFFFFFFFu : 0u));
    r1.x = cb4[4].y;
    r1.y = cb4[5].y;
    r1.z = cb4[6].y;
    r1.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.w = rsqrt(r1.w);
    r1.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r2.xyz = float3((-(r0.x) * cb2[0].w + cb2[0].x), (-(r0.y) * cb2[0].w + cb2[0].y), (-(r0.z) * cb2[0].w + cb2[0].z));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.w = rsqrt(r1.w);
    r2.xyz = float3((r1.w * r2.x), (r1.w * r2.y), (r1.w * r2.z));
    r1.w = ((r1.x * r2.x) + (r1.y * r2.y) + (r1.z * r2.z));
    r1.w = (-(r1.w) * r1.w + 1.0);
    r1.w = sqrt(r1.w);
    r1.w = (r1.w * cb3[5].z);
    r1.xyz = float3((-(r1.x) * r1.w + r0.x), (-(r1.y) * r1.w + r0.y), (-(r1.z) * r1.w + r0.z));
    r2.xyzw = float4((r1.y * cb5[18].x), (r1.y * cb5[18].y), (r1.y * cb5[18].z), (r1.y * cb5[18].w));
    r2.xyzw = float4((cb5[17].x * r1.x + r2.x), (cb5[17].y * r1.x + r2.y), (cb5[17].z * r1.x + r2.z), (cb5[17].w * r1.x + r2.w));
    r1.xyzw = float4((cb5[19].x * r1.z + r2.x), (cb5[19].y * r1.z + r2.y), (cb5[19].z * r1.z + r2.z), (cb5[19].w * r1.z + r2.w));
    r1.xyzw = float4((r1.x + cb5[20].x), (r1.y + cb5[20].y), (r1.z + cb5[20].z), (r1.w + cb5[20].w));
    r2.xyzw = float4((r0.y * cb5[18].x), (r0.y * cb5[18].y), (r0.y * cb5[18].z), (r0.y * cb5[18].w));
    r2.xyzw = float4((cb5[17].x * r0.x + r2.x), (cb5[17].y * r0.x + r2.y), (cb5[17].z * r0.x + r2.z), (cb5[17].w * r0.x + r2.w));
    r2.xyzw = float4((cb5[19].x * r0.z + r2.x), (cb5[19].y * r0.z + r2.y), (cb5[19].z * r0.z + r2.z), (cb5[19].w * r0.z + r2.w));
    r2.xyzw = float4((r2.x + cb5[20].x), (r2.y + cb5[20].y), (r2.z + cb5[20].z), (r2.w + cb5[20].w));
    r0.xyzw = float4(((asuint(r0.w) != 0u) ? r1.x : r2.x), ((asuint(r0.w) != 0u) ? r1.y : r2.y), ((asuint(r0.w) != 0u) ? r1.z : r2.z), ((asuint(r0.w) != 0u) ? r1.w : r2.w));
    r1.x = (cb3[5].x / r0.w);
    r1.x = min(r1.x, 0.0);
    r1.x = max(r1.x, -1.0);
    r0.z = (r0.z + r1.x);
    r1.x = min(r0.w, r0.z);
    r1.x = (-(r0.z) + r1.x);
    o.f_SV_Position.z = (cb3[5].y * r1.x + r0.z);
    o.f_SV_Position.xyw = float3(r0.x, r0.y, r0.w);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_TEXCOORD5 : TEXCOORD5;
    float4 f_TEXCOORD6 : TEXCOORD6;
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
    float4 s2 : SV_Target2;
    float4 s3 : SV_Target3;
};
float _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
float4 _SpecColor;
float4 _LocalMapsCoords;
float4 _Color;
float _Glossiness;
float4 _FoamParameters;
float _FoamShoreIntensity;
float2 _FoamTiling;
float _FoamNormalScale;
float3 _FoamDiffuseColor;
float4 _FoamSpecularColor;
float _LightSmoothnessMul;
float _Cull;
float3 _WaterId;
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _FoamMap;
SamplerState sampler__FoamMap;
Texture2D _FoamTex;
SamplerState sampler__FoamTex;
Texture2D _LocalDiffuseMap;
SamplerState sampler__LocalDiffuseMap;
Texture2D _FoamNormalMap;
SamplerState sampler__FoamNormalMap;
Texture2D _SubsurfaceScattering;
SamplerState sampler__SubsurfaceScattering;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[16];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
    cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
    cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
    cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[7];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    float4 cb3[21];
    cb3[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb3[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb3[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb3[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb3[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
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
    r0.xyzw = float4((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z), (v.a0.y * cb2[1].w));
    r0.xyzw = float4((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z), (cb2[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z), (cb2[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r1.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.x = sqrt(r1.x);
    r1.xyz = float3((r1.x * cb0[8].x + -1.0), (r1.x * cb0[8].y + -1.0), (r1.x * cb0[8].z + -1.0));
    r1.xyz = float3(saturate((r1.x * cb0[6].x)), saturate((r1.y * cb0[6].x)), saturate((r1.z * cb0[6].x)));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r2.xyzw = float4((r0.y * cb0[13].x), (r0.y * cb0[13].y), (r0.y * cb0[13].z), (r0.y * cb0[13].w));
    r2.xyzw = float4((cb0[12].x * r0.x + r2.x), (cb0[12].y * r0.x + r2.y), (cb0[12].z * r0.x + r2.z), (cb0[12].w * r0.x + r2.w));
    r2.xyzw = float4((cb0[14].x * r0.z + r2.x), (cb0[14].y * r0.z + r2.y), (cb0[14].z * r0.z + r2.z), (cb0[14].w * r0.z + r2.w));
    r2.xyzw = float4((cb0[15].x * r0.w + r2.x), (cb0[15].y * r0.w + r2.y), (cb0[15].z * r0.w + r2.z), (cb0[15].w * r0.w + r2.w));
    r3.xz = float2(0.5, 0.5);
    r3.y = cb1[5].x;
    r4.xyz = float3((r2.x * r3.z), (r2.y * r3.y), (r2.w * r3.z));
    r4.w = (r4.y * 0.5);
    o.f_TEXCOORD0.xy = float2((r4.z + r4.x), (r4.z + r4.w));
    r4.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r5.xyzw = float4((r4.z * cb0[8].x), (r4.w * cb0[8].x), (r4.z * cb0[8].y), (r4.w * cb0[8].y));
    r4.xyzw = float4((r4.x * cb0[8].z), (r4.y * cb0[8].z), (r4.z * cb0[8].w), (r4.w * cb0[8].w));
    r6.xyz = float3((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z));
    r6.xyz = float3((r6.x + -1.0), (r6.y + -1.0), (r6.z + -1.0));
    r7.xyz = float3(asfloat((((r1.x) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r7.x) != 0u) {
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r5.x, r5.y), r6.x);
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r1.x * r8.x), (r1.x * r8.y), (r1.x * r8.z));
    } else {
        r8.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r7.y) != 0u) {
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r5.z, r5.w), r6.y);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r5.x * r1.y + r8.x), (r5.y * r1.y + r8.y), (r5.z * r1.y + r8.z));
    }
    if (asuint(r7.z) != 0u) {
        _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r4.x, r4.y), r6.z);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r5.x * r1.z + r8.x), (r5.y * r1.z + r8.y), (r5.z * r1.z + r8.z));
    }
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r4.z, r4.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r8.x), (r1.y + r8.y), (r1.z + r8.z));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r1.xyzw = float4((r0.y * cb3[18].x), (r0.y * cb3[18].y), (r0.y * cb3[18].z), (r0.y * cb3[18].w));
    r1.xyzw = float4((cb3[17].x * r0.x + r1.x), (cb3[17].y * r0.x + r1.y), (cb3[17].z * r0.x + r1.z), (cb3[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb3[19].x * r0.z + r1.x), (cb3[19].y * r0.z + r1.y), (cb3[19].z * r0.z + r1.z), (cb3[19].w * r0.z + r1.w));
    r1.xyzw = float4((cb3[20].x * r0.w + r1.x), (cb3[20].y * r0.w + r1.y), (cb3[20].z * r0.w + r1.z), (cb3[20].w * r0.w + r1.w));
    r3.xyz = float3((r3.x * r1.x), (r3.y * r1.y), (r3.z * r1.w));
    r3.w = (r3.y * 0.5);
    o.f_TEXCOORD4.xy = float2((r3.z + r3.x), (r3.z + r3.w));
    r3.x = ((v.a1.x * cb2[4].x) + (v.a1.y * cb2[4].y) + (v.a1.z * cb2[4].z));
    r3.y = ((v.a1.x * cb2[5].x) + (v.a1.y * cb2[5].y) + (v.a1.z * cb2[5].z));
    r3.z = ((v.a1.x * cb2[6].x) + (v.a1.y * cb2[6].y) + (v.a1.z * cb2[6].z));
    r0.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r0.w = rsqrt(r0.w);
    o.f_TEXCOORD3.xyz = float3((r0.w * r3.x), (r0.w * r3.y), (r0.w * r3.z));
    o.f_TEXCOORD1.xyz = float3((r0.x + -(cb1[4].x)), (r0.y + -(cb1[4].y)), (r0.z + -(cb1[4].z)));
    o.f_SV_Position.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    o.f_TEXCOORD0.zw = float2(r2.z, r2.w);
    o.f_TEXCOORD3.w = 0.0;
    o.f_TEXCOORD4.zw = float2(r1.z, r1.w);
    o.f_TEXCOORD5.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    o.f_TEXCOORD6.xyz = float3(r0.x, r0.y, r0.z);
    o.f_TEXCOORD2.xy = float2(0.0, 0.0);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 cb0[59];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_SpecColor.x, _SpecColor.y, _SpecColor.z, _SpecColor.w);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_LocalMapsCoords.x, _LocalMapsCoords.y, _LocalMapsCoords.z, _LocalMapsCoords.w);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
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
    cb0[53] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
    cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[58] = float4(0.0, _Glossiness, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[14];
    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[7] = float4(_FoamParameters.x, _FoamParameters.y, _FoamParameters.z, _FoamParameters.w);
    cb2[8] = float4(_FoamShoreIntensity, _FoamTiling.x, _FoamTiling.y, 0.0);
    cb2[9] = float4(0.0, 0.0, 0.0, _FoamNormalScale);
    cb2[10] = float4(_FoamDiffuseColor.x, _FoamDiffuseColor.y, _FoamDiffuseColor.z, 0.0);
    cb2[11] = float4(_FoamSpecularColor.x, _FoamSpecularColor.y, _FoamSpecularColor.z, _FoamSpecularColor.w);
    cb2[12] = float4(0.0, _LightSmoothnessMul, 0.0, _Cull);
    cb2[13] = float4(0.0, _WaterId.x, _WaterId.y, _WaterId.z);
    r0.xyzw = float4((i.f_TEXCOORD6.x + cb0[11].x), (i.f_TEXCOORD6.z + cb0[11].z), (i.f_TEXCOORD6.x + cb0[11].x), (i.f_TEXCOORD6.z + cb0[11].z));
    r0.xyzw = float4((r0.x * cb0[8].x), (r0.y * cb0[8].x), (r0.z * cb0[8].y), (r0.w * cb0[8].y));
    r1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r2.xyz = float3(0.0, 0.0, 0.0);
    while (true) {
        r2.w = asfloat((((asint(r2.z)) >= (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r2.w) != 0u) break;
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r1.x, r1.y), 0.0);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r1.z, r1.w), 0.0);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r3.xy = float2((r3.x + r4.x), (r3.z + r4.z));
        r2.xy = float2((-(r2.x) + r3.x), (-(r2.y) + r3.y));
        r1.xyzw = float4((-(r2.x) * cb0[8].x + r1.x), (-(r2.y) * cb0[8].x + r1.y), (-(r2.x) * cb0[8].y + r1.z), (-(r2.y) * cb0[8].y + r1.w));
        r2.z = asfloat((asuint(r2.z) + asuint(1.401298464324817e-45)));
    }
    _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r1.x, r1.y), 0.0);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r1.z, r1.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = r0.y;
    r0.x = ((r1.x * 1.0) + (r1.y * 1.0));
    r0.x = (r0.x + cb0[11].y);
    r0.x = (r0.x + 0.03999999910593033);
    r0.x = asfloat((((r0.x) >= (i.f_TEXCOORD6.y)) ? 0xFFFFFFFFu : 0u));
    r0.yzw = float3((i.f_TEXCOORD4.x / i.f_TEXCOORD4.w), (i.f_TEXCOORD4.y / i.f_TEXCOORD4.w), (i.f_TEXCOORD4.z / i.f_TEXCOORD4.w));
    _smp = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(r0.y, r0.z));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = asfloat((((r0.w) < (r1.x)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((((asint(r0.x)) == (asint(0.0))) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) | asuint(r0.y)));
    if (asuint(r0.x) != 0u) discard;
    r0.x = (cb1[7].z * r0.w + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r0.y = (cb1[7].z * r1.x + cb1[7].w);
    r0.y = (1.0 / r0.y);
    r0.z = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r0.z = rsqrt(r0.z);
    r1.xyz = float3((r0.z * i.f_TEXCOORD1.x), (r0.z * i.f_TEXCOORD1.y), (r0.z * i.f_TEXCOORD1.z));
    r0.z = ((i.f_TEXCOORD3.x * i.f_TEXCOORD3.x) + (i.f_TEXCOORD3.y * i.f_TEXCOORD3.y) + (i.f_TEXCOORD3.z * i.f_TEXCOORD3.z));
    r0.z = rsqrt(r0.z);
    r2.xyz = float3((r0.z * i.f_TEXCOORD3.x), (r0.z * i.f_TEXCOORD3.y), (r0.z * i.f_TEXCOORD3.z));
    r0.z = asfloat((((cb2[12].w) == (1.0)) ? 0xFFFFFFFFu : 0u));
    r2.xyz = float3(((asuint(r0.z) != 0u) ? -(r2.x) : r2.x), ((asuint(r0.z) != 0u) ? -(r2.y) : r2.y), ((asuint(r0.z) != 0u) ? -(r2.z) : r2.z));
    r3.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _FoamMap.Sample(sampler__FoamMap, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((i.f_TEXCOORD2.x * cb2[8].y), (i.f_TEXCOORD2.y * cb2[8].z));
    r1.w = (cb2[7].z + 1.0);
    r0.x = (-(r0.x) + r0.y);
    r0.x = max(r0.x, 0.0);
    r0.x = (r0.x + 1.0);
    r0.x = (r0.x * r0.x);
    r0.x = (r0.x * r0.x);
    r0.x = (r1.w / r0.x);
    r0.x = (r0.x * cb2[8].x);
    _smp = _FoamTex.Sample(sampler__FoamTex, float2(r0.z, r0.w));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r6.xyz = float3((r4.x + 0.0), (r4.x + -0.25), (r4.x + -0.800000011920929));
    r6.xyz = float3(saturate((r6.x * 3.3333332538604736)), saturate((r6.y * 1.8181817531585693)), saturate((r6.z * 5.0)));
    r0.y = saturate(((r5.x * r6.x) + (r5.y * r6.y) + (r5.z * r6.z)));
    r0.x = (r0.x * r5.x);
    r0.x = (r4.x * r0.y + r0.x);
    r0.x = saturate((r4.y + r0.x));
    r4.xyz = float3((-(cb0[53].x) + cb2[10].x), (-(cb0[53].y) + cb2[10].y), (-(cb0[53].z) + cb2[10].z));
    r4.xyz = float3((r0.x * r4.x + cb0[53].x), (r0.x * r4.y + cb0[53].y), (r0.x * r4.z + cb0[53].z));
    r5.xyz = float3((-(cb0[3].x) + cb2[11].x), (-(cb0[3].y) + cb2[11].y), (-(cb0[3].z) + cb2[11].z));
    r5.xyz = float3((r0.x * r5.x + cb0[3].x), (r0.x * r5.y + cb0[3].y), (r0.x * r5.z + cb0[3].z));
    r0.y = (-(cb0[58].y) + cb2[11].w);
    r5.w = (r0.x * r0.y + cb0[58].y);
    r0.y = asfloat((((r3.y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r1.w = (-(r3.y) + 1.0);
    r3.z = ((asuint(r0.y) != 0u) ? r1.w : r3.y);
    _smp = _LocalDiffuseMap.Sample(sampler__LocalDiffuseMap, float2(r3.x, r3.z));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.xyz = float3((r3.x + r4.x), (r3.y + r4.y), (r3.z + r4.z));
    r0.y = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r0.y = sqrt(r0.y);
    r0.y = min(r0.y, 1.0);
    r0.y = (-(r0.y) + 1.0);
    _smp = _FoamNormalMap.Sample(sampler__FoamNormalMap, float2(r0.z, r0.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (r0.x * cb2[9].w);
    r3.xy = float2((r3.w * 2.0 + -1.0), (r3.y * 2.0 + -1.0));
    r3.xz = float2((r0.z * r3.x), (r0.z * r3.y));
    r3.y = 0.0;
    r2.xyz = float3((r2.x + r3.x), (r2.y + r3.y), (r2.z + r3.z));
    r0.z = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.z = rsqrt(r0.z);
    r2.xyz = float3((r0.z * r2.x), (r0.z * r2.y), (r0.z * r2.z));
    r0.x = (-(r0.x) + 1.0);
    r0.x = (r0.x * r0.y);
    r0.y = max(r5.y, r5.x);
    r0.y = max(r5.z, r0.y);
    r0.y = (-(r0.y) + 1.0);
    r0.zw = float2((i.f_TEXCOORD6.x * cb0[5].z + cb0[5].x), (i.f_TEXCOORD6.z * cb0[5].z + cb0[5].y));
    _smp = _SubsurfaceScattering.Sample(sampler__SubsurfaceScattering, float2(r0.z, r0.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.xyz = float3((r3.w * r3.x), (r3.w * r3.y), (r3.w * r3.z));
    r0.z = ((r2.x * -(r1.x)) + (r2.y * -(r1.y)) + (r2.z * -(r1.z)));
    r0.z = max(r0.z, 0.0);
    r0.y = (r5.w * cb2[12].y + -(r0.y));
    r0.y = saturate((r0.y + 1.0));
    r0.z = (-(r0.z) + 1.0);
    r0.w = (r0.z * r0.z);
    r0.w = (r0.w * r0.w);
    r0.z = (r0.z * r0.w);
    r1.xyz = float3((-(r5.x) + r0.y), (-(r5.y) + r0.y), (-(r5.z) + r0.y));
    r0.yzw = float3((r0.z * r1.x + r5.x), (r0.z * r1.y + r5.y), (r0.z * r1.z + r5.z));
    r1.xyz = float3((r3.x * r4.x), (r3.y * r4.y), (r3.z * r4.z));
    r0.yzw = float3((-(r0.y) + 1.0), (-(r0.z) + 1.0), (-(r0.w) + 1.0));
    r0.yzw = float3((r0.y * r1.x), (r0.z * r1.y), (r0.w * r1.z));
    r0.yzw = float3((r0.y * r0.x), (r0.z * r0.x), (r0.w * r0.x));
    o.s3.xyz = float3(exp2(-(r0.y)), exp2(-(r0.z)), exp2(-(r0.w)));
    o.s2.xyz = float3((r2.x * 0.5 + 0.5), (r2.y * 0.5 + 0.5), (r2.z * 0.5 + 0.5));
    o.s0.yz = float2(r4.y, r4.z);
    o.s0.w = cb2[13].w;
    o.s0.x = r0.x;
    o.s1.xyzw = float4(r5.x, r5.y, r5.z, r5.w);
    o.s2.w = 1.0;
    o.s3.w = 1.0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
float _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[12];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    float4 cb1[5];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    float4 cb2[4];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb3[21];
    cb3[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb3[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb3[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb3[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb3[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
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
    r0.xyzw = float4((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z), (v.a0.y * cb2[1].w));
    r0.xyzw = float4((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z), (cb2[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z), (cb2[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r1.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.x = sqrt(r1.x);
    r1.xyz = float3((r1.x * cb0[8].x + -1.0), (r1.x * cb0[8].y + -1.0), (r1.x * cb0[8].z + -1.0));
    r1.xyz = float3(saturate((r1.x * cb0[6].x)), saturate((r1.y * cb0[6].x)), saturate((r1.z * cb0[6].x)));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r2.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r3.xyzw = float4((r2.z * cb0[8].x), (r2.w * cb0[8].x), (r2.z * cb0[8].y), (r2.w * cb0[8].y));
    r2.xyzw = float4((r2.x * cb0[8].z), (r2.y * cb0[8].z), (r2.z * cb0[8].w), (r2.w * cb0[8].w));
    r4.xyz = float3((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z));
    r4.xyz = float3((r4.x + -1.0), (r4.y + -1.0), (r4.z + -1.0));
    r5.xyz = float3(asfloat((((r1.x) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r5.x) != 0u) {
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r3.x, r3.y), r4.x);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r1.x * r6.x), (r1.x * r6.y), (r1.x * r6.z));
    } else {
        r6.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r5.y) != 0u) {
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r3.z, r3.w), r4.y);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.y + r6.x), (r3.y * r1.y + r6.y), (r3.z * r1.y + r6.z));
    }
    if (asuint(r5.z) != 0u) {
        _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r2.x, r2.y), r4.z);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.z + r6.x), (r3.y * r1.z + r6.y), (r3.z * r1.z + r6.z));
    }
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r2.z, r2.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r6.x), (r1.y + r6.y), (r1.z + r6.z));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r1.xyzw = float4((r0.y * cb3[18].x), (r0.y * cb3[18].y), (r0.y * cb3[18].z), (r0.y * cb3[18].w));
    r1.xyzw = float4((cb3[17].x * r0.x + r1.x), (cb3[17].y * r0.x + r1.y), (cb3[17].z * r0.x + r1.z), (cb3[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb3[19].x * r0.z + r1.x), (cb3[19].y * r0.z + r1.y), (cb3[19].z * r0.z + r1.z), (cb3[19].w * r0.z + r1.w));
    r0.xyzw = float4((cb3[20].x * r0.w + r1.x), (cb3[20].y * r0.w + r1.y), (cb3[20].z * r0.w + r1.z), (cb3[20].w * r0.w + r1.w));
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD0.xy = float2(r0.z, r0.w);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
