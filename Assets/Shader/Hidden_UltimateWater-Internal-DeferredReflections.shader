Shader "Hidden/UltimateWater-Internal-DeferredReflections" {
	Properties {
		_SrcBlend ("", Float) = 1
		_DstBlend ("", Float) = 1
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
			ZWrite Off
			Lighting Off
			Blend Zero Zero
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _CameraDepthTexture;
						sampler2D _SafeBuiltin_unity_SpecCube0;
			#define _T0 _CameraDepthTexture
			sampler2D _CameraGBufferTexture0;
			#define _T1 _CameraGBufferTexture0
			sampler2D _CameraGBufferTexture1;
			#define _T2 _CameraGBufferTexture1
			sampler2D _CameraGBufferTexture2;
			#define _T3 _CameraGBufferTexture2
			sampler2D _GlobalWaterLookupTex;
			#define _T4 _GlobalWaterLookupTex

			#define _T5 _SafeBuiltin_unity_SpecCube0
			float _LightAsQuad;

			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : TEXCOORD1;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : NORMAL;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : TEXCOORD1;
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
				float4 cb0[8];
				float4 cb1[22];
				float4 cb2[7];
				float4 cb3[21];
				v0 = input.f0;
				v1 = input.f1;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(_LightAsQuad, 0.0, 0.0, 0.0);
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
				    cb3[9] = colOf(unity_MatrixV, 0);
				    cb3[10] = colOf(unity_MatrixV, 1);
				    cb3[11] = colOf(unity_MatrixV, 2);
				    cb3[12] = colOf(unity_MatrixV, 3);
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
				    cb3[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb3[16] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb2[1]);
				r0 = mad(cb2[0], v0.xxxx, r0);
				r0 = mad(cb2[2], v0.zzzz, r0);
				r0 = (r0 + cb2[3]);
				r1 = (r0.yyyy * cb3[18]);
				r1 = mad(cb3[17], r0.xxxx, r1);
				r1 = mad(cb3[19], r0.zzzz, r1);
				r1 = mad(cb3[20], r0.wwww, r1);
				o0 = r1;
				float4 _t0 = (r1.yyyy * cb1[5].xxxx);
				r1.y = _t0.x;
				float4 _t1 = (r1.xxwy * float4(asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r2.x = _t1.x;
				r2.z = _t1.y;
				r2.w = _t1.z;
				float4 _t2 = r1.zzzw;
				o1.z = _t2.x;
				o1.w = _t2.y;
				float4 _t3 = (r2.zzzz + r2.xwxx);
				o1.x = _t3.x;
				o1.y = _t3.y;
				float4 _t4 = (r0.yyyy * cb3[10].xyzx);
				r1.x = _t4.x;
				r1.y = _t4.y;
				r1.z = _t4.z;
				float4 _t5 = mad(cb3[9].xyzx, r0.xxxx, r1.xyzx);
				r1.x = _t5.x;
				r1.y = _t5.y;
				r1.z = _t5.z;
				float4 _t6 = mad(cb3[11].xyzx, r0.zzzz, r1.xyzx);
				r0.x = _t6.x;
				r0.y = _t6.y;
				r0.z = _t6.z;
				float4 _t7 = mad(cb3[12].xyzx, r0.wwww, r0.xyzx);
				r0.x = _t7.x;
				r0.y = _t7.y;
				r0.z = _t7.z;
				float4 _t8 = (r0.xyzx * float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x3f800000u), asfloat(0x00000000u)));
				r1.x = _t8.x;
				r1.y = _t8.y;
				r1.z = _t8.z;
				float4 _t9 = mad(r0.xyzx, float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x3f800000u), asfloat(0x00000000u)), v1.xyzx);
				r0.x = _t9.x;
				r0.y = _t9.y;
				r0.z = _t9.z;
				float4 _t10 = mad(cb0[4].xxxx, r0.xyzx, r1.xyzx);
				o2.x = _t10.x;
				o2.y = _t10.y;
				o2.z = _t10.z;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o0;
				o.o1 = o1;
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
				float4 r4 = float4(0,0,0,0);
				float4 r5 = float4(0,0,0,0);
				float4 r6 = float4(0,0,0,0);
				float4 r7 = float4(0,0,0,0);
				float4 r8 = float4(0,0,0,0);
				float4 r9 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[8];
				float4 cb1[22];
				float4 cb2[7];
				float4 cb3[21];
				v0 = input.pos;
				v1 = input.p1;
				v2 = input.p2;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[6] = float4(0,0,0,0);
				    cb0[7] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
				    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
				    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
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
				    cb1[21] = float4(0,0,0,0);
				    cb1[18] = colOf(unity_CameraToWorld, 0);
				    cb1[19] = colOf(unity_CameraToWorld, 1);
				    cb1[20] = colOf(unity_CameraToWorld, 2);
				    cb1[21] = colOf(unity_CameraToWorld, 3);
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
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[0] = float4(unity_SpecCube0_BoxMax.x, unity_SpecCube0_BoxMax.y, unity_SpecCube0_BoxMax.z, unity_SpecCube0_BoxMax.w);
				    cb2[1] = float4(unity_SpecCube0_BoxMin.x, unity_SpecCube0_BoxMin.y, unity_SpecCube0_BoxMin.z, unity_SpecCube0_BoxMin.w);
				    cb2[2] = float4(unity_SpecCube0_ProbePosition.x, unity_SpecCube0_ProbePosition.y, unity_SpecCube0_ProbePosition.z, unity_SpecCube0_ProbePosition.w);
				    cb2[3] = float4(unity_SpecCube0_HDR.x, unity_SpecCube0_HDR.y, unity_SpecCube0_HDR.z, unity_SpecCube0_HDR.w);
				    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[6] = float4(unity_SpecCube1_ProbePosition.x, unity_SpecCube1_ProbePosition.y, unity_SpecCube1_ProbePosition.z, unity_SpecCube1_ProbePosition.w);
				do {
				float4 _t0 = (cb0[5].zzzz / v2.zzzz);
				r0.x = _t0.x;
				float4 _t1 = (r0.xxxx * v2.xyzx);
				r0.x = _t1.x;
				r0.y = _t1.y;
				r0.z = _t1.z;
				float4 _t2 = (v1.xyxx / v1.wwww);
				r1.x = _t2.x;
				r1.y = _t2.y;
				r2 = tex2D(_T0, (r1.xyxx).xy);
				float4 _t3 = mad(cb0[7].xxxx, r2.xxxx, cb0[7].yyyy);
				r0.w = _t3.x;
				float4 _t4 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r0.wwww);
				r0.w = _t4.x;
				float4 _t5 = (r0.wwww * r0.xyzx);
				r0.x = _t5.x;
				r0.y = _t5.y;
				r0.z = _t5.z;
				float4 _t6 = (r0.yyyy * cb1[19].xyzx);
				r2.x = _t6.x;
				r2.y = _t6.y;
				r2.z = _t6.z;
				float4 _t7 = mad(cb1[18].xyxz, r0.xxxx, r2.xyxz);
				r0.x = _t7.x;
				r0.y = _t7.y;
				r0.w = _t7.z;
				float4 _t8 = mad(cb1[20].xyzx, r0.zzzz, r0.xywx);
				r0.x = _t8.x;
				r0.y = _t8.y;
				r0.z = _t8.z;
				float4 _t9 = (r0.xyzx + cb1[21].xyzx);
				r0.x = _t9.x;
				r0.y = _t9.y;
				r0.z = _t9.z;
				r2 = tex2D(_T1, (r1.xyxx).xy);
				r3 = tex2D(_T2, (r1.xyxx).xy);
				r1 = tex2D(_T3, (r1.xyxx).xy);
				float4 _t10 = float4(asfloat(0x3ec00000u), asfloat(0x3ec00000u), asfloat(0x3ec00000u), asfloat(0x3ec00000u));
				r2.y = _t10.x;
				r2 = tex2D(_T4, (r2.xyxx).xy);
				float4 _t11 = mad(r1.xyzx, float4(asfloat(0x40000000u), asfloat(0x40000000u), asfloat(0x40000000u), asfloat(0x00000000u)), float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x00000000u)));
				r1.x = _t11.x;
				r1.y = _t11.y;
				r1.z = _t11.z;
				float4 _t12 = float4(((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)));
				r0.w = _t12.x;
				float4 _t13 = rsqrt(r0.wwww);
				r0.w = _t13.x;
				float4 _t14 = (r0.wwww * r1.xyzx);
				r1.x = _t14.x;
				r1.y = _t14.y;
				r1.z = _t14.z;
				float4 _t15 = (r0.xyzx + cb0[4].xyzx);
				r4.x = _t15.x;
				r4.y = _t15.y;
				r4.z = _t15.z;
				float4 _t16 = float4(((r4.xyzx.x * r4.xyzx.x) + (r4.xyzx.y * r4.xyzx.y) + (r4.xyzx.z * r4.xyzx.z)), ((r4.xyzx.x * r4.xyzx.x) + (r4.xyzx.y * r4.xyzx.y) + (r4.xyzx.z * r4.xyzx.z)), ((r4.xyzx.x * r4.xyzx.x) + (r4.xyzx.y * r4.xyzx.y) + (r4.xyzx.z * r4.xyzx.z)), ((r4.xyzx.x * r4.xyzx.x) + (r4.xyzx.y * r4.xyzx.y) + (r4.xyzx.z * r4.xyzx.z)));
				r0.w = _t16.x;
				float4 _t17 = rsqrt(r0.wwww);
				r0.w = _t17.x;
				float4 _t18 = (r0.wwww * r4.xyzx);
				r4.x = _t18.x;
				r4.y = _t18.y;
				r4.z = _t18.z;
				float4 _t19 = max(r3.yyyy, r3.xxxx);
				r0.w = _t19.x;
				float4 _t20 = max(r3.zzzz, r0.wwww);
				r0.w = _t20.x;
				float4 _t21 = (r0.wwww + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.w = _t21.x;
				float4 _t22 = float4(((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)), ((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)), ((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)), ((r4.xyzx.x * r1.xyzx.x) + (r4.xyzx.y * r1.xyzx.y) + (r4.xyzx.z * r1.xyzx.z)));
				r1.w = _t22.x;
				float4 _t23 = (r1.wwww + r1.wwww);
				r1.w = _t23.x;
				float4 _t24 = mad(r1.xxzy, r1.wwww, r4.xxzy);
				r5.x = _t24.x;
				r5.z = _t24.y;
				r5.w = _t24.z;
				float4 _t25 = r5.wwww;
				r5.y = _t25.x;
				float4 _t26 = _cmplt(float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), cb2[2].wwww);
				r1.w = _t26.x;
				if ((r1.wwww).x != 0) {
				float4 _t27 = (cb2[1].xyzx + cb2[6].wwww);
				r6.x = _t27.x;
				r6.y = _t27.y;
				r6.z = _t27.z;
				float4 _t28 = (cb2[0].xyzx + cb2[6].wwww);
				r7.x = _t28.x;
				r7.y = _t28.y;
				r7.z = _t28.z;
				float4 _t29 = float4(((r5.xyzx.x * r5.xyzx.x) + (r5.xyzx.y * r5.xyzx.y) + (r5.xyzx.z * r5.xyzx.z)), ((r5.xyzx.x * r5.xyzx.x) + (r5.xyzx.y * r5.xyzx.y) + (r5.xyzx.z * r5.xyzx.z)), ((r5.xyzx.x * r5.xyzx.x) + (r5.xyzx.y * r5.xyzx.y) + (r5.xyzx.z * r5.xyzx.z)), ((r5.xyzx.x * r5.xyzx.x) + (r5.xyzx.y * r5.xyzx.y) + (r5.xyzx.z * r5.xyzx.z)));
				r1.w = _t29.x;
				float4 _t30 = rsqrt(r1.wwww);
				r1.w = _t30.x;
				float4 _t31 = (r1.wwww * r5.xyzx);
				r8.x = _t31.x;
				r8.y = _t31.y;
				r8.z = _t31.z;
				float4 _t32 = (r0.xyzx + r7.xyzx);
				r7.x = _t32.x;
				r7.y = _t32.y;
				r7.z = _t32.z;
				float4 _t33 = (r7.xyzx / r8.xyzx);
				r7.x = _t33.x;
				r7.y = _t33.y;
				r7.z = _t33.z;
				float4 _t34 = (r0.xyzx + r6.xyzx);
				r6.x = _t34.x;
				r6.y = _t34.y;
				r6.z = _t34.z;
				float4 _t35 = (r6.xyzx / r8.xyzx);
				r6.x = _t35.x;
				r6.y = _t35.y;
				r6.z = _t35.z;
				float4 _t36 = _cmplt(float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), r8.xyzx);
				r9.x = _t36.x;
				r9.y = _t36.y;
				r9.z = _t36.z;
				float4 _t37 = _movc(r9.xyzx, r7.xyzx, r6.xyzx);
				r6.x = _t37.x;
				r6.y = _t37.y;
				r6.z = _t37.z;
				float4 _t38 = min(r6.yyyy, r6.xxxx);
				r1.w = _t38.x;
				float4 _t39 = min(r6.zzzz, r1.wwww);
				r1.w = _t39.x;
				float4 _t40 = (r0.xyzx + cb2[2].xyzx);
				r6.x = _t40.x;
				r6.y = _t40.y;
				r6.z = _t40.z;
				float4 _t41 = mad(r8.xyzx, r1.wwww, r6.xyzx);
				r5.x = _t41.x;
				r5.y = _t41.y;
				r5.z = _t41.z;
				}
				float4 _t42 = (r3.wwww + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r1.w = _t42.x;
				float4 _t43 = mad(r1.wwww, float4(asfloat(0x3f333333u), asfloat(0x3f333333u), asfloat(0x3f333333u), asfloat(0x3f333333u)), float4(asfloat(0x3fd9999au), asfloat(0x3fd9999au), asfloat(0x3fd9999au), asfloat(0x3fd9999au)));
				r2.w = _t43.x;
				float4 _t44 = (r1.wwww * r2.wwww);
				r2.w = _t44.x;
				float4 _t45 = (r2.wwww * float4(asfloat(0x40e00000u), asfloat(0x40e00000u), asfloat(0x40e00000u), asfloat(0x40e00000u)));
				r2.w = _t45.x;
				r5 = tex2D(_T5, (r5.xyzx).xy);
				float4 _t46 = (r5.wwww + float4(asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u)));
				r2.w = _t46.x;
				float4 _t47 = mad(cb2[3].wwww, r2.wwww, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r2.w = _t47.x;
				float4 _t48 = log(r2.wwww);
				r2.w = _t48.x;
				float4 _t49 = (r2.wwww * cb2[3].yyyy);
				r2.w = _t49.x;
				float4 _t50 = exp(r2.wwww);
				r2.w = _t50.x;
				float4 _t51 = (r2.wwww * cb2[3].xxxx);
				r2.w = _t51.x;
				float4 _t52 = (r5.xyzx * r2.wwww);
				r5.x = _t52.x;
				r5.y = _t52.y;
				r5.z = _t52.z;
				float4 _t53 = float4(((r1.xyzx.x * r4.xyzx.x) + (r1.xyzx.y * r4.xyzx.y) + (r1.xyzx.z * r4.xyzx.z)), ((r1.xyzx.x * r4.xyzx.x) + (r1.xyzx.y * r4.xyzx.y) + (r1.xyzx.z * r4.xyzx.z)), ((r1.xyzx.x * r4.xyzx.x) + (r1.xyzx.y * r4.xyzx.y) + (r1.xyzx.z * r4.xyzx.z)), ((r1.xyzx.x * r4.xyzx.x) + (r1.xyzx.y * r4.xyzx.y) + (r1.xyzx.z * r4.xyzx.z)));
				r1.x = _t53.x;
				float4 _t54 = (r1.wwww * r1.wwww);
				r1.y = _t54.x;
				float4 _t55 = mad(r1.yyyy, r1.yyyy, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r1.y = _t55.x;
				float4 _t56 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r1.yyyy);
				r1.y = _t56.x;
				float4 _t57 = (r0.wwww + r3.wwww);
				r0.w = _t57.x;
				float4 _t58 = (r0.wwww + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.w = _t58.x;
				float4 _t59 = (r5.xxyz * r1.yyyy);
				r1.y = _t59.x;
				r1.z = _t59.y;
				r1.w = _t59.z;
				float4 _t60 = (r1.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r1.x = _t60.x;
				float4 _t61 = (r1.xxxx * r1.xxxx);
				r2.w = _t61.x;
				float4 _t62 = (r2.wwww * r2.wwww);
				r2.w = _t62.x;
				float4 _t63 = (r1.xxxx * r2.wwww);
				r1.x = _t63.x;
				float4 _t64 = (r3.xyzx + r0.wwww);
				r4.x = _t64.x;
				r4.y = _t64.y;
				r4.z = _t64.z;
				float4 _t65 = mad(r1.xxxx, r4.xyzx, r3.xyzx);
				r3.x = _t65.x;
				r3.y = _t65.y;
				r3.z = _t65.z;
				float4 _t66 = (r1.yzwy * r3.xyzx);
				r1.x = _t66.x;
				r1.y = _t66.y;
				r1.z = _t66.z;
				float4 _t67 = (r0.xyzx + cb2[0].xyzx);
				r3.x = _t67.x;
				r3.y = _t67.y;
				r3.z = _t67.z;
				float4 _t68 = (r0.xyzx + cb2[1].xyzx);
				r0.x = _t68.x;
				r0.y = _t68.y;
				r0.z = _t68.z;
				float4 _t69 = max(r0.xyzx, r3.xyzx);
				r0.x = _t69.x;
				r0.y = _t69.y;
				r0.z = _t69.z;
				float4 _t70 = max(r0.xyzx, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.x = _t70.x;
				r0.y = _t70.y;
				r0.z = _t70.z;
				float4 _t71 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r0.x = _t71.x;
				float4 _t72 = sqrt(r0.xxxx);
				r0.x = _t72.x;
				float4 _t73 = (r0.xxxx / cb2[6].wwww);
				r0.x = _t73.x;
				float4 _t74 = (r0.xxxx + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				o0.w = _t74.x;
				float4 _t75 = (r2.xyzx * r1.xyzx);
				o0.x = _t75.x;
				o0.y = _t75.y;
				o0.z = _t75.z;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
		Pass {
			Cull Back
			ZTest Always
			ZWrite Off
			Lighting Off
			Blend Zero Zero
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _CameraReflectionsTexture;
			#define _T0 _CameraReflectionsTexture
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o0 : TEXCOORD0;
			};
			struct v_in {
				float4 f0 : POSITION;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p0 : TEXCOORD0;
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
				r0 = mad(cb2[20], r0.wwww, r1);
				float4 _t0 = (r0.yyyy * cb0[5].xxxx);
				r1.x = _t0.x;
				float4 _t1 = (r1.xxxx * float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r1.w = _t1.x;
				float4 _t2 = (r0.xxwx * float4(asfloat(0x3f000000u), asfloat(0x00000000u), asfloat(0x3f000000u), asfloat(0x00000000u)));
				r1.x = _t2.x;
				r1.z = _t2.y;
				o1 = r0;
				float4 _t3 = (r1.zzzz + r1.xwxx);
				o0.x = _t3.x;
				o0.y = _t3.y;
				_retFlag = true; break;
				} while (false);
				v2f o;
				o.pos = o1;
				o.o0 = o0;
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
				v0 = input.p0;
				v1 = input.pos;
				do {
				r0 = tex2D(_T0, (v0.xyxx).xy);
				o0 = exp(r0);
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
