Shader "Hidden/UltimateWater-Internal-DeferredReflections"
{
    Properties
{
		_SrcBlend ("", Float) = 1
		_DstBlend ("", Float) = 1
	
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float _LightAsQuad;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture0;
Texture2D _CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture1;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
Texture2D _GlobalWaterLookupTex;
SamplerState sampler__GlobalWaterLookupTex;
SamplerState sampler_unity_SpecCube0;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_LightAsQuad, 0.0, 0.0, 0.0);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[4];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb3[21];
    cb3[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb3[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb3[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb3[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb3[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb3[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb3[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb3[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb3[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb3[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb3[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb3[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb3[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    r0.xyzw = float4((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z), (v.a0.y * cb2[1].w));
    r0.xyzw = float4((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z), (cb2[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z), (cb2[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb2[3].x), (r0.y + cb2[3].y), (r0.z + cb2[3].z), (r0.w + cb2[3].w));
    r1.xyzw = float4((r0.y * cb3[18].x), (r0.y * cb3[18].y), (r0.y * cb3[18].z), (r0.y * cb3[18].w));
    r1.xyzw = float4((cb3[17].x * r0.x + r1.x), (cb3[17].y * r0.x + r1.y), (cb3[17].z * r0.x + r1.z), (cb3[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb3[19].x * r0.z + r1.x), (cb3[19].y * r0.z + r1.y), (cb3[19].z * r0.z + r1.z), (cb3[19].w * r0.z + r1.w));
    r1.xyzw = float4((cb3[20].x * r0.w + r1.x), (cb3[20].y * r0.w + r1.y), (cb3[20].z * r0.w + r1.z), (cb3[20].w * r0.w + r1.w));
    o.f_SV_Position.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    r1.y = (r1.y * cb1[5].x);
    r2.xzw = float3((r1.x * 0.5), (r1.w * 0.5), (r1.y * 0.5));
    o.f_TEXCOORD0.zw = float2(r1.z, r1.w);
    o.f_TEXCOORD0.xy = float2((r2.z + r2.x), (r2.z + r2.w));
    r1.xyz = float3((r0.y * cb3[10].x), (r0.y * cb3[10].y), (r0.y * cb3[10].z));
    r1.xyz = float3((cb3[9].x * r0.x + r1.x), (cb3[9].y * r0.x + r1.y), (cb3[9].z * r0.x + r1.z));
    r0.xyz = float3((cb3[11].x * r0.z + r1.x), (cb3[11].y * r0.z + r1.y), (cb3[11].z * r0.z + r1.z));
    r0.xyz = float3((cb3[12].x * r0.w + r0.x), (cb3[12].y * r0.w + r0.y), (cb3[12].z * r0.w + r0.z));
    r1.xyz = float3((r0.x * -1.0), (r0.y * -1.0), (r0.z * 1.0));
    r0.xyz = float3((-(r0.x) * -1.0 + v.a1.x), (-(r0.y) * -1.0 + v.a1.y), (-(r0.z) * 1.0 + v.a1.z));
    o.f_TEXCOORD1.xyz = float3((cb0[4].x * r0.x + r1.x), (cb0[4].x * r0.y + r1.y), (cb0[4].x * r0.z + r1.z));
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
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb1[22];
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
    cb1[17] = float4(unity_WorldToCamera[0][3], unity_WorldToCamera[1][3], unity_WorldToCamera[2][3], unity_WorldToCamera[3][3]);
    cb1[18] = float4(unity_CameraToWorld[0][0], unity_CameraToWorld[1][0], unity_CameraToWorld[2][0], unity_CameraToWorld[3][0]);
    cb1[19] = float4(unity_CameraToWorld[0][1], unity_CameraToWorld[1][1], unity_CameraToWorld[2][1], unity_CameraToWorld[3][1]);
    cb1[20] = float4(unity_CameraToWorld[0][2], unity_CameraToWorld[1][2], unity_CameraToWorld[2][2], unity_CameraToWorld[3][2]);
    cb1[21] = float4(unity_CameraToWorld[0][3], unity_CameraToWorld[1][3], unity_CameraToWorld[2][3], unity_CameraToWorld[3][3]);
    float4 cb2[7];
    cb2[0] = float4(unity_SpecCube0_BoxMax.x, unity_SpecCube0_BoxMax.y, unity_SpecCube0_BoxMax.z, unity_SpecCube0_BoxMax.w);
    cb2[1] = float4(unity_SpecCube0_BoxMin.x, unity_SpecCube0_BoxMin.y, unity_SpecCube0_BoxMin.z, unity_SpecCube0_BoxMin.w);
    cb2[2] = float4(unity_SpecCube0_ProbePosition.x, unity_SpecCube0_ProbePosition.y, unity_SpecCube0_ProbePosition.z, unity_SpecCube0_ProbePosition.w);
    cb2[3] = float4(unity_SpecCube0_HDR.x, unity_SpecCube0_HDR.y, unity_SpecCube0_HDR.z, unity_SpecCube0_HDR.w);
    cb2[4] = float4(unity_SpecCube1_BoxMax.x, unity_SpecCube1_BoxMax.y, unity_SpecCube1_BoxMax.z, unity_SpecCube1_BoxMax.w);
    cb2[5] = float4(unity_SpecCube1_BoxMin.x, unity_SpecCube1_BoxMin.y, unity_SpecCube1_BoxMin.z, unity_SpecCube1_BoxMin.w);
    cb2[6] = float4(unity_SpecCube1_ProbePosition.x, unity_SpecCube1_ProbePosition.y, unity_SpecCube1_ProbePosition.z, unity_SpecCube1_ProbePosition.w);
    r0.x = (cb0[5].z / i.f_TEXCOORD1.z);
    r0.xyz = float3((r0.x * i.f_TEXCOORD1.x), (r0.x * i.f_TEXCOORD1.y), (r0.x * i.f_TEXCOORD1.z));
    r1.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb0[7].x * r2.x + cb0[7].y);
    r0.w = (1.0 / r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r2.xyz = float3((r0.y * cb1[19].x), (r0.y * cb1[19].y), (r0.y * cb1[19].z));
    r0.xyw = float3((cb1[18].x * r0.x + r2.x), (cb1[18].y * r0.x + r2.y), (cb1[18].z * r0.x + r2.z));
    r0.xyz = float3((cb1[20].x * r0.z + r0.x), (cb1[20].y * r0.z + r0.y), (cb1[20].z * r0.z + r0.w));
    r0.xyz = float3((r0.x + cb1[21].x), (r0.y + cb1[21].y), (r0.z + cb1[21].z));
    _smp = _CameraGBufferTexture0.Sample(sampler__CameraGBufferTexture0, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    _smp = _CameraGBufferTexture1.Sample(sampler__CameraGBufferTexture1, float2(r1.x, r1.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.y = 0.375;
    _smp = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, float2(r2.x, r2.y), 0.0);
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x * 2.0 + -1.0), (r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.w = rsqrt(r0.w);
    r1.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    r4.xyz = float3((r0.x + -(cb0[4].x)), (r0.y + -(cb0[4].y)), (r0.z + -(cb0[4].z)));
    r0.w = ((r4.x * r4.x) + (r4.y * r4.y) + (r4.z * r4.z));
    r0.w = rsqrt(r0.w);
    r4.xyz = float3((r0.w * r4.x), (r0.w * r4.y), (r0.w * r4.z));
    r0.w = max(r3.y, r3.x);
    r0.w = max(r3.z, r0.w);
    r0.w = (-(r0.w) + 1.0);
    r1.w = ((r4.x * r1.x) + (r4.y * r1.y) + (r4.z * r1.z));
    r1.w = (r1.w + r1.w);
    r5.xzw = float3((r1.x * -(r1.w) + r4.x), (r1.z * -(r1.w) + r4.z), (r1.y * -(r1.w) + r4.y));
    r5.y = abs(r5.w);
    r1.w = asfloat((((0.0) < (cb2[2].w)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        r6.xyz = float3((cb2[1].x + -(cb2[6].w)), (cb2[1].y + -(cb2[6].w)), (cb2[1].z + -(cb2[6].w)));
        r7.xyz = float3((cb2[0].x + cb2[6].w), (cb2[0].y + cb2[6].w), (cb2[0].z + cb2[6].w));
        r1.w = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
        r1.w = rsqrt(r1.w);
        r8.xyz = float3((r1.w * r5.x), (r1.w * r5.y), (r1.w * r5.z));
        r7.xyz = float3((-(r0.x) + r7.x), (-(r0.y) + r7.y), (-(r0.z) + r7.z));
        r7.xyz = float3((r7.x / r8.x), (r7.y / r8.y), (r7.z / r8.z));
        r6.xyz = float3((-(r0.x) + r6.x), (-(r0.y) + r6.y), (-(r0.z) + r6.z));
        r6.xyz = float3((r6.x / r8.x), (r6.y / r8.y), (r6.z / r8.z));
        r9.xyz = float3(asfloat((((0.0) < (r8.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r8.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r8.z)) ? 0xFFFFFFFFu : 0u)));
        r6.xyz = float3(((asuint(r9.x) != 0u) ? r7.x : r6.x), ((asuint(r9.y) != 0u) ? r7.y : r6.y), ((asuint(r9.z) != 0u) ? r7.z : r6.z));
        r1.w = min(r6.y, r6.x);
        r1.w = min(r6.z, r1.w);
        r6.xyz = float3((r0.x + -(cb2[2].x)), (r0.y + -(cb2[2].y)), (r0.z + -(cb2[2].z)));
        r5.xyz = float3((r8.x * r1.w + r6.x), (r8.y * r1.w + r6.y), (r8.z * r1.w + r6.z));
    }
    r1.w = (-(r3.w) + 1.0);
    r2.w = (-(r1.w) * 0.699999988079071 + 1.7000000476837158);
    r2.w = (r1.w * r2.w);
    r2.w = (r2.w * 7.0);
    _smp = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, float3(r5.x, r5.y, r5.z), r2.w);
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.w = (r5.w + -1.0);
    r2.w = (cb2[3].w * r2.w + 1.0);
    r2.w = log2(r2.w);
    r2.w = (r2.w * cb2[3].y);
    r2.w = exp2(r2.w);
    r2.w = (r2.w * cb2[3].x);
    r5.xyz = float3((r5.x * r2.w), (r5.y * r2.w), (r5.z * r2.w));
    r1.x = ((r1.x * -(r4.x)) + (r1.y * -(r4.y)) + (r1.z * -(r4.z)));
    r1.y = (r1.w * r1.w);
    r1.y = (r1.y * r1.y + 1.0);
    r1.y = (1.0 / r1.y);
    r0.w = (-(r0.w) + r3.w);
    r0.w = saturate((r0.w + 1.0));
    r1.yzw = float3((r5.x * r1.y), (r5.y * r1.y), (r5.z * r1.y));
    r1.x = (-abs(r1.x) + 1.0);
    r2.w = (r1.x * r1.x);
    r2.w = (r2.w * r2.w);
    r1.x = (r1.x * r2.w);
    r4.xyz = float3((-(r3.x) + r0.w), (-(r3.y) + r0.w), (-(r3.z) + r0.w));
    r3.xyz = float3((r1.x * r4.x + r3.x), (r1.x * r4.y + r3.y), (r1.x * r4.z + r3.z));
    r1.xyz = float3((r1.y * r3.x), (r1.z * r3.y), (r1.w * r3.z));
    r3.xyz = float3((r0.x + -(cb2[0].x)), (r0.y + -(cb2[0].y)), (r0.z + -(cb2[0].z)));
    r0.xyz = float3((-(r0.x) + cb2[1].x), (-(r0.y) + cb2[1].y), (-(r0.z) + cb2[1].z));
    r0.xyz = float3(max(r0.x, r3.x), max(r0.y, r3.y), max(r0.z, r3.z));
    r0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.x = sqrt(r0.x);
    r0.x = (r0.x / cb2[6].w);
    o0.w = saturate((-(r0.x) + 1.0));
    o0.xyz = float3((r2.x * r1.x), (r2.y * r1.y), (r2.z * r1.z));
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
};
struct v2f {
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
Texture2D _CameraReflectionsTexture;
SamplerState sampler__CameraReflectionsTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[6];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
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
    r0.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    r1.x = (r0.y * cb0[5].x);
    r1.w = (r1.x * 0.5);
    r1.xz = float2((r0.x * 0.5), (r0.w * 0.5));
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD0.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    _smp = _CameraReflectionsTexture.Sample(sampler__CameraReflectionsTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyzw = float4(exp2(-(r0.x)), exp2(-(r0.y)), exp2(-(r0.z)), exp2(-(r0.w)));
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
