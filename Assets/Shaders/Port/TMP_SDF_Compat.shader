// TMP 默认字体 shader 的兼容实现。
// PC 包里 TextMeshPro/Distance Field（sharedassets0/2433）是 m_ShaderIsBaked=1 的
// 编译产物，m_Script 为空 —— 拿不到 ShaderLab 源码，而 TMP 3.0.6 的 runtime shader
// 只打包在 TMP Essential Resources.unitypackage 里（Packages 目录下没有）。
// 所以按 TMP_SDF 的核心算法（SDF face / outline / underlay 三段合成）手写等价实现，
// 属性名与 TMP 运行时写入的完全对齐，保证 material 和 TMP_MaterialManager 都能驱动。
Shader "TextMeshPro/Mobile/Distance Field"
{
    Properties
    {
        _MainTex ("Font Atlas", 2D) = "white" {}
        _FaceTex ("Face Texture", 2D) = "white" {}
        _FaceColor ("Face Color", Color) = (1,1,1,1)
        _FaceDilate ("Face Dilate", Range(-1,1)) = 0
        _OutlineColor ("Outline Color", Color) = (0,0,0,1)
        _OutlineTex ("Outline Texture", 2D) = "white" {}
        _OutlineWidth ("Outline Thickness", Range(0,1)) = 0
        _OutlineSoftness ("Outline Softness", Range(0,1)) = 0
        _UnderlayColor ("Border Color", Color) = (0,0,0,0.5)
        _UnderlayOffsetX ("Border OffsetX", Range(-1,1)) = 0
        _UnderlayOffsetY ("Border OffsetY", Range(-1,1)) = 0
        _UnderlayDilate ("Border Dilate", Range(-1,1)) = 0
        _UnderlaySoftness ("Border Softness", Range(0,1)) = 0
        _GlowColor ("Glow Color", Color) = (0,1,0,0.5)
        _GlowOffset ("Glow Offset", Range(-1,1)) = 0
        _GlowInner ("Glow Inner", Range(0,1)) = 0.05
        _GlowOuter ("Glow Outer", Range(0,1)) = 0.05
        _GlowPower ("Glow Power", Range(0,1)) = 0.75
        _WeightNormal ("Weight Normal", float) = 0
        _WeightBold ("Weight Bold", float) = 0.5
        _ShaderFlags ("Flags", float) = 0
        _ScaleRatioA ("Scale RatioA", float) = 1
        _ScaleRatioB ("Scale RatioB", float) = 1
        _ScaleRatioC ("Scale RatioC", float) = 1
        _TextureWidth ("Texture Width", float) = 512
        _TextureHeight ("Texture Height", float) = 512
        _GradientScale ("Gradient Scale", float) = 5
        _ScaleX ("Scale X", float) = 1
        _ScaleY ("Scale Y", float) = 1
        _PerspectiveFilter ("Perspective Filter", Range(0,1)) = 0.875
        _Sharpness ("Sharpness", Range(-1,1)) = 0
        _VertexOffsetX ("Vertex OffsetX", float) = 0
        _VertexOffsetY ("Vertex OffsetY", float) = 0
        _MaskCoord ("Mask Coordinates", vector) = (0,0,32767,32767)
        _ClipRect ("Clip Rect", vector) = (-32767,-32767,32767,32767)
        _MaskSoftnessX ("Mask SoftnessX", float) = 0
        _MaskSoftnessY ("Mask SoftnessY", float) = 0
        _StencilComp ("Stencil Comparison", Float) = 8
        _Stencil ("Stencil ID", Float) = 0
        _StencilOp ("Stencil Operation", Float) = 0
        _StencilWriteMask ("Stencil Write Mask", Float) = 255
        _StencilReadMask ("Stencil Read Mask", Float) = 255
        _CullMode ("Cull Mode", Float) = 0
        _ColorMask ("Color Mask", Float) = 15
    }

    SubShader
    {
        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" "PreviewType"="Plane" }

        Stencil
        {
            Ref [_Stencil]
            Comp [_StencilComp]
            Pass [_StencilOp]
            ReadMask [_StencilReadMask]
            WriteMask [_StencilWriteMask]
        }

        Cull [_CullMode]
        ZWrite Off
        ZTest [unity_GUIZTestMode]
        Blend SrcAlpha OneMinusSrcAlpha
        ColorMask [_ColorMask]

        Pass
        {
            Name "TMP_SDF_Compat"

            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            float4 _MainTex_ST;
            sampler2D _FaceTex;
            sampler2D _OutlineTex;
            float4 _FaceColor;
            float4 _OutlineColor;
            float4 _UnderlayColor;
            float4 _GlowColor;
            float _FaceDilate;
            float _OutlineWidth;
            float _OutlineSoftness;
            float _UnderlayOffsetX;
            float _UnderlayOffsetY;
            float _UnderlayDilate;
            float _UnderlaySoftness;
            float _GlowOffset;
            float _GlowInner;
            float _GlowOuter;
            float _GlowPower;
            float _WeightNormal;
            float _WeightBold;
            float _ShaderFlags;
            float _ScaleRatioA;
            float _ScaleRatioB;
            float _ScaleRatioC;
            float _TextureWidth;
            float _TextureHeight;
            float _GradientScale;
            float _ScaleX;
            float _ScaleY;
            float _PerspectiveFilter;
            float _Sharpness;
            float _VertexOffsetX;
            float _VertexOffsetY;
            float4 _MaskCoord;
            float4 _ClipRect;
            float _MaskSoftnessX;
            float _MaskSoftnessY;

            struct appdata_t
            {
                float4 vertex   : POSITION;
                float4 color    : COLOR;
                float2 texcoord : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct v2f
            {
                float4 vertex   : SV_POSITION;
                float4 color    : COLOR;
                float2 uv       : TEXCOORD0;
                float4 worldPos : TEXCOORD1;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            v2f vert(appdata_t v)
            {
                v2f o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);

                float4 vPos = v.vertex;
                // TMP 把 _VertexOffsetX/Y 作为顶点级偏移写进来（用于 Underlay 之类的整体位移），
                // 这里保持和原 shader 一致。
                vPos.x += _VertexOffsetX;
                vPos.y += _VertexOffsetY;
                o.vertex = UnityObjectToClipPos(vPos);
                o.color = v.color;
                o.uv = v.texcoord;
                o.worldPos = mul(unity_ObjectToWorld, vPos);
                return o;
            }

            float4 frag(v2f i) : SV_Target
            {
                // TMP atlas 是 Alpha8，SDF 值在 a 通道，0.5 为字形轮廓
                float c = tex2D(_MainTex, i.uv).a;
                float sd = c * _GradientScale - 0.5;

                // ---- face ----
                float faceDilate = _FaceDilate * _GradientScale * _ScaleRatioA;
                float faceAlpha = saturate((sd + faceDilate) * _ScaleRatioA + 0.5);

                // ---- outline（画在 face 外侧）----
                float outlineWidth    = _OutlineWidth    * _GradientScale * _ScaleRatioB;
                float outlineSoftness = _OutlineSoftness * _GradientScale * _ScaleRatioB;
                float outlineAlpha = saturate(((sd + outlineWidth) / max(outlineSoftness + 1.0, 1e-4)) + 0.5);

                // ---- underlay（用偏移后的 uv 再采一次）----
                float2 uOff = float2(_UnderlayOffsetX, _UnderlayOffsetY) * _GradientScale;
                float cu = tex2D(_MainTex, i.uv + uOff).a;
                float sdu = cu * _GradientScale - 0.5;
                float underlayDilate = _UnderlayDilate * _GradientScale;
                float underlaySoft = max(_UnderlaySoftness * _GradientScale + 1.0, 1e-4);
                float underlayAlpha = saturate((sdu + underlayDilate) / underlaySoft + 0.5);

                float3 rgb = i.color.rgb;
                float  a   = i.color.a * faceAlpha;

                // 描边：只取 face 之外的环带
                float ringA = saturate(outlineAlpha - faceAlpha);
                rgb = lerp(rgb, _OutlineColor.rgb, ringA);
                a   = max(a, i.color.a * ringA * _OutlineColor.a);

                // Underlay 垫在最底下
                float uA = saturate(underlayAlpha - saturate(faceAlpha + ringA));
                rgb = lerp(_UnderlayColor.rgb, rgb, saturate(faceAlpha + ringA));
                a   = max(a, i.color.a * uA * _UnderlayColor.a);

                return float4(rgb, a);
            }
            ENDCG
        }
    }

    Fallback "TextMeshPro/Mobile/Distance Field"
}
