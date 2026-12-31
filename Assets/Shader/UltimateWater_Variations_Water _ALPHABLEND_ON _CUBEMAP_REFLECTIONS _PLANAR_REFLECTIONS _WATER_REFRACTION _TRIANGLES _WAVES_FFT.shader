Shader "UltimateWater/Variations/Water _ALPHABLEND_ON _CUBEMAP_REFLECTIONS _PLANAR_REFLECTIONS _WATER_REFRACTION _TRIANGLES _WAVES_FFT"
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
	
        _RefractionTex ("RefractionTex", 2D) = "white" {}
        _SubsurfaceScattering ("SubsurfaceScattering", 2D) = "white" {}
        _SubtractiveMask ("SubtractiveMask", 2D) = "white" {}
        _WaterlessDepthTexture ("WaterlessDepthTexture", 2D) = "white" {}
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
Texture2D _GlobalNormalMap;
Texture2D _GlobalNormalMap1;
Texture2D _PlanarReflectionTex;
Texture2D _RefractionTex;
Texture2D _SubsurfaceScattering;
Texture2D _SubtractiveMask;
Texture2D _WaterlessDepthTexture;
SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__GlobalNormalMap;
SamplerState sampler__GlobalNormalMap1;
SamplerState sampler__PlanarReflectionTex;
SamplerState sampler__RefractionTex;
SamplerState sampler__SubsurfaceScattering;
SamplerState sampler__SubtractiveMask;
SamplerState sampler__WaterlessDepthTexture;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;
TextureCube unity_SpecCube0;
TextureCube unity_SpecCube1;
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

float3 _AbsorptionColor;
float4 _Color;
float _DetailFadeFactor;
float _DisplacementNormalsIntensity;
float _EdgeBlendFactorInv;
float _Glossiness;
float4 _LightColor0;
float _LightSmoothnessMul;
float4 _LocalMapsCoords;
float _PlanarReflectionMipBias;
float4 _PlanarReflectionPack;
float4x4 _PlanarReflectionProj;
float4 _ProjectionParams;
float3 _ReflectionColor;
float _RefractionDistortion;
float4 _SpecColor;
float4 _SubsurfaceScatteringShoreColor;
float4 _SurfaceOffset;
float3 _WaterId;
float4x4 _WaterProjectorVP;
float4 _WaterTileSizeInv;
float3 _WaterTileSizeScales;
float3 _WorldSpaceCameraPos;
float4 _WorldSpaceLightPos0;
float4 _WrapSubsurfaceScatteringPack;
float4 _ZBufferParams;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_HDR;
float4 unity_SpecCube1_ProbePosition;

