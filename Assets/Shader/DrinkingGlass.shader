Shader "DrinkingGlass" {
	Properties {
		_Diffuse ("Diffuse", 2D) = "white" {}
		_MetallicSmoothness ("Metallic Smoothness", 2D) = "black" {}
		_TextureSample2 ("Texture Sample 2", 2D) = "bump" {}
		_Fresnel_Bias ("Fresnel_Bias", Float) = 0
		_FresnelColor ("FresnelColor", Vector) = (0,0,0,0)
		_Fresnel_Scale ("Fresnel_Scale", Float) = 1
		_Fresnel_Power ("Fresnel_Power", Float) = 5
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