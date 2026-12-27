Shader "SailPaint" {
	Properties {
		_Cutoff ("Mask Clip Value", Float) = 0.92
		_Diffuse ("Diffuse", 2D) = "white" {}
		_MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "white" {}
		_Normal ("Normal", 2D) = "white" {}
		_Hue ("Hue", Range(0, 1)) = 0
		_Saturation ("Saturation", Range(-1, 1)) = 0
		_Value ("Value", Range(-1, 1)) = 0
		_PaintSwitch ("PaintSwitch", Float) = 0
		_GreenChannelMultiply ("GreenChannelMultiply", Range(0, 0.5)) = 0
		_RedChannelMultiply ("RedChannelMultiply", Range(0, 0.5)) = 0
		_WindSpeed ("WindSpeed", Range(0, 1)) = 0
		_Waves ("Waves", Range(0, 10)) = 4.774876
		_YMultiplier ("Y Multiplier", Range(0, 1)) = 0.5
		_XMultiplier ("X Multiplier", Range(0, 1)) = 0.5
		_ZMultiplier ("Z Multiplier", Range(0, 1)) = 0.5
		[Toggle] _UVSwitch ("UVSwitch", Float) = 0
		_ShimmerColor ("ShimmerColor", Vector) = (0,0,0,0)
		_Shimmer ("Shimmer", Range(0, 1)) = 1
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