Shader "Hidden/Post FX/Lut Generator"
{
    CGINCLUDE

        #pragma target 3.0
        #pragma multi_compile __ TONEMAPPING_NEUTRAL TONEMAPPING_FILMIC

        #include "UnityCG.cginc"
        #include "ACES.cginc"
        #include "Common.cginc"
        #include "ColorGrading.cginc"
        #include "Tonemapping.cginc"

        half3 _Balance;

        half3 _Lift;
        half3 _InvGamma;
        half3 _Gain;

        half3 _Offset;
        half3 _Power;
        half3 _Slope;

        half _HueShift;
        half _Saturation;
        half _Contrast;

        half3 _ChannelMixerRed;
        half3 _ChannelMixerGreen;
        half3 _ChannelMixerBlue;

        half4 _NeutralTonemapperParams1;
        half4 _NeutralTonemapperParams2;

        sampler2D _Curves;

        half4 _LutParams;

        half3 ColorGrade(half3 color)
        {
            half3 aces = unity_to_ACES(color);

            // ACEScc (log) space
            half3 acescc = ACES_to_ACEScc(aces);

            acescc = OffsetPowerSlope(acescc, _Offset, _Power, _Slope);

            half2 hs = RgbToHsv(acescc).xy;
            half satMultiplier = SecondaryHueSat(hs.x, _Curves);
            satMultiplier *= SecondarySatSat(hs.y, _Curves);
            satMultiplier *= SecondaryLumSat(AcesLuminance(acescc), _Curves);

            acescc = Saturation(acescc, _Saturation * satMultiplier);
            acescc = ContrastLog(acescc, _Contrast);

            aces = ACEScc_to_ACES(acescc);

            // ACEScg (linear) space
            half3 acescg = ACES_to_ACEScg(aces);

            acescg = WhiteBalance(acescg, _Balance);
            acescg = LiftGammaGain(acescg, _Lift, _InvGamma, _Gain);

            half3 hsv = RgbToHsv(max(acescg, 0.0));
            hsv.x = SecondaryHueHue(hsv.x + _HueShift, _Curves);
            acescg = HsvToRgb(hsv);

            acescg = ChannelMixer(acescg, _ChannelMixerRed, _ChannelMixerGreen, _ChannelMixerBlue);

        #if TONEMAPPING_FILMIC

            aces = ACEScg_to_ACES(acescg);
            color = FilmicTonemap(aces);

        #elif TONEMAPPING_NEUTRAL

            color = ACEScg_to_ACES(acescg);
            color = NeutralTonemap(color, _NeutralTonemapperParams1, _NeutralTonemapperParams2);
            color = ACES_to_unity(color);

        #else

            color = ACEScg_to_unity(acescg);

        #endif

            // YRGB curves (done in linear/LDR for now)
            color = YrgbCurve(color, _Curves);

            return color;
        }

        half4 FragCreateLut(VaryingsDefault i) : SV_Target
        {
            // 2D strip lut
            half2 uv = i.uv - _LutParams.yz;
            half3 color;
            color.r = frac(uv.x * _LutParams.x);
            color.b = uv.x - color.r / _LutParams.x;
            color.g = uv.y;

            // Lut is in LogC
            half3 colorLogC = color * _LutParams.w;

            // Switch back to unity linear and color grade
            half3 colorLinear = LogCToLinear(colorLogC);
            half3 graded = ColorGrade(colorLinear);

            return half4(graded, 1.0);
        }

    ENDCG

    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        // (0)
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
float3 _Balance;
float3 _Lift;
float3 _InvGamma;
float3 _Gain;
float3 _Offset;
float3 _Power;
float3 _Slope;
float _HueShift;
float _Saturation;
float _Contrast;
float3 _ChannelMixerRed;
float3 _ChannelMixerGreen;
float3 _ChannelMixerBlue;
float4 _LutParams;
Texture2D _Curves;
SamplerState sampler__Curves;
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
    float4 cb0[18];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_Balance.x, _Balance.y, _Balance.z, 0.0);
    cb0[5] = float4(_Lift.x, _Lift.y, _Lift.z, 0.0);
    cb0[6] = float4(_InvGamma.x, _InvGamma.y, _InvGamma.z, 0.0);
    cb0[7] = float4(_Gain.x, _Gain.y, _Gain.z, 0.0);
    cb0[8] = float4(_Offset.x, _Offset.y, _Offset.z, 0.0);
    cb0[9] = float4(_Power.x, _Power.y, _Power.z, 0.0);
    cb0[10] = float4(_Slope.x, _Slope.y, _Slope.z, _HueShift);
    cb0[11] = float4(_Saturation, _Contrast, 0.0, 0.0);
    cb0[12] = float4(_ChannelMixerRed.x, _ChannelMixerRed.y, _ChannelMixerRed.z, 0.0);
    cb0[13] = float4(_ChannelMixerGreen.x, _ChannelMixerGreen.y, _ChannelMixerGreen.z, 0.0);
    cb0[14] = float4(_ChannelMixerBlue.x, _ChannelMixerBlue.y, _ChannelMixerBlue.z, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(_LutParams.x, _LutParams.y, _LutParams.z, _LutParams.w);
    r0.yz = float2((i.f_TEXCOORD1.x + -(cb0[17].y)), (i.f_TEXCOORD1.y + -(cb0[17].z)));
    r1.x = (r0.y * cb0[17].x);
    r0.x = frac(r1.x);
    r1.x = (r0.x / cb0[17].x);
    r0.w = (r0.y + -(r1.x));
    r0.xyz = float3((r0.x * cb0[17].w + -0.3860360085964203), (r0.z * cb0[17].w + -0.3860360085964203), (r0.w * cb0[17].w + -0.3860360085964203));
    r0.xyz = float3((r0.x * 13.60548210144043), (r0.y * 13.60548210144043), (r0.z * 13.60548210144043));
    r0.xyz = float3(exp2(r0.x), exp2(r0.y), exp2(r0.z));
    r0.xyz = float3((r0.x + -0.047995999455451965), (r0.y + -0.047995999455451965), (r0.z + -0.047995999455451965));
    r0.xyz = float3((r0.x * 0.17999999225139618), (r0.y * 0.17999999225139618), (r0.z * 0.17999999225139618));
    r1.x = ((0.43970099091529846 * r0.x) + (0.38297799229621887 * r0.y) + (0.1773349940776825 * r0.z));
    r1.y = ((0.08979229629039764 * r0.x) + (0.8134229779243469 * r0.y) + (0.09676159918308258 * r0.z));
    r1.z = ((0.01754399947822094 * r0.x) + (0.11154399812221527 * r0.y) + (0.8707039952278137 * r0.z));
    r0.xyz = float3(max(r1.x, 0.0), max(r1.y, 0.0), max(r1.z, 0.0));
    r0.xyz = float3(min(r0.x, 65504.0), min(r0.y, 65504.0), min(r0.z, 65504.0));
    r1.xyz = float3((r0.x * 0.5 + 1.5258779967552982e-05), (r0.y * 0.5 + 1.5258779967552982e-05), (r0.z * 0.5 + 1.5258779967552982e-05));
    r1.xyz = float3(log2(r1.x), log2(r1.y), log2(r1.z));
    r1.xyz = float3((r1.x + 9.720000267028809), (r1.y + 9.720000267028809), (r1.z + 9.720000267028809));
    r1.xyz = float3((r1.x * 0.05707762390375137), (r1.y * 0.05707762390375137), (r1.z * 0.05707762390375137));
    r2.xyz = float3(log2(r0.x), log2(r0.y), log2(r0.z));
    r0.xyz = float3(asfloat((((r0.x) < (3.0517570849042386e-05)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) < (3.0517570849042386e-05)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) < (3.0517570849042386e-05)) ? 0xFFFFFFFFu : 0u)));
    r2.xyz = float3((r2.x + 9.720000267028809), (r2.y + 9.720000267028809), (r2.z + 9.720000267028809));
    r2.xyz = float3((r2.x * 0.05707762390375137), (r2.y * 0.05707762390375137), (r2.z * 0.05707762390375137));
    r0.xyz = float3(((asuint(r0.x) != 0u) ? r1.x : r2.x), ((asuint(r0.y) != 0u) ? r1.y : r2.y), ((asuint(r0.z) != 0u) ? r1.z : r2.z));
    r0.xyz = float3((r0.x * cb0[10].x + cb0[8].x), (r0.y * cb0[10].y + cb0[8].y), (r0.z * cb0[10].z + cb0[8].z));
    r1.xyz = float3(log2(r0.x), log2(r0.y), log2(r0.z));
    r1.xyz = float3((r1.x * cb0[9].x), (r1.y * cb0[9].y), (r1.z * cb0[9].z));
    r1.xyz = float3(exp2(r1.x), exp2(r1.y), exp2(r1.z));
    r2.xyz = float3(asfloat((((0.0) < (r0.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r0.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r0.z)) ? 0xFFFFFFFFu : 0u)));
    r0.xyz = float3(((asuint(r2.x) != 0u) ? r1.x : r0.x), ((asuint(r2.y) != 0u) ? r1.y : r0.y), ((asuint(r2.z) != 0u) ? r1.z : r0.z));
    r0.w = asfloat((((r0.y) >= (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r1.xy = float2(r0.z, r0.y);
    r2.xy = float2((r0.y + -(r1.x)), (r0.z + -(r1.y)));
    r1.zw = float2(-1.0, 0.6666666865348816);
    r2.zw = float2(1.0, -1.0);
    r1.xyzw = float4((r0.w * r2.x + r1.x), (r0.w * r2.y + r1.y), (r0.w * r2.w + r1.w), (r0.w * r2.z + r1.z));
    r0.w = asfloat((((r0.x) >= (r1.x)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r2.z = r1.w;
    r1.w = r0.x;
    r2.xyw = float3(r1.w, r1.y, r1.x);
    r2.xyzw = float4((-(r1.x) + r2.x), (-(r1.y) + r2.y), (-(r1.z) + r2.z), (-(r1.w) + r2.w));
    r1.xyzw = float4((r0.w * r2.x + r1.x), (r0.w * r2.y + r1.y), (r0.w * r2.z + r1.z), (r0.w * r2.w + r1.w));
    r0.w = min(r1.y, r1.w);
    r0.w = (-(r0.w) + r1.x);
    r2.x = (r0.w * 6.0 + 9.999999747378752e-05);
    r1.y = (-(r1.y) + r1.w);
    r1.y = (r1.y / r2.x);
    r1.y = (r1.y + r1.z);
    r1.x = (r1.x + 9.999999747378752e-05);
    r2.z = (r0.w / r1.x);
    r2.x = abs(r1.y);
    r2.yw = float2(0.25, 0.25);
    _smp = _Curves.Sample(sampler__Curves, float2(r2.x, r2.y));
    r1.xyzw = float4(_smp.y, _smp.x, _smp.z, _smp.w);
    _smp = _Curves.Sample(sampler__Curves, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.z, _smp.x, _smp.y, _smp.w);
    r2.x = saturate(r2.x);
    r0.w = (r2.x + r2.x);
    r1.x = saturate(r1.x);
    r1.x = (r1.x + r1.x);
    r0.w = (r0.w * r1.x);
    r1.x = ((r0.x * 0.2125999927520752) + (r0.y * 0.7152000069618225) + (r0.z * 0.0722000002861023));
    r0.xyz = float3((r0.x + -(r1.x)), (r0.y + -(r1.x)), (r0.z + -(r1.x)));
    r1.yw = float2(0.25, 0.25);
    _smp = _Curves.Sample(sampler__Curves, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    r2.x = saturate(r2.x);
    r1.y = (r2.x + r2.x);
    r0.w = (r0.w * r1.y);
    r0.w = (r0.w * cb0[11].x);
    r0.xyz = float3((r0.w * r0.x + r1.x), (r0.w * r0.y + r1.x), (r0.w * r0.z + r1.x));
    r0.xyz = float3((r0.x + -0.41358840465545654), (r0.y + -0.41358840465545654), (r0.z + -0.41358840465545654));
    r0.xyz = float3((r0.x * cb0[11].y + 0.41358840465545654), (r0.y * cb0[11].y + 0.41358840465545654), (r0.z * cb0[11].y + 0.41358840465545654));
    r2.xyzw = float4(asfloat((((r0.x) < (-0.30136987566947937)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.x) < (1.46799635887146)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) < (-0.30136987566947937)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) < (1.46799635887146)) ? 0xFFFFFFFFu : 0u)));
    r0.xyw = float3((r0.x * 17.520000457763672 + -9.720000267028809), (r0.y * 17.520000457763672 + -9.720000267028809), (r0.z * 17.520000457763672 + -9.720000267028809));
    r1.xy = float2(asfloat((((r0.z) < (-0.30136987566947937)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) < (1.46799635887146)) ? 0xFFFFFFFFu : 0u)));
    r0.xyz = float3(exp2(r0.x), exp2(r0.y), exp2(r0.w));
    r2.yw = float2(((asuint(r2.y) != 0u) ? r0.x : 65504.0), ((asuint(r2.w) != 0u) ? r0.y : 65504.0));
    r0.xyw = float3((r0.x + -1.52587890625e-05), (r0.y + -1.52587890625e-05), (r0.z + -1.52587890625e-05));
    r0.z = ((asuint(r1.y) != 0u) ? r0.z : 65504.0);
    r0.xyw = float3((r0.x + r0.x), (r0.y + r0.y), (r0.w + r0.w));
    r2.xy = float2(((asuint(r2.x) != 0u) ? r0.x : r2.y), ((asuint(r2.z) != 0u) ? r0.y : r2.w));
    r2.z = ((asuint(r1.x) != 0u) ? r0.w : r0.z);
    r0.x = ((1.4514392614364624 * r2.x) + (-0.2365107536315918 * r2.y) + (-0.21492856740951538 * r2.z));
    r0.y = ((-0.07655377686023712 * r2.x) + (1.17622971534729 * r2.y) + (-0.09967592358589172 * r2.z));
    r0.z = ((0.008316148072481155 * r2.x) + (-0.006032449658960104 * r2.y) + (0.9977163076400757 * r2.z));
    r2.x = ((0.39040499925613403 * r0.x) + (0.5499410033226013 * r0.y) + (0.008926319889724255 * r0.z));
    r2.y = ((0.07084160298109055 * r0.x) + (0.9631720185279846 * r0.y) + (0.0013577500358223915 * r0.z));
    r2.z = ((0.02310819923877716 * r0.x) + (0.1280210018157959 * r0.y) + (0.9362450242042542 * r0.z));
    r0.xyz = float3((r2.x * cb0[4].x), (r2.y * cb0[4].y), (r2.z * cb0[4].z));
    r2.x = ((2.8584699630737305 * r0.x) + (-1.628790020942688 * r0.y) + (-0.024891000241041183 * r0.z));
    r2.y = ((-0.21018199622631073 * r0.x) + (1.1582000255584717 * r0.y) + (0.00032428099075332284 * r0.z));
    r2.z = ((-0.041811998933553696 * r0.x) + (-0.11816900223493576 * r0.y) + (1.0686700344085693 * r0.z));
    r0.xyz = float3((-(cb0[5].x) + 1.0), (-(cb0[5].y) + 1.0), (-(cb0[5].z) + 1.0));
    r0.xyz = float3((r0.x * cb0[7].x), (r0.y * cb0[7].y), (r0.z * cb0[7].z));
    r3.xyz = float3((cb0[5].x * cb0[7].x), (cb0[5].y * cb0[7].y), (cb0[5].z * cb0[7].z));
    r0.xyz = float3((r2.x * r0.x + r3.x), (r2.y * r0.y + r3.y), (r2.z * r0.z + r3.z));
    r2.xyz = float3(log2(r0.x), log2(r0.y), log2(r0.z));
    r2.xyz = float3((r2.x * cb0[6].x), (r2.y * cb0[6].y), (r2.z * cb0[6].z));
    r2.xyz = float3(exp2(r2.x), exp2(r2.y), exp2(r2.z));
    r3.xyz = float3(asfloat((((0.0) < (r0.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r0.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r0.z)) ? 0xFFFFFFFFu : 0u)));
    r0.xyw = float3(((asuint(r3.y) != 0u) ? r2.y : r0.y), ((asuint(r3.z) != 0u) ? r2.z : r0.z), ((asuint(r3.x) != 0u) ? r2.x : r0.x));
    r1.x = asfloat((((r0.x) >= (r0.y)) ? 0xFFFFFFFFu : 0u));
    r1.x = asfloat((asuint(r1.x) & asuint(1.0)));
    r2.xy = float2(r0.y, r0.x);
    r3.xy = float2((r0.x + -(r2.x)), (r0.y + -(r2.y)));
    r2.zw = float2(-1.0, 0.6666666865348816);
    r3.zw = float2(1.0, -1.0);
    r2.xyzw = float4((r1.x * r3.x + r2.x), (r1.x * r3.y + r2.y), (r1.x * r3.z + r2.z), (r1.x * r3.w + r2.w));
    r1.x = asfloat((((r0.w) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r1.x = asfloat((asuint(r1.x) & asuint(1.0)));
    r0.xyz = float3(r2.x, r2.y, r2.w);
    r2.xyw = float3(r0.w, r0.y, r0.x);
    r2.xyzw = float4((-(r0.x) + r2.x), (-(r0.y) + r2.y), (-(r0.z) + r2.z), (-(r0.w) + r2.w));
    r0.xyzw = float4((r1.x * r2.x + r0.x), (r1.x * r2.y + r0.y), (r1.x * r2.z + r0.z), (r1.x * r2.w + r0.w));
    r1.x = min(r0.y, r0.w);
    r1.x = (r0.x + -(r1.x));
    r1.y = (r1.x * 6.0 + 9.999999747378752e-05);
    r0.y = (-(r0.y) + r0.w);
    r0.y = (r0.y / r1.y);
    r0.y = (r0.y + r0.z);
    r1.z = (abs(r0.y) + cb0[10].w);
    _smp = _Curves.Sample(sampler__Curves, float2(r1.z, r1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = saturate(r2.x);
    r0.y = (r2.x + -0.5);
    r0.y = (r0.y + r1.z);
    r0.z = asfloat((((1.0) < (r0.y)) ? 0xFFFFFFFFu : 0u));
    r1.yz = float2((r0.y + 1.0), (r0.y + -1.0));
    r0.z = ((asuint(r0.z) != 0u) ? r1.z : r0.y);
    r0.y = asfloat((((r0.y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = ((asuint(r0.y) != 0u) ? r1.y : r0.z);
    r0.yzw = float3((r0.y + 1.0), (r0.y + 0.6666666865348816), (r0.y + 0.3333333432674408));
    r0.yzw = float3(frac(r0.y), frac(r0.z), frac(r0.w));
    r0.yzw = float3((r0.y * 6.0 + -3.0), (r0.z * 6.0 + -3.0), (r0.w * 6.0 + -3.0));
    r0.yzw = float3(saturate((abs(r0.y) + -1.0)), saturate((abs(r0.z) + -1.0)), saturate((abs(r0.w) + -1.0)));
    r0.yzw = float3((r0.y + -1.0), (r0.z + -1.0), (r0.w + -1.0));
    r1.y = (r0.x + 9.999999747378752e-05);
    r1.x = (r1.x / r1.y);
    r0.yzw = float3((r1.x * r0.y + 1.0), (r1.x * r0.z + 1.0), (r1.x * r0.w + 1.0));
    r0.xyz = float3((r0.y * r0.x), (r0.z * r0.x), (r0.w * r0.x));
    r1.x = ((r0.x * cb0[12].x) + (r0.y * cb0[12].y) + (r0.z * cb0[12].z));
    r1.y = ((r0.x * cb0[13].x) + (r0.y * cb0[13].y) + (r0.z * cb0[13].z));
    r1.z = ((r0.x * cb0[14].x) + (r0.y * cb0[14].y) + (r0.z * cb0[14].z));
    r0.x = ((1.705049991607666 * r1.x) + (-0.6217899918556213 * r1.y) + (-0.08325999975204468 * r1.z));
    r0.y = ((-0.13026000559329987 * r1.x) + (1.1407999992370605 * r1.y) + (-0.01054999977350235 * r1.z));
    r0.z = ((-0.024000000208616257 * r1.x) + (-0.12896999716758728 * r1.y) + (1.1529699563980103 * r1.z));
    r0.xyz = float3((r0.x + 0.00390625), (r0.y + 0.00390625), (r0.z + 0.00390625));
    r0.w = 0.75;
    _smp = _Curves.Sample(sampler__Curves, float2(r0.x, r0.w));
    r1.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    r1.x = saturate(r1.x);
    _smp = _Curves.Sample(sampler__Curves, float2(r0.y, r0.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _Curves.Sample(sampler__Curves, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = saturate(r0.w);
    r1.y = saturate(r2.w);
    r0.xyz = float3((r1.x + 0.00390625), (r1.y + 0.00390625), (r1.z + 0.00390625));
    r0.w = 0.75;
    _smp = _Curves.Sample(sampler__Curves, float2(r0.x, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.x = saturate(r1.x);
    _smp = _Curves.Sample(sampler__Curves, float2(r0.y, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _Curves.Sample(sampler__Curves, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.z = saturate(r0.z);
    o0.y = saturate(r1.y);
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
    }
}
