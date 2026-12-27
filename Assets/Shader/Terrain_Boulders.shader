Shader "Terrain_Boulders" {
	Properties {
		_MainNormal ("MainNormal", 2D) = "bump" {}
		_RockDiffuse ("RockDiffuse", 2D) = "white" {}
		_ColorMultiply ("ColorMultiply", Vector) = (1,1,1,0)
		_RockNormal ("RockNormal", 2D) = "bump" {}
		_RockNormalStrength ("RockNormalStrength", Range(0, 1)) = 1
		_RockMetallicRSmoothnessA ("RockMetallic(R) Smoothness(A)", 2D) = "white" {}
		_RockTile ("RockTile", Range(0.1, 10)) = 1
		_EdgeMask ("EdgeMask", 2D) = "black" {}
		_EdgeColor ("EdgeColor", Vector) = (0,0,0,0)
		_EdgeStrength ("EdgeStrength", Range(0, 1)) = 1
		_Smoothness_Multiplier ("Smoothness_Multiplier", Range(0, 1)) = 1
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