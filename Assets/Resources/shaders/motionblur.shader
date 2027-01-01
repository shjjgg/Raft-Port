Shader "Hidden/Post FX/Motion Blur"
{
    CGINCLUDE

        #pragma target 3.0

    ENDCG

    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        // (0) Velocity texture setup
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
float4 _CameraMotionVectorsTexture_TexelSize;
float _VelocityScale;
float _RcpMaxBlurRadius;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_CameraMotionVectorsTexture_TexelSize.x, _CameraMotionVectorsTexture_TexelSize.y, _CameraMotionVectorsTexture_TexelSize.z, _CameraMotionVectorsTexture_TexelSize.w);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_VelocityScale, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, _RcpMaxBlurRadius, 0.0, 0.0);
    float4 cb1[9];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    cb1[8] = float4(unity_OrthoParams.x, unity_OrthoParams.y, unity_OrthoParams.z, unity_OrthoParams.w);
    r0.x = (cb0[6].x * 0.5);
    r0.xy = float2((r0.x * cb0[4].z), (r0.x * cb0[4].w));
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xy = float2((r0.x * r1.x), (r0.y * r1.y));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.z = sqrt(r0.z);
    r0.z = (r0.z * cb0[7].y);
    r0.z = max(r0.z, 1.0);
    r0.xy = float2((r0.x / r0.z), (r0.y / r0.z));
    r0.xy = float2((r0.x * cb0[7].y + 1.0), (r0.y * cb0[7].y + 1.0));
    o0.xy = float2((r0.x * 0.5), (r0.y * 0.5));
    r0.x = (-(cb1[8].w) + 1.0);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (r1.x * cb1[7].x);
    r0.x = (r0.x * r0.y + cb1[7].y);
    r0.y = (-(cb1[8].w) * r0.y + 1.0);
    o0.z = (r0.y / r0.x);
    o0.w = 0.0;
    return o0;
}

            ENDCG
        }

        // (1) TileMax filter (2 pixel width with normalization)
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
float _MaxBlurRadius;
Texture2D _MainTex;
SamplerState sampler__MainTex;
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(_MaxBlurRadius, 0.0, 0.0, 0.0);
    r0.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * -0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * -0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xy = float2((r0.x * 2.0 + -1.0), (r0.y * 2.0 + -1.0));
    r0.zw = float2((r1.x * 2.0 + -1.0), (r1.y * 2.0 + -1.0));
    r0.xyzw = float4((r0.x * cb0[7].x), (r0.y * cb0[7].x), (r0.z * cb0[7].x), (r0.w * cb0[7].x));
    r1.x = ((r0.z * r0.z) + (r0.w * r0.w));
    r1.y = ((r0.x * r0.x) + (r0.y * r0.y));
    r1.x = asfloat((((r1.x) < (r1.y)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r1.x) != 0u) ? r0.x : r0.z), ((asuint(r1.x) != 0u) ? r0.y : r0.w));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r1.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xy = float2((r1.x * 2.0 + -1.0), (r1.y * 2.0 + -1.0));
    r1.zw = float2((r2.x * 2.0 + -1.0), (r2.y * 2.0 + -1.0));
    r1.xyzw = float4((r1.x * cb0[7].x), (r1.y * cb0[7].x), (r1.z * cb0[7].x), (r1.w * cb0[7].x));
    r0.w = ((r1.z * r1.z) + (r1.w * r1.w));
    r0.z = asfloat((((r0.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? r1.z : r0.x), ((asuint(r0.z) != 0u) ? r1.w : r0.y));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y));
    r0.z = asfloat((((r0.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    o0.xy = float2(((asuint(r0.z) != 0u) ? r1.x : r0.x), ((asuint(r0.z) != 0u) ? r1.y : r0.y));
    o0.zw = float2(0.0, 0.0);
    return o0;
}

            ENDCG
        }

        //  (2) TileMax filter (2 pixel width)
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
Texture2D _MainTex;
SamplerState sampler__MainTex;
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
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * -0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * -0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = ((r1.x * r1.x) + (r1.y * r1.y));
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.z = asfloat((((r0.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? r0.x : r1.x), ((asuint(r0.z) != 0u) ? r0.y : r1.y));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r1.xyzw = float4((cb0[2].x * -0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y), (cb0[2].x * 0.5 + i.f_TEXCOORD1.x), (cb0[2].y * 0.5 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r0.z = asfloat((((r0.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? r2.x : r0.x), ((asuint(r0.z) != 0u) ? r2.y : r0.y));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y));
    r0.z = asfloat((((r0.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    o0.xy = float2(((asuint(r0.z) != 0u) ? r1.x : r0.x), ((asuint(r0.z) != 0u) ? r1.y : r0.y));
    o0.zw = float2(0.0, 0.0);
    return o0;
}

            ENDCG
        }

        // (3) TileMax filter (variable width)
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
int _TileMaxLoop;
float2 _TileMaxOffs;
Texture2D _MainTex;
SamplerState sampler__MainTex;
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
    float4 cb0[7];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, (float)(_TileMaxLoop), _TileMaxOffs.x, _TileMaxOffs.y);
    r0.xy = float2((cb0[2].x * cb0[6].z + i.f_TEXCOORD1.x), (cb0[2].y * cb0[6].w + i.f_TEXCOORD1.y));
    r1.yz = float2(0.0, 0.0);
    r1.xw = float2(cb0[2].x, cb0[2].y);
    r0.zw = float2(0.0, 0.0);
    r2.x = 0.0;
    while (true) {
        r2.y = asfloat((((asint(r2.x)) >= (asint(cb0[6].y))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r2.y) != 0u) break;
        r2.y = (float)(asint(r2.x));
        r2.yz = float2((r1.x * r2.y + r0.x), (r1.y * r2.y + r0.y));
        r3.xy = float2(r0.z, r0.w);
        r2.w = 0.0;
        while (true) {
            r3.z = asfloat((((asint(r2.w)) >= (asint(cb0[6].y))) ? 0xFFFFFFFFu : 0u));
            if (asuint(r3.z) != 0u) break;
            r3.z = (float)(asint(r2.w));
            r3.zw = float2((r1.z * r3.z + r2.y), (r1.w * r3.z + r2.z));
            _smp = _MainTex.Sample(sampler__MainTex, float2(r3.z, r3.w));
            r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            r3.z = ((r3.x * r3.x) + (r3.y * r3.y));
            r3.w = ((r4.x * r4.x) + (r4.y * r4.y));
            r3.z = asfloat((((r3.z) < (r3.w)) ? 0xFFFFFFFFu : 0u));
            r3.xy = float2(((asuint(r3.z) != 0u) ? r4.x : r3.x), ((asuint(r3.z) != 0u) ? r4.y : r3.y));
            r2.w = asfloat((asuint(r2.w) + asuint(1.401298464324817e-45)));
        }
        r0.zw = float2(r3.x, r3.y);
        r2.x = asfloat((asuint(r2.x) + asuint(1.401298464324817e-45)));
    }
    o0.xy = float2(r0.z, r0.w);
    o0.zw = float2(0.0, 0.0);
    return o0;
}

            ENDCG
        }

        // (4) NeighborMax filter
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
Texture2D _MainTex;
SamplerState sampler__MainTex;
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
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xyzw = float4((cb0[2].y * 0.0 + i.f_TEXCOORD1.x), (cb0[2].y * 1.0 + i.f_TEXCOORD1.y), (cb0[2].x * 1.0 + i.f_TEXCOORD1.x), (cb0[2].y * 1.0 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = ((r1.x * r1.x) + (r1.y * r1.y));
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.z = asfloat((((r0.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? r0.x : r1.x), ((asuint(r0.z) != 0u) ? r0.y : r1.y));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r1.xyzw = float4((cb0[2].x * 1.0 + i.f_TEXCOORD1.x), (cb0[2].y * 0.0 + i.f_TEXCOORD1.y), (cb0[2].x * -1.0 + i.f_TEXCOORD1.x), (cb0[2].y * 1.0 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r0.z = asfloat((((r0.w) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? r0.x : r2.x), ((asuint(r0.z) != 0u) ? r0.y : r2.y));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.zw = float2((r2.x * 1.0099999904632568), (r2.y * 1.0099999904632568));
    r2.x = ((r1.z * r1.z) + (r1.w * r1.w));
    r0.w = asfloat((((r2.x) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r1.xy = float2(((asuint(r0.w) != 0u) ? r1.x : r1.z), ((asuint(r0.w) != 0u) ? r1.y : r1.w));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y));
    r2.xyzw = float4((-(cb0[2].x) * -1.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 1.0 + i.f_TEXCOORD1.y), (-(cb0[2].x) * 1.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 0.0 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.z, r2.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.x, r2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = ((r3.x * r3.x) + (r3.y * r3.y));
    r0.w = asfloat((((r1.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r1.xy = float2(((asuint(r0.w) != 0u) ? r1.x : r3.x), ((asuint(r0.w) != 0u) ? r1.y : r3.y));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y));
    r0.z = asfloat((((r0.w) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? r0.x : r1.x), ((asuint(r0.z) != 0u) ? r0.y : r1.y));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r1.xyzw = float4((-(cb0[2].x) * 1.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 1.0 + i.f_TEXCOORD1.y), (-(cb0[2].y) * 0.0 + i.f_TEXCOORD1.x), (-(cb0[2].y) * 1.0 + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = ((r3.x * r3.x) + (r3.y * r3.y));
    r0.w = asfloat((((r1.z) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r1.zw = float2(((asuint(r0.w) != 0u) ? r2.x : r3.x), ((asuint(r0.w) != 0u) ? r2.y : r3.y));
    r0.w = ((r1.z * r1.z) + (r1.w * r1.w));
    r2.x = ((r1.x * r1.x) + (r1.y * r1.y));
    r0.w = asfloat((((r2.x) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r1.xy = float2(((asuint(r0.w) != 0u) ? r1.z : r1.x), ((asuint(r0.w) != 0u) ? r1.w : r1.y));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y));
    r0.z = asfloat((((r0.w) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? r0.x : r1.x), ((asuint(r0.z) != 0u) ? r0.y : r1.y));
    o0.xy = float2((r0.x * 0.9900990128517151), (r0.y * 0.9900990128517151));
    o0.zw = float2(0.0, 0.0);
    return o0;
}

            ENDCG
        }

        // (5) Reconstruction filter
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
float4 _MainTex_TexelSize;
float2 _VelocityTex_TexelSize;
float2 _NeighborMaxTex_TexelSize;
float _MaxBlurRadius;
float _LoopCount;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _NeighborMaxTex;
SamplerState sampler__NeighborMaxTex;
Texture2D _VelocityTex;
SamplerState sampler__VelocityTex;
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
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    float4 r9 = 0.0;
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_VelocityTex_TexelSize.x, _VelocityTex_TexelSize.y, _NeighborMaxTex_TexelSize.x, _NeighborMaxTex_TexelSize.y);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(_MaxBlurRadius, 0.0, _LoopCount, 0.0);
    float4 cb1[7];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xy = float2((i.f_TEXCOORD1.z + 2.0), (i.f_TEXCOORD1.w + 0.0));
    r1.xy = float2((r1.x * cb1[6].x), (r1.y * cb1[6].y));
    r1.xy = float2(floor(r1.x), floor(r1.y));
    r1.x = ((0.0671105608344078 * r1.x) + (0.005837149918079376 * r1.y));
    r1.x = frac(r1.x);
    r1.x = (r1.x * 52.98291778564453);
    r1.x = frac(r1.x);
    r1.x = (r1.x * 6.2831854820251465);
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        r1.x = _s0;
        r2.x = _c0;
    }
    r2.y = r1.x;
    r1.xy = float2((r2.x * cb0[5].z), (r2.y * cb0[5].w));
    r1.xy = float2((r1.x * 0.25 + i.f_TEXCOORD1.z), (r1.y * 0.25 + i.f_TEXCOORD1.w));
    _smp = _NeighborMaxTex.Sample(sampler__NeighborMaxTex, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = ((r1.x * r1.x) + (r1.y * r1.y));
    r1.z = sqrt(r1.z);
    r1.w = asfloat((((r1.z) < (2.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        o0.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
        return o0;
    }
    _smp = _VelocityTex.SampleLevel(sampler__VelocityTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xy = float2((r2.x * 2.0 + -1.0), (r2.y * 2.0 + -1.0));
    r2.xy = float2((r2.x * cb0[7].x), (r2.y * cb0[7].x));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r1.w = sqrt(r1.w);
    r3.xy = float2(max(r1.w, 0.5), max(r1.w, 1.0));
    r1.w = (1.0 / r2.z);
    r2.w = (r3.x + r3.x);
    r2.w = asfloat((((r1.z) < (r2.w)) ? 0xFFFFFFFFu : 0u));
    r3.x = (r1.z / r3.x);
    r2.xy = float2((r2.x * r3.x), (r2.y * r3.x));
    r2.xy = float2(((asuint(r2.w) != 0u) ? r2.x : r1.x), ((asuint(r2.w) != 0u) ? r2.y : r1.y));
    r2.w = (r1.z * 0.5);
    r2.w = min(r2.w, cb0[7].z);
    r2.w = floor(r2.w);
    r3.x = (1.0 / r2.w);
    r3.zw = float2((i.f_TEXCOORD1.x * cb1[6].x), (i.f_TEXCOORD1.y * cb1[6].y));
    r3.zw = float2(floor(r3.z), floor(r3.w));
    r3.z = ((0.0671105608344078 * r3.z) + (0.005837149918079376 * r3.w));
    r3.z = frac(r3.z);
    r3.zw = float2((r3.z * 52.98291778564453), (r3.x * 0.25));
    r3.z = frac(r3.z);
    r3.z = (r3.z + -0.5);
    r4.x = (-(r3.x) * 0.5 + 1.0);
    r5.w = 1.0;
    r6.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r4.y = r4.x;
    r4.z = 0.0;
    r4.w = r3.y;
    while (true) {
        r7.x = asfloat((((r3.w) >= (r4.y)) ? 0xFFFFFFFFu : 0u));
        if (asuint(r7.x) != 0u) break;
        r7.xy = float2((r4.z * 0.25), (r4.z * 0.5));
        r7.xy = float2(frac(r7.x), frac(r7.y));
        r7.xy = float2(asfloat((((0.49900001287460327) < (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.49900001287460327) < (r7.y)) ? 0xFFFFFFFFu : 0u)));
        r7.xz = float2(((asuint(r7.x) != 0u) ? r2.x : r1.x), ((asuint(r7.x) != 0u) ? r2.y : r1.y));
        r7.w = ((asuint(r7.y) != 0u) ? -(r4.y) : r4.y);
        r7.w = (r3.z * r3.x + r7.w);
        r7.xz = float2((r7.w * r7.x), (r7.w * r7.z));
        r8.xy = float2((r7.x * cb0[2].x + i.f_TEXCOORD1.x), (r7.z * cb0[2].y + i.f_TEXCOORD1.y));
        r7.xz = float2((r7.x * cb0[5].x + i.f_TEXCOORD1.z), (r7.z * cb0[5].y + i.f_TEXCOORD1.w));
        _smp = _MainTex.SampleLevel(sampler__MainTex, float2(r8.x, r8.y), 0.0);
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _VelocityTex.SampleLevel(sampler__VelocityTex, float2(r7.x, r7.z), 0.0);
        r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r7.xz = float2((r9.x * 2.0 + -1.0), (r9.y * 2.0 + -1.0));
        r7.xz = float2((r7.x * cb0[7].x), (r7.z * cb0[7].x));
        r8.w = (r2.z + -(r9.z));
        r8.w = (r1.w * r8.w);
        r8.w = saturate((r8.w * 20.0));
        r7.x = ((r7.x * r7.x) + (r7.z * r7.z));
        r7.x = sqrt(r7.x);
        r7.x = (-(r4.w) + r7.x);
        r7.x = (r8.w * r7.x + r4.w);
        r7.z = saturate((-(r1.z) * abs(r7.w) + r7.x));
        r7.z = (r7.z / r7.x);
        r7.w = (-(r4.y) + 1.2000000476837158);
        r7.z = (r7.w * r7.z);
        r5.xyz = float3(r8.x, r8.y, r8.z);
        r6.xyzw = float4((r5.x * r7.z + r6.x), (r5.y * r7.z + r6.y), (r5.z * r7.z + r6.z), (r5.w * r7.z + r6.w));
        r4.w = max(r4.w, r7.x);
        r5.x = (-(r3.x) + r4.y);
        r4.y = ((asuint(r7.y) != 0u) ? r5.x : r4.y);
        r4.z = (r4.z + 1.0);
    }
    r1.x = ((r4.w * r2.w) + (r4.w * r2.w));
    r1.x = (1.2000000476837158 / r1.x);
    r2.xyz = float3(r0.x, r0.y, r0.z);
    r2.w = 1.0;
    r1.xyzw = float4((r2.x * r1.x + r6.x), (r2.y * r1.x + r6.y), (r2.z * r1.x + r6.z), (r2.w * r1.x + r6.w));
    o0.xyz = float3((r1.x / r1.w), (r1.y / r1.w), (r1.z / r1.w));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        // (6) Frame compression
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
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
};
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyzw = float4(v.a0.x, v.a0.y, v.a0.z, v.a0.w);
    o.f_TEXCOORD1.xy = float2((v.a1.x * 1.0 + 0.0), (v.a1.y * -1.0 + 1.0));
    o.f_TEXCOORD1.zw = float2(0.0, 0.0);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 cb0[7];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    r0.xyz = float3(log2(r0.x), log2(r0.y), log2(r0.z));
    r0.xyz = float3((r0.x * 0.4166666567325592), (r0.y * 0.4166666567325592), (r0.z * 0.4166666567325592));
    r0.xyz = float3(exp2(r0.x), exp2(r0.y), exp2(r0.z));
    r0.xyz = float3((r0.x * 1.0549999475479126 + -0.054999999701976776), (r0.y * 1.0549999475479126 + -0.054999999701976776), (r0.z * 1.0549999475479126 + -0.054999999701976776));
    r0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    o.s0.xyzw = float4(((0.29899999499320984 * r0.x) + (0.5870000123977661 * r0.y) + (0.11400000005960464 * r0.z)), ((0.29899999499320984 * r0.x) + (0.5870000123977661 * r0.y) + (0.11400000005960464 * r0.z)), ((0.29899999499320984 * r0.x) + (0.5870000123977661 * r0.y) + (0.11400000005960464 * r0.z)), ((0.29899999499320984 * r0.x) + (0.5870000123977661 * r0.y) + (0.11400000005960464 * r0.z)));
    r0.x = (i.f_TEXCOORD1.x * cb0[6].x);
    r0.x = (r0.x * 0.5);
    r0.y = floor(r0.x);
    r0.x = frac(r0.x);
    r0.x = asfloat((((0.5) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    r0.xzw = float3(((asuint(r0.x) != 0u) ? 0.5 : -0.16873599588871002), ((asuint(r0.x) != 0u) ? -0.41868799924850464 : -0.3312639892101288), ((asuint(r0.x) != 0u) ? -0.08131200075149536 : 0.5));
    r0.y = (r0.y * 2.0 + 1.0);
    r1.x = (cb0[6].z + -1.0);
    r1.x = (r0.y * r1.x);
    r1.y = i.f_TEXCOORD1.y;
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3(max(r1.x, 0.0), max(r1.y, 0.0), max(r1.z, 0.0));
    r1.xyz = float3(log2(r1.x), log2(r1.y), log2(r1.z));
    r1.xyz = float3((r1.x * 0.4166666567325592), (r1.y * 0.4166666567325592), (r1.z * 0.4166666567325592));
    r1.xyz = float3(exp2(r1.x), exp2(r1.y), exp2(r1.z));
    r1.xyz = float3((r1.x * 1.0549999475479126 + -0.054999999701976776), (r1.y * 1.0549999475479126 + -0.054999999701976776), (r1.z * 1.0549999475479126 + -0.054999999701976776));
    r1.xyz = float3(max(r1.x, 0.0), max(r1.y, 0.0), max(r1.z, 0.0));
    r0.x = ((r0.x * r1.x) + (r0.z * r1.y) + (r0.w * r1.z));
    o.s1.xyzw = float4((r0.x + 0.5), (r0.x + 0.5), (r0.x + 0.5), (r0.x + 0.5));
    return o;
}

            ENDCG
        }

        // (7) Frame blending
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
float4 _MainTex_TexelSize;
float _History1Weight;
float _History2Weight;
float _History3Weight;
float _History4Weight;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _History1LumaTex;
SamplerState sampler__History1LumaTex;
Texture2D _History1ChromaTex;
SamplerState sampler__History1ChromaTex;
Texture2D _History2LumaTex;
SamplerState sampler__History2LumaTex;
Texture2D _History2ChromaTex;
SamplerState sampler__History2ChromaTex;
Texture2D _History3ChromaTex;
SamplerState sampler__History3ChromaTex;
Texture2D _History4ChromaTex;
SamplerState sampler__History4ChromaTex;
Texture2D _History3LumaTex;
SamplerState sampler__History3LumaTex;
Texture2D _History4LumaTex;
SamplerState sampler__History4LumaTex;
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
    float4 cb0[9];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, _History1Weight);
    cb0[8] = float4(_History2Weight, _History3Weight, _History4Weight, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    o0.w = r0.w;
    r0.xyz = float3(log2(r0.x), log2(r0.y), log2(r0.z));
    r0.xyz = float3((r0.x * 0.4166666567325592), (r0.y * 0.4166666567325592), (r0.z * 0.4166666567325592));
    r0.xyz = float3(exp2(r0.x), exp2(r0.y), exp2(r0.z));
    r0.xyz = float3((r0.x * 1.0549999475479126 + -0.054999999701976776), (r0.y * 1.0549999475479126 + -0.054999999701976776), (r0.z * 1.0549999475479126 + -0.054999999701976776));
    r0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    _smp = _History1LumaTex.Sample(sampler__History1LumaTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (i.f_TEXCOORD1.z * cb0[2].z);
    r0.w = (r0.w * 0.5);
    r0.w = floor(r0.w);
    r0.w = (r0.w * 2.0 + 0.5);
    r2.z = (r0.w * cb0[2].x + cb0[2].x);
    r2.x = (r0.w * cb0[2].x);
    r2.yw = float2(i.f_TEXCOORD1.w, i.f_TEXCOORD1.w);
    _smp = _History1ChromaTex.Sample(sampler__History1ChromaTex, float2(r2.z, r2.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r3.x + -0.5);
    r3.xy = float2((r0.w * 1.4019999504089355), (r0.w * 0.714139997959137));
    _smp = _History1ChromaTex.Sample(sampler__History1ChromaTex, float2(r2.x, r2.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r4.x + -0.5);
    r3.z = (r0.w * -0.3441399931907654 + -(r3.y));
    r3.w = (r0.w * 1.7719999551773071);
    r1.xyz = float3((r1.x + r3.x), (r1.x + r3.z), (r1.x + r3.w));
    r0.xyz = float3((r1.x * cb0[7].w + r0.x), (r1.y * cb0[7].w + r0.y), (r1.z * cb0[7].w + r0.z));
    _smp = _History2LumaTex.Sample(sampler__History2LumaTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _History2ChromaTex.Sample(sampler__History2ChromaTex, float2(r2.z, r2.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r3.x + -0.5);
    r3.xy = float2((r0.w * 1.4019999504089355), (r0.w * 0.714139997959137));
    _smp = _History2ChromaTex.Sample(sampler__History2ChromaTex, float2(r2.x, r2.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r4.x + -0.5);
    r3.z = (r0.w * -0.3441399931907654 + -(r3.y));
    r3.w = (r0.w * 1.7719999551773071);
    r1.xyz = float3((r1.x + r3.x), (r1.x + r3.z), (r1.x + r3.w));
    r0.xyz = float3((r1.x * cb0[8].x + r0.x), (r1.y * cb0[8].x + r0.y), (r1.z * cb0[8].x + r0.z));
    _smp = _History3ChromaTex.Sample(sampler__History3ChromaTex, float2(r2.z, r2.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _History4ChromaTex.Sample(sampler__History4ChromaTex, float2(r2.z, r2.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r3.x + -0.5);
    r3.xy = float2((r0.w * 1.4019999504089355), (r0.w * 0.714139997959137));
    r0.w = (r1.x + -0.5);
    r1.xy = float2((r0.w * 1.4019999504089355), (r0.w * 0.714139997959137));
    _smp = _History3ChromaTex.Sample(sampler__History3ChromaTex, float2(r2.x, r2.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _History4ChromaTex.Sample(sampler__History4ChromaTex, float2(r2.x, r2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r2.x + -0.5);
    r2.x = (r4.x + -0.5);
    r1.z = (r2.x * -0.3441399931907654 + -(r1.y));
    r1.w = (r2.x * 1.7719999551773071);
    _smp = _History3LumaTex.Sample(sampler__History3LumaTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r2.x), (r1.z + r2.x), (r1.w + r2.x));
    r0.xyz = float3((r1.x * cb0[8].y + r0.x), (r1.y * cb0[8].y + r0.y), (r1.z * cb0[8].y + r0.z));
    r3.z = (r0.w * -0.3441399931907654 + -(r3.y));
    r3.w = (r0.w * 1.7719999551773071);
    _smp = _History4LumaTex.Sample(sampler__History4LumaTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r3.x + r1.x), (r3.z + r1.x), (r3.w + r1.x));
    r0.xyz = float3((r1.x * cb0[8].z + r0.x), (r1.y * cb0[8].z + r0.y), (r1.z * cb0[8].z + r0.z));
    r0.w = (cb0[7].w + cb0[8].x);
    r0.w = (r0.w + cb0[8].y);
    r0.w = (r0.w + cb0[8].z);
    r0.w = (r0.w + 1.0);
    r0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
    r1.xyz = float3((r0.x * 0.30530601739883423 + 0.682171106338501), (r0.y * 0.30530601739883423 + 0.682171106338501), (r0.z * 0.30530601739883423 + 0.682171106338501));
    r1.xyz = float3((r0.x * r1.x + 0.012522878125309944), (r0.y * r1.y + 0.012522878125309944), (r0.z * r1.z + 0.012522878125309944));
    o0.xyz = float3((r0.x * r1.x), (r0.y * r1.y), (r0.z * r1.z));
    return o0;
}

            ENDCG
        }

        // (8) Frame blending (without chroma subsampling)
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
float4 _MainTex_TexelSize;
float _History1Weight;
float _History2Weight;
float _History3Weight;
float _History4Weight;
Texture2D _History1LumaTex;
SamplerState sampler__History1LumaTex;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _History2LumaTex;
SamplerState sampler__History2LumaTex;
Texture2D _History3LumaTex;
SamplerState sampler__History3LumaTex;
Texture2D _History4LumaTex;
SamplerState sampler__History4LumaTex;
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
    float4 cb0[9];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, _History1Weight);
    cb0[8] = float4(_History2Weight, _History3Weight, _History4Weight, 0.0);
    _smp = _History1LumaTex.Sample(sampler__History1LumaTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x * cb0[7].w + r1.x), (r0.y * cb0[7].w + r1.y), (r0.z * cb0[7].w + r1.z));
    o0.w = r1.w;
    _smp = _History2LumaTex.Sample(sampler__History2LumaTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r1.x * cb0[8].x + r0.x), (r1.y * cb0[8].x + r0.y), (r1.z * cb0[8].x + r0.z));
    _smp = _History3LumaTex.Sample(sampler__History3LumaTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r1.x * cb0[8].y + r0.x), (r1.y * cb0[8].y + r0.y), (r1.z * cb0[8].y + r0.z));
    _smp = _History4LumaTex.Sample(sampler__History4LumaTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r1.x * cb0[8].z + r0.x), (r1.y * cb0[8].z + r0.y), (r1.z * cb0[8].z + r0.z));
    r0.w = (cb0[7].w + cb0[8].x);
    r0.w = (r0.w + cb0[8].y);
    r0.w = (r0.w + cb0[8].z);
    r0.w = (r0.w + 1.0);
    o0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
    return o0;
}

            ENDCG
        }
    }
}
