Shader "FireParticles_Amplify_AlphaBlended" {
	Properties {
		_TintColor ("Tint Color", Vector) = (0.5,0.5,0.5,0.5)
		_MainTex ("Particle Texture", 2D) = "white" {}
		_InvFade ("Soft Particles Factor", Range(0.01, 3)) = 1
		_MainTexture ("MainTexture", 2D) = "white" {}
		_OpacityClamp ("OpacityClamp", Range(0, 0.2)) = 0
		_Distance ("Distance", Range(0, 2)) = 1
		_Intensity ("Intensity", Float) = 0.2
		_TransitionDistance ("TransitionDistance", Float) = 75
		_Falloff ("Falloff", Float) = 0.5
		_UV_Slide2 ("UV_Slide2", Range(-1, 1)) = 0
		_UV_Slide1 ("UV_Slide1", Range(-1, 1)) = 0
		_AlphaMultiplier ("AlphaMultiplier", Range(1, 3)) = 2
		_Turbulence_Tiling ("Turbulence_Tiling", Range(0, 4)) = 1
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
			float4 _MainTex_ST;

			struct Vertex_Stage_Input
			{
				float4 pos : POSITION;
				float2 uv : TEXCOORD0;
			};

			struct Vertex_Stage_Output
			{
				float2 uv : TEXCOORD0;
				float4 pos : SV_POSITION;
			};

			Vertex_Stage_Output vert(Vertex_Stage_Input input)
			{
				Vertex_Stage_Output output;
				output.uv = (input.uv.xy * _MainTex_ST.xy) + _MainTex_ST.zw;
				output.pos = mul(unity_MatrixVP, mul(unity_ObjectToWorld, input.pos));
				return output;
			}

			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

			struct Fragment_Stage_Input
			{
				float2 uv : TEXCOORD0;
			};

			float4 frag(Fragment_Stage_Input input) : SV_TARGET
			{
				return _MainTex.Sample(sampler_MainTex, input.uv.xy);
			}

			ENDHLSL
		}
	}
	//CustomEditor "ASEMaterialInspector"
}