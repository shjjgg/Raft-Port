Shader "UltimateWater/Variations/Water _ALPHABLEND_ON _PLANAR_REFLECTIONS _WATER_REFRACTION _WATER_OVERLAYS _WAVES_FFT _PROJECTION_GRID"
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
		_WaterTileOffsets ("Tile Offsets", Vector) = (0,0,0,0)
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
		_FoamShoreIntensity ("", Float) = 1
		_SlopeVariance ("", 3D) = "black" {}
		_TesselationFactor ("Tesselation Factor", Float) = 14
		_MaxDisplacement ("", Float) = 10
		_SurfaceOffset ("", Vector) = (0,0,0,1)
		_WaterId ("", Vector) = (128,256,0,0)
		_WaterStencilId ("", Float) = 0
		_WaterStencilIdInv ("", Float) = 0
		_GerstnerOrigin ("", Vector) = (0,0,0,0)
		_GrAmp0 ("", Vector) = (0,0,0,0)
		_GrOff0 ("", Vector) = (0,0,0,0)
		_GrFrq0 ("", Vector) = (0,0,0,0)
		_GrAB0 ("", Vector) = (0,0,0,0)
		_GrCD0 ("", Vector) = (0,0,0,0)
		_GrAmp1 ("", Vector) = (0,0,0,0)
		_GrOff1 ("", Vector) = (0,0,0,0)
		_GrFrq1 ("", Vector) = (0,0,0,0)
		_GrAB1 ("", Vector) = (0,0,0,0)
		_GrCD1 ("", Vector) = (0,0,0,0)
		_GrAmp2 ("", Vector) = (0,0,0,0)
		_GrOff2 ("", Vector) = (0,0,0,0)
		_GrFrq2 ("", Vector) = (0,0,0,0)
		_GrAB2 ("", Vector) = (0,0,0,0)
		_GrCD2 ("", Vector) = (0,0,0,0)
		_GrAmp3 ("", Vector) = (0,0,0,0)
		_GrOff3 ("", Vector) = (0,0,0,0)
		_GrFrq3 ("", Vector) = (0,0,0,0)
		_GrAB3 ("", Vector) = (0,0,0,0)
		_GrCD3 ("", Vector) = (0,0,0,0)
		_GrAmp4 ("", Vector) = (0,0,0,0)
		_GrOff4 ("", Vector) = (0,0,0,0)
		_GrFrq4 ("", Vector) = (0,0,0,0)
		_GrAB4 ("", Vector) = (0,0,0,0)
		_GrCD4 ("", Vector) = (0,0,0,0)
		[HideInInspector] _Cull ("_Cull", Float) = 2
		[HideInInspector] _Mode ("__mode", Float) = 0
		[HideInInspector] _SrcBlend ("__src", Float) = 1
		[HideInInspector] _DstBlend ("__dst", Float) = 0
	}
    SubShader
    {
        Tags { "CustomType" = "Water" "PerformanceChecks" = "False" "QUEUE" = "Transparent-1" "RenderType" = "Opaque" }
        LOD 200
        GrabPass { "_RefractionTex" }
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull [_Cull]
			ZWrite On
			ZTest Less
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

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

float _DetailFadeFactor;
float4 _ProjectionParams;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
float4 _WaterTileSizeInv;
float3 _WorldSpaceCameraPos;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;

VS_OUT vert(float4 position : POSITION)
{


	VS_OUT o;

	float t0 = (float)0;
	float t1 = (float)0;
	float4 t2 = mul(unity_ObjectToWorld, position);
	float2 t3 = t2.xz + _SurfaceOffset.xz;
	float t4 = 1 - saturate(0.5 * abs(_WorldSpaceCameraPos.y - t2.y));
	float t5 = mul(_WaterProjectorVP, t2).w;
	float t6 = 0.5 * t5;
	float t7 = distance(_WorldSpaceCameraPos, t2.xyz);
	float3 t8 = 1 - saturate((t7 * _WaterTileSizeInv.xyz - 1) * _DetailFadeFactor);
	float3 t9 = t4 * t8;
	float4 t10 = float4(0.5 * mul(_WaterProjectorVP, t2).x + t6, 0.5 * mul(_WaterProjectorVP, t2).y * _ProjectionParams.x + t6, mul(_WaterProjectorVP, t2).z, t5);
	float t11 = (float)0;
	float4 t12 = t3.xyxy * _WaterTileSizeInv.zzww;
	float4 t13 = t3.xyxy * _WaterTileSizeInv.xxyy;
	float3 t14 = (float)0;
	float3 t15 = 1 / t8 - 1;
	if (t9.x >= 0.0500000007) {
		float3 t16 = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, t13.xy, t15.x).xyz;
		t14 = t9.x * t16;
	}
	if (t9.y >= 0.0500000007) {
		float3 t17 = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, t13.zw, t15.y).xyz;
		t14 += t9.y * t17;
	}
	if (t9.z >= 0.0500000007) {
		float3 t18 = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, t12.xy, t15.z).xyz;
		t14 += t9.z * t18;
	}
	float3 t19 = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, t12.zw, (float)0).xyz;
	float3 t20 = (t14 + t19 + t11) * _SurfaceOffset.w;
	float3 t21 = t2.xyz + t20;
	float4 t22 = mul(unity_MatrixVP, float4(t21, t2.w));
	float t23 = 0.5 * t22.w;
	o.sv_position = t22;
	o.texcoord = t10;
	o.texcoord1 = float4(t21 - _WorldSpaceCameraPos, t0);
	o.texcoord2 = t13.xy;
	o.texcoord3 = float4(0.5 * t22.x + t23, 0.5 * t22.y * _ProjectionParams.x + t23, t22.zw);
	o.texcoord4 = t1;
	o.texcoord5 = float4(t0, t0, t13.zw);
	o.texcoord6 = float4(t0, t21);

	return o;

}

float4 frag(PS_IN i) : SV_Target
{


	return (float)0;

}
            ENDCG
        }
    }
    SubShader
    {
        Tags { "CustomType" = "Water" "PerformanceChecks" = "False" "QUEUE" = "Transparent-1" "RenderType" = "Opaque" }
        LOD 200
        GrabPass { "_RefractionTex" }
    }
    Fallback Off
}
