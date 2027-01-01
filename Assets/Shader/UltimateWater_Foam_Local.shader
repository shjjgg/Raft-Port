Shader "UltimateWater/Foam/Local"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
		_FoamParameters ("", Vector) = (0,0,0,0)
	
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
			ColorMask A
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
float2 _WaterOffsetDelta;
float3 _SurfaceOffset;
float4x4 _WaterProjectorPreviousVP;
float4 _FoamParameters;
float4 _WaterTileSizeInv;
Texture2D _FoamMapPrevious;
SamplerState sampler__FoamMapPrevious;
Texture2D _DisplacementDeltaMap;
SamplerState sampler__DisplacementDeltaMap;
Texture2D _DisplacementDeltaMap1;
SamplerState sampler__DisplacementDeltaMap1;
Texture2D _DisplacementDeltaMap2;
SamplerState sampler__DisplacementDeltaMap2;
Texture2D _DisplacementDeltaMap3;
SamplerState sampler__DisplacementDeltaMap3;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[16];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(_WaterOffsetDelta.x, _WaterOffsetDelta.y, 0.0, 0.0);
    cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, 0.0);
    cb0[12] = float4(_WaterProjectorPreviousVP[0][0], _WaterProjectorPreviousVP[1][0], _WaterProjectorPreviousVP[2][0], _WaterProjectorPreviousVP[3][0]);
    cb0[13] = float4(_WaterProjectorPreviousVP[0][1], _WaterProjectorPreviousVP[1][1], _WaterProjectorPreviousVP[2][1], _WaterProjectorPreviousVP[3][1]);
    cb0[14] = float4(_WaterProjectorPreviousVP[0][2], _WaterProjectorPreviousVP[1][2], _WaterProjectorPreviousVP[2][2], _WaterProjectorPreviousVP[3][2]);
    cb0[15] = float4(_WaterProjectorPreviousVP[0][3], _WaterProjectorPreviousVP[1][3], _WaterProjectorPreviousVP[2][3], _WaterProjectorPreviousVP[3][3]);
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
    r1.xyzw = float4((r0.x + cb2[3].x), (r0.y + cb2[3].y), (r0.z + cb2[3].z), (r0.w + cb2[3].w));
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r2.xyzw = float4((r1.y * cb3[18].x), (r1.y * cb3[18].y), (r1.y * cb3[18].z), (r1.y * cb3[18].w));
    r2.xyzw = float4((cb3[17].x * r1.x + r2.x), (cb3[17].y * r1.x + r2.y), (cb3[17].z * r1.x + r2.z), (cb3[17].w * r1.x + r2.w));
    r2.xyzw = float4((cb3[19].x * r1.z + r2.x), (cb3[19].y * r1.z + r2.y), (cb3[19].z * r1.z + r2.z), (cb3[19].w * r1.z + r2.w));
    r1.xyzw = float4((cb3[20].x * r1.w + r2.x), (cb3[20].y * r1.w + r2.y), (cb3[20].z * r1.w + r2.z), (cb3[20].w * r1.w + r2.w));
    o.f_SV_Position.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    o.f_TEXCOORD0.zw = float2(r1.z, r1.w);
    r2.xz = float2(0.5, 0.5);
    r2.y = cb1[5].x;
    r1.xyz = float3((r1.x * r2.z), (r1.y * r2.y), (r1.w * r2.z));
    r1.w = (r1.y * 0.5);
    o.f_TEXCOORD0.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    o.f_TEXCOORD1.xy = float2((r0.x + cb0[11].x), (r0.z + cb0[11].z));
    r1.xyzw = float4((r0.y * cb0[13].x), (r0.y * cb0[13].y), (r0.y * cb0[13].z), (r0.y * cb0[13].w));
    r0.xy = float2((r0.x + cb0[10].x), (r0.z + cb0[10].y));
    r1.xyzw = float4((cb0[12].x * r0.x + r1.x), (cb0[12].y * r0.x + r1.y), (cb0[12].z * r0.x + r1.z), (cb0[12].w * r0.x + r1.w));
    r1.xyzw = float4((cb0[14].x * r0.y + r1.x), (cb0[14].y * r0.y + r1.y), (cb0[14].z * r0.y + r1.z), (cb0[14].w * r0.y + r1.w));
    r0.xyzw = float4((cb0[15].x * r0.w + r1.x), (cb0[15].y * r0.w + r1.y), (cb0[15].z * r0.w + r1.z), (cb0[15].w * r0.w + r1.w));
    r1.xyz = float3((r2.x * r0.x), (r2.y * r0.y), (r2.z * r0.w));
    o.f_TEXCOORD2.zw = float2(r0.z, r0.w);
    r1.w = (r1.y * 0.5);
    o.f_TEXCOORD2.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[10];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_FoamParameters.x, _FoamParameters.y, _FoamParameters.z, _FoamParameters.w);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(_WaterTileSizeInv.x, _WaterTileSizeInv.y, _WaterTileSizeInv.z, _WaterTileSizeInv.w);
    r0.xy = float2(asfloat((((i.f_TEXCOORD2.x) >= (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD2.y) >= (0.0)) ? 0xFFFFFFFFu : 0u)));
    r0.zw = float2(asfloat((((i.f_TEXCOORD2.w) >= (i.f_TEXCOORD2.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD2.w) >= (i.f_TEXCOORD2.y)) ? 0xFFFFFFFFu : 0u)));
    r0.x = asfloat((asuint(r0.z) & asuint(r0.x)));
    r0.x = asfloat((asuint(r0.y) & asuint(r0.x)));
    r0.x = asfloat((asuint(r0.w) & asuint(r0.x)));
    if (asuint(r0.x) != 0u) {
        r0.xy = float2((i.f_TEXCOORD2.x / i.f_TEXCOORD2.w), (i.f_TEXCOORD2.y / i.f_TEXCOORD2.w));
        _smp = _FoamMapPrevious.Sample(sampler__FoamMapPrevious, float2(r0.x, r0.y));
        r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r0.x = 0.0;
    }
    r0.x = min(r0.x, 0.9990000128746033);
    r0.x = (-(r0.x) + 1.0);
    r0.x = (1.0 / r0.x);
    r0.x = log2(r0.x);
    r1.xyzw = float4((i.f_TEXCOORD1.x * cb0[9].x), (i.f_TEXCOORD1.y * cb0[9].x), (i.f_TEXCOORD1.x * cb0[9].y), (i.f_TEXCOORD1.y * cb0[9].y));
    _smp = _DisplacementDeltaMap.Sample(sampler__DisplacementDeltaMap, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementDeltaMap1.Sample(sampler__DisplacementDeltaMap1, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyzw = float4((r1.x + r2.x), (r1.y + r2.y), (r1.z + r2.z), (r1.w + r2.w));
    r2.xyzw = float4((i.f_TEXCOORD1.x * cb0[9].z), (i.f_TEXCOORD1.y * cb0[9].z), (i.f_TEXCOORD1.x * cb0[9].w), (i.f_TEXCOORD1.y * cb0[9].w));
    _smp = _DisplacementDeltaMap2.Sample(sampler__DisplacementDeltaMap2, float2(r2.x, r2.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyzw = float4((r1.x + r3.x), (r1.y + r3.y), (r1.z + r3.z), (r1.w + r3.w));
    _smp = _DisplacementDeltaMap3.Sample(sampler__DisplacementDeltaMap3, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyzw = float4((r1.x + r2.x), (r1.y + r2.y), (r1.z + r2.z), (r1.w + r2.w));
    r0.y = (r1.z * r1.x);
    r0.y = (r1.y * r1.y + -(r0.y));
    r0.y = (r0.y + 0.9399999976158142);
    r0.y = max(r0.y, 0.0);
    r0.y = (r1.w * 0.5 + r0.y);
    r0.xy = float2((r0.x * cb0[6].w), (r0.y * cb0[6].x));
    r0.x = (r0.x * 13.862943649291992 + r0.y);
    r0.x = (r0.x * -0.07213475555181503);
    r0.x = exp2(r0.x);
    r0.x = (-(r0.x) + 1.0);
    r0.yz = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    r0.yz = float2((r0.y * 2.0 + -1.0), (r0.z * 2.0 + -1.0));
    r0.yz = float2((r0.y * r0.y), (r0.z * r0.z));
    r0.yz = float2((r0.y * r0.y), (r0.z * r0.z));
    r0.yz = float2((-(r0.y) * r0.y + 1.0), (-(r0.z) * r0.z + 1.0));
    r0.y = min(r0.z, r0.y);
    r0.x = (r0.y * r0.x);
    o0.x = max(r0.x, 0.0);
    o0.yzw = float3(0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
