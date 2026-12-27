Shader "Shader Forge/Skin" {
	Properties {
		_MainTex ("Base Color", 2D) = "white" {}
		_Color ("Color", Vector) = (0.5019608,0.5019608,0.5019608,1)
		_Gloss ("Gloss", 2D) = "black" {}
		_BumpMap ("Normal Map", 2D) = "bump" {}
		_Gloss_Multiplyer ("Gloss_Multiplyer", Range(0, 3)) = 1
		_SSS_color ("SSS_color", Vector) = (1,0,0,1)
		_SSS_Mask ("SSS_Mask", 2D) = "white" {}
		_SSS_Amount ("SSS_Amount", Range(0, 1)) = 0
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
			Blend Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _UnboundT0;
			#define _T0 _UnboundT0
			sampler2D _UnboundT1;
			#define _T1 _UnboundT1
			sampler2D _UnboundT2;
			#define _T2 _UnboundT2
			sampler2D _UnboundT3;
			#define _T3 _UnboundT3
			sampler2D _UnboundT4;
			#define _T4 _UnboundT4
			sampler2D _UnboundT5;
			#define _T5 _UnboundT5
			float _Gloss_Multiplyer;
			float _SSS_Amount;
			float4 _BumpMap_ST;
			float4 _Color;
			float4 _Gloss_ST;
			float4 _MainTex_ST;
			float4 _SSS_Mask_ST;
			float4 _SSS_color;



						float4 _LightColor0;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : TEXCOORD1;
				float4 o3 : TEXCOORD2;
				float4 o4 : TEXCOORD3;
				float4 o5 : TEXCOORD4;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : NORMAL;
				float4 f2 : TANGENT;
				float4 f3 : TEXCOORD0;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : TEXCOORD1;
				float4 p3 : TEXCOORD2;
				float4 p4 : TEXCOORD3;
				float4 p5 : TEXCOORD4;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 v4 = float4(0,0,0,0);
				float4 v5 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float4 o2 = float4(0,0,0,0);
				float4 o3 = float4(0,0,0,0);
				float4 o4 = float4(0,0,0,0);
				float4 o5 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[12];
				float4 cb1[21];
				float4 cb2[4];
				float4 cb3[4];
				float4 cb4[8];
				v0 = input.f0;
				v1 = input.f1;
				v2 = input.f2;
				v3 = input.f3;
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
				    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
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
				r1 = (r0 + cb0[3]);
				o2 = mad(cb0[3], v0.wwww, r0);
				r0 = (r1.yyyy * cb1[18]);
				r0 = mad(cb1[17], r1.xxxx, r0);
				r0 = mad(cb1[19], r1.zzzz, r0);
				o0 = mad(cb1[20], r1.wwww, r0);
				float4 _t0 = v3.xyxx;
				o1.x = _t0.x;
				o1.y = _t0.y;
				float4 _t1 = float4(((v1.xyzx.x * cb0[4].xyzx.x) + (v1.xyzx.y * cb0[4].xyzx.y) + (v1.xyzx.z * cb0[4].xyzx.z)), ((v1.xyzx.x * cb0[4].xyzx.x) + (v1.xyzx.y * cb0[4].xyzx.y) + (v1.xyzx.z * cb0[4].xyzx.z)), ((v1.xyzx.x * cb0[4].xyzx.x) + (v1.xyzx.y * cb0[4].xyzx.y) + (v1.xyzx.z * cb0[4].xyzx.z)), ((v1.xyzx.x * cb0[4].xyzx.x) + (v1.xyzx.y * cb0[4].xyzx.y) + (v1.xyzx.z * cb0[4].xyzx.z)));
				r0.x = _t1.x;
				float4 _t2 = float4(((v1.xyzx.x * cb0[5].xyzx.x) + (v1.xyzx.y * cb0[5].xyzx.y) + (v1.xyzx.z * cb0[5].xyzx.z)), ((v1.xyzx.x * cb0[5].xyzx.x) + (v1.xyzx.y * cb0[5].xyzx.y) + (v1.xyzx.z * cb0[5].xyzx.z)), ((v1.xyzx.x * cb0[5].xyzx.x) + (v1.xyzx.y * cb0[5].xyzx.y) + (v1.xyzx.z * cb0[5].xyzx.z)), ((v1.xyzx.x * cb0[5].xyzx.x) + (v1.xyzx.y * cb0[5].xyzx.y) + (v1.xyzx.z * cb0[5].xyzx.z)));
				r0.y = _t2.x;
				float4 _t3 = float4(((v1.xyzx.x * cb0[6].xyzx.x) + (v1.xyzx.y * cb0[6].xyzx.y) + (v1.xyzx.z * cb0[6].xyzx.z)), ((v1.xyzx.x * cb0[6].xyzx.x) + (v1.xyzx.y * cb0[6].xyzx.y) + (v1.xyzx.z * cb0[6].xyzx.z)), ((v1.xyzx.x * cb0[6].xyzx.x) + (v1.xyzx.y * cb0[6].xyzx.y) + (v1.xyzx.z * cb0[6].xyzx.z)), ((v1.xyzx.x * cb0[6].xyzx.x) + (v1.xyzx.y * cb0[6].xyzx.y) + (v1.xyzx.z * cb0[6].xyzx.z)));
				r0.z = _t3.x;
				float4 _t4 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r0.w = _t4.x;
				float4 _t5 = rsqrt(r0.wwww);
				r0.w = _t5.x;
				float4 _t6 = (r0.wwww * r0.xyzx);
				r0.x = _t6.x;
				r0.y = _t6.y;
				r0.z = _t6.z;
				float4 _t7 = r0.xyzx;
				o3.x = _t7.x;
				o3.y = _t7.y;
				o3.z = _t7.z;
				float4 _t8 = (v2.yyyy * cb0[1].xyzx);
				r1.x = _t8.x;
				r1.y = _t8.y;
				r1.z = _t8.z;
				float4 _t9 = mad(cb0[0].xyzx, v2.xxxx, r1.xyzx);
				r1.x = _t9.x;
				r1.y = _t9.y;
				r1.z = _t9.z;
				float4 _t10 = mad(cb0[2].xyzx, v2.zzzz, r1.xyzx);
				r1.x = _t10.x;
				r1.y = _t10.y;
				r1.z = _t10.z;
				float4 _t11 = float4(((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)));
				r0.w = _t11.x;
				float4 _t12 = rsqrt(r0.wwww);
				r0.w = _t12.x;
				float4 _t13 = (r0.wwww * r1.xyzx);
				r1.x = _t13.x;
				r1.y = _t13.y;
				r1.z = _t13.z;
				float4 _t14 = r1.xyzx;
				o4.x = _t14.x;
				o4.y = _t14.y;
				o4.z = _t14.z;
				float4 _t15 = (r0.zxyz * r1.yzxy);
				r2.x = _t15.x;
				r2.y = _t15.y;
				r2.z = _t15.z;
				float4 _t16 = mad(r0.yzxy, r1.zxyz, r2.xyzx);
				r0.x = _t16.x;
				r0.y = _t16.y;
				r0.z = _t16.z;
				float4 _t17 = (r0.xyzx * v2.wwww);
				r0.x = _t17.x;
				r0.y = _t17.y;
				r0.z = _t17.z;
				float4 _t18 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r0.w = _t18.x;
				float4 _t19 = rsqrt(r0.wwww);
				r0.w = _t19.x;
				float4 _t20 = (r0.wwww * r0.xyzx);
				o5.x = _t20.x;
				o5.y = _t20.y;
				o5.z = _t20.z;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
				o.o2 = o2;
				o.o3 = o3;
				o.o4 = o4;
				o.o5 = o5;
				return o;
			}
			float4 frag(p_in input) : SV_Target {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 v4 = float4(0,0,0,0);
				float4 v5 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 r4 = float4(0,0,0,0);
				float4 r5 = float4(0,0,0,0);
				float4 r6 = float4(0,0,0,0);
				float4 r7 = float4(0,0,0,0);
				float4 r8 = float4(0,0,0,0);
				float4 r9 = float4(0,0,0,0);
				float4 r10 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[12];
				float4 cb1[21];
				float4 cb2[4];
				float4 cb3[4];
				float4 cb4[8];
				v0 = input.pos;
				v1 = input.p1;
				v2 = input.p2;
				v3 = input.p3;
				v4 = input.p4;
				v5 = input.p5;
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
				    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
				    cb0[5] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
				    cb0[6] = float4(_BumpMap_ST.x, _BumpMap_ST.y, _BumpMap_ST.z, _BumpMap_ST.w);
				    cb0[7] = float4(_Gloss_ST.x, _Gloss_ST.y, _Gloss_ST.z, _Gloss_ST.w);
				    cb0[8] = float4(_Gloss_Multiplyer, 0.0, 0.0, 0.0);
				    cb0[9] = float4(_SSS_color.x, _SSS_color.y, _SSS_color.z, _SSS_color.w);
				    cb0[10] = float4(_SSS_Mask_ST.x, _SSS_Mask_ST.y, _SSS_Mask_ST.z, _SSS_Mask_ST.w);
				    cb0[11] = float4(_SSS_Amount, 0.0, 0.0, 0.0);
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
				    cb2[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
				    cb3[0] = float4(0,0,0,0);
				    cb3[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
				    cb4[0] = float4(0,0,0,0);
				    cb4[1] = float4(0,0,0,0);
				    cb4[2] = float4(0,0,0,0);
				    cb4[3] = float4(0,0,0,0);
				    cb4[4] = float4(0,0,0,0);
				    cb4[5] = float4(0,0,0,0);
				    cb4[6] = float4(0,0,0,0);
				    cb4[7] = float4(0,0,0,0);
				    cb4[0] = float4(unity_SpecCube0_BoxMax.x, unity_SpecCube0_BoxMax.y, unity_SpecCube0_BoxMax.z, unity_SpecCube0_BoxMax.w);
				    cb4[1] = float4(unity_SpecCube0_BoxMin.x, unity_SpecCube0_BoxMin.y, unity_SpecCube0_BoxMin.z, unity_SpecCube0_BoxMin.w);
				    cb4[2] = float4(unity_SpecCube0_ProbePosition.x, unity_SpecCube0_ProbePosition.y, unity_SpecCube0_ProbePosition.z, unity_SpecCube0_ProbePosition.w);
				    cb4[3] = float4(unity_SpecCube0_HDR.x, unity_SpecCube0_HDR.y, unity_SpecCube0_HDR.z, unity_SpecCube0_HDR.w);
				    cb4[4] = float4(unity_SpecCube1_BoxMax.x, unity_SpecCube1_BoxMax.y, unity_SpecCube1_BoxMax.z, unity_SpecCube1_BoxMax.w);
				    cb4[5] = float4(unity_SpecCube1_BoxMin.x, unity_SpecCube1_BoxMin.y, unity_SpecCube1_BoxMin.z, unity_SpecCube1_BoxMin.w);
				    cb4[6] = float4(unity_SpecCube1_ProbePosition.x, unity_SpecCube1_ProbePosition.y, unity_SpecCube1_ProbePosition.z, unity_SpecCube1_ProbePosition.w);
				    cb4[7] = float4(unity_SpecCube1_HDR.x, unity_SpecCube1_HDR.y, unity_SpecCube1_HDR.z, unity_SpecCube1_HDR.w);
				do {
				float4 _t0 = float4(((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)), ((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)), ((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)), ((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)));
				r0.x = _t0.x;
				float4 _t1 = rsqrt(r0.xxxx);
				r0.x = _t1.x;
				float4 _t2 = (r0.xxxx * v3.xyzx);
				r0.x = _t2.x;
				r0.y = _t2.y;
				r0.z = _t2.z;
				float4 _t3 = (v2.xyzx + cb1[4].xyzx);
				r1.x = _t3.x;
				r1.y = _t3.y;
				r1.z = _t3.z;
				float4 _t4 = float4(((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)));
				r0.w = _t4.x;
				float4 _t5 = rsqrt(r0.wwww);
				r0.w = _t5.x;
				float4 _t6 = (r0.wwww * r1.xyzx);
				r2.x = _t6.x;
				r2.y = _t6.y;
				r2.z = _t6.z;
				float4 _t7 = mad(v1.xyxx, cb0[6].xyxx, cb0[6].zwzz);
				r3.x = _t7.x;
				r3.y = _t7.y;
				r3 = tex2D(_T0, (r3.xyxx).xy);
				float4 _t8 = (r3.wwww * r3.xxxx);
				r3.x = _t8.x;
				float4 _t9 = mad(r3.xyxx, float4(asfloat(0x40000000u), asfloat(0x40000000u), asfloat(0x00000000u), asfloat(0x00000000u)), float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r3.x = _t9.x;
				r3.y = _t9.y;
				float4 _t10 = float4(((r3.xyxx.x * r3.xyxx.x) + (r3.xyxx.y * r3.xyxx.y)), ((r3.xyxx.x * r3.xyxx.x) + (r3.xyxx.y * r3.xyxx.y)), ((r3.xyxx.x * r3.xyxx.x) + (r3.xyxx.y * r3.xyxx.y)), ((r3.xyxx.x * r3.xyxx.x) + (r3.xyxx.y * r3.xyxx.y)));
				r1.w = _t10.x;
				float4 _t11 = min(r1.wwww, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r1.w = _t11.x;
				float4 _t12 = (r1.wwww + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r1.w = _t12.x;
				float4 _t13 = sqrt(r1.wwww);
				r1.w = _t13.x;
				float4 _t14 = (r3.yyyy * v5.xxyz);
				r3.y = _t14.x;
				r3.z = _t14.y;
				r3.w = _t14.z;
				float4 _t15 = mad(r3.xxxx, v4.xyzx, r3.yzwy);
				r3.x = _t15.x;
				r3.y = _t15.y;
				r3.z = _t15.z;
				float4 _t16 = mad(r1.wwww, r0.xyzx, r3.xyzx);
				r0.x = _t16.x;
				r0.y = _t16.y;
				r0.z = _t16.z;
				float4 _t17 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r1.w = _t17.x;
				float4 _t18 = rsqrt(r1.wwww);
				r1.w = _t18.x;
				float4 _t19 = (r0.xyzx * r1.wwww);
				r0.x = _t19.x;
				r0.y = _t19.y;
				r0.z = _t19.z;
				float4 _t20 = float4(((r2.xyzx.x * r0.xyzx.x) + (r2.xyzx.y * r0.xyzx.y) + (r2.xyzx.z * r0.xyzx.z)), ((r2.xyzx.x * r0.xyzx.x) + (r2.xyzx.y * r0.xyzx.y) + (r2.xyzx.z * r0.xyzx.z)), ((r2.xyzx.x * r0.xyzx.x) + (r2.xyzx.y * r0.xyzx.y) + (r2.xyzx.z * r0.xyzx.z)), ((r2.xyzx.x * r0.xyzx.x) + (r2.xyzx.y * r0.xyzx.y) + (r2.xyzx.z * r0.xyzx.z)));
				r1.w = _t20.x;
				float4 _t21 = (r1.wwww + r1.wwww);
				r1.w = _t21.x;
				float4 _t22 = mad(r0.xyzx, r1.wwww, r2.xyzx);
				r3.x = _t22.x;
				r3.y = _t22.y;
				r3.z = _t22.z;
				float4 _t23 = float4(((cb2[0].xyzx.x * cb2[0].xyzx.x) + (cb2[0].xyzx.y * cb2[0].xyzx.y) + (cb2[0].xyzx.z * cb2[0].xyzx.z)), ((cb2[0].xyzx.x * cb2[0].xyzx.x) + (cb2[0].xyzx.y * cb2[0].xyzx.y) + (cb2[0].xyzx.z * cb2[0].xyzx.z)), ((cb2[0].xyzx.x * cb2[0].xyzx.x) + (cb2[0].xyzx.y * cb2[0].xyzx.y) + (cb2[0].xyzx.z * cb2[0].xyzx.z)), ((cb2[0].xyzx.x * cb2[0].xyzx.x) + (cb2[0].xyzx.y * cb2[0].xyzx.y) + (cb2[0].xyzx.z * cb2[0].xyzx.z)));
				r1.w = _t23.x;
				float4 _t24 = rsqrt(r1.wwww);
				r1.w = _t24.x;
				float4 _t25 = (r1.wwww * cb2[0].xyzx);
				r4.x = _t25.x;
				r4.y = _t25.y;
				r4.z = _t25.z;
				float4 _t26 = mad(r1.xyzx, r0.wwww, r4.xyzx);
				r1.x = _t26.x;
				r1.y = _t26.y;
				r1.z = _t26.z;
				float4 _t27 = float4(((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)));
				r0.w = _t27.x;
				float4 _t28 = rsqrt(r0.wwww);
				r0.w = _t28.x;
				float4 _t29 = (r0.wwww * r1.xyzx);
				r1.x = _t29.x;
				r1.y = _t29.y;
				r1.z = _t29.z;
				float4 _t30 = mad(v1.xyxx, cb0[7].xyxx, cb0[7].zwzz);
				r5.x = _t30.x;
				r5.y = _t30.y;
				r5 = tex2D(_T1, (r5.xyxx).xy);
				float4 _t31 = mad(r5.xxxx, cb0[8].xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.w = _t31.x;
				float4 _t32 = (r0.wwww * r0.wwww);
				r1.w = _t32.x;
				float4 _t33 = _cmplt(float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb4[2].wwww);
				r2.w = _t33.x;
				if ((r2.wwww).x != 0) {
				float4 _t34 = float4(((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)), ((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)), ((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)), ((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)));
				r2.w = _t34.x;
				float4 _t35 = rsqrt(r2.wwww);
				r2.w = _t35.x;
				float4 _t36 = (r2.wwww * r3.xxyz);
				r5.y = _t36.x;
				r5.z = _t36.y;
				r5.w = _t36.z;
				float4 _t37 = (v2.xyzx + cb4[0].xyzx);
				r6.x = _t37.x;
				r6.y = _t37.y;
				r6.z = _t37.z;
				float4 _t38 = (r6.xyzx / r5.yzwy);
				r6.x = _t38.x;
				r6.y = _t38.y;
				r6.z = _t38.z;
				float4 _t39 = (v2.xyzx + cb4[1].xyzx);
				r7.x = _t39.x;
				r7.y = _t39.y;
				r7.z = _t39.z;
				float4 _t40 = (r7.xyzx / r5.yzwy);
				r7.x = _t40.x;
				r7.y = _t40.y;
				r7.z = _t40.z;
				float4 _t41 = _cmplt(float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), r5.yzwy);
				r8.x = _t41.x;
				r8.y = _t41.y;
				r8.z = _t41.z;
				float4 _t42 = _movc(r8.xyzx, r6.xyzx, r7.xyzx);
				r6.x = _t42.x;
				r6.y = _t42.y;
				r6.z = _t42.z;
				float4 _t43 = min(r6.yyyy, r6.xxxx);
				r2.w = _t43.x;
				float4 _t44 = min(r6.zzzz, r2.wwww);
				r2.w = _t44.x;
				float4 _t45 = (v2.xyzx + cb4[2].xyzx);
				r6.x = _t45.x;
				r6.y = _t45.y;
				r6.z = _t45.z;
				float4 _t46 = mad(r5.yyzw, r2.wwww, r6.xxyz);
				r5.y = _t46.x;
				r5.z = _t46.y;
				r5.w = _t46.z;
				} else {
				float4 _t47 = r3.xxyz;
				r5.y = _t47.x;
				r5.z = _t47.y;
				r5.w = _t47.z;
				}
				float4 _t48 = mad(r0.wwww, float4(asfloat(0x3f333333u), asfloat(0x3f333333u), asfloat(0x3f333333u), asfloat(0x3f333333u)), float4(asfloat(0x3fd9999au), asfloat(0x3fd9999au), asfloat(0x3fd9999au), asfloat(0x3fd9999au)));
				r2.w = _t48.x;
				float4 _t49 = (r0.wwww * r2.wwww);
				r2.w = _t49.x;
				float4 _t50 = (r2.wwww * float4(asfloat(0x40c00000u), asfloat(0x40c00000u), asfloat(0x40c00000u), asfloat(0x40c00000u)));
				r2.w = _t50.x;
				r6 = tex2D(_T4, (r5.yzwy).xy);
				float4 _t51 = (r6.wwww + float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u)));
				r3.w = _t51.x;
				float4 _t52 = mad(cb4[3].wwww, r3.wwww, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r3.w = _t52.x;
				float4 _t53 = log(r3.wwww);
				r3.w = _t53.x;
				float4 _t54 = (r3.wwww * cb4[3].yyyy);
				r3.w = _t54.x;
				float4 _t55 = exp(r3.wwww);
				r3.w = _t55.x;
				float4 _t56 = (r3.wwww * cb4[3].xxxx);
				r3.w = _t56.x;
				float4 _t57 = (r6.xxyz * r3.wwww);
				r5.y = _t57.x;
				r5.z = _t57.y;
				r5.w = _t57.z;
				float4 _t58 = _cmplt(cb4[1].wwww, float4(asfloat(0x3f7fff58u), asfloat(0x3f7fff58u), asfloat(0x3f7fff58u), asfloat(0x3f7fff58u)));
				r4.w = _t58.x;
				if ((r4.wwww).x != 0) {
				float4 _t59 = _cmplt(float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb4[6].wwww);
				r4.w = _t59.x;
				if ((r4.wwww).x != 0) {
				float4 _t60 = float4(((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)), ((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)), ((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)), ((r3.xyzx.x * r3.xyzx.x) + (r3.xyzx.y * r3.xyzx.y) + (r3.xyzx.z * r3.xyzx.z)));
				r4.w = _t60.x;
				float4 _t61 = rsqrt(r4.wwww);
				r4.w = _t61.x;
				float4 _t62 = (r3.xyzx * r4.wwww);
				r7.x = _t62.x;
				r7.y = _t62.y;
				r7.z = _t62.z;
				float4 _t63 = (v2.xyzx + cb4[4].xyzx);
				r8.x = _t63.x;
				r8.y = _t63.y;
				r8.z = _t63.z;
				float4 _t64 = (r8.xyzx / r7.xyzx);
				r8.x = _t64.x;
				r8.y = _t64.y;
				r8.z = _t64.z;
				float4 _t65 = (v2.xyzx + cb4[5].xyzx);
				r9.x = _t65.x;
				r9.y = _t65.y;
				r9.z = _t65.z;
				float4 _t66 = (r9.xyzx / r7.xyzx);
				r9.x = _t66.x;
				r9.y = _t66.y;
				r9.z = _t66.z;
				float4 _t67 = _cmplt(float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), r7.xyzx);
				r10.x = _t67.x;
				r10.y = _t67.y;
				r10.z = _t67.z;
				float4 _t68 = _movc(r10.xyzx, r8.xyzx, r9.xyzx);
				r8.x = _t68.x;
				r8.y = _t68.y;
				r8.z = _t68.z;
				float4 _t69 = min(r8.yyyy, r8.xxxx);
				r4.w = _t69.x;
				float4 _t70 = min(r8.zzzz, r4.wwww);
				r4.w = _t70.x;
				float4 _t71 = (v2.xyzx + cb4[6].xyzx);
				r8.x = _t71.x;
				r8.y = _t71.y;
				r8.z = _t71.z;
				float4 _t72 = mad(r7.xyzx, r4.wwww, r8.xyzx);
				r3.x = _t72.x;
				r3.y = _t72.y;
				r3.z = _t72.z;
				}
				r7 = tex2D(_T5, (r3.xyzx).xy);
				float4 _t73 = (r7.wwww + float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u)));
				r2.w = _t73.x;
				float4 _t74 = mad(cb4[7].wwww, r2.wwww, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r2.w = _t74.x;
				float4 _t75 = log(r2.wwww);
				r2.w = _t75.x;
				float4 _t76 = (r2.wwww * cb4[7].yyyy);
				r2.w = _t76.x;
				float4 _t77 = exp(r2.wwww);
				r2.w = _t77.x;
				float4 _t78 = (r2.wwww * cb4[7].xxxx);
				r2.w = _t78.x;
				float4 _t79 = (r7.xyzx * r2.wwww);
				r3.x = _t79.x;
				r3.y = _t79.y;
				r3.z = _t79.z;
				float4 _t80 = mad(r3.wwww, r6.xyzx, r3.xyzx);
				r6.x = _t80.x;
				r6.y = _t80.y;
				r6.z = _t80.z;
				float4 _t81 = mad(cb4[1].wwww, r6.xxyz, r3.xxyz);
				r5.y = _t81.x;
				r5.z = _t81.y;
				r5.w = _t81.z;
				}
				float4 _t82 = float4(((r0.xyzx.x * r4.xyzx.x) + (r0.xyzx.y * r4.xyzx.y) + (r0.xyzx.z * r4.xyzx.z)), ((r0.xyzx.x * r4.xyzx.x) + (r0.xyzx.y * r4.xyzx.y) + (r0.xyzx.z * r4.xyzx.z)), ((r0.xyzx.x * r4.xyzx.x) + (r0.xyzx.y * r4.xyzx.y) + (r0.xyzx.z * r4.xyzx.z)), ((r0.xyzx.x * r4.xyzx.x) + (r0.xyzx.y * r4.xyzx.y) + (r0.xyzx.z * r4.xyzx.z)));
				r2.w = _t82.x;
				float4 _t83 = max(r2.wwww, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r3.x = _t83.x;
				float4 _t84 = min(r3.xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r3.y = _t84.x;
				float4 _t85 = float4(((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)), ((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)), ((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)), ((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)));
				r3.z = _t85.x;
				float4 _t86 = mad(v1.xyxx, cb0[5].xyxx, cb0[5].zwzz);
				r4.x = _t86.x;
				r4.y = _t86.y;
				r4 = tex2D(_T2, (r4.xyxx).xy);
				float4 _t87 = (r4.xyzx * cb0[4].xyzx);
				r4.x = _t87.x;
				r4.y = _t87.y;
				r4.z = _t87.z;
				float4 _t88 = (r4.xyzx * float4(asfloat(0x3f75c28fu), asfloat(0x3f75c28fu), asfloat(0x3f75c28fu), asfloat(0x00000000u)));
				r4.x = _t88.x;
				r4.y = _t88.y;
				r4.z = _t88.z;
				float4 _t89 = float4(((r0.xyzx.x * r2.xyzx.x) + (r0.xyzx.y * r2.xyzx.y) + (r0.xyzx.z * r2.xyzx.z)), ((r0.xyzx.x * r2.xyzx.x) + (r0.xyzx.y * r2.xyzx.y) + (r0.xyzx.z * r2.xyzx.z)), ((r0.xyzx.x * r2.xyzx.x) + (r0.xyzx.y * r2.xyzx.y) + (r0.xyzx.z * r2.xyzx.z)), ((r0.xyzx.x * r2.xyzx.x) + (r0.xyzx.y * r2.xyzx.y) + (r0.xyzx.z * r2.xyzx.z)));
				r2.x = _t89.x;
				float4 _t90 = float4(((r0.xyzx.x * r1.xyzx.x) + (r0.xyzx.y * r1.xyzx.y) + (r0.xyzx.z * r1.xyzx.z)), ((r0.xyzx.x * r1.xyzx.x) + (r0.xyzx.y * r1.xyzx.y) + (r0.xyzx.z * r1.xyzx.z)), ((r0.xyzx.x * r1.xyzx.x) + (r0.xyzx.y * r1.xyzx.y) + (r0.xyzx.z * r1.xyzx.z)), ((r0.xyzx.x * r1.xyzx.x) + (r0.xyzx.y * r1.xyzx.y) + (r0.xyzx.z * r1.xyzx.z)));
				r0.x = _t90.x;
				float4 _t91 = mad(r0.wwww, r0.wwww, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.y = _t91.x;
				float4 _t92 = mad(r2.xxxx, r0.yyyy, r1.wwww);
				r0.z = _t92.x;
				float4 _t93 = mad(r3.yyyy, r0.yyyy, r1.wwww);
				r0.y = _t93.x;
				float4 _t94 = (r0.yyyy * r2.xxxx);
				r0.y = _t94.x;
				float4 _t95 = mad(r3.yyyy, r0.zzzz, r0.yyyy);
				r0.y = _t95.x;
				float4 _t96 = (r0.yyyy + float4(asfloat(0x3727c5acu), asfloat(0x3727c5acu), asfloat(0x3727c5acu), asfloat(0x3727c5acu)));
				r0.y = _t96.x;
				float4 _t97 = (float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)) / r0.yyyy);
				r0.y = _t97.x;
				float4 _t98 = (r1.wwww * r1.wwww);
				r0.z = _t98.x;
				float4 _t99 = mad(r0.xxxx, r0.zzzz, r0.xxxx);
				r1.x = _t99.x;
				float4 _t100 = mad(r1.xxxx, r0.xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t100.x;
				float4 _t101 = (r0.zzzz * float4(asfloat(0x3ea2f983u), asfloat(0x3ea2f983u), asfloat(0x3ea2f983u), asfloat(0x3ea2f983u)));
				r0.z = _t101.x;
				float4 _t102 = mad(r0.xxxx, r0.xxxx, float4(asfloat(0x33d6bf95u), asfloat(0x33d6bf95u), asfloat(0x33d6bf95u), asfloat(0x33d6bf95u)));
				r0.x = _t102.x;
				float4 _t103 = (r0.zzzz / r0.xxxx);
				r0.x = _t103.x;
				float4 _t104 = (r0.xxxx * r0.yyyy);
				r0.x = _t104.x;
				float4 _t105 = (r3.yyyy * r0.xxxx);
				r0.x = _t105.x;
				float4 _t106 = (r0.xxxx * float4(asfloat(0x40490fdbu), asfloat(0x40490fdbu), asfloat(0x40490fdbu), asfloat(0x40490fdbu)));
				r0.x = _t106.x;
				float4 _t107 = max(r0.xxxx, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t107.x;
				float4 _t108 = mad(r1.wwww, r1.wwww, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.y = _t108.x;
				float4 _t109 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r0.yyyy);
				r0.y = _t109.x;
				float4 _t110 = (r0.xxxx * cb0[2].xyzx);
				r1.x = _t110.x;
				r1.y = _t110.y;
				r1.z = _t110.z;
				float4 _t111 = (r3.zzzz + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t111.x;
				float4 _t112 = (r0.xxxx * r0.xxxx);
				r0.z = _t112.x;
				float4 _t113 = (r0.zzzz * r0.zzzz);
				r0.z = _t113.x;
				float4 _t114 = (r0.xxxx * r0.zzzz);
				r0.x = _t114.x;
				float4 _t115 = mad(r0.xxxx, float4(asfloat(0x3f75c28fu), asfloat(0x3f75c28fu), asfloat(0x3f75c28fu), asfloat(0x3f75c28fu)), float4(asfloat(0x3d23d70au), asfloat(0x3d23d70au), asfloat(0x3d23d70au), asfloat(0x3d23d70au)));
				r0.x = _t115.x;
				float4 _t116 = mad(r5.xxxx, cb0[8].xxxx, float4(asfloat(0x3d23d710u), asfloat(0x3d23d710u), asfloat(0x3d23d710u), asfloat(0x3d23d710u)));
				r0.z = _t116.x;
				float4 _t117 = (r2.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r1.w = _t117.x;
				float4 _t118 = (r1.wwww * r1.wwww);
				r2.x = _t118.x;
				float4 _t119 = (r2.xxxx * r2.xxxx);
				r2.x = _t119.x;
				float4 _t120 = (r1.wwww * r2.xxxx);
				r1.w = _t120.x;
				float4 _t121 = (r0.zzzz + float4(asfloat(0xbd23d70au), asfloat(0xbd23d70au), asfloat(0xbd23d70au), asfloat(0xbd23d70au)));
				r0.z = _t121.x;
				float4 _t122 = mad(r1.wwww, r0.zzzz, float4(asfloat(0x3d23d70au), asfloat(0x3d23d70au), asfloat(0x3d23d70au), asfloat(0x3d23d70au)));
				r0.z = _t122.x;
				float4 _t123 = (r0.zzzz * r5.yzwy);
				r2.x = _t123.x;
				r2.y = _t123.y;
				r2.z = _t123.z;
				float4 _t124 = (r0.yyyy * r2.xyzx);
				r2.x = _t124.x;
				r2.y = _t124.y;
				r2.z = _t124.z;
				float4 _t125 = mad(r1.xyzx, r0.xxxx, r2.xyzx);
				r0.x = _t125.x;
				r0.y = _t125.y;
				r0.z = _t125.z;
				float4 _t126 = mad(v1.xyxx, cb0[10].xyxx, cb0[10].zwzz);
				r1.x = _t126.x;
				r1.y = _t126.y;
				r5 = tex2D(_T3, (r1.xyxx).xy);
				float4 _t127 = (r5.xxxx * cb0[11].xxxx);
				r1.x = _t127.x;
				float4 _t128 = (r1.xxxx * cb0[9].xyzx);
				r1.x = _t128.x;
				r1.y = _t128.y;
				r1.z = _t128.z;
				float4 _t129 = mad(r1.xyzx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x00000000u)), float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x00000000u)));
				r2.x = _t129.x;
				r2.y = _t129.y;
				r2.z = _t129.z;
				float4 _t130 = (r2.xyzx * r2.wwww);
				r5.x = _t130.x;
				r5.y = _t130.y;
				r5.z = _t130.z;
				float4 _t131 = mad(r1.xyzx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x00000000u)), r5.xyzx);
				r1.x = _t131.x;
				r1.y = _t131.y;
				r1.z = _t131.z;
				float4 _t132 = max(r1.xyzx, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r1.x = _t132.x;
				r1.y = _t132.y;
				r1.z = _t132.z;
				float4 _t133 = (r3.zzzz + r3.zzzz);
				r2.y = _t133.x;
				float4 _t134 = (r3.zzzz * r2.yyyy);
				r2.y = _t134.x;
				float4 _t135 = mad(r2.wwww, r2.xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r2.x = _t135.x;
				float4 _t136 = (r2.xxxx * r2.xxxx);
				r2.z = _t136.x;
				float4 _t137 = (r2.zzzz * r2.zzzz);
				r2.z = _t137.x;
				float4 _t138 = (r2.xxxx * r2.zzzz);
				r2.x = _t138.x;
				float4 _t139 = mad(r2.yyyy, r0.wwww, float4(asfloat(0xbf000000u), asfloat(0xbf000000u), asfloat(0xbf000000u), asfloat(0xbf000000u)));
				r0.w = _t139.x;
				float4 _t140 = mad(r0.wwww, r2.xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r2.x = _t140.x;
				float4 _t141 = mad(r0.wwww, r1.wwww, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.w = _t141.x;
				float4 _t142 = (r0.wwww * r2.xxxx);
				r0.w = _t142.x;
				float4 _t143 = mad(r0.wwww, r3.xxxx, r1.xyzx);
				r1.x = _t143.x;
				r1.y = _t143.y;
				r1.z = _t143.z;
				float4 _t144 = (cb3[0].xyzx + cb3[0].xyzx);
				r2.x = _t144.x;
				r2.y = _t144.y;
				r2.z = _t144.z;
				float4 _t145 = mad(r1.xyzx, cb0[2].xyzx, r2.xyzx);
				r1.x = _t145.x;
				r1.y = _t145.y;
				r1.z = _t145.z;
				float4 _t146 = mad(r1.xyzx, r4.xyzx, r0.xyzx);
				o0.x = _t146.x;
				o0.y = _t146.y;
				o0.z = _t146.z;
				float4 _t147 = float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u));
				o0.w = _t147.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Back
			ZTest LEqual
			ZWrite On
			Lighting Off
			Blend One One
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#include "UnityCG.cginc"
			sampler2D _MainTex;
			struct a2v { float4 vertex : POSITION; float2 uv : TEXCOORD0; };
			struct v2f { float4 pos : SV_POSITION; float2 uv : TEXCOORD0; };
			v2f vert(a2v v) { v2f o; o.pos = UnityObjectToClipPos(v.vertex); o.uv = v.uv; return o; }
			float4 frag(v2f i) : SV_Target { return tex2D(_MainTex, i.uv); }
			ENDCG
		}
	}
	Fallback Off
}
