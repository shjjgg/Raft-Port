Shader "Hidden/Post FX/Depth Of Field"
{
    Properties
    {
        _MainTex ("", 2D) = "black"
    }

    CGINCLUDE
        #pragma exclude_renderers d3d11_9x
    ENDCG

    // SubShader with SM 5.0 support
    // Gather intrinsics are used to reduce texture sample count.
    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        Pass // 0
        {
            Name "CoC Calculation"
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
float4 _MainTex_TexelSize;
float _Distance;
float _LensCoeff;
float _RcpMaxCoC;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_Distance, _LensCoeff, 0.0, _RcpMaxCoC);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r0.y = (r0.x + -(cb0[4].x));
    r0.x = max(r0.x, 9.999999747378752e-06);
    r0.y = (r0.y * cb0[4].y);
    r0.x = (r0.y / r0.x);
    r0.x = (r0.x * 0.5);
    r0.x = (r0.x * cb0[4].w + 0.5);
    o0.xyzw = float4(saturate(r0.x), saturate(r0.x), saturate(r0.x), saturate(r0.x));
    return o0;
}

            ENDCG
        }

        Pass // 1
        {
            Name "CoC Temporal Filter"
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
float4 _MainTex_TexelSize;
float3 _TaaParams;
Texture2D _CoCTex;
SamplerState sampler__CoCTex;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, _TaaParams.x, _TaaParams.y, _TaaParams.z);
    r0.xy = float2((cb0[2].y * -0.0), (cb0[2].y * -1.0));
    r1.xy = float2((i.f_TEXCOORD1.x + -(cb0[5].y)), (i.f_TEXCOORD1.y + -(cb0[5].z)));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r1.x, r1.y));
    r0.w = _smp.x;
    r1.xyzw = float4((-(cb0[2].x) * 1.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.0 + i.f_TEXCOORD1.y), (-(cb0[2].y) * 0.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 1.0 + i.f_TEXCOORD1.y));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r1.x, r1.y));
    r1.x = _smp.x;
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r1.z, r1.w));
    r0.z = _smp.x;
    r1.y = asfloat((((r1.x) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r2.z = ((asuint(r1.y) != 0u) ? r1.x : r0.w);
    r1.x = max(r0.w, r1.x);
    r1.x = max(r0.z, r1.x);
    r1.z = asfloat((((r0.z) < (r2.z)) ? 0xFFFFFFFFu : 0u));
    r3.xy = float2((cb0[2].x * 1.0), (cb0[2].y * 0.0));
    r3.zw = float2(-(r3.x), -(r3.y));
    r2.xy = float2(asfloat((asuint(r1.y) & asuint(r3.z))), asfloat((asuint(r1.y) & asuint(r3.w))));
    r0.xyz = float3(((asuint(r1.z) != 0u) ? r0.x : r2.x), ((asuint(r1.z) != 0u) ? r0.y : r2.y), ((asuint(r1.z) != 0u) ? r0.z : r2.z));
    r2.xy = float2((cb0[2].y * 0.0), (cb0[2].y * 1.0));
    r4.xyzw = float4((cb0[2].y * 0.0 + i.f_TEXCOORD1.x), (cb0[2].y * 1.0 + i.f_TEXCOORD1.y), (cb0[2].x * 1.0 + i.f_TEXCOORD1.x), (cb0[2].y * 0.0 + i.f_TEXCOORD1.y));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r4.x, r4.y));
    r2.z = _smp.x;
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r4.z, r4.w));
    r1.y = _smp.x;
    r1.z = asfloat((((r2.z) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r1.x = max(r1.x, r2.z);
    r1.x = max(r1.y, r1.x);
    r0.xyz = float3(((asuint(r1.z) != 0u) ? r2.x : r0.x), ((asuint(r1.z) != 0u) ? r2.y : r0.y), ((asuint(r1.z) != 0u) ? r2.z : r0.z));
    r1.z = asfloat((((r1.y) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.z = min(r1.y, r0.z);
    r0.xy = float2(((asuint(r1.z) != 0u) ? r3.x : r0.x), ((asuint(r1.z) != 0u) ? r3.y : r0.y));
    r0.xy = float2((r0.x + i.f_TEXCOORD1.x), (r0.y + i.f_TEXCOORD1.y));
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(r0.x, r0.y));
    r0.xy = float2(_smp.x, _smp.y);
    r0.xy = float2((-(r0.x) + i.f_TEXCOORD1.x), (-(r0.y) + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r0.x = _smp.x;
    r0.x = max(r0.z, r0.x);
    r0.x = min(r1.x, r0.x);
    r0.x = (-(r0.w) + r0.x);
    o0.xyzw = float4((cb0[5].w * r0.x + r0.w), (cb0[5].w * r0.x + r0.w), (cb0[5].w * r0.x + r0.w), (cb0[5].w * r0.x + r0.w));
    return o0;
}

            ENDCG
        }

        Pass // 2
        {
            Name "Downsample and Prefilter"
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
float4 _MainTex_TexelSize;
float _MaxCoC;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CoCTex;
SamplerState sampler__CoCTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    r0.xyzw = float4((-(cb0[2].x) * 0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y), (-(cb0[2].x) * -0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r1.xyz = float3(_smp.x, _smp.y, _smp.z);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r0.xyz = float3(_smp.x, _smp.y, _smp.z);
    r0.w = max(r1.z, r1.y);
    r0.w = max(r0.w, r1.x);
    r0.w = (r0.w + 1.0);
    r2.xyzw = float4((-(cb0[2].x) * 0.5 + i.f_TEXCOORD1.z), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.w), (-(cb0[2].x) * -0.5 + i.f_TEXCOORD1.z), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.w));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r2.z, r2.w));
    r1.w = _smp.x;
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r2.x, r2.y));
    r2.x = _smp.x;
    r2.x = (r2.x * 2.0 + -1.0);
    r1.w = (r1.w * 2.0 + -1.0);
    r0.w = (abs(r1.w) / r0.w);
    r1.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    r2.y = max(r0.z, r0.y);
    r2.y = max(r0.x, r2.y);
    r2.y = (r2.y + 1.0);
    r2.y = (abs(r2.x) / r2.y);
    r0.xyz = float3((r0.x * r2.y + r1.x), (r0.y * r2.y + r1.y), (r0.z * r2.y + r1.z));
    r0.w = (r0.w + r2.y);
    r3.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r3.x, r3.y));
    r1.xyz = float3(_smp.x, _smp.y, _smp.z);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r3.z, r3.w));
    r2.yzw = float3(_smp.x, _smp.y, _smp.z);
    r3.x = max(r1.z, r1.y);
    r3.x = max(r1.x, r3.x);
    r3.x = (r3.x + 1.0);
    r4.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.z), (cb0[2].y * 0.5 + i.f_TEXCOORD1.w), (cb0[2].x * 0.5 + i.f_TEXCOORD1.z), (cb0[2].y * 0.5 + i.f_TEXCOORD1.w));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r4.x, r4.y));
    r3.y = _smp.x;
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r4.z, r4.w));
    r3.z = _smp.x;
    r3.z = (r3.z * 2.0 + -1.0);
    r3.y = (r3.y * 2.0 + -1.0);
    r3.x = (abs(r3.y) / r3.x);
    r3.y = min(r3.z, r3.y);
    r0.xyz = float3((r1.x * r3.x + r0.x), (r1.y * r3.x + r0.y), (r1.z * r3.x + r0.z));
    r0.w = (r0.w + r3.x);
    r1.x = max(r2.w, r2.z);
    r1.x = max(r1.x, r2.y);
    r1.x = (r1.x + 1.0);
    r1.x = (abs(r3.z) / r1.x);
    r0.xyz = float3((r2.y * r1.x + r0.x), (r2.z * r1.x + r0.y), (r2.w * r1.x + r0.z));
    r0.w = (r0.w + r1.x);
    r0.w = max(r0.w, 9.999999747378752e-06);
    r0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
    r0.w = min(r1.w, r3.y);
    r1.x = max(r1.w, r3.y);
    r1.x = max(r1.x, r2.x);
    r0.w = min(r0.w, r2.x);
    r1.y = asfloat((((r1.x) < (-(r0.w))) ? 0xFFFFFFFFu : 0u));
    r0.w = ((asuint(r1.y) != 0u) ? r0.w : r1.x);
    r0.w = (r0.w * cb0[4].z);
    r1.x = (cb0[2].y + cb0[2].y);
    r1.x = (1.0 / r1.x);
    r1.x = saturate((abs(r0.w) * r1.x));
    o0.w = r0.w;
    r0.w = (r1.x * -2.0 + 3.0);
    r1.x = (r1.x * r1.x);
    r0.w = (r0.w * r1.x);
    o0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    return o0;
}

            ENDCG
        }

        Pass // 3
        {
            Name "Bokeh Filter (small)"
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
float4 _MainTex_TexelSize;
static const float4 icb[16] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.5454545617103577, 0.0, 0.0, 0.0), float4(0.16855472326278687, 0.5187581181526184, 0.0, 0.0), float4(-0.4412820339202881, 0.3206101059913635, 0.0, 0.0), float4(-0.4412819743156433, -0.3206101953983307, 0.0, 0.0), float4(0.16855479776859283, -0.5187581181526184, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.80901700258255, 0.5877852439880371, 0.0, 0.0), float4(0.30901697278022766, 0.9510565400123596, 0.0, 0.0), float4(-0.30901703238487244, 0.9510564804077148, 0.0, 0.0), float4(-0.8090170621871948, 0.5877851843833923, 0.0, 0.0), float4(-1.0, 0.0, 0.0, 0.0), float4(-0.8090169429779053, -0.5877853631973267, 0.0, 0.0), float4(-0.3090166449546814, -0.9510565996170044, 0.0, 0.0), float4(0.3090171217918396, -0.9510564804077148, 0.0, 0.0), float4(0.8090169429779053, -0.5877853035926819, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(2.2420775429197073e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.19634954631328583);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 4
        {
            Name "Bokeh Filter (medium)"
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
float4 _MainTex_TexelSize;
static const float4 icb[22] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.5333333611488342, 0.0, 0.0, 0.0), float4(0.33252790570259094, 0.41697680950164795, 0.0, 0.0), float4(-0.11867784708738327, 0.5199615955352783, 0.0, 0.0), float4(-0.4805167317390442, 0.23140470683574677, 0.0, 0.0), float4(-0.4805167317390442, -0.23140467703342438, 0.0, 0.0), float4(-0.11867763102054596, -0.5199616551399231, 0.0, 0.0), float4(0.33252784609794617, -0.4169768989086151, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.9009688496589661, 0.43388375639915466, 0.0, 0.0), float4(0.6234897971153259, 0.7818315029144287, 0.0, 0.0), float4(0.22252097725868225, 0.9749279022216797, 0.0, 0.0), float4(-0.22252094745635986, 0.9749279022216797, 0.0, 0.0), float4(-0.6234899759292603, 0.7818313837051392, 0.0, 0.0), float4(-0.9009688496589661, 0.43388381600379944, 0.0, 0.0), float4(-1.0, 0.0, 0.0, 0.0), float4(-0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(-0.6234896183013916, -0.7818316221237183, 0.0, 0.0), float4(-0.22252054512500763, -0.9749280214309692, 0.0, 0.0), float4(0.22252149879932404, -0.9749277830123901, 0.0, 0.0), float4(0.6234896779060364, -0.7818316221237183, 0.0, 0.0), float4(0.9009688496589661, -0.43388375639915466, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(3.0828566215145976e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.14279966056346893);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 5
        {
            Name "Bokeh Filter (large)"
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
float4 _MainTex_TexelSize;
static const float4 icb[43] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.3636363744735718, 0.0, 0.0, 0.0), float4(0.2267235666513443, 0.28430238366127014, 0.0, 0.0), float4(-0.08091671019792557, 0.354519248008728, 0.0, 0.0), float4(-0.327625036239624, 0.15777593851089478, 0.0, 0.0), float4(-0.327625036239624, -0.1577759087085724, 0.0, 0.0), float4(-0.08091656118631363, -0.3545192778110504, 0.0, 0.0), float4(0.22672352194786072, -0.28430241346359253, 0.0, 0.0), float4(0.6818181872367859, 0.0, 0.0, 0.0), float4(0.6142969727516174, 0.2958298325538635, 0.0, 0.0), float4(0.4251066744327545, 0.5330669283866882, 0.0, 0.0), float4(0.1517188549041748, 0.6647235751152039, 0.0, 0.0), float4(-0.15171882510185242, 0.6647235751152039, 0.0, 0.0), float4(-0.42510679364204407, 0.5330668687820435, 0.0, 0.0), float4(-0.6142969727516174, 0.2958298623561859, 0.0, 0.0), float4(-0.6818181872367859, 0.0, 0.0, 0.0), float4(-0.6142969727516174, -0.2958298325538635, 0.0, 0.0), float4(-0.42510655522346497, -0.5330670475959778, 0.0, 0.0), float4(-0.15171855688095093, -0.6647236347198486, 0.0, 0.0), float4(0.15171919763088226, -0.6647235155105591, 0.0, 0.0), float4(0.42510661482810974, -0.5330670475959778, 0.0, 0.0), float4(0.6142969727516174, -0.2958298325538635, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.955572783946991, 0.2947551906108856, 0.0, 0.0), float4(0.826238751411438, 0.5633201003074646, 0.0, 0.0), float4(0.6234897971153259, 0.7818315029144287, 0.0, 0.0), float4(0.3653409779071808, 0.9308737516403198, 0.0, 0.0), float4(0.07473000138998032, 0.9972038269042969, 0.0, 0.0), float4(-0.22252094745635986, 0.9749279022216797, 0.0, 0.0), float4(-0.5000000596046448, 0.8660253882408142, 0.0, 0.0), float4(-0.7330519556999207, 0.6801726818084717, 0.0, 0.0), float4(-0.9009688496589661, 0.43388381600379944, 0.0, 0.0), float4(-0.9888308644294739, 0.14904208481311798, 0.0, 0.0), float4(-0.9888308048248291, -0.14904248714447021, 0.0, 0.0), float4(-0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(-0.7330518364906311, -0.6801728010177612, 0.0, 0.0), float4(-0.49999991059303284, -0.866025447845459, 0.0, 0.0), float4(-0.22252100706100464, -0.9749279022216797, 0.0, 0.0), float4(0.0747302919626236, -0.9972037672996521, 0.0, 0.0), float4(0.3653414845466614, -0.9308735728263855, 0.0, 0.0), float4(0.6234896779060364, -0.7818316221237183, 0.0, 0.0), float4(0.8262388110160828, -0.563319981098175, 0.0, 0.0), float4(0.9555729031562805, -0.29475483298301697, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(6.025583396596713e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.0730602964758873);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 6
        {
            Name "Bokeh Filter (very large)"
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
float4 _MainTex_TexelSize;
static const float4 icb[71] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.27586209774017334, 0.0, 0.0, 0.0), float4(0.17199720442295074, 0.2156776785850525, 0.0, 0.0), float4(-0.06138509511947632, 0.2689456641674042, 0.0, 0.0), float4(-0.2485431581735611, 0.11969210207462311, 0.0, 0.0), float4(-0.2485431581735611, -0.11969207972288132, 0.0, 0.0), float4(-0.061384983360767365, -0.26894569396972656, 0.0, 0.0), float4(0.17199717462062836, -0.21567770838737488, 0.0, 0.0), float4(0.517241358757019, 0.0, 0.0, 0.0), float4(0.46601834893226624, 0.2244226187467575, 0.0, 0.0), float4(0.3224947154521942, 0.40439558029174805, 0.0, 0.0), float4(0.1150970533490181, 0.5042730569839478, 0.0, 0.0), float4(-0.1150970384478569, 0.5042730569839478, 0.0, 0.0), float4(-0.3224948048591614, 0.40439552068710327, 0.0, 0.0), float4(-0.46601834893226624, 0.2244226485490799, 0.0, 0.0), float4(-0.517241358757019, 0.0, 0.0, 0.0), float4(-0.46601834893226624, -0.2244226187467575, 0.0, 0.0), float4(-0.32249462604522705, -0.4043956398963928, 0.0, 0.0), float4(-0.11509682983160019, -0.5042731165885925, 0.0, 0.0), float4(0.11509732156991959, -0.504272997379303, 0.0, 0.0), float4(0.32249465584754944, -0.4043956398963928, 0.0, 0.0), float4(0.46601834893226624, -0.2244226187467575, 0.0, 0.0), float4(0.7586206793785095, 0.0, 0.0, 0.0), float4(0.7249172925949097, 0.2236073762178421, 0.0, 0.0), float4(0.6268017888069153, 0.42734628915786743, 0.0, 0.0), float4(0.4729922413825989, 0.5931135416030884, 0.0, 0.0), float4(0.27715522050857544, 0.7061800956726074, 0.0, 0.0), float4(0.056691724807024, 0.7564994692802429, 0.0, 0.0), float4(-0.16880899667739868, 0.7396004796028137, 0.0, 0.0), float4(-0.37931039929389954, 0.6569847464561462, 0.0, 0.0), float4(-0.5561083555221558, 0.515993058681488, 0.0, 0.0), float4(-0.6834936141967773, 0.32915323972702026, 0.0, 0.0), float4(-0.7501475214958191, 0.1130664050579071, 0.0, 0.0), float4(-0.7501475214958191, -0.11306671053171158, 0.0, 0.0), float4(-0.6834936141967773, -0.3291531801223755, 0.0, 0.0), float4(-0.556108295917511, -0.5159931778907776, 0.0, 0.0), float4(-0.37931028008461, -0.656984806060791, 0.0, 0.0), float4(-0.16880904138088226, -0.7396004796028137, 0.0, 0.0), float4(0.05669194459915161, -0.7564994096755981, 0.0, 0.0), float4(0.2771556079387665, -0.7061799168586731, 0.0, 0.0), float4(0.4729921519756317, -0.5931136608123779, 0.0, 0.0), float4(0.6268018484115601, -0.42734619975090027, 0.0, 0.0), float4(0.7249173521995544, -0.2236071079969406, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.9749279022216797, 0.22252093255519867, 0.0, 0.0), float4(0.9009688496589661, 0.43388375639915466, 0.0, 0.0), float4(0.7818315029144287, 0.6234897971153259, 0.0, 0.0), float4(0.6234897971153259, 0.7818315029144287, 0.0, 0.0), float4(0.4338836371898651, 0.9009689092636108, 0.0, 0.0), float4(0.22252097725868225, 0.9749279022216797, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(-0.22252094745635986, 0.9749279022216797, 0.0, 0.0), float4(-0.4338838458061218, 0.9009688496589661, 0.0, 0.0), float4(-0.6234899759292603, 0.7818313837051392, 0.0, 0.0), float4(-0.781831681728363, 0.6234895586967468, 0.0, 0.0), float4(-0.9009688496589661, 0.43388381600379944, 0.0, 0.0), float4(-0.9749279022216797, 0.22252093255519867, 0.0, 0.0), float4(-1.0, 0.0, 0.0, 0.0), float4(-0.9749279022216797, -0.2225208729505539, 0.0, 0.0), float4(-0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(-0.7818313837051392, -0.6234899163246155, 0.0, 0.0), float4(-0.6234896183013916, -0.7818316221237183, 0.0, 0.0), float4(-0.4338834583759308, -0.9009690284729004, 0.0, 0.0), float4(-0.22252054512500763, -0.9749280214309692, 0.0, 0.0), float4(0.0, -1.0, 0.0, 0.0), float4(0.22252149879932404, -0.9749277830123901, 0.0, 0.0), float4(0.4338834881782532, -0.9009689688682556, 0.0, 0.0), float4(0.6234896779060364, -0.7818316221237183, 0.0, 0.0), float4(0.7818314433097839, -0.6234898567199707, 0.0, 0.0), float4(0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(0.9749279022216797, -0.2225208580493927, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(9.949219096706201e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.04424778372049332);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 7
        {
            Name "Postfilter"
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
float4 _MainTex_TexelSize;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xyzw = float4((-(cb0[2].x) * 0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y), (-(cb0[2].x) * -0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyzw = float4((r0.x + r1.x), (r0.y + r1.y), (r0.z + r1.z), (r0.w + r1.w));
    r1.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyzw = float4((r0.x + r2.x), (r0.y + r2.y), (r0.z + r2.z), (r0.w + r2.w));
    r0.xyzw = float4((r1.x + r0.x), (r1.y + r0.y), (r1.z + r0.z), (r1.w + r0.w));
    o0.xyzw = float4((r0.x * 0.25), (r0.y * 0.25), (r0.z * 0.25), (r0.w * 0.25));
    return o0;
}

            ENDCG
        }
    }

    // Fallback SubShader with SM 3.0
    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        Pass // 0
        {
            Name "CoC Calculation"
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
float4 _MainTex_TexelSize;
float _Distance;
float _LensCoeff;
float _RcpMaxCoC;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_Distance, _LensCoeff, 0.0, _RcpMaxCoC);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r0.y = (r0.x + -(cb0[4].x));
    r0.x = max(r0.x, 9.999999747378752e-06);
    r0.y = (r0.y * cb0[4].y);
    r0.x = (r0.y / r0.x);
    r0.x = (r0.x * 0.5);
    r0.x = (r0.x * cb0[4].w + 0.5);
    o0.xyzw = float4(saturate(r0.x), saturate(r0.x), saturate(r0.x), saturate(r0.x));
    return o0;
}

            ENDCG
        }

        Pass // 1
        {
            Name "CoC Temporal Filter"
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
float4 _MainTex_TexelSize;
float3 _TaaParams;
Texture2D _CoCTex;
SamplerState sampler__CoCTex;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, _TaaParams.x, _TaaParams.y, _TaaParams.z);
    r0.xy = float2((cb0[2].y * -0.0), (cb0[2].y * -1.0));
    r1.xy = float2((i.f_TEXCOORD1.x + -(cb0[5].y)), (i.f_TEXCOORD1.y + -(cb0[5].z)));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyzw = float4((-(cb0[2].x) * 1.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.0 + i.f_TEXCOORD1.y), (-(cb0[2].y) * 0.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 1.0 + i.f_TEXCOORD1.y));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r2.x, r2.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = asfloat((((r3.x) < (r1.x)) ? 0xFFFFFFFFu : 0u));
    r4.z = ((asuint(r0.w) != 0u) ? r3.x : r1.x);
    r1.y = max(r1.x, r3.x);
    r1.y = max(r2.x, r1.y);
    r1.z = asfloat((((r2.x) < (r4.z)) ? 0xFFFFFFFFu : 0u));
    r0.z = r2.x;
    r2.xy = float2((cb0[2].x * 1.0), (cb0[2].y * 0.0));
    r2.zw = float2(-(r2.x), -(r2.y));
    r4.xy = float2(asfloat((asuint(r0.w) & asuint(r2.z))), asfloat((asuint(r0.w) & asuint(r2.w))));
    r0.xyz = float3(((asuint(r1.z) != 0u) ? r0.x : r4.x), ((asuint(r1.z) != 0u) ? r0.y : r4.y), ((asuint(r1.z) != 0u) ? r0.z : r4.z));
    r3.xy = float2((cb0[2].y * 0.0), (cb0[2].y * 1.0));
    r4.xyzw = float4((cb0[2].y * 0.0 + i.f_TEXCOORD1.x), (cb0[2].y * 1.0 + i.f_TEXCOORD1.y), (cb0[2].x * 1.0 + i.f_TEXCOORD1.x), (cb0[2].y * 0.0 + i.f_TEXCOORD1.y));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r4.x, r4.y));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r4.z, r4.w));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = asfloat((((r5.x) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r3.z = r5.x;
    r1.y = max(r1.y, r5.x);
    r1.y = max(r4.x, r1.y);
    r0.xyz = float3(((asuint(r0.w) != 0u) ? r3.x : r0.x), ((asuint(r0.w) != 0u) ? r3.y : r0.y), ((asuint(r0.w) != 0u) ? r3.z : r0.z));
    r0.w = asfloat((((r4.x) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.z = min(r4.x, r0.z);
    r0.xy = float2(((asuint(r0.w) != 0u) ? r2.x : r0.x), ((asuint(r0.w) != 0u) ? r2.y : r0.y));
    r0.xy = float2((r0.x + i.f_TEXCOORD1.x), (r0.y + i.f_TEXCOORD1.y));
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(r0.x, r0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xy = float2((-(r2.x) + i.f_TEXCOORD1.x), (-(r2.y) + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = max(r0.z, r2.x);
    r0.x = min(r1.y, r0.x);
    r0.x = (-(r1.x) + r0.x);
    o0.xyzw = float4((cb0[5].w * r0.x + r1.x), (cb0[5].w * r0.x + r1.x), (cb0[5].w * r0.x + r1.x), (cb0[5].w * r0.x + r1.x));
    return o0;
}

            ENDCG
        }

        Pass // 2
        {
            Name "Downsample and Prefilter"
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
float4 _MainTex_TexelSize;
float _MaxCoC;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CoCTex;
SamplerState sampler__CoCTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    r0.xyzw = float4((-(cb0[2].x) * 0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y), (-(cb0[2].x) * -0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = max(r1.z, r1.y);
    r0.w = max(r0.w, r1.x);
    r0.w = (r0.w + 1.0);
    r2.xyzw = float4((-(cb0[2].x) * 0.5 + i.f_TEXCOORD1.z), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.w), (-(cb0[2].x) * -0.5 + i.f_TEXCOORD1.z), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.w));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r2.z, r2.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r2.x, r2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (r2.x * 2.0 + -1.0);
    r2.x = (r3.x * 2.0 + -1.0);
    r0.w = (abs(r2.x) / r0.w);
    r1.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    r2.y = max(r0.z, r0.y);
    r2.y = max(r0.x, r2.y);
    r2.y = (r2.y + 1.0);
    r2.y = (abs(r1.w) / r2.y);
    r0.xyz = float3((r0.x * r2.y + r1.x), (r0.y * r2.y + r1.y), (r0.z * r2.y + r1.z));
    r0.w = (r0.w + r2.y);
    r3.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r3.z, r3.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = max(r4.z, r4.y);
    r1.x = max(r1.x, r4.x);
    r1.x = (r1.x + 1.0);
    r5.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.z), (cb0[2].y * 0.5 + i.f_TEXCOORD1.w), (cb0[2].x * 0.5 + i.f_TEXCOORD1.z), (cb0[2].y * 0.5 + i.f_TEXCOORD1.w));
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r5.x, r5.y));
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CoCTex.Sample(sampler__CoCTex, float2(r5.z, r5.w));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (r5.x * 2.0 + -1.0);
    r1.z = (r6.x * 2.0 + -1.0);
    r1.x = (abs(r1.z) / r1.x);
    r1.z = min(r1.y, r1.z);
    r0.xyz = float3((r4.x * r1.x + r0.x), (r4.y * r1.x + r0.y), (r4.z * r1.x + r0.z));
    r0.w = (r0.w + r1.x);
    r1.x = max(r3.z, r3.y);
    r1.x = max(r1.x, r3.x);
    r1.x = (r1.x + 1.0);
    r1.x = (abs(r1.y) / r1.x);
    r0.xyz = float3((r3.x * r1.x + r0.x), (r3.y * r1.x + r0.y), (r3.z * r1.x + r0.z));
    r0.w = (r0.w + r1.x);
    r0.w = max(r0.w, 9.999999747378752e-06);
    r0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
    r0.w = min(r1.z, r2.x);
    r1.x = max(r1.z, r2.x);
    r1.x = max(r1.x, r1.w);
    r0.w = min(r0.w, r1.w);
    r1.y = asfloat((((r1.x) < (-(r0.w))) ? 0xFFFFFFFFu : 0u));
    r0.w = ((asuint(r1.y) != 0u) ? r0.w : r1.x);
    r0.w = (r0.w * cb0[4].z);
    r1.x = (cb0[2].y + cb0[2].y);
    r1.x = (1.0 / r1.x);
    r1.x = saturate((abs(r0.w) * r1.x));
    o0.w = r0.w;
    r0.w = (r1.x * -2.0 + 3.0);
    r1.x = (r1.x * r1.x);
    r0.w = (r0.w * r1.x);
    o0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    return o0;
}

            ENDCG
        }

        Pass // 3
        {
            Name "Bokeh Filter (small)"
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
float4 _MainTex_TexelSize;
static const float4 icb[16] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.5454545617103577, 0.0, 0.0, 0.0), float4(0.16855472326278687, 0.5187581181526184, 0.0, 0.0), float4(-0.4412820339202881, 0.3206101059913635, 0.0, 0.0), float4(-0.4412819743156433, -0.3206101953983307, 0.0, 0.0), float4(0.16855479776859283, -0.5187581181526184, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.80901700258255, 0.5877852439880371, 0.0, 0.0), float4(0.30901697278022766, 0.9510565400123596, 0.0, 0.0), float4(-0.30901703238487244, 0.9510564804077148, 0.0, 0.0), float4(-0.8090170621871948, 0.5877851843833923, 0.0, 0.0), float4(-1.0, 0.0, 0.0, 0.0), float4(-0.8090169429779053, -0.5877853631973267, 0.0, 0.0), float4(-0.3090166449546814, -0.9510565996170044, 0.0, 0.0), float4(0.3090171217918396, -0.9510564804077148, 0.0, 0.0), float4(0.8090169429779053, -0.5877853035926819, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(2.2420775429197073e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.19634954631328583);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 4
        {
            Name "Bokeh Filter (medium)"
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
float4 _MainTex_TexelSize;
static const float4 icb[22] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.5333333611488342, 0.0, 0.0, 0.0), float4(0.33252790570259094, 0.41697680950164795, 0.0, 0.0), float4(-0.11867784708738327, 0.5199615955352783, 0.0, 0.0), float4(-0.4805167317390442, 0.23140470683574677, 0.0, 0.0), float4(-0.4805167317390442, -0.23140467703342438, 0.0, 0.0), float4(-0.11867763102054596, -0.5199616551399231, 0.0, 0.0), float4(0.33252784609794617, -0.4169768989086151, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.9009688496589661, 0.43388375639915466, 0.0, 0.0), float4(0.6234897971153259, 0.7818315029144287, 0.0, 0.0), float4(0.22252097725868225, 0.9749279022216797, 0.0, 0.0), float4(-0.22252094745635986, 0.9749279022216797, 0.0, 0.0), float4(-0.6234899759292603, 0.7818313837051392, 0.0, 0.0), float4(-0.9009688496589661, 0.43388381600379944, 0.0, 0.0), float4(-1.0, 0.0, 0.0, 0.0), float4(-0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(-0.6234896183013916, -0.7818316221237183, 0.0, 0.0), float4(-0.22252054512500763, -0.9749280214309692, 0.0, 0.0), float4(0.22252149879932404, -0.9749277830123901, 0.0, 0.0), float4(0.6234896779060364, -0.7818316221237183, 0.0, 0.0), float4(0.9009688496589661, -0.43388375639915466, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(3.0828566215145976e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.14279966056346893);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 5
        {
            Name "Bokeh Filter (large)"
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
float4 _MainTex_TexelSize;
static const float4 icb[43] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.3636363744735718, 0.0, 0.0, 0.0), float4(0.2267235666513443, 0.28430238366127014, 0.0, 0.0), float4(-0.08091671019792557, 0.354519248008728, 0.0, 0.0), float4(-0.327625036239624, 0.15777593851089478, 0.0, 0.0), float4(-0.327625036239624, -0.1577759087085724, 0.0, 0.0), float4(-0.08091656118631363, -0.3545192778110504, 0.0, 0.0), float4(0.22672352194786072, -0.28430241346359253, 0.0, 0.0), float4(0.6818181872367859, 0.0, 0.0, 0.0), float4(0.6142969727516174, 0.2958298325538635, 0.0, 0.0), float4(0.4251066744327545, 0.5330669283866882, 0.0, 0.0), float4(0.1517188549041748, 0.6647235751152039, 0.0, 0.0), float4(-0.15171882510185242, 0.6647235751152039, 0.0, 0.0), float4(-0.42510679364204407, 0.5330668687820435, 0.0, 0.0), float4(-0.6142969727516174, 0.2958298623561859, 0.0, 0.0), float4(-0.6818181872367859, 0.0, 0.0, 0.0), float4(-0.6142969727516174, -0.2958298325538635, 0.0, 0.0), float4(-0.42510655522346497, -0.5330670475959778, 0.0, 0.0), float4(-0.15171855688095093, -0.6647236347198486, 0.0, 0.0), float4(0.15171919763088226, -0.6647235155105591, 0.0, 0.0), float4(0.42510661482810974, -0.5330670475959778, 0.0, 0.0), float4(0.6142969727516174, -0.2958298325538635, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.955572783946991, 0.2947551906108856, 0.0, 0.0), float4(0.826238751411438, 0.5633201003074646, 0.0, 0.0), float4(0.6234897971153259, 0.7818315029144287, 0.0, 0.0), float4(0.3653409779071808, 0.9308737516403198, 0.0, 0.0), float4(0.07473000138998032, 0.9972038269042969, 0.0, 0.0), float4(-0.22252094745635986, 0.9749279022216797, 0.0, 0.0), float4(-0.5000000596046448, 0.8660253882408142, 0.0, 0.0), float4(-0.7330519556999207, 0.6801726818084717, 0.0, 0.0), float4(-0.9009688496589661, 0.43388381600379944, 0.0, 0.0), float4(-0.9888308644294739, 0.14904208481311798, 0.0, 0.0), float4(-0.9888308048248291, -0.14904248714447021, 0.0, 0.0), float4(-0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(-0.7330518364906311, -0.6801728010177612, 0.0, 0.0), float4(-0.49999991059303284, -0.866025447845459, 0.0, 0.0), float4(-0.22252100706100464, -0.9749279022216797, 0.0, 0.0), float4(0.0747302919626236, -0.9972037672996521, 0.0, 0.0), float4(0.3653414845466614, -0.9308735728263855, 0.0, 0.0), float4(0.6234896779060364, -0.7818316221237183, 0.0, 0.0), float4(0.8262388110160828, -0.563319981098175, 0.0, 0.0), float4(0.9555729031562805, -0.29475483298301697, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(6.025583396596713e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.0730602964758873);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 6
        {
            Name "Bokeh Filter (very large)"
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
float4 _MainTex_TexelSize;
static const float4 icb[71] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.27586209774017334, 0.0, 0.0, 0.0), float4(0.17199720442295074, 0.2156776785850525, 0.0, 0.0), float4(-0.06138509511947632, 0.2689456641674042, 0.0, 0.0), float4(-0.2485431581735611, 0.11969210207462311, 0.0, 0.0), float4(-0.2485431581735611, -0.11969207972288132, 0.0, 0.0), float4(-0.061384983360767365, -0.26894569396972656, 0.0, 0.0), float4(0.17199717462062836, -0.21567770838737488, 0.0, 0.0), float4(0.517241358757019, 0.0, 0.0, 0.0), float4(0.46601834893226624, 0.2244226187467575, 0.0, 0.0), float4(0.3224947154521942, 0.40439558029174805, 0.0, 0.0), float4(0.1150970533490181, 0.5042730569839478, 0.0, 0.0), float4(-0.1150970384478569, 0.5042730569839478, 0.0, 0.0), float4(-0.3224948048591614, 0.40439552068710327, 0.0, 0.0), float4(-0.46601834893226624, 0.2244226485490799, 0.0, 0.0), float4(-0.517241358757019, 0.0, 0.0, 0.0), float4(-0.46601834893226624, -0.2244226187467575, 0.0, 0.0), float4(-0.32249462604522705, -0.4043956398963928, 0.0, 0.0), float4(-0.11509682983160019, -0.5042731165885925, 0.0, 0.0), float4(0.11509732156991959, -0.504272997379303, 0.0, 0.0), float4(0.32249465584754944, -0.4043956398963928, 0.0, 0.0), float4(0.46601834893226624, -0.2244226187467575, 0.0, 0.0), float4(0.7586206793785095, 0.0, 0.0, 0.0), float4(0.7249172925949097, 0.2236073762178421, 0.0, 0.0), float4(0.6268017888069153, 0.42734628915786743, 0.0, 0.0), float4(0.4729922413825989, 0.5931135416030884, 0.0, 0.0), float4(0.27715522050857544, 0.7061800956726074, 0.0, 0.0), float4(0.056691724807024, 0.7564994692802429, 0.0, 0.0), float4(-0.16880899667739868, 0.7396004796028137, 0.0, 0.0), float4(-0.37931039929389954, 0.6569847464561462, 0.0, 0.0), float4(-0.5561083555221558, 0.515993058681488, 0.0, 0.0), float4(-0.6834936141967773, 0.32915323972702026, 0.0, 0.0), float4(-0.7501475214958191, 0.1130664050579071, 0.0, 0.0), float4(-0.7501475214958191, -0.11306671053171158, 0.0, 0.0), float4(-0.6834936141967773, -0.3291531801223755, 0.0, 0.0), float4(-0.556108295917511, -0.5159931778907776, 0.0, 0.0), float4(-0.37931028008461, -0.656984806060791, 0.0, 0.0), float4(-0.16880904138088226, -0.7396004796028137, 0.0, 0.0), float4(0.05669194459915161, -0.7564994096755981, 0.0, 0.0), float4(0.2771556079387665, -0.7061799168586731, 0.0, 0.0), float4(0.4729921519756317, -0.5931136608123779, 0.0, 0.0), float4(0.6268018484115601, -0.42734619975090027, 0.0, 0.0), float4(0.7249173521995544, -0.2236071079969406, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.9749279022216797, 0.22252093255519867, 0.0, 0.0), float4(0.9009688496589661, 0.43388375639915466, 0.0, 0.0), float4(0.7818315029144287, 0.6234897971153259, 0.0, 0.0), float4(0.6234897971153259, 0.7818315029144287, 0.0, 0.0), float4(0.4338836371898651, 0.9009689092636108, 0.0, 0.0), float4(0.22252097725868225, 0.9749279022216797, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(-0.22252094745635986, 0.9749279022216797, 0.0, 0.0), float4(-0.4338838458061218, 0.9009688496589661, 0.0, 0.0), float4(-0.6234899759292603, 0.7818313837051392, 0.0, 0.0), float4(-0.781831681728363, 0.6234895586967468, 0.0, 0.0), float4(-0.9009688496589661, 0.43388381600379944, 0.0, 0.0), float4(-0.9749279022216797, 0.22252093255519867, 0.0, 0.0), float4(-1.0, 0.0, 0.0, 0.0), float4(-0.9749279022216797, -0.2225208729505539, 0.0, 0.0), float4(-0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(-0.7818313837051392, -0.6234899163246155, 0.0, 0.0), float4(-0.6234896183013916, -0.7818316221237183, 0.0, 0.0), float4(-0.4338834583759308, -0.9009690284729004, 0.0, 0.0), float4(-0.22252054512500763, -0.9749280214309692, 0.0, 0.0), float4(0.0, -1.0, 0.0, 0.0), float4(0.22252149879932404, -0.9749277830123901, 0.0, 0.0), float4(0.4338834881782532, -0.9009689688682556, 0.0, 0.0), float4(0.6234896779060364, -0.7818316221237183, 0.0, 0.0), float4(0.7818314433097839, -0.6234898567199707, 0.0, 0.0), float4(0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(0.9749279022216797, -0.2225208580493927, 0.0, 0.0) };
float _MaxCoC;
float _RcpAspect;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _MaxCoC, 0.0);
    cb0[5] = float4(_RcpAspect, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[2].y + cb0[2].y);
    r1.w = 1.0;
    r2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(9.949219096706201e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r4.yz = float2((cb0[4].z * icb[(int)(r0.y)].x), (cb0[4].z * icb[(int)(r0.y)].y));
        r0.z = ((r4.y * r4.y) + (r4.z * r4.z));
        r0.z = sqrt(r0.z);
        r4.x = (r4.y * cb0[5].x);
        r4.xy = float2((r4.x + i.f_TEXCOORD1.x), (r4.z + i.f_TEXCOORD1.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r4.x, r4.y));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = min(r0.w, r4.w);
        r5.x = max(r5.x, 0.0);
        r5.x = (-(r0.z) + r5.x);
        r5.x = (cb0[2].y * 2.0 + r5.x);
        r5.x = saturate((r5.x / r0.x));
        r0.z = (-(r0.z) + -(r4.w));
        r0.z = (cb0[2].y * 2.0 + r0.z);
        r0.z = saturate((r0.z / r0.x));
        r4.w = asfloat((((-(r4.w)) >= (cb0[2].y)) ? 0xFFFFFFFFu : 0u));
        r4.w = asfloat((asuint(r4.w) & asuint(1.0)));
        r0.z = (r0.z * r4.w);
        r1.xyz = float3(r4.x, r4.y, r4.z);
        r2.xyzw = float4((r1.x * r5.x + r2.x), (r1.y * r5.x + r2.y), (r1.z * r5.x + r2.z), (r1.w * r5.x + r2.w));
        r3.xyzw = float4((r1.x * r0.z + r3.x), (r1.y * r0.z + r3.y), (r1.z * r0.z + r3.z), (r1.w * r0.z + r3.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.x = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(1.0)));
    r0.x = (r0.x + r2.w);
    r0.xyz = float3((r2.x / r0.x), (r2.y / r0.x), (r2.z / r0.x));
    r0.w = asfloat((((r3.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r0.w = (r0.w + r3.w);
    r1.xyz = float3((r3.x / r0.w), (r3.y / r0.w), (r3.z / r0.w));
    r0.w = (r3.w * 0.04424778372049332);
    r0.w = min(r0.w, 1.0);
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        Pass // 7
        {
            Name "Postfilter"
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
float4 _MainTex_TexelSize;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xyzw = float4((-(cb0[2].x) * 0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y), (-(cb0[2].x) * -0.5 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyzw = float4((r0.x + r1.x), (r0.y + r1.y), (r0.z + r1.z), (r0.w + r1.w));
    r1.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyzw = float4((r0.x + r2.x), (r0.y + r2.y), (r0.z + r2.z), (r0.w + r2.w));
    r0.xyzw = float4((r1.x + r0.x), (r1.y + r0.y), (r1.z + r0.z), (r1.w + r0.w));
    o0.xyzw = float4((r0.x * 0.25), (r0.y * 0.25), (r0.z * 0.25), (r0.w * 0.25));
    return o0;
}

            ENDCG
        }
    }

    FallBack Off
}