VS_OUT vert(float4 position : POSITION)
{


	VS_OUT o;

	float t1 = (float)0;
	float t2 = (float)0;
	float4 t3 = mul(unity_ObjectToWorld, position);
	float t4 = distance(_WorldSpaceCameraPos, t3.xyz);
	float3 t5 = 1 - saturate((t4 * _WaterTileSizeInv.xyz - 1) * _DetailFadeFactor);
	float4 t6 = mul(_WaterProjectorVP, t3);
	float t7 = 0.5 * t6.w;
	float4 t8 = float4(0.5 * t6.x + t7, 0.5 * t6.y * _ProjectionParams.x + t7, t6.zw);
	float t9 = (float)0;
	float2 t10 = t3.xz + _SurfaceOffset.xz;
	float4 t11 = t10.xyxy * _WaterTileSizeInv.zzww;
	float4 t12 = t10.xyxy * _WaterTileSizeInv.xxyy;
	float3 t13 = (float)0;
	float3 t14 = 1 / t5 - 1;
	if (t5.x >= 0.0500000007) {
		float3 t15 = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, t12.xy, t14.x).xyz;
		t13 = t5.x * t15;
	}
	if (t5.y >= 0.0500000007) {
		float3 t16 = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, t12.zw, t14.y).xyz;
		t13 += t5.y * t16;
	}
	if (t5.z >= 0.0500000007) {
		float3 t17 = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, t11.xy, t14.z).xyz;
		t13 += t5.z * t17;
	}
	float3 t18 = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, t11.zw, (float)0).xyz;
	float3 t19 = (t13 + t18 + t9) * _SurfaceOffset.w;
	float3 t20 = t3.xyz + t19;
	float4 t21 = mul(unity_MatrixVP, float4(t20, t3.w));
	float t22 = 0.5 * t21.w;
	o.sv_position = t21;
	o.texcoord = t8;
	o.texcoord1 = float4(t20 - _WorldSpaceCameraPos, t1);
	o.texcoord2 = t12.xy;
	o.texcoord3 = float4(0.5 * t21.x + t22, 0.5 * t21.y * _ProjectionParams.x + t22, t21.zw);
	o.texcoord4 = t2;
	o.texcoord5 = float4(t1, t1, t12.zw);
	o.texcoord6 = float4(t1, t20);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float2 t0 = i.texcoord3.xy / i.texcoord3.w;
	float t1 = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, t0).x;
	float t2 = saturate((1 / (t1 * _ZBufferParams.z + _ZBufferParams.w) - i.texcoord3.w) * _EdgeBlendFactorInv);
	float3 t3 = _SubtractiveMask.Sample(sampler__SubtractiveMask, t0).yzw;
	float t4 = i.texcoord3.z / i.texcoord3.w;
	float t5 = _SubtractiveMask.Sample(sampler__SubtractiveMask, t0).x;
	if (t3.y >= t4 && t4 >= t3.x && fmod(t5, _WaterId.y) >= _WaterId.x) {
		t2 *= t3.z;
	}
	t2 = t2;
	float t6 = t2 < 0.00600000005 ? asfloat(-1) : 0;
	if (t6 != 0) {
		discard;
	}
	float3 t7 = i.texcoord6.yzw;
	float t8 = 1 / (t4 * _ZBufferParams.z + _ZBufferParams.w);
	float t9 = (float)0.000000;
	float2 t10 = _GlobalNormalMap.Sample(sampler__GlobalNormalMap, i.texcoord2).xy;
	float2 t11 = _GlobalNormalMap.Sample(sampler__GlobalNormalMap, i.texcoord5.zw).zw;
	float4 t12 = i.texcoord2.xyxy * _WaterTileSizeScales.yyzz;
	float2 t13 = _GlobalNormalMap1.Sample(sampler__GlobalNormalMap1, t12.xy).xy;
	float2 t14 = _GlobalNormalMap1.Sample(sampler__GlobalNormalMap1, t12.zw).zw;
	float2 t15 = (t9 * t10 + t9 * t11 + t9 * t13 + t9 * t14) * _DisplacementNormalsIntensity + (float)0;
	float t16 = t9 - max(max(_SpecColor.x, _SpecColor.y), _SpecColor.z);
	float t17 = _Glossiness;
	float t18 = 1;
	float3 t19 = normalize(i.texcoord1.xyz);
	float t20 = t17;
	float3 t21 = _SpecColor.xyz;
	float3 t22 = _Color.xyz;
	float3 t23 = _LightColor0.xyz;
	float t24 = normalize(float3(t15.x, 1, t15.y)).x;
	float3 t25 = float3(t24, normalize(float3(t15.x, 1, t15.y)).yz);
	float3 t26 = normalize(float3(t25.xz, t25.y * _PlanarReflectionPack.y));
	float4 t27 = float4(_WorldSpaceLightPos0.xyz, max(dot(t25, _WorldSpaceLightPos0.xyz), 0));
	float3 t28 = reflect(t19, t26.xzy);
	float t29 = t24 * _RefractionDistortion;
	float t30 = t29 + i.texcoord3.w;
	float t31 = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, (t29 + i.texcoord3.xy) / t30).x;
	float t32 = t29 * saturate(1 / (t31 * _ZBufferParams.z + _ZBufferParams.w) - t8);
	float t33 = t32 + i.texcoord3.y;
	float2 t34 = t32 + i.texcoord3.xw;
	float3 t35;
	if (unity_SpecCube0_ProbePosition.w > 0) {
		float3 t36 = 0.5 * (unity_SpecCube0_BoxMax.xyz + unity_SpecCube0_BoxMin.xyz);
		float3 t37 = normalize(t28);
		float3 t38 = t37 > 0 ? (unity_SpecCube0_BoxMax.xyz - t7) / t37 : (unity_SpecCube0_BoxMin.xyz - t7) / t37;
		float t39 = min(t38.z, min(t38.x, t38.y));
		t35 = t36 - unity_SpecCube0_ProbePosition.xyz + t7 + t37 * t39 - t36;
	} else {
		t35 = t28;
	}
	float t40 = (float)0.000000;
	float t41 = (1.70000005 - 0.699999988 * (t40 - t20)) * (t40 - t20) * t40;
	float4 t42 = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, t35, t41);
	float t43 = pow((t42.w - 1) * unity_SpecCube0_HDR.w + 1, unity_SpecCube0_HDR.y) * unity_SpecCube0_HDR.x;
	float3 t44 = t42.xyz * t43;
	if (unity_SpecCube0_BoxMin.w < 0.999989986) {
		float3 t45 = t28;
		if (unity_SpecCube1_ProbePosition.w > 0) {
			float3 t46 = 0.5 * (unity_SpecCube1_BoxMax.xyz + unity_SpecCube1_BoxMin.xyz);
			float3 t47 = normalize(t45);
			float3 t48 = t47 > 0 ? (unity_SpecCube1_BoxMax.xyz - t7) / t47 : (unity_SpecCube1_BoxMin.xyz - t7) / t47;
			float t49 = min(t48.z, min(t48.x, t48.y));
			t45 = t46 - unity_SpecCube1_ProbePosition.xyz + t7 + t47 * t49 - t46;
		}
		float t50 = (float)0.000000;
		float t51 = (1.70000005 - 0.699999988 * (t50 - t20)) * (t50 - t20) * t50;
		float4 t52 = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, t45, t51);
		float t53 = pow((t52.w - 1) * unity_SpecCube1_HDR.w + 1, unity_SpecCube1_HDR.y) * unity_SpecCube1_HDR.x;
		float3 t54 = t52.xyz * t53;
		t44 = (t44 - t54) * unity_SpecCube0_BoxMin.w + t54;
	} else {
		t44 = t44;
	}
	float t55 = dot(t28, _PlanarReflectionProj[3].xyz);
	float2 t56 = float2(float2(dot(t28, _PlanarReflectionProj[0].xyz), (t28.y - 1) * _PlanarReflectionPack.z + dot(t28, _PlanarReflectionProj[1].xyz)) / t55);
	float t57 = (float)0.000000 * pow((float)0.000000 - t20, 0.75) + _PlanarReflectionMipBias;
	float2 t58 = t7.xz * _LocalMapsCoords.z + _LocalMapsCoords.xy;
	float4 t59 = _PlanarReflectionTex.SampleLevel(sampler__PlanarReflectionTex, t56, t57);
	float t60 = t59.w * _PlanarReflectionPack.x;
	float4 t61 = _SubsurfaceScattering.Sample(sampler__SubsurfaceScattering, t58);
	float3 t62 = t61.xyz * t61.w;
	t19 = t19;
	t23 = t23;
	t25 = t25;
	t27 = t27;
	float3 t63 = (t9 * t44 + t60 * (t59.xyz - t9 * t44)) * _ReflectionColor;
	float t64 = dot(t27.xyz, t19);
	if (t64 < (float)0) {
		t64 *= -0.25;
	}
	float t65 = t25.x;
	float t66 = (0.524999976 * abs(dot(float3(t65, t25.yz), t27.xyz)) + 1.22500002) * (0.860000014 * (t64 * t64 * t64) + 0.140000001);
	t62 += t66 * exp(-2 * _AbsorptionColor) * t23 * _SubsurfaceScatteringShoreColor.w;
	float3 t67 = normalize(t27.xyz - t19);
	t25.x = max(dot(float3(t65, t25.yz), -t19), 0);
	float t68 = max(dot(t27.xyz, t67), 0);
	float t69 = (t27.w + _WrapSubsurfaceScatteringPack.x) * _WrapSubsurfaceScatteringPack.y;
	float t70 = (float)0.000000 - t65;
	float t71 = (float)0.000000 - t69;
	float t72 = t17 * _LightSmoothnessMul;
	float t73 = (float)0.000000 - t72;
	float t74 = t68 * (float)0.000000 * t68 * t73 + 0.5;
	float t75 = (t70 * t70 * t70 * t70 * t70 * (t74 - (float)0.000000) + (float)0.000000) * (t71 * t71 * t71 * t71 * t71 * (t74 - (float)0.000000) + (float)0.000000) * t69;
	float t76 = 1;
	float t77 = t73 * t73;
	float t78 = t73 * t73;
	float t79 = max(2 / max(t78 * t78, 0.0000999999975) - 2, 0.0000999999975);
	float3 t80 = saturate((float)0.000000 - t16 + t72);
	t21 = t21;
	t22 = t22;
	t33 = t33;
	t23 = t23;
	t63 = t63;
	t34 = t34;
	float t81 = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(t34.x, t33) / t34.y).x;
	float t82 = 1 / (t81 * _ZBufferParams.z + _ZBufferParams.w) - t8;
	float t83 = 0.797884583 * t73;
	t19.x = max((float)0, 12.5663710 * (0.25 * (1 / (lerp(t83, (float)0.000000, t65) * lerp(t83, (float)0.000000, t69) + 0.00000999999975)) * (0.159154937 * (t79 + 2) * pow(max(dot(float3(t65, t25.yz), t67), 0), t79))) * t69);
	float3 t84 = min((float)0.000000, exp(t82 * -_AbsorptionColor));
	t18 = t18;
	float t85 = 1 / (t77 * t77 + 1);
	if (_ProjectionParams.x >= (float)0) {
		t33 = t34.y - t33;
	}
	float t86 = 1 - t68;
	float t87 = 1 - t65;
	float3 t88 = t87 * t87 * t87 * t87 * t87 * (t80 - t21) + t21;
	float3 t89 = _RefractionTex.Sample(sampler__RefractionTex, float2(t34.x, t33) / t34.y).xyz;
	return float4(t18 * ((1 - t88) * (t22 * t62 * (1 - t84) + t84 * t89) - t22 * t23 * t75 * t76) + t22 * t23 * t75 * t76 + t19.x * t23 * (t86 * t86 * t86 * t86 * t86 * ((float)0.000000 - t21) + t21) * t76 + t63 * t85 * t88 + (float)0 + (float)0, t2);

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "VertexLMRGBM" }
			Cull Off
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
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

