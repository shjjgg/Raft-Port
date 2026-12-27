Shader "CaravanIslandRocks" {
	Properties {
		_TopDiffuse ("Top Diffuse", 2D) = "white" {}
		_TopNormal ("Top Normal", 2D) = "bump" {}
		_Top_Smoothness ("Top_Smoothness", 2D) = "white" {}
		_SideDiffuse ("Side Diffuse", 2D) = "white" {}
		_SideNormal ("Side Normal", 2D) = "bump" {}
		_Side_Smoothness ("Side_Smoothness", 2D) = "white" {}
		_SideNormalScale ("Side Normal Scale", Range(0, 1)) = 1
		_MainNormal ("Main Normal", 2D) = "bump" {}
		_TopTile ("TopTile", Range(0, 10)) = 1
		_SideTile ("SideTile", Range(0, 10)) = 1
		_Top_Position ("Top_Position", Range(-2, 2)) = 0
		_Top_Sharpness ("Top_Sharpness", Range(0, 4)) = 0
		_Smoothness_Multiplyer ("Smoothness_Multiplyer", Range(0, 1)) = 0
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