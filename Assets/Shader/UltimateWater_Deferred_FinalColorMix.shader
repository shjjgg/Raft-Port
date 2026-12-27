Shader "UltimateWater/Deferred/FinalColorMix" {
	Properties {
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
			sampler2D _CameraDepthTexture;
			#define _T0 _CameraDepthTexture
			sampler2D _WaterlessDepthTexture;
			#define _T1 _WaterlessDepthTexture
			sampler2D _CameraGBufferTexture0;
			#define _T2 _CameraGBufferTexture0
			sampler2D _CameraGBufferTexture1;
			#define _T3 _CameraGBufferTexture1
			sampler2D _CameraGBufferTexture2;
			#define _T4 _CameraGBufferTexture2
			sampler2D _GlobalWaterLookupTex;
			#define _T5 _GlobalWaterLookupTex
			sampler2D _RefractionTex;
			#define _T6 _RefractionTex
			sampler2D _WaterColorTex;
			#define _T7 _WaterColorTex
			float _EdgeBlendFactorInv;
			float4x4 UNITY_MATRIX_VP_INVERSE;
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
				float4 cb0[57];
				float4 cb1[8];
				float4 cb2[7];
				v0 = input.f0;
				v1 = input.f1;
				do {
				o0 = v0;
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
				float4 r4 = float4(0,0,0,0);
				float4 r5 = float4(0,0,0,0);
				float4 r6 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[57];
				float4 cb1[8];
				float4 cb2[7];
				v0 = input.pos;
				v1 = input.p1;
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
				    cb0[16] = float4(0,0,0,0);
				    cb0[17] = float4(0,0,0,0);
				    cb0[18] = float4(0,0,0,0);
				    cb0[19] = float4(0,0,0,0);
				    cb0[20] = float4(0,0,0,0);
				    cb0[21] = float4(0,0,0,0);
				    cb0[22] = float4(0,0,0,0);
				    cb0[23] = float4(0,0,0,0);
				    cb0[24] = float4(0,0,0,0);
				    cb0[25] = float4(0,0,0,0);
				    cb0[26] = float4(0,0,0,0);
				    cb0[27] = float4(0,0,0,0);
				    cb0[28] = float4(0,0,0,0);
				    cb0[29] = float4(0,0,0,0);
				    cb0[30] = float4(0,0,0,0);
				    cb0[31] = float4(0,0,0,0);
				    cb0[32] = float4(0,0,0,0);
				    cb0[33] = float4(0,0,0,0);
				    cb0[34] = float4(0,0,0,0);
				    cb0[35] = float4(0,0,0,0);
				    cb0[36] = float4(0,0,0,0);
				    cb0[37] = float4(0,0,0,0);
				    cb0[38] = float4(0,0,0,0);
				    cb0[39] = float4(0,0,0,0);
				    cb0[40] = float4(0,0,0,0);
				    cb0[41] = float4(0,0,0,0);
				    cb0[42] = float4(0,0,0,0);
				    cb0[43] = float4(0,0,0,0);
				    cb0[44] = float4(0,0,0,0);
				    cb0[45] = float4(0,0,0,0);
				    cb0[46] = float4(0,0,0,0);
				    cb0[47] = float4(0,0,0,0);
				    cb0[48] = float4(0,0,0,0);
				    cb0[49] = float4(0,0,0,0);
				    cb0[50] = float4(0,0,0,0);
				    cb0[51] = float4(0,0,0,0);
				    cb0[52] = float4(0,0,0,0);
				    cb0[53] = float4(0,0,0,0);
				    cb0[54] = float4(0,0,0,0);
				    cb0[55] = float4(0,0,0,0);
				    cb0[56] = float4(0,0,0,0);
				    cb0[53] = colOf(UNITY_MATRIX_VP_INVERSE, 0);
				    cb0[54] = colOf(UNITY_MATRIX_VP_INVERSE, 1);
				    cb0[55] = colOf(UNITY_MATRIX_VP_INVERSE, 2);
				    cb0[56] = colOf(UNITY_MATRIX_VP_INVERSE, 3);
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
				    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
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
				    cb1[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[6] = float4(_EdgeBlendFactorInv, 0.0, 0.0, 0.0);
				do {
				r0 = tex2D(_T0, (v1.xyxx).xy);
				r1 = tex2D(_T1, (v1.xyxx).xy);
				float4 _t0 = _cmplt(r1.xxxx, r0.xxxx);
				r0.y = _t0.x;
				if ((r0.yyyy).x != 0) {
				r2 = tex2D(_T2, (v1.xyxx).xy);
				r3 = tex2D(_T3, (v1.xyxx).xy);
				r4 = tex2D(_T4, (v1.xyxx).xy);
				float4 _t1 = r2.wwww;
				r5.x = _t1.x;
				float4 _t2 = float4(asfloat(0x3e000000u), asfloat(0x3e000000u), asfloat(0x3e000000u), asfloat(0x3e000000u));
				r5.y = _t2.x;
				r5 = tex2D(_T5, (r5.xyxx).xy);
				float4 _t3 = mad(r4.xxyz, float4(asfloat(0x00000000u), asfloat(0x40000000u), asfloat(0x40000000u), asfloat(0x40000000u)), float4(asfloat(0x00000000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0xbf800000u)));
				r0.y = _t3.x;
				r0.z = _t3.y;
				r0.w = _t3.z;
				float4 _t4 = mad(v1.xxyx, float4(asfloat(0x00000000u), asfloat(0x40000000u), asfloat(0x40000000u), asfloat(0x00000000u)), float4(asfloat(0x00000000u), asfloat(0xbf800000u), asfloat(0xbf800000u), asfloat(0x00000000u)));
				r1.y = _t4.x;
				r1.z = _t4.y;
				r6 = (r1.zzzz * cb0[54]);
				r6 = mad(cb0[53], r1.yyyy, r6);
				r6 = mad(cb0[55], r0.xxxx, r6);
				r6 = (r6 + cb0[56]);
				float4 _t5 = (r6.xxyz / r6.wwww);
				r1.y = _t5.x;
				r1.z = _t5.y;
				r1.w = _t5.z;
				float4 _t6 = mad(cb1[7].zzzz, r0.xxxx, cb1[7].wwww);
				r0.x = _t6.x;
				float4 _t7 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r0.xxxx);
				r0.x = _t7.x;
				float4 _t8 = mad(cb1[7].zzzz, r1.xxxx, cb1[7].wwww);
				r1.x = _t8.x;
				float4 _t9 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r1.xxxx);
				r1.x = _t9.x;
				float4 _t10 = (r1.yyzw + cb1[4].xxyz);
				r1.y = _t10.x;
				r1.z = _t10.y;
				r1.w = _t10.z;
				float4 _t11 = float4(((r1.yzwy.x * r1.yzwy.x) + (r1.yzwy.y * r1.yzwy.y) + (r1.yzwy.z * r1.yzwy.z)), ((r1.yzwy.x * r1.yzwy.x) + (r1.yzwy.y * r1.yzwy.y) + (r1.yzwy.z * r1.yzwy.z)), ((r1.yzwy.x * r1.yzwy.x) + (r1.yzwy.y * r1.yzwy.y) + (r1.yzwy.z * r1.yzwy.z)), ((r1.yzwy.x * r1.yzwy.x) + (r1.yzwy.y * r1.yzwy.y) + (r1.yzwy.z * r1.yzwy.z)));
				r2.y = _t11.x;
				float4 _t12 = rsqrt(r2.yyyy);
				r2.y = _t12.x;
				float4 _t13 = (r1.yyzw * r2.yyyy);
				r1.y = _t13.x;
				r1.z = _t13.y;
				r1.w = _t13.z;
				float4 _t14 = _cmplt(r4.wwww, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r2.y = _t14.x;
				float4 _t15 = (r5.wwww * float4(asfloat(0x3d23d70au), asfloat(0x3d23d70au), asfloat(0x3d23d70au), asfloat(0x3d23d70au)));
				r2.z = _t15.x;
				float4 _t16 = (r0.ywyy * r2.zzzz);
				r4.x = _t16.x;
				r4.y = _t16.y;
				float4 _t17 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
				r4.z = _t17.x;
				float4 _t18 = (r4.xyzx + v1.xywx);
				r6.x = _t18.x;
				r6.y = _t18.y;
				r6.z = _t18.z;
				r6 = tex2D(_T1, (r6.xyxx).xy);
				float4 _t19 = mad(cb1[7].zzzz, r6.xxxx, cb1[7].wwww);
				r2.z = _t19.x;
				float4 _t20 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r2.zzzz);
				r2.z = _t20.x;
				float4 _t21 = (r0.xxxx + r2.zzzz);
				r2.z = _t21.x;
				float4 _t22 = (r2.zzzz * float4(asfloat(0x40800000u), asfloat(0x40800000u), asfloat(0x40800000u), asfloat(0x40800000u)));
				r2.z = _t22.x;
				float4 _t23 = mad(r4.xyzx, r2.zzzz, v1.xywx);
				r4.x = _t23.x;
				r4.y = _t23.y;
				r4.z = _t23.z;
				r6 = tex2D(_T6, (r4.xyxx).xy);
				r4 = tex2D(_T1, (r4.xyxx).xy);
				float4 _t24 = mad(cb1[7].zzzz, r4.xxxx, cb1[7].wwww);
				r2.z = _t24.x;
				float4 _t25 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r2.zzzz);
				r2.z = _t25.x;
				float4 _t26 = (r0.xxxx + r2.zzzz);
				r2.z = _t26.x;
				float4 _t27 = (r2.zzzz * r5.xyzx);
				r4.x = _t27.x;
				r4.y = _t27.y;
				r4.z = _t27.z;
				float4 _t28 = (r4.xyzx * float4(asfloat(0x3fb8aa3bu), asfloat(0x3fb8aa3bu), asfloat(0x3fb8aa3bu), asfloat(0x00000000u)));
				r4.x = _t28.x;
				r4.y = _t28.y;
				r4.z = _t28.z;
				float4 _t29 = exp(r4.xyzx);
				r4.x = _t29.x;
				r4.y = _t29.y;
				r4.z = _t29.z;
				float4 _t30 = _cmplt(r2.zzzz, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r2.z = _t30.x;
				float4 _t31 = _movc(r2.zzzz, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), r4.xyzx);
				r4.x = _t31.x;
				r4.y = _t31.y;
				r4.z = _t31.z;
				float4 _t32 = (r6.xyzx * r4.xyzx);
				r4.x = _t32.x;
				r4.y = _t32.y;
				r4.z = _t32.z;
				float4 _t33 = _movc(r2.yyyy, r6.xyzx, r4.xyzx);
				r4.x = _t33.x;
				r4.y = _t33.y;
				r4.z = _t33.z;
				r5 = tex2D(_T7, (v1.xyxx).xy);
				float4 _t34 = float4(((r0.yzwy.x * r1.yzwy.x) + (r0.yzwy.y * r1.yzwy.y) + (r0.yzwy.z * r1.yzwy.z)), ((r0.yzwy.x * r1.yzwy.x) + (r0.yzwy.y * r1.yzwy.y) + (r0.yzwy.z * r1.yzwy.z)), ((r0.yzwy.x * r1.yzwy.x) + (r0.yzwy.y * r1.yzwy.y) + (r0.yzwy.z * r1.yzwy.z)), ((r0.yzwy.x * r1.yzwy.x) + (r0.yzwy.y * r1.yzwy.y) + (r0.yzwy.z * r1.yzwy.z)));
				r0.y = _t34.x;
				float4 _t35 = max(r0.yyyy, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r3.x = _t35.x;
				float4 _t36 = mad(r3.xxxx, r3.xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.y = _t36.x;
				float4 _t37 = _cmpge(float4(asfloat(0x3f100004u), asfloat(0x3f100004u), asfloat(0x3f100004u), asfloat(0x3f100004u)), r0.yyyy);
				r0.z = _t37.x;
				float4 _t38 = _bitnot(r0.zzzz);
				r0.w = _t38.x;
				float4 _t39 = mad(r0.yyyy, float4(asfloat(0x3fe38e32u), asfloat(0x3fe38e32u), asfloat(0x3fe38e32u), asfloat(0x3fe38e32u)), float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.y = _t39.x;
				float4 _t40 = sqrt(r0.yyyy);
				r0.y = _t40.x;
				float4 _t41 = _movc(r0.zzzz, r0.yyyy, r3.xxxx);
				r6.x = _t41.x;
				float4 _t42 = float4(asfloat(0x00000000u), asfloat(0x3ca71de7u), asfloat(0x3ca71de7u), asfloat(0x3ca71de7u));
				r6.y = _t42.x;
				r6.z = _t42.y;
				r6.w = _t42.z;
				r3 = _movc(r2.yyyy, r6, r3);
				float4 _t43 = _bitand(r0.wwww, r2.yyyy);
				r0.y = _t43.x;
				r6 = (r3 + float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				float4 _t44 = (r6.xxxx * r6.xxxx);
				r0.z = _t44.x;
				float4 _t45 = (r0.zzzz * r0.zzzz);
				r0.z = _t45.x;
				float4 _t46 = (r6.xxxx * r0.zzzz);
				r0.z = _t46.x;
				float4 _t47 = mad(r0.zzzz, r6.yyzw, r3.yyzw);
				r1.y = _t47.x;
				r1.z = _t47.y;
				r1.w = _t47.z;
				float4 _t48 = (r1.yyzw + float4(asfloat(0x00000000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r1.y = _t48.x;
				r1.z = _t48.y;
				r1.w = _t48.z;
				float4 _t49 = _movc(r0.yyyy, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), r1.yyzw);
				r0.y = _t49.x;
				r0.z = _t49.y;
				r0.w = _t49.z;
				float4 _t50 = (r0.yyzw * r4.xxyz);
				r0.y = _t50.x;
				r0.z = _t50.y;
				r0.w = _t50.z;
				float4 _t51 = (cb2[6].xxxx * float4(asfloat(0x3f19999au), asfloat(0x3f19999au), asfloat(0x3f19999au), asfloat(0x3f19999au)));
				r1.y = _t51.x;
				float4 _t52 = (r0.xxxx + r1.xxxx);
				r0.x = _t52.x;
				float4 _t53 = (r0.xxxx * r1.yyyy);
				r0.x = _t53.x;
				r1 = tex2D(_T6, (v1.xyxx).xy);
				float4 _t54 = mad(r0.yyzw, r2.xxxx, r5.xxyz);
				r0.y = _t54.x;
				r0.z = _t54.y;
				r0.w = _t54.z;
				float4 _t55 = (r1.xxyz + r0.yyzw);
				r0.y = _t55.x;
				r0.z = _t55.y;
				r0.w = _t55.z;
				float4 _t56 = mad(r0.xxxx, r0.yzwy, r1.xyzx);
				o0.x = _t56.x;
				o0.y = _t56.y;
				o0.z = _t56.z;
				float4 _t57 = float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u));
				o0.w = _t57.x;
				_retFlag = true; break;
				} else {
				o0 = tex2D(_T6, (v1.xyxx).xy);
				_retFlag = true; break;
				}
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
