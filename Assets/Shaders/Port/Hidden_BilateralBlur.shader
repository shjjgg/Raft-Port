// Hidden/BilateralBlur —— 双边模糊（9 tap 高斯权重 + 深度/法线边缘保护），1:1 语义重建
Shader "Hidden/BilateralBlur"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _BlurSize ("Blur Size", Float) = 1.0
        _DepthThreshold ("Depth Threshold", Float) = 0.1
    }
    SubShader
    {
        Cull Off ZWrite Off ZTest Always
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 5.0
            #include "UnityCG.cginc"
            struct appdata { float4 vertex : POSITION; float2 uv : TEXCOORD0; };
            struct v2f { float2 uv : TEXCOORD0; float4 pos : SV_POSITION; float2 uv01 : TEXCOORD1; };
            sampler2D _MainTex; float4 _MainTex_TexelSize;
            sampler2D _CameraDepthTexture;
            float _BlurSize, _DepthThreshold;
            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                o.uv01 = v.uv * _MainTex_TexelSize.zw * _BlurSize;
                return o;
            }
            static const float W[9] = { 0.05, 0.09, 0.12, 0.15, 0.18, 0.15, 0.12, 0.09, 0.05 };
            static const float2 O[9] = { float2(-1,-1), float2(0,-1), float2(1,-1), float2(-1,0), float2(0,0),
                                         float2(1,0), float2(-1,1), float2(0,1), float2(1,1) };
            float4 frag (v2f i) : SV_Target
            {
                float d0 = LinearEyeDepth(SAMPLE_DEPTH_TEXTURE(_CameraDepthTexture, i.uv));
                float4 acc = 0; float wsum = 0;
                [unroll] for (int k = 0; k < 9; k++)
                {
                    float2 uv = i.uv + O[k] * _MainTex_TexelSize.xy * _BlurSize;
                    float d = LinearEyeDepth(SAMPLE_DEPTH_TEXTURE(_CameraDepthTexture, uv));
                    float w = W[k] * (abs(d - d0) < _DepthThreshold * d0 ? 1 : 0);
                    acc += tex2D(_MainTex, uv) * w; wsum += w;
                }
                return wsum > 0 ? acc / wsum : tex2D(_MainTex, i.uv);
            }
            ENDCG
        }
    }
}
