// UltimateWater/Variations/Water [降级替代]
// PC 包里 Variations/Water 是运行时 keyword 变体，只有编译后的 SerializedPass（无源码素材）。
// 此处按 UltimateWater 水面观感做等价降级：顶点双波位移 + 法线贴图扰动 + 菲涅尔反射 + 深度着色 + 半透明。
Shader "UltimateWater/Variations/Water _ALPHABLEND_ON _PLANAR_REFLECTIONS _WATER_REFRACTION _WATER_OVERLAYS _WAVES_FFT _PROJECTION_GRID"
{
    Properties
    {
        _DeepColor ("Deep Color", Color) = (0.02,0.16,0.22,1)
        _ShallowColor ("Shallow Color", Color) = (0.10,0.42,0.48,1)
        _HorizonColor ("Horizon Color", Color) = (0.42,0.62,0.70,1)
        _NormalMap ("Normal Map", 2D) = "bump" {}
        _NormalScale ("Normal Scale", Float) = 1.0
        // WaterMaterials 在 Awake 里会无条件写这几个（原版 shader 里是 stencil/ID 用的）
        _WaterStencilId ("Water Stencil Id", Float) = 0
        _WaterStencilIdInv ("Water Stencil Id Inv", Float) = 255
        _WaterId ("Water Id", Vector) = (0,0,0,0)
        _TesselationFactor ("Tesselation Factor", Float) = 1
        _SrcBlend ("Src Blend", Float) = 1
        _DstBlend ("Dst Blend", Float) = 0
        _Mode ("Blend Mode", Float) = 0
        _WaveTiling ("Wave Tiling", Float) = 18
        _WaveAmplitude ("Wave Amplitude", Float) = 0.35
        _WaveSpeed ("Wave Speed", Float) = 0.35
        _FresnelPower ("Fresnel Power", Float) = 4.0
        _FresnelStrength ("Fresnel Strength", Float) = 0.75
        _DepthFade ("Depth Fade", Float) = 3.0
        _Specular ("Specular", Float) = 0.6
        // raft11 里报 "Material '…Water _WAVES_FFT…' doesn't have a color property
        // '_SpecColor'"：原版 Water 变体里 _SpecColor 由水面材质写，降级版漏了。
        _SpecColor ("Specular Color", Color) = (0.5,0.5,0.5,1)
        _Alpha ("Alpha", Range(0,1)) = 0.92
    }
    SubShader
    {
        Tags { "RenderType"="Transparent" "Queue"="Transparent" "IgnoreProjector"="True" }
        LOD 300
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 5.0
            #include "UnityCG.cginc"
            #include "UnityLightingCommon.cginc"
            struct appdata
            {
                float4 vertex : POSITION;
                float3 normal : NORMAL;
                float4 tangent : TANGENT;
                float2 uv : TEXCOORD0;
            };
            struct v2f
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 wpos : TEXCOORD1;
                float3 wnormal : TEXCOORD2;
                float4 screenPos : TEXCOORD3;
                float3 viewDir : TEXCOORD4;
            };
            sampler2D _NormalMap; float4 _NormalMap_ST;
            sampler2D _CameraDepthTexture;
            float4 _DeepColor, _ShallowColor, _HorizonColor;
            float _NormalScale, _WaveTiling, _WaveAmplitude, _WaveSpeed;
            float _FresnelPower, _FresnelStrength, _DepthFade, _Specular, _Alpha;

            v2f vert (appdata v)
            {
                v2f o;
                float3 wp = mul(unity_ObjectToWorld, v.vertex).xyz;
                float t = _Time.y * _WaveSpeed;
                float a = sin(wp.x * _WaveTiling * 0.05 + t) * cos(wp.z * _WaveTiling * 0.07 + t * 1.3);
                float b = sin((wp.x + wp.z) * _WaveTiling * 0.03 + t * 0.8);
                wp.y += (a * 0.6 + b * 0.4) * _WaveAmplitude;
                v.vertex = mul(unity_WorldToObject, float4(wp, 1));
                o.pos = UnityObjectToClipPos(v.vertex);
                o.wpos = wp;
                o.uv = TRANSFORM_TEX(v.uv, _NormalMap) + float2(t * 0.05, t * 0.03);
                o.wnormal = UnityObjectToWorldNormal(v.normal);
                o.screenPos = ComputeScreenPos(o.pos);
                o.viewDir = normalize(_WorldSpaceCameraPos - wp);
                return o;
            }
            float4 frag (v2f i) : SV_Target
            {
                float3 n1 = UnpackNormal(tex2D(_NormalMap, i.uv));
                float3 n2 = UnpackNormal(tex2D(_NormalMap, i.uv * 1.7 + float2(0.3, -0.2)));
                float3 nrm = normalize(float3((n1.x + n2.x) * _NormalScale, 1, (n1.y + n2.y) * _NormalScale));
                float3 N = normalize(lerp(i.wnormal, nrm, 0.85));
                float3 V = normalize(i.viewDir);
                float fres = pow(1 - saturate(dot(N, V)), _FresnelPower);
                float depth = LinearEyeDepth(SAMPLE_DEPTH_TEXTURE(_CameraDepthTexture, i.screenPos.xy / i.screenPos.w));
                float fade = saturate((depth - i.screenPos.w) / _DepthFade);
                float3 baseCol = lerp(_ShallowColor.rgb, _DeepColor.rgb, saturate(1 - fade));
                float3 col = lerp(baseCol, _HorizonColor.rgb, fres * _FresnelStrength);
                float3 L = normalize(_WorldSpaceLightPos0.xyz);
                float3 H = normalize(L + V);
                col += _LightColor0.rgb * pow(saturate(dot(N, H)), 180) * _Specular;
                float alpha = saturate(_Alpha * (0.55 + 0.45 * fade) + fres * 0.08);
                return float4(col, alpha);
            }
            ENDCG
        }
    }
    Fallback "Transparent/Diffuse"
}
