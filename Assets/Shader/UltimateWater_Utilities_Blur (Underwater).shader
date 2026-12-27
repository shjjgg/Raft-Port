Shader "UltimateWater/Utilities/Blur (Underwater)" {
	Properties {
		_MainTex ("", 2D) = "" {}
		_Offset ("Offset", Vector) = (0,0,0,0)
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
			sampler2D _UnderwaterMask;
			#define _T0 _UnderwaterMask
			sampler2D _MainTex;
			#define _T1 _MainTex
			float2 _Offset;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : TEXCOORD2;
				float4 o3 : TEXCOORD4;
				float4 o4 : TEXCOORD6;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : TEXCOORD2;
				float4 p3 : TEXCOORD4;
				float4 p4 : TEXCOORD6;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 v4 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float4 o2 = float4(0,0,0,0);
				float4 o3 = float4(0,0,0,0);
				float4 o4 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[4];
				float4 cb1[4];
				float4 cb2[21];
				v0 = input.f0;
				v1 = input.f1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(_Offset.x, _Offset.y, 0.0, 0.0);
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
				float4 _t0 = mad(cb0[2].xyxx, float4(asfloat(0x40400000u), asfloat(0x40400000u), asfloat(0x00000000u), asfloat(0x00000000u)), v1.xyxx);
				r0.x = _t0.x;
				r0.y = _t0.y;
				float4 _t1 = (r0.xxxy + cb0[2].xxxy);
				r0.z = _t1.x;
				r0.w = _t1.y;
				o1 = r0;
				float4 _t2 = (r0.zwzz + cb0[2].xyxx);
				r0.x = _t2.x;
				r0.y = _t2.y;
				float4 _t3 = (r0.xxxy + cb0[2].xxxy);
				r0.z = _t3.x;
				r0.w = _t3.y;
				o2 = r0;
				float4 _t4 = (r0.zwzz + cb0[2].xyxx);
				r0.x = _t4.x;
				r0.y = _t4.y;
				float4 _t5 = (r0.xxxy + cb0[2].xxxy);
				r0.z = _t5.x;
				r0.w = _t5.y;
				o3 = r0;
				float4 _t6 = (r0.zwzz + cb0[2].xyxx);
				o4.x = _t6.x;
				o4.y = _t6.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				o.o1 = o1;
				o.o2 = o2;
				o.o2 = o2;
				o.o3 = o3;
				o.o3 = o3;
				o.o4 = o4;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 v4 = float4(0,0,0,0);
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
				v2 = input.p2;
				v2 = input.p2;
				v3 = input.p3;
				v3 = input.p3;
				v4 = input.p4;
				do {
				r0 = tex2D(_T1, (v1.zwzz).xy);
				r0 = (r0 * float4(asfloat(0x3daf1aa0u), asfloat(0x3daf1aa0u), asfloat(0x3daf1aa0u), asfloat(0x3daf1aa0u)));
				r1 = tex2D(_T1, (v1.xyxx).xy);
				r0 = mad(r1, float4(asfloat(0x3ca7ef9eu), asfloat(0x3ca7ef9eu), asfloat(0x3ca7ef9eu), asfloat(0x3ca7ef9eu)), r0);
				r1 = tex2D(_T1, (v2.xyxx).xy);
				r0 = mad(r1, float4(asfloat(0x3e6d9168u), asfloat(0x3e6d9168u), asfloat(0x3e6d9168u), asfloat(0x3e6d9168u)), r0);
				r1 = tex2D(_T1, (v2.zwzz).xy);
				r0 = mad(r1, float4(asfloat(0x3ea5e354u), asfloat(0x3ea5e354u), asfloat(0x3ea5e354u), asfloat(0x3ea5e354u)), r0);
				r2 = tex2D(_T1, (v3.xyxx).xy);
				r0 = mad(r2, float4(asfloat(0x3e6d9168u), asfloat(0x3e6d9168u), asfloat(0x3e6d9168u), asfloat(0x3e6d9168u)), r0);
				r2 = tex2D(_T1, (v3.zwzz).xy);
				r0 = mad(r2, float4(asfloat(0x3daf1aa0u), asfloat(0x3daf1aa0u), asfloat(0x3daf1aa0u), asfloat(0x3daf1aa0u)), r0);
				r2 = tex2D(_T1, (v4.xyxx).xy);
				r0 = mad(r2, float4(asfloat(0x3ca7ef9eu), asfloat(0x3ca7ef9eu), asfloat(0x3ca7ef9eu), asfloat(0x3ca7ef9eu)), r0);
				r1 = (r0 + r1);
				r2 = tex2D(_T0, (v2.zwzz).xy);
				float4 _t0 = (r2.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r2.x = _t0.x;
				o0 = mad(r2.xxxx, r1, r0);
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
