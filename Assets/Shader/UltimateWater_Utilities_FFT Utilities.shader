Shader "UltimateWater/Utilities/FFT Utilities" {
	Properties {
		_MainTex ("", 2D) = "" {}
		_ColorMask ("", Float) = 1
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
			Cull Off
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _MainTex;
			#define _T0 _MainTex
			sampler2D _SecondTex;
			#define _T1 _SecondTex
			float _Intensity1;
			float _Intensity2;
			float _MainTex_Texel_Size;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD1;
				float4 o2 : TEXCOORD3;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD1;
				float4 p2 : TEXCOORD3;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float4 o2 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[5];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.f0;
				v1 = input.f1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(_MainTex_Texel_Size, 0.0, 0.0, 0.0);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[0] = colOf(unity_ObjectToWorld, 0);
				    cb1[1] = colOf(unity_ObjectToWorld, 1);
				    cb1[2] = colOf(unity_ObjectToWorld, 2);
				    cb1[3] = colOf(unity_ObjectToWorld, 3);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[7] = float4(0,0,0,0);
				    cb2[8] = float4(0,0,0,0);
				    cb2[9] = float4(0,0,0,0);
				    cb2[10] = float4(0,0,0,0);
				    cb2[11] = float4(0,0,0,0);
				    cb2[12] = float4(0,0,0,0);
				    cb2[13] = float4(0,0,0,0);
				    cb2[14] = float4(0,0,0,0);
				    cb2[15] = float4(0,0,0,0);
				    cb2[16] = float4(0,0,0,0);
				    cb2[17] = float4(0,0,0,0);
				    cb2[18] = float4(0,0,0,0);
				    cb2[19] = float4(0,0,0,0);
				    cb2[20] = float4(0,0,0,0);
				    cb2[17] = colOf(unity_MatrixVP, 0);
				    cb2[18] = colOf(unity_MatrixVP, 1);
				    cb2[19] = colOf(unity_MatrixVP, 2);
				    cb2[20] = colOf(unity_MatrixVP, 3);
				    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[12] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb1[1]);
				r0 = mad(cb1[0], v0.xxxx, r0);
				r0 = mad(cb1[2], v0.zzzz, r0);
				r0 = (r0 + cb1[3]);
				r1 = (r0.yyyy * cb2[18]);
				r1 = mad(cb2[17], r0.xxxx, r1);
				r1 = mad(cb2[19], r0.zzzz, r1);
				o0 = mad(cb2[20], r0.wwww, r1);
				float4 _t0 = cb0[2].xxxx;
				r0.x = _t0.x;
				r0.w = _t0.y;
				float4 _t1 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				r0.y = _t1.x;
				r0.z = _t1.y;
				o1 = (r0.wzzw + v1.xyxy);
				o2 = (r0 + v1.xyxy);
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				o.o1 = o1;
				o.o2 = o2;
				o.o2 = o2;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[5];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.pos;
				v1 = input.p1;
				v1 = input.p1;
				v2 = input.p2;
				v2 = input.p2;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(_Intensity1, _Intensity2, 0.0, 0.0);
				do {
				r0 = tex2D(_T0, (v1.xyxx).xy);
				r1 = tex2D(_T0, (v2.xyxx).xy);
				float4 _t0 = (r0.yyyy + r1.yyyy);
				r0.x = _t0.x;
				r1 = tex2D(_T0, (v1.zwzz).xy);
				r2 = tex2D(_T0, (v2.zwzz).xy);
				float4 _t1 = (r1.yyyy + r2.yyyy);
				r0.y = _t1.x;
				float4 _t2 = (r0.xyxx * cb0[4].xxxx);
				o0.x = _t2.x;
				o0.y = _t2.y;
				r0 = tex2D(_T1, (v1.xyxx).xy);
				r1 = tex2D(_T1, (v2.xyxx).xy);
				float4 _t3 = (r0.yyyy + r1.yyyy);
				r0.z = _t3.x;
				r1 = tex2D(_T1, (v1.zwzz).xy);
				r2 = tex2D(_T1, (v2.zwzz).xy);
				float4 _t4 = (r1.yyyy + r2.yyyy);
				r0.w = _t4.x;
				float4 _t5 = (r0.zzzw * cb0[4].yyyy);
				o0.z = _t5.x;
				o0.w = _t5.y;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Off
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			ColorMask RGB
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _HeightTex;
			#define _T0 _HeightTex
			sampler2D _DisplacementTex;
			#define _T1 _DisplacementTex
			float _HorizontalDisplacementScale;
			float4 _Offset;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[6];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.f0;
				v1 = input.f1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(_Offset.x, _Offset.y, _Offset.z, _Offset.w);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[0] = colOf(unity_ObjectToWorld, 0);
				    cb1[1] = colOf(unity_ObjectToWorld, 1);
				    cb1[2] = colOf(unity_ObjectToWorld, 2);
				    cb1[3] = colOf(unity_ObjectToWorld, 3);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[7] = float4(0,0,0,0);
				    cb2[8] = float4(0,0,0,0);
				    cb2[9] = float4(0,0,0,0);
				    cb2[10] = float4(0,0,0,0);
				    cb2[11] = float4(0,0,0,0);
				    cb2[12] = float4(0,0,0,0);
				    cb2[13] = float4(0,0,0,0);
				    cb2[14] = float4(0,0,0,0);
				    cb2[15] = float4(0,0,0,0);
				    cb2[16] = float4(0,0,0,0);
				    cb2[17] = float4(0,0,0,0);
				    cb2[18] = float4(0,0,0,0);
				    cb2[19] = float4(0,0,0,0);
				    cb2[20] = float4(0,0,0,0);
				    cb2[17] = colOf(unity_MatrixVP, 0);
				    cb2[18] = colOf(unity_MatrixVP, 1);
				    cb2[19] = colOf(unity_MatrixVP, 2);
				    cb2[20] = colOf(unity_MatrixVP, 3);
				    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[12] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb1[1]);
				r0 = mad(cb1[0], v0.xxxx, r0);
				r0 = mad(cb1[2], v0.zzzz, r0);
				r0 = (r0 + cb1[3]);
				r1 = (r0.yyyy * cb2[18]);
				r1 = mad(cb2[17], r0.xxxx, r1);
				r1 = mad(cb2[19], r0.zzzz, r1);
				o0 = mad(cb2[20], r0.wwww, r1);
				float4 _t0 = mad(v1.xyxx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb0[3].xyxx);
				o1.x = _t0.x;
				o1.y = _t0.y;
				float4 _t1 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				o1.z = _t1.x;
				o1.w = _t1.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[6];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.pos;
				v1 = input.p1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, _HorizontalDisplacementScale, 0.0);
				do {
				r0 = tex2D(_T1, (v1.xyxx).xy);
				float4 _t0 = (r0.xxyx * cb0[5].zzzz);
				o0.x = _t0.x;
				o0.z = _t0.y;
				r0 = tex2D(_T0, (v1.xyxx).xy);
				float4 _t1 = r0.xxxx;
				o0.y = _t1.x;
				float4 _t2 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				o0.w = _t2.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Off
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			ColorMask RB
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _HeightTex;
			#define _T0 _HeightTex
			sampler2D _DisplacementTex;
			#define _T1 _DisplacementTex
			float _HorizontalDisplacementScale;
			float4 _Offset;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[6];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.f0;
				v1 = input.f1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(_Offset.x, _Offset.y, _Offset.z, _Offset.w);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[0] = colOf(unity_ObjectToWorld, 0);
				    cb1[1] = colOf(unity_ObjectToWorld, 1);
				    cb1[2] = colOf(unity_ObjectToWorld, 2);
				    cb1[3] = colOf(unity_ObjectToWorld, 3);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[7] = float4(0,0,0,0);
				    cb2[8] = float4(0,0,0,0);
				    cb2[9] = float4(0,0,0,0);
				    cb2[10] = float4(0,0,0,0);
				    cb2[11] = float4(0,0,0,0);
				    cb2[12] = float4(0,0,0,0);
				    cb2[13] = float4(0,0,0,0);
				    cb2[14] = float4(0,0,0,0);
				    cb2[15] = float4(0,0,0,0);
				    cb2[16] = float4(0,0,0,0);
				    cb2[17] = float4(0,0,0,0);
				    cb2[18] = float4(0,0,0,0);
				    cb2[19] = float4(0,0,0,0);
				    cb2[20] = float4(0,0,0,0);
				    cb2[17] = colOf(unity_MatrixVP, 0);
				    cb2[18] = colOf(unity_MatrixVP, 1);
				    cb2[19] = colOf(unity_MatrixVP, 2);
				    cb2[20] = colOf(unity_MatrixVP, 3);
				    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[12] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb1[1]);
				r0 = mad(cb1[0], v0.xxxx, r0);
				r0 = mad(cb1[2], v0.zzzz, r0);
				r0 = (r0 + cb1[3]);
				r1 = (r0.yyyy * cb2[18]);
				r1 = mad(cb2[17], r0.xxxx, r1);
				r1 = mad(cb2[19], r0.zzzz, r1);
				o0 = mad(cb2[20], r0.wwww, r1);
				float4 _t0 = mad(v1.xyxx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb0[3].xyxx);
				o1.x = _t0.x;
				o1.y = _t0.y;
				float4 _t1 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				o1.z = _t1.x;
				o1.w = _t1.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[6];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.pos;
				v1 = input.p1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, _HorizontalDisplacementScale, 0.0);
				do {
				r0 = tex2D(_T1, (v1.xyxx).xy);
				float4 _t0 = (r0.xxyx * cb0[5].zzzz);
				o0.x = _t0.x;
				o0.z = _t0.y;
				r0 = tex2D(_T0, (v1.xyxx).xy);
				float4 _t1 = r0.xxxx;
				o0.y = _t1.x;
				float4 _t2 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				o0.w = _t2.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Off
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _MainTex;
			#define _T0 _MainTex
			float4 _Offset;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[4];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.f0;
				v1 = input.f1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(_Offset.x, _Offset.y, _Offset.z, _Offset.w);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[0] = colOf(unity_ObjectToWorld, 0);
				    cb1[1] = colOf(unity_ObjectToWorld, 1);
				    cb1[2] = colOf(unity_ObjectToWorld, 2);
				    cb1[3] = colOf(unity_ObjectToWorld, 3);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[7] = float4(0,0,0,0);
				    cb2[8] = float4(0,0,0,0);
				    cb2[9] = float4(0,0,0,0);
				    cb2[10] = float4(0,0,0,0);
				    cb2[11] = float4(0,0,0,0);
				    cb2[12] = float4(0,0,0,0);
				    cb2[13] = float4(0,0,0,0);
				    cb2[14] = float4(0,0,0,0);
				    cb2[15] = float4(0,0,0,0);
				    cb2[16] = float4(0,0,0,0);
				    cb2[17] = float4(0,0,0,0);
				    cb2[18] = float4(0,0,0,0);
				    cb2[19] = float4(0,0,0,0);
				    cb2[20] = float4(0,0,0,0);
				    cb2[17] = colOf(unity_MatrixVP, 0);
				    cb2[18] = colOf(unity_MatrixVP, 1);
				    cb2[19] = colOf(unity_MatrixVP, 2);
				    cb2[20] = colOf(unity_MatrixVP, 3);
				    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[12] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb1[1]);
				r0 = mad(cb1[0], v0.xxxx, r0);
				r0 = mad(cb1[2], v0.zzzz, r0);
				r0 = (r0 + cb1[3]);
				r1 = (r0.yyyy * cb2[18]);
				r1 = mad(cb2[17], r0.xxxx, r1);
				r1 = mad(cb2[19], r0.zzzz, r1);
				o0 = mad(cb2[20], r0.wwww, r1);
				o1 = mad(v1.xyxy, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)), cb0[3]);
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				o.o1 = o1;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[4];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.pos;
				v1 = input.p1;
				v1 = input.p1;
				do {
				r0 = tex2D(_T0, (v1.xyxx).xy);
				float4 _t0 = r0.xyxx;
				o0.x = _t0.x;
				o0.y = _t0.y;
				r0 = tex2D(_T0, (v1.zwzz).xy);
				float4 _t1 = r0.xxxy;
				o0.z = _t1.x;
				o0.w = _t1.y;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Off
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _HeightTex;
			#define _T0 _HeightTex
			sampler2D _DisplacementTex;
			#define _T1 _DisplacementTex
			float _HorizontalDisplacementScale;
			float _JacobianScale;
			float4 _Offset;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : TEXCOORD2;
				float4 o3 : TEXCOORD4;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
				float4 f2 : TEXCOORD1;
				float4 f3 : TEXCOORD2;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : TEXCOORD2;
				float4 p3 : TEXCOORD4;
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
				float4 cb0[6];
				v0 = input.f0;
				v1 = input.f1;
				v2 = input.f2;
				v3 = input.f3;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(_Offset.x, _Offset.y, _Offset.z, _Offset.w);
				do {
				o0 = v0;
				float4 _t0 = mad(v1.xyxx, float4(asfloat(0x3f800000u), asfloat(0xbf800000u), asfloat(0x00000000u), asfloat(0x00000000u)), float4(asfloat(0x00000000u), asfloat(0x3f800000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t0.x;
				r0.y = _t0.y;
				float4 _t1 = mad(r0.xyxx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb0[3].xyxx);
				o1.x = _t1.x;
				o1.y = _t1.y;
				float4 _t2 = mad(v2.xyxx, float4(asfloat(0x3f800000u), asfloat(0xbf800000u), asfloat(0x00000000u), asfloat(0x00000000u)), float4(asfloat(0x00000000u), asfloat(0x3f800000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t2.x;
				r0.y = _t2.y;
				float4 _t3 = mad(r0.xxxy, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)), cb0[3].xxxy);
				o1.z = _t3.x;
				o1.w = _t3.y;
				float4 _t4 = mad(v2.zwzz, float4(asfloat(0x3f800000u), asfloat(0xbf800000u), asfloat(0x00000000u), asfloat(0x00000000u)), float4(asfloat(0x00000000u), asfloat(0x3f800000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t4.x;
				r0.y = _t4.y;
				float4 _t5 = mad(r0.xyxx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb0[3].xyxx);
				o2.x = _t5.x;
				o2.y = _t5.y;
				float4 _t6 = mad(v3.xyxx, float4(asfloat(0x3f800000u), asfloat(0xbf800000u), asfloat(0x00000000u), asfloat(0x00000000u)), float4(asfloat(0x00000000u), asfloat(0x3f800000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t6.x;
				r0.y = _t6.y;
				float4 _t7 = mad(r0.xxxy, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)), cb0[3].xxxy);
				o2.z = _t7.x;
				o2.w = _t7.y;
				float4 _t8 = mad(v3.zwzz, float4(asfloat(0x3f800000u), asfloat(0xbf800000u), asfloat(0x00000000u), asfloat(0x00000000u)), float4(asfloat(0x00000000u), asfloat(0x3f800000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t8.x;
				r0.y = _t8.y;
				float4 _t9 = mad(r0.xyxx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb0[3].xyxx);
				o3.x = _t9.x;
				o3.y = _t9.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				o.o1 = o1;
				o.o2 = o2;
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
				float4 cb0[6];
				v0 = input.pos;
				v1 = input.p1;
				v1 = input.p1;
				v2 = input.p2;
				v2 = input.p2;
				v3 = input.p3;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, _JacobianScale, 0.0);
				    cb0[5] = float4(0.0, 0.0, _HorizontalDisplacementScale, 0.0);
				do {
				r0 = tex2D(_T1, (v2.xyxx).xy);
				r1 = tex2D(_T1, (v3.xyxx).xy);
				float4 _t0 = (r0.yyyy + r1.yyyy);
				r0.y = _t0.x;
				r1 = tex2D(_T1, (v1.zwzz).xy);
				r2 = tex2D(_T1, (v2.zwzz).xy);
				float4 _t1 = (r1.xxyx + r2.xxyx);
				r0.x = _t1.x;
				r0.z = _t1.y;
				float4 _t2 = mad(r0.xyxx, cb0[4].zzzz, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t2.x;
				r0.y = _t2.y;
				float4 _t3 = (r0.zzzz * cb0[4].zzzz);
				r0.z = _t3.x;
				float4 _t4 = (r0.zzzz * r0.zzzz);
				r0.z = _t4.x;
				float4 _t5 = mad(r0.xxxx, r0.yyyy, r0.zzzz);
				r0.x = _t5.x;
				float4 _t6 = r0.xxxx;
				o0.w = _t6.x;
				r0 = tex2D(_T1, (v1.xyxx).xy);
				float4 _t7 = (r0.xxyx * cb0[5].zzzz);
				o0.x = _t7.x;
				o0.z = _t7.y;
				r0 = tex2D(_T0, (v1.xyxx).xy);
				float4 _t8 = r0.xxxx;
				o0.y = _t8.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Off
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			ColorMask 0
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _MainTex;
			#define _T0 _MainTex
			float _WorldToPixelSpace;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[6];
				v0 = input.f0;
				v1 = input.f1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, _WorldToPixelSpace);
				do {
				float4 _t0 = (v0.xzxx * float4(asfloat(0x3fc00000u), asfloat(0x3fc00000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t0.x;
				r0.y = _t0.y;
				float4 _t1 = mad(v0.xxxz, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x3f400000u), asfloat(0x3f400000u)), float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r0.z = _t1.x;
				r0.w = _t1.y;
				r1 = tex2Dlod(_T0, float4(r0.zw, 0, 0));
				float4 _t2 = mad(r1.xzxx, cb0[5].wwww, r0.xyxx);
				r0.x = _t2.x;
				r0.y = _t2.y;
				float4 _t3 = r1.yyyy;
				o1.x = _t3.x;
				float4 _t4 = r0.yyyy;
				o0.y = _t4.x;
				float4 _t5 = r0.xxxx;
				o0.x = _t5.x;
				float4 _t6 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x3f800000u));
				o0.z = _t6.x;
				o0.w = _t6.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[6];
				v0 = input.pos;
				v1 = input.p1;
				do {
				o0 = v1.xxxx;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Off
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _UnboundT0;
			#define _T0 _UnboundT0
			sampler2D _UnboundT1;
			#define _T1 _UnboundT1
			float _BlendFactor;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[7];
				float4 cb1[21];
				v0 = input.f0;
				v1 = input.f1;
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
				float4 _t0 = v1.xyxx;
				o1.x = _t0.x;
				o1.y = _t0.y;
				float4 _t1 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				o1.z = _t1.x;
				o1.w = _t1.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[7];
				float4 cb1[21];
				v0 = input.pos;
				v1 = input.p1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[6] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[6] = float4(_BlendFactor, 0.0, 0.0, 0.0);
				do {
				r0 = tex2D(_T1, (v1.xyxx).xy);
				r1 = tex2D(_T0, (v1.xyxx).xy);
				r0 = (r0 + r1);
				o0 = mad(cb0[6].xxxx, r0, r1);
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
