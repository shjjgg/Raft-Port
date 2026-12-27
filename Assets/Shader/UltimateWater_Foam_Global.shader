// P5 直译：UltimateWater/Foam/Global
// 来源：原版 sharedassets0.assets 中该 Shader 的 D3D11 DXBC（1 SubShader / 2 pass / 4 段子程序），
// 经 tools/shader_direct/dxbc_disasm.py + lift_hlsl.py 还原：
//   __0 VS(pass0): UnityObjectToClipPos；uv 偏移来自 cb0[5].zw*2e-6（_MainTex_TexelSize.zw）与 cb0[4].x（_WaterOffsetDelta.x）
//   __1 PS(pass0): 对 t1..t4 = _DisplacementMap0..3 各取 4 点（v1.zw / v2.zw / v2.xy / v3.xy）：
//                    A = t(v1.zw).x + t(v2.zw).x ; B = t(v2.xy).z + t(v3.xy).z ; C = t(v1.zw).z + t(v2.zw).z
//                    XYZ = ABC * _FoamIntensity[ch]（cb0[7].xyzw，按 t1..t4 对应 xyzw）
//                    val = max((1-0.7X)*(1-0.7Y) + (-0.7Z)^2 + 0.94, 0)
//                  t0 = _MainTex（Graphics.Blit(_FoamMapA,...) 源，即上一帧泡沫图）
//                  out = tex(t0, v1.xy) * _FoamParameters.w + val * (_FoamParameters.x * 6)
//   __2 VS(pass1): UnityObjectToClipPos；uv 偏移 r0 = (0.000225, 0.2*c*0.997+0.000225)，c = cb0[9].x = _WaterTileSizeInvSRT；
//                  o1 = uv + (r0.y, r0.x)（xy/zw 同），o2 = uv + (r0.x, r0.y)（xy/zw 同），o3.xy = uv
//   __3 PS(pass1): t0 = _MainTex（Graphics.Blit(displacementMap,...) 源）
//                  r = (tex(v1.xy).r + tex(v1.zw).r, tex(v1.xy).b + tex(v1.zw).b, tex(v2.xy).b + tex(v2.zw).b) * _FoamParameters.y
//                  w = r.y ; o.xyz = float3(r.x+0.25, w, r.z+0.25)
//                  o.w = max((r.x+1)*(r.z+1) + w*w + 0.94, 0)
// 归属：cb0[6] = _FoamParameters，cb0[7] = _FoamIntensity（由 Foam.cs SetupFoamMaterials 设置），
//       cb0[4] = _WaterOffsetDelta（Foam.cs SetGlobalVector），cb0[9].x = _WaterTileSizeInvSRT（SetFloat）。
// 渲染状态（原 m_ParsedForm）：Cull Off / ZTest Always / ZWrite Off / Blend Off / Lighting Off / Fog Off。
Shader "UltimateWater/Foam/Global"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "black" {}
		_FoamParameters ("Foam Parameters", Vector) = (0, 0, 0, 0)
	}

	CGINCLUDE
	#include "UnityCG.cginc"

	sampler2D _MainTex;
	float4 _MainTex_TexelSize;
	float4 _FoamParameters;
	float4 _FoamIntensity;
	float4 _WaterOffsetDelta;
	float _WaterTileSizeInvSRT;

	sampler2D _DisplacementMap0;
	sampler2D _DisplacementMap1;
	sampler2D _DisplacementMap2;
	sampler2D _DisplacementMap3;

	struct appdata_fg
	{
		float4 vertex : POSITION;
		float2 texcoord : TEXCOORD0;
	};

	struct v2f_fg0
	{
		float4 pos : SV_POSITION;
		float4 uv1 : TEXCOORD0; // xy = v1.xy, zw = v1.zw
		float4 uv2 : TEXCOORD1;
		float2 uv3 : TEXCOORD2;
	};

	struct v2f_fg1
	{
		float4 pos : SV_POSITION;
		float4 uv1 : TEXCOORD0;
		float4 uv2 : TEXCOORD1;
	};

	// __0
	v2f_fg0 vert_fg0(appdata_fg v)
	{
		v2f_fg0 o;
		o.pos = UnityObjectToClipPos(v.vertex);
		float2 uv = v.texcoord.xy;
		float2 r1 = float2(0.0, _WaterOffsetDelta.x);       // r0.y = cb0[4].x; r0.x = 0; r0.z = 0
		float2 off01 = _MainTex_TexelSize.zw * 2e-6;        // cb0[5].zw * 2e-6
		o.uv1.xy = uv + off01;
		o.uv1.zw = uv + float2(r1.y, 0.0);                  // r1.yyyx + (u,u,u,v) → (u+r1.y, v)
		// r0 = (0, r1.y, 0, r1.y)；o2 = r0.xywz + (u, v, u, v) = (u, v+r1.y, u+r1.y, v)
		o.uv2 = float4(uv.x, uv.y + r1.y, uv.x + r1.y, uv.y);
		o.uv3 = uv + float2(0.0, r1.y);                     // r0.zwzz + (u,v) = (0+u, r1.y+v)
		return o;
	}

	float foam_ch(float4 sA, float4 sB, float4 sC, float4 sD, float scale)
	{
		// 原：add r.xz = sA.xxzx + sB.xxzx ; add r.y = sC.zzzz + sD.zzzz
		float X = (sA.x + sB.x) * scale;
		float Y = (sC.z + sD.z) * scale;
		float Z = (sA.z + sB.z) * scale;
		float v = (1.0 + (-0.7) * X) * (1.0 + (-0.7) * Y) + ((-0.7) * Z) * ((-0.7) * Z) + 0.94;
		return max(v, 0.0);
	}

	// __1: pass 0
	float4 frag_fg0(v2f_fg0 i) : SV_Target
	{
		float4 o = float4(0.0, 0.0, 0.0, 0.0);
		{
			float4 sA = tex2D(_DisplacementMap0, i.uv1.zw);
			float4 sB = tex2D(_DisplacementMap0, i.uv2.zw);
			float4 sC = tex2D(_DisplacementMap0, i.uv2.xy);
			float4 sD = tex2D(_DisplacementMap0, i.uv3.xy);
			o.x = foam_ch(sA, sB, sC, sD, _FoamIntensity.x);
		}
		{
			float4 sA = tex2D(_DisplacementMap1, i.uv1.zw);
			float4 sB = tex2D(_DisplacementMap1, i.uv2.zw);
			float4 sC = tex2D(_DisplacementMap1, i.uv2.xy);
			float4 sD = tex2D(_DisplacementMap1, i.uv3.xy);
			o.y = foam_ch(sA, sB, sC, sD, _FoamIntensity.y);
		}
		{
			float4 sA = tex2D(_DisplacementMap2, i.uv1.zw);
			float4 sB = tex2D(_DisplacementMap2, i.uv2.zw);
			float4 sC = tex2D(_DisplacementMap2, i.uv2.xy);
			float4 sD = tex2D(_DisplacementMap2, i.uv3.xy);
			o.z = foam_ch(sA, sB, sC, sD, _FoamIntensity.z);
		}
		{
			float4 sA = tex2D(_DisplacementMap3, i.uv1.zw);
			float4 sB = tex2D(_DisplacementMap3, i.uv2.zw);
			float4 sC = tex2D(_DisplacementMap3, i.uv2.xy);
			float4 sD = tex2D(_DisplacementMap3, i.uv3.xy);
			o.w = foam_ch(sA, sB, sC, sD, _FoamIntensity.w);
		}
		float k = _FoamParameters.x * 6.0;
		o = o * k;
		float4 prev = tex2D(_MainTex, i.uv1.xy);
		return prev * _FoamParameters.w + o;
	}

	// __2
	v2f_fg1 vert_fg1(appdata_fg v)
	{
		v2f_fg1 o;
		o.pos = UnityObjectToClipPos(v.vertex);
		float2 uv = v.texcoord.xy;
		float c9 = _WaterTileSizeInvSRT;
		float2 r0;
		r0.x = 0.0 + c9 * 0.2;
		r0.y = c9 * (-0.2) + 0.075;
		float2 r1 = float2(0.003, r0.y);
		r0 = r1 * float2(0.075, 0.003) + r0;   // r0.x = 0.003*0.075 ; r0.y = (-0.2c+0.075)*0.003 + 0.2c
		// o1 = uv + (r0.y, r0.x)（xy 与 zw 相同）；o2 = uv + (r0.x, r0.y)（xy 与 zw 相同）
		o.uv1 = float4(uv.x + r0.y, uv.y + r0.x, uv.x + r0.y, uv.y + r0.x);
		o.uv2 = float4(uv.x + r0.x, uv.y + r0.y, uv.x + r0.x, uv.y + r0.y);
		return o;
	}

	// __3: pass 1
	float4 frag_fg1(v2f_fg1 i) : SV_Target
	{
		float4 s1 = tex2D(_MainTex, i.uv1.xy);
		float4 s2 = tex2D(_MainTex, i.uv1.zw);
		float4 s3 = tex2D(_MainTex, i.uv2.xy);
		float4 s4 = tex2D(_MainTex, i.uv2.zw);
		float3 r;
		r.x = s1.r + s2.r;
		r.y = s1.b + s2.b;
		r.z = s3.b + s4.b;
		r *= _FoamParameters.y;
		float w = r.y;
		float4 o;
		o.x = r.x + 0.25;
		o.y = w;
		o.z = r.z + 0.25;
		o.w = max((r.x + 1.0) * (r.z + 1.0) + w * w + 0.94, 0.0);
		return o;
	}
	ENDCG

	SubShader
	{
		Pass
		{
			Cull Off
			ZTest Always
			ZWrite Off
			Blend Off
			Lighting Off
			Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_fg0
			#pragma fragment frag_fg0
			#pragma target 3.0
			ENDCG
		}

		Pass
		{
			Cull Off
			ZTest Always
			ZWrite Off
			Blend Off
			Lighting Off
			Fog { Mode Off }
			CGPROGRAM
			#pragma vertex vert_fg1
			#pragma fragment frag_fg1
			#pragma target 3.0
			ENDCG
		}
	}
}