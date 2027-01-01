Shader "Hidden/Post FX/Ambient Occlusion"
{
    CGINCLUDE

        #pragma target 3.0

    ENDCG

    SubShader
    {
        ZTest Always Cull Off ZWrite Off

        // 0: Occlusion estimation with CameraDepthTexture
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
float4 _CameraDepthTexture_ST;
int _SampleCount;
float _Intensity;
float _Radius;
float _Downsample;
Texture2D _CameraDepthNormalsTexture;
SamplerState sampler__CameraDepthNormalsTexture;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_CameraDepthTexture_ST.x, _CameraDepthTexture_ST.y, _CameraDepthTexture_ST.z, _CameraDepthTexture_ST.w);
    cb0[5] = float4((float)(_SampleCount), 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(_Intensity, _Radius, _Downsample, 0.0);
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
    float4 cb2[9];
    cb2[0] = float4(unity_CameraWorldClipPlanes[0].x, unity_CameraWorldClipPlanes[0].y, unity_CameraWorldClipPlanes[0].z, unity_CameraWorldClipPlanes[0].w);
    cb2[1] = float4(unity_CameraWorldClipPlanes[1].x, unity_CameraWorldClipPlanes[1].y, unity_CameraWorldClipPlanes[1].z, unity_CameraWorldClipPlanes[1].w);
    cb2[2] = float4(unity_CameraWorldClipPlanes[2].x, unity_CameraWorldClipPlanes[2].y, unity_CameraWorldClipPlanes[2].z, unity_CameraWorldClipPlanes[2].w);
    cb2[3] = float4(unity_CameraWorldClipPlanes[3].x, unity_CameraWorldClipPlanes[3].y, unity_CameraWorldClipPlanes[3].z, unity_CameraWorldClipPlanes[3].w);
    cb2[4] = float4(unity_CameraWorldClipPlanes[4].x, unity_CameraWorldClipPlanes[4].y, unity_CameraWorldClipPlanes[4].z, unity_CameraWorldClipPlanes[4].w);
    cb2[5] = float4(unity_CameraWorldClipPlanes[5].x, unity_CameraWorldClipPlanes[5].y, unity_CameraWorldClipPlanes[5].z, unity_CameraWorldClipPlanes[5].w);
    cb2[6] = float4(unity_CameraProjection[0][0], unity_CameraProjection[1][0], unity_CameraProjection[2][0], unity_CameraProjection[3][0]);
    cb2[7] = float4(unity_CameraProjection[0][1], unity_CameraProjection[1][1], unity_CameraProjection[2][1], unity_CameraProjection[3][1]);
    cb2[8] = float4(unity_CameraProjection[0][2], unity_CameraProjection[1][2], unity_CameraProjection[2][2], unity_CameraProjection[3][2]);
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[4].x + cb0[4].z), (i.f_TEXCOORD1.y * cb0[4].y + cb0[4].w));
    _smp = _CameraDepthNormalsTexture.Sample(sampler__CameraDepthNormalsTexture, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x * 3.5553998947143555 + -1.7776999473571777), (r1.y * 3.5553998947143555 + -1.7776999473571777), (r1.z * 0.0 + 1.0));
    r0.z = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.z = (2.0 / r0.z);
    r1.yz = float2((r1.x * r0.z), (r1.y * r0.z));
    r1.w = (r0.z + -1.0);
    r2.xyz = float3((r1.y * 1.0), (r1.z * 1.0), (r1.w * -1.0));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.x, r0.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (-(cb1[8].w) + 1.0);
    r0.w = (r3.x * cb1[7].x);
    r1.x = (-(cb1[8].w) * r0.w + 1.0);
    r0.w = (r0.z * r0.w + cb1[7].y);
    r0.w = (r1.x / r0.w);
    r3.xy = float2(asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r1.x = asfloat((asuint(r3.y) | asuint(r3.x)));
    r1.x = asfloat((asuint(r1.x) & asuint(1.401298464324817e-45)));
    r0.xy = float2(asfloat((((1.0) < (r0.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((1.0) < (r0.y)) ? 0xFFFFFFFFu : 0u)));
    r0.x = asfloat((asuint(r0.y) | asuint(r0.x)));
    r0.x = asfloat((asuint(r0.x) & asuint(1.401298464324817e-45)));
    r0.x = asfloat((asuint(r0.x) + asuint(r1.x)));
    r0.x = (float)(asint(r0.x));
    r0.y = asfloat((((9.999999747378752e-06) >= (r0.w)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(r0.y) & asuint(1.0)));
    r0.x = (r0.y + r0.x);
    r0.x = (r0.x * 100000000.0);
    r3.z = (r0.w * cb1[5].z + r0.x);
    r0.xy = float2((i.f_TEXCOORD1.z * 2.0 + -1.0), (i.f_TEXCOORD1.w * 2.0 + -1.0));
    r0.xy = float2((r0.x + -(cb2[8].x)), (r0.y + -(cb2[8].y)));
    r4.x = cb2[6].x;
    r4.y = cb2[7].y;
    r0.xy = float2((r0.x / r4.x), (r0.y / r4.y));
    r0.w = (-(r3.z) + 1.0);
    r0.w = (cb1[8].w * r0.w + r3.z);
    r3.xy = float2((r0.w * r0.x), (r0.w * r0.y));
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[7].z), (i.f_TEXCOORD1.y * cb0[7].z));
    r0.xy = float2((r0.x * cb1[6].x), (r0.y * cb1[6].y));
    r0.xy = float2(floor(r0.x), floor(r0.y));
    r0.x = ((0.0671105608344078 * r0.x) + (0.005837149918079376 * r0.y));
    r0.x = frac(r0.x);
    r0.x = (r0.x * 52.98291778564453);
    r0.x = frac(r0.x);
    r0.y = (float)(asint(cb0[5].x));
    r5.x = 12.989800453186035;
    r0.w = 0.0;
    r1.x = 0.0;
    while (true) {
        r2.w = asfloat((((asint(r1.x)) >= (asint(cb0[5].x))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r2.w) != 0u) break;
        r2.w = (float)(asint(r1.x));
        r2.w = (r2.w * 1.000100016593933);
        r5.y = floor(r2.w);
        r2.w = (r5.y * 78.23300170898438);
        {
            float _s3, _c3; sincos(r2.w, _s3, _c3);
            r2.w = _s3;
        }
        r2.w = (r2.w * 43758.546875);
        r2.w = frac(r2.w);
        r2.w = (r0.x + r2.w);
        r2.w = frac(r2.w);
        r6.z = (r2.w * 2.0 + -1.0);
        r2.w = ((r5.x * 1.0) + (r5.y * 78.23300170898438));
        {
            float _s3, _c3; sincos(r2.w, _s3, _c3);
            r2.w = _s3;
        }
        r2.w = (r2.w * 43758.546875);
        r2.w = frac(r2.w);
        r2.w = (r0.x + r2.w);
        r2.w = (r2.w * 6.2831854820251465);
        {
            float _s0, _c0; sincos(r2.w, _s0, _c0);
            r7.x = _s0;
            r8.x = _c0;
        }
        r2.w = (-(r6.z) * r6.z + 1.0);
        r2.w = sqrt(r2.w);
        r8.y = r7.x;
        r6.xy = float2((r2.w * r8.x), (r2.w * r8.y));
        r2.w = (r5.y + 1.0);
        r2.w = (r2.w / r0.y);
        r2.w = sqrt(r2.w);
        r2.w = (r2.w * cb0[7].y);
        r5.yzw = float3((r2.w * r6.x), (r2.w * r6.y), (r2.w * r6.z));
        r2.w = ((-(r2.x) * r5.y) + (-(r2.y) * r5.z) + (-(r2.z) * r5.w));
        r2.w = asfloat((((r2.w) >= (0.0)) ? 0xFFFFFFFFu : 0u));
        r5.yzw = float3(((asuint(r2.w) != 0u) ? -(r5.y) : r5.y), ((asuint(r2.w) != 0u) ? -(r5.z) : r5.z), ((asuint(r2.w) != 0u) ? -(r5.w) : r5.w));
        r5.yzw = float3((r3.x + r5.y), (r3.y + r5.z), (r3.z + r5.w));
        r4.zw = float2((r5.z * cb2[7].x), (r5.z * cb2[7].y));
        r4.zw = float2((cb2[6].x * r5.y + r4.z), (cb2[6].y * r5.y + r4.w));
        r4.zw = float2((cb2[8].x * r5.w + r4.z), (cb2[8].y * r5.w + r4.w));
        r2.w = (-(r5.w) + 1.0);
        r2.w = (cb1[8].w * r2.w + r5.w);
        r4.zw = float2((r4.z / r2.w), (r4.w / r2.w));
        r4.zw = float2((r4.z + 1.0), (r4.w + 1.0));
        r5.yz = float2((r4.z * cb0[4].x), (r4.w * cb0[4].y));
        r5.yz = float2((r5.y * 0.5 + cb0[4].z), (r5.z * 0.5 + cb0[4].w));
        _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r5.y, r5.z));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.w = (r6.x * cb1[7].x);
        r3.w = (-(cb1[8].w) * r2.w + 1.0);
        r2.w = (r0.z * r2.w + cb1[7].y);
        r2.w = (r3.w / r2.w);
        r6.xy = float2(asfloat((((r5.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r5.z) < (0.0)) ? 0xFFFFFFFFu : 0u)));
        r3.w = asfloat((asuint(r6.y) | asuint(r6.x)));
        r3.w = asfloat((asuint(r3.w) & asuint(1.401298464324817e-45)));
        r5.yz = float2(asfloat((((1.0) < (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((1.0) < (r5.z)) ? 0xFFFFFFFFu : 0u)));
        r5.y = asfloat((asuint(r5.z) | asuint(r5.y)));
        r5.y = asfloat((asuint(r5.y) & asuint(1.401298464324817e-45)));
        r3.w = asfloat((asuint(r3.w) + asuint(r5.y)));
        r3.w = (float)(asint(r3.w));
        r5.y = asfloat((((9.999999747378752e-06) >= (r2.w)) ? 0xFFFFFFFFu : 0u));
        r5.y = asfloat((asuint(r5.y) & asuint(1.0)));
        r3.w = (r3.w + r5.y);
        r3.w = (r3.w * 100000000.0);
        r6.z = (r2.w * cb1[5].z + r3.w);
        r4.zw = float2((r4.z + -(cb2[8].x)), (r4.w + -(cb2[8].y)));
        r4.zw = float2((r4.z + -1.0), (r4.w + -1.0));
        r4.zw = float2((r4.z / r4.x), (r4.w / r4.y));
        r2.w = (-(r6.z) + 1.0);
        r2.w = (cb1[8].w * r2.w + r6.z);
        r6.xy = float2((r2.w * r4.z), (r2.w * r4.w));
        r5.yzw = float3((-(r3.x) + r6.x), (-(r3.y) + r6.y), (-(r3.z) + r6.z));
        r2.w = ((r5.y * r2.x) + (r5.z * r2.y) + (r5.w * r2.z));
        r2.w = (-(r3.z) * 0.0020000000949949026 + r2.w);
        r2.w = max(r2.w, 0.0);
        r3.w = ((r5.y * r5.y) + (r5.z * r5.z) + (r5.w * r5.w));
        r3.w = (r3.w + 9.999999747378752e-05);
        r2.w = (r2.w / r3.w);
        r0.w = (r0.w + r2.w);
        r1.x = asfloat((asuint(r1.x) + asuint(1.401298464324817e-45)));
    }
    r0.x = (r0.w * cb0[7].y);
    r0.x = (r0.x * cb0[7].x);
    r0.x = (r0.x / r0.y);
    r0.x = log2(r0.x);
    r0.x = (r0.x * 0.6000000238418579);
    o0.x = exp2(r0.x);
    o0.yzw = float3((r1.y * 0.5 + 0.5), (r1.z * 0.5 + 0.5), (r1.w * -0.5 + 0.5));
    return o0;
}

            ENDCG
        }

        // 1: Occlusion estimation with CameraDepthNormalsTexture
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
float4 _CameraDepthTexture_ST;
int _SampleCount;
float _Intensity;
float _Radius;
float _Downsample;
Texture2D _CameraDepthNormalsTexture;
SamplerState sampler__CameraDepthNormalsTexture;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_CameraDepthTexture_ST.x, _CameraDepthTexture_ST.y, _CameraDepthTexture_ST.z, _CameraDepthTexture_ST.w);
    cb0[5] = float4((float)(_SampleCount), 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(_Intensity, _Radius, _Downsample, 0.0);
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
    float4 cb2[9];
    cb2[0] = float4(unity_CameraWorldClipPlanes[0].x, unity_CameraWorldClipPlanes[0].y, unity_CameraWorldClipPlanes[0].z, unity_CameraWorldClipPlanes[0].w);
    cb2[1] = float4(unity_CameraWorldClipPlanes[1].x, unity_CameraWorldClipPlanes[1].y, unity_CameraWorldClipPlanes[1].z, unity_CameraWorldClipPlanes[1].w);
    cb2[2] = float4(unity_CameraWorldClipPlanes[2].x, unity_CameraWorldClipPlanes[2].y, unity_CameraWorldClipPlanes[2].z, unity_CameraWorldClipPlanes[2].w);
    cb2[3] = float4(unity_CameraWorldClipPlanes[3].x, unity_CameraWorldClipPlanes[3].y, unity_CameraWorldClipPlanes[3].z, unity_CameraWorldClipPlanes[3].w);
    cb2[4] = float4(unity_CameraWorldClipPlanes[4].x, unity_CameraWorldClipPlanes[4].y, unity_CameraWorldClipPlanes[4].z, unity_CameraWorldClipPlanes[4].w);
    cb2[5] = float4(unity_CameraWorldClipPlanes[5].x, unity_CameraWorldClipPlanes[5].y, unity_CameraWorldClipPlanes[5].z, unity_CameraWorldClipPlanes[5].w);
    cb2[6] = float4(unity_CameraProjection[0][0], unity_CameraProjection[1][0], unity_CameraProjection[2][0], unity_CameraProjection[3][0]);
    cb2[7] = float4(unity_CameraProjection[0][1], unity_CameraProjection[1][1], unity_CameraProjection[2][1], unity_CameraProjection[3][1]);
    cb2[8] = float4(unity_CameraProjection[0][2], unity_CameraProjection[1][2], unity_CameraProjection[2][2], unity_CameraProjection[3][2]);
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[4].x + cb0[4].z), (i.f_TEXCOORD1.y * cb0[4].y + cb0[4].w));
    _smp = _CameraDepthNormalsTexture.Sample(sampler__CameraDepthNormalsTexture, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyz = float3((r1.x * 3.5553998947143555 + -1.7776999473571777), (r1.y * 3.5553998947143555 + -1.7776999473571777), (r1.z * 0.0 + 1.0));
    r0.z = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.z = (2.0 / r0.z);
    r2.yz = float2((r2.x * r0.z), (r2.y * r0.z));
    r2.w = (r0.z + -1.0);
    r3.xyz = float3((r2.y * 1.0), (r2.z * 1.0), (r2.w * -1.0));
    r0.z = ((r1.z * 1.0) + (r1.w * 0.003921568859368563));
    r1.xy = float2(asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((asuint(r1.y) | asuint(r1.x)));
    r0.xy = float2(asfloat((((1.0) < (r0.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((1.0) < (r0.y)) ? 0xFFFFFFFFu : 0u)));
    r0.x = asfloat((asuint(r0.y) | asuint(r0.x)));
    r0.xw = float2(asfloat((asuint(r0.x) & asuint(1.401298464324817e-45))), asfloat((asuint(r0.w) & asuint(1.401298464324817e-45))));
    r0.x = asfloat((asuint(r0.x) + asuint(r0.w)));
    r0.x = (float)(asint(r0.x));
    r0.y = asfloat((((9.999999747378752e-06) >= (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(r0.y) & asuint(1.0)));
    r0.x = (r0.y + r0.x);
    r0.x = (r0.x * 100000000.0);
    r0.x = (r0.z * cb1[5].z + r0.x);
    r0.z = (-(cb1[5].z) * 1.52587890625e-05 + r0.x);
    r1.xy = float2((i.f_TEXCOORD1.z * 2.0 + -1.0), (i.f_TEXCOORD1.w * 2.0 + -1.0));
    r1.xy = float2((r1.x + -(cb2[8].x)), (r1.y + -(cb2[8].y)));
    r4.x = cb2[6].x;
    r4.y = cb2[7].y;
    r1.xy = float2((r1.x / r4.x), (r1.y / r4.y));
    r0.w = (-(r0.z) + 1.0);
    r0.w = (cb1[8].w * r0.w + r0.z);
    r0.xy = float2((r0.w * r1.x), (r0.w * r1.y));
    r1.xy = float2((i.f_TEXCOORD1.x * cb0[7].z), (i.f_TEXCOORD1.y * cb0[7].z));
    r1.xy = float2((r1.x * cb1[6].x), (r1.y * cb1[6].y));
    r1.xy = float2(floor(r1.x), floor(r1.y));
    r0.w = ((0.0671105608344078 * r1.x) + (0.005837149918079376 * r1.y));
    r0.w = frac(r0.w);
    r0.w = (r0.w * 52.98291778564453);
    r0.w = frac(r0.w);
    r1.x = (float)(asint(cb0[5].x));
    r5.x = 12.989800453186035;
    r1.yz = float2(0.0, 0.0);
    while (true) {
        r1.w = asfloat((((asint(r1.z)) >= (asint(cb0[5].x))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r1.w) != 0u) break;
        r1.w = (float)(asint(r1.z));
        r1.w = (r1.w * 1.000100016593933);
        r5.y = floor(r1.w);
        r1.w = (r5.y * 78.23300170898438);
        {
            float _s3, _c3; sincos(r1.w, _s3, _c3);
            r1.w = _s3;
        }
        r1.w = (r1.w * 43758.546875);
        r1.w = frac(r1.w);
        r1.w = (r0.w + r1.w);
        r1.w = frac(r1.w);
        r6.z = (r1.w * 2.0 + -1.0);
        r1.w = ((r5.x * 1.0) + (r5.y * 78.23300170898438));
        {
            float _s3, _c3; sincos(r1.w, _s3, _c3);
            r1.w = _s3;
        }
        r1.w = (r1.w * 43758.546875);
        r1.w = frac(r1.w);
        r1.w = (r0.w + r1.w);
        r1.w = (r1.w * 6.2831854820251465);
        {
            float _s0, _c0; sincos(r1.w, _s0, _c0);
            r2.x = _s0;
            r7.x = _c0;
        }
        r1.w = (-(r6.z) * r6.z + 1.0);
        r1.w = sqrt(r1.w);
        r7.y = r2.x;
        r6.xy = float2((r1.w * r7.x), (r1.w * r7.y));
        r1.w = (r5.y + 1.0);
        r1.w = (r1.w / r1.x);
        r1.w = sqrt(r1.w);
        r1.w = (r1.w * cb0[7].y);
        r5.yzw = float3((r1.w * r6.x), (r1.w * r6.y), (r1.w * r6.z));
        r1.w = ((-(r3.x) * r5.y) + (-(r3.y) * r5.z) + (-(r3.z) * r5.w));
        r1.w = asfloat((((r1.w) >= (0.0)) ? 0xFFFFFFFFu : 0u));
        r5.yzw = float3(((asuint(r1.w) != 0u) ? -(r5.y) : r5.y), ((asuint(r1.w) != 0u) ? -(r5.z) : r5.z), ((asuint(r1.w) != 0u) ? -(r5.w) : r5.w));
        r5.yzw = float3((r0.x + r5.y), (r0.y + r5.z), (r0.z + r5.w));
        r4.zw = float2((r5.z * cb2[7].x), (r5.z * cb2[7].y));
        r4.zw = float2((cb2[6].x * r5.y + r4.z), (cb2[6].y * r5.y + r4.w));
        r4.zw = float2((cb2[8].x * r5.w + r4.z), (cb2[8].y * r5.w + r4.w));
        r1.w = (-(r5.w) + 1.0);
        r1.w = (cb1[8].w * r1.w + r5.w);
        r4.zw = float2((r4.z / r1.w), (r4.w / r1.w));
        r4.zw = float2((r4.z + 1.0), (r4.w + 1.0));
        r5.yz = float2((r4.z * 0.5), (r4.w * 0.5));
        r5.yz = float2((r5.y * cb0[4].x + cb0[4].z), (r5.z * cb0[4].y + cb0[4].w));
        _smp = _CameraDepthNormalsTexture.Sample(sampler__CameraDepthNormalsTexture, float2(r5.y, r5.z));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r1.w = ((r6.z * 1.0) + (r6.w * 0.003921568859368563));
        r6.xy = float2(asfloat((((r5.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r5.z) < (0.0)) ? 0xFFFFFFFFu : 0u)));
        r2.x = asfloat((asuint(r6.y) | asuint(r6.x)));
        r2.x = asfloat((asuint(r2.x) & asuint(1.401298464324817e-45)));
        r5.yz = float2(asfloat((((1.0) < (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((1.0) < (r5.z)) ? 0xFFFFFFFFu : 0u)));
        r3.w = asfloat((asuint(r5.z) | asuint(r5.y)));
        r3.w = asfloat((asuint(r3.w) & asuint(1.401298464324817e-45)));
        r2.x = asfloat((asuint(r2.x) + asuint(r3.w)));
        r2.x = (float)(asint(r2.x));
        r3.w = asfloat((((9.999999747378752e-06) >= (r1.w)) ? 0xFFFFFFFFu : 0u));
        r3.w = asfloat((asuint(r3.w) & asuint(1.0)));
        r2.x = (r2.x + r3.w);
        r2.x = (r2.x * 100000000.0);
        r6.z = (r1.w * cb1[5].z + r2.x);
        r4.zw = float2((r4.z + -(cb2[8].x)), (r4.w + -(cb2[8].y)));
        r4.zw = float2((r4.z + -1.0), (r4.w + -1.0));
        r4.zw = float2((r4.z / r4.x), (r4.w / r4.y));
        r1.w = (-(r6.z) + 1.0);
        r1.w = (cb1[8].w * r1.w + r6.z);
        r6.xy = float2((r1.w * r4.z), (r1.w * r4.w));
        r5.yzw = float3((-(r0.x) + r6.x), (-(r0.y) + r6.y), (-(r0.z) + r6.z));
        r1.w = ((r5.y * r3.x) + (r5.z * r3.y) + (r5.w * r3.z));
        r1.w = (-(r0.z) * 0.0020000000949949026 + r1.w);
        r1.w = max(r1.w, 0.0);
        r2.x = ((r5.y * r5.y) + (r5.z * r5.z) + (r5.w * r5.w));
        r2.x = (r2.x + 9.999999747378752e-05);
        r1.w = (r1.w / r2.x);
        r1.y = (r1.w + r1.y);
        r1.z = asfloat((asuint(r1.z) + asuint(1.401298464324817e-45)));
    }
    r0.x = (r1.y * cb0[7].y);
    r0.x = (r0.x * cb0[7].x);
    r0.x = (r0.x / r1.x);
    r0.x = log2(r0.x);
    r0.x = (r0.x * 0.6000000238418579);
    o0.x = exp2(r0.x);
    o0.yzw = float3((r2.y * 0.5 + 0.5), (r2.z * 0.5 + 0.5), (r2.w * -0.5 + 0.5));
    return o0;
}

            ENDCG
        }

        // 2: Occlusion estimation with G-Buffer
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
float4 _CameraDepthTexture_ST;
int _SampleCount;
float _Intensity;
float _Radius;
float _Downsample;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_CameraDepthTexture_ST.x, _CameraDepthTexture_ST.y, _CameraDepthTexture_ST.z, _CameraDepthTexture_ST.w);
    cb0[5] = float4((float)(_SampleCount), 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(_Intensity, _Radius, _Downsample, 0.0);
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
    float4 cb2[17];
    cb2[0] = float4(unity_CameraWorldClipPlanes[0].x, unity_CameraWorldClipPlanes[0].y, unity_CameraWorldClipPlanes[0].z, unity_CameraWorldClipPlanes[0].w);
    cb2[1] = float4(unity_CameraWorldClipPlanes[1].x, unity_CameraWorldClipPlanes[1].y, unity_CameraWorldClipPlanes[1].z, unity_CameraWorldClipPlanes[1].w);
    cb2[2] = float4(unity_CameraWorldClipPlanes[2].x, unity_CameraWorldClipPlanes[2].y, unity_CameraWorldClipPlanes[2].z, unity_CameraWorldClipPlanes[2].w);
    cb2[3] = float4(unity_CameraWorldClipPlanes[3].x, unity_CameraWorldClipPlanes[3].y, unity_CameraWorldClipPlanes[3].z, unity_CameraWorldClipPlanes[3].w);
    cb2[4] = float4(unity_CameraWorldClipPlanes[4].x, unity_CameraWorldClipPlanes[4].y, unity_CameraWorldClipPlanes[4].z, unity_CameraWorldClipPlanes[4].w);
    cb2[5] = float4(unity_CameraWorldClipPlanes[5].x, unity_CameraWorldClipPlanes[5].y, unity_CameraWorldClipPlanes[5].z, unity_CameraWorldClipPlanes[5].w);
    cb2[6] = float4(unity_CameraProjection[0][0], unity_CameraProjection[1][0], unity_CameraProjection[2][0], unity_CameraProjection[3][0]);
    cb2[7] = float4(unity_CameraProjection[0][1], unity_CameraProjection[1][1], unity_CameraProjection[2][1], unity_CameraProjection[3][1]);
    cb2[8] = float4(unity_CameraProjection[0][2], unity_CameraProjection[1][2], unity_CameraProjection[2][2], unity_CameraProjection[3][2]);
    cb2[9] = float4(unity_CameraProjection[0][3], unity_CameraProjection[1][3], unity_CameraProjection[2][3], unity_CameraProjection[3][3]);
    cb2[10] = float4(unity_CameraInvProjection[0][0], unity_CameraInvProjection[1][0], unity_CameraInvProjection[2][0], unity_CameraInvProjection[3][0]);
    cb2[11] = float4(unity_CameraInvProjection[0][1], unity_CameraInvProjection[1][1], unity_CameraInvProjection[2][1], unity_CameraInvProjection[3][1]);
    cb2[12] = float4(unity_CameraInvProjection[0][2], unity_CameraInvProjection[1][2], unity_CameraInvProjection[2][2], unity_CameraInvProjection[3][2]);
    cb2[13] = float4(unity_CameraInvProjection[0][3], unity_CameraInvProjection[1][3], unity_CameraInvProjection[2][3], unity_CameraInvProjection[3][3]);
    cb2[14] = float4(unity_WorldToCamera[0][0], unity_WorldToCamera[1][0], unity_WorldToCamera[2][0], unity_WorldToCamera[3][0]);
    cb2[15] = float4(unity_WorldToCamera[0][1], unity_WorldToCamera[1][1], unity_WorldToCamera[2][1], unity_WorldToCamera[3][1]);
    cb2[16] = float4(unity_WorldToCamera[0][2], unity_WorldToCamera[1][2], unity_WorldToCamera[2][2], unity_WorldToCamera[3][2]);
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[4].x + cb0[4].z), (i.f_TEXCOORD1.y * cb0[4].y + cb0[4].w));
    _smp = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.z = asfloat((((r0.z) != (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.z = ((asuint(r0.z) != 0u) ? -1.0 : -0.0);
    r1.xyz = float3((r1.x * 2.0 + r0.z), (r1.y * 2.0 + r0.z), (r1.z * 2.0 + r0.z));
    r2.xyz = float3((r1.y * cb2[15].x), (r1.y * cb2[15].y), (r1.y * cb2[15].z));
    r1.xyw = float3((cb2[14].x * r1.x + r2.x), (cb2[14].y * r1.x + r2.y), (cb2[14].z * r1.x + r2.z));
    r1.xyz = float3((cb2[16].x * r1.z + r1.x), (cb2[16].y * r1.z + r1.y), (cb2[16].z * r1.z + r1.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.x, r0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (-(cb1[8].w) + 1.0);
    r0.w = (r2.x * cb1[7].x);
    r1.w = (-(cb1[8].w) * r0.w + 1.0);
    r0.w = (r0.z * r0.w + cb1[7].y);
    r0.w = (r1.w / r0.w);
    r2.xy = float2(asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((asuint(r2.y) | asuint(r2.x)));
    r1.w = asfloat((asuint(r1.w) & asuint(1.401298464324817e-45)));
    r0.xy = float2(asfloat((((1.0) < (r0.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((1.0) < (r0.y)) ? 0xFFFFFFFFu : 0u)));
    r0.x = asfloat((asuint(r0.y) | asuint(r0.x)));
    r0.x = asfloat((asuint(r0.x) & asuint(1.401298464324817e-45)));
    r0.x = asfloat((asuint(r0.x) + asuint(r1.w)));
    r0.x = (float)(asint(r0.x));
    r0.y = asfloat((((9.999999747378752e-06) >= (r0.w)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(r0.y) & asuint(1.0)));
    r0.x = (r0.y + r0.x);
    r0.x = (r0.x * 100000000.0);
    r2.z = (r0.w * cb1[5].z + r0.x);
    r0.xy = float2((i.f_TEXCOORD1.z * 2.0 + -1.0), (i.f_TEXCOORD1.w * 2.0 + -1.0));
    r0.xy = float2((r0.x + -(cb2[8].x)), (r0.y + -(cb2[8].y)));
    r3.x = cb2[6].x;
    r3.y = cb2[7].y;
    r0.xy = float2((r0.x / r3.x), (r0.y / r3.y));
    r0.w = (-(r2.z) + 1.0);
    r0.w = (cb1[8].w * r0.w + r2.z);
    r2.xy = float2((r0.w * r0.x), (r0.w * r0.y));
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[7].z), (i.f_TEXCOORD1.y * cb0[7].z));
    r0.xy = float2((r0.x * cb1[6].x), (r0.y * cb1[6].y));
    r0.xy = float2(floor(r0.x), floor(r0.y));
    r0.x = ((0.0671105608344078 * r0.x) + (0.005837149918079376 * r0.y));
    r0.x = frac(r0.x);
    r0.x = (r0.x * 52.98291778564453);
    r0.x = frac(r0.x);
    r0.y = (float)(asint(cb0[5].x));
    r4.x = 12.989800453186035;
    r0.w = 0.0;
    r1.w = 0.0;
    while (true) {
        r2.w = asfloat((((asint(r1.w)) >= (asint(cb0[5].x))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r2.w) != 0u) break;
        r2.w = (float)(asint(r1.w));
        r2.w = (r2.w * 1.000100016593933);
        r4.y = floor(r2.w);
        r2.w = (r4.y * 78.23300170898438);
        {
            float _s3, _c3; sincos(r2.w, _s3, _c3);
            r2.w = _s3;
        }
        r2.w = (r2.w * 43758.546875);
        r2.w = frac(r2.w);
        r2.w = (r0.x + r2.w);
        r2.w = frac(r2.w);
        r5.z = (r2.w * 2.0 + -1.0);
        r2.w = ((r4.x * 1.0) + (r4.y * 78.23300170898438));
        {
            float _s3, _c3; sincos(r2.w, _s3, _c3);
            r2.w = _s3;
        }
        r2.w = (r2.w * 43758.546875);
        r2.w = frac(r2.w);
        r2.w = (r0.x + r2.w);
        r2.w = (r2.w * 6.2831854820251465);
        {
            float _s0, _c0; sincos(r2.w, _s0, _c0);
            r6.x = _s0;
            r7.x = _c0;
        }
        r2.w = (-(r5.z) * r5.z + 1.0);
        r2.w = sqrt(r2.w);
        r7.y = r6.x;
        r5.xy = float2((r2.w * r7.x), (r2.w * r7.y));
        r2.w = (r4.y + 1.0);
        r2.w = (r2.w / r0.y);
        r2.w = sqrt(r2.w);
        r2.w = (r2.w * cb0[7].y);
        r4.yzw = float3((r2.w * r5.x), (r2.w * r5.y), (r2.w * r5.z));
        r2.w = ((-(r1.x) * r4.y) + (-(r1.y) * r4.z) + (-(r1.z) * r4.w));
        r2.w = asfloat((((r2.w) >= (0.0)) ? 0xFFFFFFFFu : 0u));
        r4.yzw = float3(((asuint(r2.w) != 0u) ? -(r4.y) : r4.y), ((asuint(r2.w) != 0u) ? -(r4.z) : r4.z), ((asuint(r2.w) != 0u) ? -(r4.w) : r4.w));
        r4.yzw = float3((r2.x + r4.y), (r2.y + r4.z), (r2.z + r4.w));
        r3.zw = float2((r4.z * cb2[7].x), (r4.z * cb2[7].y));
        r3.zw = float2((cb2[6].x * r4.y + r3.z), (cb2[6].y * r4.y + r3.w));
        r3.zw = float2((cb2[8].x * r4.w + r3.z), (cb2[8].y * r4.w + r3.w));
        r2.w = (-(r4.w) + 1.0);
        r2.w = (cb1[8].w * r2.w + r4.w);
        r3.zw = float2((r3.z / r2.w), (r3.w / r2.w));
        r3.zw = float2((r3.z + 1.0), (r3.w + 1.0));
        r4.yz = float2((r3.z * 0.5), (r3.w * 0.5));
        r4.yz = float2((r4.y * cb0[4].x + cb0[4].z), (r4.z * cb0[4].y + cb0[4].w));
        _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r4.y, r4.z));
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.w = (r5.x * cb1[7].x);
        r4.w = (-(cb1[8].w) * r2.w + 1.0);
        r2.w = (r0.z * r2.w + cb1[7].y);
        r2.w = (r4.w / r2.w);
        r5.xy = float2(asfloat((((r4.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.z) < (0.0)) ? 0xFFFFFFFFu : 0u)));
        r4.w = asfloat((asuint(r5.y) | asuint(r5.x)));
        r4.yz = float2(asfloat((((1.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((1.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)));
        r4.y = asfloat((asuint(r4.z) | asuint(r4.y)));
        r4.yw = float2(asfloat((asuint(r4.y) & asuint(1.401298464324817e-45))), asfloat((asuint(r4.w) & asuint(1.401298464324817e-45))));
        r4.y = asfloat((asuint(r4.y) + asuint(r4.w)));
        r4.y = (float)(asint(r4.y));
        r4.z = asfloat((((9.999999747378752e-06) >= (r2.w)) ? 0xFFFFFFFFu : 0u));
        r4.z = asfloat((asuint(r4.z) & asuint(1.0)));
        r4.y = (r4.z + r4.y);
        r4.y = (r4.y * 100000000.0);
        r5.z = (r2.w * cb1[5].z + r4.y);
        r3.zw = float2((r3.z + -(cb2[8].x)), (r3.w + -(cb2[8].y)));
        r3.zw = float2((r3.z + -1.0), (r3.w + -1.0));
        r3.zw = float2((r3.z / r3.x), (r3.w / r3.y));
        r2.w = (-(r5.z) + 1.0);
        r2.w = (cb1[8].w * r2.w + r5.z);
        r5.xy = float2((r2.w * r3.z), (r2.w * r3.w));
        r4.yzw = float3((-(r2.x) + r5.x), (-(r2.y) + r5.y), (-(r2.z) + r5.z));
        r2.w = ((r4.y * r1.x) + (r4.z * r1.y) + (r4.w * r1.z));
        r2.w = (-(r2.z) * 0.0020000000949949026 + r2.w);
        r2.w = max(r2.w, 0.0);
        r3.z = ((r4.y * r4.y) + (r4.z * r4.z) + (r4.w * r4.w));
        r3.z = (r3.z + 9.999999747378752e-05);
        r2.w = (r2.w / r3.z);
        r0.w = (r0.w + r2.w);
        r1.w = asfloat((asuint(r1.w) + asuint(1.401298464324817e-45)));
    }
    r0.x = (r0.w * cb0[7].y);
    r0.x = (r0.x * cb0[7].x);
    r0.x = (r0.x / r0.y);
    r0.x = log2(r0.x);
    r0.x = (r0.x * 0.6000000238418579);
    o0.x = exp2(r0.x);
    o0.yzw = float3((r1.x * 0.5 + 0.5), (r1.y * 0.5 + 0.5), (r1.z * 0.5 + 0.5));
    return o0;
}

            ENDCG
        }

        // 3: Separable blur (horizontal pass) with CameraDepthNormalsTexture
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
Texture2D _CameraDepthNormalsTexture;
SamplerState sampler__CameraDepthNormalsTexture;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    _smp = _CameraDepthNormalsTexture.Sample(sampler__CameraDepthNormalsTexture, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x * 3.5553998947143555 + -1.7776999473571777), (r0.y * 3.5553998947143555 + -1.7776999473571777), (r0.z * 0.0 + 1.0));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.z = (2.0 / r0.z);
    r1.yz = float2((r0.x * r0.z), (r0.y * r0.z));
    r1.w = (r0.z + -1.0);
    r0.xyz = float3((r1.y * 1.0), (r1.z * 1.0), (r1.w * -1.0));
    o0.yzw = float3((r1.y * 0.5 + 0.5), (r1.z * 0.5 + 0.5), (r1.w * -0.5 + 0.5));
    r1.x = cb0[2].x;
    r1.y = 0.0;
    r2.xyzw = float4((-(r1.x) * 2.769230842590332 + i.f_TEXCOORD2.x), (-(r1.y) * 1.384615421295166 + i.f_TEXCOORD2.y), (-(r1.x) * 6.461538314819336 + i.f_TEXCOORD2.x), (-(r1.y) * 3.230769157409668 + i.f_TEXCOORD2.y));
    r1.xyzw = float4((r1.x * 2.769230842590332 + i.f_TEXCOORD2.x), (r1.y * 1.384615421295166 + i.f_TEXCOORD2.y), (r1.x * 6.461538314819336 + i.f_TEXCOORD2.x), (r1.y * 3.230769157409668 + i.f_TEXCOORD2.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.x, r2.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.yzw = float3((r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0), (r3.w * 2.0 + -1.0));
    r0.w = ((r0.x * r3.y) + (r0.y * r3.z) + (r0.z * r3.w));
    r0.w = (r0.w + -0.800000011920929);
    r0.w = saturate((r0.w * 5.000000476837158));
    r3.y = (r0.w * -2.0 + 3.0);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * r3.y);
    r0.w = (r0.w * 0.31621623039245605);
    r3.x = (r0.w * r3.x);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.x = (r4.x * 0.227027028799057 + r3.x);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.yzw = float3((r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0), (r4.w * 2.0 + -1.0));
    r3.y = ((r0.x * r3.y) + (r0.y * r3.z) + (r0.z * r3.w));
    r3.y = (r3.y + -0.800000011920929);
    r3.y = saturate((r3.y * 5.000000476837158));
    r3.z = (r3.y * -2.0 + 3.0);
    r3.y = (r3.y * r3.y);
    r3.y = (r3.y * r3.z);
    r3.z = (r3.y * 0.31621623039245605);
    r0.w = (r3.y * 0.31621623039245605 + r0.w);
    r3.x = (r4.x * r3.z + r3.x);
    r2.yzw = float3((r2.y * 2.0 + -1.0), (r2.z * 2.0 + -1.0), (r2.w * 2.0 + -1.0));
    r2.y = ((r0.x * r2.y) + (r0.y * r2.z) + (r0.z * r2.w));
    r2.y = (r2.y + -0.800000011920929);
    r2.y = saturate((r2.y * 5.000000476837158));
    r2.z = (r2.y * -2.0 + 3.0);
    r2.y = (r2.y * r2.y);
    r2.y = (r2.y * r2.z);
    r2.z = (r2.y * 0.07027027010917664);
    r0.w = (r2.y * 0.07027027010917664 + r0.w);
    r2.x = (r2.x * r2.z + r3.x);
    r1.yzw = float3((r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0), (r1.w * 2.0 + -1.0));
    r0.x = ((r0.x * r1.y) + (r0.y * r1.z) + (r0.z * r1.w));
    r0.x = (r0.x + -0.800000011920929);
    r0.x = saturate((r0.x * 5.000000476837158));
    r0.y = (r0.x * -2.0 + 3.0);
    r0.x = (r0.x * r0.x);
    r0.x = (r0.x * r0.y);
    r0.y = (r0.x * 0.07027027010917664);
    r0.x = (r0.x * 0.07027027010917664 + r0.w);
    r0.x = (r0.x + 0.227027028799057);
    r0.y = (r1.x * r0.y + r2.x);
    o0.x = (r0.y / r0.x);
    return o0;
}

            ENDCG
        }

        // 4: Separable blur (horizontal pass) with G-Buffer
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    float4 cb1[17];
    cb1[0] = float4(unity_CameraWorldClipPlanes[0].x, unity_CameraWorldClipPlanes[0].y, unity_CameraWorldClipPlanes[0].z, unity_CameraWorldClipPlanes[0].w);
    cb1[1] = float4(unity_CameraWorldClipPlanes[1].x, unity_CameraWorldClipPlanes[1].y, unity_CameraWorldClipPlanes[1].z, unity_CameraWorldClipPlanes[1].w);
    cb1[2] = float4(unity_CameraWorldClipPlanes[2].x, unity_CameraWorldClipPlanes[2].y, unity_CameraWorldClipPlanes[2].z, unity_CameraWorldClipPlanes[2].w);
    cb1[3] = float4(unity_CameraWorldClipPlanes[3].x, unity_CameraWorldClipPlanes[3].y, unity_CameraWorldClipPlanes[3].z, unity_CameraWorldClipPlanes[3].w);
    cb1[4] = float4(unity_CameraWorldClipPlanes[4].x, unity_CameraWorldClipPlanes[4].y, unity_CameraWorldClipPlanes[4].z, unity_CameraWorldClipPlanes[4].w);
    cb1[5] = float4(unity_CameraWorldClipPlanes[5].x, unity_CameraWorldClipPlanes[5].y, unity_CameraWorldClipPlanes[5].z, unity_CameraWorldClipPlanes[5].w);
    cb1[6] = float4(unity_CameraProjection[0][0], unity_CameraProjection[1][0], unity_CameraProjection[2][0], unity_CameraProjection[3][0]);
    cb1[7] = float4(unity_CameraProjection[0][1], unity_CameraProjection[1][1], unity_CameraProjection[2][1], unity_CameraProjection[3][1]);
    cb1[8] = float4(unity_CameraProjection[0][2], unity_CameraProjection[1][2], unity_CameraProjection[2][2], unity_CameraProjection[3][2]);
    cb1[9] = float4(unity_CameraProjection[0][3], unity_CameraProjection[1][3], unity_CameraProjection[2][3], unity_CameraProjection[3][3]);
    cb1[10] = float4(unity_CameraInvProjection[0][0], unity_CameraInvProjection[1][0], unity_CameraInvProjection[2][0], unity_CameraInvProjection[3][0]);
    cb1[11] = float4(unity_CameraInvProjection[0][1], unity_CameraInvProjection[1][1], unity_CameraInvProjection[2][1], unity_CameraInvProjection[3][1]);
    cb1[12] = float4(unity_CameraInvProjection[0][2], unity_CameraInvProjection[1][2], unity_CameraInvProjection[2][2], unity_CameraInvProjection[3][2]);
    cb1[13] = float4(unity_CameraInvProjection[0][3], unity_CameraInvProjection[1][3], unity_CameraInvProjection[2][3], unity_CameraInvProjection[3][3]);
    cb1[14] = float4(unity_WorldToCamera[0][0], unity_WorldToCamera[1][0], unity_WorldToCamera[2][0], unity_WorldToCamera[3][0]);
    cb1[15] = float4(unity_WorldToCamera[0][1], unity_WorldToCamera[1][1], unity_WorldToCamera[2][1], unity_WorldToCamera[3][1]);
    cb1[16] = float4(unity_WorldToCamera[0][2], unity_WorldToCamera[1][2], unity_WorldToCamera[2][2], unity_WorldToCamera[3][2]);
    _smp = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.w = asfloat((((r0.w) != (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.w = ((asuint(r0.w) != 0u) ? -1.0 : -0.0);
    r0.xyz = float3((r0.x * 2.0 + r0.w), (r0.y * 2.0 + r0.w), (r0.z * 2.0 + r0.w));
    r1.xyz = float3((r0.y * cb1[15].x), (r0.y * cb1[15].y), (r0.y * cb1[15].z));
    r0.xyw = float3((cb1[14].x * r0.x + r1.x), (cb1[14].y * r0.x + r1.y), (cb1[14].z * r0.x + r1.z));
    r0.xyz = float3((cb1[16].x * r0.z + r0.x), (cb1[16].y * r0.z + r0.y), (cb1[16].z * r0.z + r0.w));
    r1.x = cb0[2].x;
    r1.y = 0.0;
    r2.xyzw = float4((-(r1.x) * 2.769230842590332 + i.f_TEXCOORD2.x), (-(r1.y) * 1.384615421295166 + i.f_TEXCOORD2.y), (-(r1.x) * 6.461538314819336 + i.f_TEXCOORD2.x), (-(r1.y) * 3.230769157409668 + i.f_TEXCOORD2.y));
    r1.xyzw = float4((r1.x * 2.769230842590332 + i.f_TEXCOORD2.x), (r1.y * 1.384615421295166 + i.f_TEXCOORD2.y), (r1.x * 6.461538314819336 + i.f_TEXCOORD2.x), (r1.y * 3.230769157409668 + i.f_TEXCOORD2.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.x, r2.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.yzw = float3((r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0), (r3.w * 2.0 + -1.0));
    r0.w = ((r0.x * r3.y) + (r0.y * r3.z) + (r0.z * r3.w));
    r0.w = (r0.w + -0.800000011920929);
    r0.w = saturate((r0.w * 5.000000476837158));
    r3.y = (r0.w * -2.0 + 3.0);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * r3.y);
    r0.w = (r0.w * 0.31621623039245605);
    r3.x = (r0.w * r3.x);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.x = (r4.x * 0.227027028799057 + r3.x);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.yzw = float3((r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0), (r4.w * 2.0 + -1.0));
    r3.y = ((r0.x * r3.y) + (r0.y * r3.z) + (r0.z * r3.w));
    r3.y = (r3.y + -0.800000011920929);
    r3.y = saturate((r3.y * 5.000000476837158));
    r3.z = (r3.y * -2.0 + 3.0);
    r3.y = (r3.y * r3.y);
    r3.y = (r3.y * r3.z);
    r3.z = (r3.y * 0.31621623039245605);
    r0.w = (r3.y * 0.31621623039245605 + r0.w);
    r3.x = (r4.x * r3.z + r3.x);
    r2.yzw = float3((r2.y * 2.0 + -1.0), (r2.z * 2.0 + -1.0), (r2.w * 2.0 + -1.0));
    r2.y = ((r0.x * r2.y) + (r0.y * r2.z) + (r0.z * r2.w));
    r2.y = (r2.y + -0.800000011920929);
    r2.y = saturate((r2.y * 5.000000476837158));
    r2.z = (r2.y * -2.0 + 3.0);
    r2.y = (r2.y * r2.y);
    r2.y = (r2.y * r2.z);
    r2.z = (r2.y * 0.07027027010917664);
    r0.w = (r2.y * 0.07027027010917664 + r0.w);
    r2.x = (r2.x * r2.z + r3.x);
    r1.yzw = float3((r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0), (r1.w * 2.0 + -1.0));
    r1.y = ((r0.x * r1.y) + (r0.y * r1.z) + (r0.z * r1.w));
    o0.yzw = float3((r0.x * 0.5 + 0.5), (r0.y * 0.5 + 0.5), (r0.z * 0.5 + 0.5));
    r0.x = (r1.y + -0.800000011920929);
    r0.x = saturate((r0.x * 5.000000476837158));
    r0.y = (r0.x * -2.0 + 3.0);
    r0.x = (r0.x * r0.x);
    r0.x = (r0.x * r0.y);
    r0.y = (r0.x * 0.07027027010917664);
    r0.x = (r0.x * 0.07027027010917664 + r0.w);
    r0.x = (r0.x + 0.227027028799057);
    r0.y = (r1.x * r0.y + r2.x);
    o0.x = (r0.y / r0.x);
    return o0;
}

            ENDCG
        }

        // 5: Separable blur (vertical pass)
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
float _Downsample;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, _Downsample, 0.0);
    r0.x = (cb0[2].y / cb0[7].z);
    r0.yz = float2(1.384615421295166, 3.230769157409668);
    r1.xyzw = float4((-0.0 * r0.y + i.f_TEXCOORD2.x), (-2.769230842590332 * r0.x + i.f_TEXCOORD2.y), (-0.0 * r0.z + i.f_TEXCOORD2.x), (-6.461538314819336 * r0.x + i.f_TEXCOORD2.y));
    r0.xyzw = float4((0.0 * r0.y + i.f_TEXCOORD2.x), (2.769230842590332 * r0.x + i.f_TEXCOORD2.y), (0.0 * r0.z + i.f_TEXCOORD2.x), (6.461538314819336 * r0.x + i.f_TEXCOORD2.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yzw = float3((r2.y * 2.0 + -1.0), (r2.z * 2.0 + -1.0), (r2.w * 2.0 + -1.0));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.yzw = float3((r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0), (r3.w * 2.0 + -1.0));
    r2.y = ((r3.y * r2.y) + (r3.z * r2.z) + (r3.w * r2.w));
    r2.y = (r2.y + -0.800000011920929);
    r2.y = saturate((r2.y * 5.000000476837158));
    r2.z = (r2.y * -2.0 + 3.0);
    r2.y = (r2.y * r2.y);
    r2.y = (r2.y * r2.z);
    r2.y = (r2.y * 0.31621623039245605);
    r2.x = (r2.y * r2.x);
    r2.x = (r3.x * 0.227027028799057 + r2.x);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.yzw = float3((r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0), (r4.w * 2.0 + -1.0));
    r2.z = ((r3.y * r4.y) + (r3.z * r4.z) + (r3.w * r4.w));
    r2.z = (r2.z + -0.800000011920929);
    r2.z = saturate((r2.z * 5.000000476837158));
    r2.w = (r2.z * -2.0 + 3.0);
    r2.z = (r2.z * r2.z);
    r2.z = (r2.z * r2.w);
    r2.w = (r2.z * 0.31621623039245605);
    r2.y = (r2.z * 0.31621623039245605 + r2.y);
    r2.x = (r4.x * r2.w + r2.x);
    r1.yzw = float3((r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0), (r1.w * 2.0 + -1.0));
    r1.y = ((r3.y * r1.y) + (r3.z * r1.z) + (r3.w * r1.w));
    r1.y = (r1.y + -0.800000011920929);
    r1.y = saturate((r1.y * 5.000000476837158));
    r1.z = (r1.y * -2.0 + 3.0);
    r1.y = (r1.y * r1.y);
    r1.y = (r1.y * r1.z);
    r1.z = (r1.y * 0.07027027010917664);
    r1.y = (r1.y * 0.07027027010917664 + r2.y);
    r1.x = (r1.x * r1.z + r2.x);
    r0.yzw = float3((r0.y * 2.0 + -1.0), (r0.z * 2.0 + -1.0), (r0.w * 2.0 + -1.0));
    r0.y = ((r3.y * r0.y) + (r3.z * r0.z) + (r3.w * r0.w));
    o0.yzw = float3((r3.y * 0.5 + 0.5), (r3.z * 0.5 + 0.5), (r3.w * 0.5 + 0.5));
    r0.y = (r0.y + -0.800000011920929);
    r0.y = saturate((r0.y * 5.000000476837158));
    r0.z = (r0.y * -2.0 + 3.0);
    r0.y = (r0.y * r0.y);
    r0.y = (r0.y * r0.z);
    r0.z = (r0.y * 0.07027027010917664);
    r0.y = (r0.y * 0.07027027010917664 + r1.y);
    r0.y = (r0.y + 0.227027028799057);
    r0.x = (r0.x * r0.z + r1.x);
    o0.x = (r0.x / r0.y);
    return o0;
}

            ENDCG
        }

        // 6: Final composition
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
float _Downsample;
Texture2D _OcclusionTexture;
SamplerState sampler__OcclusionTexture;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, _Downsample, 0.0);
    r0.xy = float2((cb0[2].x / cb0[7].z), (cb0[2].y / cb0[7].z));
    r1.xy = float2((-(r0.x) + i.f_TEXCOORD2.x), (-(r0.y) + i.f_TEXCOORD2.y));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.yzw = float3((r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0), (r1.w * 2.0 + -1.0));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yzw = float3((r2.y * 2.0 + -1.0), (r2.z * 2.0 + -1.0), (r2.w * 2.0 + -1.0));
    r1.y = ((r2.y * r1.y) + (r2.z * r1.z) + (r2.w * r1.w));
    r1.y = (r1.y + -0.800000011920929);
    r1.y = saturate((r1.y * 5.000000476837158));
    r1.z = (r1.y * -2.0 + 3.0);
    r1.y = (r1.y * r1.y);
    r1.y = (r1.y * r1.z);
    r1.x = (r1.x * r1.y + r2.x);
    r0.zw = float2(-(r0.y), -(r0.x));
    r3.xyzw = float4((r0.x + i.f_TEXCOORD2.x), (r0.z + i.f_TEXCOORD2.y), (r0.w + i.f_TEXCOORD2.x), (r0.y + i.f_TEXCOORD2.y));
    r0.xy = float2((r0.x + i.f_TEXCOORD2.x), (r0.y + i.f_TEXCOORD2.y));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r3.z, r3.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.yzw = float3((r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0), (r4.w * 2.0 + -1.0));
    r1.z = ((r2.y * r4.y) + (r2.z * r4.z) + (r2.w * r4.w));
    r1.z = (r1.z + -0.800000011920929);
    r1.z = saturate((r1.z * 5.000000476837158));
    r1.w = (r1.z * -2.0 + 3.0);
    r1.z = (r1.z * r1.z);
    r2.x = (r1.z * r1.w);
    r1.y = (r1.w * r1.z + r1.y);
    r1.x = (r4.x * r2.x + r1.x);
    r3.yzw = float3((r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0), (r3.w * 2.0 + -1.0));
    r1.z = ((r2.y * r3.y) + (r2.z * r3.z) + (r2.w * r3.w));
    r1.z = (r1.z + -0.800000011920929);
    r1.z = saturate((r1.z * 5.000000476837158));
    r1.w = (r1.z * -2.0 + 3.0);
    r1.z = (r1.z * r1.z);
    r2.x = (r1.z * r1.w);
    r1.y = (r1.w * r1.z + r1.y);
    r1.x = (r3.x * r2.x + r1.x);
    r0.yzw = float3((r0.y * 2.0 + -1.0), (r0.z * 2.0 + -1.0), (r0.w * 2.0 + -1.0));
    r0.y = ((r2.y * r0.y) + (r2.z * r0.z) + (r2.w * r0.w));
    r0.y = (r0.y + -0.800000011920929);
    r0.y = saturate((r0.y * 5.000000476837158));
    r0.z = (r0.y * -2.0 + 3.0);
    r0.y = (r0.y * r0.y);
    r0.w = (r0.y * r0.z);
    r0.y = (r0.z * r0.y + r1.y);
    r0.y = (r0.y + 1.0);
    r0.x = (r0.x * r0.w + r1.x);
    r0.x = (r0.x / r0.y);
    r0.x = (-(r0.x) + 1.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyz = float3((r0.x * r1.x), (r0.x * r1.y), (r0.x * r1.z));
    o0.w = r1.w;
    return o0;
}

            ENDCG
        }

        // 7: Final composition (ambient only mode)
        Pass
        {
            Blend Zero OneMinusSrcColor, Zero OneMinusSrcAlpha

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
float _Downsample;
Texture2D _OcclusionTexture;
SamplerState sampler__OcclusionTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyzw = float4(v.a0.x, v.a0.y, v.a0.z, v.a0.w);
    o.f_TEXCOORD1.xyzw = float4((v.a1.x * 1.0 + 0.0), (v.a1.y * -1.0 + 1.0), (v.a1.x * 1.0 + 0.0), (v.a1.y * -1.0 + 1.0));
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, _Downsample, 0.0);
    float4 cb1[7];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    r0.xy = float2((cb1[6].z + -1.0), (cb1[6].w + -1.0));
    r0.xy = float2((r0.x / cb0[7].z), (r0.y / cb0[7].z));
    r1.xy = float2((-(r0.x) + i.f_TEXCOORD1.z), (-(r0.y) + i.f_TEXCOORD1.w));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.yzw = float3((r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0), (r1.w * 2.0 + -1.0));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yzw = float3((r2.y * 2.0 + -1.0), (r2.z * 2.0 + -1.0), (r2.w * 2.0 + -1.0));
    r1.y = ((r2.y * r1.y) + (r2.z * r1.z) + (r2.w * r1.w));
    r1.y = (r1.y + -0.800000011920929);
    r1.y = saturate((r1.y * 5.000000476837158));
    r1.z = (r1.y * -2.0 + 3.0);
    r1.y = (r1.y * r1.y);
    r1.y = (r1.y * r1.z);
    r1.x = (r1.x * r1.y + r2.x);
    r0.zw = float2(-(r0.y), -(r0.x));
    r3.xyzw = float4((r0.x + i.f_TEXCOORD1.z), (r0.z + i.f_TEXCOORD1.w), (r0.w + i.f_TEXCOORD1.z), (r0.y + i.f_TEXCOORD1.w));
    r0.xy = float2((r0.x + i.f_TEXCOORD1.z), (r0.y + i.f_TEXCOORD1.w));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r3.z, r3.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.yzw = float3((r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0), (r4.w * 2.0 + -1.0));
    r1.z = ((r2.y * r4.y) + (r2.z * r4.z) + (r2.w * r4.w));
    r1.z = (r1.z + -0.800000011920929);
    r1.z = saturate((r1.z * 5.000000476837158));
    r1.w = (r1.z * -2.0 + 3.0);
    r1.z = (r1.z * r1.z);
    r2.x = (r1.z * r1.w);
    r1.y = (r1.w * r1.z + r1.y);
    r1.x = (r4.x * r2.x + r1.x);
    r3.yzw = float3((r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0), (r3.w * 2.0 + -1.0));
    r1.z = ((r2.y * r3.y) + (r2.z * r3.z) + (r2.w * r3.w));
    r1.z = (r1.z + -0.800000011920929);
    r1.z = saturate((r1.z * 5.000000476837158));
    r1.w = (r1.z * -2.0 + 3.0);
    r1.z = (r1.z * r1.z);
    r2.x = (r1.z * r1.w);
    r1.y = (r1.w * r1.z + r1.y);
    r1.x = (r3.x * r2.x + r1.x);
    r0.yzw = float3((r0.y * 2.0 + -1.0), (r0.z * 2.0 + -1.0), (r0.w * 2.0 + -1.0));
    r0.y = ((r2.y * r0.y) + (r2.z * r0.z) + (r2.w * r0.w));
    r0.y = (r0.y + -0.800000011920929);
    r0.y = saturate((r0.y * 5.000000476837158));
    r0.z = (r0.y * -2.0 + 3.0);
    r0.y = (r0.y * r0.y);
    r0.w = (r0.y * r0.z);
    r0.y = (r0.z * r0.y + r1.y);
    r0.y = (r0.y + 1.0);
    r0.x = (r0.x * r0.w + r1.x);
    r0.xyz = float3((r0.x / r0.y), (r0.x / r0.y), (r0.x / r0.y));
    r0.w = 0.0;
    o.s0.xyzw = float4(r0.w, r0.w, r0.w, r0.z);
    o.s1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    return o;
}

            ENDCG
        }

        // 8: Debug visualization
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
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_TexelSize;
float _Downsample;
Texture2D _OcclusionTexture;
SamplerState sampler__OcclusionTexture;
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
    r0.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    r0.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.xy = float2(r0.z, r0.w);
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, _Downsample, 0.0);
    r0.xy = float2((cb0[2].x / cb0[7].z), (cb0[2].y / cb0[7].z));
    r1.xy = float2((-(r0.x) + i.f_TEXCOORD2.x), (-(r0.y) + i.f_TEXCOORD2.y));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.yzw = float3((r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0), (r1.w * 2.0 + -1.0));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yzw = float3((r2.y * 2.0 + -1.0), (r2.z * 2.0 + -1.0), (r2.w * 2.0 + -1.0));
    r1.y = ((r2.y * r1.y) + (r2.z * r1.z) + (r2.w * r1.w));
    r1.y = (r1.y + -0.800000011920929);
    r1.y = saturate((r1.y * 5.000000476837158));
    r1.z = (r1.y * -2.0 + 3.0);
    r1.y = (r1.y * r1.y);
    r1.y = (r1.y * r1.z);
    r1.x = (r1.x * r1.y + r2.x);
    r0.zw = float2(-(r0.y), -(r0.x));
    r3.xyzw = float4((r0.x + i.f_TEXCOORD2.x), (r0.z + i.f_TEXCOORD2.y), (r0.w + i.f_TEXCOORD2.x), (r0.y + i.f_TEXCOORD2.y));
    r0.xy = float2((r0.x + i.f_TEXCOORD2.x), (r0.y + i.f_TEXCOORD2.y));
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _OcclusionTexture.Sample(sampler__OcclusionTexture, float2(r3.z, r3.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.yzw = float3((r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0), (r4.w * 2.0 + -1.0));
    r1.z = ((r2.y * r4.y) + (r2.z * r4.z) + (r2.w * r4.w));
    r1.z = (r1.z + -0.800000011920929);
    r1.z = saturate((r1.z * 5.000000476837158));
    r1.w = (r1.z * -2.0 + 3.0);
    r1.z = (r1.z * r1.z);
    r2.x = (r1.z * r1.w);
    r1.y = (r1.w * r1.z + r1.y);
    r1.x = (r4.x * r2.x + r1.x);
    r3.yzw = float3((r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0), (r3.w * 2.0 + -1.0));
    r1.z = ((r2.y * r3.y) + (r2.z * r3.z) + (r2.w * r3.w));
    r1.z = (r1.z + -0.800000011920929);
    r1.z = saturate((r1.z * 5.000000476837158));
    r1.w = (r1.z * -2.0 + 3.0);
    r1.z = (r1.z * r1.z);
    r2.x = (r1.z * r1.w);
    r1.y = (r1.w * r1.z + r1.y);
    r1.x = (r3.x * r2.x + r1.x);
    r0.yzw = float3((r0.y * 2.0 + -1.0), (r0.z * 2.0 + -1.0), (r0.w * 2.0 + -1.0));
    r0.y = ((r2.y * r0.y) + (r2.z * r0.z) + (r2.w * r0.w));
    r0.y = (r0.y + -0.800000011920929);
    r0.y = saturate((r0.y * 5.000000476837158));
    r0.z = (r0.y * -2.0 + 3.0);
    r0.y = (r0.y * r0.y);
    r0.w = (r0.y * r0.z);
    r0.y = (r0.z * r0.y + r1.y);
    r0.y = (r0.y + 1.0);
    r0.x = (r0.x * r0.w + r1.x);
    r0.x = (r0.x / r0.y);
    o0.xyz = float3((-(r0.x) + 1.0), (-(r0.x) + 1.0), (-(r0.x) + 1.0));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }
    }
}
