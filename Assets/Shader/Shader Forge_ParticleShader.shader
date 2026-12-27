Shader "Shader Forge/ParticleShader" {
	Properties {
		_MainTex ("MainTex", 2D) = "white" {}
		_TintColor ("Color", Vector) = (1,1,1,1)
		_Softness ("Softness", Range(0, 1)) = 0
		_LightOpacityPower ("LightOpacityPower", Range(1, 10)) = 1
		_OpacityClamp ("OpacityClamp", Range(0, 0.2)) = 0
		_OpacityMultiply ("OpacityMultiply", Range(1, 10)) = 1
		_Fresnel_Exp ("Fresnel_Exp", Float) = 2
		[MaterialToggle] _Fresnel ("Fresnel", Float) = 0
		[HideInInspector] _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.5
	}
	SubShader {
		Tags { "RenderType"="Transparent" "IGNOREPROJECTOR"="true" "QUEUE"="Transparent" }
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
			ZWrite Off
			Lighting Off
			Blend SrcAlpha OneMinusSrcAlpha
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _CameraDepthTexture;
			#define _T0 _CameraDepthTexture
			sampler2D _MainTex;
			#define _T1 _MainTex
			float _Fresnel;
			float _Fresnel_Exp;
			float _LightOpacityPower;
			float _OpacityClamp;
			float _OpacityMultiply;
			float _Softness;
			float4 _MainTex_ST;
			float4 _TintColor;
						float4 _LightColor0;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : TEXCOORD1;
				float4 o3 : TEXCOORD2;
				float4 o4 : COLOR;
				float4 o5 : TEXCOORD3;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : NORMAL;
				float4 f2 : TEXCOORD0;
				float4 f3 : COLOR;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : TEXCOORD1;
				float4 p3 : TEXCOORD2;
				float4 p4 : COLOR;
				float4 p5 : TEXCOORD3;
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
				float4 cb0[7];
				float4 cb1[8];
				float4 cb2[21];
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
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[4] = float4(0,0,0,0);
				    cb1[5] = float4(0,0,0,0);
				    cb1[6] = float4(0,0,0,0);
				    cb1[0] = colOf(unity_ObjectToWorld, 0);
				    cb1[1] = colOf(unity_ObjectToWorld, 1);
				    cb1[2] = colOf(unity_ObjectToWorld, 2);
				    cb1[3] = colOf(unity_ObjectToWorld, 3);
				    cb1[4] = colOf(unity_WorldToObject, 0);
				    cb1[5] = colOf(unity_WorldToObject, 1);
				    cb1[6] = colOf(unity_WorldToObject, 2);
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
				    cb2[9] = colOf(unity_MatrixV, 0);
				    cb2[10] = colOf(unity_MatrixV, 1);
				    cb2[11] = colOf(unity_MatrixV, 2);
				    cb2[12] = colOf(unity_MatrixV, 3);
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
				    cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb1[1]);
				r0 = mad(cb1[0], v0.xxxx, r0);
				r0 = mad(cb1[2], v0.zzzz, r0);
				r1 = (r0 + cb1[3]);
				o2 = mad(cb1[3], v0.wwww, r0);
				r0 = (r1.yyyy * cb2[18]);
				r0 = mad(cb2[17], r1.xxxx, r0);
				r0 = mad(cb2[19], r1.zzzz, r0);
				r0 = mad(cb2[20], r1.wwww, r0);
				o0 = r0;
				float4 _t0 = v2.xyxx;
				o1.x = _t0.x;
				o1.y = _t0.y;
				float4 _t1 = float4(((v1.xyzx.x * cb1[4].xyzx.x) + (v1.xyzx.y * cb1[4].xyzx.y) + (v1.xyzx.z * cb1[4].xyzx.z)), ((v1.xyzx.x * cb1[4].xyzx.x) + (v1.xyzx.y * cb1[4].xyzx.y) + (v1.xyzx.z * cb1[4].xyzx.z)), ((v1.xyzx.x * cb1[4].xyzx.x) + (v1.xyzx.y * cb1[4].xyzx.y) + (v1.xyzx.z * cb1[4].xyzx.z)), ((v1.xyzx.x * cb1[4].xyzx.x) + (v1.xyzx.y * cb1[4].xyzx.y) + (v1.xyzx.z * cb1[4].xyzx.z)));
				r2.x = _t1.x;
				float4 _t2 = float4(((v1.xyzx.x * cb1[5].xyzx.x) + (v1.xyzx.y * cb1[5].xyzx.y) + (v1.xyzx.z * cb1[5].xyzx.z)), ((v1.xyzx.x * cb1[5].xyzx.x) + (v1.xyzx.y * cb1[5].xyzx.y) + (v1.xyzx.z * cb1[5].xyzx.z)), ((v1.xyzx.x * cb1[5].xyzx.x) + (v1.xyzx.y * cb1[5].xyzx.y) + (v1.xyzx.z * cb1[5].xyzx.z)), ((v1.xyzx.x * cb1[5].xyzx.x) + (v1.xyzx.y * cb1[5].xyzx.y) + (v1.xyzx.z * cb1[5].xyzx.z)));
				r2.y = _t2.x;
				float4 _t3 = float4(((v1.xyzx.x * cb1[6].xyzx.x) + (v1.xyzx.y * cb1[6].xyzx.y) + (v1.xyzx.z * cb1[6].xyzx.z)), ((v1.xyzx.x * cb1[6].xyzx.x) + (v1.xyzx.y * cb1[6].xyzx.y) + (v1.xyzx.z * cb1[6].xyzx.z)), ((v1.xyzx.x * cb1[6].xyzx.x) + (v1.xyzx.y * cb1[6].xyzx.y) + (v1.xyzx.z * cb1[6].xyzx.z)), ((v1.xyzx.x * cb1[6].xyzx.x) + (v1.xyzx.y * cb1[6].xyzx.y) + (v1.xyzx.z * cb1[6].xyzx.z)));
				r2.z = _t3.x;
				float4 _t4 = float4(((r2.xyzx.x * r2.xyzx.x) + (r2.xyzx.y * r2.xyzx.y) + (r2.xyzx.z * r2.xyzx.z)), ((r2.xyzx.x * r2.xyzx.x) + (r2.xyzx.y * r2.xyzx.y) + (r2.xyzx.z * r2.xyzx.z)), ((r2.xyzx.x * r2.xyzx.x) + (r2.xyzx.y * r2.xyzx.y) + (r2.xyzx.z * r2.xyzx.z)), ((r2.xyzx.x * r2.xyzx.x) + (r2.xyzx.y * r2.xyzx.y) + (r2.xyzx.z * r2.xyzx.z)));
				r0.z = _t4.x;
				float4 _t5 = rsqrt(r0.zzzz);
				r0.z = _t5.x;
				float4 _t6 = (r0.zzzz * r2.xyzx);
				o3.x = _t6.x;
				o3.y = _t6.y;
				o3.z = _t6.z;
				o4 = v3;
				float4 _t7 = (r1.yyyy * cb2[10].zzzz);
				r0.z = _t7.x;
				float4 _t8 = mad(cb2[9].zzzz, r1.xxxx, r0.zzzz);
				r0.z = _t8.x;
				float4 _t9 = mad(cb2[11].zzzz, r1.zzzz, r0.zzzz);
				r0.z = _t9.x;
				float4 _t10 = mad(cb2[12].zzzz, r1.wwww, r0.zzzz);
				r0.z = _t10.x;
				float4 _t11 = r0.zzzz;
				o5.z = _t11.x;
				float4 _t12 = (r0.yyyy * cb0[5].xxxx);
				r0.y = _t12.x;
				float4 _t13 = (r0.xxwy * float4(asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r1.x = _t13.x;
				r1.z = _t13.y;
				r1.w = _t13.z;
				float4 _t14 = r0.wwww;
				o5.w = _t14.x;
				float4 _t15 = (r1.zzzz + r1.xwxx);
				o5.x = _t15.x;
				o5.y = _t15.y;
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
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[7];
				float4 cb1[8];
				float4 cb2[21];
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
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
				    cb0[3] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
				    cb0[4] = float4(_TintColor.x, _TintColor.y, _TintColor.z, _TintColor.w);
				    cb0[5] = float4(_Softness, _LightOpacityPower, _OpacityClamp, _OpacityMultiply);
				    cb0[6] = float4(_Fresnel_Exp, _Fresnel, 0.0, 0.0);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[4] = float4(0,0,0,0);
				    cb1[5] = float4(0,0,0,0);
				    cb1[6] = float4(0,0,0,0);
				    cb1[7] = float4(0,0,0,0);
				    cb1[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
				    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
				    cb1[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
				do {
				float4 _t0 = (v2.xyzx + cb1[4].xyzx);
				r0.x = _t0.x;
				r0.y = _t0.y;
				r0.z = _t0.z;
				float4 _t1 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r0.w = _t1.x;
				float4 _t2 = rsqrt(r0.wwww);
				r0.w = _t2.x;
				float4 _t3 = (r0.wwww * r0.xyzx);
				r0.x = _t3.x;
				r0.y = _t3.y;
				r0.z = _t3.z;
				float4 _t4 = float4(((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)), ((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)), ((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)), ((v3.xyzx.x * v3.xyzx.x) + (v3.xyzx.y * v3.xyzx.y) + (v3.xyzx.z * v3.xyzx.z)));
				r0.w = _t4.x;
				float4 _t5 = rsqrt(r0.wwww);
				r0.w = _t5.x;
				float4 _t6 = (r0.wwww * v3.xyzx);
				r1.x = _t6.x;
				r1.y = _t6.y;
				r1.z = _t6.z;
				float4 _t7 = float4(((r1.xyzx.x * r0.xyzx.x) + (r1.xyzx.y * r0.xyzx.y) + (r1.xyzx.z * r0.xyzx.z)), ((r1.xyzx.x * r0.xyzx.x) + (r1.xyzx.y * r0.xyzx.y) + (r1.xyzx.z * r0.xyzx.z)), ((r1.xyzx.x * r0.xyzx.x) + (r1.xyzx.y * r0.xyzx.y) + (r1.xyzx.z * r0.xyzx.z)), ((r1.xyzx.x * r0.xyzx.x) + (r1.xyzx.y * r0.xyzx.y) + (r1.xyzx.z * r0.xyzx.z)));
				r0.x = _t7.x;
				float4 _t8 = max(r0.xxxx, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t8.x;
				float4 _t9 = (r0.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t9.x;
				float4 _t10 = log(r0.xxxx);
				r0.x = _t10.x;
				float4 _t11 = (r0.xxxx * cb0[6].xxxx);
				r0.x = _t11.x;
				float4 _t12 = exp(r0.xxxx);
				r0.x = _t12.x;
				float4 _t13 = (cb0[2].yyyy + cb0[2].xxxx);
				r0.y = _t13.x;
				float4 _t14 = (r0.yyyy + cb0[2].zzzz);
				r0.y = _t14.x;
				float4 _t15 = (r0.yyyy * float4(asfloat(0x3eaaaaabu), asfloat(0x3eaaaaabu), asfloat(0x3eaaaaabu), asfloat(0x3eaaaaabu)));
				r0.y = _t15.x;
				float4 _t16 = log(r0.yyyy);
				r0.y = _t16.x;
				float4 _t17 = (r0.yyyy * cb0[5].yyyy);
				r0.y = _t17.x;
				float4 _t18 = exp(r0.yyyy);
				r0.y = _t18.x;
				float4 _t19 = max(r0.yyyy, cb0[5].zzzz);
				r0.y = _t19.x;
				float4 _t20 = min(r0.yyyy, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.y = _t20.x;
				float4 _t21 = (v5.xxxy / v5.wwww);
				r0.z = _t21.x;
				r0.w = _t21.y;
				r1 = tex2D(_T0, (r0.zwzz).xy);
				float4 _t22 = mad(cb1[7].zzzz, r1.xxxx, cb1[7].wwww);
				r0.z = _t22.x;
				float4 _t23 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r0.zzzz);
				r0.z = _t23.x;
				float4 _t24 = (r0.zzzz + cb1[5].yyyy);
				r0.z = _t24.x;
				float4 _t25 = (v5.zzzz + cb1[5].yyyy);
				r0.w = _t25.x;
				float4 _t26 = max(r0.zzzw, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.z = _t26.x;
				r0.w = _t26.y;
				float4 _t27 = (r0.wwww + r0.zzzz);
				r0.z = _t27.x;
				float4 _t28 = (r0.zzzz / cb0[5].xxxx);
				r0.z = _t28.x;
				float4 _t29 = mad(v1.xyxx, cb0[3].xyxx, cb0[3].zwzz);
				r1.x = _t29.x;
				r1.y = _t29.y;
				r1 = tex2D(_T1, (r1.xyxx).xy);
				r1 = (r1 * v4);
				float4 _t30 = (r1.wwww * cb0[4].wwww);
				r0.w = _t30.x;
				float4 _t31 = (r1.xyzx * cb0[4].xyzx);
				o0.x = _t31.x;
				o0.y = _t31.y;
				o0.z = _t31.z;
				float4 _t32 = (r0.zzzz * r0.wwww);
				r0.z = _t32.x;
				float4 _t33 = (r0.yyyy * r0.zzzz);
				r0.y = _t33.x;
				float4 _t34 = (r0.yyyy * cb0[5].wwww);
				r0.y = _t34.x;
				float4 _t35 = mad(r0.yyyy, r0.xxxx, r0.yyyy);
				r0.x = _t35.x;
				float4 _t36 = mad(cb0[6].yyyy, r0.xxxx, r0.yyyy);
				o0.w = _t36.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Back
			ZTest LEqual
			ZWrite Off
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