float _DetailFadeFactor;
float4 _SurfaceOffset;
float4 _WaterTileSizeInv;
float3 _WorldSpaceCameraPos;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;

VS_OUT vert(float4 position : POSITION)
{


	VS_OUT o;

	float4 t1 = mul(unity_ObjectToWorld, position);
	float t2 = distance(_WorldSpaceCameraPos, t1.xyz);
	float3 t3 = 1 - saturate((t2 * _WaterTileSizeInv.xyz - 1) * _DetailFadeFactor);
	float t4 = (float)0;
	float2 t5 = t1.xz + _SurfaceOffset.xz;
	float4 t6 = t5.xyxy * _WaterTileSizeInv.zzww;
	float4 t7 = t5.xyxy * _WaterTileSizeInv.xxyy;
	float3 t8 = (float)0;
	float3 t9 = 1 / t3 - 1;
	if (t3.x >= 0.0500000007) {
		float3 t10 = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, t7.xy, t9.x).xyz;
		t8 = t3.x * t10;
	}
	if (t3.y >= 0.0500000007) {
		float3 t11 = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, t7.zw, t9.y).xyz;
		t8 += t3.y * t11;
	}
	if (t3.z >= 0.0500000007) {
		float3 t12 = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, t6.xy, t9.z).xyz;
		t8 += t3.z * t12;
	}
	float3 t13 = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, t6.zw, (float)0).xyz;
	float3 t14 = (t8 + t13 + t4) * _SurfaceOffset.w + t1.xyz;
	o.sv_position = mul(unity_MatrixVP, float4(t14, t1.w));
	o.texcoord = t14.x * transpose(unity_MatrixVP)[0].zw + t14.y * transpose(unity_MatrixVP)[1].zw + t14.z * transpose(unity_MatrixVP)[2].zw + t1.w * transpose(unity_MatrixVP)[3].zw;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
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
Texture2D _GlobalNormalMap;
Texture2D _GlobalNormalMap1;
Texture2D _PlanarReflectionTex;
Texture2D _RefractionTex;
Texture2D _SubsurfaceScattering;
Texture2D _SubtractiveMask;
Texture2D _WaterlessDepthTexture;
SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__GlobalNormalMap;
SamplerState sampler__GlobalNormalMap1;
SamplerState sampler__PlanarReflectionTex;
SamplerState sampler__RefractionTex;
SamplerState sampler__SubsurfaceScattering;
SamplerState sampler__SubtractiveMask;
SamplerState sampler__WaterlessDepthTexture;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;
TextureCube unity_SpecCube0;
TextureCube unity_SpecCube1;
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

