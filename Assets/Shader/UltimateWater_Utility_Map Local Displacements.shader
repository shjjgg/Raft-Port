Shader "UltimateWater/Utility/Map Local Displacements"
{
    Properties
{
	
    }
    SubShader
    {
        Tags { "CustomType" = "Water" }
        LOD 200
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
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
float _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[12];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    float4 cb1[5];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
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
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r1.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.x = sqrt(r1.x);
    r1.xyz = float3((r1.x * cb0[8].x + -1.0), (r1.x * cb0[8].y + -1.0), (r1.x * cb0[8].z + -1.0));
    r1.xyz = float3(saturate((r1.x * cb0[6].x)), saturate((r1.y * cb0[6].x)), saturate((r1.z * cb0[6].x)));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r2.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r3.xyzw = float4((r2.z * cb0[8].x), (r2.w * cb0[8].x), (r2.z * cb0[8].y), (r2.w * cb0[8].y));
    r2.xyzw = float4((r2.x * cb0[8].z), (r2.y * cb0[8].z), (r2.z * cb0[8].w), (r2.w * cb0[8].w));
    r4.xyz = float3((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z));
    r4.xyz = float3((r4.x + -1.0), (r4.y + -1.0), (r4.z + -1.0));
    r5.xyz = float3(asfloat((((r1.x) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r5.x) != 0u) {
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r3.x, r3.y), r4.x);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r1.x * r6.x), (r1.x * r6.y), (r1.x * r6.z));
    } else {
        r6.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r5.y) != 0u) {
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r3.z, r3.w), r4.y);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.y + r6.x), (r3.y * r1.y + r6.y), (r3.z * r1.y + r6.z));
    }
    if (asuint(r5.z) != 0u) {
        _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r2.x, r2.y), r4.z);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.z + r6.x), (r3.y * r1.z + r6.y), (r3.z * r1.z + r6.z));
    }
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r2.z, r2.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r6.x), (r1.y + r6.y), (r1.z + r6.z));
    r2.xyz = float3((r1.x * cb0[11].w), (r1.y * cb0[11].w), (r1.z * cb0[11].w));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r1.xyzw = float4((r0.y * cb3[18].x), (r0.y * cb3[18].y), (r0.y * cb3[18].z), (r0.y * cb3[18].w));
    r1.xyzw = float4((cb3[17].x * r0.x + r1.x), (cb3[17].y * r0.x + r1.y), (cb3[17].z * r0.x + r1.z), (cb3[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb3[19].x * r0.z + r1.x), (cb3[19].y * r0.z + r1.y), (cb3[19].z * r0.z + r1.z), (cb3[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb3[20].x * r0.w + r1.x), (cb3[20].y * r0.w + r1.y), (cb3[20].z * r0.w + r1.z), (cb3[20].w * r0.w + r1.w));
    o.f_TEXCOORD0.xyz = float3(r2.x, r2.y, r2.z);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyz = float3(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y, i.f_TEXCOORD0.z);
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
    }
    SubShader
    {
        Tags { "CustomType" = "Water" }
        LOD 200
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
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
float _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[12];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_DetailFadeFactor, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
    float4 cb1[5];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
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
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r1.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.x = sqrt(r1.x);
    r1.xyz = float3((r1.x * cb0[8].x + -1.0), (r1.x * cb0[8].y + -1.0), (r1.x * cb0[8].z + -1.0));
    r1.xyz = float3(saturate((r1.x * cb0[6].x)), saturate((r1.y * cb0[6].x)), saturate((r1.z * cb0[6].x)));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r2.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r3.xyzw = float4((r2.z * cb0[8].x), (r2.w * cb0[8].x), (r2.z * cb0[8].y), (r2.w * cb0[8].y));
    r2.xyzw = float4((r2.x * cb0[8].z), (r2.y * cb0[8].z), (r2.z * cb0[8].w), (r2.w * cb0[8].w));
    r4.xyz = float3((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z));
    r4.xyz = float3((r4.x + -1.0), (r4.y + -1.0), (r4.z + -1.0));
    r5.xyz = float3(asfloat((((r1.x) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (0.05000000074505806)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r5.x) != 0u) {
        _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r3.x, r3.y), r4.x);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r1.x * r6.x), (r1.x * r6.y), (r1.x * r6.z));
    } else {
        r6.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r5.y) != 0u) {
        _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r3.z, r3.w), r4.y);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.y + r6.x), (r3.y * r1.y + r6.y), (r3.z * r1.y + r6.z));
    }
    if (asuint(r5.z) != 0u) {
        _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r2.x, r2.y), r4.z);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r6.xyz = float3((r3.x * r1.z + r6.x), (r3.y * r1.z + r6.y), (r3.z * r1.z + r6.z));
    }
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r2.z, r2.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x + r6.x), (r1.y + r6.y), (r1.z + r6.z));
    r2.xyz = float3((r1.x * cb0[11].w), (r1.y * cb0[11].w), (r1.z * cb0[11].w));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r1.xyzw = float4((r0.y * cb3[18].x), (r0.y * cb3[18].y), (r0.y * cb3[18].z), (r0.y * cb3[18].w));
    r1.xyzw = float4((cb3[17].x * r0.x + r1.x), (cb3[17].y * r0.x + r1.y), (cb3[17].z * r0.x + r1.z), (cb3[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb3[19].x * r0.z + r1.x), (cb3[19].y * r0.z + r1.y), (cb3[19].z * r0.z + r1.z), (cb3[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb3[20].x * r0.w + r1.x), (cb3[20].y * r0.w + r1.y), (cb3[20].z * r0.w + r1.z), (cb3[20].w * r0.w + r1.w));
    o.f_TEXCOORD0.xyz = float3(r2.x, r2.y, r2.z);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyz = float3(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y, i.f_TEXCOORD0.z);
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
    }
    SubShader
    {
        Tags { "CustomType" = "Water" }
        LOD 200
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
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
Texture2D _GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
SamplerState sampler__GlobalDisplacementMap3;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[12];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, _SurfaceOffset.w);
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
    r0.xyzw = float4((cb1[3].x * v.a0.w + r0.x), (cb1[3].y * v.a0.w + r0.y), (cb1[3].z * v.a0.w + r0.z), (cb1[3].w * v.a0.w + r0.w));
    r1.xyzw = float4((r0.x + cb0[11].x), (r0.z + cb0[11].z), (r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r2.xyzw = float4((r1.z * cb0[8].x), (r1.w * cb0[8].x), (r1.z * cb0[8].y), (r1.w * cb0[8].y));
    r1.xyzw = float4((r1.x * cb0[8].z), (r1.y * cb0[8].z), (r1.z * cb0[8].w), (r1.w * cb0[8].w));
    _smp = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, float2(r2.x, r2.y), 0.0);
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, float2(r2.z, r2.w), 0.0);
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyz = float3((r2.x + r3.x), (r2.y + r3.y), (r2.z + r3.z));
    _smp = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, float2(r1.x, r1.y), 0.0);
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, float2(r1.z, r1.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyz = float3((r2.x + r3.x), (r2.y + r3.y), (r2.z + r3.z));
    r1.xyz = float3((r1.x + r2.x), (r1.y + r2.y), (r1.z + r2.z));
    r0.xyz = float3((r1.x * cb0[11].w + r0.x), (r1.y * cb0[11].w + r0.y), (r1.z * cb0[11].w + r0.z));
    r1.xyz = float3((r1.x * cb0[11].w), (r1.y * cb0[11].w), (r1.z * cb0[11].w));
    o.f_TEXCOORD0.xyz = float3(r1.x, r1.y, r1.z);
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyz = float3(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y, i.f_TEXCOORD0.z);
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
