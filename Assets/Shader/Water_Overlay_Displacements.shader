Shader "Water/Overlay/Displacements" {
	Properties {
		_SimulationMatrix ("Simulation Matrix", 2D) = "black" {}
		_Amplitude ("Amplitude", Float) = 1
		_Spread ("Spread", Float) = 0.01
		_Multiplier ("Multiplier", Float) = 2
		[MaterialToggle] _Fadeout ("Fadeout", Float) = 0
		_FadePower ("Fade power", Float) = 2
	}
	SubShader {
		Tags { "RenderType"="Opaque"  }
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
			Cull Back
			ZTest LEqual
			ZWrite On
			Lighting Off
			Blend One One
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _SimulationMatrix;
			#define _T0 _SimulationMatrix
			float _Amplitude;
			float _FadePower;
			float _Fadeout;
			float _Multiplier;
			float _Spread;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : COLOR;
				float4 f2 : TEXCOORD0;
				float4 f3 : TEXCOORD1;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
			};
			struct f_out {
				float4 c0 : SV_Target0;
				float4 c1 : SV_Target1;
				float4 c2 : SV_Target2;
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
				float oDepth = 0;
				float4 cb0[5];
				float4 cb1[21];
				v0 = input.f0;
				v1 = input.f1;
				v2 = input.f2;
				v3 = input.f3;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[0] = colOf(unity_ObjectToWorld, 0);
				    cb0[1] = colOf(unity_ObjectToWorld, 1);
				    cb0[2] = colOf(unity_ObjectToWorld, 2);
				    cb0[3] = colOf(unity_ObjectToWorld, 3);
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
				    cb1[17] = colOf(unity_MatrixVP, 0);
				    cb1[18] = colOf(unity_MatrixVP, 1);
				    cb1[19] = colOf(unity_MatrixVP, 2);
				    cb1[20] = colOf(unity_MatrixVP, 3);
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
				do {
				r0 = (v0.yyyy * cb0[1]);
				r0 = mad(cb0[0], v0.xxxx, r0);
				r0 = mad(cb0[2], v0.zzzz, r0);
				r0 = (r0 + cb0[3]);
				r1 = (r0.yyyy * cb1[18]);
				r1 = mad(cb1[17], r0.xxxx, r1);
				r1 = mad(cb1[19], r0.zzzz, r1);
				o0 = mad(cb1[20], r0.wwww, r1);
				float4 _t0 = v2.xyxx;
				o1.x = _t0.x;
				o1.y = _t0.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				return o;
			}
			f_out frag(p_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 r4 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float4 o2 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[5];
				float4 cb1[21];
				v0 = input.pos;
				v1 = input.p1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(_Amplitude, _Spread, _Multiplier, _Fadeout);
				    cb0[4] = float4(_FadePower, 0.0, 0.0, 0.0);
				do {
				float4 _t0 = (v1.xyxx + float4(asfloat(0xbf000000u), asfloat(0xbf000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t0.x;
				r0.y = _t0.y;
				float4 _t1 = float4(((r0.xyxx.x * r0.xyxx.x) + (r0.xyxx.y * r0.xyxx.y)), ((r0.xyxx.x * r0.xyxx.x) + (r0.xyxx.y * r0.xyxx.y)), ((r0.xyxx.x * r0.xyxx.x) + (r0.xyxx.y * r0.xyxx.y)), ((r0.xyxx.x * r0.xyxx.x) + (r0.xyxx.y * r0.xyxx.y)));
				r0.x = _t1.x;
				float4 _t2 = sqrt(r0.xxxx);
				r0.x = _t2.x;
				float4 _t3 = (r0.xxxx + r0.xxxx);
				r0.x = _t3.x;
				float4 _t4 = min(r0.xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t4.x;
				float4 _t5 = log(r0.xxxx);
				r0.x = _t5.x;
				float4 _t6 = (r0.xxxx * cb0[4].xxxx);
				r0.x = _t6.x;
				float4 _t7 = exp(r0.xxxx);
				r0.x = _t7.x;
				float4 _t8 = (r0.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t8.x;
				r1 = tex2D(_T0, (v1.xyxx).xy);
				float4 _t9 = (r1.xxxx * cb0[3].xxxx);
				r1.y = _t9.x;
				float4 _t10 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				r1.x = _t10.x;
				r1.z = _t10.y;
				r1.w = _t10.z;
				r2 = (r0.xxxx * r1.wyww);
				float4 _t11 = _cmpne(float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb0[3].wwww);
				r0.y = _t11.x;
				o0 = _movc(r0.yyyy, r2, r1);
				float4 _t12 = cb0[3].yyyy;
				r1.y = _t12.x;
				float4 _t13 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				r1.x = _t13.x;
				r1.z = _t13.y;
				r2 = (r1.yxxy + v1.xyxy);
				r3 = tex2D(_T0, (r2.xyxx).xy);
				r2 = tex2D(_T0, (r2.zwzz).xy);
				float4 _t14 = cb0[3].yyyy;
				r1.w = _t14.x;
				r1 = (r1.wzzw + v1.xyxy);
				r4 = tex2D(_T0, (r1.xyxx).xy);
				r1 = tex2D(_T0, (r1.zwzz).xy);
				float4 _t15 = (r2.xxxx + r1.xxxx);
				r1.y = _t15.x;
				float4 _t16 = (r3.xxxx + r4.xxxx);
				r1.x = _t16.x;
				float4 _t17 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				r1.z = _t17.x;
				r1.w = _t17.y;
				r1 = (r1 * cb0[3].zzzz);
				r2 = (r0.xxxx * r1.xyww);
				o1 = _movc(r0.yyyy, r2, r1);
				o2 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				_retFlag = true; break;
				} while (false);
				f_out o;
				o.c0 = o0;
				o.c1 = o1;
				o.c2 = o2;
				return o;
			}
			ENDCG
		}
	}
	Fallback Off
}