float3 _AbsorptionColor;
float4 _Color;
float _DetailFadeFactor;
float _DisplacementNormalsIntensity;
float _EdgeBlendFactorInv;
float _Glossiness;
float4 _LightColor0;
float _LightSmoothnessMul;
float4 _LocalMapsCoords;
float _PlanarReflectionMipBias;
float4 _PlanarReflectionPack;
float4x4 _PlanarReflectionProj;
float4 _ProjectionParams;
float3 _ReflectionColor;
float _RefractionDistortion;
float4 _SpecColor;
float4 _SubsurfaceScatteringShoreColor;
float4 _SurfaceOffset;
float3 _WaterId;
float4x4 _WaterProjectorVP;
float4 _WaterTileSizeInv;
float3 _WaterTileSizeScales;
float3 _WorldSpaceCameraPos;
float4 _WorldSpaceLightPos0;
float4 _WrapSubsurfaceScatteringPack;
float4 _ZBufferParams;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_HDR;
float4 unity_SpecCube1_ProbePosition;

VS_OUT vert(float4 position : POSITION)
{


	VS_OUT o;

	float t1 = (float)0;
	float t2 = (float)0;
	float4 t3 = mul(unity_ObjectToWorld, position);
	float t4 = distance(_WorldSpaceCameraPos, t3.xyz);
	float3 t5 = 1 - saturate((t4 * _WaterTileSizeInv.xyz - 1) * _DetailFadeFactor);
	float4 t6 = mul(_WaterProjectorVP, t3);
	float t7 = 0.5 * t6.w;
	float4 t8 = float4(0.5 * t6.x + t7, 0.5 * t6.y * _ProjectionParams.x + t7, t6.zw);
	float t9 = (float)0;
	float2 t10 = t3.xz + _SurfaceOffset.xz;
	float4 t11 = t10.xyxy * _WaterTileSizeInv.zzww;
	float4 t12 = t10.xyxy * _WaterTileSizeInv.xxyy;
	float3 t13 = (float)0;
	float3 t14 = 1 / t5 - 1;
	if (t5.x >= 0.0500000007) {
		float3 t15 = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, t12.xy, t14.x).xyz;
		t13 = t5.x * t15;
	}
	if (t5.y >= 0.0500000007) {
		float3 t16 = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, t12.zw, t14.y).xyz;
		t13 += t5.y * t16;
	}
	if (t5.z >= 0.0500000007) {
		float3 t17 = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, t11.xy, t14.z).xyz;
		t13 += t5.z * t17;
	}
	float3 t18 = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, t11.zw, (float)0).xyz;
	float3 t19 = (t13 + t18 + t9) * _SurfaceOffset.w;
	float3 t20 = t3.xyz + t19;
	float4 t21 = mul(unity_MatrixVP, float4(t20, t3.w));
	float t22 = 0.5 * t21.w;
	o.sv_position = t21;
	o.texcoord = t8;
	o.texcoord1 = float4(t20 - _WorldSpaceCameraPos, t1);
	o.texcoord2 = t12.xy;
	o.texcoord3 = float4(0.5 * t21.x + t22, 0.5 * t21.y * _ProjectionParams.x + t22, t21.zw);
	o.texcoord4 = t2;
	o.texcoord5 = float4(t1, t1, t12.zw);
	o.texcoord6 = float4(t1, t20);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float2 t0 = i.texcoord3.xy / i.texcoord3.w;
	float t1 = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, t0).x;
	float t2 = saturate((1 / (t1 * _ZBufferParams.z + _ZBufferParams.w) - i.texcoord3.w) * _EdgeBlendFactorInv);
	float3 t3 = _SubtractiveMask.Sample(sampler__SubtractiveMask, t0).yzw;
	float t4 = i.texcoord3.z / i.texcoord3.w;
	float t5 = _SubtractiveMask.Sample(sampler__SubtractiveMask, t0).x;
	if (t3.y >= t4 && t4 >= t3.x && fmod(t5, _WaterId.y) >= _WaterId.x) {
		t2 *= t3.z;
	}
	t2 = t2;
	float t6 = t2 < 0.00600000005 ? asfloat(-1) : 0;
	if (t6 != 0) {
		discard;
	}
	float3 t7 = i.texcoord6.yzw;
	float t8 = 1 / (t4 * _ZBufferParams.z + _ZBufferParams.w);
	float t9 = (float)0.000000;
	float2 t10 = _GlobalNormalMap.Sample(sampler__GlobalNormalMap, i.texcoord2).xy;
	float2 t11 = _GlobalNormalMap.Sample(sampler__GlobalNormalMap, i.texcoord5.zw).zw;
	float4 t12 = i.texcoord2.xyxy * _WaterTileSizeScales.yyzz;
	float2 t13 = _GlobalNormalMap1.Sample(sampler__GlobalNormalMap1, t12.xy).xy;
	float2 t14 = _GlobalNormalMap1.Sample(sampler__GlobalNormalMap1, t12.zw).zw;
	float2 t15 = (t9 * t10 + t9 * t11 + t9 * t13 + t9 * t14) * _DisplacementNormalsIntensity + (float)0;
	float t16 = t9 - max(max(_SpecColor.x, _SpecColor.y), _SpecColor.z);
	float t17 = _Glossiness;
	float t18 = 1;
	float3 t19 = normalize(i.texcoord1.xyz);
	float t20 = t17;
	float3 t21 = _SpecColor.xyz;
	float3 t22 = _Color.xyz;
	float3 t23 = _LightColor0.xyz;
	float t24 = normalize(float3(t15.x, 1, t15.y)).x;
	float3 t25 = float3(t24, normalize(float3(t15.x, 1, t15.y)).yz);
	float3 t26 = normalize(float3(t25.xz, t25.y * _PlanarReflectionPack.y));
	float4 t27 = float4(_WorldSpaceLightPos0.xyz, max(dot(t25, _WorldSpaceLightPos0.xyz), 0));
	float3 t28 = reflect(t19, t26.xzy);
	float t29 = t24 * _RefractionDistortion;
	float t30 = t29 + i.texcoord3.w;
	float t31 = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, (t29 + i.texcoord3.xy) / t30).x;
	float t32 = t29 * saturate(1 / (t31 * _ZBufferParams.z + _ZBufferParams.w) - t8);
	float t33 = t32 + i.texcoord3.y;
	float2 t34 = t32 + i.texcoord3.xw;
	float3 t35;
	if (unity_SpecCube0_ProbePosition.w > 0) {
		float3 t36 = 0.5 * (unity_SpecCube0_BoxMax.xyz + unity_SpecCube0_BoxMin.xyz);
		float3 t37 = normalize(t28);
		float3 t38 = t37 > 0 ? (unity_SpecCube0_BoxMax.xyz - t7) / t37 : (unity_SpecCube0_BoxMin.xyz - t7) / t37;
		float t39 = min(t38.z, min(t38.x, t38.y));
		t35 = t36 - unity_SpecCube0_ProbePosition.xyz + t7 + t37 * t39 - t36;
	} else {
		t35 = t28;
	}
	float t40 = (float)0.000000;
	float t41 = (1.70000005 - 0.699999988 * (t40 - t20)) * (t40 - t20) * t40;
	float4 t42 = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, t35, t41);
	float t43 = pow((t42.w - 1) * unity_SpecCube0_HDR.w + 1, unity_SpecCube0_HDR.y) * unity_SpecCube0_HDR.x;
	float3 t44 = t42.xyz * t43;
	if (unity_SpecCube0_BoxMin.w < 0.999989986) {
		float3 t45 = t28;
		if (unity_SpecCube1_ProbePosition.w > 0) {
			float3 t46 = 0.5 * (unity_SpecCube1_BoxMax.xyz + unity_SpecCube1_BoxMin.xyz);
			float3 t47 = normalize(t45);
			float3 t48 = t47 > 0 ? (unity_SpecCube1_BoxMax.xyz - t7) / t47 : (unity_SpecCube1_BoxMin.xyz - t7) / t47;
			float t49 = min(t48.z, min(t48.x, t48.y));
			t45 = t46 - unity_SpecCube1_ProbePosition.xyz + t7 + t47 * t49 - t46;
		}
		float t50 = (float)0.000000;
		float t51 = (1.70000005 - 0.699999988 * (t50 - t20)) * (t50 - t20) * t50;
		float4 t52 = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, t45, t51);
		float t53 = pow((t52.w - 1) * unity_SpecCube1_HDR.w + 1, unity_SpecCube1_HDR.y) * unity_SpecCube1_HDR.x;
		float3 t54 = t52.xyz * t53;
		t44 = (t44 - t54) * unity_SpecCube0_BoxMin.w + t54;
	} else {
		t44 = t44;
	}
	float t55 = dot(t28, _PlanarReflectionProj[3].xyz);
	float2 t56 = float2(float2(dot(t28, _PlanarReflectionProj[0].xyz), (t28.y - 1) * _PlanarReflectionPack.z + dot(t28, _PlanarReflectionProj[1].xyz)) / t55);
	float t57 = (float)0.000000 * pow((float)0.000000 - t20, 0.75) + _PlanarReflectionMipBias;
	float2 t58 = t7.xz * _LocalMapsCoords.z + _LocalMapsCoords.xy;
	float4 t59 = _PlanarReflectionTex.SampleLevel(sampler__PlanarReflectionTex, t56, t57);
	float t60 = t59.w * _PlanarReflectionPack.x;
	float4 t61 = _SubsurfaceScattering.Sample(sampler__SubsurfaceScattering, t58);
	float3 t62 = t61.xyz * t61.w;
	t19 = t19;
	t23 = t23;
	t25 = t25;
	t27 = t27;
	float3 t63 = (t9 * t44 + t60 * (t59.xyz - t9 * t44)) * _ReflectionColor;
	float t64 = dot(t27.xyz, t19);
	if (t64 < (float)0) {
		t64 *= -0.25;
	}
	float t65 = t25.x;
	float t66 = (0.524999976 * abs(dot(float3(t65, t25.yz), t27.xyz)) + 1.22500002) * (0.860000014 * (t64 * t64 * t64) + 0.140000001);
	t62 += t66 * exp(-2 * _AbsorptionColor) * t23 * _SubsurfaceScatteringShoreColor.w;
	float3 t67 = normalize(t27.xyz - t19);
	t25.x = max(dot(float3(t65, t25.yz), -t19), 0);
	float t68 = max(dot(t27.xyz, t67), 0);
	float t69 = (t27.w + _WrapSubsurfaceScatteringPack.x) * _WrapSubsurfaceScatteringPack.y;
	float t70 = (float)0.000000 - t65;
	float t71 = (float)0.000000 - t69;
	float t72 = t17 * _LightSmoothnessMul;
	float t73 = (float)0.000000 - t72;
	float t74 = t68 * (float)0.000000 * t68 * t73 + 0.5;
	float t75 = (t70 * t70 * t70 * t70 * t70 * (t74 - (float)0.000000) + (float)0.000000) * (t71 * t71 * t71 * t71 * t71 * (t74 - (float)0.000000) + (float)0.000000) * t69;
	float t76 = 1;
	float t77 = t73 * t73;
	float t78 = t73 * t73;
	float t79 = max(2 / max(t78 * t78, 0.0000999999975) - 2, 0.0000999999975);
	float3 t80 = saturate((float)0.000000 - t16 + t72);
	t21 = t21;
	t22 = t22;
	t33 = t33;
	t23 = t23;
	t63 = t63;
	t34 = t34;
	float t81 = t33 / t34.y;
	t18 = t18;
	float t82 = 1 / (t77 * t77 + 1);
	float t83 = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(t34.x / t34.y, t81)).x;
	float t84 = 1 / (t83 * _ZBufferParams.z + _ZBufferParams.w) - t8;
	float t85 = 0.797884583 * t73;
	t19.x = max((float)0, 12.5663710 * (0.25 * (1 / (lerp(t85, (float)0.000000, t65) * lerp(t85, (float)0.000000, t69) + 0.00000999999975)) * (0.159154937 * (t79 + 2) * pow(max(dot(float3(t65, t25.yz), t67), 0), t79))) * t69);
	float3 t86 = min((float)0.000000, exp(t84 * -_AbsorptionColor));
	if (_ProjectionParams.x >= (float)0) {
		t33 = t34.y - t33;
	}
	float t87 = 1 - t68;
	float t88 = 1 - t65;
	float3 t89 = t88 * t88 * t88 * t88 * t88 * (t80 - t21) + t21;
	float3 t90 = _RefractionTex.Sample(sampler__RefractionTex, float2(t34.x, t33) / t34.y).xyz;
	return float4(t18 * ((1 - t89) * (t22 * t62 * (1 - t86) + t86 * t90) - t22 * t23 * t75 * t76) + t22 * t23 * t75 * t76 + t19.x * t23 * (t87 * t87 * t87 * t87 * t87 * ((float)0.000000 - t21) + t21) * t76 + t63 * t82 * t89 + (float)0 + (float)0, t2);

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "VertexLMRGBM" }
			Cull Off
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
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

