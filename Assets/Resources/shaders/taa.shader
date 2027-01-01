Shader "Hidden/Post FX/Temporal Anti-aliasing"
{
    Properties
    {
        _MainTex("", 2D) = "black"
    }

    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        // Perspective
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
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
};
float4 _MainTex_TexelSize;
float4 _CameraDepthTexture_TexelSize;
float2 _Jitter;
float4 _SharpenParameters;
float4 _FinalBlendParameters;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _HistoryTex;
SamplerState sampler__HistoryTex;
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
    o.f_TEXCOORD0.y = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD0.xzw = float3(v.a1.x, v.a1.x, v.a1.y);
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
    float4 r5 = 0.0;
    float4 cb0[9];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_CameraDepthTexture_TexelSize.x, _CameraDepthTexture_TexelSize.y, _CameraDepthTexture_TexelSize.z, _CameraDepthTexture_TexelSize.w);
    cb0[6] = float4(_Jitter.x, _Jitter.y, 0.0, 0.0);
    cb0[7] = float4(_SharpenParameters.x, _SharpenParameters.y, _SharpenParameters.z, _SharpenParameters.w);
    cb0[8] = float4(_FinalBlendParameters.x, _FinalBlendParameters.y, _FinalBlendParameters.z, _FinalBlendParameters.w);
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.yz = float2((cb0[6].x * 1.0), (cb0[6].y * -1.0));
    r0.xy = float2(((asuint(r0.x) != 0u) ? r0.y : cb0[6].x), ((asuint(r0.x) != 0u) ? r0.z : cb0[6].y));
    r0.xy = float2((-(r0.x) + i.f_TEXCOORD0.x), (-(r0.y) + i.f_TEXCOORD0.y));
    r0.zw = float2((-(cb0[2].x) * 0.5 + r0.x), (-(cb0[2].y) * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r1.xyz = float3(_smp.x, _smp.y, _smp.z);
    r0.z = max(r1.z, r1.y);
    r0.z = max(r0.z, r1.x);
    r0.z = (r0.z + 1.0);
    r0.z = (1.0 / r0.z);
    r2.xyz = float3((r0.z * r1.x), (r0.z * r1.y), (r0.z * r1.z));
    r0.zw = float2((cb0[2].x * 0.5 + r0.x), (cb0[2].y * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r3.xyz = float3(_smp.x, _smp.y, _smp.z);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyz = float3(_smp.x, _smp.y, _smp.z);
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r4.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.xyz = float3((r0.x + r1.x), (r0.y + r1.y), (r0.z + r1.z));
    r1.xyz = float3(min(r2.x, r4.x), min(r2.y, r4.y), min(r2.z, r4.z));
    r2.xyz = float3(max(r2.x, r4.x), max(r2.y, r4.y), max(r2.z, r4.z));
    r4.xyz = float3((r3.x + r3.x), (r3.y + r3.y), (r3.z + r3.z));
    r0.xyz = float3((r0.x * 4.0 + -(r4.x)), (r0.y * 4.0 + -(r4.y)), (r0.z * 4.0 + -(r4.z)));
    r4.xyz = float3((-(r0.x) * 0.16666699945926666 + r3.x), (-(r0.y) * 0.16666699945926666 + r3.y), (-(r0.z) * 0.16666699945926666 + r3.z));
    r4.xyz = float3((r4.x * cb0[7].x), (r4.y * cb0[7].x), (r4.z * cb0[7].x));
    r3.xyz = float3((r4.x * 2.7182819843292236 + r3.x), (r4.y * 2.7182819843292236 + r3.y), (r4.z * 2.7182819843292236 + r3.z));
    r3.xyz = float3(max(r3.x, 0.0), max(r3.y, 0.0), max(r3.z, 0.0));
    r0.xyz = float3((r0.x + r3.x), (r0.y + r3.y), (r0.z + r3.z));
    r0.xyz = float3((r0.x * 0.14285700023174286), (r0.y * 0.14285700023174286), (r0.z * 0.14285700023174286));
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.x = ((r0.x * 0.03968191519379616) + (r0.y * 0.45802178978919983) + (r0.z * 0.006096539553254843));
    r0.y = max(r3.z, r3.y);
    r0.y = max(r0.y, r3.x);
    r0.y = (r0.y + 1.0);
    r0.y = (1.0 / r0.y);
    r3.xyz = float3((r0.y * r3.x), (r0.y * r3.y), (r0.y * r3.z));
    r0.y = ((r3.x * 0.03968191519379616) + (r3.y * 0.45802178978919983) + (r3.z * 0.006096539553254843));
    r0.x = (-(r0.y) + r0.x);
    r0.yzw = float3((-abs(r0.x) * 4.0 + r1.x), (-abs(r0.x) * 4.0 + r1.y), (-abs(r0.x) * 4.0 + r1.z));
    r1.xyz = float3((abs(r0.x) * 4.0 + r2.x), (abs(r0.x) * 4.0 + r2.y), (abs(r0.x) * 4.0 + r2.z));
    r2.xyz = float3((-(r0.y) + r1.x), (-(r0.z) + r1.y), (-(r0.w) + r1.z));
    r0.xyz = float3((r0.y + r1.x), (r0.z + r1.y), (r0.w + r1.z));
    r0.xyz = float3((r0.x * 0.5), (r0.y * 0.5), (r0.z * 0.5));
    r1.xyz = float3((r2.x * 0.5), (r2.y * 0.5), (r2.z * 0.5));
    r2.xy = float2((i.f_TEXCOORD0.z + -(cb0[5].x)), (i.f_TEXCOORD0.w + -(cb0[5].y)));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r2.x, r2.y));
    r2.z = _smp.x;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.z, i.f_TEXCOORD0.w));
    r4.z = _smp.x;
    r1.w = asfloat((((r2.z) >= (r4.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r2.xy = float2(-1.0, -1.0);
    r4.xy = float2(0.0, 0.0);
    r2.xyz = float3((r2.x + -(r4.y)), (r2.y + -(r4.y)), (r2.z + -(r4.z)));
    r2.xyz = float3((r1.w * r2.x + r4.x), (r1.w * r2.y + r4.y), (r1.w * r2.z + r4.z));
    r4.xy = float2(1.0, -1.0);
    r5.xyzw = float4((cb0[5].x * 1.0 + i.f_TEXCOORD0.z), (cb0[5].y * -1.0 + i.f_TEXCOORD0.w), (cb0[5].x * -1.0 + i.f_TEXCOORD0.z), (cb0[5].y * 1.0 + i.f_TEXCOORD0.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r5.x, r5.y));
    r4.z = _smp.x;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r5.z, r5.w));
    r5.z = _smp.x;
    r1.w = asfloat((((r4.z) >= (r2.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r4.xyz = float3((-(r2.y) + r4.x), (-(r2.y) + r4.y), (-(r2.z) + r4.z));
    r2.xyz = float3((r1.w * r4.x + r2.x), (r1.w * r4.y + r2.y), (r1.w * r4.z + r2.z));
    r5.xyw = float3(-1.0, 1.0, 0.0);
    r1.w = asfloat((((r5.z) >= (r2.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r4.xyz = float3((-(r2.x) + r5.x), (-(r2.y) + r5.y), (-(r2.z) + r5.z));
    r2.xyz = float3((r1.w * r4.x + r2.x), (r1.w * r4.y + r2.y), (r1.w * r4.z + r2.z));
    r4.xy = float2((i.f_TEXCOORD0.z + cb0[5].x), (i.f_TEXCOORD0.w + cb0[5].y));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r4.x, r4.y));
    r1.w = _smp.x;
    r1.w = asfloat((((r1.w) >= (r2.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r2.zw = float2((-(r2.x) + 1.0), (-(r2.y) + 1.0));
    r2.xy = float2((r1.w * r2.z + r2.x), (r1.w * r2.w + r2.y));
    r2.xy = float2((r2.x * cb0[5].x + i.f_TEXCOORD0.z), (r2.y * cb0[5].y + i.f_TEXCOORD0.w));
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(r2.x, r2.y));
    r2.xy = float2(_smp.x, _smp.y);
    r2.zw = float2((-(r2.x) + i.f_TEXCOORD0.z), (-(r2.y) + i.f_TEXCOORD0.w));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r1.w = sqrt(r1.w);
    _smp = _HistoryTex.Sample(sampler__HistoryTex, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.x = max(r2.z, r2.y);
    r4.x = max(r2.x, r4.x);
    r4.x = (r4.x + 1.0);
    r4.x = (1.0 / r4.x);
    r5.xyz = float3((r2.x * r4.x + -(r0.x)), (r2.y * r4.x + -(r0.y)), (r2.z * r4.x + -(r0.z)));
    r4.xyz = float3((r2.x * r4.x), (r2.y * r4.x), (r2.z * r4.x));
    r0.w = r2.w;
    r1.xyz = float3((r5.x / r1.x), (r5.y / r1.y), (r5.z / r1.z));
    r1.y = max(abs(r1.z), abs(r1.y));
    r1.x = max(r1.y, abs(r1.x));
    r2.xyzw = float4((r5.x / r1.x), (r5.y / r1.x), (r5.z / r1.x), (r5.w / r1.x));
    r1.x = asfloat((((1.0) < (r1.x)) ? 0xFFFFFFFFu : 0u));
    r2.xyzw = float4((r0.x + r2.x), (r0.y + r2.y), (r0.z + r2.z), (r0.w + r2.w));
    r4.w = r0.w;
    r0.xyzw = float4(((asuint(r1.x) != 0u) ? r2.x : r4.x), ((asuint(r1.x) != 0u) ? r2.y : r4.y), ((asuint(r1.x) != 0u) ? r2.z : r4.z), ((asuint(r1.x) != 0u) ? r2.w : r4.w));
    r1.x = (-(cb0[2].z) * 0.0020000000949949026 + r1.w);
    r1.y = (r1.w * cb0[8].z);
    r1.z = (cb0[2].z * 0.001500000013038516);
    r1.z = (1.0 / r1.z);
    r1.x = saturate((r1.z * r1.x));
    r1.z = (r1.x * -2.0 + 3.0);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * r1.z);
    r3.w = min(r1.x, 1.0);
    r0.xyzw = float4((r0.x + -(r3.x)), (r0.y + -(r3.y)), (r0.z + -(r3.z)), (r0.w + -(r3.w)));
    r1.x = (-(cb0[8].x) + cb0[8].y);
    r1.x = (r1.y * r1.x + cb0[8].x);
    r1.x = max(r1.x, cb0[8].y);
    r1.x = min(r1.x, cb0[8].x);
    r0.xyzw = float4((r1.x * r0.x + r3.x), (r1.x * r0.y + r3.y), (r1.x * r0.z + r3.z), (r1.x * r0.w + r3.w));
    r1.x = max(r0.z, r0.y);
    r1.x = max(r0.x, r1.x);
    r1.x = (-(r1.x) + 1.0);
    r1.x = (1.0 / r1.x);
    r0.xyz = float3((r0.x * r1.x), (r0.y * r1.x), (r0.z * r1.x));
    o.s1.xyz = float3(r0.x, r0.y, r0.z);
    o.s0.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.s1.w = (r0.w * 0.8500000238418579);
    return o;
}

            ENDCG
        }

        // Ortho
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
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
};
float4 _MainTex_TexelSize;
float2 _Jitter;
float4 _SharpenParameters;
float4 _FinalBlendParameters;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _HistoryTex;
SamplerState sampler__HistoryTex;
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
    o.f_TEXCOORD0.y = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD0.xzw = float3(v.a1.x, v.a1.x, v.a1.y);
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
    float4 r5 = 0.0;
    float4 cb0[9];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_Jitter.x, _Jitter.y, 0.0, 0.0);
    cb0[7] = float4(_SharpenParameters.x, _SharpenParameters.y, _SharpenParameters.z, _SharpenParameters.w);
    cb0[8] = float4(_FinalBlendParameters.x, _FinalBlendParameters.y, _FinalBlendParameters.z, _FinalBlendParameters.w);
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.yz = float2((cb0[6].x * 1.0), (cb0[6].y * -1.0));
    r0.xy = float2(((asuint(r0.x) != 0u) ? r0.y : cb0[6].x), ((asuint(r0.x) != 0u) ? r0.z : cb0[6].y));
    r0.xy = float2((-(r0.x) + i.f_TEXCOORD0.x), (-(r0.y) + i.f_TEXCOORD0.y));
    r0.zw = float2((-(cb0[2].x) * 0.5 + r0.x), (-(cb0[2].y) * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r1.xyz = float3(_smp.x, _smp.y, _smp.z);
    r0.z = max(r1.z, r1.y);
    r0.z = max(r0.z, r1.x);
    r0.z = (r0.z + 1.0);
    r0.z = (1.0 / r0.z);
    r2.xyz = float3((r0.z * r1.x), (r0.z * r1.y), (r0.z * r1.z));
    r0.zw = float2((cb0[2].x * 0.5 + r0.x), (cb0[2].y * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r3.xyz = float3(_smp.x, _smp.y, _smp.z);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyz = float3(_smp.x, _smp.y, _smp.z);
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r4.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.xyz = float3((r0.x + r1.x), (r0.y + r1.y), (r0.z + r1.z));
    r1.xyz = float3(min(r2.x, r4.x), min(r2.y, r4.y), min(r2.z, r4.z));
    r2.xyz = float3(max(r2.x, r4.x), max(r2.y, r4.y), max(r2.z, r4.z));
    r4.xyz = float3((r3.x + r3.x), (r3.y + r3.y), (r3.z + r3.z));
    r0.xyz = float3((r0.x * 4.0 + -(r4.x)), (r0.y * 4.0 + -(r4.y)), (r0.z * 4.0 + -(r4.z)));
    r4.xyz = float3((-(r0.x) * 0.16666699945926666 + r3.x), (-(r0.y) * 0.16666699945926666 + r3.y), (-(r0.z) * 0.16666699945926666 + r3.z));
    r4.xyz = float3((r4.x * cb0[7].x), (r4.y * cb0[7].x), (r4.z * cb0[7].x));
    r3.xyz = float3((r4.x * 2.7182819843292236 + r3.x), (r4.y * 2.7182819843292236 + r3.y), (r4.z * 2.7182819843292236 + r3.z));
    r3.xyz = float3(max(r3.x, 0.0), max(r3.y, 0.0), max(r3.z, 0.0));
    r0.xyz = float3((r0.x + r3.x), (r0.y + r3.y), (r0.z + r3.z));
    r0.xyz = float3((r0.x * 0.14285700023174286), (r0.y * 0.14285700023174286), (r0.z * 0.14285700023174286));
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.x = ((r0.x * 0.03968191519379616) + (r0.y * 0.45802178978919983) + (r0.z * 0.006096539553254843));
    r0.y = max(r3.z, r3.y);
    r0.y = max(r0.y, r3.x);
    r0.y = (r0.y + 1.0);
    r0.y = (1.0 / r0.y);
    r3.xyz = float3((r0.y * r3.x), (r0.y * r3.y), (r0.y * r3.z));
    r0.y = ((r3.x * 0.03968191519379616) + (r3.y * 0.45802178978919983) + (r3.z * 0.006096539553254843));
    r0.x = (-(r0.y) + r0.x);
    r0.yzw = float3((-abs(r0.x) * 4.0 + r1.x), (-abs(r0.x) * 4.0 + r1.y), (-abs(r0.x) * 4.0 + r1.z));
    r1.xyz = float3((abs(r0.x) * 4.0 + r2.x), (abs(r0.x) * 4.0 + r2.y), (abs(r0.x) * 4.0 + r2.z));
    r2.xyz = float3((r0.y + r1.x), (r0.z + r1.y), (r0.w + r1.z));
    r0.xyz = float3((-(r0.y) + r1.x), (-(r0.z) + r1.y), (-(r0.w) + r1.z));
    r0.xyz = float3((r0.x * 0.5), (r0.y * 0.5), (r0.z * 0.5));
    r1.xyz = float3((r2.x * 0.5), (r2.y * 0.5), (r2.z * 0.5));
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(i.f_TEXCOORD0.z, i.f_TEXCOORD0.w));
    r2.xy = float2(_smp.x, _smp.y);
    r2.zw = float2((-(r2.x) + i.f_TEXCOORD0.z), (-(r2.y) + i.f_TEXCOORD0.w));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r0.w = sqrt(r0.w);
    _smp = _HistoryTex.Sample(sampler__HistoryTex, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.x = max(r2.z, r2.y);
    r4.x = max(r2.x, r4.x);
    r4.x = (r4.x + 1.0);
    r4.x = (1.0 / r4.x);
    r5.xyz = float3((r2.x * r4.x + -(r1.x)), (r2.y * r4.x + -(r1.y)), (r2.z * r4.x + -(r1.z)));
    r4.xyz = float3((r2.x * r4.x), (r2.y * r4.x), (r2.z * r4.x));
    r1.w = r2.w;
    r0.xyz = float3((r5.x / r0.x), (r5.y / r0.y), (r5.z / r0.z));
    r0.y = max(abs(r0.z), abs(r0.y));
    r0.x = max(r0.y, abs(r0.x));
    r5.w = 0.0;
    r2.xyzw = float4((r5.x / r0.x), (r5.y / r0.x), (r5.z / r0.x), (r5.w / r0.x));
    r0.x = asfloat((((1.0) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    r2.xyzw = float4((r1.x + r2.x), (r1.y + r2.y), (r1.z + r2.z), (r1.w + r2.w));
    r4.w = r1.w;
    r1.xyzw = float4(((asuint(r0.x) != 0u) ? r2.x : r4.x), ((asuint(r0.x) != 0u) ? r2.y : r4.y), ((asuint(r0.x) != 0u) ? r2.z : r4.z), ((asuint(r0.x) != 0u) ? r2.w : r4.w));
    r0.x = (-(cb0[2].z) * 0.0020000000949949026 + r0.w);
    r0.y = (r0.w * cb0[8].z);
    r0.z = (cb0[2].z * 0.001500000013038516);
    r0.z = (1.0 / r0.z);
    r0.x = saturate((r0.z * r0.x));
    r0.z = (r0.x * -2.0 + 3.0);
    r0.x = (r0.x * r0.x);
    r0.x = (r0.x * r0.z);
    r3.w = min(r0.x, 1.0);
    r1.xyzw = float4((r1.x + -(r3.x)), (r1.y + -(r3.y)), (r1.z + -(r3.z)), (r1.w + -(r3.w)));
    r0.x = (-(cb0[8].x) + cb0[8].y);
    r0.x = (r0.y * r0.x + cb0[8].x);
    r0.x = max(r0.x, cb0[8].y);
    r0.x = min(r0.x, cb0[8].x);
    r0.xyzw = float4((r0.x * r1.x + r3.x), (r0.x * r1.y + r3.y), (r0.x * r1.z + r3.z), (r0.x * r1.w + r3.w));
    r1.x = max(r0.z, r0.y);
    r1.x = max(r0.x, r1.x);
    r1.x = (-(r1.x) + 1.0);
    r1.x = (1.0 / r1.x);
    r0.xyz = float3((r0.x * r1.x), (r0.y * r1.x), (r0.z * r1.x));
    o.s1.xyz = float3(r0.x, r0.y, r0.z);
    o.s0.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.s1.w = (r0.w * 0.8500000238418579);
    return o;
}

            ENDCG
        }

        // Alpha Clear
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
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyz = float3(_smp.x, _smp.y, _smp.z);
    o0.xyz = float3(r0.x, r0.y, r0.z);
    o0.w = 0.0;
    return o0;
}

            ENDCG
        }
    }

    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        // Perspective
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
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
};
float4 _MainTex_TexelSize;
float4 _CameraDepthTexture_TexelSize;
float2 _Jitter;
float4 _SharpenParameters;
float4 _FinalBlendParameters;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _HistoryTex;
SamplerState sampler__HistoryTex;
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
    o.f_TEXCOORD0.y = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD0.xzw = float3(v.a1.x, v.a1.x, v.a1.y);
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
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 cb0[9];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_CameraDepthTexture_TexelSize.x, _CameraDepthTexture_TexelSize.y, _CameraDepthTexture_TexelSize.z, _CameraDepthTexture_TexelSize.w);
    cb0[6] = float4(_Jitter.x, _Jitter.y, 0.0, 0.0);
    cb0[7] = float4(_SharpenParameters.x, _SharpenParameters.y, _SharpenParameters.z, _SharpenParameters.w);
    cb0[8] = float4(_FinalBlendParameters.x, _FinalBlendParameters.y, _FinalBlendParameters.z, _FinalBlendParameters.w);
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.yz = float2((cb0[6].x * 1.0), (cb0[6].y * -1.0));
    r0.xy = float2(((asuint(r0.x) != 0u) ? r0.y : cb0[6].x), ((asuint(r0.x) != 0u) ? r0.z : cb0[6].y));
    r0.xy = float2((-(r0.x) + i.f_TEXCOORD0.x), (-(r0.y) + i.f_TEXCOORD0.y));
    r0.zw = float2((-(cb0[2].x) * 0.5 + r0.x), (-(cb0[2].y) * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = max(r1.z, r1.y);
    r0.z = max(r0.z, r1.x);
    r0.z = (r0.z + 1.0);
    r0.z = (1.0 / r0.z);
    r2.xyz = float3((r0.z * r1.x), (r0.z * r1.y), (r0.z * r1.z));
    r0.zw = float2((cb0[2].x * 0.5 + r0.x), (cb0[2].y * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r4.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.xyz = float3((r0.x + r1.x), (r0.y + r1.y), (r0.z + r1.z));
    r1.xyz = float3(min(r2.x, r4.x), min(r2.y, r4.y), min(r2.z, r4.z));
    r2.xyz = float3(max(r2.x, r4.x), max(r2.y, r4.y), max(r2.z, r4.z));
    r4.xyz = float3((r3.x + r3.x), (r3.y + r3.y), (r3.z + r3.z));
    r0.xyz = float3((r0.x * 4.0 + -(r4.x)), (r0.y * 4.0 + -(r4.y)), (r0.z * 4.0 + -(r4.z)));
    r4.xyz = float3((-(r0.x) * 0.16666699945926666 + r3.x), (-(r0.y) * 0.16666699945926666 + r3.y), (-(r0.z) * 0.16666699945926666 + r3.z));
    r4.xyz = float3((r4.x * cb0[7].x), (r4.y * cb0[7].x), (r4.z * cb0[7].x));
    r3.xyz = float3((r4.x * 2.7182819843292236 + r3.x), (r4.y * 2.7182819843292236 + r3.y), (r4.z * 2.7182819843292236 + r3.z));
    r3.xyz = float3(max(r3.x, 0.0), max(r3.y, 0.0), max(r3.z, 0.0));
    r0.xyz = float3((r0.x + r3.x), (r0.y + r3.y), (r0.z + r3.z));
    r0.xyz = float3((r0.x * 0.14285700023174286), (r0.y * 0.14285700023174286), (r0.z * 0.14285700023174286));
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.x = ((r0.x * 0.03968191519379616) + (r0.y * 0.45802178978919983) + (r0.z * 0.006096539553254843));
    r0.y = max(r3.z, r3.y);
    r0.y = max(r0.y, r3.x);
    r0.y = (r0.y + 1.0);
    r0.y = (1.0 / r0.y);
    r3.xyz = float3((r0.y * r3.x), (r0.y * r3.y), (r0.y * r3.z));
    r0.y = ((r3.x * 0.03968191519379616) + (r3.y * 0.45802178978919983) + (r3.z * 0.006096539553254843));
    r0.x = (-(r0.y) + r0.x);
    r0.yzw = float3((-abs(r0.x) * 4.0 + r1.x), (-abs(r0.x) * 4.0 + r1.y), (-abs(r0.x) * 4.0 + r1.z));
    r1.xyz = float3((abs(r0.x) * 4.0 + r2.x), (abs(r0.x) * 4.0 + r2.y), (abs(r0.x) * 4.0 + r2.z));
    r2.xyz = float3((-(r0.y) + r1.x), (-(r0.z) + r1.y), (-(r0.w) + r1.z));
    r0.xyz = float3((r0.y + r1.x), (r0.z + r1.y), (r0.w + r1.z));
    r0.xyz = float3((r0.x * 0.5), (r0.y * 0.5), (r0.z * 0.5));
    r1.xyz = float3((r2.x * 0.5), (r2.y * 0.5), (r2.z * 0.5));
    r2.xy = float2((i.f_TEXCOORD0.z + -(cb0[5].x)), (i.f_TEXCOORD0.w + -(cb0[5].y)));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r2.x, r2.y));
    r2.xyzw = float4(_smp.y, _smp.z, _smp.x, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.z, i.f_TEXCOORD0.w));
    r4.xyzw = float4(_smp.y, _smp.z, _smp.x, _smp.w);
    r1.w = asfloat((((r2.z) >= (r4.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r2.xy = float2(-1.0, -1.0);
    r4.xy = float2(0.0, 0.0);
    r2.xyz = float3((r2.x + -(r4.y)), (r2.y + -(r4.y)), (r2.z + -(r4.z)));
    r2.xyz = float3((r1.w * r2.x + r4.x), (r1.w * r2.y + r4.y), (r1.w * r2.z + r4.z));
    r4.xy = float2(1.0, -1.0);
    r5.xyzw = float4((cb0[5].x * 1.0 + i.f_TEXCOORD0.z), (cb0[5].y * -1.0 + i.f_TEXCOORD0.w), (cb0[5].x * -1.0 + i.f_TEXCOORD0.z), (cb0[5].y * 1.0 + i.f_TEXCOORD0.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r5.x, r5.y));
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r5.z, r5.w));
    r5.xyzw = float4(_smp.y, _smp.z, _smp.x, _smp.w);
    r4.z = r6.x;
    r1.w = asfloat((((r6.x) >= (r2.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r4.xyz = float3((-(r2.y) + r4.x), (-(r2.y) + r4.y), (-(r2.z) + r4.z));
    r2.xyz = float3((r1.w * r4.x + r2.x), (r1.w * r4.y + r2.y), (r1.w * r4.z + r2.z));
    r5.xyw = float3(-1.0, 1.0, 0.0);
    r1.w = asfloat((((r5.z) >= (r2.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r4.xyz = float3((-(r2.x) + r5.x), (-(r2.y) + r5.y), (-(r2.z) + r5.z));
    r2.xyz = float3((r1.w * r4.x + r2.x), (r1.w * r4.y + r2.y), (r1.w * r4.z + r2.z));
    r4.xy = float2((i.f_TEXCOORD0.z + cb0[5].x), (i.f_TEXCOORD0.w + cb0[5].y));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r4.x, r4.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = asfloat((((r4.x) >= (r2.z)) ? 0xFFFFFFFFu : 0u));
    r1.w = asfloat((asuint(r1.w) & asuint(1.0)));
    r2.zw = float2((-(r2.x) + 1.0), (-(r2.y) + 1.0));
    r2.xy = float2((r1.w * r2.z + r2.x), (r1.w * r2.w + r2.y));
    r2.xy = float2((r2.x * cb0[5].x + i.f_TEXCOORD0.z), (r2.y * cb0[5].y + i.f_TEXCOORD0.w));
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(r2.x, r2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.zw = float2((-(r2.x) + i.f_TEXCOORD0.z), (-(r2.y) + i.f_TEXCOORD0.w));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r1.w = sqrt(r1.w);
    _smp = _HistoryTex.Sample(sampler__HistoryTex, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.x = max(r2.z, r2.y);
    r4.x = max(r2.x, r4.x);
    r4.x = (r4.x + 1.0);
    r4.x = (1.0 / r4.x);
    r5.xyz = float3((r2.x * r4.x + -(r0.x)), (r2.y * r4.x + -(r0.y)), (r2.z * r4.x + -(r0.z)));
    r4.xyz = float3((r2.x * r4.x), (r2.y * r4.x), (r2.z * r4.x));
    r0.w = r2.w;
    r1.xyz = float3((r5.x / r1.x), (r5.y / r1.y), (r5.z / r1.z));
    r1.y = max(abs(r1.z), abs(r1.y));
    r1.x = max(r1.y, abs(r1.x));
    r2.xyzw = float4((r5.x / r1.x), (r5.y / r1.x), (r5.z / r1.x), (r5.w / r1.x));
    r1.x = asfloat((((1.0) < (r1.x)) ? 0xFFFFFFFFu : 0u));
    r2.xyzw = float4((r0.x + r2.x), (r0.y + r2.y), (r0.z + r2.z), (r0.w + r2.w));
    r4.w = r0.w;
    r0.xyzw = float4(((asuint(r1.x) != 0u) ? r2.x : r4.x), ((asuint(r1.x) != 0u) ? r2.y : r4.y), ((asuint(r1.x) != 0u) ? r2.z : r4.z), ((asuint(r1.x) != 0u) ? r2.w : r4.w));
    r1.x = (-(cb0[2].z) * 0.0020000000949949026 + r1.w);
    r1.y = (r1.w * cb0[8].z);
    r1.z = (cb0[2].z * 0.001500000013038516);
    r1.z = (1.0 / r1.z);
    r1.x = saturate((r1.z * r1.x));
    r1.z = (r1.x * -2.0 + 3.0);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * r1.z);
    r3.w = min(r1.x, 1.0);
    r0.xyzw = float4((r0.x + -(r3.x)), (r0.y + -(r3.y)), (r0.z + -(r3.z)), (r0.w + -(r3.w)));
    r1.x = (-(cb0[8].x) + cb0[8].y);
    r1.x = (r1.y * r1.x + cb0[8].x);
    r1.x = max(r1.x, cb0[8].y);
    r1.x = min(r1.x, cb0[8].x);
    r0.xyzw = float4((r1.x * r0.x + r3.x), (r1.x * r0.y + r3.y), (r1.x * r0.z + r3.z), (r1.x * r0.w + r3.w));
    r1.x = max(r0.z, r0.y);
    r1.x = max(r0.x, r1.x);
    r1.x = (-(r1.x) + 1.0);
    r1.x = (1.0 / r1.x);
    r0.xyz = float3((r0.x * r1.x), (r0.y * r1.x), (r0.z * r1.x));
    o.s1.xyz = float3(r0.x, r0.y, r0.z);
    o.s0.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.s1.w = (r0.w * 0.8500000238418579);
    return o;
}

            ENDCG
        }

        // Ortho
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
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
};
float4 _MainTex_TexelSize;
float2 _Jitter;
float4 _SharpenParameters;
float4 _FinalBlendParameters;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _HistoryTex;
SamplerState sampler__HistoryTex;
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
    o.f_TEXCOORD0.y = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD0.xzw = float3(v.a1.x, v.a1.x, v.a1.y);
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
    float4 r5 = 0.0;
    float4 cb0[9];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_Jitter.x, _Jitter.y, 0.0, 0.0);
    cb0[7] = float4(_SharpenParameters.x, _SharpenParameters.y, _SharpenParameters.z, _SharpenParameters.w);
    cb0[8] = float4(_FinalBlendParameters.x, _FinalBlendParameters.y, _FinalBlendParameters.z, _FinalBlendParameters.w);
    r0.x = asfloat((((cb0[2].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.yz = float2((cb0[6].x * 1.0), (cb0[6].y * -1.0));
    r0.xy = float2(((asuint(r0.x) != 0u) ? r0.y : cb0[6].x), ((asuint(r0.x) != 0u) ? r0.z : cb0[6].y));
    r0.xy = float2((-(r0.x) + i.f_TEXCOORD0.x), (-(r0.y) + i.f_TEXCOORD0.y));
    r0.zw = float2((-(cb0[2].x) * 0.5 + r0.x), (-(cb0[2].y) * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = max(r1.z, r1.y);
    r0.z = max(r0.z, r1.x);
    r0.z = (r0.z + 1.0);
    r0.z = (1.0 / r0.z);
    r2.xyz = float3((r0.z * r1.x), (r0.z * r1.y), (r0.z * r1.z));
    r0.zw = float2((cb0[2].x * 0.5 + r0.x), (cb0[2].y * 0.5 + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r4.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.xyz = float3((r0.x + r1.x), (r0.y + r1.y), (r0.z + r1.z));
    r1.xyz = float3(min(r2.x, r4.x), min(r2.y, r4.y), min(r2.z, r4.z));
    r2.xyz = float3(max(r2.x, r4.x), max(r2.y, r4.y), max(r2.z, r4.z));
    r4.xyz = float3((r3.x + r3.x), (r3.y + r3.y), (r3.z + r3.z));
    r0.xyz = float3((r0.x * 4.0 + -(r4.x)), (r0.y * 4.0 + -(r4.y)), (r0.z * 4.0 + -(r4.z)));
    r4.xyz = float3((-(r0.x) * 0.16666699945926666 + r3.x), (-(r0.y) * 0.16666699945926666 + r3.y), (-(r0.z) * 0.16666699945926666 + r3.z));
    r4.xyz = float3((r4.x * cb0[7].x), (r4.y * cb0[7].x), (r4.z * cb0[7].x));
    r3.xyz = float3((r4.x * 2.7182819843292236 + r3.x), (r4.y * 2.7182819843292236 + r3.y), (r4.z * 2.7182819843292236 + r3.z));
    r3.xyz = float3(max(r3.x, 0.0), max(r3.y, 0.0), max(r3.z, 0.0));
    r0.xyz = float3((r0.x + r3.x), (r0.y + r3.y), (r0.z + r3.z));
    r0.xyz = float3((r0.x * 0.14285700023174286), (r0.y * 0.14285700023174286), (r0.z * 0.14285700023174286));
    r0.w = max(r0.z, r0.y);
    r0.w = max(r0.w, r0.x);
    r0.w = (r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.x = ((r0.x * 0.03968191519379616) + (r0.y * 0.45802178978919983) + (r0.z * 0.006096539553254843));
    r0.y = max(r3.z, r3.y);
    r0.y = max(r0.y, r3.x);
    r0.y = (r0.y + 1.0);
    r0.y = (1.0 / r0.y);
    r3.xyz = float3((r0.y * r3.x), (r0.y * r3.y), (r0.y * r3.z));
    r0.y = ((r3.x * 0.03968191519379616) + (r3.y * 0.45802178978919983) + (r3.z * 0.006096539553254843));
    r0.x = (-(r0.y) + r0.x);
    r0.yzw = float3((-abs(r0.x) * 4.0 + r1.x), (-abs(r0.x) * 4.0 + r1.y), (-abs(r0.x) * 4.0 + r1.z));
    r1.xyz = float3((abs(r0.x) * 4.0 + r2.x), (abs(r0.x) * 4.0 + r2.y), (abs(r0.x) * 4.0 + r2.z));
    r2.xyz = float3((r0.y + r1.x), (r0.z + r1.y), (r0.w + r1.z));
    r0.xyz = float3((-(r0.y) + r1.x), (-(r0.z) + r1.y), (-(r0.w) + r1.z));
    r0.xyz = float3((r0.x * 0.5), (r0.y * 0.5), (r0.z * 0.5));
    r1.xyz = float3((r2.x * 0.5), (r2.y * 0.5), (r2.z * 0.5));
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(i.f_TEXCOORD0.z, i.f_TEXCOORD0.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.zw = float2((-(r2.x) + i.f_TEXCOORD0.z), (-(r2.y) + i.f_TEXCOORD0.w));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r0.w = sqrt(r0.w);
    _smp = _HistoryTex.Sample(sampler__HistoryTex, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.x = max(r2.z, r2.y);
    r4.x = max(r2.x, r4.x);
    r4.x = (r4.x + 1.0);
    r4.x = (1.0 / r4.x);
    r5.xyz = float3((r2.x * r4.x + -(r1.x)), (r2.y * r4.x + -(r1.y)), (r2.z * r4.x + -(r1.z)));
    r4.xyz = float3((r2.x * r4.x), (r2.y * r4.x), (r2.z * r4.x));
    r1.w = r2.w;
    r0.xyz = float3((r5.x / r0.x), (r5.y / r0.y), (r5.z / r0.z));
    r0.y = max(abs(r0.z), abs(r0.y));
    r0.x = max(r0.y, abs(r0.x));
    r5.w = 0.0;
    r2.xyzw = float4((r5.x / r0.x), (r5.y / r0.x), (r5.z / r0.x), (r5.w / r0.x));
    r0.x = asfloat((((1.0) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    r2.xyzw = float4((r1.x + r2.x), (r1.y + r2.y), (r1.z + r2.z), (r1.w + r2.w));
    r4.w = r1.w;
    r1.xyzw = float4(((asuint(r0.x) != 0u) ? r2.x : r4.x), ((asuint(r0.x) != 0u) ? r2.y : r4.y), ((asuint(r0.x) != 0u) ? r2.z : r4.z), ((asuint(r0.x) != 0u) ? r2.w : r4.w));
    r0.x = (-(cb0[2].z) * 0.0020000000949949026 + r0.w);
    r0.y = (r0.w * cb0[8].z);
    r0.z = (cb0[2].z * 0.001500000013038516);
    r0.z = (1.0 / r0.z);
    r0.x = saturate((r0.z * r0.x));
    r0.z = (r0.x * -2.0 + 3.0);
    r0.x = (r0.x * r0.x);
    r0.x = (r0.x * r0.z);
    r3.w = min(r0.x, 1.0);
    r1.xyzw = float4((r1.x + -(r3.x)), (r1.y + -(r3.y)), (r1.z + -(r3.z)), (r1.w + -(r3.w)));
    r0.x = (-(cb0[8].x) + cb0[8].y);
    r0.x = (r0.y * r0.x + cb0[8].x);
    r0.x = max(r0.x, cb0[8].y);
    r0.x = min(r0.x, cb0[8].x);
    r0.xyzw = float4((r0.x * r1.x + r3.x), (r0.x * r1.y + r3.y), (r0.x * r1.z + r3.z), (r0.x * r1.w + r3.w));
    r1.x = max(r0.z, r0.y);
    r1.x = max(r0.x, r1.x);
    r1.x = (-(r1.x) + 1.0);
    r1.x = (1.0 / r1.x);
    r0.xyz = float3((r0.x * r1.x), (r0.y * r1.x), (r0.z * r1.x));
    o.s1.xyz = float3(r0.x, r0.y, r0.z);
    o.s0.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.s1.w = (r0.w * 0.8500000238418579);
    return o;
}

            ENDCG
        }

        // Alpha Clear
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
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyz = float3(r0.x, r0.y, r0.z);
    o0.w = 0.0;
    return o0;
}

            ENDCG
        }
    }
}
