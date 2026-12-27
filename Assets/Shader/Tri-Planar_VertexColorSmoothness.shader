Shader "Tri-Planar_VertexColorSmoothness" {
	Properties {
		_Diffuse ("Diffuse", 2D) = "white" {}
		_MetallicSmoothness ("Metallic/Smoothness", 2D) = "black" {}
		_Metallic ("Metallic", Range(0, 1)) = 0
		_Smoothness_Add ("Smoothness_Add", Range(0, 1)) = 0
		_VColorSmoothness ("VColor Smoothness", Range(0, 1)) = 0
		_VCollorMetallic ("VCollor Metallic", Range(0, 1)) = 0
		_Normal ("Normal", 2D) = "bump" {}
		_Tiling ("Tiling", Float) = 1
		_TriplanarFalloff ("Triplanar Falloff", Float) = 1
		_NormalBase ("NormalBase", 2D) = "bump" {}
		_SquareGradient ("SquareGradient", Range(0, 3)) = 0
		_SquareGradient_Color ("SquareGradient_Color", Vector) = (1,1,1,0)
		_SquareGradient_Depth ("SquareGradient_Depth", Range(1, 10)) = 3
		_VColorIntensity ("VColor Intensity", Range(0, 1)) = 0
		_VColorMultiply ("VColor Multiply", Range(0, 1)) = 0
		_VColorAdd ("VColor Add", Range(0, 1)) = 0
		_NormalStrength ("NormalStrength", Float) = 1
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