float _DetailFadeFactor;
float4 _SurfaceOffset;
float4 _WaterTileSizeInv;
float3 _WorldSpaceCameraPos;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;

VS_OUT vert(float4 position : POSITION)
{


	VS_OUT o;

	float4 t1 = mul(unity_ObjectToWorld, position);
	float t2 = distance(_WorldSpaceCameraPos, t1.xyz);
	float3 t3 = 1 - saturate((t2 * _WaterTileSizeInv.xyz - 1) * _DetailFadeFactor);
	float t4 = (float)0;
	float2 t5 = t1.xz + _SurfaceOffset.xz;
	float4 t6 = t5.xyxy * _WaterTileSizeInv.zzww;
	float4 t7 = t5.xyxy * _WaterTileSizeInv.xxyy;
	float3 t8 = (float)0;
	float3 t9 = 1 / t3 - 1;
	if (t3.x >= 0.0500000007) {
		float3 t10 = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, t7.xy, t9.x).xyz;
		t8 = t3.x * t10;
	}
	if (t3.y >= 0.0500000007) {
		float3 t11 = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, t7.zw, t9.y).xyz;
		t8 += t3.y * t11;
	}
	if (t3.z >= 0.0500000007) {
		float3 t12 = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, t6.xy, t9.z).xyz;
		t8 += t3.z * t12;
	}
	float3 t13 = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, t6.zw, (float)0).xyz;
	float3 t14 = (t8 + t13 + t4) * _SurfaceOffset.w + t1.xyz;
	o.sv_position = mul(unity_MatrixVP, float4(t14, t1.w));
	o.texcoord = t14.x * transpose(unity_MatrixVP)[0].zw + t14.y * transpose(unity_MatrixVP)[1].zw + t14.z * transpose(unity_MatrixVP)[2].zw + t1.w * transpose(unity_MatrixVP)[3].zw;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return (float)0;

}
            ENDCG
        }
    }
    SubShader
    {
        Tags { "CustomType" = "Water" "PerformanceChecks" = "False" "QUEUE" = "Geometry" "RenderType" = "Opaque" }
        LOD 200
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
Texture2D _PlanarReflectionTex;
SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__PlanarReflectionTex;
SamplerState sampler_unity_NHxRoughness;
Texture2D unity_NHxRoughness;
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

float3 _DepthColor;
float _Glossiness;
float4 _LightColor0;
float4 _PlanarReflectionPack;
float4x4 _PlanarReflectionProj;
float4 _ProjectionParams;
float3 _ReflectionColor;
float4 _SpecColor;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
float4 _WaterTileSizeInv;
float3 _WorldSpaceCameraPos;
float4 _WorldSpaceLightPos0;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;

VS_OUT vert(float4 position : POSITION)
{


	VS_OUT o;

	float4 t0 = mul(unity_ObjectToWorld, position).wxyz;
	float2 t1 = t0.yw + _SurfaceOffset.xz;
	float4 t2 = t1.xyxy * _WaterTileSizeInv.xxyy;
	float4 t3 = t1.xyxy * _WaterTileSizeInv.zzww;
	float t4 = (float)0.000000;
	float3 t5 = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, t3.zw, (float)0).xyz;
	float3 t6 = 1 / t4 - 1;
	float3 t7 = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, t2.xy, t6.x).xyz;
	float3 t8 = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, t2.zw, t6.y).xyz;
	float3 t9 = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, t3.xy, t6.z).xyz;
	float3 t10 = (t4 * t7 + t4 * t8 + t4 * t9 + t5 + (float)0) * _SurfaceOffset.w;
	float3 t11 = t0.yzw + t10;
	float4 t12 = mul(unity_MatrixVP, float4(t11, t0.x));
	float2 t13 = 0.5 * float2(mul(_WaterProjectorVP, t0.yzwx).w, t12.w);
	o.sv_position = t12;
	o.texcoord = float4(0.5 * mul(_WaterProjectorVP, t0.yzwx).x + t13.x, 0.5 * mul(_WaterProjectorVP, t0.yzwx).y * _ProjectionParams.x + t13.x, t0.y * transpose(_WaterProjectorVP)[0].zw + t0.z * transpose(_WaterProjectorVP)[1].zw + t0.w * transpose(_WaterProjectorVP)[2].zw + t0.x * transpose(_WaterProjectorVP)[3].zw);
	o.texcoord1 = float4(normalize(t11 - _WorldSpaceCameraPos), (float)0);
	o.texcoord2 = (float)0;
	o.texcoord3 = float4(0.5 * t12.x + t13.y, 0.5 * t12.y * _ProjectionParams.x + t13.y, t12.zw);
	o.texcoord4 = (float)0;
	o.texcoord5 = (float)0;
	o.texcoord6 = float4((float)0, t11);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float2 t0 = (float)0;
	float t1 = _PlanarReflectionPack.y * rsqrt(dot(float3(t0.x, 1, t0.y), float3(t0.x, 1, t0.y)));
	float2 t2 = t0 * rsqrt(dot(float3(t0.x, 1, t0.y), float3(t0.x, 1, t0.y)));
	float t3 = saturate(t2.x * _WorldSpaceLightPos0.x + _WorldSpaceLightPos0.y * rsqrt(dot(float3(t0.x, 1, t0.y), float3(t0.x, 1, t0.y))) + t2.y * _WorldSpaceLightPos0.z);
	float t4 = -i.texcoord1.y * rsqrt(dot(float3(t0.x, 1, t0.y), float3(t0.x, 1, t0.y))) - t2.x * i.texcoord1.x - t2.y * i.texcoord1.z;
	float t5 = 1 - saturate(t4);
	float t6 = t5 * t5;
	float t7 = 1 - t6;
	float t8 = -2 * t4;
	float t9 = (float)0.000000;
	float t10 = t9 - (t9 - _SpecColor.x) + _Glossiness;
	float3 t11 = normalize(float3(t2, t1));
	float3 t12 = reflect(i.texcoord1.xyz, t11.xzy);
	float t13 = dot(t12, _PlanarReflectionProj[3].xyz);
	float2 t14 = float2(float2(dot(t12, _PlanarReflectionProj[0].xyz), (t12.y - 1) * _PlanarReflectionPack.z + dot(t12, _PlanarReflectionProj[1].xyz)) / t13);
	float3 t15 = _PlanarReflectionTex.Sample(sampler__PlanarReflectionTex, t14).xyz;
	float3 t16 = float3(t2.x * t8, t8 * rsqrt(dot(float3(t0.x, 1, t0.y), float3(t0.x, 1, t0.y))), t2.y * t8);
	float t17 = dot(t16 - i.texcoord1.xyz, _WorldSpaceLightPos0.xyz);
	float t18 = unity_NHxRoughness.Sample(sampler_unity_NHxRoughness, float2(t17 * t17 * t17 * t17, 0.5 * (t9 - _Glossiness))).x;
	float t19 = 16 * t18;
	float3 t20 = t15 * _ReflectionColor * (t6 * (t10 - _SpecColor.xyz) + _SpecColor.xyz) + t19 * _LightColor0.xyz * t3;
	return float4(t7 * (_DepthColor - t20) + t20 + (float)0 + (float)0, 1);

}
            ENDCG
        }
    }
    Fallback Off
}
