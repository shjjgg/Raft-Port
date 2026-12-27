Shader "HyenaBoss" {
	Properties {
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