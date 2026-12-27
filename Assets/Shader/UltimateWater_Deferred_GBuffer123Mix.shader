Shader "UltimateWater/Deferred/GBuffer123Mix" {
	Properties {
		_MainTex ("Texture", 2D) = "white" {}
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
			Blend OneMinusSrcAlpha SrcAlpha
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _CameraDepthTexture;
			#define _T0 _CameraDepthTexture
			sampler2D _WaterlessDepthTexture;
			#define _T1 _WaterlessDepthTexture
			sampler2D _CameraGBufferTextureOriginal1;
			#define _T2 _CameraGBufferTextureOriginal1
			sampler2D _CameraGBufferTextureOriginal2;
			#define _T3 _CameraGBufferTextureOriginal2
			sampler2D _CameraGBufferTextureOriginal3;
			#define _T4 _CameraGBufferTextureOriginal3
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
			struct f_out {
				float4 c0 : SV_Target0;
				float4 c1 : SV_Target1;
				float4 c2 : SV_Target2;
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
				float4 cb0[8];
				v0 = input.f0;
				v1 = input.f1;
				do {
				o0 = (v0 * float4(asfloat(0x3f800000u), asfloat(0xbf800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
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
			f_out frag(p_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float4 o1 = float4(0,0,0,0);
				float4 o2 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[8];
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
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
				do {
				r0 = tex2D(_T1, (v1.xyxx).xy);
				float4 _t0 = mad(cb0[7].zzzz, r0.xxxx, cb0[7].wwww);
				r0.x = _t0.x;
				float4 _t1 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r0.xxxx);
				r0.x = _t1.x;
				r1 = tex2D(_T0, (v1.xyxx).xy);
				float4 _t2 = mad(cb0[7].zzzz, r1.xxxx, cb0[7].wwww);
				r0.y = _t2.x;
				float4 _t3 = (float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)) / r0.yyyy);
				r0.y = _t3.x;
				float4 _t4 = (r0.yyyy + r0.xxxx);
				r0.x = _t4.x;
				float4 _t5 = (r0.xxxx * float4(asfloat(0x40a00000u), asfloat(0x40a00000u), asfloat(0x40a00000u), asfloat(0x40a00000u)));
				r0.x = _t5.x;
				float4 _t6 = r0.xxxx;
				o0.w = _t6.x;
				r1 = tex2D(_T2, (v1.xyxx).xy);
				float4 _t7 = r1.xyzx;
				o0.x = _t7.x;
				o0.y = _t7.y;
				o0.z = _t7.z;
				float4 _t8 = r0.xxxx;
				o1.w = _t8.x;
				float4 _t9 = r0.xxxx;
				o2.w = _t9.x;
				r0 = tex2D(_T3, (v1.xyxx).xy);
				float4 _t10 = r0.xyzx;
				o1.x = _t10.x;
				o1.y = _t10.y;
				o1.z = _t10.z;
				r0 = tex2D(_T4, (v1.xyxx).xy);
				float4 _t11 = r0.xyzx;
				o2.x = _t11.x;
				o2.y = _t11.y;
				o2.z = _t11.z;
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
