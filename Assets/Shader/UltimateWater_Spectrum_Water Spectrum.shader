Shader "UltimateWater/Spectrum/Water Spectrum" {
	Properties {
		_MainTex ("", 2D) = "" {}
		_TileSizeLookup ("", 2D) = "" {}
		_Gravity ("", Float) = 9.81
		_PlaneSizeInv ("", Float) = 0.01
		_TargetResolution ("", Vector) = (256,256,256,256)
		_LoopDuration ("", Float) = 10
	}
	// 直译自 Raft 原版 DXBC (SM4/SM5) 的全部 7 个 pass，支持 _LOOPING 变体。
	CGINCLUDE
	#include "UnityCG.cginc"

	sampler2D _MainTex;
	sampler2D _TileSizeLookup;
	float4 _MainTex_TexelSize;
	float _Gravity;
	float _RenderTime;
	float _Weight;
	float _Directionality;
	float _LoopDuration;
	float4 _TargetResolution;
	float4 _WindDirection;
	// 注意：_WeatherSystemOffset 在原版 cb 里位于 slot5.yzw，这里按语义直接取 xyz 使用。
	float4 _WeatherSystemOffset;
	float4 _WeatherSystemRadius;

	struct appdata_sp {
		float4 vertex : POSITION;
		float2 uv : TEXCOORD0;
	};
	struct v2f_sp {
		float4 pos : SV_POSITION;
		float4 tc : TEXCOORD0; // xy = 2*(uv + 0.5*texel), zw = uv
	};
	struct v2f_sp4 {
		float4 pos : SV_POSITION;
		float2 uv : TEXCOORD0;
	};

	v2f_sp vert_sp(appdata_sp v) {
		v2f_sp o;
		o.pos = UnityObjectToClipPos(v.vertex);
		float2 uv = v.uv;
		float2 c = uv + 0.5 * _MainTex_TexelSize.xy;
		o.tc = float4(c.x * 2.0, c.y * 2.0, uv.x, uv.y);
		return o;
	}
	v2f_sp4 vert_plain(appdata_sp v) {
		v2f_sp4 o;
		o.pos = UnityObjectToClipPos(v.vertex);
		o.uv = v.uv;
		return o;
	}

	float2 sp_corner(float2 uv) {
		return float2(uv.x >= 0.5 ? 1.0 : 0.0, uv.y >= 0.5 ? 1.0 : 0.0);
	}

	// 周期折叠相位（_LOOPING 变体的量化）；返回 -1 表示该点被跳过
	float sp_phase(float phase) {
	#ifdef _LOOPING
		float step = 6.2831855 / _LoopDuration;
		float q = round(phase / step) * step;
		if (q == 0.0) return -1.0;
		return q;
	#else
		return phase;
	#endif
	}

	// 公共：平铺 LUT 查找 + 周期回绕后的频谱采样点
	float4 sp_lut(float2 uv) {
		float2 corner = sp_corner(uv);
		float4 lut = tex2D(_TileSizeLookup, corner);
		lut.z *= _TargetResolution.x;
		lut.w *= _TargetResolution.y;
		return lut;
	}
	// uv 回绕：返回 0/1 标志写入 cornerOut，主采样坐标写入 suv
	float2 sp_wrap(float2 uv, float4 lut, out float2 cornerOut, out float2 suv) {
		cornerOut = sp_corner(uv);
		suv = lut.xy + uv + _MainTex_TexelSize.xy;
		float2 fl = floor(suv * 2.0);
		return float2(cornerOut.x != fl.x ? uv.x : suv.x, cornerOut.y != fl.y ? uv.y : suv.y);
	}
	// 旋转角速度：angle = sqrt(|k| * g) * t，|k| = length(k)
	float sp_angle(float4 tc, float2 tileRes) {
		float2 k = (frac(tc.xy + 0.5) - 0.5) * tileRes * 6.2831855;
		float len = sqrt(dot(k, k));
		return sqrt(len * _Gravity) * _RenderTime;
	}
	float2 sp_wavevec(float4 tc, float2 tileRes) {
		return (frac(tc.xy + 0.5) - 0.5) * tileRes * 6.2831855;
	}
	ENDCG

	SubShader {
		Tags { "RenderType"="Opaque" "Queue"="Geometry" }
		LOD 100
		Cull Off
		ZTest Always
		ZWrite Off
		Blend Off

		// ---- pass 0: Spectrum ----
		Pass {
			CGPROGRAM
			#pragma vertex vert_sp
			#pragma fragment frag
			#pragma target 3.5
			#pragma multi_compile_local _ _LOOPING
			float4 frag(v2f_sp i) : SV_Target {
				float2 uv = i.tc.zw;
				float4 lut = sp_lut(uv);
				float2 corner;
				float2 suv;
				float2 useUV = sp_wrap(uv, lut, corner, suv);
				float4 s1 = tex2D(_MainTex, useUV);
				float4 s2 = tex2D(_MainTex, uv);
				float2 sum = s1.xy + s2.xy;
				float ang = sp_angle(i.tc, lut.zw);
			#ifdef _LOOPING
				float step = 6.2831855 / _LoopDuration;
				float q = round(ang / step) * step;
				if (q == 0.0) return float4(0, 0, 0, 1);
				ang = q;
			#endif
				float sa, ca;
				sincos(ang, sa, ca);
				float A = sum.x * ca + sum.y * sa;
				float B = sum.x * sa + sum.y * ca;
				return float4(A, B, 0, 1);
			}
			ENDCG
		}

		// ---- pass 1: Animate Normal ----
		Pass {
			CGPROGRAM
			#pragma vertex vert_sp
			#pragma fragment frag
			#pragma target 3.5
			#pragma multi_compile_local _ _LOOPING
			float4 frag(v2f_sp i) : SV_Target {
				float2 uv = i.tc.zw;
				float4 lut = sp_lut(uv);
				lut.zw = lut.z * _TargetResolution.xy; // 原版 pass1 只用 lut.z 乘两个目标分辨率
				float2 corner;
				float2 suv;
				float2 useUV = sp_wrap(uv, lut, corner, suv);
				float4 s1 = tex2D(_MainTex, useUV);
				float4 s2 = tex2D(_MainTex, uv);
				float2 sum = s1.xy + s2.xy;
				float2 k = sp_wavevec(i.tc, lut.zw);
				float len = sqrt(dot(k, k));
				float ang = sqrt(len * _Gravity) * _RenderTime;
			#ifdef _LOOPING
				float step = 6.2831855 / _LoopDuration;
				float q = round(ang / step) * step;
				if (q == 0.0) return float4(0, 0, 0, 1);
				ang = q;
			#endif
				float sa, ca;
				sincos(ang, sa, ca);
				float A = sum.x * sa + sum.y * ca;
				float B = sum.x * ca + sum.y * sa;
				return float4(k.x * A, k.x * B, k.y * A, k.y * B);
			}
			ENDCG
		}

		// ---- pass 2: Spectrumx3 (3 个 render target) ----
		Pass {
			CGPROGRAM
			#pragma vertex vert_sp
			#pragma fragment frag
			#pragma target 3.5
			#pragma multi_compile_local _ _LOOPING
			struct f2 {
				float4 o0 : SV_Target0;
				float4 o1 : SV_Target1;
				float4 o2 : SV_Target2;
			};
			f2 frag(v2f_sp i) {
				f2 o;
				float2 uv = i.tc.zw;
				float4 lut = sp_lut(uv);
				float2 corner;
				float2 suv;
				float2 useUV = sp_wrap(uv, lut, corner, suv);
				float4 s1 = tex2D(_MainTex, useUV);
				float4 s2 = tex2D(_MainTex, uv);
				float2 sum = s1.xy + s2.xy;
				float2 k = sp_wavevec(i.tc, lut.zw);
				float len = sqrt(dot(k, k));
				float ang = sqrt(len * _Gravity) * _RenderTime;
			#ifdef _LOOPING
				float step = 6.2831855 / _LoopDuration;
				float q = round(ang / step) * step;
				if (q == 0.0) { o.o0 = o.o1 = o.o2 = float4(0, 0, 0, 1); return o; }
				ang = q;
			#endif
				float2 kn = len > 0.0 ? k / len : float2(0, 0);
				float sa, ca;
				sincos(ang, sa, ca);
				float C = sum.x * ca + sum.y * sa;
				float D = sum.x * sa + sum.y * ca;
				o.o0 = float4(C, D, 1, 1);
				o.o1 = float4(k.x * D, k.x * C, k.y * D, k.y * C);
				float2 f = frac(uv);
				float2 dir = (length(f) < 0.0002) ? float2(0.707107, 0.707107) : kn;
				o.o2 = float4(dir.x * D, dir.x * C, dir.y * D, dir.y * C);
				return o;
			}
			ENDCG
		}

		// ---- pass 3: Directional Spectrum (Simple) ----
		Pass {
			CGPROGRAM
			#pragma vertex vert_sp
			#pragma fragment frag
			#pragma target 3.5
			#pragma multi_compile_local _ _LOOPING
			float4 frag(v2f_sp i) : SV_Target {
				float2 uv = i.tc.zw;
				float4 lut = sp_lut(uv);
				float2 k = sp_wavevec(i.tc, lut.zw);
				float len = sqrt(dot(k, k));
				float2 dir = len > 0.0 ? k / len : float2(0, 0);
				float2 f = frac(i.tc.xy);
				if (length(f) < 0.0002) dir = _WindDirection.xy;
				float dw = dot(_WindDirection.xy, dir);
				float amp = sqrt(max(tex2D(_MainTex, uv).z * (dot(dir, dir) - 1.0) + 1.0, 0.0));
				if (dw < 0.0) amp *= _Directionality;
				float4 s = tex2D(_MainTex, uv);
				return float4(amp * s.xy, 0, 1);
			}
			ENDCG
		}

		// ---- pass 4: Add Spectrum ----
		Pass {
			CGPROGRAM
			#pragma vertex vert_plain
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_sp4 i) : SV_Target {
				return tex2D(_MainTex, i.uv) * _Weight;
			}
			ENDCG
		}

		// ---- pass 5: Animate Displacements (2 个 render target) ----
		Pass {
			CGPROGRAM
			#pragma vertex vert_sp
			#pragma fragment frag
			#pragma target 3.5
			#pragma multi_compile_local _ _LOOPING
			struct f2 {
				float4 o0 : SV_Target0;
				float4 o1 : SV_Target1;
			};
			f2 frag(v2f_sp i) {
				f2 o;
				float2 uv = i.tc.zw;
				float4 lut = sp_lut(uv);
				float2 corner;
				float2 suv;
				float2 useUV = sp_wrap(uv, lut, corner, suv);
				float4 s1 = tex2D(_MainTex, useUV);
				float4 s2 = tex2D(_MainTex, uv);
				float2 sum = s1.xy + s2.xy;
				float2 k = sp_wavevec(i.tc, lut.zw);
				float len = sqrt(dot(k, k));
				float ang = sqrt(len * _Gravity) * _RenderTime;
			#ifdef _LOOPING
				float step = 6.2831855 / _LoopDuration;
				float q = round(ang / step) * step;
				if (q == 0.0) { o.o0 = o.o1 = float4(0, 0, 0, 1); return o; }
				ang = q;
			#endif
				float2 kn = len > 0.0 ? k / len : float2(0, 0);
				float sa, ca;
				sincos(ang, sa, ca);
				float A = sum.x * ca + sum.y * sa;
				float B = sum.x * sa + sum.y * ca;
				o.o0 = float4(A, B, 1, 1);
				float2 f = frac(uv);
				float2 dir = (length(f) < 0.0002) ? float2(0.707107, 0.707107) : kn;
				o.o1 = float4(dir.x * B, dir.x * A, dir.y * B, dir.y * A);
				return o;
			}
			ENDCG
		}

		// ---- pass 6: Directional Spectrum (Complex) ----
		Pass {
			CGPROGRAM
			#pragma vertex vert_sp
			#pragma fragment frag
			#pragma target 3.5
			float4 frag(v2f_sp i) : SV_Target {
				float2 uv = i.tc.zw;
				if (length(frac(uv)) < 0.0002) return float4(0, 0, 0, 1);
				float4 lut = sp_lut(uv);
				float2 k = sp_wavevec(i.tc, lut.zw);
				float kk = dot(k, k);
				k *= rsqrt(kk);
				float2 os2 = _WeatherSystemOffset.xy;
				float2 q = k * os2 * (-2.0);
				float b2 = q.x + q.y;
				float disc = 4.0 * (dot(os2, os2) + _WeatherSystemRadius.y) + b2 * b2;
				if (disc < 0.0) return float4(0, 0, 0, 1);
				float tt = b2 + sqrt(disc);
				if (tt > 0.0) return float4(0, 0, 0, 1);
				float4 s = tex2D(_MainTex, uv);
				float dw = dot(_WindDirection.xy, k);
				float S = sqrt(max(s.z * (dw * dw - 1.0) + 1.0, 0.0000001));
				if (dw < 0.0) S *= _Directionality;
				// 天气系统衰减项
				float w = _WeatherSystemOffset.z * 4.54545e-05;
				float e1 = exp(log(max(w, 1e-20)) * 0.4);
				float w_ = exp(e1 * 1.4427);
				float sum = exp(e1) + w_;
				float inv = 1.0 / sum;
				float j = pow(max(inv * sum, 0.0000001), -0.75) * 0.06;
				j = j * j * _Gravity;
				float klen = sqrt(kk);
				float t2 = tt * 0.5;
				float2 dxy = k * tt;
				float radf = length(dxy) / _WeatherSystemRadius.x;
				float mn = min(t2, t2);
				float prod = t2 * t2;
				float bias = (0.0 >= prod) ? -0.0 : -(mn * 1e-06);
				float scl = klen / j;
				float fall = exp(scl * scl * bias * 1.4427);
				float2 res = radf * fall * (S * s.xy);
				return float4(res * _Weight, 0, 1);
			}
			ENDCG
		}
	}
	Fallback Off
}