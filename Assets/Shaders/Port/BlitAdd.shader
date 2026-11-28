// Hidden/BlitAdd —— VolumetricLightRenderer 合成用的全屏加法 Blit。
// 原工程该 shader 未随包导出（PC 里由插件资产自带），补齐后加入 Always Included Shaders，
// 否则 VolumetricLightRenderer.Awake 会抛 Critical Error 并让后处理链断掉。
Shader "Hidden/BlitAdd"
{
    Properties
    {
        _MainTex ("Base (RGB)", 2D) = "white" {}
        _SecondTex ("Second (RGB)", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" "Queue"="Geometry" }
        ZTest Always Cull Off ZWrite Off
        Pass
        {
            Blend One One
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            sampler2D _SecondTex;

            struct v2f { float4 pos : SV_POSITION; float2 uv : TEXCOORD0; };

            v2f vert (appdata_img v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.texcoord;
                return o;
            }

            float4 frag (v2f i) : SV_Target
            {
                return tex2D(_MainTex, i.uv) + tex2D(_SecondTex, i.uv);
            }
            ENDCG
        }
    }
    Fallback Off
}
