Shader "JellyFish" {
	Properties {
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Diffuse ("Diffuse", 2D) = "white" {}
		_Emission ("Emission", 2D) = "black" {}
		_MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
		_Normal ("Normal", 2D) = "bump" {}
		_EmissionIntensity ("EmissionIntensity", Float) = 1
		_Fresnel_Power ("Fresnel_Power", Float) = 5
		_Fresnel_Scale ("Fresnel_Scale", Float) = 1
		_TentacleSpeed ("TentacleSpeed", Range(0, 2)) = 0.09348452
		_TentacleWaves ("TentacleWaves", Range(0, 0.4)) = 0.4
		_TentacleStrength ("TentacleStrength", Range(0, 1)) = 1
		_TimeOffset ("TimeOffset", Float) = 0
		_HueShift ("HueShift", Range(0, 1)) = 1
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