Shader "Explosion" {
	Properties {
		_TopTexture0 ("Top Texture 0", 2D) = "white" {}
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Emission ("Emission", Float) = 1
		_Color1 ("Color 1", Vector) = (1,0.1778999,0,0)
		_Color2 ("Color 2", Vector) = (1,0.1778999,0,0)
		_GaussianTiling ("GaussianTiling", Float) = 1
		_OffsetMultiply ("OffsetMultiply", Float) = 0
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
	//CustomEditor "ASEMaterialInspector"
}