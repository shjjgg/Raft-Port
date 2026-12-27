// P5 直译（无 wine 路线）：UltimateWater/Depth/Depth Copy
// 来源：原版 sharedassets0.assets 中该 Shader 的 D3D11 DXBC（1 个 VS + 6 个 PS，SM4.0），
// 经 tools/shader_direct/dxbc_disasm.py 反汇编得到：
//   __0 VS: mov o0.xyz, v0.xyzx; mov o0.w, 1; mov o1.xy, v1.xyxx; ret
//   __1 PS: sample o0, v1.xyxx, t0.xyzw, s0; ret
//   __2 PS: sample r0,v1,t0,s0; sample r1,v1,t1,s1; max o0(4ch), r0.xxxx, r1.xxxx; ret
//   __3 PS: 同 __2，sampler 对调
//   __4 PS: sample r0,v1,t0,s0; mov oDepth, r0.xxxx; ret
//   __5 PS: sample r0,r1; max oDepth, r0.xxxx, r1.xxxx; ret
//   __6 PS: 同 __5，sampler 对调
// Pass 对应（与调用侧 DepthModule / WaterCamera 的 passIndex 一致）：
//   0 = __1（单纹理 → SV_Target，ZWrite Off）
//   1 = __2（双纹理 max → SV_Target，ZWrite Off）
//   2 = __3（双纹理 max → SV_Target，sampler 对调，ZWrite Off）
//   3 = __4（单纹理 → SV_Depth，ZWrite On）
//   4 = __5（双纹理 max → SV_Depth，ZWrite On）
//   5 = __6（双纹理 max → SV_Depth，sampler 对调，ZWrite On）
// 渲染状态取原版 m_ParsedForm.m_SubShaders[0].m_Passes[*].m_State：Cull Off / ZTest Always / Blend Off / ZClip On，
// pass 0..2 ZWrite Off，pass 3..5 ZWrite On；Properties 为空（材质只读全局纹理）。
// t0 = _CameraDepthTexture，t1 = _WaterDepthTexture（均为 UltimateWater 运行时注册的全局深度纹理）。
Shader "UltimateWater/Depth/Depth Copy"
{
	Properties
	{
	}

	CGINCLUDE
	#include "UnityCG.cginc"

	sampler2D _CameraDepthTexture;
	sampler2D _WaterDepthTexture;

	struct appdata_depthcopy
	{
		float4 vertex : POSITION;
		float2 texcoord : TEXCOORD0;
	};

	struct v2f_depthcopy
	{
		float4 pos : SV_POSITION;
		float2 uv : TEXCOORD0;
	};

	// __0: 直通（绘制用的 Quads 网格顶点已是裁剪空间坐标），不采样任何常量缓冲
	v2f_depthcopy vert_depthcopy(appdata_depthcopy v)
	{
		v2f_depthcopy o;
		o.pos = float4(v.vertex.xyz, 1.0);
		o.uv = v.texcoord.xy;
		return o;
	}

	// __1
	float4 frag_copy_color(v2f_depthcopy i) : SV_Target
	{
		return tex2D(_CameraDepthTexture, i.uv);
	}

	// __4
	float frag_copy_depth(v2f_depthcopy i) : SV_Depth
	{
		return tex2D(_CameraDepthTexture, i.uv).x;
	}

	// __2 / __3（max 对称，sampler 对调在 Unity 内联采样器下等价）
	float4 frag_max_color(v2f_depthcopy i) : SV_Target
	{
		float r0 = tex2D(_CameraDepthTexture, i.uv).x;
		float r1 = tex2D(_WaterDepthTexture, i.uv).x;
		float m = max(r0, r1);
		return float4(m, m, m, m);
	}

	// __5 / __6
	float frag_max_depth(v2f_depthcopy i) : SV_Depth
	{
		float r0 = tex2D(_CameraDepthTexture, i.uv).x;
		float r1 = tex2D(_WaterDepthTexture, i.uv).x;
		return max(r0, r1);
	}
	ENDCG

	SubShader
	{
		// 原版 SubShader 0：6 个 pass（zWrite 0/0/0/1/1/1）
		Pass
		{
			Cull Off
			ZTest Always
			ZWrite Off
			Blend Off
			Lighting Off
			CGPROGRAM
			#pragma vertex vert_depthcopy
			#pragma fragment frag_copy_color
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
			#pragma vertex vert_depthcopy
			#pragma fragment frag_max_color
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
			#pragma vertex vert_depthcopy
			#pragma fragment frag_max_color
			#pragma target 3.0
			ENDCG
		}

		Pass
		{
			Cull Off
			ZTest Always
			ZWrite On
			Blend Off
			Lighting Off
			CGPROGRAM
			#pragma vertex vert_depthcopy
			#pragma fragment frag_copy_depth
			#pragma target 3.0
			ENDCG
		}

		Pass
		{
			Cull Off
			ZTest Always
			ZWrite On
			Blend Off
			Lighting Off
			CGPROGRAM
			#pragma vertex vert_depthcopy
			#pragma fragment frag_max_depth
			#pragma target 3.0
			ENDCG
		}

		Pass
		{
			Cull Off
			ZTest Always
			ZWrite On
			Blend Off
			Lighting Off
			CGPROGRAM
			#pragma vertex vert_depthcopy
			#pragma fragment frag_max_depth
			#pragma target 3.0
			ENDCG
		}
	}

	// 原版 SubShader 1：3 个回退 pass（原 blob 中无对应子程序，按 SubShader 0 的颜色输出 pass 镜像）
	SubShader
	{
		Cull Off
		ZTest Always
		ZWrite Off
		Blend Off
		Lighting Off

		Pass
		{
			CGPROGRAM
			#pragma vertex vert_depthcopy
			#pragma fragment frag_copy_color
			#pragma target 3.0
			ENDCG
		}

		Pass
		{
			CGPROGRAM
			#pragma vertex vert_depthcopy
			#pragma fragment frag_max_color
			#pragma target 3.0
			ENDCG
		}

		Pass
		{
			CGPROGRAM
			#pragma vertex vert_depthcopy
			#pragma fragment frag_max_color
			#pragma target 3.0
			ENDCG
		}
	}
}