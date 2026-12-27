Shader "Particle" {
	Properties {
		_TextureSample0 ("Texture Sample 0", 2D) = "white" {}
		_Color ("Color", Vector) = (1,1,1,0)
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
	SubShader {
		Tags { "RenderType"="Transparent" "IGNOREPROJECTOR"="true" "QUEUE"="Transparent+0" }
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
			ColorMask RGB
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 3.5
			sampler2D _UnboundT0;
						sampler2D _SafeBuiltin_unity_ProbeVolumeSH;
			#define _T0 _UnboundT0

			#define _T1 _SafeBuiltin_unity_ProbeVolumeSH
			float4 _Color;
			float4 _TextureSample0_ST;
			float4 _texcoord_ST;

						float4 _LightColor0;
			#if !defined(UNITY_LIGHT_PROBE_PROXY_VOLUME) || !UNITY_LIGHT_PROBE_PROXY_VOLUME
			float4 unity_ProbeVolumeParams;
			float4x4 unity_ProbeVolumeWorldToObject;
			float3 unity_ProbeVolumeSizeInv;
			float3 unity_ProbeVolumeMin;
			#endif
			struct v2f {
				float4 pos : SV_POSITION;
				float4 o1 : TEXCOORD0;
				float4 o2 : TEXCOORD1;
				float4 o3 : TEXCOORD2;
				float4 o4 : COLOR;
				float4 o5 : TEXCOORD6;
			};
			struct v_in {
				float4 f0 : POSITION;
				float4 f1 : TANGENT;
				float4 f2 : NORMAL;
				float4 f3 : TEXCOORD0;
				float4 f4 : TEXCOORD1;
				float4 f5 : TEXCOORD2;
				float4 f6 : TEXCOORD3;
				float4 f7 : COLOR;
			};
			struct p_in {
				float4 pos : SV_POSITION;
				float4 p1 : TEXCOORD0;
				float4 p2 : TEXCOORD1;
				float4 p3 : TEXCOORD2;
				float4 p4 : COLOR;
				float4 p5 : TEXCOORD6;
			};
			v2f vert(v_in input) {
				bool _retFlag = false;
				float4 v0 = float4(0,0,0,0);
				float4 v1 = float4(0,0,0,0);
				float4 v2 = float4(0,0,0,0);
				float4 v3 = float4(0,0,0,0);
				float4 v4 = float4(0,0,0,0);
				float4 v5 = float4(0,0,0,0);
				float4 v6 = float4(0,0,0,0);
				float4 v7 = float4(0,0,0,0);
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
				float4 cb1[47];
				float4 cb2[21];
				v0 = input.f0;
				v1 = input.f1;
				v2 = input.f2;
				v3 = input.f3;
				v4 = input.f4;
				v5 = input.f5;
				v6 = input.f6;
				v7 = input.f7;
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
				    cb0[6] = float4(_texcoord_ST.x, _texcoord_ST.y, _texcoord_ST.z, _texcoord_ST.w);
				    cb1[0] = float4(0,0,0,0);
				    cb1[1] = float4(0,0,0,0);
				    cb1[2] = float4(0,0,0,0);
				    cb1[3] = float4(0,0,0,0);
				    cb1[4] = float4(0,0,0,0);
				    cb1[5] = float4(0,0,0,0);
				    cb1[6] = float4(0,0,0,0);
				    cb1[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[6] = float4(0.0, 0.0, 0.0, 0.0);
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
				    cb2[17] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[18] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[19] = float4(0.0, 0.0, 0.0, 0.0);
				    cb2[20] = float4(0.0, 0.0, 0.0, 0.0);
				do {
				r0 = (v0.yyyy * cb1[1]);
				r0 = mad(cb1[0], v0.xxxx, r0);
				r0 = mad(cb1[2], v0.zzzz, r0);
				r1 = (r0 + cb1[3]);
				float4 _t0 = mad(cb1[3].xyzx, v0.wwww, r0.xyzx);
				o3.x = _t0.x;
				o3.y = _t0.y;
				o3.z = _t0.z;
				r0 = (r1.yyyy * cb2[18]);
				r0 = mad(cb2[17], r1.xxxx, r0);
				r0 = mad(cb2[19], r1.zzzz, r0);
				o0 = mad(cb2[20], r1.wwww, r0);
				float4 _t1 = mad(v3.xyxx, cb0[6].xyxx, cb0[6].zwzz);
				o1.x = _t1.x;
				o1.y = _t1.y;
				float4 _t2 = float4(((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)), ((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)), ((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)), ((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)));
				r0.x = _t2.x;
				float4 _t3 = float4(((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)), ((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)), ((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)), ((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)));
				r0.y = _t3.x;
				float4 _t4 = float4(((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)), ((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)), ((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)), ((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)));
				r0.z = _t4.x;
				float4 _t5 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r0.w = _t5.x;
				float4 _t6 = rsqrt(r0.wwww);
				r0.w = _t6.x;
				float4 _t7 = (r0.wwww * r0.xyzx);
				o2.x = _t7.x;
				o2.y = _t7.y;
				o2.z = _t7.z;
				o4 = v7;
				o5 = float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u));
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
				float4 v6 = float4(0,0,0,0);
				float4 v7 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[7];
				float4 cb1[47];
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
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(_TextureSample0_ST.x, _TextureSample0_ST.y, _TextureSample0_ST.z, _TextureSample0_ST.w);
				    cb0[5] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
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
				    cb1[22] = float4(0,0,0,0);
				    cb1[23] = float4(0,0,0,0);
				    cb1[24] = float4(0,0,0,0);
				    cb1[25] = float4(0,0,0,0);
				    cb1[26] = float4(0,0,0,0);
				    cb1[27] = float4(0,0,0,0);
				    cb1[28] = float4(0,0,0,0);
				    cb1[29] = float4(0,0,0,0);
				    cb1[30] = float4(0,0,0,0);
				    cb1[31] = float4(0,0,0,0);
				    cb1[32] = float4(0,0,0,0);
				    cb1[33] = float4(0,0,0,0);
				    cb1[34] = float4(0,0,0,0);
				    cb1[35] = float4(0,0,0,0);
				    cb1[36] = float4(0,0,0,0);
				    cb1[37] = float4(0,0,0,0);
				    cb1[38] = float4(0,0,0,0);
				    cb1[39] = float4(0,0,0,0);
				    cb1[40] = float4(0,0,0,0);
				    cb1[41] = float4(0,0,0,0);
				    cb1[42] = float4(0,0,0,0);
				    cb1[43] = float4(0,0,0,0);
				    cb1[44] = float4(0,0,0,0);
				    cb1[45] = float4(0,0,0,0);
				    cb1[46] = float4(0,0,0,0);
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
				    cb1[21] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[22] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[23] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[24] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[25] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[26] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[27] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[28] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[29] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[30] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[31] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[32] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[33] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[34] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[35] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[36] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[37] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[38] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[39] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[40] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[41] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[42] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[43] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[44] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[45] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[46] = float4(unity_OcclusionMaskSelector.x, unity_OcclusionMaskSelector.y, unity_OcclusionMaskSelector.z, unity_OcclusionMaskSelector.w);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[1] = colOf(unity_ProbeVolumeWorldToObject, 0);
				    cb2[2] = colOf(unity_ProbeVolumeWorldToObject, 1);
				    cb2[3] = colOf(unity_ProbeVolumeWorldToObject, 2);
				    cb2[4] = colOf(unity_ProbeVolumeWorldToObject, 3);
				    cb2[0] = float4(unity_ProbeVolumeParams.x, unity_ProbeVolumeParams.y, unity_ProbeVolumeParams.z, unity_ProbeVolumeParams.w);
				    cb2[5] = float4(unity_ProbeVolumeSizeInv.x, unity_ProbeVolumeSizeInv.y, unity_ProbeVolumeSizeInv.z, 0.0);
				    cb2[6] = float4(unity_ProbeVolumeMin.x, unity_ProbeVolumeMin.y, unity_ProbeVolumeMin.z, 0.0);
				do {
				float4 _t0 = _cmpeq(cb2[0].xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t0.x;
				if ((r0.xxxx).x != 0) {
				float4 _t1 = _cmpeq(cb2[0].yyyy, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.x = _t1.x;
				float4 _t2 = (v3.yyyy * cb2[2].xxyz);
				r0.y = _t2.x;
				r0.z = _t2.y;
				r0.w = _t2.z;
				float4 _t3 = mad(cb2[1].xxyz, v3.xxxx, r0.yyzw);
				r0.y = _t3.x;
				r0.z = _t3.y;
				r0.w = _t3.z;
				float4 _t4 = mad(cb2[3].xxyz, v3.zzzz, r0.yyzw);
				r0.y = _t4.x;
				r0.z = _t4.y;
				r0.w = _t4.z;
				float4 _t5 = (r0.yyzw + cb2[4].xxyz);
				r0.y = _t5.x;
				r0.z = _t5.y;
				r0.w = _t5.z;
				float4 _t6 = _movc(r0.xxxx, r0.yzwy, v3.xyzx);
				r0.x = _t6.x;
				r0.y = _t6.y;
				r0.z = _t6.z;
				float4 _t7 = (r0.xyzx + cb2[6].xyzx);
				r0.x = _t7.x;
				r0.y = _t7.y;
				r0.z = _t7.z;
				float4 _t8 = (r0.xxyz * cb2[5].xxyz);
				r0.y = _t8.x;
				r0.z = _t8.y;
				r0.w = _t8.z;
				float4 _t9 = mad(r0.yyyy, float4(asfloat(0x3e800000u), asfloat(0x3e800000u), asfloat(0x3e800000u), asfloat(0x3e800000u)), float4(asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u)));
				r0.y = _t9.x;
				float4 _t10 = mad(cb2[0].zzzz, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)), float4(asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u)));
				r1.x = _t10.x;
				float4 _t11 = max(r0.yyyy, r1.xxxx);
				r0.x = _t11.x;
				r0 = tex2D(_T1, (r0.xzwx).xy);
				} else {
				r0 = float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u));
				}
				float4 _t12 = float4(((r0.x * cb1[46].x) + (r0.y * cb1[46].y) + (r0.z * cb1[46].z) + (r0.w * cb1[46].w)), ((r0.x * cb1[46].x) + (r0.y * cb1[46].y) + (r0.z * cb1[46].z) + (r0.w * cb1[46].w)), ((r0.x * cb1[46].x) + (r0.y * cb1[46].y) + (r0.z * cb1[46].z) + (r0.w * cb1[46].w)), ((r0.x * cb1[46].x) + (r0.y * cb1[46].y) + (r0.z * cb1[46].z) + (r0.w * cb1[46].w)));
				r0.x = _t12.x;
				float4 _t13 = _cmpeq(cb0[2].wwww, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)));
				r0.y = _t13.x;
				float4 _t14 = mad(v1.xxxy, cb0[4].xxxy, cb0[4].zzzw);
				r0.z = _t14.x;
				r0.w = _t14.y;
				r1 = tex2D(_T0, (r0.zwzz).xy);
				float4 _t15 = (r1.xyzx * cb0[5].xyzx);
				r1.x = _t15.x;
				r1.y = _t15.y;
				r1.z = _t15.z;
				float4 _t16 = (r1.xyzx * v4.xyzx);
				r1.x = _t16.x;
				r1.y = _t16.y;
				r1.z = _t16.z;
				float4 _t17 = (r1.xyzx * cb0[2].xyzx);
				o0.x = _t17.x;
				o0.y = _t17.y;
				o0.z = _t17.z;
				float4 _t18 = (r0.xxxx * cb0[2].wwww);
				r0.x = _t18.x;
				float4 _t19 = _movc(r0.yyyy, float4(asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u), asfloat(0x00000000u)), r0.xxxx);
				r0.x = _t19.x;
				float4 _t20 = (r0.xxxx * r1.wwww);
				r0.x = _t20.x;
				float4 _t21 = (r0.xxxx * v4.wwww);
				r0.x = _t21.x;
				float4 _t22 = (r0.xxxx * cb0[5].wwww);
				o0.w = _t22.x;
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
			Blend SrcAlpha One
			ColorMask RGB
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

						float4 _LightColor0;
			#if !defined(UNITY_LIGHT_PROBE_PROXY_VOLUME) || !UNITY_LIGHT_PROBE_PROXY_VOLUME
			float4 unity_ProbeVolumeParams;
			float4x4 unity_ProbeVolumeWorldToObject;
			float3 unity_ProbeVolumeSizeInv;
			float3 unity_ProbeVolumeMin;
			#endif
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
				float4 f1 : TANGENT;
				float4 f2 : NORMAL;
				float4 f3 : TEXCOORD0;
				float4 f4 : TEXCOORD1;
				float4 f5 : TEXCOORD2;
				float4 f6 : TEXCOORD3;
				float4 f7 : COLOR;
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
				float4 v6 = float4(0,0,0,0);
				float4 v7 = float4(0,0,0,0);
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
				float4 cb0[11];
				float4 cb1[47];
				float4 cb2[21];
				v0 = input.f0;
				v1 = input.f1;
				v2 = input.f2;
				v3 = input.f3;
				v4 = input.f4;
				v5 = input.f5;
				v6 = input.f6;
				v7 = input.f7;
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
				r1 = (r0 + cb1[3]);
				r2 = (r1.yyyy * cb2[18]);
				r2 = mad(cb2[17], r1.xxxx, r2);
				r2 = mad(cb2[19], r1.zzzz, r2);
				o0 = mad(cb2[20], r1.wwww, r2);
				float4 _t0 = mad(v3.xyxx, cb0[10].xyxx, cb0[10].zwzz);
				o1.x = _t0.x;
				o1.y = _t0.y;
				float4 _t1 = float4(((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)), ((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)), ((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)), ((v2.xyzx.x * cb1[4].xyzx.x) + (v2.xyzx.y * cb1[4].xyzx.y) + (v2.xyzx.z * cb1[4].xyzx.z)));
				r1.x = _t1.x;
				float4 _t2 = float4(((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)), ((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)), ((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)), ((v2.xyzx.x * cb1[5].xyzx.x) + (v2.xyzx.y * cb1[5].xyzx.y) + (v2.xyzx.z * cb1[5].xyzx.z)));
				r1.y = _t2.x;
				float4 _t3 = float4(((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)), ((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)), ((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)), ((v2.xyzx.x * cb1[6].xyzx.x) + (v2.xyzx.y * cb1[6].xyzx.y) + (v2.xyzx.z * cb1[6].xyzx.z)));
				r1.z = _t3.x;
				float4 _t4 = float4(((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)), ((r1.xyzx.x * r1.xyzx.x) + (r1.xyzx.y * r1.xyzx.y) + (r1.xyzx.z * r1.xyzx.z)));
				r1.w = _t4.x;
				float4 _t5 = rsqrt(r1.wwww);
				r1.w = _t5.x;
				float4 _t6 = (r1.wwww * r1.xyzx);
				o2.x = _t6.x;
				o2.y = _t6.y;
				o2.z = _t6.z;
				float4 _t7 = mad(cb1[3].xyzx, v0.wwww, r0.xyzx);
				o3.x = _t7.x;
				o3.y = _t7.y;
				o3.z = _t7.z;
				r0 = mad(cb1[3], v0.wwww, r0);
				o4 = v7;
				float4 _t8 = (r0.yyyy * cb0[5].xyzx);
				r1.x = _t8.x;
				r1.y = _t8.y;
				r1.z = _t8.z;
				float4 _t9 = mad(cb0[4].xyzx, r0.xxxx, r1.xyzx);
				r1.x = _t9.x;
				r1.y = _t9.y;
				r1.z = _t9.z;
				float4 _t10 = mad(cb0[6].xyzx, r0.zzzz, r1.xyzx);
				r0.x = _t10.x;
				r0.y = _t10.y;
				r0.z = _t10.z;
				float4 _t11 = mad(cb0[7].xyzx, r0.wwww, r0.xyzx);
				o5.x = _t11.x;
				o5.y = _t11.y;
				o5.z = _t11.z;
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
				float4 v6 = float4(0,0,0,0);
				float4 v7 = float4(0,0,0,0);
				float4 r0 = float4(0,0,0,0);
				float4 r1 = float4(0,0,0,0);
				float4 r2 = float4(0,0,0,0);
				float4 r3 = float4(0,0,0,0);
				float4 o0 = float4(0,0,0,0);
				float oDepth = 0;
				float4 cb0[11];
				float4 cb1[47];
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
				    cb0[7] = float4(0,0,0,0);
				    cb0[8] = float4(0,0,0,0);
				    cb0[9] = float4(0,0,0,0);
				    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
				    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
				    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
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
				    cb1[22] = float4(0,0,0,0);
				    cb1[23] = float4(0,0,0,0);
				    cb1[24] = float4(0,0,0,0);
				    cb1[25] = float4(0,0,0,0);
				    cb1[26] = float4(0,0,0,0);
				    cb1[27] = float4(0,0,0,0);
				    cb1[28] = float4(0,0,0,0);
				    cb1[29] = float4(0,0,0,0);
				    cb1[30] = float4(0,0,0,0);
				    cb1[31] = float4(0,0,0,0);
				    cb1[32] = float4(0,0,0,0);
				    cb1[33] = float4(0,0,0,0);
				    cb1[34] = float4(0,0,0,0);
				    cb1[35] = float4(0,0,0,0);
				    cb1[36] = float4(0,0,0,0);
				    cb1[37] = float4(0,0,0,0);
				    cb1[38] = float4(0,0,0,0);
				    cb1[39] = float4(0,0,0,0);
				    cb1[40] = float4(0,0,0,0);
				    cb1[41] = float4(0,0,0,0);
				    cb1[42] = float4(0,0,0,0);
				    cb1[43] = float4(0,0,0,0);
				    cb1[44] = float4(0,0,0,0);
				    cb1[45] = float4(0,0,0,0);
				    cb1[46] = float4(0,0,0,0);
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
				    cb1[21] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[22] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[23] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[24] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[25] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[26] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[27] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[28] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[29] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[30] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[31] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[32] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[33] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[34] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[35] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[36] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[37] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[38] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[39] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[40] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[41] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[42] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[43] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[44] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[45] = float4(0.0, 0.0, 0.0, 0.0);
				    cb1[46] = float4(unity_OcclusionMaskSelector.x, unity_OcclusionMaskSelector.y, unity_OcclusionMaskSelector.z, unity_OcclusionMaskSelector.w);
				    cb2[0] = float4(0,0,0,0);
				    cb2[1] = float4(0,0,0,0);
				    cb2[2] = float4(0,0,0,0);
				    cb2[3] = float4(0,0,0,0);
				    cb2[4] = float4(0,0,0,0);
				    cb2[5] = float4(0,0,0,0);
				    cb2[6] = float4(0,0,0,0);
				    cb2[1] = colOf(unity_ProbeVolumeWorldToObject, 0);
				    cb2[2] = colOf(unity_ProbeVolumeWorldToObject, 1);
				    cb2[3] = colOf(unity_ProbeVolumeWorldToObject, 2);
				    cb2[4] = colOf(unity_ProbeVolumeWorldToObject, 3);
				    cb2[0] = float4(unity_ProbeVolumeParams.x, unity_ProbeVolumeParams.y, unity_ProbeVolumeParams.z, unity_ProbeVolumeParams.w);
				    cb2[5] = float4(unity_ProbeVolumeSizeInv.x, unity_ProbeVolumeSizeInv.y, unity_ProbeVolumeSizeInv.z, 0.0);
				    cb2[6] = float4(unity_ProbeVolumeMin.x, unity_ProbeVolumeMin.y, unity_ProbeVolumeMin.z, 0.0);
				do {
				float4 _t0 = (v3.yyyy * cb0[5].xyzx);
				r0.x = _t0.x;
				r0.y = _t0.y;
				r0.z = _t0.z;
				float4 _t1 = mad(cb0[4].xyzx, v3.xxxx, r0.xyzx);
				r0.x = _t1.x;
				r0.y = _t1.y;
				r0.z = _t1.z;
				float4 _t2 = mad(cb0[6].xyzx, v3.zzzz, r0.xyzx);
				r0.x = _t2.x;
				r0.y = _t2.y;
				r0.z = _t2.z;
				float4 _t3 = (r0.xyzx + cb0[7].xyzx);
				r0.x = _t3.x;
				r0.y = _t3.y;
				r0.z = _t3.z;
				float4 _t4 = _cmpeq(cb2[0].xxxx, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.w = _t4.x;
				if ((r0.wwww).x != 0) {
				float4 _t5 = _cmpeq(cb2[0].yyyy, float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u)));
				r0.w = _t5.x;
				float4 _t6 = (v3.yyyy * cb2[2].xyzx);
				r1.x = _t6.x;
				r1.y = _t6.y;
				r1.z = _t6.z;
				float4 _t7 = mad(cb2[1].xyzx, v3.xxxx, r1.xyzx);
				r1.x = _t7.x;
				r1.y = _t7.y;
				r1.z = _t7.z;
				float4 _t8 = mad(cb2[3].xyzx, v3.zzzz, r1.xyzx);
				r1.x = _t8.x;
				r1.y = _t8.y;
				r1.z = _t8.z;
				float4 _t9 = (r1.xyzx + cb2[4].xyzx);
				r1.x = _t9.x;
				r1.y = _t9.y;
				r1.z = _t9.z;
				float4 _t10 = _movc(r0.wwww, r1.xyzx, v3.xyzx);
				r1.x = _t10.x;
				r1.y = _t10.y;
				r1.z = _t10.z;
				float4 _t11 = (r1.xyzx + cb2[6].xyzx);
				r1.x = _t11.x;
				r1.y = _t11.y;
				r1.z = _t11.z;
				float4 _t12 = (r1.xxyz * cb2[5].xxyz);
				r1.y = _t12.x;
				r1.z = _t12.y;
				r1.w = _t12.z;
				float4 _t13 = mad(r1.yyyy, float4(asfloat(0x3e800000u), asfloat(0x3e800000u), asfloat(0x3e800000u), asfloat(0x3e800000u)), float4(asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u)));
				r0.w = _t13.x;
				float4 _t14 = mad(cb2[0].zzzz, float4(asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u), asfloat(0x3f000000u)), float4(asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u), asfloat(0x3f400000u)));
				r1.y = _t14.x;
				float4 _t15 = max(r0.wwww, r1.yyyy);
				r1.x = _t15.x;
				r1 = tex2D(_T2, (r1.xzwx).xy);
				} else {
				r1 = float4(asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u), asfloat(0x3f800000u));
				}
				float4 _t16 = float4(((r1.x * cb1[46].x) + (r1.y * cb1[46].y) + (r1.z * cb1[46].z) + (r1.w * cb1[46].w)), ((r1.x * cb1[46].x) + (r1.y * cb1[46].y) + (r1.z * cb1[46].z) + (r1.w * cb1[46].w)), ((r1.x * cb1[46].x) + (r1.y * cb1[46].y) + (r1.z * cb1[46].z) + (r1.w * cb1[46].w)), ((r1.x * cb1[46].x) + (r1.y * cb1[46].y) + (r1.z * cb1[46].z) + (r1.w * cb1[46].w)));
				r0.w = _t16.x;
				float4 _t17 = float4(((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)), ((r0.xyzx.x * r0.xyzx.x) + (r0.xyzx.y * r0.xyzx.y) + (r0.xyzx.z * r0.xyzx.z)));
				r0.x = _t17.x;
				r1 = tex2D(_T0, (r0.xxxx).xy);
				float4 _t18 = (r0.wwww * r1.xxxx);
				r0.x = _t18.x;
				float4 _t19 = (r0.xxxx * cb0[2].xyzx);
				r0.x = _t19.x;
				r0.y = _t19.y;
				r0.z = _t19.z;
				float4 _t20 = (cb0[2].xyzx + float4(asfloat(0x358637bdu), asfloat(0x358637bdu), asfloat(0x358637bdu), asfloat(0x00000000u)));
				r1.x = _t20.x;
				r1.y = _t20.y;
				r1.z = _t20.z;
				float4 _t21 = (r0.xyzx / r1.xyzx);
				r0.x = _t21.x;
				r0.y = _t21.y;
				r0.z = _t21.z;
				float4 _t22 = max(r0.yyyy, r0.xxxx);
				r0.x = _t22.x;
				float4 _t23 = max(r0.zzzz, r0.xxxx);
				r0.x = _t23.x;
				float4 _t24 = mad(v1.xxyx, cb0[8].xxyx, cb0[8].zzwz);
				r0.y = _t24.x;
				r0.z = _t24.y;
				r1 = tex2D(_T1, (r0.yzyy).xy);
				float4 _t25 = (r1.xxyz * cb0[9].xxyz);
				r0.y = _t25.x;
				r0.z = _t25.y;
				r0.w = _t25.z;
				float4 _t26 = (r0.yyzw * v4.xxyz);
				r0.y = _t26.x;
				r0.z = _t26.y;
				r0.w = _t26.z;
				float4 _t27 = (r0.yzwy * cb0[2].xyzx);
				o0.x = _t27.x;
				o0.y = _t27.y;
				o0.z = _t27.z;
				float4 _t28 = (r0.xxxx * cb0[2].wwww);
				r0.x = _t28.x;
				float4 _t29 = (r0.xxxx * r1.wwww);
				r0.x = _t29.x;
				float4 _t30 = (r0.xxxx * v4.wwww);
				r0.x = _t30.x;
				float4 _t31 = (r0.xxxx * cb0[9].wwww);
				o0.w = _t31.x;
				_retFlag = true; break;
				} while (false);
				return o0;
			}
			ENDCG
		}
	}
	Fallback Off
}
