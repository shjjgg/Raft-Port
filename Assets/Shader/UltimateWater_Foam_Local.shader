Shader "UltimateWater/Foam/Local" {
	Properties {
		_MainTex ("", 2D) = "" {}
		_FoamParameters ("", Vector) = (0,0,0,0)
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
			ColorMask R
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _FoamMapPrevious;
			#define _T0 _FoamMapPrevious
			sampler2D _DisplacementDeltaMap;
			#define _T1 _DisplacementDeltaMap
			sampler2D _DisplacementDeltaMap1;
			#define _T2 _DisplacementDeltaMap1
			sampler2D _DisplacementDeltaMap2;
			#define _T3 _DisplacementDeltaMap2
			sampler2D _DisplacementDeltaMap3;
			#define _T4 _DisplacementDeltaMap3
			float2 _WaterOffsetDelta;
			float3 _SurfaceOffset;
			float4 _FoamParameters;
			float4 _WaterTileSizeInv;
			float4x4 _WaterProjectorPreviousVP;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : TEXCOORD1;
				float4 o3 : TEXCOORD2;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : TEXCOORD1;
				float4 p3 : TEXCOORD2;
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
				float4 cb0[16];
				float4 cb1[6];
				float4 cb2[4];
				float4 cb3[21];
				v0 = input.f0;
				v1 = input.f1;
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
				    cb0[12] = float4(0,0,0,0);
				    cb0[13] = float4(0,0,0,0);
				    cb0[14] = float4(0,0,0,0);
				    cb0[15] = float4(0,0,0,0);
				    cb0[12] = colOf(_WaterProjectorPreviousVP, 0);
				    cb0[13] = colOf(_WaterProjectorPreviousVP, 1);
				    cb0[14] = colOf(_WaterProjectorPreviousVP, 2);
				    cb0[15] = colOf(_WaterProjectorPreviousVP, 3);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[10] = float4(_WaterOffsetDelta.x, _WaterOffsetDelta.y, 0.0, 0.0);
				    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, 0.0);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[4] = float4(0,0,0,0);
				    cb1[5] = float4(0,0,0,0);
				    cb1[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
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
				r1 = (r0 + cb2[3]);
				r0 = mad(cb2[3], v0.wwww, r0);
				r2 = (r1.yyyy * cb3[18]);
				r2 = mad(cb3[17], r1.xxxx, r2);
				r2 = mad(cb3[19], r1.zzzz, r2);
				r1 = mad(cb3[20], r1.wwww, r2);
				o0 = r1;
				float4 _t0 = r1.zzzw;
				o1.z = _t0.x;
				o1.w = _t0.y;
				float4 _t1 = float4(asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x00000000u));
				r2.x = _t1.x;
				r2.z = _t1.y;
				float4 _t2 = cb1[5].xxxx;
				r2.y = _t2.x;
				float4 _t3 = (r1.xywx * r2.zyzz);
				r1.x = _t3.x;
				r1.y = _t3.y;
				r1.z = _t3.z;
				float4 _t4 = (r1.yyyy * float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r1.w = _t4.x;
				float4 _t5 = (r1.zzzz + r1.xwxx);
				o1.x = _t5.x;
				o1.y = _t5.y;
				float4 _t6 = (r0.xzxx + cb0[11].xzxx);
				o2.x = _t6.x;
				o2.y = _t6.y;
				r1 = (r0.yyyy * cb0[13]);
				float4 _t7 = (r0.xzxx + cb0[10].xyxx);
				r0.x = _t7.x;
				r0.y = _t7.y;
				r1 = mad(cb0[12], r0.xxxx, r1);
				r1 = mad(cb0[14], r0.yyyy, r1);
				r0 = mad(cb0[15], r0.wwww, r1);
				float4 _t8 = (r2.xyzx * r0.xywx);
				r1.x = _t8.x;
				r1.y = _t8.y;
				r1.z = _t8.z;
				float4 _t9 = r0.zzzw;
				o3.z = _t9.x;
				o3.w = _t9.y;
				float4 _t10 = (r1.yyyy * float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r1.w = _t10.x;
				float4 _t11 = (r1.zzzz + r1.xwxx);
				o3.x = _t11.x;
				o3.y = _t11.y;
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
				float4 cb0[16];
				float4 cb1[6];
				float4 cb2[4];
				float4 cb3[21];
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
				    cb0[9] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[6] = float4(_FoamParameters.x, _FoamParameters.y, _FoamParameters.z, _FoamParameters.w);
				    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[9] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
				do {
				float4 _t0 = _cmpge(v3.xyxx, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t0.x;
				r0.y = _t0.y;
				float4 _t1 = _cmpge(v3.wwww, v3.xxxy);
				r0.z = _t1.x;
				r0.w = _t1.y;
				float4 _t2 = _bitand(r0.zzzz, r0.xxxx);
				r0.x = _t2.x;
				float4 _t3 = _bitand(r0.yyyy, r0.xxxx);
				r0.x = _t3.x;
				float4 _t4 = _bitand(r0.wwww, r0.xxxx);
				r0.x = _t4.x;
				if ((r0.xxxx).x != 0) {
				float4 _t5 = (v3.xyxx / v3.wwww);
				r0.x = _t5.x;
				r0.y = _t5.y;
				r0 = tex2D(_T0, (r0.xyxx).xy);
				} else {
				float4 _t6 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				r0.x = _t6.x;
				}
				float4 _t7 = min(r0.xxxx, float4(asfloat(0x3f7fbe77u), asfloat(0x3f7fbe77u), asfloat(0x3f7fbe77u), asfloat(0x3f7fbe77u)));
				r0.x = _t7.x;
				float4 _t8 = (r0.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t8.x;
				float4 _t9 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r0.xxxx);
				r0.x = _t9.x;
				float4 _t10 = log(r0.xxxx);
				r0.x = _t10.x;
				r1 = (v2.xyxy * cb0[9].xxyy);
				r2 = tex2D(_T1, (r1.xyxx).xy);
				r1 = tex2D(_T2, (r1.zwzz).xy);
				r1 = (r1 + r2);
				r2 = (v2.xyxy * cb0[9].zzww);
				r3 = tex2D(_T3, (r2.xyxx).xy);
				r1 = (r1 + r3);
				r2 = tex2D(_T4, (r2.zwzz).xy);
				r1 = (r1 + r2);
				float4 _t11 = (r1.zzzz * r1.xxxx);
				r0.y = _t11.x;
				float4 _t12 = mad(r1.yyyy, r1.yyyy, r0.yyyy);
				r0.y = _t12.x;
				float4 _t13 = (r0.yyyy + float4(asfloat(0x3f70a3d7u), asfloat(0x3f70a3d7u), asfloat(0x3f70a3d7u), asfloat(0x3f70a3d7u)));
				r0.y = _t13.x;
				float4 _t14 = max(r0.yyyy, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.y = _t14.x;
				float4 _t15 = mad(r1.wwww, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)), r0.yyyy);
				r0.y = _t15.x;
				float4 _t16 = (r0.xyxx * cb0[6].wxww);
				r0.x = _t16.x;
				r0.y = _t16.y;
				float4 _t17 = mad(r0.xxxx, float4(asfloat(0x415dce9eu), asfloat(0x415dce9eu), asfloat(0x415dce9eu), asfloat(0x415dce9eu)), r0.yyyy);
				r0.x = _t17.x;
				float4 _t18 = (r0.xxxx * float4(asfloat(0xbd93bb63u), asfloat(0xbd93bb63u), asfloat(0xbd93bb63u), asfloat(0xbd93bb63u)));
				r0.x = _t18.x;
				float4 _t19 = exp(r0.xxxx);
				r0.x = _t19.x;
				float4 _t20 = (r0.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t20.x;
				float4 _t21 = (v1.xxyx / v1.wwww);
				r0.y = _t21.x;
				r0.z = _t21.y;
				float4 _t22 = mad(r0.yyzy, float4(asfloat(0x00000000u), asfloat(0x40000000u), asfloat(0x40000000u), asfloat(0x00000000u)), float4(asfloat(0x00000000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x00000000u)));
				r0.y = _t22.x;
				r0.z = _t22.y;
				float4 _t23 = (r0.yyzy * r0.yyzy);
				r0.y = _t23.x;
				r0.z = _t23.y;
				float4 _t24 = (r0.yyzy * r0.yyzy);
				r0.y = _t24.x;
				r0.z = _t24.y;
				float4 _t25 = mad(r0.yyzy, r0.yyzy, float4(asfloat(0x00000000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x00000000u)));
				r0.y = _t25.x;
				r0.z = _t25.y;
				float4 _t26 = min(r0.zzzz, r0.yyyy);
				r0.y = _t26.x;
				float4 _t27 = (r0.yyyy * r0.xxxx);
				r0.x = _t27.x;
				float4 _t28 = max(r0.xxxx, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				o0.x = _t28.x;
				float4 _t29 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				o0.y = _t29.x;
				o0.z = _t29.y;
				o0.w = _t29.z;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
