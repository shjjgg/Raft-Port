Shader "UltimateWater/Underwater/Base IME"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
	
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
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
    r0.x = asfloat((((cb0[0].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xy = float2(_smp.x, _smp.y);
    o0.x = (-(r0.y) + r0.x);
    o0.yzw = float3(0.0, 0.0, 1.0);
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
float3 _Color;
float4x4 UNITY_MATRIX_VP_INVERSE;
float4 _LocalMapsCoords;
float4 _SurfaceOffset;
float _UnderwaterLightFadeScale;
Texture2D _UnderwaterMask;
SamplerState sampler__UnderwaterMask;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _UnderwaterAbsorptionGradient;
SamplerState sampler__UnderwaterAbsorptionGradient;
Texture2D _TotalDisplacementMap;
SamplerState sampler__TotalDisplacementMap;
Texture2D _SubsurfaceScattering;
SamplerState sampler__SubsurfaceScattering;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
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
    r0.x = asfloat((((cb0[0].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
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
    float4 cb0[19];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(_Color.x, _Color.y, _Color.z, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(UNITY_MATRIX_VP_INVERSE[0][0], UNITY_MATRIX_VP_INVERSE[1][0], UNITY_MATRIX_VP_INVERSE[2][0], UNITY_MATRIX_VP_INVERSE[3][0]);
    cb0[4] = float4(UNITY_MATRIX_VP_INVERSE[0][1], UNITY_MATRIX_VP_INVERSE[1][1], UNITY_MATRIX_VP_INVERSE[2][1], UNITY_MATRIX_VP_INVERSE[3][1]);
    cb0[5] = float4(UNITY_MATRIX_VP_INVERSE[0][2], UNITY_MATRIX_VP_INVERSE[1][2], UNITY_MATRIX_VP_INVERSE[2][2], UNITY_MATRIX_VP_INVERSE[3][2]);
    cb0[6] = float4(UNITY_MATRIX_VP_INVERSE[0][3], UNITY_MATRIX_VP_INVERSE[1][3], UNITY_MATRIX_VP_INVERSE[2][3], UNITY_MATRIX_VP_INVERSE[3][3]);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(_LocalMapsCoords.x, _LocalMapsCoords.y, _LocalMapsCoords.z, _LocalMapsCoords.w);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[13];
    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[12] = float4(0.0, 0.0, _UnderwaterLightFadeScale, 0.0);
    _smp = _UnderwaterMask.Sample(sampler__UnderwaterMask, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.x = _smp.x;
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.yzw = float3(_smp.x, _smp.y, _smp.z);
    r1.xy = float2((i.f_TEXCOORD1.z * 2.0 + -1.0), (i.f_TEXCOORD1.w * 2.0 + -1.0));
    r2.xyzw = float4((r1.y * cb0[4].x), (r1.y * cb0[4].y), (r1.y * cb0[4].z), (r1.y * cb0[4].w));
    r2.xyzw = float4((cb0[3].x * r1.x + r2.x), (cb0[3].y * r1.x + r2.y), (cb0[3].z * r1.x + r2.z), (cb0[3].w * r1.x + r2.w));
    r2.xyzw = float4((r2.x + cb0[6].x), (r2.y + cb0[6].y), (r2.z + cb0[6].z), (r2.w + cb0[6].w));
    r2.xyz = float3((r2.x / r2.w), (r2.y / r2.w), (r2.z / r2.w));
    r3.xyz = float3((r2.x + -(cb1[4].x)), (r2.y + -(cb1[4].y)), (r2.z + -(cb1[4].z)));
    r1.z = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r1.z = rsqrt(r1.z);
    r3.xyz = float3((r1.z * r3.x), (r1.z * r3.y), (r1.z * r3.z));
    r3.xyz = float3((r3.x * 3.0), (r3.y * -3.0), (r3.z * 3.0));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.z = _smp.x;
    r1.z = (cb1[7].z * r1.z + cb1[7].w);
    r1.z = (1.0 / r1.z);
    r1.w = (-(r2.y) + cb0[18].y);
    r2.w = (r1.z * r3.y);
    r1.w = (r2.w * 0.5 + r1.w);
    r1.w = (r1.w * 0.0016666667070239782);
    _smp = _UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, float2(r1.w, r1.w));
    r4.xyz = float3(_smp.x, _smp.y, _smp.z);
    r2.xz = float2((r2.x + cb0[18].x), (r2.z + cb0[18].z));
    r5.xyz = float3(r2.x, r2.y, r2.z);
    r6.xyz = float3(0.0, 0.0, 0.0);
    r1.w = 0.75;
    r2.w = 0.0;
    r3.w = 0.0;
    while (true) {
        r4.w = asfloat((((asint(r3.w)) >= (asint(1.401298464324817e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.w) != 0u) break;
        r5.xyz = float3((-(r3.x) * r1.w + r5.x), (-(r3.y) * r1.w + r5.y), (-(r3.z) * r1.w + r5.z));
        r2.w = (r1.w + r2.w);
        r1.w = (r1.w * 1.5);
        r7.xy = float2((r5.x * cb0[12].z + cb0[12].x), (r5.z * cb0[12].z + cb0[12].y));
        _smp = _TotalDisplacementMap.Sample(sampler__TotalDisplacementMap, float2(r7.x, r7.y));
        r4.w = _smp.y;
        _smp = _SubsurfaceScattering.SampleLevel(sampler__SubsurfaceScattering, float2(r7.x, r7.y), 3.0);
        r7.xyz = float3(_smp.x, _smp.y, _smp.z);
        r4.w = (-(r4.w) + r5.y);
        r5.w = (r4.w * -0.0016666667070239782);
        _smp = _UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, float2(r5.w, r5.w));
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r7.xyz = float3((r7.x * r8.w), (r7.y * r8.w), (r7.z * r8.w));
        r7.xyz = float3((r1.w * r7.x), (r1.w * r7.y), (r1.w * r7.z));
        r4.w = (r4.w * cb2[12].z);
        r4.w = min(r4.w, 0.0);
        r4.w = (-(r2.w) + r4.w);
        r8.xyz = float3((r4.w * r8.x), (r4.w * r8.y), (r4.w * r8.z));
        r8.xyz = float3((r8.x * 1.4426950216293335), (r8.y * 1.4426950216293335), (r8.z * 1.4426950216293335));
        r8.xyz = float3(exp2(r8.x), exp2(r8.y), exp2(r8.z));
        r6.xyz = float3((r7.x * r8.x + r6.x), (r7.y * r8.y + r6.y), (r7.z * r8.z + r6.z));
        r3.w = asfloat((asuint(r3.w) + asuint(1.401298464324817e-45)));
    }
    r2.xyz = float3((r6.x * cb0[1].x), (r6.y * cb0[1].y), (r6.z * cb0[1].z));
    r3.xyz = float3((r1.z * -(r4.x)), (r1.z * -(r4.y)), (r1.z * -(r4.z)));
    r3.xyz = float3((r3.x * 1.4426950216293335), (r3.y * 1.4426950216293335), (r3.z * 1.4426950216293335));
    r3.xyz = float3(exp2(r3.x), exp2(r3.y), exp2(r3.z));
    r3.xyz = float3((-(r3.x) + 1.0), (-(r3.y) + 1.0), (-(r3.z) + 1.0));
    r3.xyz = float3((r0.x * r3.x), (r0.x * r3.y), (r0.x * r3.z));
    r1.w = (cb1[5].z * 0.9800000190734863);
    r1.z = asfloat((((r1.z) >= (r1.w)) ? 0xFFFFFFFFu : 0u));
    r3.xyz = float3(((asuint(r1.z) != 0u) ? r0.x : r3.x), ((asuint(r1.z) != 0u) ? r0.x : r3.y), ((asuint(r1.z) != 0u) ? r0.x : r3.z));
    r0.x = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.x = sqrt(r0.x);
    r0.x = (r0.x + 1.0);
    r0.x = (1.0 / r0.x);
    r0.x = (r0.x * 2.0 + -1.0);
    r0.x = (r0.x * r0.x);
    r1.x = ((r1.x * 23.14069175720215) + (r1.y * 2.665144205093384));
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        r1.x = _c0;
    }
    r1.x = (r1.x * 123456.0);
    r1.x = frac(r1.x);
    r0.x = (r0.x * r1.x);
    r0.x = (r0.x * 0.05000000074505806 + 1.0);
    r1.xyz = float3(saturate((r0.x * r3.x)), saturate((r0.x * r3.y)), saturate((r0.x * r3.z)));
    r2.xyz = float3((cb0[1].x * r6.x + -(r0.y)), (cb0[1].y * r6.y + -(r0.z)), (cb0[1].z * r6.z + -(r0.w)));
    o0.xyz = float3((r1.x * r2.x + r0.y), (r1.y * r2.y + r0.z), (r1.z * r2.z + r0.w));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
float _DistortionIntensity;
Texture2D _DistortionTex;
SamplerState sampler__DistortionTex;
Texture2D _UnderwaterMask;
SamplerState sampler__UnderwaterMask;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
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
    r0.x = asfloat((((cb0[0].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 cb0[1];
    cb0[0] = float4(0.0, 0.0, _DistortionIntensity, 0.0);
    _smp = _DistortionTex.Sample(sampler__DistortionTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xy = float2(_smp.x, _smp.y);
    r0.xy = float2((r0.x + -0.75), (r0.y + -0.75));
    _smp = _UnderwaterMask.Sample(sampler__UnderwaterMask, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.z = _smp.x;
    r0.xy = float2((r0.z * r0.x), (r0.z * r0.y));
    r0.xy = float2((r0.x * cb0[0].z + i.f_TEXCOORD1.x), (r0.y * cb0[0].z + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
Texture2D _UnderwaterMask2;
SamplerState sampler__UnderwaterMask2;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
    o.f_SV_Position.xyzw = float4(v.a0.x, v.a0.y, v.a0.z, v.a0.w);
    o.f_TEXCOORD1.zw = float2((-(cb0[0].x) * 2.0 + v.a1.x), (-(cb0[0].y) * 2.0 + v.a1.y));
    o.f_TEXCOORD1.xy = float2(v.a1.x, v.a1.y);
    o.f_TEXCOORD2.xy = float2((cb0[0].x * 2.0 + v.a1.x), (cb0[0].y * 2.0 + v.a1.y));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    _smp = _UnderwaterMask2.Sample(sampler__UnderwaterMask2, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.x = _smp.x;
    _smp = _UnderwaterMask2.Sample(sampler__UnderwaterMask2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.y = _smp.x;
    _smp = _UnderwaterMask2.Sample(sampler__UnderwaterMask2, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r0.z = _smp.x;
    r1.xyz = float3((r0.x * 255.0), (r0.y * 255.0), (r0.z * 255.0));
    r0.xyz = float3((r0.x * 510.0), (r0.y * 510.0), (r0.z * 510.0));
    r0.xyz = float3(asfloat((((r0.x) >= (-(r0.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) >= (-(r0.y))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)));
    r2.xyz = float3(((asuint(r0.x) != 0u) ? 0.5 : -0.5), ((asuint(r0.y) != 0u) ? 0.5 : -0.5), ((asuint(r0.z) != 0u) ? 0.5 : -0.5));
    r0.xyz = float3(((asuint(r0.x) != 0u) ? 2.0 : -2.0), ((asuint(r0.y) != 0u) ? 2.0 : -2.0), ((asuint(r0.z) != 0u) ? 2.0 : -2.0));
    r1.xyz = float3((r1.x * r2.x), (r1.y * r2.y), (r1.z * r2.z));
    r1.xyz = float3(frac(r1.x), frac(r1.y), frac(r1.z));
    r0.xyz = float3((r0.x * r1.x), (r0.y * r1.y), (r0.z * r1.z));
    r0.x = ((r0.x * 1.0) + (r0.y * 1.0) + (r0.z * 1.0));
    r0.x = asfloat((((r0.x) < (1.5)) ? 0xFFFFFFFFu : 0u));
    o0.xyzw = float4(((asuint(r0.x) != 0u) ? 0.0 : 1.0), ((asuint(r0.x) != 0u) ? 0.0 : 1.0), ((asuint(r0.x) != 0u) ? 0.0 : 1.0), ((asuint(r0.x) != 0u) ? 0.0 : 1.0));
    return o0;
}

            ENDCG
        }
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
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
    r0.x = asfloat((((cb0[0].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xy = float2(_smp.x, _smp.y);
    o0.x = (-(r0.y) + r0.x);
    o0.yzw = float3(0.0, 0.0, 1.0);
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
float3 _Color;
float4x4 UNITY_MATRIX_VP_INVERSE;
float4 _LocalMapsCoords;
float4 _SurfaceOffset;
float _UnderwaterLightFadeScale;
Texture2D _UnderwaterMask;
SamplerState sampler__UnderwaterMask;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _UnderwaterAbsorptionGradient;
SamplerState sampler__UnderwaterAbsorptionGradient;
Texture2D _TotalDisplacementMap;
SamplerState sampler__TotalDisplacementMap;
Texture2D _SubsurfaceScattering;
SamplerState sampler__SubsurfaceScattering;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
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
    r0.x = asfloat((((cb0[0].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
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
    float4 cb0[19];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(_Color.x, _Color.y, _Color.z, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(UNITY_MATRIX_VP_INVERSE[0][0], UNITY_MATRIX_VP_INVERSE[1][0], UNITY_MATRIX_VP_INVERSE[2][0], UNITY_MATRIX_VP_INVERSE[3][0]);
    cb0[4] = float4(UNITY_MATRIX_VP_INVERSE[0][1], UNITY_MATRIX_VP_INVERSE[1][1], UNITY_MATRIX_VP_INVERSE[2][1], UNITY_MATRIX_VP_INVERSE[3][1]);
    cb0[5] = float4(UNITY_MATRIX_VP_INVERSE[0][2], UNITY_MATRIX_VP_INVERSE[1][2], UNITY_MATRIX_VP_INVERSE[2][2], UNITY_MATRIX_VP_INVERSE[3][2]);
    cb0[6] = float4(UNITY_MATRIX_VP_INVERSE[0][3], UNITY_MATRIX_VP_INVERSE[1][3], UNITY_MATRIX_VP_INVERSE[2][3], UNITY_MATRIX_VP_INVERSE[3][3]);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(_LocalMapsCoords.x, _LocalMapsCoords.y, _LocalMapsCoords.z, _LocalMapsCoords.w);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[13];
    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[12] = float4(0.0, 0.0, _UnderwaterLightFadeScale, 0.0);
    _smp = _UnderwaterMask.Sample(sampler__UnderwaterMask, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.x = _smp.x;
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.yzw = float3(_smp.x, _smp.y, _smp.z);
    r1.xy = float2((i.f_TEXCOORD1.z * 2.0 + -1.0), (i.f_TEXCOORD1.w * 2.0 + -1.0));
    r2.xyzw = float4((r1.y * cb0[4].x), (r1.y * cb0[4].y), (r1.y * cb0[4].z), (r1.y * cb0[4].w));
    r2.xyzw = float4((cb0[3].x * r1.x + r2.x), (cb0[3].y * r1.x + r2.y), (cb0[3].z * r1.x + r2.z), (cb0[3].w * r1.x + r2.w));
    r2.xyzw = float4((r2.x + cb0[6].x), (r2.y + cb0[6].y), (r2.z + cb0[6].z), (r2.w + cb0[6].w));
    r2.xyz = float3((r2.x / r2.w), (r2.y / r2.w), (r2.z / r2.w));
    r3.xyz = float3((r2.x + -(cb1[4].x)), (r2.y + -(cb1[4].y)), (r2.z + -(cb1[4].z)));
    r1.z = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r1.z = rsqrt(r1.z);
    r3.xyz = float3((r1.z * r3.x), (r1.z * r3.y), (r1.z * r3.z));
    r3.xyz = float3((r3.x * 3.0), (r3.y * -3.0), (r3.z * 3.0));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.z = _smp.x;
    r1.z = (cb1[7].z * r1.z + cb1[7].w);
    r1.z = (1.0 / r1.z);
    r1.w = (-(r2.y) + cb0[18].y);
    r2.w = (r1.z * r3.y);
    r1.w = (r2.w * 0.5 + r1.w);
    r1.w = (r1.w * 0.0016666667070239782);
    _smp = _UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, float2(r1.w, r1.w));
    r4.xyz = float3(_smp.x, _smp.y, _smp.z);
    r2.xz = float2((r2.x + cb0[18].x), (r2.z + cb0[18].z));
    r5.xyz = float3(r2.x, r2.y, r2.z);
    r6.xyz = float3(0.0, 0.0, 0.0);
    r1.w = 0.75;
    r2.w = 0.0;
    r3.w = 0.0;
    while (true) {
        r4.w = asfloat((((asint(r3.w)) >= (asint(1.401298464324817e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.w) != 0u) break;
        r5.xyz = float3((-(r3.x) * r1.w + r5.x), (-(r3.y) * r1.w + r5.y), (-(r3.z) * r1.w + r5.z));
        r2.w = (r1.w + r2.w);
        r1.w = (r1.w * 1.5);
        r7.xy = float2((r5.x * cb0[12].z + cb0[12].x), (r5.z * cb0[12].z + cb0[12].y));
        _smp = _TotalDisplacementMap.Sample(sampler__TotalDisplacementMap, float2(r7.x, r7.y));
        r4.w = _smp.y;
        _smp = _SubsurfaceScattering.SampleLevel(sampler__SubsurfaceScattering, float2(r7.x, r7.y), 3.0);
        r7.xyz = float3(_smp.x, _smp.y, _smp.z);
        r4.w = (-(r4.w) + r5.y);
        r5.w = (r4.w * -0.0016666667070239782);
        _smp = _UnderwaterAbsorptionGradient.Sample(sampler__UnderwaterAbsorptionGradient, float2(r5.w, r5.w));
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r7.xyz = float3((r7.x * r8.w), (r7.y * r8.w), (r7.z * r8.w));
        r7.xyz = float3((r1.w * r7.x), (r1.w * r7.y), (r1.w * r7.z));
        r4.w = (r4.w * cb2[12].z);
        r4.w = min(r4.w, 0.0);
        r4.w = (-(r2.w) + r4.w);
        r8.xyz = float3((r4.w * r8.x), (r4.w * r8.y), (r4.w * r8.z));
        r8.xyz = float3((r8.x * 1.4426950216293335), (r8.y * 1.4426950216293335), (r8.z * 1.4426950216293335));
        r8.xyz = float3(exp2(r8.x), exp2(r8.y), exp2(r8.z));
        r6.xyz = float3((r7.x * r8.x + r6.x), (r7.y * r8.y + r6.y), (r7.z * r8.z + r6.z));
        r3.w = asfloat((asuint(r3.w) + asuint(1.401298464324817e-45)));
    }
    r2.xyz = float3((r6.x * cb0[1].x), (r6.y * cb0[1].y), (r6.z * cb0[1].z));
    r3.xyz = float3((r1.z * -(r4.x)), (r1.z * -(r4.y)), (r1.z * -(r4.z)));
    r3.xyz = float3((r3.x * 1.4426950216293335), (r3.y * 1.4426950216293335), (r3.z * 1.4426950216293335));
    r3.xyz = float3(exp2(r3.x), exp2(r3.y), exp2(r3.z));
    r3.xyz = float3((-(r3.x) + 1.0), (-(r3.y) + 1.0), (-(r3.z) + 1.0));
    r3.xyz = float3((r0.x * r3.x), (r0.x * r3.y), (r0.x * r3.z));
    r1.w = (cb1[5].z * 0.9800000190734863);
    r1.z = asfloat((((r1.z) >= (r1.w)) ? 0xFFFFFFFFu : 0u));
    r3.xyz = float3(((asuint(r1.z) != 0u) ? r0.x : r3.x), ((asuint(r1.z) != 0u) ? r0.x : r3.y), ((asuint(r1.z) != 0u) ? r0.x : r3.z));
    r0.x = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.x = sqrt(r0.x);
    r0.x = (r0.x + 1.0);
    r0.x = (1.0 / r0.x);
    r0.x = (r0.x * 2.0 + -1.0);
    r0.x = (r0.x * r0.x);
    r1.x = ((r1.x * 23.14069175720215) + (r1.y * 2.665144205093384));
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        r1.x = _c0;
    }
    r1.x = (r1.x * 123456.0);
    r1.x = frac(r1.x);
    r0.x = (r0.x * r1.x);
    r0.x = (r0.x * 0.05000000074505806 + 1.0);
    r1.xyz = float3(saturate((r0.x * r3.x)), saturate((r0.x * r3.y)), saturate((r0.x * r3.z)));
    r2.xyz = float3((cb0[1].x * r6.x + -(r0.y)), (cb0[1].y * r6.y + -(r0.z)), (cb0[1].z * r6.z + -(r0.w)));
    o0.xyz = float3((r1.x * r2.x + r0.y), (r1.y * r2.y + r0.z), (r1.z * r2.z + r0.w));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
float _DistortionIntensity;
Texture2D _DistortionTex;
SamplerState sampler__DistortionTex;
Texture2D _UnderwaterMask;
SamplerState sampler__UnderwaterMask;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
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
    r0.x = asfloat((((cb0[0].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 cb0[1];
    cb0[0] = float4(0.0, 0.0, _DistortionIntensity, 0.0);
    _smp = _DistortionTex.Sample(sampler__DistortionTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xy = float2(_smp.x, _smp.y);
    r0.xy = float2((r0.x + -0.75), (r0.y + -0.75));
    _smp = _UnderwaterMask.Sample(sampler__UnderwaterMask, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.z = _smp.x;
    r0.xy = float2((r0.z * r0.x), (r0.z * r0.y));
    r0.xy = float2((r0.x * cb0[0].z + i.f_TEXCOORD1.x), (r0.y * cb0[0].z + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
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
float2 _MainTex_TexelSize;
Texture2D _UnderwaterMask2;
SamplerState sampler__UnderwaterMask2;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    float4 cb0[1];
    cb0[0] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
    o.f_SV_Position.xyzw = float4(v.a0.x, v.a0.y, v.a0.z, v.a0.w);
    o.f_TEXCOORD1.zw = float2((-(cb0[0].x) * 2.0 + v.a1.x), (-(cb0[0].y) * 2.0 + v.a1.y));
    o.f_TEXCOORD1.xy = float2(v.a1.x, v.a1.y);
    o.f_TEXCOORD2.xy = float2((cb0[0].x * 2.0 + v.a1.x), (cb0[0].y * 2.0 + v.a1.y));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    _smp = _UnderwaterMask2.Sample(sampler__UnderwaterMask2, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.x = _smp.x;
    _smp = _UnderwaterMask2.Sample(sampler__UnderwaterMask2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.y = _smp.x;
    _smp = _UnderwaterMask2.Sample(sampler__UnderwaterMask2, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r0.z = _smp.x;
    r1.xyz = float3((r0.x * 255.0), (r0.y * 255.0), (r0.z * 255.0));
    r0.xyz = float3((r0.x * 510.0), (r0.y * 510.0), (r0.z * 510.0));
    r0.xyz = float3(asfloat((((r0.x) >= (-(r0.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) >= (-(r0.y))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)));
    r2.xyz = float3(((asuint(r0.x) != 0u) ? 0.5 : -0.5), ((asuint(r0.y) != 0u) ? 0.5 : -0.5), ((asuint(r0.z) != 0u) ? 0.5 : -0.5));
    r0.xyz = float3(((asuint(r0.x) != 0u) ? 2.0 : -2.0), ((asuint(r0.y) != 0u) ? 2.0 : -2.0), ((asuint(r0.z) != 0u) ? 2.0 : -2.0));
    r1.xyz = float3((r1.x * r2.x), (r1.y * r2.y), (r1.z * r2.z));
    r1.xyz = float3(frac(r1.x), frac(r1.y), frac(r1.z));
    r0.xyz = float3((r0.x * r1.x), (r0.y * r1.y), (r0.z * r1.z));
    r0.x = ((r0.x * 1.0) + (r0.y * 1.0) + (r0.z * 1.0));
    r0.x = asfloat((((r0.x) < (1.5)) ? 0xFFFFFFFFu : 0u));
    o0.xyzw = float4(((asuint(r0.x) != 0u) ? 0.0 : 1.0), ((asuint(r0.x) != 0u) ? 0.0 : 1.0), ((asuint(r0.x) != 0u) ? 0.0 : 1.0), ((asuint(r0.x) != 0u) ? 0.0 : 1.0));
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
