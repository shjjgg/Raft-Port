Shader "Knife/Decals/PBR" {
	Properties {
		_Color ("Color", Vector) = (1,1,1,1)
		[PerRendererData] _Tint ("Tint", Vector) = (1,1,1,1)
		[PerRendererData] _UV ("UV", Vector) = (1,1,0,0)
		_MainTex ("Diffuse", 2D) = "white" {}
		[NoScaleOffset] _BumpMap ("Normals", 2D) = "bump" {}
		_NormalScale ("Normal Scale", Float) = 1
		[NoScaleOffset] _SpecularMap ("Specular", 2D) = "black" {}
		[HDR] _EmissionColor ("Emission Color", Vector) = (1,1,1,1)
		[NoScaleOffset] _EmissionMap ("Emission", 2D) = "black" {}
		_Smoothness ("Smoothness", Range(0, 1)) = 1
		_BlendNormals ("Blend normals", Range(0, 1)) = 1
		[Toggle(TERRAIN_DECAL)] _TerrainDecal ("Terrain Decal", Float) = 0
		[Toggle(NORMAL_CLIP)] _NormalBlendOrClip ("Clip by Normals", Float) = 0
		[Toggle(NORMAL_EDGE_BLENDING)] _NormalEdgeBlending ("Normal Edge Blending", Float) = 0
		[Toggle(NORMAL_MASK)] _NormalsMask ("Normal Mask", Float) = 0
		_ClipNormals ("Clip normals", Range(0, 1)) = 0.1
		_TerrainClipHeight ("Terrain height clip", Range(-0.01, 0.01)) = 0.001
		_TerrainClipHeightPower ("Terrain height clip power", Range(0, 15)) = 1
		[Toggle(NOEXCLUSIONMASK)] _NoExclusionMask ("Ignore Exclusion Mask", Float) = 0
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType"="Opaque" }
		LOD 200

		Pass
		{
			HLSLPROGRAM
			#pragma vertex vert
			#pragma fragment frag

			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 _MainTex_ST;

			struct Vertex_Stage_Input
			{
				float4 pos : POSITION;
				float2 uv : TEXCOORD0;
			};

			struct Vertex_Stage_Output
			{
				float2 uv : TEXCOORD0;
				float4 pos : SV_POSITION;
			};

			Vertex_Stage_Output vert(Vertex_Stage_Input input)
			{
				Vertex_Stage_Output output;
				output.uv = (input.uv.xy * _MainTex_ST.xy) + _MainTex_ST.zw;
				output.pos = mul(unity_MatrixVP, mul(unity_ObjectToWorld, input.pos));
				return output;
			}

			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;
			float4 _Color;

			struct Fragment_Stage_Input
			{
				float2 uv : TEXCOORD0;
			};

			float4 frag(Fragment_Stage_Input input) : SV_TARGET
			{
				return _MainTex.Sample(sampler_MainTex, input.uv.xy) * _Color;
			}

			ENDHLSL
		}
	}
}