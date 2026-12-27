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
	SubShader {
		Tags { "RenderType"="Transparent" "IGNOREPROJECTOR"="true" "PreviewType"="Plane" "QUEUE"="Transparent" }
		LOD 100
		CGINCLUDE
			#include "UnityCG.cginc"
			float4 colOf(float4x4 m, int c) { return float4(m[0][c], m[1][c], m[2][c], m[3][c]); }

float4 _bitand(float4 a, float4 b){ uint4 ua=asuint(a), ub=asuint(b); uint4 ah=ua>>1, bh=ub>>1; return asfloat(((ah+bh)-(ah^bh)) + (ua-(ah<<1))*(ub-(bh<<1))); }
float4 _bitor(float4 a, float4 b){ uint4 ua=asuint(a), ub=asuint(b); uint4 ah=ua>>1, bh=ub>>1; uint4 m=((ah+bh)-(ah^bh)) + (ua-(ah<<1))*(ub-(bh<<1)); return asfloat((ua^ub)+m); }
float4 _bitxor(float4 a, float4 b){ return asfloat(asuint(a) ^ asuint(b)); }
float4 _bitnot(float4 a){ return asfloat(asuint(a) ^ 0xFFFFFFFFu); }
int4 _toI(float4 x){ return (int4)((int)x.x, (int)x.y, (int)x.z, (int)x.w); }
float4 _fromI(int4 x){ return (float4)((float)x.x, (float)x.y, (float)x.z, (float)x.w); }
float4 _cmplt(float4 a, float4 b){ return float4((a.x<b.x)?asfloat(0xFFFFFFFFu):0.0, (a.y<b.y)?asfloat(0xFFFFFFFFu):0.0, (a.z<b.z)?asfloat(0xFFFFFFFFu):0.0, (a.w<b.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _cmpge(float4 a, float4 b){ return float4((a.x>=b.x)?asfloat(0xFFFFFFFFu):0.0, (a.y>=b.y)?asfloat(0xFFFFFFFFu):0.0, (a.z>=b.z)?asfloat(0xFFFFFFFFu):0.0, (a.w>=b.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _cmpgt(float4 a, float4 b){ return float4((a.x>b.x)?asfloat(0xFFFFFFFFu):0.0, (a.y>b.y)?asfloat(0xFFFFFFFFu):0.0, (a.z>b.z)?asfloat(0xFFFFFFFFu):0.0, (a.w>b.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _cmple(float4 a, float4 b){ return float4((a.x<=b.x)?asfloat(0xFFFFFFFFu):0.0, (a.y<=b.y)?asfloat(0xFFFFFFFFu):0.0, (a.z<=b.z)?asfloat(0xFFFFFFFFu):0.0, (a.w<=b.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _cmpeq(float4 a, float4 b){ return float4((a.x==b.x)?asfloat(0xFFFFFFFFu):0.0, (a.y==b.y)?asfloat(0xFFFFFFFFu):0.0, (a.z==b.z)?asfloat(0xFFFFFFFFu):0.0, (a.w==b.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _cmpne(float4 a, float4 b){ return float4((a.x!=b.x)?asfloat(0xFFFFFFFFu):0.0, (a.y!=b.y)?asfloat(0xFFFFFFFFu):0.0, (a.z!=b.z)?asfloat(0xFFFFFFFFu):0.0, (a.w!=b.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _icmplt(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return float4((x.x<y.x)?asfloat(0xFFFFFFFFu):0.0, (x.y<y.y)?asfloat(0xFFFFFFFFu):0.0, (x.z<y.z)?asfloat(0xFFFFFFFFu):0.0, (x.w<y.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _icmpge(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return float4((x.x>=y.x)?asfloat(0xFFFFFFFFu):0.0, (x.y>=y.y)?asfloat(0xFFFFFFFFu):0.0, (x.z>=y.z)?asfloat(0xFFFFFFFFu):0.0, (x.w>=y.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _icmpeq(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return float4((x.x==y.x)?asfloat(0xFFFFFFFFu):0.0, (x.y==y.y)?asfloat(0xFFFFFFFFu):0.0, (x.z==y.z)?asfloat(0xFFFFFFFFu):0.0, (x.w==y.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _icmpne(float4 a, float4 b){ int4 x=_toI(a), y=_toI(b); return float4((x.x!=y.x)?asfloat(0xFFFFFFFFu):0.0, (x.y!=y.y)?asfloat(0xFFFFFFFFu):0.0, (x.z!=y.z)?asfloat(0xFFFFFFFFu):0.0, (x.w!=y.w)?asfloat(0xFFFFFFFFu):0.0); }
float4 _frc(float4 a){ return frac(a); }
float4 _movc(float4 c, float4 a, float4 b){ return float4(c.x!=0?a.x:b.x, c.y!=0?a.y:b.y, c.z!=0?a.z:b.z, c.w!=0?a.w:b.w); }

		ENDCG
		Pass {
			Cull Off
			ZTest LEqual
			ZWrite Off
			Lighting Off
			Blend SrcAlpha OneMinusSrcAlpha
			ColorMask RGB
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _UnboundT0;
			#define _T0 _UnboundT0
			sampler2D _UnboundT1;
			#define _T1 _UnboundT1
			float _AlphaMultiplier;
			float _Distance;
			float _Falloff;
			float _Intensity;
			float _OpacityClamp;
			float _TransitionDistance;
			float _Turbulence_Tiling;
			float _UV_Slide1;
			float _UV_Slide2;
						float4 _LightColor0;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : COLOR;
				float4 o2 : TEXCOORD0;
				float4 o3 : TEXCOORD3;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : COLOR;
				float4 f2 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : COLOR;
				float4 p2 : TEXCOORD0;
				float4 p3 : TEXCOORD3;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float4 o2 = float4(0,0,0,0);
				float4 o3 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[9];
				float4 cb1[21];
				v0 = input.f0;
				v1 = input.f1;
				v2 = input.f2;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[4] = float4(0,0,0,0);
				    cb1[5] = float4(0,0,0,0);
				    cb1[6] = float4(0,0,0,0);
				    cb1[7] = float4(0,0,0,0);
				    cb1[8] = float4(0,0,0,0);
				    cb1[9] = float4(0,0,0,0);
				    cb1[10] = float4(0,0,0,0);
				    cb1[11] = float4(0,0,0,0);
				    cb1[12] = float4(0,0,0,0);
				    cb1[13] = float4(0,0,0,0);
				    cb1[14] = float4(0,0,0,0);
				    cb1[15] = float4(0,0,0,0);
				    cb1[16] = float4(0,0,0,0);
				    cb1[17] = float4(0,0,0,0);
				    cb1[18] = float4(0,0,0,0);
				    cb1[19] = float4(0,0,0,0);
				    cb1[20] = float4(0,0,0,0);
				    cb1[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[11] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[12] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[16] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[17] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[18] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[19] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[20] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb0[1]);
				r0 = mad(cb0[0], v0.xxxx, r0);
				r0 = mad(cb0[2], v0.zzzz, r0);
				r0 = (r0 + cb0[3]);
				r1 = (r0.yyyy * cb1[18]);
				r1 = mad(cb1[17], r0.xxxx, r1);
				r1 = mad(cb1[19], r0.zzzz, r1);
				o0 = mad(cb1[20], r0.wwww, r1);
				o1 = v1;
				o2 = v2;
				float4 _t0 = (v0.yyyy * cb0[1].xyzx);
				r0.x = _t0.x;
				r0.y = _t0.y;
				r0.z = _t0.z;
				float4 _t1 = mad(cb0[0].xyzx, v0.xxxx, r0.xyzx);
				r0.x = _t1.x;
				r0.y = _t1.y;
				r0.z = _t1.z;
				float4 _t2 = mad(cb0[2].xyzx, v0.zzzz, r0.xyzx);
				r0.x = _t2.x;
				r0.y = _t2.y;
				r0.z = _t2.z;
				float4 _t3 = mad(cb0[3].xyzx, v0.wwww, r0.xyzx);
				o3.x = _t3.x;
				o3.y = _t3.y;
				o3.z = _t3.z;
				float4 _t4 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				o3.w = _t4.x;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				o.o2 = o2;
				o.o3 = o3;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[9];
				float4 cb1[21];
				v0 = input.pos;
				v1 = input.p1;
				v2 = input.p2;
				v3 = input.p3;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[6] = float4(0,0,0,0);
				    cb0[7] = float4(0,0,0,0);
				    cb0[8] = float4(0,0,0,0);
				    cb0[0] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[6] = float4(0.0, _Distance, _Turbulence_Tiling, _Intensity);
				    cb0[7] = float4(_UV_Slide1, _UV_Slide2, _AlphaMultiplier, _TransitionDistance);
				    cb0[8] = float4(_Falloff, _OpacityClamp, 0.0, 0.0);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[4] = float4(0,0,0,0);
				    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
				    cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
				do {
				float4 _t0 = (v3.xyzx + cb1[4].xyzx);
				r0.x = _t0.x;
				r0.y = _t0.y;
				r0.z = _t0.z;
				float4 _t1 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r0.x = _t1.x;
				float4 _t2 = sqrt(r0.xxxx);
				r0.x = _t2.x;
				float4 _t3 = (r0.xxxx / cb0[7].wwww);
				r0.x = _t3.x;
				float4 _t4 = log(r0.xxxx);
				r0.x = _t4.x;
				float4 _t5 = (r0.xxxx * cb0[8].xxxx);
				r0.x = _t5.x;
				float4 _t6 = exp(r0.xxxx);
				r0.x = _t6.x;
				float4 _t7 = min(r0.xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t7.x;
				float4 _t8 = (r0.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t8.x;
				float4 _t9 = (cb0[6].yyyy * cb1[0].yyyy);
				r0.y = _t9.x;
				float4 _t10 = (v2.xxxy * cb0[6].zzzz);
				r0.z = _t10.x;
				r0.w = _t10.y;
				float4 _t11 = mad(r0.yyyy, float4(asfloat(0x00000000u), asfloat(0x3e4ccccdu), asfloat(0xbf19999au), asfloat(0x00000000u)), r0.zzwz);
				r0.y = _t11.x;
				r0.z = _t11.y;
				r1 = tex2D(_T0, (r0.yzyy).xy);
				float4 _t12 = mad(r1.xxyx, cb0[6].wwww, v2.xxyx);
				r0.y = _t12.x;
				r0.z = _t12.y;
				float4 _t13 = (r0.yyzy + cb0[7].xxyx);
				r0.y = _t13.x;
				r0.z = _t13.y;
				r1 = tex2D(_T1, (r0.yzyy).xy);
				float4 _t14 = (r1.wwww * cb0[7].zzzz);
				r0.y = _t14.x;
				float4 _t15 = (r0.xxxx * r0.yyyy);
				r0.x = _t15.x;
				float4 _t16 = (cb0[0].yyyy + cb0[0].xxxx);
				r0.y = _t16.x;
				float4 _t17 = (r0.yyyy + cb0[0].zzzz);
				r0.y = _t17.x;
				float4 _t18 = (r0.yyyy * float4(asfloat(0x3eaaaaabu), asfloat(0x3eaaaaabu), asfloat(0x3eaaaaabu), asfloat(0x3eaaaaabu)));
				r0.y = _t18.x;
				float4 _t19 = max(r0.yyyy, cb0[8].yyyy);
				r0.y = _t19.x;
				float4 _t20 = min(r0.yyyy, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.y = _t20.x;
				float4 _t21 = (r0.yyyy * r0.xxxx);
				r1.w = _t21.x;
				o0 = (r1 * v1);
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
