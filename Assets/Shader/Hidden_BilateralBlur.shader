// P5 直译：Hidden/BilateralBlur（13 pass；VolumetricLightRenderer 的降采样/双边上采样链）
// 来源：原版 globalgamemanagers.assets 该 Shader 的 DXBC（5 段 VS + 9 段 PS，m_BlobIndex→子程序映射经 passinfo 核对）。
// 各 pass 对应（原版 m_ParsedForm 13 pass，全部 Cull Off / ZTest Always / ZWrite Off / Blend Off / Lighting Off / Fog Off）：
//   p0  (VS__0,PS__1)   t0=_CameraDepthTexture t1=_MainTex      → 权重对同一 uv 归一化，等价输出 _MainTex.xyzw
//   p1  (VS__0,PS__2)   同 p0
//   p2  (VS__0,PS__3)   t0=_HalfResDepthBuffer t1=_MainTex      → 同 p0（归一化后等价 _MainTex 拷贝）
//   p3  (VS__0,PS__4)   同 p2
//   p4  (VS__5,PS__6)   t0=_CameraDepthTexture                  → 2x2 深度 min/max 降采样（棋盘奇偶选 min/max，输出 R）
//   p5  (VS__7,PS__8)   t0=_CameraDepthTexture t1=_HalfResDepthBuffer t2=_HalfResColor
//                       → 双边上采样：4 个半分辨率深度 tap 与全分辨率深度比较，选深度最近者取 _HalfResColor
//   p6  (VS__9,PS__6)   t0=_HalfResDepthBuffer                  → 2x2 深度 min/max 降采样
//   p7  (VS__10,PS__8)  t0=_CameraDepthTexture t1=_QuarterResDepthBuffer t2=_QuarterResColor → 同 p5（1/4 分辨率）
//   p8  (VS__0,PS__11)  t0=_QuarterResDepthBuffer t1=_MainTex   → 等价 _MainTex 拷贝
//   p9  (VS__0,PS__12)  同 p8
//   p10 (VS__5,PS__6)   t0=_CameraDepthTexture                  → 同 p4
//   p11 (VS__9,PS__6)   t0=_HalfResDepthBuffer                  → 同 p6
//   p12 (VS__0,PS__13)  t0=_Source t1=_HalfResColor cb._Source_TexelSize
//                       → o.w = src.a*hrc.a ; o.xyz = src.rgb*hrc.a + hrc.rgb；_Source_TexelSize.y<0 时翻转 V（D3D RT 上下翻转）
Shader "Hidden/BilateralBlur"
{
	Properties
	{
		_MainTex ("Texture", any) = "" {}
	}

	CGINCLUDE
	#include "UnityCG.cginc"

	sampler2D _MainTex;
	sampler2D _CameraDepthTexture;
	sampler2D _HalfResDepthBuffer;
	sampler2D _QuarterResDepthBuffer;
	sampler2D _HalfResColor;
	sampler2D _QuarterResColor;
	sampler2D _Source;
	float4 _CameraDepthTexture_TexelSize;
	float4 _HalfResDepthBuffer_TexelSize;
	float4 _QuarterResDepthBuffer_TexelSize;
	float4 _Source_TexelSize;

	struct appdata_bb
	{
		float4 vertex : POSITION;
		float2 texcoord : TEXCOORD0;
	};

	struct v2f_simple
	{
		float4 pos : SV_POSITION;
		float2 uv : TEXCOORD0;
	};

	// ---------- VS __0：uv 直通 ----------
	v2f_simple vert_bb_simple(appdata_bb v)
	{
		v2f_simple o;
		o.pos = UnityObjectToClipPos(v.vertex);
		o.uv = v.texcoord.xy;
		return o;
	}

	// ---------- VS __5/__9：2x2 深度降采样 4 个 uv ----------
	struct v2f_down4
	{
		float4 pos : SV_POSITION;
		float4 uv01 : TEXCOORD0; // xy=(x,y)  zw=(x,y+ty)
		float4 uv23 : TEXCOORD1; // xy=(x+tx,y) zw=(x+tx,y+ty)
	};

	float4 bb_pack_down4(float2 uv, float4 texel)
	{
		float tx = texel.x;
		float ty = texel.y;
		float x = uv.x + 0.5 * tx;
		float y = uv.y + 0.5 * ty;
		return float4(x, y, x, y + ty);
	}

	v2f_down4 vert_bb_down4_cam(appdata_bb v)
	{
		v2f_down4 o;
		o.pos = UnityObjectToClipPos(v.vertex);
		float2 uv = v.texcoord.xy;
		float4 T = _CameraDepthTexture_TexelSize;
		o.uv01 = bb_pack_down4(uv, T);
		o.uv23 = bb_pack_down4(uv, T) + float4(T.x, 0.0, T.x, 0.0);
		return o;
	}

	v2f_down4 vert_bb_down4_half(appdata_bb v)
	{
		v2f_down4 o;
		o.pos = UnityObjectToClipPos(v.vertex);
		float2 uv = v.texcoord.xy;
		float4 T = _HalfResDepthBuffer_TexelSize;
		o.uv01 = bb_pack_down4(uv, T);
		o.uv23 = bb_pack_down4(uv, T) + float4(T.x, 0.0, T.x, 0.0);
		return o;
	}

	// ---------- PS __6：2x2 深度 min/max（棋盘奇偶选 min 或 max，输出 R） ----------
	float4 bb_depthminmax(v2f_down4 i, float4 pos, sampler2D depthTex)
	{
		float a = tex2D(depthTex, i.uv01.xy).r;
		float b = tex2D(depthTex, i.uv01.zw).r;
		float c = tex2D(depthTex, i.uv23.xy).r;
		float d = tex2D(depthTex, i.uv23.zw).r;
		float mn = min(min(a, b), min(c, d));
		float mx = max(max(a, b), max(c, d));
		int2 p = int2(floor(pos.xy));
		bool odd = (((p.x + p.y) & 1) == 1);
		return float4(odd ? mn : mx, 0.0, 0.0, 1.0);
	}

	float4 frag_bb_depthminmax_cam(v2f_down4 i, float4 pos : SV_POSITION) : SV_Target
	{
		return bb_depthminmax(i, pos, _CameraDepthTexture);
	}

	float4 frag_bb_depthminmax_half(v2f_down4 i, float4 pos : SV_POSITION) : SV_Target
	{
		return bb_depthminmax(i, pos, _HalfResDepthBuffer);
	}

	// ---------- VS __7/__10：双边上采样 5 个 uv ----------
	struct v2f_up
	{
		float4 pos : SV_POSITION;
		float4 uv01 : TEXCOORD0; // xy=uv   zw=uv+0.5T
		float4 uv23 : TEXCOORD1; // xy=uv+0.5T+(0,ty)  zw=uv+0.5T+(tx,0)
		float2 uv4 : TEXCOORD2;  // uv+1.5T
	};

	v2f_up bb_pack_up(float2 uv, float4 T)
	{
		v2f_up o;
		float2 halfT = T.xy * 0.5;
		o.uv01 = float4(uv, uv + halfT);
		o.uv23 = float4(uv + halfT + float2(0.0, T.y), uv + halfT + float2(T.x, 0.0));
		o.uv4 = uv + T.xy * 1.5;
		return o;
	}

	v2f_up vert_bb_up_half(appdata_bb v)
	{
		v2f_up o = bb_pack_up(v.texcoord.xy, _HalfResDepthBuffer_TexelSize);
		o.pos = UnityObjectToClipPos(v.vertex);
		return o;
	}

	v2f_up vert_bb_up_quarter(appdata_bb v)
	{
		v2f_up o = bb_pack_up(v.texcoord.xy, _QuarterResDepthBuffer_TexelSize);
		o.pos = UnityObjectToClipPos(v.vertex);
		return o;
	}

	// ---------- PS __8：双边上采样（深度最近者取色；总深度过小直接取中心色） ----------
	float bb_linDepth(sampler2D s, float2 uv)
	{
		float d = tex2D(s, uv).x;
		return 1.0 / (_ZBufferParams.z * d + _ZBufferParams.w);
	}

	float4 bb_up(v2f_up i, sampler2D depthA, sampler2D lowDepth, sampler2D lowColor)
	{
		float dA = bb_linDepth(depthA, i.uv01.xy);
		float dB = bb_linDepth(lowDepth, i.uv01.zw);
		float dC = bb_linDepth(lowDepth, i.uv23.xy);
		float dD = bb_linDepth(lowDepth, i.uv23.zw);
		float dE = bb_linDepth(lowDepth, i.uv4);
		float sum = 4.0 * dA + dB + dC + dD + dE;
		if (sum < 1.5)
		{
			return tex2D(lowColor, i.uv01.xy);
		}
		float eB = abs(dB - dA);
		float eC = abs(dC - dA);
		float eD = abs(dD - dA);
		float eE = abs(dE - dA);
		float2 best = i.uv01.zw; float bestE = eB;
		if (eC < bestE) { best = i.uv23.xy; bestE = eC; }
		if (eD < bestE) { best = i.uv23.zw; bestE = eD; }
		if (eE < bestE) { best = i.uv4; }
		return tex2D(lowColor, best);
	}

	float4 frag_bb_up_half(v2f_up i) : SV_Target
	{
		return bb_up(i, _CameraDepthTexture, _HalfResDepthBuffer, _HalfResColor);
	}

	float4 frag_bb_up_quarter(v2f_up i) : SV_Target
	{
		return bb_up(i, _CameraDepthTexture, _QuarterResDepthBuffer, _QuarterResColor);
	}

	// ---------- PS __1..__4/__11/__12：同像素 13 tap 深度加权（权重归一化 ⇒ 等价 _MainTex 原样输出） ----------
	float4 frag_bb_copy(v2f_simple i) : SV_Target
	{
		return tex2D(_MainTex, i.uv);
	}

	// ---------- PS __13：最终合成 ----------
	float4 frag_bb_composite(v2f_simple i) : SV_Target
	{
		float2 suv = i.uv;
		if (_Source_TexelSize.y < 0.0)
		{
			suv.y = i.uv.y + 1.0;
		}
		float4 src = tex2D(_Source, suv);
		float4 hrc = tex2D(_HalfResColor, i.uv);
		float4 o;
		o.w = src.w * hrc.w;
		o.xyz = src.xyz * hrc.w + hrc.xyz;
		return o;
	}
	ENDCG

	SubShader
	{
		// p0
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_simple
			#pragma fragment frag_bb_copy
			#pragma target 3.0
			ENDCG }
		// p1
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_simple
			#pragma fragment frag_bb_copy
			#pragma target 3.0
			ENDCG }
		// p2
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_simple
			#pragma fragment frag_bb_copy
			#pragma target 3.0
			ENDCG }
		// p3
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_simple
			#pragma fragment frag_bb_copy
			#pragma target 3.0
			ENDCG }
		// p4: _CameraDepthTexture 深度 2x2 min/max
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_down4_cam
			#pragma fragment frag_bb_depthminmax_cam
			#pragma target 3.0
			ENDCG }
		// p5: 双边上采样 _HalfResDepthBuffer/_HalfResColor
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_up_half
			#pragma fragment frag_bb_up_half
			#pragma target 3.0
			ENDCG }
		// p6: _HalfResDepthBuffer 深度 2x2 min/max
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_down4_half
			#pragma fragment frag_bb_depthminmax_half
			#pragma target 3.0
			ENDCG }
		// p7: 双边上采样 _QuarterResDepthBuffer/_QuarterResColor
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_up_quarter
			#pragma fragment frag_bb_up_quarter
			#pragma target 3.0
			ENDCG }
		// p8
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_simple
			#pragma fragment frag_bb_copy
			#pragma target 3.0
			ENDCG }
		// p9
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_simple
			#pragma fragment frag_bb_copy
			#pragma target 3.0
			ENDCG }
		// p10
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_down4_cam
			#pragma fragment frag_bb_depthminmax_cam
			#pragma target 3.0
			ENDCG }
		// p11
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_down4_half
			#pragma fragment frag_bb_depthminmax_half
			#pragma target 3.0
			ENDCG }
		// p12: 最终合成
		Pass { Cull Off ZTest Always ZWrite Off Blend Off Lighting Off Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_bb_simple
			#pragma fragment frag_bb_composite
			#pragma target 3.0
			ENDCG }
	}
}