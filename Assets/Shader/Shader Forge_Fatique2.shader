Shader "Shader Forge/Fatique2" {
	Properties {
		[PerRendererData] _MainTex ("MainTex", 2D) = "white" {}
		_Color1 ("Color1", Vector) = (1,1,1,1)
		_Color2 ("Color2", Vector) = (1,0,0,1)
		_FatigueValue ("FatigueValue", Range(0, 1)) = 0.8402407
		[HideInInspector] _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.5
		[MaterialToggle] PixelSnap ("Pixel snap", Float) = 0
	}
	SubShader {
		Tags { "RenderType"="Transparent" "CanUseSpriteAtlas"="true" "IGNOREPROJECTOR"="true" "PreviewType"="Plane" "QUEUE"="Transparent" }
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
			ZTest LEqual
			ZWrite Off
			Lighting Off
			Blend SrcAlpha OneMinusSrcAlpha
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _MainTex;
			#define _T0 _MainTex
			float _FatigueValue;
			float4 _Color1;
			float4 _Color2;
			float4 _MainTex_ST;
			float4 _TimeEditor;
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : COLOR;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TEXCOORD0;
				float4 f2 : COLOR;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : COLOR;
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
				float oDepth = 0;
				float4 cb0[7];
				float4 cb1[21];
				v0 = input.f0;
				v1 = input.f1;
				v2 = input.f2;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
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
				r0 = (r0 + cb0[3]);
				r1 = (r0.yyyy * cb1[18]);
				r1 = mad(cb1[17], r0.xxxx, r1);
				r1 = mad(cb1[19], r0.zzzz, r1);
				o0 = mad(cb1[20], r0.wwww, r1);
				float4 _t0 = v1.xyxx;
				o1.x = _t0.x;
				o1.y = _t0.y;
				o2 = v2;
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
				float4 v3 = float4(0,0,0,0);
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
				v2 = input.p2;
				v3 = input.pos;
				    cb0[0] = float4(0,0,0,0);
				    cb0[1] = float4(0,0,0,0);
				    cb0[2] = float4(0,0,0,0);
				    cb0[3] = float4(0,0,0,0);
				    cb0[4] = float4(0,0,0,0);
				    cb0[5] = float4(0,0,0,0);
				    cb0[6] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(_TimeEditor.x, _TimeEditor.y, _TimeEditor.z, _TimeEditor.w);
				    cb0[3] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
				    cb0[4] = float4(_Color1.x, _Color1.y, _Color1.z, _Color1.w);
				    cb0[5] = float4(_Color2.x, _Color2.y, _Color2.z, _Color2.w);
				    cb0[6] = float4(_FatigueValue, 0.0, 0.0, 0.0);
				    cb1[0] = float4(0,0,0,0);
				    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
				do {
				float4 _t0 = (cb0[2].yyyy + cb1[0].yyyy);
				r0.x = _t0.x;
				float4 _t1 = (r0.xxxx * cb0[6].xxxx);
				r0.x = _t1.x;
				float4 _t2 = (r0.xxxx * float4(asfloat(0x41000000u), asfloat(0x41000000u), asfloat(0x41000000u), asfloat(0x41000000u)));
				r0.x = _t2.x;
				float _sc3_s, _sc3_c;
				sincos((r0.xxxx).x, _sc3_s, _sc3_c);
				r0.x = _sc3_s;
				float4 _t4 = mad(r0.xxxx, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)), float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)));
				r0.x = _t4.x;
				float4 _t5 = (r0.xxxx * cb0[6].xxxx);
				r0.x = _t5.x;
				float4 _t6 = (cb0[4].xxyz + cb0[5].xxyz);
				r0.y = _t6.x;
				r0.z = _t6.y;
				r0.w = _t6.z;
				float4 _t7 = mad(r0.xxxx, r0.yzwy, cb0[4].xyzx);
				r0.x = _t7.x;
				r0.y = _t7.y;
				r0.z = _t7.z;
				float4 _t8 = mad(v1.xyxx, cb0[3].xyxx, cb0[3].zwzz);
				r1.x = _t8.x;
				r1.y = _t8.y;
				r1 = tex2D(_T0, (r1.xyxx).xy);
				float4 _t9 = (r0.xyzx * r1.xyzx);
				r0.x = _t9.x;
				r0.y = _t9.y;
				r0.z = _t9.z;
				float4 _t10 = (r1.wwww * cb0[4].wwww);
				r0.w = _t10.x;
				r0 = (r0 * v2);
				float4 _t11 = (r0.wwww * r0.xyzx);
				o0.x = _t11.x;
				o0.y = _t11.y;
				o0.z = _t11.z;
				float4 _t12 = r0.wwww;
				o0.w = _t12.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
