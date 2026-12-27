Shader "StandardVColor" {
	Properties {
		_VColorSmoothness ("VColor Smoothness", Range(0, 1)) = 0
		_VCollorMetallic ("VCollor Metallic", Range(0, 1)) = 0
		_Diffuse ("Diffuse", 2D) = "white" {}
		_MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
		_Normal ("Normal", 2D) = "bump" {}
		_Emission ("Emission", 2D) = "black" {}
		_VColor_Emission ("VColor_Emission", Range(0, 1)) = 0
		_EmissionMultiplier ("EmissionMultiplier", Float) = 1
		_EmissionSwitch ("EmissionSwitch", Range(0, 1)) = 1
		_VColorIntensity ("VColor Intensity", Range(0, 1)) = 1
		_VColorMultiply ("VColor Multiply", Range(0, 1)) = 0
		_VColorAdd ("VColor Add", Range(0, 1)) = 0
		_EmisColor ("EmisColor", Vector) = (0,0,0,0)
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