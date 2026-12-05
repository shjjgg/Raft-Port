Shader "AirPocket_WaterPlane" {
	Properties {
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

			struct Vertex_Stage_Input
			{
				float4 pos : POSITION;
			};

			struct Vertex_Stage_Output
			{
				float4 pos : SV_POSITION;
			};

			Vertex_Stage_Output vert(Vertex_Stage_Input input)
			{
				Vertex_Stage_Output output;
				output.pos = mul(unity_MatrixVP, mul(unity_ObjectToWorld, input.pos));
				return output;
			}

			float4 _Color;

			float4 frag(Vertex_Stage_Output input) : SV_TARGET
			{
				return _Color; // RGBA
			}

			ENDHLSL
		}
	}
	Fallback "Diffuse"
	//CustomEditor "ASEMaterialInspector"
}