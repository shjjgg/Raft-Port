Shader "UltimateWater/Base/FFT" {
	Properties {
		_MainTex ("", 2D) = "" {}
		_ButterflyTex ("", 2D) = "" {}
		_ButterflyPass ("", Float) = 0
	}
	// 像素着色器 FFT（Stockham 蝶形，6 个 pass）。原版 DXBC 只有 Windows DXBC 变体，
	// 在 Android/Vulkan 上 ComputeShader "DX11 FFT" 的 kernel 数为 0，故用本 shader 走像素 FFT 路径。
	// 纹理布局：2*res 见方；行/列各 2*res 个元素（左右/上下两半各一个独立 tile），
	// _ButterflyTex(x, y) = (indexA_uv, indexB_uv, weight.x, weight.y)。
	CGINCLUDE
	#include "UnityCG.cginc"

	sampler2D _MainTex;
	sampler2D _ButterflyTex;
	float _ButterflyPass;

	struct appdata_fft {
		float4 vertex : POSITION;
		float2 uv : TEXCOORD0;
	};
	struct v2f_fft {
		float4 pos : SV_POSITION;
		float2 uv : TEXCOORD0;
	};

	v2f_fft vert(appdata_fft v) {
		v2f_fft o;
		o.pos = UnityObjectToClipPos(v.vertex);
		o.uv = v.uv;
		return o;
	}

	float4 bfLookup(float dim) {
		return tex2D(_ButterflyTex, float2(dim, _ButterflyPass));
	}

	// 单通道（RGHalf：RG = 一个复数）
	void Combine1(inout float4 A, float4 B, float2 w) {
		float2 a = A.xy;
		A.x = a.x + w.x * B.x - w.y * B.y;
		A.y = a.y + w.x * B.y + w.y * B.x;
	}
	// 双通道（RGBAHalf：RG = 复数1，BA = 复数2）
	void Combine2(inout float4 A, float4 B, float2 w) {
		float4 a = A;
		A.x = a.x + w.x * B.x - w.y * B.y;
		A.y = a.y + w.x * B.y + w.y * B.x;
		A.z = a.z + w.x * B.z - w.y * B.w;
		A.w = a.w + w.x * B.w + w.y * B.z;
	}
	ENDCG

	SubShader {
		Tags { "RenderType"="Opaque" }
		LOD 100
		Cull Off
		ZTest Always
		ZWrite Off
		Blend Off

		// pass 0: hFFT1 水平方向单通道
		Pass {
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_fft i) : SV_Target {
				float4 bf = bfLookup(i.uv.x);
				float4 A = tex2D(_MainTex, float2(bf.x, i.uv.y));
				float4 B = tex2D(_MainTex, float2(bf.y, i.uv.y));
				Combine1(A, B, bf.zw);
				return float4(A.xy, 0, 0);
			}
			ENDCG
		}
		// pass 1: vFFT1 垂直方向单通道
		Pass {
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_fft i) : SV_Target {
				float4 bf = bfLookup(i.uv.y);
				float4 A = tex2D(_MainTex, float2(i.uv.x, bf.x));
				float4 B = tex2D(_MainTex, float2(i.uv.x, bf.y));
				Combine1(A, B, bf.zw);
				return float4(A.xy, 0, 0);
			}
			ENDCG
		}
		// pass 2: hFFT2 水平方向双通道
		Pass {
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_fft i) : SV_Target {
				float4 bf = bfLookup(i.uv.x);
				float4 A = tex2D(_MainTex, float2(bf.x, i.uv.y));
				float4 B = tex2D(_MainTex, float2(bf.y, i.uv.y));
				Combine2(A, B, bf.zw);
				return A;
			}
			ENDCG
		}
		// pass 3: vFFT2 垂直方向双通道
		Pass {
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_fft i) : SV_Target {
				float4 bf = bfLookup(i.uv.y);
				float4 A = tex2D(_MainTex, float2(i.uv.x, bf.x));
				float4 B = tex2D(_MainTex, float2(i.uv.x, bf.y));
				Combine2(A, B, bf.zw);
				return A;
			}
			ENDCG
		}
		// pass 4: vFFT1r 垂直方向单通道，输出实部
		Pass {
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_fft i) : SV_Target {
				float4 bf = bfLookup(i.uv.y);
				float4 A = tex2D(_MainTex, float2(i.uv.x, bf.x));
				float4 B = tex2D(_MainTex, float2(i.uv.x, bf.y));
				Combine1(A, B, bf.zw);
				return float4(A.x, 0, 0, 0);
			}
			ENDCG
		}
		// pass 5: vFFT2r 垂直方向双通道，输出两路实部
		Pass {
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_fft i) : SV_Target {
				float4 bf = bfLookup(i.uv.y);
				float4 A = tex2D(_MainTex, float2(i.uv.x, bf.x));
				float4 B = tex2D(_MainTex, float2(i.uv.x, bf.y));
				Combine2(A, B, bf.zw);
				return float4(A.x, A.z, 0, 0);
			}
			ENDCG
		}
	}
}