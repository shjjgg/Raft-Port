// P5 直译：UltimateWater/Utilities/Blur (Subsurface Scattering)
// 来源：原版 globalgamemanagers.assets 中该 Shader 的 D3D11 DXBC（2 个 pass，4 段子程序），
// 经 tools/shader_direct/dxbc_disasm.py + lift_hlsl.py 还原：
//   __0 VS: UnityObjectToClipPos + uv 直通（o1.xy = v1.xy）
//   __1 PS (pass 0): 22 次循环 —— r1.xy = cb0[2].x * icb[i].xy；dist = length(r1.xy)；
//                    uv = icb[i].xy * cb0[2].x + uv0；s = tex2D(t0, uv)；
//                    att = exp(dist * cb0[3].xyz * 1.442695)；acc += s.xyz * att；o = float4(acc * 0.025, 1)
//   __2 VS: UnityObjectToClipPos + o1.xy = uv; o1.zw = uv * 2 - 1
//   __3 PS (pass 1): 4 个固定 uv(0.6,0.6)/(0.4,0.4)/(0.4,0.6)/(0.6,0.4) 各 *0.2 求和 + 中心采样；
//                    w = min(dot(ndc, ndc), 1)；o.xyz = w * sum + center；o.w = cb0[4].x
// 调用侧（BlurSSS.ApplyPixelShader → pass 0；WaterSubsurfaceScattering → pass 1）：
//   material.SetColor("_AbsorptionColorPerPixel", value) / SetFloat("_MaxDistance", value2) / SetVector("_ScatteringParams", _ShaderParams)
//   ⇒ cb0[3].xyz = _AbsorptionColorPerPixel，cb0[2].x = _MaxDistance，cb0[4].x = _ScatteringParams.x
//   纹理 t0 = _MainTex（Graphics.Blit 源）
// ICB 立即常量表（原 DXBC CUSTOMDATA 块，22 个 float4）：中心 + 半径 0.533 的 7 点 + 半径 1.0 的 14 点圆环。
// 渲染状态（原 m_ParsedForm）：Cull Off / ZTest Always / ZWrite Off / Blend Off / Lighting Off。
Shader "UltimateWater/Utilities/Blur (Subsurface Scattering)"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
	}

	CGINCLUDE
	#include "UnityCG.cginc"

	sampler2D _MainTex;
	float4 _ScatteringParams;
	float4 _AbsorptionColorPerPixel;
	float _MaxDistance;

	struct appdata_sss
	{
		float4 vertex : POSITION;
		float2 texcoord : TEXCOORD0;
	};

	struct v2f_sss
	{
		float4 pos : SV_POSITION;
		float2 uv : TEXCOORD0;
	};

	struct v2f_sss2
	{
		float4 pos : SV_POSITION;
		float2 uv : TEXCOORD0;
		float2 ndc : TEXCOORD1;
	};

	static const float4 kIcb[22] =
	{
		float4(0.0, 0.0, 0.0, 0.0),
		float4(0.533333, 0.0, 0.0, 0.0),
		float4(0.332528, 0.416977, 0.0, 0.0),
		float4(-0.118678, 0.519962, 0.0, 0.0),
		float4(-0.480517, 0.231405, 0.0, 0.0),
		float4(-0.480517, -0.231405, 0.0, 0.0),
		float4(-0.118678, -0.519962, 0.0, 0.0),
		float4(0.332528, -0.416977, 0.0, 0.0),
		float4(1.0, 0.0, 0.0, 0.0),
		float4(0.900969, 0.433884, 0.0, 0.0),
		float4(0.62349, 0.781832, 0.0, 0.0),
		float4(0.222521, 0.974928, 0.0, 0.0),
		float4(-0.222521, 0.974928, 0.0, 0.0),
		float4(-0.62349, 0.781831, 0.0, 0.0),
		float4(-0.900969, 0.433884, 0.0, 0.0),
		float4(-1.0, 0.0, 0.0, 0.0),
		float4(-0.900969, -0.433884, 0.0, 0.0),
		float4(-0.62349, -0.781832, 0.0, 0.0),
		float4(-0.222521, -0.974928, 0.0, 0.0),
		float4(0.222521, -0.974928, 0.0, 0.0),
		float4(0.62349, -0.781832, 0.0, 0.0),
		float4(0.900969, -0.433884, 0.0, 0.0)
	};

	// __0
	v2f_sss vert_sss0(appdata_sss v)
	{
		v2f_sss o;
		o.pos = UnityObjectToClipPos(v.vertex);
		o.uv = v.texcoord.xy;
		return o;
	}

	// __2
	v2f_sss2 vert_sss1(appdata_sss v)
	{
		v2f_sss2 o;
		o.pos = UnityObjectToClipPos(v.vertex);
		o.uv = v.texcoord.xy;
		o.ndc = v.texcoord.xy * 2.0 - 1.0;
		return o;
	}

	// __1: pass 0（22 tap 衰减散射模糊）
	float4 frag_sss0(v2f_sss i) : SV_Target
	{
		float3 acc = float3(0.0, 0.0, 0.0);
		for (int k = 0; k < 22; k++)
		{
			float2 off = kIcb[k].xy * _MaxDistance;
			float dist = sqrt(dot(off, off));
			float2 uv = i.uv + off;
			float3 s = tex2D(_MainTex, uv).xyz;
			float3 att = exp(dist * _AbsorptionColorPerPixel.xyz * 1.442695);
			acc = s * att + acc;
		}
		return float4(acc * 0.025, 1.0);
	}

	// __3: pass 1（4 角采样 + 中心 + NDC 权重）
	float4 frag_sss1(v2f_sss2 i) : SV_Target
	{
		float3 acc = float3(0.0, 0.0, 0.0);
		acc += tex2D(_MainTex, float2(0.6, 0.6)).xyz * 0.2;
		acc += tex2D(_MainTex, float2(0.4, 0.4)).xyz * 0.2;
		acc += tex2D(_MainTex, float2(0.4, 0.6)).xyz * 0.2;
		acc += tex2D(_MainTex, float2(0.6, 0.4)).xyz * 0.2;
		float4 center = tex2D(_MainTex, i.uv);
		float3 sum = acc + center.xyz;
		float w = min(dot(i.ndc, i.ndc), 1.0);
		float4 o;
		o.xyz = w * sum + center.xyz;
		o.w = _ScatteringParams.x;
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
			CGPROGRAM
			#pragma vertex vert_sss0
			#pragma fragment frag_sss0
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
			CGPROGRAM
			#pragma vertex vert_sss1
			#pragma fragment frag_sss1
			#pragma target 3.0
			ENDCG
		}
	}
}