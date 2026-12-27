Shader "Mountains" {
	Properties {
		_MainNormal ("MainNormal", 2D) = "bump" {}
		_RockDiffuse ("RockDiffuse", 2D) = "white" {}
		_RockNormal ("RockNormal", 2D) = "bump" {}
		_RockNormalStrength ("RockNormalStrength", Range(0, 1)) = 1
		_RockMetallicRSmoothnessA ("RockMetallic(R) Smoothness(A)", 2D) = "black" {}
		_FadeMask ("FadeMask", 2D) = "white" {}
		_GrassDiffuse ("GrassDiffuse", 2D) = "white" {}
		_GrassNormal ("GrassNormal", 2D) = "bump" {}
		_GrassMetallicRSmoothnessA ("GrassMetallic(R) Smoothness(A)", 2D) = "black" {}
		_RockTile ("RockTile", Range(1, 100)) = 1
		_GrassTile ("GrassTile", Range(1, 100)) = 1
		_Grassline_Position ("Grassline_Position", Range(-2, 2)) = 0
		_GrassLine_Sharpness ("GrassLine_Sharpness", Range(0, 4)) = 0
		[Toggle] _FadeMaskSwitch ("FadeMaskSwitch", Float) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType" = "Opaque" }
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

			float4 frag(Vertex_Stage_Output input) : SV_TARGET
			{
				return float4(1.0, 1.0, 1.0, 1.0); // RGBA
			}

			ENDHLSL
		}
	}
	Fallback "Diffuse"
	//CustomEditor "ASEMaterialInspector"
}