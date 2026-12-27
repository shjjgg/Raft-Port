Shader "UltimateWater/Utility/Map Local Displacements" {
	Properties {
	}
	SubShader {
		Tags { "RenderType"="Opaque" "CustomType"="Water" }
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
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _GlobalDisplacementMap;
			#define _T0 _GlobalDisplacementMap
			sampler2D _GlobalDisplacementMap1;
			#define _T1 _GlobalDisplacementMap1
			sampler2D _GlobalDisplacementMap2;
			#define _T2 _GlobalDisplacementMap2
			sampler2D _GlobalDisplacementMap3;
			#define _T3 _GlobalDisplacementMap3
			float _DetailFadeFactor;
			float4 _SurfaceOffset;
			float4 _WaterTileSizeInv;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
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
				float4 r4 = float4(0,0,0,0);
				float4 r5 = float4(0,0,0,0);
				float4 r6 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[12];
				float4 cb1[5];
				float4 cb2[4];
				float4 cb3[21];
				v0 = input.f0;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[6] = float4(0,0,0,0);
				    cb0[7] = float4(0,0,0,0);
				    cb0[8] = float4(0,0,0,0);
				    cb0[9] = float4(0,0,0,0);
				    cb0[10] = float4(0,0,0,0);
				    cb0[11] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
				    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
				    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[4] = float4(0,0,0,0);
				    cb1[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[0] = colOf(unity_ObjectToWorld, 0);
				    cb2[1] = colOf(unity_ObjectToWorld, 1);
				    cb2[2] = colOf(unity_ObjectToWorld, 2);
				    cb2[3] = colOf(unity_ObjectToWorld, 3);
				    cb3[0] = float4(0,0,0,0);
				    cb3[1] = float4(0,0,0,0);
				    cb3[2] = float4(0,0,0,0);
				    cb3[3] = float4(0,0,0,0);
				    cb3[4] = float4(0,0,0,0);
				    cb3[5] = float4(0,0,0,0);
				    cb3[6] = float4(0,0,0,0);
				    cb3[7] = float4(0,0,0,0);
				    cb3[8] = float4(0,0,0,0);
				    cb3[9] = float4(0,0,0,0);
				    cb3[10] = float4(0,0,0,0);
				    cb3[11] = float4(0,0,0,0);
				    cb3[12] = float4(0,0,0,0);
				    cb3[13] = float4(0,0,0,0);
				    cb3[14] = float4(0,0,0,0);
				    cb3[15] = float4(0,0,0,0);
				    cb3[16] = float4(0,0,0,0);
				    cb3[17] = float4(0,0,0,0);
				    cb3[18] = float4(0,0,0,0);
				    cb3[19] = float4(0,0,0,0);
				    cb3[20] = float4(0,0,0,0);
				    cb3[17] = colOf(unity_MatrixVP, 0);
				    cb3[18] = colOf(unity_MatrixVP, 1);
				    cb3[19] = colOf(unity_MatrixVP, 2);
				    cb3[20] = colOf(unity_MatrixVP, 3);
				    cb3[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[11] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[12] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[16] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb2[1]);
				r0 = mad(cb2[0], v0.xxxx, r0);
				r0 = mad(cb2[2], v0.zzzz, r0);
				r0 = mad(cb2[3], v0.wwww, r0);
				float4 _t0 = (r0.xyzx + cb1[4].xyzx);
				r1.x = _t0.x;
				r1.y = _t0.y;
				r1.z = _t0.z;
				float4 _t1 = float4(((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)));
				r1.x = _t1.x;
				float4 _t2 = sqrt(r1.xxxx);
				r1.x = _t2.x;
				float4 _t3 = mad(r1.xxxx, cb0[8].xyzx, float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x00000000u)));
				r1.x = _t3.x;
				r1.y = _t3.y;
				r1.z = _t3.z;
				float4 _t4 = (r1.xyzx * cb0[6].xxxx);
				r1.x = _t4.x;
				r1.y = _t4.y;
				r1.z = _t4.z;
				float4 _t5 = (r1.xyzx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x00000000u)));
				r1.x = _t5.x;
				r1.y = _t5.y;
				r1.z = _t5.z;
				r2 = (r0.xzxz + cb0[11].xzxz);
				r3 = (r2.zwzw * cb0[8].xxyy);
				r2 = (r2 * cb0[8].zzww);
				float4 _t6 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r1.xyzx);
				r4.x = _t6.x;
				r4.y = _t6.y;
				r4.z = _t6.z;
				float4 _t7 = (r4.xyzx + float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x00000000u)));
				r4.x = _t7.x;
				r4.y = _t7.y;
				r4.z = _t7.z;
				float4 _t8 = _cmpge(r1.xyzx, float4(asfloat(0x3d4ccccdu), asfloat(0x3d4ccccdu), asfloat(0x3d4ccccdu), asfloat(0x00000000u)));
				r5.x = _t8.x;
				r5.y = _t8.y;
				r5.z = _t8.z;
				if ((r5.xxxx).x != 0) {
				r6 = tex2Dlod(_T0, float4(r3.xy, 0, 0));
				float4 _t9 = (r1.xxxx * r6.xyzx);
				r6.x = _t9.x;
				r6.y = _t9.y;
				r6.z = _t9.z;
				} else {
				float4 _t10 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				r6.x = _t10.x;
				r6.y = _t10.y;
				r6.z = _t10.z;
				}
				if ((r5.yyyy).x != 0) {
				r3 = tex2Dlod(_T1, float4(r3.zw, 0, 0));
				float4 _t11 = mad(r3.xyzx, r1.yyyy, r6.xyzx);
				r6.x = _t11.x;
				r6.y = _t11.y;
				r6.z = _t11.z;
				}
				if ((r5.zzzz).x != 0) {
				r3 = tex2Dlod(_T2, float4(r2.xy, 0, 0));
				float4 _t12 = mad(r3.xyzx, r1.zzzz, r6.xyzx);
				r6.x = _t12.x;
				r6.y = _t12.y;
				r6.z = _t12.z;
				}
				r1 = tex2Dlod(_T3, float4(r2.zw, 0, 0));
				float4 _t13 = (r1.xyzx + r6.xyzx);
				r1.x = _t13.x;
				r1.y = _t13.y;
				r1.z = _t13.z;
				float4 _t14 = (r1.xyzx * cb0[11].wwww);
				r2.x = _t14.x;
				r2.y = _t14.y;
				r2.z = _t14.z;
				float4 _t15 = mad(r1.xyzx, cb0[11].wwww, r0.xyzx);
				r0.x = _t15.x;
				r0.y = _t15.y;
				r0.z = _t15.z;
				r1 = (r0.yyyy * cb3[18]);
				r1 = mad(cb3[17], r0.xxxx, r1);
				r1 = mad(cb3[19], r0.zzzz, r1);
				o0 = mad(cb3[20], r0.wwww, r1);
				float4 _t16 = r2.xyzx;
				o1.x = _t16.x;
				o1.y = _t16.y;
				o1.z = _t16.z;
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
				float4 cb0[12];
				float4 cb1[5];
				float4 cb2[4];
				float4 cb3[21];
				v0 = input.pos;
				v1 = input.p1;
				do {
				float4 _t0 = v1.xyzx;
				o0.x = _t0.x;
				o0.y = _t0.y;
				o0.z = _t0.z;
				float4 _t1 = float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u));
				o0.w = _t1.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
