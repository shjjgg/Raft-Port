Shader "Hidden/Post FX/FXAA"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
    }

    CGINCLUDE

        #include "UnityCG.cginc"
        #include "Common.cginc"
        #include "UberSecondPass.cginc"
        #pragma multi_compile __ GRAIN
        #pragma multi_compile __ DITHERING

        #if defined(SHADER_API_PS3)
            #define FXAA_PS3 1

            // Shaves off 2 cycles from the shader
            #define FXAA_EARLY_EXIT 0
        #elif defined(SHADER_API_XBOX360)
            #define FXAA_360 1

            // Shaves off 10ms from the shader's execution time
            #define FXAA_EARLY_EXIT 1
        #elif defined(SHADER_API_SWITCH)    
            #define FXAA_QUALITY__PRESET 10
            #define FXAA_PC 1
        #else
            #define FXAA_PC 1
        #endif

        #define FXAA_HLSL_3 1
        #ifndef FXAA_QUALITY__PRESET
        #define FXAA_QUALITY__PRESET 39
        #endif

        #define FXAA_GREEN_AS_LUMA 1

        #pragma target 3.0
        #include "FXAA3.cginc"

        float3 _QualitySettings;
        float4 _ConsoleSettings;

        half4 Frag(VaryingsDefault i) : SV_Target
        {
            const float4 consoleUV = i.uv.xyxy + 0.5 * float4(-_MainTex_TexelSize.xy, _MainTex_TexelSize.xy);
            const float4 consoleSubpixelFrame = _ConsoleSettings.x * float4(-1.0, -1.0, 1.0, 1.0) *
                _MainTex_TexelSize.xyxy;

            const float4 consoleSubpixelFramePS3 = float4(-2.0, -2.0, 2.0, 2.0) * _MainTex_TexelSize.xyxy;
            const float4 consoleSubpixelFrameXBOX = float4(8.0, 8.0, -4.0, -4.0) * _MainTex_TexelSize.xyxy;

        #if defined(SHADER_API_XBOX360)
            const float4 consoleConstants = float4(1.0, -1.0, 0.25, -0.25);
        #else
            const float4 consoleConstants = float4(0.0, 0.0, 0.0, 0.0);
        #endif

            half4 color = FxaaPixelShader(
                UnityStereoScreenSpaceUVAdjust(i.uv, _MainTex_ST),
                UnityStereoScreenSpaceUVAdjust(consoleUV, _MainTex_ST),
                _MainTex, _MainTex, _MainTex, _MainTex_TexelSize.xy,
                consoleSubpixelFrame, consoleSubpixelFramePS3, consoleSubpixelFrameXBOX,
                _QualitySettings.x, _QualitySettings.y, _QualitySettings.z,
                _ConsoleSettings.y, _ConsoleSettings.z, _ConsoleSettings.w, consoleConstants);

            color.rgb = UberSecondPass(color.rgb, i.uv);

            return half4(color.rgb, 1.0);
        }

    ENDCG

    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        Pass
        {
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4 _MainTex_ST;
float4 _MainTex_TexelSize;
float4 _DitheringCoords;
float3 _QualitySettings;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _DitheringTex;
SamplerState sampler__DitheringTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    float4 cb1[4];
    cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb2[21];
    cb2[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb2[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb2[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb2[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb2[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb2[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb2[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb2[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb2[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb2[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb2[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb2[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb2[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb2[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb2[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb2[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb2[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb2[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb2[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb2[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb2[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    o.f_TEXCOORD1.zw = float2((v.a1.x * cb0[3].x + cb0[3].z), (v.a1.y * cb0[3].y + cb0[3].w));
    o.f_TEXCOORD1.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    float4 r9 = 0.0;
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DitheringCoords.x, _DitheringCoords.y, _DitheringCoords.z, _DitheringCoords.w);
    cb0[7] = float4(_QualitySettings.x, _QualitySettings.y, _QualitySettings.z, 0.0);
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[3].x + cb0[3].z), (i.f_TEXCOORD1.y * cb0[3].y + cb0[3].w));
    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r0.x, r0.y), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyzw = float4((cb0[2].x * 0.0 + r0.x), (cb0[2].y * 1.0 + r0.y), (cb0[2].x * 1.0 + r0.x), (cb0[2].y * 0.0 + r0.y));
    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r2.x, r2.y), 0.0);
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r2.z, r2.w), 0.0);
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.xyzw = float4((cb0[2].x * 0.0 + r0.x), (cb0[2].y * -1.0 + r0.y), (cb0[2].x * -1.0 + r0.x), (cb0[2].y * 0.0 + r0.y));
    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r4.x, r4.y), 0.0);
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r4.z, r4.w), 0.0);
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = max(r1.y, r3.y);
    r0.w = min(r1.y, r3.y);
    r0.z = max(r0.z, r2.y);
    r0.w = min(r0.w, r2.y);
    r2.x = max(r4.y, r5.y);
    r2.z = min(r4.y, r5.y);
    r0.z = max(r0.z, r2.x);
    r0.w = min(r0.w, r2.z);
    r2.x = (r0.z * cb0[7].y);
    r0.z = (-(r0.w) + r0.z);
    r0.w = max(r2.x, cb0[7].z);
    r0.w = asfloat((((r0.z) >= (r0.w)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.w) != 0u) {
        r2.xz = float2((r0.x + -(cb0[2].x)), (r0.y + -(cb0[2].y)));
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r2.x, r2.z), 0.0);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.xz = float2((r0.x + cb0[2].x), (r0.y + cb0[2].y));
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r2.x, r2.z), 0.0);
        r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyzw = float4((cb0[2].x * 1.0 + r0.x), (cb0[2].y * -1.0 + r0.y), (cb0[2].x * -1.0 + r0.x), (cb0[2].y * 1.0 + r0.y));
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r8.x, r8.y), 0.0);
        r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r8.z, r8.w), 0.0);
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.w = (r3.y + r5.y);
        r2.x = (r2.y + r4.y);
        r0.z = (1.0 / r0.z);
        r2.z = (r0.w + r2.x);
        r0.w = (r1.y * -2.0 + r0.w);
        r2.x = (r1.y * -2.0 + r2.x);
        r2.w = (r7.y + r9.y);
        r3.x = (r6.y + r9.y);
        r3.z = (r2.y * -2.0 + r2.w);
        r3.x = (r5.y * -2.0 + r3.x);
        r3.w = (r6.y + r8.y);
        r4.x = (r7.y + r8.y);
        r0.w = (abs(r0.w) * 2.0 + abs(r3.z));
        r2.x = (abs(r2.x) * 2.0 + abs(r3.x));
        r3.x = (r4.y * -2.0 + r3.w);
        r3.z = (r3.y * -2.0 + r4.x);
        r0.w = (r0.w + abs(r3.x));
        r2.x = (r2.x + abs(r3.z));
        r2.w = (r2.w + r3.w);
        r0.w = asfloat((((r0.w) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
        r2.x = (r2.z * 2.0 + r2.w);
        r2.z = ((asuint(r0.w) != 0u) ? r5.y : r4.y);
        r2.y = ((asuint(r0.w) != 0u) ? r3.y : r2.y);
        r2.w = ((asuint(r0.w) != 0u) ? cb0[2].y : cb0[2].x);
        r2.x = (r2.x * 0.0833333358168602 + -(r1.y));
        r3.xy = float2((-(r1.y) + r2.z), (-(r1.y) + r2.y));
        r2.yz = float2((r1.y + r2.y), (r1.y + r2.z));
        r3.z = asfloat((((abs(r3.x)) >= (abs(r3.y))) ? 0xFFFFFFFFu : 0u));
        r3.x = max(abs(r3.y), abs(r3.x));
        r2.w = ((asuint(r3.z) != 0u) ? -(r2.w) : r2.w);
        r0.z = saturate((r0.z * abs(r2.x)));
        r2.x = asfloat((asuint(r0.w) & asuint(cb0[2].x)));
        r3.y = ((asuint(r0.w) != 0u) ? 0.0 : cb0[2].y);
        r4.xy = float2((r2.w * 0.5 + r0.x), (r2.w * 0.5 + r0.y));
        r3.w = ((asuint(r0.w) != 0u) ? r0.x : r4.x);
        r4.x = ((asuint(r0.w) != 0u) ? r4.y : r0.y);
        r5.x = (-(r2.x) + r3.w);
        r5.y = (-(r3.y) + r4.x);
        r6.x = (r2.x + r3.w);
        r6.y = (r3.y + r4.x);
        r3.w = (r0.z * -2.0 + 3.0);
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.y), 0.0);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.z = (r0.z * r0.z);
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.y), 0.0);
        r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.y = ((asuint(r3.z) != 0u) ? r2.z : r2.y);
        r2.z = (r3.x * 0.25);
        r3.x = (-(r2.y) * 0.5 + r1.y);
        r0.z = (r0.z * r3.w);
        r3.x = asfloat((((r3.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
        r4.y = (-(r2.y) * 0.5 + r4.y);
        r4.x = (-(r2.y) * 0.5 + r7.y);
        r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
        r5.z = (-(r2.x) + r5.x);
        r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.z);
        r5.w = (-(r3.y) + r5.y);
        r5.z = ((asuint(r3.z) != 0u) ? r5.y : r5.w);
        r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
        r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
        r5.w = (r2.x + r6.x);
        r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
        r5.w = (r3.y + r6.y);
        r6.z = ((asuint(r3.w) != 0u) ? r6.y : r5.w);
        if (asuint(r5.y) != 0u) {
            if (asuint(r3.z) == 0u) {
                _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
            } else {
                r7.x = r4.y;
            }
            if (asuint(r3.w) == 0u) {
                _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
            }
            r5.y = (-(r2.y) * 0.5 + r7.x);
            r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
            r3.z = (-(r2.y) * 0.5 + r4.x);
            r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
            r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
            r5.y = (-(r2.x) + r5.x);
            r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
            r5.y = (-(r3.y) + r5.z);
            r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
            r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
            r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
            r5.w = (r2.x + r6.x);
            r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
            r5.w = (r3.y + r6.z);
            r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
            if (asuint(r5.y) != 0u) {
                if (asuint(r3.z) == 0u) {
                    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                    r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                } else {
                    r7.x = r4.y;
                }
                if (asuint(r3.w) == 0u) {
                    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                    r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                }
                r5.y = (-(r2.y) * 0.5 + r7.x);
                r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                r3.z = (-(r2.y) * 0.5 + r4.x);
                r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                r5.y = (-(r2.x) + r5.x);
                r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                r5.y = (-(r3.y) + r5.z);
                r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                r5.w = (r2.x + r6.x);
                r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                r5.w = (r3.y + r6.z);
                r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                if (asuint(r5.y) != 0u) {
                    if (asuint(r3.z) == 0u) {
                        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                        r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                    } else {
                        r7.x = r4.y;
                    }
                    if (asuint(r3.w) == 0u) {
                        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                        r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                    }
                    r5.y = (-(r2.y) * 0.5 + r7.x);
                    r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                    r3.z = (-(r2.y) * 0.5 + r4.x);
                    r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                    r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                    r5.y = (-(r2.x) + r5.x);
                    r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                    r5.y = (-(r3.y) + r5.z);
                    r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                    r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                    r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                    r5.w = (r2.x + r6.x);
                    r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                    r5.w = (r3.y + r6.z);
                    r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                    if (asuint(r5.y) != 0u) {
                        if (asuint(r3.z) == 0u) {
                            _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                            r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                        } else {
                            r7.x = r4.y;
                        }
                        if (asuint(r3.w) == 0u) {
                            _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                            r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                        }
                        r5.y = (-(r2.y) * 0.5 + r7.x);
                        r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                        r3.z = (-(r2.y) * 0.5 + r4.x);
                        r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                        r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                        r5.y = (-(r2.x) * 1.5 + r5.x);
                        r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                        r5.y = (-(r3.y) * 1.5 + r5.z);
                        r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                        r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                        r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                        r5.w = (r2.x * 1.5 + r6.x);
                        r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                        r5.w = (r3.y * 1.5 + r6.z);
                        r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                        if (asuint(r5.y) != 0u) {
                            if (asuint(r3.z) == 0u) {
                                _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                                r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                            } else {
                                r7.x = r4.y;
                            }
                            if (asuint(r3.w) == 0u) {
                                _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                                r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                            }
                            r5.y = (-(r2.y) * 0.5 + r7.x);
                            r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                            r3.z = (-(r2.y) * 0.5 + r4.x);
                            r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                            r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                            r5.y = (-(r2.x) * 2.0 + r5.x);
                            r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                            r5.y = (-(r3.y) * 2.0 + r5.z);
                            r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                            r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                            r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                            r5.w = (r2.x * 2.0 + r6.x);
                            r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                            r5.w = (r3.y * 2.0 + r6.z);
                            r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                            if (asuint(r5.y) != 0u) {
                                if (asuint(r3.z) == 0u) {
                                    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                                    r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                } else {
                                    r7.x = r4.y;
                                }
                                if (asuint(r3.w) == 0u) {
                                    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                                    r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                }
                                r5.y = (-(r2.y) * 0.5 + r7.x);
                                r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                                r3.z = (-(r2.y) * 0.5 + r4.x);
                                r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                                r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                                r5.y = (-(r2.x) * 2.0 + r5.x);
                                r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                                r5.y = (-(r3.y) * 2.0 + r5.z);
                                r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                                r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                                r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                                r5.w = (r2.x * 2.0 + r6.x);
                                r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                                r5.w = (r3.y * 2.0 + r6.z);
                                r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                                if (asuint(r5.y) != 0u) {
                                    if (asuint(r3.z) == 0u) {
                                        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                                        r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                    } else {
                                        r7.x = r4.y;
                                    }
                                    if (asuint(r3.w) == 0u) {
                                        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                                        r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                    }
                                    r5.y = (-(r2.y) * 0.5 + r7.x);
                                    r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                                    r3.z = (-(r2.y) * 0.5 + r4.x);
                                    r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                                    r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                                    r5.y = (-(r2.x) * 2.0 + r5.x);
                                    r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                                    r5.y = (-(r3.y) * 2.0 + r5.z);
                                    r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                                    r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                                    r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                                    r5.w = (r2.x * 2.0 + r6.x);
                                    r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                                    r5.w = (r3.y * 2.0 + r6.z);
                                    r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                                    if (asuint(r5.y) != 0u) {
                                        if (asuint(r3.z) == 0u) {
                                            _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                                            r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                        } else {
                                            r7.x = r4.y;
                                        }
                                        if (asuint(r3.w) == 0u) {
                                            _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                                            r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                        }
                                        r5.y = (-(r2.y) * 0.5 + r7.x);
                                        r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                                        r3.z = (-(r2.y) * 0.5 + r4.x);
                                        r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                                        r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                                        r5.y = (-(r2.x) * 2.0 + r5.x);
                                        r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                                        r5.y = (-(r3.y) * 2.0 + r5.z);
                                        r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                                        r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                                        r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                                        r5.w = (r2.x * 2.0 + r6.x);
                                        r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                                        r5.w = (r3.y * 2.0 + r6.z);
                                        r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                                        if (asuint(r5.y) != 0u) {
                                            if (asuint(r3.z) == 0u) {
                                                _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                                                r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                            } else {
                                                r7.x = r4.y;
                                            }
                                            if (asuint(r3.w) == 0u) {
                                                _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                                                r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                            }
                                            r5.y = (-(r2.y) * 0.5 + r7.x);
                                            r4.y = ((asuint(r3.z) != 0u) ? r7.x : r5.y);
                                            r3.z = (-(r2.y) * 0.5 + r4.x);
                                            r4.x = ((asuint(r3.w) != 0u) ? r4.x : r3.z);
                                            r3.zw = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                                            r5.y = (-(r2.x) * 4.0 + r5.x);
                                            r5.x = ((asuint(r3.z) != 0u) ? r5.x : r5.y);
                                            r5.y = (-(r3.y) * 4.0 + r5.z);
                                            r5.z = ((asuint(r3.z) != 0u) ? r5.z : r5.y);
                                            r5.yw = float2(asfloat(~asuint(r3.z)), asfloat(~asuint(r3.w)));
                                            r5.y = asfloat((asuint(r5.w) | asuint(r5.y)));
                                            r5.w = (r2.x * 4.0 + r6.x);
                                            r6.x = ((asuint(r3.w) != 0u) ? r6.x : r5.w);
                                            r5.w = (r3.y * 4.0 + r6.z);
                                            r6.z = ((asuint(r3.w) != 0u) ? r6.z : r5.w);
                                            if (asuint(r5.y) != 0u) {
                                                if (asuint(r3.z) == 0u) {
                                                    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r5.x, r5.z), 0.0);
                                                    r7.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                                } else {
                                                    r7.x = r4.y;
                                                }
                                                if (asuint(r3.w) == 0u) {
                                                    _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r6.x, r6.z), 0.0);
                                                    r4.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
                                                }
                                                r4.z = (-(r2.y) * 0.5 + r7.x);
                                                r4.y = ((asuint(r3.z) != 0u) ? r7.x : r4.z);
                                                r2.y = (-(r2.y) * 0.5 + r4.x);
                                                r4.x = ((asuint(r3.w) != 0u) ? r4.x : r2.y);
                                                r2.yz = float2(asfloat((((abs(r4.y)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((abs(r4.x)) >= (r2.z)) ? 0xFFFFFFFFu : 0u)));
                                                r3.z = (-(r2.x) * 8.0 + r5.x);
                                                r5.x = ((asuint(r2.y) != 0u) ? r5.x : r3.z);
                                                r3.z = (-(r3.y) * 8.0 + r5.z);
                                                r5.z = ((asuint(r2.y) != 0u) ? r5.z : r3.z);
                                                r2.x = (r2.x * 8.0 + r6.x);
                                                r6.x = ((asuint(r2.z) != 0u) ? r6.x : r2.x);
                                                r2.x = (r3.y * 8.0 + r6.z);
                                                r6.z = ((asuint(r2.z) != 0u) ? r6.z : r2.x);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        r2.xz = float2((r0.x + -(r5.x)), (r0.y + -(r5.z)));
        r2.x = ((asuint(r0.w) != 0u) ? r2.x : r2.z);
        r2.yz = float2((-(r0.x) + r6.x), (-(r0.y) + r6.z));
        r2.y = ((asuint(r0.w) != 0u) ? r2.y : r2.z);
        r3.yz = float2(asfloat((((r4.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.x) < (0.0)) ? 0xFFFFFFFFu : 0u)));
        r2.z = (r2.x + r2.y);
        r3.xy = float2(asfloat((((asint(r3.x)) != (asint(r3.y))) ? 0xFFFFFFFFu : 0u)), asfloat((((asint(r3.x)) != (asint(r3.z))) ? 0xFFFFFFFFu : 0u)));
        r2.z = (1.0 / r2.z);
        r3.z = asfloat((((r2.x) < (r2.y)) ? 0xFFFFFFFFu : 0u));
        r2.x = min(r2.y, r2.x);
        r2.y = ((asuint(r3.z) != 0u) ? r3.x : r3.y);
        r0.z = (r0.z * r0.z);
        r2.x = (r2.x * -(r2.z) + 0.5);
        r0.z = (r0.z * cb0[7].x);
        r2.x = asfloat((asuint(r2.x) & asuint(r2.y)));
        r0.z = max(r0.z, r2.x);
        r2.xy = float2((r0.z * r2.w + r0.x), (r0.z * r2.w + r0.y));
        r3.x = ((asuint(r0.w) != 0u) ? r0.x : r2.x);
        r3.y = ((asuint(r0.w) != 0u) ? r2.y : r0.y);
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r3.x, r3.y), 0.0);
        r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    }
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[6].x + cb0[6].z), (i.f_TEXCOORD1.y * cb0[6].y + cb0[6].w));
    _smp = _DitheringTex.Sample(sampler__DitheringTex, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (r0.w * 2.0 + -1.0);
    r0.y = asfloat((((0.0) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    r0.z = asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(-(r0.y)) + asuint(r0.z)));
    r0.y = (float)(asint(r0.y));
    r0.x = (-abs(r0.x) + 1.0);
    r0.x = sqrt(r0.x);
    r0.x = (-(r0.x) + 1.0);
    r0.x = (r0.x * r0.y);
    o0.xyz = float3((r0.x * 0.003921568859368563 + r1.x), (r0.x * 0.003921568859368563 + r1.y), (r0.x * 0.003921568859368563 + r1.z));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
    }
}
