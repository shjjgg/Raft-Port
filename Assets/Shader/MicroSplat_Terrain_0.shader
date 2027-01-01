Shader "MicroSplat/Terrain"
{
    Properties
{
		[HideInInspector] _Control0 ("Control0", 2D) = "red" {}
		[HideInInspector] _Control1 ("Control1", 2D) = "black" {}
		[NoScaleOffset] _Diffuse ("Diffuse Array", 2DArray) = "white" {}
		[NoScaleOffset] _NormalSAO ("Normal Array", 2DArray) = "bump" {}
		[NoScaleOffset] _PerTexProps ("Per Texture Properties", 2D) = "black" {}
		[HideInInspector] _TerrainHolesTexture ("Holes Map (RGB)", 2D) = "white" {}
		[HideInInspector] _PerPixelNormal ("Per Pixel Normal", 2D) = "bump" {}
		_Contrast ("Blend Contrast", Range(0.01, 0.99)) = 0.4
		_UVScale ("UV Scales", Vector) = (45,45,0,0)
		_MainTex ("Unity Bug", 2D) = "white" {}
		_TerrainHeightmapTexture ("", 2D) = "black" {}
		_TerrainNormalmapTexture ("", 2D) = "bump" {}
		_AlphaData ("Alpha Params", Vector) = (0,0,0,0)
		_TriplanarContrast ("Triplanar Contrast", Range(1, 8)) = 4
		_TriplanarUVScale ("Triplanar UV Scale", Vector) = (1,1,0,0)
	
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "False" "QUEUE" = "Geometry+100" "RenderType" = "Opaque" "SplatCount" = "8" "TerrainCompatible" = "true" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
    uint a3 : SV_InstanceID;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD8 : TEXCOORD8;
    float4 f_TEXCOORD11 : TEXCOORD11;
    float4 f_SV_InstanceID0 : VSOUT0;
};
float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
int unity_BaseInstanceID;
Texture2D _TerrainHeightmapTexture;
SamplerState sampler__TerrainHeightmapTexture;
float4 _LightColor0;
float4 _UVScale;
float _Contrast;
float4 _Control0_TexelSize;
float4 _PerTexProps_TexelSize;
float _TriplanarContrast;
float4 _TriplanarUVScale;
#if !UNITY_LIGHT_PROBE_PROXY_VOLUME
float4 unity_ProbeVolumeParams;
#endif
float4x4 unity_ProbeVolumeWorldToObject;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
Texture2D _Control0;
SamplerState sampler__Control0;
Texture2D _Control1;
SamplerState sampler__Control1;
Texture2D _PerTexProps;
SamplerState sampler__PerTexProps;
Texture2DArray _Diffuse;
SamplerState sampler__Diffuse;
Texture2DArray _NormalSAO;
SamplerState sampler__NormalSAO;
Texture3D unity_ProbeVolumeSH;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 v3 = float4(asfloat(v.a3), 0.0, 0.0, 0.0);
    v2f o = (v2f)0;
    float4 cb0[18];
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
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(_TerrainHeightmapRecipSize.x, _TerrainHeightmapRecipSize.y, _TerrainHeightmapRecipSize.z, _TerrainHeightmapRecipSize.w);
    cb0[17] = float4(_TerrainHeightmapScale.x, _TerrainHeightmapScale.y, _TerrainHeightmapScale.z, _TerrainHeightmapScale.w);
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
    float4 cb3[1];
    cb3[0] = float4((float)(unity_BaseInstanceID), 0.0, 0.0, 0.0);
    float4 cb4[2];
    cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
    r0.x = asfloat((asuint(v3.x) + asuint(cb3[0].x)));
    r0.yz = float2((v.a0.x + cb4[(int)(r0.x)].x), (v.a0.y + cb4[(int)(r0.x)].y));
    r0.xy = float2((r0.y * cb4[(int)(r0.x)].z), (r0.z * cb4[(int)(r0.x)].z));
    r0.zw = float2((r0.x * cb0[16].z), (r0.y * cb0[16].w));
    r0.xy = float2((r0.x * cb0[17].x), (r0.y * cb0[17].z));
    r1.xy = float2((r0.z / cb0[16].z), (r0.w / cb0[16].w));
    o.f_TEXCCOORD3.xy = float2(r0.z, r0.w);
    r0.zw = float2((r1.x + 0.5), (r1.y + 0.5));
    r0.zw = float2((r0.z * cb0[16].x), (r0.w * cb0[16].y));
    _smp = _TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, float2(r0.z, r0.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (r1.x * cb0[17].y);
    r1.xyzw = float4((r0.z * cb1[1].x), (r0.z * cb1[1].y), (r0.z * cb1[1].z), (r0.z * cb1[1].w));
    r1.xyzw = float4((cb1[0].x * r0.x + r1.x), (cb1[0].y * r0.x + r1.y), (cb1[0].z * r0.x + r1.z), (cb1[0].w * r0.x + r1.w));
    r0.xyzw = float4((cb1[2].x * r0.y + r1.x), (cb1[2].y * r0.y + r1.y), (cb1[2].z * r0.y + r1.z), (cb1[2].w * r0.y + r1.w));
    r1.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    o.f_TEXCOORD0.xyz = float3((cb1[3].x * v.a0.w + r0.x), (cb1[3].y * v.a0.w + r0.y), (cb1[3].z * v.a0.w + r0.z));
    r0.xyzw = float4((r1.y * cb2[18].x), (r1.y * cb2[18].y), (r1.y * cb2[18].z), (r1.y * cb2[18].w));
    r0.xyzw = float4((cb2[17].x * r1.x + r0.x), (cb2[17].y * r1.x + r0.y), (cb2[17].z * r1.x + r0.z), (cb2[17].w * r1.x + r0.w));
    r0.xyzw = float4((cb2[19].x * r1.z + r0.x), (cb2[19].y * r1.z + r0.y), (cb2[19].z * r1.z + r0.z), (cb2[19].w * r1.z + r0.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r1.w + r0.x), (cb2[20].y * r1.w + r0.y), (cb2[20].z * r1.w + r0.z), (cb2[20].w * r1.w + r0.w));
    r0.x = ((cb1[1].x * cb1[1].x) + (cb1[1].y * cb1[1].y) + (cb1[1].z * cb1[1].z));
    r0.x = rsqrt(r0.x);
    r0.xyz = float3((r0.x * cb1[1].x), (r0.x * cb1[1].y), (r0.x * cb1[1].z));
    o.f_TEXCOORD1.xyz = float3(r0.x, r0.y, r0.z);
    r1.xyz = float3((r0.z * 0.0), (r0.x * 1.0), (r0.y * 0.0));
    o.f_TEXCOORD2.xyz = float3((r0.y * 1.0 + -(r1.x)), (r0.z * 0.0 + -(r1.y)), (r0.x * 0.0 + -(r1.z)));
    o.f_TEXCOORD2.w = -1.0;
    o.f_TEXCCOORD3.zw = float2(v.a2.z, v.a2.w);
    o.f_TEXCOORD8.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    o.f_TEXCOORD11.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    o.f_SV_InstanceID0.x = v3.x;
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
    float4 r10 = 0.0;
    float4 r11 = 0.0;
    float4 r12 = 0.0;
    float4 r13 = 0.0;
    float4 r14 = 0.0;
    float4 r15 = 0.0;
    float4 r16 = 0.0;
    float4 r17 = 0.0;
    float4 r18 = 0.0;
    float4 r19 = 0.0;
    float4 r20 = 0.0;
    float4 r21 = 0.0;
    float4 r22 = 0.0;
    float4 r23 = 0.0;
    float4 r24 = 0.0;
    float4 r25 = 0.0;
    float4 r26 = 0.0;
    float4 r27 = 0.0;
    float4 r28 = 0.0;
    float4 r29 = 0.0;
    float4 r30 = 0.0;
    float4 r31 = 0.0;
    float4 r32 = 0.0;
    float4 r33 = 0.0;
    float4 r34 = 0.0;
    float4 r35 = 0.0;
    float4 r36 = 0.0;
    float4 r37 = 0.0;
    float4 r38 = 0.0;
    float4 r39 = 0.0;
    float4 r40 = 0.0;
    float4 r41 = 0.0;
    float4 r42 = 0.0;
    float4 r43 = 0.0;
    float4 r44 = 0.0;
    float4 r45 = 0.0;
    float4 r46 = 0.0;
    float4 r47 = 0.0;
    float4 r48 = 0.0;
    float4 cb0[13];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_UVScale.x, _UVScale.y, _UVScale.z, _UVScale.w);
    cb0[7] = float4(_Contrast, 0.0, 0.0, 0.0);
    cb0[8] = float4(_Control0_TexelSize.x, _Control0_TexelSize.y, _Control0_TexelSize.z, _Control0_TexelSize.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(_PerTexProps_TexelSize.x, _PerTexProps_TexelSize.y, _PerTexProps_TexelSize.z, _PerTexProps_TexelSize.w);
    cb0[11] = float4(_TriplanarContrast, 0.0, 0.0, 0.0);
    cb0[12] = float4(_TriplanarUVScale.x, _TriplanarUVScale.y, _TriplanarUVScale.z, _TriplanarUVScale.w);
    float4 cb1[5];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    float4 cb2[47];
    cb2[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
    cb2[1] = float4(_LightPositionRange.x, _LightPositionRange.y, _LightPositionRange.z, _LightPositionRange.w);
    cb2[2] = float4(_LightProjectionParams.x, _LightProjectionParams.y, _LightProjectionParams.z, _LightProjectionParams.w);
    cb2[3] = float4(unity_4LightPosX0.x, unity_4LightPosX0.y, unity_4LightPosX0.z, unity_4LightPosX0.w);
    cb2[4] = float4(unity_4LightPosY0.x, unity_4LightPosY0.y, unity_4LightPosY0.z, unity_4LightPosY0.w);
    cb2[5] = float4(unity_4LightPosZ0.x, unity_4LightPosZ0.y, unity_4LightPosZ0.z, unity_4LightPosZ0.w);
    cb2[6] = float4(unity_4LightAtten0.x, unity_4LightAtten0.y, unity_4LightAtten0.z, unity_4LightAtten0.w);
    cb2[7] = float4(unity_LightColor[0].x, unity_LightColor[0].y, unity_LightColor[0].z, unity_LightColor[0].w);
    cb2[8] = float4(unity_LightColor[1].x, unity_LightColor[1].y, unity_LightColor[1].z, unity_LightColor[1].w);
    cb2[9] = float4(unity_LightColor[2].x, unity_LightColor[2].y, unity_LightColor[2].z, unity_LightColor[2].w);
    cb2[10] = float4(unity_LightColor[3].x, unity_LightColor[3].y, unity_LightColor[3].z, unity_LightColor[3].w);
    cb2[11] = float4(unity_LightColor[4].x, unity_LightColor[4].y, unity_LightColor[4].z, unity_LightColor[4].w);
    cb2[12] = float4(unity_LightColor[5].x, unity_LightColor[5].y, unity_LightColor[5].z, unity_LightColor[5].w);
    cb2[13] = float4(unity_LightColor[6].x, unity_LightColor[6].y, unity_LightColor[6].z, unity_LightColor[6].w);
    cb2[14] = float4(unity_LightColor[7].x, unity_LightColor[7].y, unity_LightColor[7].z, unity_LightColor[7].w);
    cb2[15] = float4(unity_LightPosition[0].x, unity_LightPosition[0].y, unity_LightPosition[0].z, unity_LightPosition[0].w);
    cb2[16] = float4(unity_LightPosition[1].x, unity_LightPosition[1].y, unity_LightPosition[1].z, unity_LightPosition[1].w);
    cb2[17] = float4(unity_LightPosition[2].x, unity_LightPosition[2].y, unity_LightPosition[2].z, unity_LightPosition[2].w);
    cb2[18] = float4(unity_LightPosition[3].x, unity_LightPosition[3].y, unity_LightPosition[3].z, unity_LightPosition[3].w);
    cb2[19] = float4(unity_LightPosition[4].x, unity_LightPosition[4].y, unity_LightPosition[4].z, unity_LightPosition[4].w);
    cb2[20] = float4(unity_LightPosition[5].x, unity_LightPosition[5].y, unity_LightPosition[5].z, unity_LightPosition[5].w);
    cb2[21] = float4(unity_LightPosition[6].x, unity_LightPosition[6].y, unity_LightPosition[6].z, unity_LightPosition[6].w);
    cb2[22] = float4(unity_LightPosition[7].x, unity_LightPosition[7].y, unity_LightPosition[7].z, unity_LightPosition[7].w);
    cb2[23] = float4(unity_LightAtten[0].x, unity_LightAtten[0].y, unity_LightAtten[0].z, unity_LightAtten[0].w);
    cb2[24] = float4(unity_LightAtten[1].x, unity_LightAtten[1].y, unity_LightAtten[1].z, unity_LightAtten[1].w);
    cb2[25] = float4(unity_LightAtten[2].x, unity_LightAtten[2].y, unity_LightAtten[2].z, unity_LightAtten[2].w);
    cb2[26] = float4(unity_LightAtten[3].x, unity_LightAtten[3].y, unity_LightAtten[3].z, unity_LightAtten[3].w);
    cb2[27] = float4(unity_LightAtten[4].x, unity_LightAtten[4].y, unity_LightAtten[4].z, unity_LightAtten[4].w);
    cb2[28] = float4(unity_LightAtten[5].x, unity_LightAtten[5].y, unity_LightAtten[5].z, unity_LightAtten[5].w);
    cb2[29] = float4(unity_LightAtten[6].x, unity_LightAtten[6].y, unity_LightAtten[6].z, unity_LightAtten[6].w);
    cb2[30] = float4(unity_LightAtten[7].x, unity_LightAtten[7].y, unity_LightAtten[7].z, unity_LightAtten[7].w);
    cb2[31] = float4(unity_SpotDirection[0].x, unity_SpotDirection[0].y, unity_SpotDirection[0].z, unity_SpotDirection[0].w);
    cb2[32] = float4(unity_SpotDirection[1].x, unity_SpotDirection[1].y, unity_SpotDirection[1].z, unity_SpotDirection[1].w);
    cb2[33] = float4(unity_SpotDirection[2].x, unity_SpotDirection[2].y, unity_SpotDirection[2].z, unity_SpotDirection[2].w);
    cb2[34] = float4(unity_SpotDirection[3].x, unity_SpotDirection[3].y, unity_SpotDirection[3].z, unity_SpotDirection[3].w);
    cb2[35] = float4(unity_SpotDirection[4].x, unity_SpotDirection[4].y, unity_SpotDirection[4].z, unity_SpotDirection[4].w);
    cb2[36] = float4(unity_SpotDirection[5].x, unity_SpotDirection[5].y, unity_SpotDirection[5].z, unity_SpotDirection[5].w);
    cb2[37] = float4(unity_SpotDirection[6].x, unity_SpotDirection[6].y, unity_SpotDirection[6].z, unity_SpotDirection[6].w);
    cb2[38] = float4(unity_SpotDirection[7].x, unity_SpotDirection[7].y, unity_SpotDirection[7].z, unity_SpotDirection[7].w);
    cb2[39] = float4(unity_SHAr.x, unity_SHAr.y, unity_SHAr.z, unity_SHAr.w);
    cb2[40] = float4(unity_SHAg.x, unity_SHAg.y, unity_SHAg.z, unity_SHAg.w);
    cb2[41] = float4(unity_SHAb.x, unity_SHAb.y, unity_SHAb.z, unity_SHAb.w);
    cb2[42] = float4(unity_SHBr.x, unity_SHBr.y, unity_SHBr.z, unity_SHBr.w);
    cb2[43] = float4(unity_SHBg.x, unity_SHBg.y, unity_SHBg.z, unity_SHBg.w);
    cb2[44] = float4(unity_SHBb.x, unity_SHBb.y, unity_SHBb.z, unity_SHBb.w);
    cb2[45] = float4(unity_SHC.x, unity_SHC.y, unity_SHC.z, unity_SHC.w);
    cb2[46] = float4(unity_OcclusionMaskSelector.x, unity_OcclusionMaskSelector.y, unity_OcclusionMaskSelector.z, unity_OcclusionMaskSelector.w);
    float4 cb3[8];
    cb3[0] = float4(unity_SpecCube0_BoxMax.x, unity_SpecCube0_BoxMax.y, unity_SpecCube0_BoxMax.z, unity_SpecCube0_BoxMax.w);
    cb3[1] = float4(unity_SpecCube0_BoxMin.x, unity_SpecCube0_BoxMin.y, unity_SpecCube0_BoxMin.z, unity_SpecCube0_BoxMin.w);
    cb3[2] = float4(unity_SpecCube0_ProbePosition.x, unity_SpecCube0_ProbePosition.y, unity_SpecCube0_ProbePosition.z, unity_SpecCube0_ProbePosition.w);
    cb3[3] = float4(unity_SpecCube0_HDR.x, unity_SpecCube0_HDR.y, unity_SpecCube0_HDR.z, unity_SpecCube0_HDR.w);
    cb3[4] = float4(unity_SpecCube1_BoxMax.x, unity_SpecCube1_BoxMax.y, unity_SpecCube1_BoxMax.z, unity_SpecCube1_BoxMax.w);
    cb3[5] = float4(unity_SpecCube1_BoxMin.x, unity_SpecCube1_BoxMin.y, unity_SpecCube1_BoxMin.z, unity_SpecCube1_BoxMin.w);
    cb3[6] = float4(unity_SpecCube1_ProbePosition.x, unity_SpecCube1_ProbePosition.y, unity_SpecCube1_ProbePosition.z, unity_SpecCube1_ProbePosition.w);
    cb3[7] = float4(unity_SpecCube1_HDR.x, unity_SpecCube1_HDR.y, unity_SpecCube1_HDR.z, unity_SpecCube1_HDR.w);
    float4 cb4[7];
    cb4[0] = float4(unity_ProbeVolumeParams.x, unity_ProbeVolumeParams.y, unity_ProbeVolumeParams.z, unity_ProbeVolumeParams.w);
    cb4[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);
    cb4[2] = float4(unity_ProbeVolumeWorldToObject[0][1], unity_ProbeVolumeWorldToObject[1][1], unity_ProbeVolumeWorldToObject[2][1], unity_ProbeVolumeWorldToObject[3][1]);
    cb4[3] = float4(unity_ProbeVolumeWorldToObject[0][2], unity_ProbeVolumeWorldToObject[1][2], unity_ProbeVolumeWorldToObject[2][2], unity_ProbeVolumeWorldToObject[3][2]);
    cb4[4] = float4(unity_ProbeVolumeWorldToObject[0][3], unity_ProbeVolumeWorldToObject[1][3], unity_ProbeVolumeWorldToObject[2][3], unity_ProbeVolumeWorldToObject[3][3]);
    cb4[5] = float4(unity_ProbeVolumeSizeInv.x, unity_ProbeVolumeSizeInv.y, unity_ProbeVolumeSizeInv.z, 0.0);
    cb4[6] = float4(unity_ProbeVolumeMin.x, unity_ProbeVolumeMin.y, unity_ProbeVolumeMin.z, 0.0);
    r0.xyz = float3((i.f_TEXCOORD1.y * i.f_TEXCOORD2.z), (i.f_TEXCOORD1.z * i.f_TEXCOORD2.x), (i.f_TEXCOORD1.x * i.f_TEXCOORD2.y));
    r0.xyz = float3((i.f_TEXCOORD2.y * i.f_TEXCOORD1.z + -(r0.x)), (i.f_TEXCOORD2.z * i.f_TEXCOORD1.x + -(r0.y)), (i.f_TEXCOORD2.x * i.f_TEXCOORD1.y + -(r0.z)));
    r0.xyz = float3((r0.x * i.f_TEXCOORD2.w), (r0.y * i.f_TEXCOORD2.w), (r0.z * i.f_TEXCOORD2.w));
    r1.xyz = float3((-(i.f_TEXCOORD0.x) + cb1[4].x), (-(i.f_TEXCOORD0.y) + cb1[4].y), (-(i.f_TEXCOORD0.z) + cb1[4].z));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.w = rsqrt(r0.w);
    r2.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    r3.xy = float2((cb0[8].z + -1.0), (cb0[8].w + -1.0));
    r3.xy = float2((i.f_TEXCCOORD3.x * r3.x + 0.5), (i.f_TEXCCOORD3.y * r3.y + 0.5));
    r3.xy = float2((r3.x * cb0[8].x), (r3.y * cb0[8].y));
    _smp = _Control0.Sample(sampler__Control0, float2(r3.x, r3.y));
    r4.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    _smp = _Control1.Sample(sampler__Control1, float2(r3.x, r3.y));
    r3.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    r5.xy = float2((i.f_TEXCCOORD3.x * cb0[6].x + cb0[6].z), (i.f_TEXCCOORD3.y * cb0[6].y + cb0[6].w));
    r1.w = asfloat((((r4.y) >= (0.0)) ? 0xFFFFFFFFu : 0u));
    r6.y = asfloat((asuint(r4.y) & asuint(r1.w)));
    r6.zw = float2(0.0, 0.0);
    r7.x = r4.y;
    r7.yzw = float3(0.0, 0.0, 0.0);
    r8.z = asfloat((asuint(r1.w) & asuint(r7.x)));
    r8.xyw = float3(0.0, 0.0, 0.0);
    r8.yz = float2(((asuint(r1.w) != 0u) ? r7.x : r8.y), ((asuint(r1.w) != 0u) ? r7.w : r8.z));
    r7.xyzw = float4(((asuint(r1.w) != 0u) ? r7.x : r8.x), ((asuint(r1.w) != 0u) ? r7.y : r8.y), ((asuint(r1.w) != 0u) ? r7.z : r8.z), ((asuint(r1.w) != 0u) ? r7.w : r8.w));
    r6.xy = float2(((asuint(r1.w) != 0u) ? 0.0 : r6.y), ((asuint(r1.w) != 0u) ? 0.0 : r6.w));
    r8.y = 0.0;
    r9.xyz = float3(asfloat((((r4.z) >= (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.z) >= (r7.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.z) >= (r7.z)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((((r4.z) >= (r6.x)) ? 0xFFFFFFFFu : 0u));
    r10.x = r4.z;
    r10.zw = float2(1.0, 0.0);
    r6.yw = float2(((asuint(r1.w) != 0u) ? r10.x : r6.x), ((asuint(r1.w) != 0u) ? r10.z : r6.y));
    r10.y = r7.z;
    r6.x = r10.y;
    r6.xyzw = float4(((asuint(r9.z) != 0u) ? r10.y : r6.y), ((asuint(r9.z) != 0u) ? r10.x : r6.x), ((asuint(r9.z) != 0u) ? r10.z : r6.z), ((asuint(r9.z) != 0u) ? r10.w : r6.w));
    r8.xzw = float3(r6.x, r6.z, r6.w);
    r8.xyzw = float4(((asuint(r9.y) != 0u) ? r10.y : r8.x), ((asuint(r9.y) != 0u) ? r10.z : r8.y), ((asuint(r9.y) != 0u) ? r10.w : r8.z), ((asuint(r9.y) != 0u) ? r10.w : r8.w));
    r6.x = r10.x;
    r6.z = r7.y;
    r7.yz = float2(((asuint(r9.y) != 0u) ? r6.x : r6.z), ((asuint(r9.y) != 0u) ? r6.z : r6.y));
    r6.y = r7.x;
    r6.w = 1.0;
    r6.xyzw = float4(((asuint(r9.x) != 0u) ? r6.x : r7.x), ((asuint(r9.x) != 0u) ? r6.w : r7.w), ((asuint(r9.x) != 0u) ? r6.y : r7.y), ((asuint(r9.x) != 0u) ? r6.z : r7.z));
    r7.xyzw = float4(((asuint(r9.x) != 0u) ? r10.y : r8.x), ((asuint(r9.x) != 0u) ? r10.w : r8.z), ((asuint(r9.x) != 0u) ? r10.w : r8.y), ((asuint(r9.x) != 0u) ? r10.w : r8.w));
    r8.xyz = float3(asfloat((((r4.w) >= (r6.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.w) >= (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.w) >= (r6.w)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((((r4.w) >= (r7.x)) ? 0xFFFFFFFFu : 0u));
    r9.x = r4.w;
    r9.z = 2.0;
    r10.yw = float2(((asuint(r1.w) != 0u) ? r9.x : r7.x), ((asuint(r1.w) != 0u) ? r9.z : r7.w));
    r9.y = r6.w;
    r9.w = r7.y;
    r10.xz = float2(r9.y, r9.w);
    r10.xyzw = float4(((asuint(r8.z) != 0u) ? r9.y : r10.y), ((asuint(r8.z) != 0u) ? r9.x : r10.x), ((asuint(r8.z) != 0u) ? r9.z : r10.z), ((asuint(r8.z) != 0u) ? r9.w : r10.w));
    r7.xyw = float3(r9.y, r9.z, r9.w);
    r11.xzw = float3(r10.x, r10.z, r10.w);
    r11.y = r7.z;
    r11.xyzw = float4(((asuint(r8.y) != 0u) ? r7.x : r11.x), ((asuint(r8.y) != 0u) ? r7.y : r11.y), ((asuint(r8.y) != 0u) ? r7.z : r11.z), ((asuint(r8.y) != 0u) ? r7.w : r11.w));
    r10.x = r9.x;
    r10.z = r6.z;
    r6.zw = float2(((asuint(r8.y) != 0u) ? r10.x : r10.z), ((asuint(r8.y) != 0u) ? r10.z : r10.y));
    r10.y = r6.x;
    r10.w = 2.0;
    r9.xyzw = float4(((asuint(r8.x) != 0u) ? r10.x : r6.x), ((asuint(r8.x) != 0u) ? r10.w : r6.y), ((asuint(r8.x) != 0u) ? r10.y : r6.z), ((asuint(r8.x) != 0u) ? r10.z : r6.w));
    r6.xzw = float3(r7.x, r7.z, r7.w);
    r6.xyzw = float4(((asuint(r8.x) != 0u) ? r6.x : r11.x), ((asuint(r8.x) != 0u) ? r6.z : r11.z), ((asuint(r8.x) != 0u) ? r6.y : r11.y), ((asuint(r8.x) != 0u) ? r6.w : r11.w));
    r7.xyz = float3(asfloat((((r4.x) >= (r9.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.x) >= (r9.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.x) >= (r9.w)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((((r4.x) >= (r6.x)) ? 0xFFFFFFFFu : 0u));
    r4.z = 3.0;
    r8.yw = float2(((asuint(r1.w) != 0u) ? r4.x : r6.x), ((asuint(r1.w) != 0u) ? r4.z : r6.w));
    r4.y = r9.w;
    r4.w = r6.y;
    r8.xz = float2(r4.y, r4.w);
    r8.xyzw = float4(((asuint(r7.z) != 0u) ? r4.y : r8.y), ((asuint(r7.z) != 0u) ? r4.x : r8.x), ((asuint(r7.z) != 0u) ? r4.z : r8.z), ((asuint(r7.z) != 0u) ? r4.w : r8.w));
    r6.xyw = float3(r4.y, r4.z, r4.w);
    r10.xzw = float3(r8.x, r8.z, r8.w);
    r10.y = r6.z;
    r10.xyzw = float4(((asuint(r7.y) != 0u) ? r6.x : r10.x), ((asuint(r7.y) != 0u) ? r6.y : r10.y), ((asuint(r7.y) != 0u) ? r6.z : r10.z), ((asuint(r7.y) != 0u) ? r6.w : r10.w));
    r8.x = r4.x;
    r8.z = r9.z;
    r9.zw = float2(((asuint(r7.y) != 0u) ? r8.x : r8.z), ((asuint(r7.y) != 0u) ? r8.z : r8.y));
    r8.y = r9.x;
    r8.w = 3.0;
    r4.xyzw = float4(((asuint(r7.x) != 0u) ? r8.x : r9.x), ((asuint(r7.x) != 0u) ? r8.w : r9.y), ((asuint(r7.x) != 0u) ? r8.y : r9.z), ((asuint(r7.x) != 0u) ? r8.z : r9.w));
    r9.xzw = float3(r6.x, r6.z, r6.w);
    r6.xyzw = float4(((asuint(r7.x) != 0u) ? r9.x : r10.x), ((asuint(r7.x) != 0u) ? r9.z : r10.z), ((asuint(r7.x) != 0u) ? r9.y : r10.y), ((asuint(r7.x) != 0u) ? r9.w : r10.w));
    r7.xyz = float3(asfloat((((r3.y) >= (r4.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.y) >= (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.y) >= (r4.w)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((((r3.y) >= (r6.x)) ? 0xFFFFFFFFu : 0u));
    r8.x = r3.y;
    r8.z = 4.0;
    r9.yw = float2(((asuint(r1.w) != 0u) ? r8.x : r6.x), ((asuint(r1.w) != 0u) ? r8.z : r6.w));
    r8.y = r4.w;
    r8.w = r6.y;
    r9.xz = float2(r8.y, r8.w);
    r9.xyzw = float4(((asuint(r7.z) != 0u) ? r8.y : r9.y), ((asuint(r7.z) != 0u) ? r8.x : r9.x), ((asuint(r7.z) != 0u) ? r8.z : r9.z), ((asuint(r7.z) != 0u) ? r8.w : r9.w));
    r6.xyw = float3(r8.y, r8.z, r8.w);
    r10.xzw = float3(r9.x, r9.z, r9.w);
    r10.y = r6.z;
    r10.xyzw = float4(((asuint(r7.y) != 0u) ? r6.x : r10.x), ((asuint(r7.y) != 0u) ? r6.y : r10.y), ((asuint(r7.y) != 0u) ? r6.z : r10.z), ((asuint(r7.y) != 0u) ? r6.w : r10.w));
    r9.x = r8.x;
    r9.z = r4.z;
    r4.zw = float2(((asuint(r7.y) != 0u) ? r9.x : r9.z), ((asuint(r7.y) != 0u) ? r9.z : r9.y));
    r9.y = r4.x;
    r9.w = 4.0;
    r8.xyzw = float4(((asuint(r7.x) != 0u) ? r9.x : r4.x), ((asuint(r7.x) != 0u) ? r9.w : r4.y), ((asuint(r7.x) != 0u) ? r9.y : r4.z), ((asuint(r7.x) != 0u) ? r9.z : r4.w));
    r4.xzw = float3(r6.x, r6.z, r6.w);
    r4.xyzw = float4(((asuint(r7.x) != 0u) ? r4.x : r10.x), ((asuint(r7.x) != 0u) ? r4.z : r10.z), ((asuint(r7.x) != 0u) ? r4.y : r10.y), ((asuint(r7.x) != 0u) ? r4.w : r10.w));
    r6.xyz = float3(asfloat((((r3.z) >= (r8.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.z) >= (r8.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.z) >= (r8.w)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((((r3.z) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r7.x = r3.z;
    r7.z = 5.0;
    r9.yw = float2(((asuint(r1.w) != 0u) ? r7.x : r4.x), ((asuint(r1.w) != 0u) ? r7.z : r4.w));
    r7.y = r8.w;
    r7.w = r4.y;
    r9.xz = float2(r7.y, r7.w);
    r9.xyzw = float4(((asuint(r6.z) != 0u) ? r7.y : r9.y), ((asuint(r6.z) != 0u) ? r7.x : r9.x), ((asuint(r6.z) != 0u) ? r7.z : r9.z), ((asuint(r6.z) != 0u) ? r7.w : r9.w));
    r4.xyw = float3(r7.y, r7.z, r7.w);
    r10.xzw = float3(r9.x, r9.z, r9.w);
    r10.y = r4.z;
    r10.xyzw = float4(((asuint(r6.y) != 0u) ? r4.x : r10.x), ((asuint(r6.y) != 0u) ? r4.y : r10.y), ((asuint(r6.y) != 0u) ? r4.z : r10.z), ((asuint(r6.y) != 0u) ? r4.w : r10.w));
    r9.x = r7.x;
    r9.z = r8.z;
    r8.zw = float2(((asuint(r6.y) != 0u) ? r9.x : r9.z), ((asuint(r6.y) != 0u) ? r9.z : r9.y));
    r9.y = r8.x;
    r9.w = 5.0;
    r7.xyzw = float4(((asuint(r6.x) != 0u) ? r9.x : r8.x), ((asuint(r6.x) != 0u) ? r9.w : r8.y), ((asuint(r6.x) != 0u) ? r9.y : r8.z), ((asuint(r6.x) != 0u) ? r9.z : r8.w));
    r8.xzw = float3(r4.x, r4.z, r4.w);
    r4.xyzw = float4(((asuint(r6.x) != 0u) ? r8.x : r10.x), ((asuint(r6.x) != 0u) ? r8.z : r10.z), ((asuint(r6.x) != 0u) ? r8.y : r10.y), ((asuint(r6.x) != 0u) ? r8.w : r10.w));
    r6.xyz = float3(asfloat((((r3.w) >= (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.w) >= (r7.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.w) >= (r7.w)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((((r3.w) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r8.x = r3.w;
    r8.z = 6.0;
    r9.yw = float2(((asuint(r1.w) != 0u) ? r8.x : r4.x), ((asuint(r1.w) != 0u) ? r8.z : r4.w));
    r8.y = r7.w;
    r8.w = r4.y;
    r9.xz = float2(r8.y, r8.w);
    r9.xyzw = float4(((asuint(r6.z) != 0u) ? r8.y : r9.y), ((asuint(r6.z) != 0u) ? r8.x : r9.x), ((asuint(r6.z) != 0u) ? r8.z : r9.z), ((asuint(r6.z) != 0u) ? r8.w : r9.w));
    r4.xyw = float3(r8.y, r8.z, r8.w);
    r10.xzw = float3(r9.x, r9.z, r9.w);
    r10.y = r4.z;
    r10.xyzw = float4(((asuint(r6.y) != 0u) ? r4.x : r10.x), ((asuint(r6.y) != 0u) ? r4.y : r10.y), ((asuint(r6.y) != 0u) ? r4.z : r10.z), ((asuint(r6.y) != 0u) ? r4.w : r10.w));
    r9.x = r8.x;
    r9.z = r7.z;
    r7.zw = float2(((asuint(r6.y) != 0u) ? r9.x : r9.z), ((asuint(r6.y) != 0u) ? r9.z : r9.y));
    r9.y = r7.x;
    r9.w = 6.0;
    r8.xyzw = float4(((asuint(r6.x) != 0u) ? r9.x : r7.x), ((asuint(r6.x) != 0u) ? r9.w : r7.y), ((asuint(r6.x) != 0u) ? r9.y : r7.z), ((asuint(r6.x) != 0u) ? r9.z : r7.w));
    r7.xzw = float3(r4.x, r4.z, r4.w);
    r4.xyzw = float4(((asuint(r6.x) != 0u) ? r7.x : r10.x), ((asuint(r6.x) != 0u) ? r7.y : r10.y), ((asuint(r6.x) != 0u) ? r7.z : r10.z), ((asuint(r6.x) != 0u) ? r7.w : r10.w));
    r6.xyz = float3(asfloat((((r3.x) >= (r8.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.x) >= (r8.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r3.x) >= (r8.w)) ? 0xFFFFFFFFu : 0u)));
    r1.w = asfloat((((r3.x) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r3.z = 7.0;
    r7.yw = float2(((asuint(r1.w) != 0u) ? r3.x : r4.x), ((asuint(r1.w) != 0u) ? r3.z : r4.w));
    r3.y = r8.w;
    r3.w = r4.z;
    r7.xz = float2(r3.y, r3.w);
    r7.xyzw = float4(((asuint(r6.z) != 0u) ? r3.x : r7.x), ((asuint(r6.z) != 0u) ? r3.y : r7.y), ((asuint(r6.z) != 0u) ? r3.z : r7.z), ((asuint(r6.z) != 0u) ? r3.w : r7.w));
    r9.xw = float2(r3.x, r3.y);
    r9.yz = float2(r8.x, r8.z);
    r10.xy = float2(r9.y, r9.z);
    r10.zw = float2(r7.x, r7.y);
    r10.yzw = float3(((asuint(r6.y) != 0u) ? r9.x : r10.y), ((asuint(r6.y) != 0u) ? r9.z : r10.z), ((asuint(r6.y) != 0u) ? r9.w : r10.w));
    r8.xw = float2(r3.z, r3.w);
    r8.z = r4.y;
    r7.y = r8.z;
    r3.yzw = float3(((asuint(r6.y) != 0u) ? r8.x : r7.y), ((asuint(r6.y) != 0u) ? r8.z : r7.z), ((asuint(r6.y) != 0u) ? r8.w : r7.w));
    r3.x = r8.y;
    r3.xyzw = float4(((asuint(r6.x) != 0u) ? r8.x : r3.x), ((asuint(r6.x) != 0u) ? r8.y : r3.y), ((asuint(r6.x) != 0u) ? r8.z : r3.z), ((asuint(r6.x) != 0u) ? r8.w : r3.w));
    r4.xyzw = float4(((asuint(r6.x) != 0u) ? r9.x : r10.x), ((asuint(r6.x) != 0u) ? r9.y : r10.y), ((asuint(r6.x) != 0u) ? r9.z : r10.z), ((asuint(r6.x) != 0u) ? r9.w : r10.w));
    r1.w = asfloat((((0.0) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r4.xyzw = float4(((asuint(r1.w) != 0u) ? 1.0 : r4.x), ((asuint(r1.w) != 0u) ? 0.0 : r4.y), ((asuint(r1.w) != 0u) ? 0.0 : r4.z), ((asuint(r1.w) != 0u) ? 0.0 : r4.w));
    r1.w = ((r4.x * r4.x) + (r4.y * r4.y) + (r4.z * r4.z) + (r4.w * r4.w));
    r1.w = rsqrt(r1.w);
    r4.xyzw = float4((r1.w * r4.x), (r1.w * r4.y), (r1.w * r4.z), (r1.w * r4.w));
    r1.w = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r1.w = rsqrt(r1.w);
    r6.xyzw = float4((r1.w * i.f_TEXCOORD1.x), (r1.w * i.f_TEXCOORD1.y), (r1.w * i.f_TEXCOORD1.z), (r1.w * i.f_TEXCOORD1.z));
    r7.xyz = float3(log2(abs(r6.x)), log2(abs(r6.y)), log2(abs(r6.w)));
    r7.xyz = float3((r7.x * abs(cb0[11].x)), (r7.y * abs(cb0[11].x)), (r7.z * abs(cb0[11].x)));
    r7.xyz = float3(exp2(r7.x), exp2(r7.y), exp2(r7.z));
    r1.w = (r7.y + r7.x);
    r1.w = (r7.z + r1.w);
    r1.w = max(r1.w, 0.0010000000474974513);
    r1.w = (1.0 / r1.w);
    r7.xyz = float3((r1.w * r7.x), (r1.w * r7.y), (r1.w * r7.z));
    r6.xyzw = float4(asfloat((((r6.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r6.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r6.z) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r6.w) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r6.xyzw = float4(((asuint(r6.x) != 0u) ? -1.0 : 1.0), ((asuint(r6.y) != 0u) ? -1.0 : 1.0), ((asuint(r6.z) != 0u) ? 1.0 : -1.0), ((asuint(r6.w) != 0u) ? -1.0 : 1.0));
    r8.xy = float2((cb0[12].x * 0.10000000149011612), (cb0[12].y * 0.10000000149011612));
    r8.zw = float2((i.f_TEXCOORD0.x * -1.0), (i.f_TEXCOORD0.z * 1.0));
    r9.yz = float2((r8.z * r8.x + cb0[12].z), (r8.w * r8.y + cb0[12].w));
    r8.xyzw = float4((i.f_TEXCOORD0.z * r8.x + cb0[12].z), (i.f_TEXCOORD0.x * r8.x + cb0[12].z), (i.f_TEXCOORD0.y * r8.y + cb0[12].w), (i.f_TEXCOORD0.y * r8.y + cb0[12].w));
    r9.x = (r6.y * r9.y);
    r8.xy = float2((r6.x * r8.x), (r6.z * r8.y));
    r10.xy = float2(ddx(r8.x), ddx(r8.z));
    r10.zw = float2(ddy(r8.x), ddy(r8.z));
    r11.xy = float2(ddx(r9.x), ddx(r9.z));
    r11.zw = float2(ddy(r9.x), ddy(r9.z));
    r12.xy = float2(ddx(r8.y), ddx(r8.w));
    r12.zw = float2(ddy(r8.y), ddy(r8.w));
    r13.xyzw = float4((r3.x * cb0[10].x), (r3.y * cb0[10].x), (r3.w * cb0[10].x), (r3.z * cb0[10].x));
    r14.x = r13.x;
    r14.yzw = float3((cb0[10].y * 0.5), (cb0[10].y * 9.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.x, r14.y), 0.0);
    r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r16.z = r13.y;
    r16.xw = float2((cb0[10].y * 0.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.z, r16.x), 0.0);
    r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r18.x = r13.w;
    r18.yw = float2((cb0[10].y * 0.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r18.x, r18.y), 0.0);
    r19.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r13.xw = float2((cb0[10].y * 0.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r13.z, r13.x), 0.0);
    r20.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r21.xy = float2((r8.x * r15.x + r15.z), (r8.z * r15.y + r15.w));
    r22.xy = float2((r9.x * r15.x + r15.z), (r9.z * r15.y + r15.w));
    r23.xy = float2((r8.y * r15.x + r15.z), (r8.w * r15.y + r15.w));
    r24.xy = float2((r8.x * r17.x + r17.z), (r8.z * r17.y + r17.w));
    r25.xy = float2((r9.x * r17.x + r17.z), (r9.z * r17.y + r17.w));
    r26.xy = float2((r8.y * r17.x + r17.z), (r8.w * r17.y + r17.w));
    r27.xy = float2((r8.x * r19.x + r19.z), (r8.z * r19.y + r19.w));
    r28.xy = float2((r9.x * r19.x + r19.z), (r9.z * r19.y + r19.w));
    r29.xy = float2((r8.y * r19.x + r19.z), (r8.w * r19.y + r19.w));
    r30.xy = float2((r8.x * r20.x + r20.z), (r8.z * r20.y + r20.w));
    r9.xy = float2((r9.x * r20.x + r20.z), (r9.z * r20.y + r20.w));
    r8.xy = float2((r8.y * r20.x + r20.z), (r8.w * r20.y + r20.w));
    r31.xyzw = float4((r10.x * r15.x), (r10.y * r15.y), (r10.z * r15.x), (r10.w * r15.y));
    r32.xyzw = float4((r10.x * r17.x), (r10.y * r17.y), (r10.z * r17.x), (r10.w * r17.y));
    r33.xyzw = float4((r4.y * r32.x), (r4.y * r32.y), (r4.y * r32.z), (r4.y * r32.w));
    r33.xyzw = float4((r31.x * r4.x + r33.x), (r31.y * r4.x + r33.y), (r31.z * r4.x + r33.z), (r31.w * r4.x + r33.w));
    r34.xyzw = float4((r10.x * r19.x), (r10.y * r19.y), (r10.z * r19.x), (r10.w * r19.y));
    r33.xyzw = float4((r34.x * r4.z + r33.x), (r34.y * r4.z + r33.y), (r34.z * r4.z + r33.z), (r34.w * r4.z + r33.w));
    r10.xyzw = float4((r10.x * r20.x), (r10.y * r20.y), (r10.z * r20.x), (r10.w * r20.y));
    r33.xyzw = float4((r10.x * r4.w + r33.x), (r10.y * r4.w + r33.y), (r10.z * r4.w + r33.z), (r10.w * r4.w + r33.w));
    r35.xyzw = float4((r11.x * r15.x), (r11.y * r15.y), (r11.z * r15.x), (r11.w * r15.y));
    r36.xyzw = float4((r11.x * r17.x), (r11.y * r17.y), (r11.z * r17.x), (r11.w * r17.y));
    r37.xyzw = float4((r4.y * r36.x), (r4.y * r36.y), (r4.y * r36.z), (r4.y * r36.w));
    r37.xyzw = float4((r35.x * r4.x + r37.x), (r35.y * r4.x + r37.y), (r35.z * r4.x + r37.z), (r35.w * r4.x + r37.w));
    r38.xyzw = float4((r11.x * r19.x), (r11.y * r19.y), (r11.z * r19.x), (r11.w * r19.y));
    r37.xyzw = float4((r38.x * r4.z + r37.x), (r38.y * r4.z + r37.y), (r38.z * r4.z + r37.z), (r38.w * r4.z + r37.w));
    r11.xyzw = float4((r11.x * r20.x), (r11.y * r20.y), (r11.z * r20.x), (r11.w * r20.y));
    r37.xyzw = float4((r11.x * r4.w + r37.x), (r11.y * r4.w + r37.y), (r11.z * r4.w + r37.z), (r11.w * r4.w + r37.w));
    r15.xyzw = float4((r12.x * r15.x), (r12.y * r15.y), (r12.z * r15.x), (r12.w * r15.y));
    r17.xyzw = float4((r12.x * r17.x), (r12.y * r17.y), (r12.z * r17.x), (r12.w * r17.y));
    r39.xyzw = float4((r4.y * r17.x), (r4.y * r17.y), (r4.y * r17.z), (r4.y * r17.w));
    r39.xyzw = float4((r15.x * r4.x + r39.x), (r15.y * r4.x + r39.y), (r15.z * r4.x + r39.z), (r15.w * r4.x + r39.w));
    r19.xyzw = float4((r12.x * r19.x), (r12.y * r19.y), (r12.z * r19.x), (r12.w * r19.y));
    r39.xyzw = float4((r19.x * r4.z + r39.x), (r19.y * r4.z + r39.y), (r19.z * r4.z + r39.z), (r19.w * r4.z + r39.w));
    r12.xyzw = float4((r12.x * r20.x), (r12.y * r20.y), (r12.z * r20.x), (r12.w * r20.y));
    r20.xyzw = float4((r12.x * r4.w + r39.x), (r12.y * r4.w + r39.y), (r12.z * r4.w + r39.z), (r12.w * r4.w + r39.w));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.x, r14.z), 0.0);
    r39.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r14.yz = float2(asfloat((((0.6600000262260437) < (r39.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r39.x)) ? 0xFFFFFFFFu : 0u)));
    r1.w = (r7.z + r7.x);
    r1.w = max(r1.w, 0.0010000000474974513);
    r1.w = (1.0 / r1.w);
    r39.xz = float2((r1.w * r7.x), (r1.w * r7.z));
    r39.y = 0.0;
    r40.xyz = float3(((asuint(r14.z) != 0u) ? r39.x : r7.x), ((asuint(r14.z) != 0u) ? r39.y : r7.y), ((asuint(r14.z) != 0u) ? r39.z : r7.z));
    r40.xyz = float3(((asuint(r14.y) != 0u) ? 0.0 : r40.x), ((asuint(r14.y) != 0u) ? 1.0 : r40.y), ((asuint(r14.y) != 0u) ? 0.0 : r40.z));
    r41.xyz = float3(asfloat((((0.0010000000474974513) < (r40.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r41.x) != 0u) {
        r21.z = r3.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r21.x, r21.y, r21.z), float3(r33.x, r33.y, r33.x), float3(r33.z, r33.w, r33.z));
        r42.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r42.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r41.y) != 0u) {
        r22.z = r3.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r22.x, r22.y, r22.z), float3(r37.x, r37.y, r37.x), float3(r37.z, r37.w, r37.z));
        r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r43.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r41.z) != 0u) {
        r23.z = r3.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r23.x, r23.y, r23.z), float3(r20.x, r20.y, r20.x), float3(r20.z, r20.w, r20.z));
        r41.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r41.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r1.w = ((r40.x * 1.0) + (r40.y * 1.0) + (r40.z * 1.0));
    r40.xyz = float3((r40.x / r1.w), (r40.y / r1.w), (r40.z / r1.w));
    r44.x = r42.w;
    r44.y = r43.w;
    r44.z = r41.w;
    r40.xyz = float3((r40.x * 3.0 + r44.x), (r40.y * 3.0 + r44.y), (r40.z * 3.0 + r44.z));
    r1.w = max(r40.y, r40.x);
    r1.w = max(r40.z, r1.w);
    r1.w = (r1.w + -(cb0[7].x));
    r40.xyz = float3((-(r1.w) + r40.x), (-(r1.w) + r40.y), (-(r1.w) + r40.z));
    r40.xyz = float3(max(r40.x, 0.0), max(r40.y, 0.0), max(r40.z, 0.0));
    r1.w = ((r40.x * 1.0) + (r40.y * 1.0) + (r40.z * 1.0));
    r40.xyz = float3((r40.x / r1.w), (r40.y / r1.w), (r40.z / r1.w));
    r43.xyzw = float4((r40.y * r43.x), (r40.y * r43.y), (r40.y * r43.z), (r40.y * r43.w));
    r42.xyzw = float4((r42.x * r40.x + r43.x), (r42.y * r40.x + r43.y), (r42.z * r40.x + r43.z), (r42.w * r40.x + r43.w));
    r41.xyzw = float4((r41.x * r40.z + r42.x), (r41.y * r40.z + r42.y), (r41.z * r40.z + r42.z), (r41.w * r40.z + r42.w));
    r42.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r42.x) != 0u) {
        r16.y = (cb0[10].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.z, r16.y), 0.0);
        r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r14.yz = float2(asfloat((((0.6600000262260437) < (r43.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r43.x)) ? 0xFFFFFFFFu : 0u)));
        r43.xyz = float3(((asuint(r14.z) != 0u) ? r39.x : r7.x), ((asuint(r14.z) != 0u) ? r39.y : r7.y), ((asuint(r14.z) != 0u) ? r39.z : r7.z));
        r43.xyz = float3(((asuint(r14.y) != 0u) ? 0.0 : r43.x), ((asuint(r14.y) != 0u) ? 1.0 : r43.y), ((asuint(r14.y) != 0u) ? 0.0 : r43.z));
        r44.xyz = float3(asfloat((((0.0010000000474974513) < (r43.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r43.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r43.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r44.x) != 0u) {
            r24.z = r3.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r24.x, r24.y, r24.z), float3(r33.x, r33.y, r33.x), float3(r33.z, r33.w, r33.z));
            r45.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r45.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r44.y) != 0u) {
            r25.z = r3.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r25.x, r25.y, r25.z), float3(r37.x, r37.y, r37.x), float3(r37.z, r37.w, r37.z));
            r46.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r46.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r44.z) != 0u) {
            r26.z = r3.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r26.x, r26.y, r26.z), float3(r20.x, r20.y, r20.x), float3(r20.z, r20.w, r20.z));
            r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r44.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r1.w = ((r43.x * 1.0) + (r43.y * 1.0) + (r43.z * 1.0));
        r43.xyz = float3((r43.x / r1.w), (r43.y / r1.w), (r43.z / r1.w));
        r47.x = r45.w;
        r47.y = r46.w;
        r47.z = r44.w;
        r43.xyz = float3((r43.x * 3.0 + r47.x), (r43.y * 3.0 + r47.y), (r43.z * 3.0 + r47.z));
        r1.w = max(r43.y, r43.x);
        r1.w = max(r43.z, r1.w);
        r1.w = (r1.w + -(cb0[7].x));
        r43.xyz = float3((-(r1.w) + r43.x), (-(r1.w) + r43.y), (-(r1.w) + r43.z));
        r43.xyz = float3(max(r43.x, 0.0), max(r43.y, 0.0), max(r43.z, 0.0));
        r1.w = ((r43.x * 1.0) + (r43.y * 1.0) + (r43.z * 1.0));
        r43.xyz = float3((r43.x / r1.w), (r43.y / r1.w), (r43.z / r1.w));
        r46.xyzw = float4((r43.y * r46.x), (r43.y * r46.y), (r43.y * r46.z), (r43.y * r46.w));
        r45.xyzw = float4((r45.x * r43.x + r46.x), (r45.y * r43.x + r46.y), (r45.z * r43.x + r46.z), (r45.w * r43.x + r46.w));
        r44.xyzw = float4((r44.x * r43.z + r45.x), (r44.y * r43.z + r45.y), (r44.z * r43.z + r45.z), (r44.w * r43.z + r45.w));
    } else {
        r43.xyz = float3(r7.x, r7.y, r7.z);
        r44.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r42.y) != 0u) {
        r18.z = (cb0[10].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r18.x, r18.z), 0.0);
        r45.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r14.yz = float2(asfloat((((0.6600000262260437) < (r45.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r45.x)) ? 0xFFFFFFFFu : 0u)));
        r42.xyw = float3(((asuint(r14.z) != 0u) ? r39.x : r7.x), ((asuint(r14.z) != 0u) ? r39.y : r7.y), ((asuint(r14.z) != 0u) ? r39.z : r7.z));
        r42.xyw = float3(((asuint(r14.y) != 0u) ? 0.0 : r42.x), ((asuint(r14.y) != 0u) ? 1.0 : r42.y), ((asuint(r14.y) != 0u) ? 0.0 : r42.w));
        r45.xyz = float3(asfloat((((0.0010000000474974513) < (r42.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r42.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r42.w)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r45.x) != 0u) {
            r27.z = r3.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r27.x, r27.y, r27.z), float3(r33.x, r33.y, r33.x), float3(r33.z, r33.w, r33.z));
            r46.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r46.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r45.y) != 0u) {
            r28.z = r3.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r28.x, r28.y, r28.z), float3(r37.x, r37.y, r37.x), float3(r37.z, r37.w, r37.z));
            r47.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r47.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r45.z) != 0u) {
            r29.z = r3.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r29.x, r29.y, r29.z), float3(r20.x, r20.y, r20.x), float3(r20.z, r20.w, r20.z));
            r45.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r45.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r1.w = ((r42.x * 1.0) + (r42.y * 1.0) + (r42.w * 1.0));
        r42.xyw = float3((r42.x / r1.w), (r42.y / r1.w), (r42.w / r1.w));
        r48.x = r46.w;
        r48.y = r47.w;
        r48.z = r45.w;
        r42.xyw = float3((r42.x * 3.0 + r48.x), (r42.y * 3.0 + r48.y), (r42.w * 3.0 + r48.z));
        r1.w = max(r42.y, r42.x);
        r1.w = max(r42.w, r1.w);
        r1.w = (r1.w + -(cb0[7].x));
        r42.xyw = float3((-(r1.w) + r42.x), (-(r1.w) + r42.y), (-(r1.w) + r42.w));
        r42.xyw = float3(max(r42.x, 0.0), max(r42.y, 0.0), max(r42.w, 0.0));
        r1.w = ((r42.x * 1.0) + (r42.y * 1.0) + (r42.w * 1.0));
        r42.xyw = float3((r42.x / r1.w), (r42.y / r1.w), (r42.w / r1.w));
        r47.xyzw = float4((r42.y * r47.x), (r42.y * r47.y), (r42.y * r47.z), (r42.y * r47.w));
        r46.xyzw = float4((r46.x * r42.x + r47.x), (r46.y * r42.x + r47.y), (r46.z * r42.x + r47.z), (r46.w * r42.x + r47.w));
        r45.xyzw = float4((r45.x * r42.w + r46.x), (r45.y * r42.w + r46.y), (r45.z * r42.w + r46.z), (r45.w * r42.w + r46.w));
    } else {
        r42.xyw = float3(r7.x, r7.y, r7.z);
        r45.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r42.z) != 0u) {
        r13.y = (cb0[10].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r13.z, r13.y), 0.0);
        r46.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r14.yz = float2(asfloat((((0.6600000262260437) < (r46.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r46.x)) ? 0xFFFFFFFFu : 0u)));
        r39.xyz = float3(((asuint(r14.z) != 0u) ? r39.x : r7.x), ((asuint(r14.z) != 0u) ? r39.y : r7.y), ((asuint(r14.z) != 0u) ? r39.z : r7.z));
        r39.xyz = float3(((asuint(r14.y) != 0u) ? 0.0 : r39.x), ((asuint(r14.y) != 0u) ? 1.0 : r39.y), ((asuint(r14.y) != 0u) ? 0.0 : r39.z));
        r46.xyz = float3(asfloat((((0.0010000000474974513) < (r39.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r39.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r39.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r46.x) != 0u) {
            r30.z = r3.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r30.x, r30.y, r30.z), float3(r33.x, r33.y, r33.x), float3(r33.z, r33.w, r33.z));
            r33.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r33.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r46.y) != 0u) {
            r9.z = r3.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r9.x, r9.y, r9.z), float3(r37.x, r37.y, r37.x), float3(r37.z, r37.w, r37.z));
            r37.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r37.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r46.z) != 0u) {
            r8.z = r3.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r8.x, r8.y, r8.z), float3(r20.x, r20.y, r20.x), float3(r20.z, r20.w, r20.z));
            r20.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r20.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r1.w = ((r39.x * 1.0) + (r39.y * 1.0) + (r39.z * 1.0));
        r39.xyz = float3((r39.x / r1.w), (r39.y / r1.w), (r39.z / r1.w));
        r46.x = r33.w;
        r46.y = r37.w;
        r46.z = r20.w;
        r39.xyz = float3((r39.x * 3.0 + r46.x), (r39.y * 3.0 + r46.y), (r39.z * 3.0 + r46.z));
        r1.w = max(r39.y, r39.x);
        r1.w = max(r39.z, r1.w);
        r1.w = (r1.w + -(cb0[7].x));
        r39.xyz = float3((-(r1.w) + r39.x), (-(r1.w) + r39.y), (-(r1.w) + r39.z));
        r39.xyz = float3(max(r39.x, 0.0), max(r39.y, 0.0), max(r39.z, 0.0));
        r1.w = ((r39.x * 1.0) + (r39.y * 1.0) + (r39.z * 1.0));
        r7.xyz = float3((r39.x / r1.w), (r39.y / r1.w), (r39.z / r1.w));
        r37.xyzw = float4((r7.y * r37.x), (r7.y * r37.y), (r7.y * r37.z), (r7.y * r37.w));
        r33.xyzw = float4((r33.x * r7.x + r37.x), (r33.y * r7.x + r37.y), (r33.z * r7.x + r37.z), (r33.w * r7.x + r37.w));
        r20.xyzw = float4((r20.x * r7.z + r33.x), (r20.y * r7.z + r33.y), (r20.z * r7.z + r33.z), (r20.w * r7.z + r33.w));
    } else {
        r20.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.x, r14.w), 0.0);
    r33.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.z, r16.w), 0.0);
    r37.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r18.x, r18.w), 0.0);
    r39.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r13.z, r13.w), 0.0);
    r46.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r46.x = r33.w;
    r46.y = r37.w;
    r46.z = r39.w;
    r33.xyzw = float4((r46.x + cb0[7].x), (r46.y + cb0[7].x), (r46.z + cb0[7].x), (r46.w + cb0[7].x));
    r33.xyzw = float4(max(r33.x, 9.999999747378752e-05), max(r33.y, 9.999999747378752e-05), max(r33.z, 9.999999747378752e-05), max(r33.w, 9.999999747378752e-05));
    r33.xyzw = float4(min(r33.x, 1.0), min(r33.y, 1.0), min(r33.z, 1.0), min(r33.w, 1.0));
    r1.w = ((r33.x * r4.x) + (r33.y * r4.y) + (r33.z * r4.z) + (r33.w * r4.w));
    r2.w = max(r41.w, 0.0010000000474974513);
    r33.x = (r2.w * r4.x);
    r2.w = max(r44.w, 0.0010000000474974513);
    r33.y = (r2.w * r4.y);
    r2.w = max(r45.w, 0.0010000000474974513);
    r33.z = (r2.w * r4.z);
    r2.w = max(r20.w, 0.0010000000474974513);
    r33.w = (r2.w * r4.w);
    r2.w = max(r33.z, r33.y);
    r2.w = max(r2.w, r33.x);
    r2.w = max(r33.w, r2.w);
    r1.w = (r1.w * r2.w);
    r1.w = max(r1.w, 9.999999747378752e-05);
    r2.w = (-(r1.w) + r2.w);
    r1.w = (1.0 / r1.w);
    r4.xyzw = float4((-(r2.w) + r33.x), (-(r2.w) + r33.y), (-(r2.w) + r33.z), (-(r2.w) + r33.w));
    r4.xyzw = float4(saturate((r1.w * r4.x)), saturate((r1.w * r4.y)), saturate((r1.w * r4.z)), saturate((r1.w * r4.w)));
    r1.w = (r4.y + r4.x);
    r1.w = (r4.z + r1.w);
    r1.w = (r4.w + r1.w);
    r1.w = max(r1.w, 0.0010000000474974513);
    r1.w = (1.0 / r1.w);
    r4.xyzw = float4((r1.w * r4.x), (r1.w * r4.y), (r1.w * r4.z), (r1.w * r4.w));
    r32.xyzw = float4((r4.y * r32.x), (r4.y * r32.y), (r4.y * r32.z), (r4.y * r32.w));
    r31.xyzw = float4((r31.x * r4.x + r32.x), (r31.y * r4.x + r32.y), (r31.z * r4.x + r32.z), (r31.w * r4.x + r32.w));
    r31.xyzw = float4((r34.x * r4.z + r31.x), (r34.y * r4.z + r31.y), (r34.z * r4.z + r31.z), (r34.w * r4.z + r31.w));
    r10.xyzw = float4((r10.x * r4.w + r31.x), (r10.y * r4.w + r31.y), (r10.z * r4.w + r31.z), (r10.w * r4.w + r31.w));
    r31.xyzw = float4((r4.y * r36.x), (r4.y * r36.y), (r4.y * r36.z), (r4.y * r36.w));
    r31.xyzw = float4((r35.x * r4.x + r31.x), (r35.y * r4.x + r31.y), (r35.z * r4.x + r31.z), (r35.w * r4.x + r31.w));
    r31.xyzw = float4((r38.x * r4.z + r31.x), (r38.y * r4.z + r31.y), (r38.z * r4.z + r31.z), (r38.w * r4.z + r31.w));
    r11.xyzw = float4((r11.x * r4.w + r31.x), (r11.y * r4.w + r31.y), (r11.z * r4.w + r31.z), (r11.w * r4.w + r31.w));
    r17.xyzw = float4((r4.y * r17.x), (r4.y * r17.y), (r4.y * r17.z), (r4.y * r17.w));
    r15.xyzw = float4((r15.x * r4.x + r17.x), (r15.y * r4.x + r17.y), (r15.z * r4.x + r17.z), (r15.w * r4.x + r17.w));
    r15.xyzw = float4((r19.x * r4.z + r15.x), (r19.y * r4.z + r15.y), (r19.z * r4.z + r15.z), (r19.w * r4.z + r15.w));
    r12.xyzw = float4((r12.x * r4.w + r15.x), (r12.y * r4.w + r15.y), (r12.z * r4.w + r15.z), (r12.w * r4.w + r15.w));
    r14.yzw = float3(asfloat((((0.0010000000474974513) < (r40.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r14.y) != 0u) {
        r21.w = r3.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r21.x, r21.y, r21.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
        r15.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r15.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r14.z) != 0u) {
        r22.w = r3.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r22.x, r22.y, r22.w), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
        r17.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r17.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r14.w) != 0u) {
        r23.w = r3.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r23.x, r23.y, r23.w), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
        r19.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r19.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    r21.yz = float2((r15.x * 2.0 + -1.0), (r15.y * 2.0 + -1.0));
    r22.yz = float2((r17.x * 2.0 + -1.0), (r17.y * 2.0 + -1.0));
    r23.yz = float2((r19.x * 2.0 + -1.0), (r19.y * 2.0 + -1.0));
    r21.x = (r6.x * r21.y);
    r22.x = (r6.y * r22.y);
    r23.x = (r6.z * r23.y);
    r14.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.y);
    r14.w = abs(i.f_TEXCOORD1.x);
    r14.yzw = float3((r14.y + 0.0), (r14.z + 0.0), (r14.w + 1.0));
    r18.yz = float2(-(r21.x), -(r21.z));
    r18.w = 1.0;
    r1.w = ((r14.y * r18.y) + (r14.z * r18.z) + (r14.w * r18.w));
    r21.xyz = float3((r1.w * r14.y), (r1.w * r14.z), (r1.w * r14.w));
    r21.xyz = float3((r21.x / r14.w), (r21.y / r14.w), (r21.z / r14.w));
    r21.yzw = float3((-(r18.y) + r21.x), (-(r18.z) + r21.y), (-(r18.w) + r21.z));
    r31.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.z);
    r31.z = abs(i.f_TEXCOORD1.y);
    r18.yzw = float3((r31.x + 0.0), (r31.y + 0.0), (r31.z + 1.0));
    r22.xy = float2((r22.x * 1.0), (r22.z * -1.0));
    r22.z = 1.0;
    r1.w = ((r18.y * r22.x) + (r18.z * r22.y) + (r18.w * r22.z));
    r31.xyz = float3((r1.w * r18.y), (r1.w * r18.z), (r1.w * r18.w));
    r31.xyz = float3((r31.x / r18.w), (r31.y / r18.w), (r31.z / r18.w));
    r22.xyz = float3((-(r22.x) + r31.x), (-(r22.y) + r31.y), (-(r22.z) + r31.z));
    r31.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y);
    r31.z = abs(i.f_TEXCOORD1.z);
    r31.xyz = float3((r31.x + 0.0), (r31.y + 0.0), (r31.z + 1.0));
    r23.xy = float2(-(r23.x), -(r23.z));
    r23.z = 1.0;
    r1.w = ((r31.x * r23.x) + (r31.y * r23.y) + (r31.z * r23.z));
    r32.xyz = float3((r1.w * r31.x), (r1.w * r31.y), (r1.w * r31.z));
    r32.xyz = float3((r32.x / r31.z), (r32.y / r31.z), (r32.z / r31.z));
    r23.xyz = float3((-(r23.x) + r32.x), (-(r23.y) + r32.y), (-(r23.z) + r32.z));
    r21.x = (r6.x * r21.w);
    r22.w = (r6.y * r22.z);
    r23.w = (r6.w * r23.z);
    r22.xyz = float3((r40.y * r22.x), (r40.y * r22.w), (r40.y * r22.y));
    r21.xyz = float3((r21.x * r40.x + r22.x), (r21.z * r40.x + r22.y), (r21.y * r40.x + r22.z));
    r21.xyz = float3((r23.x * r40.z + r21.x), (r23.y * r40.z + r21.y), (r23.w * r40.z + r21.z));
    r15.x = ((i.f_TEXCOORD2.x * r21.x) + (i.f_TEXCOORD2.y * r21.y) + (i.f_TEXCOORD2.z * r21.z));
    r15.y = ((-(r0.x) * r21.x) + (-(r0.y) * r21.y) + (-(r0.z) * r21.z));
    r17.xy = float2((r40.y * r17.z), (r40.y * r17.w));
    r15.zw = float2((r15.z * r40.x + r17.x), (r15.w * r40.x + r17.y));
    r17.zw = float2((r19.z * r40.z + r15.z), (r19.w * r40.z + r15.w));
    r19.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r19.x) != 0u) {
        r21.xyz = float3(asfloat((((0.0010000000474974513) < (r43.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r43.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r43.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r21.x) != 0u) {
            r24.w = r3.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r24.x, r24.y, r24.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r21.y) != 0u) {
            r25.w = r3.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r25.x, r25.y, r25.w), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r23.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r23.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r21.z) != 0u) {
            r26.w = r3.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r26.x, r26.y, r26.w), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r21.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r21.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r24.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r25.yz = float2((r23.x * 2.0 + -1.0), (r23.y * 2.0 + -1.0));
        r26.yz = float2((r21.x * 2.0 + -1.0), (r21.y * 2.0 + -1.0));
        r24.x = (r6.x * r24.y);
        r25.x = (r6.y * r25.y);
        r26.x = (r6.z * r26.y);
        r24.yz = float2(-(r24.x), -(r24.z));
        r24.w = 1.0;
        r1.w = ((r14.y * r24.y) + (r14.z * r24.z) + (r14.w * r24.w));
        r32.xyz = float3((r1.w * r14.y), (r1.w * r14.z), (r1.w * r14.w));
        r32.xyz = float3((r32.x / r14.w), (r32.y / r14.w), (r32.z / r14.w));
        r24.yzw = float3((-(r24.y) + r32.x), (-(r24.z) + r32.y), (-(r24.w) + r32.z));
        r25.xy = float2((r25.x * 1.0), (r25.z * -1.0));
        r25.z = 1.0;
        r1.w = ((r18.y * r25.x) + (r18.z * r25.y) + (r18.w * r25.z));
        r32.xyz = float3((r1.w * r18.y), (r1.w * r18.z), (r1.w * r18.w));
        r32.xyz = float3((r32.x / r18.w), (r32.y / r18.w), (r32.z / r18.w));
        r25.xyz = float3((-(r25.x) + r32.x), (-(r25.y) + r32.y), (-(r25.z) + r32.z));
        r26.xy = float2(-(r26.x), -(r26.z));
        r26.z = 1.0;
        r1.w = ((r31.x * r26.x) + (r31.y * r26.y) + (r31.z * r26.z));
        r32.xyz = float3((r1.w * r31.x), (r1.w * r31.y), (r1.w * r31.z));
        r32.xyz = float3((r32.x / r31.z), (r32.y / r31.z), (r32.z / r31.z));
        r26.xyz = float3((-(r26.x) + r32.x), (-(r26.y) + r32.y), (-(r26.z) + r32.z));
        r24.x = (r6.x * r24.w);
        r25.w = (r6.y * r25.z);
        r26.w = (r6.w * r26.z);
        r25.xyz = float3((r43.y * r25.x), (r43.y * r25.w), (r43.y * r25.y));
        r24.xyz = float3((r24.x * r43.x + r25.x), (r24.z * r43.x + r25.y), (r24.y * r43.x + r25.z));
        r24.xyz = float3((r26.x * r43.z + r24.x), (r26.y * r43.z + r24.y), (r26.w * r43.z + r24.z));
        r21.x = ((i.f_TEXCOORD2.x * r24.x) + (i.f_TEXCOORD2.y * r24.y) + (i.f_TEXCOORD2.z * r24.z));
        r21.y = ((-(r0.x) * r24.x) + (-(r0.y) * r24.y) + (-(r0.z) * r24.z));
        r15.zw = float2((r43.y * r23.z), (r43.y * r23.w));
        r15.zw = float2((r22.z * r43.x + r15.z), (r22.w * r43.x + r15.w));
        r22.zw = float2((r21.z * r43.z + r15.z), (r21.w * r43.z + r15.w));
    } else {
        r21.xy = float2(0.0, 0.0);
        r22.zw = float2(0.0, 1.0);
    }
    if (asuint(r19.y) != 0u) {
        r19.xyw = float3(asfloat((((0.0010000000474974513) < (r42.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r42.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r42.w)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r19.x) != 0u) {
            r27.w = r3.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r27.x, r27.y, r27.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r23.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r23.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r19.y) != 0u) {
            r28.w = r3.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r28.x, r28.y, r28.w), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r24.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r24.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r19.w) != 0u) {
            r29.w = r3.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r29.x, r29.y, r29.w), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r25.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r25.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r26.yz = float2((r23.x * 2.0 + -1.0), (r23.y * 2.0 + -1.0));
        r27.yz = float2((r24.x * 2.0 + -1.0), (r24.y * 2.0 + -1.0));
        r28.yz = float2((r25.x * 2.0 + -1.0), (r25.y * 2.0 + -1.0));
        r26.x = (r6.x * r26.y);
        r27.x = (r6.y * r27.y);
        r28.x = (r6.z * r28.y);
        r26.yz = float2(-(r26.x), -(r26.z));
        r26.w = 1.0;
        r1.w = ((r14.y * r26.y) + (r14.z * r26.z) + (r14.w * r26.w));
        r19.xyw = float3((r1.w * r14.y), (r1.w * r14.z), (r1.w * r14.w));
        r19.xyw = float3((r19.x / r14.w), (r19.y / r14.w), (r19.w / r14.w));
        r26.yzw = float3((-(r26.y) + r19.x), (-(r26.z) + r19.y), (-(r26.w) + r19.w));
        r27.xy = float2((r27.x * 1.0), (r27.z * -1.0));
        r27.z = 1.0;
        r1.w = ((r18.y * r27.x) + (r18.z * r27.y) + (r18.w * r27.z));
        r19.xyw = float3((r1.w * r18.y), (r1.w * r18.z), (r1.w * r18.w));
        r19.xyw = float3((r19.x / r18.w), (r19.y / r18.w), (r19.w / r18.w));
        r27.xyz = float3((-(r27.x) + r19.x), (-(r27.y) + r19.y), (-(r27.z) + r19.w));
        r28.xy = float2(-(r28.x), -(r28.z));
        r28.z = 1.0;
        r1.w = ((r31.x * r28.x) + (r31.y * r28.y) + (r31.z * r28.z));
        r19.xyw = float3((r1.w * r31.x), (r1.w * r31.y), (r1.w * r31.z));
        r19.xyw = float3((r19.x / r31.z), (r19.y / r31.z), (r19.w / r31.z));
        r28.xyz = float3((-(r28.x) + r19.x), (-(r28.y) + r19.y), (-(r28.z) + r19.w));
        r26.x = (r6.x * r26.w);
        r27.w = (r6.y * r27.z);
        r28.w = (r6.w * r28.z);
        r19.xyw = float3((r42.y * r27.x), (r42.y * r27.w), (r42.y * r27.y));
        r19.xyw = float3((r26.x * r42.x + r19.x), (r26.z * r42.x + r19.y), (r26.y * r42.x + r19.w));
        r19.xyw = float3((r28.x * r42.w + r19.x), (r28.y * r42.w + r19.y), (r28.w * r42.w + r19.w));
        r23.x = ((i.f_TEXCOORD2.x * r19.x) + (i.f_TEXCOORD2.y * r19.y) + (i.f_TEXCOORD2.z * r19.w));
        r23.y = ((-(r0.x) * r19.x) + (-(r0.y) * r19.y) + (-(r0.z) * r19.w));
        r3.yz = float2((r42.y * r24.z), (r42.y * r24.w));
        r3.yz = float2((r23.z * r42.x + r3.y), (r23.w * r42.x + r3.z));
        r24.zw = float2((r25.z * r42.w + r3.y), (r25.w * r42.w + r3.z));
    } else {
        r23.xy = float2(0.0, 0.0);
        r24.zw = float2(0.0, 1.0);
    }
    if (asuint(r19.z) != 0u) {
        r19.xyz = float3(asfloat((((0.0010000000474974513) < (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r7.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r7.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r19.x) != 0u) {
            r30.w = r3.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r30.x, r30.y, r30.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r10.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r10.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r19.y) != 0u) {
            r9.w = r3.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r9.x, r9.y, r9.w), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r9.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r9.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r19.z) != 0u) {
            r8.w = r3.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r8.x, r8.y, r8.w), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r8.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r8.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r11.yz = float2((r10.x * 2.0 + -1.0), (r10.y * 2.0 + -1.0));
        r12.yz = float2((r9.x * 2.0 + -1.0), (r9.y * 2.0 + -1.0));
        r19.yz = float2((r8.x * 2.0 + -1.0), (r8.y * 2.0 + -1.0));
        r11.x = (r6.x * r11.y);
        r12.x = (r6.y * r12.y);
        r19.x = (r6.z * r19.y);
        r3.yz = float2(-(r11.x), -(r11.z));
        r3.w = 1.0;
        r1.w = ((r14.y * r3.y) + (r14.z * r3.z) + (r14.w * r3.w));
        r11.xyz = float3((r1.w * r14.y), (r1.w * r14.z), (r1.w * r14.w));
        r11.xyz = float3((r11.x / r14.w), (r11.y / r14.w), (r11.z / r14.w));
        r11.yzw = float3((-(r3.y) + r11.x), (-(r3.z) + r11.y), (-(r3.w) + r11.z));
        r12.xy = float2((r12.x * 1.0), (r12.z * -1.0));
        r12.z = 1.0;
        r1.w = ((r18.y * r12.x) + (r18.z * r12.y) + (r18.w * r12.z));
        r3.yzw = float3((r1.w * r18.y), (r1.w * r18.z), (r1.w * r18.w));
        r3.yzw = float3((r3.y / r18.w), (r3.z / r18.w), (r3.w / r18.w));
        r12.xyz = float3((-(r12.x) + r3.y), (-(r12.y) + r3.z), (-(r12.z) + r3.w));
        r19.xy = float2(-(r19.x), -(r19.z));
        r19.z = 1.0;
        r1.w = ((r31.x * r19.x) + (r31.y * r19.y) + (r31.z * r19.z));
        r3.yzw = float3((r1.w * r31.x), (r1.w * r31.y), (r1.w * r31.z));
        r3.yzw = float3((r3.y / r31.z), (r3.z / r31.z), (r3.w / r31.z));
        r19.xyz = float3((-(r19.x) + r3.y), (-(r19.y) + r3.z), (-(r19.z) + r3.w));
        r11.x = (r6.x * r11.w);
        r12.w = (r6.y * r12.z);
        r19.w = (r6.w * r19.z);
        r3.yzw = float3((r7.y * r12.x), (r7.y * r12.w), (r7.y * r12.y));
        r3.yzw = float3((r11.x * r7.x + r3.y), (r11.z * r7.x + r3.z), (r11.y * r7.x + r3.w));
        r3.yzw = float3((r19.x * r7.z + r3.y), (r19.y * r7.z + r3.z), (r19.w * r7.z + r3.w));
        r6.x = ((i.f_TEXCOORD2.x * r3.y) + (i.f_TEXCOORD2.y * r3.z) + (i.f_TEXCOORD2.z * r3.w));
        r6.y = ((-(r0.x) * r3.y) + (-(r0.y) * r3.z) + (-(r0.z) * r3.w));
        r3.yz = float2((r7.y * r9.z), (r7.y * r9.w));
        r3.yz = float2((r10.z * r7.x + r3.y), (r10.w * r7.x + r3.z));
        r7.zw = float2((r8.z * r7.z + r3.y), (r8.w * r7.z + r3.z));
    } else {
        r6.xy = float2(0.0, 0.0);
        r7.zw = float2(0.0, 1.0);
    }
    r16.x = r14.x;
    r16.yw = float2((cb0[10].y * 2.5), (cb0[10].y * 2.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.x, r16.y), 0.0);
    r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.z, r16.w), 0.0);
    r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r13.x = r18.x;
    r13.yw = float2((cb0[10].y * 2.5), (cb0[10].y * 2.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r13.x, r13.y), 0.0);
    r10.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r13.z, r13.w), 0.0);
    r11.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r17.xy = float2((r8.x * r15.x), (r8.x * r15.y));
    r22.xy = float2((r9.x * r21.x), (r9.x * r21.y));
    r24.xy = float2((r10.x * r23.x), (r10.x * r23.y));
    r7.xy = float2((r6.x * r11.x), (r6.y * r11.x));
    r3.yzw = float3((r4.y * r44.x), (r4.y * r44.y), (r4.y * r44.z));
    r3.yzw = float3((r41.x * r4.x + r3.y), (r41.y * r4.x + r3.z), (r41.z * r4.x + r3.w));
    r3.yzw = float3((r45.x * r4.z + r3.y), (r45.y * r4.z + r3.z), (r45.z * r4.z + r3.w));
    r3.yzw = float3((r20.x * r4.w + r3.y), (r20.y * r4.w + r3.z), (r20.z * r4.w + r3.w));
    r6.xyzw = float4((r4.y * r22.x), (r4.y * r22.y), (r4.y * r22.z), (r4.y * r22.w));
    r6.xyzw = float4((r17.x * r4.x + r6.x), (r17.y * r4.x + r6.y), (r17.z * r4.x + r6.z), (r17.w * r4.x + r6.w));
    r6.xyzw = float4((r24.x * r4.z + r6.x), (r24.y * r4.z + r6.y), (r24.z * r4.z + r6.z), (r24.w * r4.z + r6.w));
    r4.xyzw = float4((r7.x * r4.w + r6.x), (r7.y * r4.w + r6.y), (r7.z * r4.w + r6.z), (r7.w * r4.w + r6.w));
    r1.w = ((r4.x * r4.x) + (r4.y * r4.y));
    r1.w = min(r1.w, 1.0);
    r1.w = (-(r1.w) + 1.0);
    r6.z = sqrt(r1.w);
    r5.z = r3.x;
    _smp = _Diffuse.SampleLevel(sampler__Diffuse, float3(r5.x, r5.y, r5.z), 11.0);
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = saturate((r7.x + 2.0));
    _smp = _NormalSAO.SampleLevel(sampler__NormalSAO, float3(r5.x, r5.y, r5.z), 11.0);
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.w = saturate((r5.x + 2.0));
    r1.w = (r1.w * r2.w);
    r3.xyz = float3((r1.w * r3.y), (r1.w * r3.z), (r1.w * r3.w));
    r6.xy = float2(r4.x, r4.y);
    r5.xyz = float3((r1.w * r6.x), (r1.w * r6.y), (r1.w * r6.z));
    r1.w = asfloat((((cb4[0].x) == (1.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        r1.w = asfloat((((cb4[0].y) == (1.0)) ? 0xFFFFFFFFu : 0u));
        r6.xyz = float3((i.f_TEXCOORD0.y * cb4[2].x), (i.f_TEXCOORD0.y * cb4[2].y), (i.f_TEXCOORD0.y * cb4[2].z));
        r6.xyz = float3((cb4[1].x * i.f_TEXCOORD0.x + r6.x), (cb4[1].y * i.f_TEXCOORD0.x + r6.y), (cb4[1].z * i.f_TEXCOORD0.x + r6.z));
        r6.xyz = float3((cb4[3].x * i.f_TEXCOORD0.z + r6.x), (cb4[3].y * i.f_TEXCOORD0.z + r6.y), (cb4[3].z * i.f_TEXCOORD0.z + r6.z));
        r6.xyz = float3((r6.x + cb4[4].x), (r6.y + cb4[4].y), (r6.z + cb4[4].z));
        r6.xyz = float3(((asuint(r1.w) != 0u) ? r6.x : i.f_TEXCOORD0.x), ((asuint(r1.w) != 0u) ? r6.y : i.f_TEXCOORD0.y), ((asuint(r1.w) != 0u) ? r6.z : i.f_TEXCOORD0.z));
        r6.xyz = float3((r6.x + -(cb4[6].x)), (r6.y + -(cb4[6].y)), (r6.z + -(cb4[6].z)));
        r6.yzw = float3((r6.x * cb4[5].x), (r6.y * cb4[5].y), (r6.z * cb4[5].z));
        r1.w = (r6.y * 0.25 + 0.75);
        r2.w = (cb4[0].z * 0.5 + 0.75);
        r6.x = max(r1.w, r2.w);
        _smp = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, float3(r6.x, r6.z, r6.w));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r6.xyzw = float4(1.0, 1.0, 1.0, 1.0);
    }
    r1.w = saturate(((r6.x * cb2[46].x) + (r6.y * cb2[46].y) + (r6.z * cb2[46].z) + (r6.w * cb2[46].w)));
    r0.xyz = float3((-(r0.x) * r5.y), (-(r0.y) * r5.y), (-(r0.z) * r5.y));
    r0.xyz = float3((r5.x * i.f_TEXCOORD2.x + r0.x), (r5.x * i.f_TEXCOORD2.y + r0.y), (r5.x * i.f_TEXCOORD2.z + r0.z));
    r0.xyz = float3((r5.z * i.f_TEXCOORD1.x + r0.x), (r5.z * i.f_TEXCOORD1.y + r0.y), (r5.z * i.f_TEXCOORD1.z + r0.z));
    r2.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r2.w = rsqrt(r2.w);
    r0.xyz = float3((r0.x * r2.w), (r0.y * r2.w), (r0.z * r2.w));
    r2.w = (-(r4.z) + 1.0);
    r3.w = ((-(r2.x) * r0.x) + (-(r2.y) * r0.y) + (-(r2.z) * r0.z));
    r3.w = (r3.w + r3.w);
    r5.xyz = float3((r0.x * -(r3.w) + -(r2.x)), (r0.y * -(r3.w) + -(r2.y)), (r0.z * -(r3.w) + -(r2.z)));
    r6.xyz = float3((r1.w * cb0[2].x), (r1.w * cb0[2].y), (r1.w * cb0[2].z));
    r1.w = asfloat((((0.0) < (cb3[2].w)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        r1.w = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
        r1.w = rsqrt(r1.w);
        r7.xyz = float3((r1.w * r5.x), (r1.w * r5.y), (r1.w * r5.z));
        r8.xyz = float3((-(i.f_TEXCOORD0.x) + cb3[0].x), (-(i.f_TEXCOORD0.y) + cb3[0].y), (-(i.f_TEXCOORD0.z) + cb3[0].z));
        r8.xyz = float3((r8.x / r7.x), (r8.y / r7.y), (r8.z / r7.z));
        r9.xyz = float3((-(i.f_TEXCOORD0.x) + cb3[1].x), (-(i.f_TEXCOORD0.y) + cb3[1].y), (-(i.f_TEXCOORD0.z) + cb3[1].z));
        r9.xyz = float3((r9.x / r7.x), (r9.y / r7.y), (r9.z / r7.z));
        r10.xyz = float3(asfloat((((0.0) < (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r7.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r7.z)) ? 0xFFFFFFFFu : 0u)));
        r8.xyz = float3(((asuint(r10.x) != 0u) ? r8.x : r9.x), ((asuint(r10.y) != 0u) ? r8.y : r9.y), ((asuint(r10.z) != 0u) ? r8.z : r9.z));
        r1.w = min(r8.y, r8.x);
        r1.w = min(r8.z, r1.w);
        r8.xyz = float3((i.f_TEXCOORD0.x + -(cb3[2].x)), (i.f_TEXCOORD0.y + -(cb3[2].y)), (i.f_TEXCOORD0.z + -(cb3[2].z)));
        r7.xyz = float3((r7.x * r1.w + r8.x), (r7.y * r1.w + r8.y), (r7.z * r1.w + r8.z));
    } else {
        r7.xyz = float3(r5.x, r5.y, r5.z);
    }
    r1.w = (-(r2.w) * 0.699999988079071 + 1.7000000476837158);
    r1.w = (r1.w * r2.w);
    r1.w = (r1.w * 6.0);
    _smp = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, float3(r7.x, r7.y, r7.z), r1.w);
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.w = (r7.w + -1.0);
    r3.w = (cb3[3].w * r3.w + 1.0);
    r3.w = log2(r3.w);
    r3.w = (r3.w * cb3[3].y);
    r3.w = exp2(r3.w);
    r3.w = (r3.w * cb3[3].x);
    r8.xyz = float3((r7.x * r3.w), (r7.y * r3.w), (r7.z * r3.w));
    r4.x = asfloat((((cb3[1].w) < (0.9999899864196777)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r4.x) != 0u) {
        r4.x = asfloat((((0.0) < (cb3[6].w)) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.x) != 0u) {
            r4.x = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
            r4.x = rsqrt(r4.x);
            r9.xyz = float3((r4.x * r5.x), (r4.x * r5.y), (r4.x * r5.z));
            r10.xyz = float3((-(i.f_TEXCOORD0.x) + cb3[4].x), (-(i.f_TEXCOORD0.y) + cb3[4].y), (-(i.f_TEXCOORD0.z) + cb3[4].z));
            r10.xyz = float3((r10.x / r9.x), (r10.y / r9.y), (r10.z / r9.z));
            r11.xyz = float3((-(i.f_TEXCOORD0.x) + cb3[5].x), (-(i.f_TEXCOORD0.y) + cb3[5].y), (-(i.f_TEXCOORD0.z) + cb3[5].z));
            r11.xyz = float3((r11.x / r9.x), (r11.y / r9.y), (r11.z / r9.z));
            r12.xyz = float3(asfloat((((0.0) < (r9.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r9.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r9.z)) ? 0xFFFFFFFFu : 0u)));
            r10.xyz = float3(((asuint(r12.x) != 0u) ? r10.x : r11.x), ((asuint(r12.y) != 0u) ? r10.y : r11.y), ((asuint(r12.z) != 0u) ? r10.z : r11.z));
            r4.x = min(r10.y, r10.x);
            r4.x = min(r10.z, r4.x);
            r10.xyz = float3((i.f_TEXCOORD0.x + -(cb3[6].x)), (i.f_TEXCOORD0.y + -(cb3[6].y)), (i.f_TEXCOORD0.z + -(cb3[6].z)));
            r5.xyz = float3((r9.x * r4.x + r10.x), (r9.y * r4.x + r10.y), (r9.z * r4.x + r10.z));
        }
        _smp = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, float3(r5.x, r5.y, r5.z), r1.w);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r1.w = (r5.w + -1.0);
        r1.w = (cb3[7].w * r1.w + 1.0);
        r1.w = log2(r1.w);
        r1.w = (r1.w * cb3[7].y);
        r1.w = exp2(r1.w);
        r1.w = (r1.w * cb3[7].x);
        r5.xyz = float3((r5.x * r1.w), (r5.y * r1.w), (r5.z * r1.w));
        r7.xyz = float3((r3.w * r7.x + -(r5.x)), (r3.w * r7.y + -(r5.y)), (r3.w * r7.z + -(r5.z)));
        r8.xyz = float3((cb3[1].w * r7.x + r5.x), (cb3[1].w * r7.y + r5.y), (cb3[1].w * r7.z + r5.z));
    }
    r4.xyw = float3((r4.w * r8.x), (r4.w * r8.y), (r4.w * r8.z));
    r3.xyz = float3((r3.x * 0.9599999785423279), (r3.y * 0.9599999785423279), (r3.z * 0.9599999785423279));
    r1.xyz = float3((r1.x * r0.w + cb2[0].x), (r1.y * r0.w + cb2[0].y), (r1.z * r0.w + cb2[0].z));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = rsqrt(r0.w);
    r1.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    r0.w = ((r0.x * r2.x) + (r0.y * r2.y) + (r0.z * r2.z));
    r1.w = saturate(((r0.x * cb2[0].x) + (r0.y * cb2[0].y) + (r0.z * cb2[0].z)));
    r0.x = saturate(((r0.x * r1.x) + (r0.y * r1.y) + (r0.z * r1.z)));
    r0.y = saturate(((cb2[0].x * r1.x) + (cb2[0].y * r1.y) + (cb2[0].z * r1.z)));
    r0.z = (r0.y * r0.y);
    r0.z = ((r0.z * r2.w) + (r0.z * r2.w));
    r0.z = (r0.z + -0.5);
    r1.x = (-(r1.w) + 1.0);
    r1.y = (r1.x * r1.x);
    r1.y = (r1.y * r1.y);
    r1.x = (r1.x * r1.y);
    r1.x = (r0.z * r1.x + 1.0);
    r1.y = (-abs(r0.w) + 1.0);
    r1.z = (r1.y * r1.y);
    r1.z = (r1.z * r1.z);
    r1.y = (r1.y * r1.z);
    r0.z = (r0.z * r1.y + 1.0);
    r0.z = (r0.z * r1.x);
    r1.x = (r2.w * r2.w);
    r1.x = max(r1.x, 0.0020000000949949026);
    r1.z = (-(r1.x) + 1.0);
    r2.x = (abs(r0.w) * r1.z + r1.x);
    r1.z = (r1.w * r1.z + r1.x);
    r0.w = (abs(r0.w) * r1.z);
    r0.w = (r1.w * r2.x + r0.w);
    r0.w = (r0.w + 9.999999747378752e-06);
    r0.w = (0.5 / r0.w);
    r1.z = (r1.x * r1.x);
    r2.x = (r0.x * r1.z + -(r0.x));
    r0.x = (r2.x * r0.x + 1.0);
    r1.z = (r1.z * 0.31830987334251404);
    r0.x = (r0.x * r0.x + 1.0000000116860974e-07);
    r0.x = (r1.z / r0.x);
    r0.x = (r0.x * r0.w);
    r0.x = (r0.x * 3.1415927410125732);
    r0.xz = float2((r1.w * r0.x), (r1.w * r0.z));
    r0.x = max(r0.x, 0.0);
    r0.w = (r1.x * r1.x + 1.0);
    r0.w = (1.0 / r0.w);
    r1.x = saturate((r4.z + 0.04000002145767212));
    r2.xyz = float3((r0.z * r6.x), (r0.z * r6.y), (r0.z * r6.z));
    r5.xyz = float3((r6.x * r0.x), (r6.y * r0.x), (r6.z * r0.x));
    r0.x = (-(r0.y) + 1.0);
    r0.y = (r0.x * r0.x);
    r0.y = (r0.y * r0.y);
    r0.x = (r0.x * r0.y);
    r0.x = (r0.x * 0.9599999785423279 + 0.03999999910593033);
    r0.xyz = float3((r0.x * r5.x), (r0.x * r5.y), (r0.x * r5.z));
    r0.xyz = float3((r3.x * r2.x + r0.x), (r3.y * r2.y + r0.y), (r3.z * r2.z + r0.z));
    r2.xyz = float3((r4.x * r0.w), (r4.y * r0.w), (r4.w * r0.w));
    r0.w = (r1.x + -0.03999999910593033);
    r0.w = (r1.y * r0.w + 0.03999999910593033);
    o0.xyz = float3((r2.x * r0.w + r0.x), (r2.y * r0.w + r0.y), (r2.z * r0.w + r0.z));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ForwardAdd" }
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
    uint a3 : SV_InstanceID;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD8 : TEXCOORD8;
    float4 f_TEXCOORD9 : TEXCOORD9;
    float4 f_SV_InstanceID0 : VSOUT0;
};
float4x4 unity_WorldToLight;
float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
int unity_BaseInstanceID;
Texture2D _TerrainHeightmapTexture;
SamplerState sampler__TerrainHeightmapTexture;
float4 _LightColor0;
float4 _UVScale;
float _Contrast;
float4 _Control0_TexelSize;
float4 _PerTexProps_TexelSize;
float _TriplanarContrast;
float4 _TriplanarUVScale;
#if !UNITY_LIGHT_PROBE_PROXY_VOLUME
float4 unity_ProbeVolumeParams;
#endif
float4x4 unity_ProbeVolumeWorldToObject;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
Texture2D _Control0;
SamplerState sampler__Control0;
Texture2D _Control1;
SamplerState sampler__Control1;
Texture2D _PerTexProps;
SamplerState sampler__PerTexProps;
Texture2DArray _Diffuse;
SamplerState sampler__Diffuse;
Texture2DArray _NormalSAO;
SamplerState sampler__NormalSAO;
Texture3D unity_ProbeVolumeSH;
SamplerState sampler_unity_ProbeVolumeSH;
Texture2D _LightTexture0;
SamplerState sampler__LightTexture0;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 v3 = float4(asfloat(v.a3), 0.0, 0.0, 0.0);
    v2f o = (v2f)0;
    float4 cb0[22];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
    cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
    cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
    cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(_TerrainHeightmapRecipSize.x, _TerrainHeightmapRecipSize.y, _TerrainHeightmapRecipSize.z, _TerrainHeightmapRecipSize.w);
    cb0[21] = float4(_TerrainHeightmapScale.x, _TerrainHeightmapScale.y, _TerrainHeightmapScale.z, _TerrainHeightmapScale.w);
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
    float4 cb3[1];
    cb3[0] = float4((float)(unity_BaseInstanceID), 0.0, 0.0, 0.0);
    float4 cb4[2];
    cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
    r0.x = asfloat((asuint(v3.x) + asuint(cb3[0].x)));
    r0.yz = float2((v.a0.x + cb4[(int)(r0.x)].x), (v.a0.y + cb4[(int)(r0.x)].y));
    r0.xy = float2((r0.y * cb4[(int)(r0.x)].z), (r0.z * cb4[(int)(r0.x)].z));
    r0.zw = float2((r0.x * cb0[20].z), (r0.y * cb0[20].w));
    r0.xy = float2((r0.x * cb0[21].x), (r0.y * cb0[21].z));
    r1.xy = float2((r0.z / cb0[20].z), (r0.w / cb0[20].w));
    o.f_TEXCCOORD3.xy = float2(r0.z, r0.w);
    r0.zw = float2((r1.x + 0.5), (r1.y + 0.5));
    r0.zw = float2((r0.z * cb0[20].x), (r0.w * cb0[20].y));
    _smp = _TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, float2(r0.z, r0.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (r1.x * cb0[21].y);
    r1.xyzw = float4((r0.z * cb1[1].x), (r0.z * cb1[1].y), (r0.z * cb1[1].z), (r0.z * cb1[1].w));
    r1.xyzw = float4((cb1[0].x * r0.x + r1.x), (cb1[0].y * r0.x + r1.y), (cb1[0].z * r0.x + r1.z), (cb1[0].w * r0.x + r1.w));
    r0.xyzw = float4((cb1[2].x * r0.y + r1.x), (cb1[2].y * r0.y + r1.y), (cb1[2].z * r0.y + r1.z), (cb1[2].w * r0.y + r1.w));
    r1.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r2.xyzw = float4((r1.y * cb2[18].x), (r1.y * cb2[18].y), (r1.y * cb2[18].z), (r1.y * cb2[18].w));
    r2.xyzw = float4((cb2[17].x * r1.x + r2.x), (cb2[17].y * r1.x + r2.y), (cb2[17].z * r1.x + r2.z), (cb2[17].w * r1.x + r2.w));
    r2.xyzw = float4((cb2[19].x * r1.z + r2.x), (cb2[19].y * r1.z + r2.y), (cb2[19].z * r1.z + r2.z), (cb2[19].w * r1.z + r2.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r1.w + r2.x), (cb2[20].y * r1.w + r2.y), (cb2[20].z * r1.w + r2.z), (cb2[20].w * r1.w + r2.w));
    o.f_TEXCOORD0.xyz = float3((cb1[3].x * v.a0.w + r0.x), (cb1[3].y * v.a0.w + r0.y), (cb1[3].z * v.a0.w + r0.z));
    r0.xyzw = float4((cb1[3].x * v.a0.w + r0.x), (cb1[3].y * v.a0.w + r0.y), (cb1[3].z * v.a0.w + r0.z), (cb1[3].w * v.a0.w + r0.w));
    r1.x = ((cb1[1].x * cb1[1].x) + (cb1[1].y * cb1[1].y) + (cb1[1].z * cb1[1].z));
    r1.x = rsqrt(r1.x);
    r1.xyz = float3((r1.x * cb1[1].x), (r1.x * cb1[1].y), (r1.x * cb1[1].z));
    o.f_TEXCOORD1.xyz = float3(r1.x, r1.y, r1.z);
    r2.xyz = float3((r1.z * 0.0), (r1.x * 1.0), (r1.y * 0.0));
    o.f_TEXCOORD2.xyz = float3((r1.y * 1.0 + -(r2.x)), (r1.z * 0.0 + -(r2.y)), (r1.x * 0.0 + -(r2.z)));
    o.f_TEXCOORD2.w = -1.0;
    o.f_TEXCCOORD3.zw = float2(v.a2.z, v.a2.w);
    r1.xyz = float3((r0.y * cb0[5].x), (r0.y * cb0[5].y), (r0.y * cb0[5].z));
    r1.xyz = float3((cb0[4].x * r0.x + r1.x), (cb0[4].y * r0.x + r1.y), (cb0[4].z * r0.x + r1.z));
    r0.xyz = float3((cb0[6].x * r0.z + r1.x), (cb0[6].y * r0.z + r1.y), (cb0[6].z * r0.z + r1.z));
    o.f_TEXCOORD8.xyz = float3((cb0[7].x * r0.w + r0.x), (cb0[7].y * r0.w + r0.y), (cb0[7].z * r0.w + r0.z));
    o.f_TEXCOORD9.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    o.f_SV_InstanceID0.x = v3.x;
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
    float4 r10 = 0.0;
    float4 r11 = 0.0;
    float4 r12 = 0.0;
    float4 r13 = 0.0;
    float4 r14 = 0.0;
    float4 r15 = 0.0;
    float4 r16 = 0.0;
    float4 r17 = 0.0;
    float4 r18 = 0.0;
    float4 r19 = 0.0;
    float4 r20 = 0.0;
    float4 r21 = 0.0;
    float4 r22 = 0.0;
    float4 r23 = 0.0;
    float4 r24 = 0.0;
    float4 r25 = 0.0;
    float4 r26 = 0.0;
    float4 r27 = 0.0;
    float4 r28 = 0.0;
    float4 r29 = 0.0;
    float4 r30 = 0.0;
    float4 r31 = 0.0;
    float4 r32 = 0.0;
    float4 r33 = 0.0;
    float4 r34 = 0.0;
    float4 r35 = 0.0;
    float4 r36 = 0.0;
    float4 r37 = 0.0;
    float4 r38 = 0.0;
    float4 r39 = 0.0;
    float4 r40 = 0.0;
    float4 r41 = 0.0;
    float4 r42 = 0.0;
    float4 r43 = 0.0;
    float4 r44 = 0.0;
    float4 r45 = 0.0;
    float4 r46 = 0.0;
    float4 cb0[17];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
    cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
    cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
    cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(_UVScale.x, _UVScale.y, _UVScale.z, _UVScale.w);
    cb0[11] = float4(_Contrast, 0.0, 0.0, 0.0);
    cb0[12] = float4(_Control0_TexelSize.x, _Control0_TexelSize.y, _Control0_TexelSize.z, _Control0_TexelSize.w);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(_PerTexProps_TexelSize.x, _PerTexProps_TexelSize.y, _PerTexProps_TexelSize.z, _PerTexProps_TexelSize.w);
    cb0[15] = float4(_TriplanarContrast, 0.0, 0.0, 0.0);
    cb0[16] = float4(_TriplanarUVScale.x, _TriplanarUVScale.y, _TriplanarUVScale.z, _TriplanarUVScale.w);
    float4 cb1[5];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    float4 cb2[47];
    cb2[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
    cb2[1] = float4(_LightPositionRange.x, _LightPositionRange.y, _LightPositionRange.z, _LightPositionRange.w);
    cb2[2] = float4(_LightProjectionParams.x, _LightProjectionParams.y, _LightProjectionParams.z, _LightProjectionParams.w);
    cb2[3] = float4(unity_4LightPosX0.x, unity_4LightPosX0.y, unity_4LightPosX0.z, unity_4LightPosX0.w);
    cb2[4] = float4(unity_4LightPosY0.x, unity_4LightPosY0.y, unity_4LightPosY0.z, unity_4LightPosY0.w);
    cb2[5] = float4(unity_4LightPosZ0.x, unity_4LightPosZ0.y, unity_4LightPosZ0.z, unity_4LightPosZ0.w);
    cb2[6] = float4(unity_4LightAtten0.x, unity_4LightAtten0.y, unity_4LightAtten0.z, unity_4LightAtten0.w);
    cb2[7] = float4(unity_LightColor[0].x, unity_LightColor[0].y, unity_LightColor[0].z, unity_LightColor[0].w);
    cb2[8] = float4(unity_LightColor[1].x, unity_LightColor[1].y, unity_LightColor[1].z, unity_LightColor[1].w);
    cb2[9] = float4(unity_LightColor[2].x, unity_LightColor[2].y, unity_LightColor[2].z, unity_LightColor[2].w);
    cb2[10] = float4(unity_LightColor[3].x, unity_LightColor[3].y, unity_LightColor[3].z, unity_LightColor[3].w);
    cb2[11] = float4(unity_LightColor[4].x, unity_LightColor[4].y, unity_LightColor[4].z, unity_LightColor[4].w);
    cb2[12] = float4(unity_LightColor[5].x, unity_LightColor[5].y, unity_LightColor[5].z, unity_LightColor[5].w);
    cb2[13] = float4(unity_LightColor[6].x, unity_LightColor[6].y, unity_LightColor[6].z, unity_LightColor[6].w);
    cb2[14] = float4(unity_LightColor[7].x, unity_LightColor[7].y, unity_LightColor[7].z, unity_LightColor[7].w);
    cb2[15] = float4(unity_LightPosition[0].x, unity_LightPosition[0].y, unity_LightPosition[0].z, unity_LightPosition[0].w);
    cb2[16] = float4(unity_LightPosition[1].x, unity_LightPosition[1].y, unity_LightPosition[1].z, unity_LightPosition[1].w);
    cb2[17] = float4(unity_LightPosition[2].x, unity_LightPosition[2].y, unity_LightPosition[2].z, unity_LightPosition[2].w);
    cb2[18] = float4(unity_LightPosition[3].x, unity_LightPosition[3].y, unity_LightPosition[3].z, unity_LightPosition[3].w);
    cb2[19] = float4(unity_LightPosition[4].x, unity_LightPosition[4].y, unity_LightPosition[4].z, unity_LightPosition[4].w);
    cb2[20] = float4(unity_LightPosition[5].x, unity_LightPosition[5].y, unity_LightPosition[5].z, unity_LightPosition[5].w);
    cb2[21] = float4(unity_LightPosition[6].x, unity_LightPosition[6].y, unity_LightPosition[6].z, unity_LightPosition[6].w);
    cb2[22] = float4(unity_LightPosition[7].x, unity_LightPosition[7].y, unity_LightPosition[7].z, unity_LightPosition[7].w);
    cb2[23] = float4(unity_LightAtten[0].x, unity_LightAtten[0].y, unity_LightAtten[0].z, unity_LightAtten[0].w);
    cb2[24] = float4(unity_LightAtten[1].x, unity_LightAtten[1].y, unity_LightAtten[1].z, unity_LightAtten[1].w);
    cb2[25] = float4(unity_LightAtten[2].x, unity_LightAtten[2].y, unity_LightAtten[2].z, unity_LightAtten[2].w);
    cb2[26] = float4(unity_LightAtten[3].x, unity_LightAtten[3].y, unity_LightAtten[3].z, unity_LightAtten[3].w);
    cb2[27] = float4(unity_LightAtten[4].x, unity_LightAtten[4].y, unity_LightAtten[4].z, unity_LightAtten[4].w);
    cb2[28] = float4(unity_LightAtten[5].x, unity_LightAtten[5].y, unity_LightAtten[5].z, unity_LightAtten[5].w);
    cb2[29] = float4(unity_LightAtten[6].x, unity_LightAtten[6].y, unity_LightAtten[6].z, unity_LightAtten[6].w);
    cb2[30] = float4(unity_LightAtten[7].x, unity_LightAtten[7].y, unity_LightAtten[7].z, unity_LightAtten[7].w);
    cb2[31] = float4(unity_SpotDirection[0].x, unity_SpotDirection[0].y, unity_SpotDirection[0].z, unity_SpotDirection[0].w);
    cb2[32] = float4(unity_SpotDirection[1].x, unity_SpotDirection[1].y, unity_SpotDirection[1].z, unity_SpotDirection[1].w);
    cb2[33] = float4(unity_SpotDirection[2].x, unity_SpotDirection[2].y, unity_SpotDirection[2].z, unity_SpotDirection[2].w);
    cb2[34] = float4(unity_SpotDirection[3].x, unity_SpotDirection[3].y, unity_SpotDirection[3].z, unity_SpotDirection[3].w);
    cb2[35] = float4(unity_SpotDirection[4].x, unity_SpotDirection[4].y, unity_SpotDirection[4].z, unity_SpotDirection[4].w);
    cb2[36] = float4(unity_SpotDirection[5].x, unity_SpotDirection[5].y, unity_SpotDirection[5].z, unity_SpotDirection[5].w);
    cb2[37] = float4(unity_SpotDirection[6].x, unity_SpotDirection[6].y, unity_SpotDirection[6].z, unity_SpotDirection[6].w);
    cb2[38] = float4(unity_SpotDirection[7].x, unity_SpotDirection[7].y, unity_SpotDirection[7].z, unity_SpotDirection[7].w);
    cb2[39] = float4(unity_SHAr.x, unity_SHAr.y, unity_SHAr.z, unity_SHAr.w);
    cb2[40] = float4(unity_SHAg.x, unity_SHAg.y, unity_SHAg.z, unity_SHAg.w);
    cb2[41] = float4(unity_SHAb.x, unity_SHAb.y, unity_SHAb.z, unity_SHAb.w);
    cb2[42] = float4(unity_SHBr.x, unity_SHBr.y, unity_SHBr.z, unity_SHBr.w);
    cb2[43] = float4(unity_SHBg.x, unity_SHBg.y, unity_SHBg.z, unity_SHBg.w);
    cb2[44] = float4(unity_SHBb.x, unity_SHBb.y, unity_SHBb.z, unity_SHBb.w);
    cb2[45] = float4(unity_SHC.x, unity_SHC.y, unity_SHC.z, unity_SHC.w);
    cb2[46] = float4(unity_OcclusionMaskSelector.x, unity_OcclusionMaskSelector.y, unity_OcclusionMaskSelector.z, unity_OcclusionMaskSelector.w);
    float4 cb3[7];
    cb3[0] = float4(unity_ProbeVolumeParams.x, unity_ProbeVolumeParams.y, unity_ProbeVolumeParams.z, unity_ProbeVolumeParams.w);
    cb3[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);
    cb3[2] = float4(unity_ProbeVolumeWorldToObject[0][1], unity_ProbeVolumeWorldToObject[1][1], unity_ProbeVolumeWorldToObject[2][1], unity_ProbeVolumeWorldToObject[3][1]);
    cb3[3] = float4(unity_ProbeVolumeWorldToObject[0][2], unity_ProbeVolumeWorldToObject[1][2], unity_ProbeVolumeWorldToObject[2][2], unity_ProbeVolumeWorldToObject[3][2]);
    cb3[4] = float4(unity_ProbeVolumeWorldToObject[0][3], unity_ProbeVolumeWorldToObject[1][3], unity_ProbeVolumeWorldToObject[2][3], unity_ProbeVolumeWorldToObject[3][3]);
    cb3[5] = float4(unity_ProbeVolumeSizeInv.x, unity_ProbeVolumeSizeInv.y, unity_ProbeVolumeSizeInv.z, 0.0);
    cb3[6] = float4(unity_ProbeVolumeMin.x, unity_ProbeVolumeMin.y, unity_ProbeVolumeMin.z, 0.0);
    r0.xyz = float3((i.f_TEXCOORD1.y * i.f_TEXCOORD2.z), (i.f_TEXCOORD1.z * i.f_TEXCOORD2.x), (i.f_TEXCOORD1.x * i.f_TEXCOORD2.y));
    r0.xyz = float3((i.f_TEXCOORD2.y * i.f_TEXCOORD1.z + -(r0.x)), (i.f_TEXCOORD2.z * i.f_TEXCOORD1.x + -(r0.y)), (i.f_TEXCOORD2.x * i.f_TEXCOORD1.y + -(r0.z)));
    r0.xyz = float3((r0.x * i.f_TEXCOORD2.w), (r0.y * i.f_TEXCOORD2.w), (r0.z * i.f_TEXCOORD2.w));
    r1.xy = float2((cb0[12].z + -1.0), (cb0[12].w + -1.0));
    r1.xy = float2((i.f_TEXCCOORD3.x * r1.x + 0.5), (i.f_TEXCCOORD3.y * r1.y + 0.5));
    r1.xy = float2((r1.x * cb0[12].x), (r1.y * cb0[12].y));
    _smp = _Control0.Sample(sampler__Control0, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    _smp = _Control1.Sample(sampler__Control1, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    r3.xy = float2((i.f_TEXCCOORD3.x * cb0[10].x + cb0[10].z), (i.f_TEXCCOORD3.y * cb0[10].y + cb0[10].w));
    r0.w = asfloat((((r2.y) >= (0.0)) ? 0xFFFFFFFFu : 0u));
    r4.y = asfloat((asuint(r2.y) & asuint(r0.w)));
    r4.zw = float2(0.0, 0.0);
    r5.x = r2.y;
    r5.yzw = float3(0.0, 0.0, 0.0);
    r6.z = asfloat((asuint(r0.w) & asuint(r5.x)));
    r6.xyw = float3(0.0, 0.0, 0.0);
    r6.yz = float2(((asuint(r0.w) != 0u) ? r5.x : r6.y), ((asuint(r0.w) != 0u) ? r5.w : r6.z));
    r5.xyzw = float4(((asuint(r0.w) != 0u) ? r5.x : r6.x), ((asuint(r0.w) != 0u) ? r5.y : r6.y), ((asuint(r0.w) != 0u) ? r5.z : r6.z), ((asuint(r0.w) != 0u) ? r5.w : r6.w));
    r4.xy = float2(((asuint(r0.w) != 0u) ? 0.0 : r4.y), ((asuint(r0.w) != 0u) ? 0.0 : r4.w));
    r6.y = 0.0;
    r7.xyz = float3(asfloat((((r2.z) >= (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.z) >= (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.z) >= (r5.z)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r2.z) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r8.x = r2.z;
    r8.zw = float2(1.0, 0.0);
    r4.yw = float2(((asuint(r0.w) != 0u) ? r8.x : r4.x), ((asuint(r0.w) != 0u) ? r8.z : r4.y));
    r8.y = r5.z;
    r4.x = r8.y;
    r4.xyzw = float4(((asuint(r7.z) != 0u) ? r8.y : r4.y), ((asuint(r7.z) != 0u) ? r8.x : r4.x), ((asuint(r7.z) != 0u) ? r8.z : r4.z), ((asuint(r7.z) != 0u) ? r8.w : r4.w));
    r6.xzw = float3(r4.x, r4.z, r4.w);
    r6.xyzw = float4(((asuint(r7.y) != 0u) ? r8.y : r6.x), ((asuint(r7.y) != 0u) ? r8.z : r6.y), ((asuint(r7.y) != 0u) ? r8.w : r6.z), ((asuint(r7.y) != 0u) ? r8.w : r6.w));
    r4.x = r8.x;
    r4.z = r5.y;
    r5.yz = float2(((asuint(r7.y) != 0u) ? r4.x : r4.z), ((asuint(r7.y) != 0u) ? r4.z : r4.y));
    r4.y = r5.x;
    r4.w = 1.0;
    r4.xyzw = float4(((asuint(r7.x) != 0u) ? r4.x : r5.x), ((asuint(r7.x) != 0u) ? r4.w : r5.w), ((asuint(r7.x) != 0u) ? r4.y : r5.y), ((asuint(r7.x) != 0u) ? r4.z : r5.z));
    r5.xyzw = float4(((asuint(r7.x) != 0u) ? r8.y : r6.x), ((asuint(r7.x) != 0u) ? r8.w : r6.z), ((asuint(r7.x) != 0u) ? r8.w : r6.y), ((asuint(r7.x) != 0u) ? r8.w : r6.w));
    r6.xyz = float3(asfloat((((r2.w) >= (r4.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.w) >= (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.w) >= (r4.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r2.w) >= (r5.x)) ? 0xFFFFFFFFu : 0u));
    r7.x = r2.w;
    r7.z = 2.0;
    r8.yw = float2(((asuint(r0.w) != 0u) ? r7.x : r5.x), ((asuint(r0.w) != 0u) ? r7.z : r5.w));
    r7.y = r4.w;
    r7.w = r5.y;
    r8.xz = float2(r7.y, r7.w);
    r8.xyzw = float4(((asuint(r6.z) != 0u) ? r7.y : r8.y), ((asuint(r6.z) != 0u) ? r7.x : r8.x), ((asuint(r6.z) != 0u) ? r7.z : r8.z), ((asuint(r6.z) != 0u) ? r7.w : r8.w));
    r5.xyw = float3(r7.y, r7.z, r7.w);
    r9.xzw = float3(r8.x, r8.z, r8.w);
    r9.y = r5.z;
    r9.xyzw = float4(((asuint(r6.y) != 0u) ? r5.x : r9.x), ((asuint(r6.y) != 0u) ? r5.y : r9.y), ((asuint(r6.y) != 0u) ? r5.z : r9.z), ((asuint(r6.y) != 0u) ? r5.w : r9.w));
    r8.x = r7.x;
    r8.z = r4.z;
    r4.zw = float2(((asuint(r6.y) != 0u) ? r8.x : r8.z), ((asuint(r6.y) != 0u) ? r8.z : r8.y));
    r8.y = r4.x;
    r8.w = 2.0;
    r7.xyzw = float4(((asuint(r6.x) != 0u) ? r8.x : r4.x), ((asuint(r6.x) != 0u) ? r8.w : r4.y), ((asuint(r6.x) != 0u) ? r8.y : r4.z), ((asuint(r6.x) != 0u) ? r8.z : r4.w));
    r4.xzw = float3(r5.x, r5.z, r5.w);
    r4.xyzw = float4(((asuint(r6.x) != 0u) ? r4.x : r9.x), ((asuint(r6.x) != 0u) ? r4.z : r9.z), ((asuint(r6.x) != 0u) ? r4.y : r9.y), ((asuint(r6.x) != 0u) ? r4.w : r9.w));
    r5.xyz = float3(asfloat((((r2.x) >= (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.x) >= (r7.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.x) >= (r7.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r2.x) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r2.z = 3.0;
    r6.yw = float2(((asuint(r0.w) != 0u) ? r2.x : r4.x), ((asuint(r0.w) != 0u) ? r2.z : r4.w));
    r2.y = r7.w;
    r2.w = r4.y;
    r6.xz = float2(r2.y, r2.w);
    r6.xyzw = float4(((asuint(r5.z) != 0u) ? r2.y : r6.y), ((asuint(r5.z) != 0u) ? r2.x : r6.x), ((asuint(r5.z) != 0u) ? r2.z : r6.z), ((asuint(r5.z) != 0u) ? r2.w : r6.w));
    r4.xyw = float3(r2.y, r2.z, r2.w);
    r8.xzw = float3(r6.x, r6.z, r6.w);
    r8.y = r4.z;
    r8.xyzw = float4(((asuint(r5.y) != 0u) ? r4.x : r8.x), ((asuint(r5.y) != 0u) ? r4.y : r8.y), ((asuint(r5.y) != 0u) ? r4.z : r8.z), ((asuint(r5.y) != 0u) ? r4.w : r8.w));
    r6.x = r2.x;
    r6.z = r7.z;
    r7.zw = float2(((asuint(r5.y) != 0u) ? r6.x : r6.z), ((asuint(r5.y) != 0u) ? r6.z : r6.y));
    r6.y = r7.x;
    r6.w = 3.0;
    r2.xyzw = float4(((asuint(r5.x) != 0u) ? r6.x : r7.x), ((asuint(r5.x) != 0u) ? r6.w : r7.y), ((asuint(r5.x) != 0u) ? r6.y : r7.z), ((asuint(r5.x) != 0u) ? r6.z : r7.w));
    r7.xzw = float3(r4.x, r4.z, r4.w);
    r4.xyzw = float4(((asuint(r5.x) != 0u) ? r7.x : r8.x), ((asuint(r5.x) != 0u) ? r7.z : r8.z), ((asuint(r5.x) != 0u) ? r7.y : r8.y), ((asuint(r5.x) != 0u) ? r7.w : r8.w));
    r5.xyz = float3(asfloat((((r1.y) >= (r2.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (r2.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.y) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r6.x = r1.y;
    r6.z = 4.0;
    r7.yw = float2(((asuint(r0.w) != 0u) ? r6.x : r4.x), ((asuint(r0.w) != 0u) ? r6.z : r4.w));
    r6.y = r2.w;
    r6.w = r4.y;
    r7.xz = float2(r6.y, r6.w);
    r7.xyzw = float4(((asuint(r5.z) != 0u) ? r6.y : r7.y), ((asuint(r5.z) != 0u) ? r6.x : r7.x), ((asuint(r5.z) != 0u) ? r6.z : r7.z), ((asuint(r5.z) != 0u) ? r6.w : r7.w));
    r4.xyw = float3(r6.y, r6.z, r6.w);
    r8.xzw = float3(r7.x, r7.z, r7.w);
    r8.y = r4.z;
    r8.xyzw = float4(((asuint(r5.y) != 0u) ? r4.x : r8.x), ((asuint(r5.y) != 0u) ? r4.y : r8.y), ((asuint(r5.y) != 0u) ? r4.z : r8.z), ((asuint(r5.y) != 0u) ? r4.w : r8.w));
    r7.x = r6.x;
    r7.z = r2.z;
    r2.zw = float2(((asuint(r5.y) != 0u) ? r7.x : r7.z), ((asuint(r5.y) != 0u) ? r7.z : r7.y));
    r7.y = r2.x;
    r7.w = 4.0;
    r6.xyzw = float4(((asuint(r5.x) != 0u) ? r7.x : r2.x), ((asuint(r5.x) != 0u) ? r7.w : r2.y), ((asuint(r5.x) != 0u) ? r7.y : r2.z), ((asuint(r5.x) != 0u) ? r7.z : r2.w));
    r2.xzw = float3(r4.x, r4.z, r4.w);
    r2.xyzw = float4(((asuint(r5.x) != 0u) ? r2.x : r8.x), ((asuint(r5.x) != 0u) ? r2.z : r8.z), ((asuint(r5.x) != 0u) ? r2.y : r8.y), ((asuint(r5.x) != 0u) ? r2.w : r8.w));
    r4.xyz = float3(asfloat((((r1.z) >= (r6.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (r6.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.z) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r5.x = r1.z;
    r5.z = 5.0;
    r7.yw = float2(((asuint(r0.w) != 0u) ? r5.x : r2.x), ((asuint(r0.w) != 0u) ? r5.z : r2.w));
    r5.y = r6.w;
    r5.w = r2.y;
    r7.xz = float2(r5.y, r5.w);
    r7.xyzw = float4(((asuint(r4.z) != 0u) ? r5.y : r7.y), ((asuint(r4.z) != 0u) ? r5.x : r7.x), ((asuint(r4.z) != 0u) ? r5.z : r7.z), ((asuint(r4.z) != 0u) ? r5.w : r7.w));
    r2.xyw = float3(r5.y, r5.z, r5.w);
    r8.xzw = float3(r7.x, r7.z, r7.w);
    r8.y = r2.z;
    r8.xyzw = float4(((asuint(r4.y) != 0u) ? r2.x : r8.x), ((asuint(r4.y) != 0u) ? r2.y : r8.y), ((asuint(r4.y) != 0u) ? r2.z : r8.z), ((asuint(r4.y) != 0u) ? r2.w : r8.w));
    r7.x = r5.x;
    r7.z = r6.z;
    r6.zw = float2(((asuint(r4.y) != 0u) ? r7.x : r7.z), ((asuint(r4.y) != 0u) ? r7.z : r7.y));
    r7.y = r6.x;
    r7.w = 5.0;
    r5.xyzw = float4(((asuint(r4.x) != 0u) ? r7.x : r6.x), ((asuint(r4.x) != 0u) ? r7.w : r6.y), ((asuint(r4.x) != 0u) ? r7.y : r6.z), ((asuint(r4.x) != 0u) ? r7.z : r6.w));
    r6.xzw = float3(r2.x, r2.z, r2.w);
    r2.xyzw = float4(((asuint(r4.x) != 0u) ? r6.x : r8.x), ((asuint(r4.x) != 0u) ? r6.z : r8.z), ((asuint(r4.x) != 0u) ? r6.y : r8.y), ((asuint(r4.x) != 0u) ? r6.w : r8.w));
    r4.xyz = float3(asfloat((((r1.w) >= (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.w) >= (r5.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.w) >= (r5.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.w) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r6.x = r1.w;
    r6.z = 6.0;
    r7.yw = float2(((asuint(r0.w) != 0u) ? r6.x : r2.x), ((asuint(r0.w) != 0u) ? r6.z : r2.w));
    r6.y = r5.w;
    r6.w = r2.y;
    r7.xz = float2(r6.y, r6.w);
    r7.xyzw = float4(((asuint(r4.z) != 0u) ? r6.y : r7.y), ((asuint(r4.z) != 0u) ? r6.x : r7.x), ((asuint(r4.z) != 0u) ? r6.z : r7.z), ((asuint(r4.z) != 0u) ? r6.w : r7.w));
    r2.xyw = float3(r6.y, r6.z, r6.w);
    r8.xzw = float3(r7.x, r7.z, r7.w);
    r8.y = r2.z;
    r8.xyzw = float4(((asuint(r4.y) != 0u) ? r2.x : r8.x), ((asuint(r4.y) != 0u) ? r2.y : r8.y), ((asuint(r4.y) != 0u) ? r2.z : r8.z), ((asuint(r4.y) != 0u) ? r2.w : r8.w));
    r7.x = r6.x;
    r7.z = r5.z;
    r5.zw = float2(((asuint(r4.y) != 0u) ? r7.x : r7.z), ((asuint(r4.y) != 0u) ? r7.z : r7.y));
    r7.y = r5.x;
    r7.w = 6.0;
    r6.xyzw = float4(((asuint(r4.x) != 0u) ? r7.x : r5.x), ((asuint(r4.x) != 0u) ? r7.w : r5.y), ((asuint(r4.x) != 0u) ? r7.y : r5.z), ((asuint(r4.x) != 0u) ? r7.z : r5.w));
    r5.xzw = float3(r2.x, r2.z, r2.w);
    r2.xyzw = float4(((asuint(r4.x) != 0u) ? r5.x : r8.x), ((asuint(r4.x) != 0u) ? r5.y : r8.y), ((asuint(r4.x) != 0u) ? r5.z : r8.z), ((asuint(r4.x) != 0u) ? r5.w : r8.w));
    r4.xyz = float3(asfloat((((r1.x) >= (r6.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.x) >= (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.x) >= (r6.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.x) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r1.z = 7.0;
    r5.yw = float2(((asuint(r0.w) != 0u) ? r1.x : r2.x), ((asuint(r0.w) != 0u) ? r1.z : r2.w));
    r1.y = r6.w;
    r1.w = r2.z;
    r5.xz = float2(r1.y, r1.w);
    r5.xyzw = float4(((asuint(r4.z) != 0u) ? r1.x : r5.x), ((asuint(r4.z) != 0u) ? r1.y : r5.y), ((asuint(r4.z) != 0u) ? r1.z : r5.z), ((asuint(r4.z) != 0u) ? r1.w : r5.w));
    r7.xw = float2(r1.x, r1.y);
    r7.yz = float2(r6.x, r6.z);
    r8.xy = float2(r7.y, r7.z);
    r8.zw = float2(r5.x, r5.y);
    r8.yzw = float3(((asuint(r4.y) != 0u) ? r7.x : r8.y), ((asuint(r4.y) != 0u) ? r7.z : r8.z), ((asuint(r4.y) != 0u) ? r7.w : r8.w));
    r6.xw = float2(r1.z, r1.w);
    r6.z = r2.y;
    r5.y = r6.z;
    r1.yzw = float3(((asuint(r4.y) != 0u) ? r6.x : r5.y), ((asuint(r4.y) != 0u) ? r6.z : r5.z), ((asuint(r4.y) != 0u) ? r6.w : r5.w));
    r1.x = r6.y;
    r1.xyzw = float4(((asuint(r4.x) != 0u) ? r6.x : r1.x), ((asuint(r4.x) != 0u) ? r6.y : r1.y), ((asuint(r4.x) != 0u) ? r6.z : r1.z), ((asuint(r4.x) != 0u) ? r6.w : r1.w));
    r2.xyzw = float4(((asuint(r4.x) != 0u) ? r7.x : r8.x), ((asuint(r4.x) != 0u) ? r7.y : r8.y), ((asuint(r4.x) != 0u) ? r7.z : r8.z), ((asuint(r4.x) != 0u) ? r7.w : r8.w));
    r0.w = asfloat((((0.0) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r2.xyzw = float4(((asuint(r0.w) != 0u) ? 1.0 : r2.x), ((asuint(r0.w) != 0u) ? 0.0 : r2.y), ((asuint(r0.w) != 0u) ? 0.0 : r2.z), ((asuint(r0.w) != 0u) ? 0.0 : r2.w));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z) + (r2.w * r2.w));
    r0.w = rsqrt(r0.w);
    r2.xyzw = float4((r0.w * r2.x), (r0.w * r2.y), (r0.w * r2.z), (r0.w * r2.w));
    r0.w = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r0.w = rsqrt(r0.w);
    r4.xyzw = float4((r0.w * i.f_TEXCOORD1.x), (r0.w * i.f_TEXCOORD1.y), (r0.w * i.f_TEXCOORD1.z), (r0.w * i.f_TEXCOORD1.z));
    r5.xyz = float3(log2(abs(r4.x)), log2(abs(r4.y)), log2(abs(r4.w)));
    r5.xyz = float3((r5.x * abs(cb0[15].x)), (r5.y * abs(cb0[15].x)), (r5.z * abs(cb0[15].x)));
    r5.xyz = float3(exp2(r5.x), exp2(r5.y), exp2(r5.z));
    r0.w = (r5.y + r5.x);
    r0.w = (r5.z + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r5.xyz = float3((r0.w * r5.x), (r0.w * r5.y), (r0.w * r5.z));
    r4.xyzw = float4(asfloat((((r4.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.z) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.w) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r4.xyzw = float4(((asuint(r4.x) != 0u) ? -1.0 : 1.0), ((asuint(r4.y) != 0u) ? -1.0 : 1.0), ((asuint(r4.z) != 0u) ? 1.0 : -1.0), ((asuint(r4.w) != 0u) ? -1.0 : 1.0));
    r6.xyzw = float4((cb0[16].x * 0.10000000149011612), (cb0[16].y * 0.10000000149011612), (cb0[16].x * 0.10000000149011612), (cb0[16].y * 0.10000000149011612));
    r0.w = (r6.z * i.f_TEXCOORD0.x);
    r3.w = i.f_TEXCOORD0.z;
    r7.y = (r0.w * -1.0);
    r7.z = (r6.w * r3.w);
    r7.yz = float2((r7.y + cb0[16].z), (r7.z + cb0[16].w));
    r6.xyzw = float4((i.f_TEXCOORD0.z * r6.x + cb0[16].z), (i.f_TEXCOORD0.x * r6.z + cb0[16].z), (i.f_TEXCOORD0.y * r6.y + cb0[16].w), (i.f_TEXCOORD0.y * r6.w + cb0[16].w));
    r7.x = (r4.y * r7.y);
    r6.xy = float2((r4.x * r6.x), (r4.z * r6.y));
    r8.xy = float2(ddx(r6.x), ddx(r6.z));
    r8.zw = float2(ddy(r6.x), ddy(r6.z));
    r9.xy = float2(ddx(r7.x), ddx(r7.z));
    r9.zw = float2(ddy(r7.x), ddy(r7.z));
    r10.xy = float2(ddx(r6.y), ddx(r6.w));
    r10.zw = float2(ddy(r6.y), ddy(r6.w));
    r11.xyzw = float4((r1.x * cb0[14].x), (r1.y * cb0[14].x), (r1.w * cb0[14].x), (r1.z * cb0[14].x));
    r12.x = r11.x;
    r12.yzw = float3((cb0[14].y * 0.5), (cb0[14].y * 9.5), (cb0[14].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r12.x, r12.y), 0.0);
    r13.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r14.z = r11.y;
    r14.xw = float2((cb0[14].y * 0.5), (cb0[14].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.x), 0.0);
    r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r16.x = r11.w;
    r16.yw = float2((cb0[14].y * 0.5), (cb0[14].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.x, r16.y), 0.0);
    r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r11.xw = float2((cb0[14].y * 0.5), (cb0[14].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.x), 0.0);
    r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r19.xy = float2((r6.x * r13.x + r13.z), (r6.z * r13.y + r13.w));
    r20.xy = float2((r7.x * r13.x + r13.z), (r7.z * r13.y + r13.w));
    r21.xy = float2((r6.y * r13.x + r13.z), (r6.w * r13.y + r13.w));
    r22.xy = float2((r6.x * r15.x + r15.z), (r6.z * r15.y + r15.w));
    r23.xy = float2((r7.x * r15.x + r15.z), (r7.z * r15.y + r15.w));
    r24.xy = float2((r6.y * r15.x + r15.z), (r6.w * r15.y + r15.w));
    r25.xy = float2((r6.x * r17.x + r17.z), (r6.z * r17.y + r17.w));
    r26.xy = float2((r7.x * r17.x + r17.z), (r7.z * r17.y + r17.w));
    r27.xy = float2((r6.y * r17.x + r17.z), (r6.w * r17.y + r17.w));
    r28.xy = float2((r6.x * r18.x + r18.z), (r6.z * r18.y + r18.w));
    r7.xy = float2((r7.x * r18.x + r18.z), (r7.z * r18.y + r18.w));
    r6.xy = float2((r6.y * r18.x + r18.z), (r6.w * r18.y + r18.w));
    r29.xyzw = float4((r8.x * r13.x), (r8.y * r13.y), (r8.z * r13.x), (r8.w * r13.y));
    r30.xyzw = float4((r8.x * r15.x), (r8.y * r15.y), (r8.z * r15.x), (r8.w * r15.y));
    r31.xyzw = float4((r2.y * r30.x), (r2.y * r30.y), (r2.y * r30.z), (r2.y * r30.w));
    r31.xyzw = float4((r29.x * r2.x + r31.x), (r29.y * r2.x + r31.y), (r29.z * r2.x + r31.z), (r29.w * r2.x + r31.w));
    r32.xyzw = float4((r8.x * r17.x), (r8.y * r17.y), (r8.z * r17.x), (r8.w * r17.y));
    r31.xyzw = float4((r32.x * r2.z + r31.x), (r32.y * r2.z + r31.y), (r32.z * r2.z + r31.z), (r32.w * r2.z + r31.w));
    r8.xyzw = float4((r8.x * r18.x), (r8.y * r18.y), (r8.z * r18.x), (r8.w * r18.y));
    r31.xyzw = float4((r8.x * r2.w + r31.x), (r8.y * r2.w + r31.y), (r8.z * r2.w + r31.z), (r8.w * r2.w + r31.w));
    r33.xyzw = float4((r9.x * r13.x), (r9.y * r13.y), (r9.z * r13.x), (r9.w * r13.y));
    r34.xyzw = float4((r9.x * r15.x), (r9.y * r15.y), (r9.z * r15.x), (r9.w * r15.y));
    r35.xyzw = float4((r2.y * r34.x), (r2.y * r34.y), (r2.y * r34.z), (r2.y * r34.w));
    r35.xyzw = float4((r33.x * r2.x + r35.x), (r33.y * r2.x + r35.y), (r33.z * r2.x + r35.z), (r33.w * r2.x + r35.w));
    r36.xyzw = float4((r9.x * r17.x), (r9.y * r17.y), (r9.z * r17.x), (r9.w * r17.y));
    r35.xyzw = float4((r36.x * r2.z + r35.x), (r36.y * r2.z + r35.y), (r36.z * r2.z + r35.z), (r36.w * r2.z + r35.w));
    r9.xyzw = float4((r9.x * r18.x), (r9.y * r18.y), (r9.z * r18.x), (r9.w * r18.y));
    r35.xyzw = float4((r9.x * r2.w + r35.x), (r9.y * r2.w + r35.y), (r9.z * r2.w + r35.z), (r9.w * r2.w + r35.w));
    r13.xyzw = float4((r10.x * r13.x), (r10.y * r13.y), (r10.z * r13.x), (r10.w * r13.y));
    r15.xyzw = float4((r10.x * r15.x), (r10.y * r15.y), (r10.z * r15.x), (r10.w * r15.y));
    r37.xyzw = float4((r2.y * r15.x), (r2.y * r15.y), (r2.y * r15.z), (r2.y * r15.w));
    r37.xyzw = float4((r13.x * r2.x + r37.x), (r13.y * r2.x + r37.y), (r13.z * r2.x + r37.z), (r13.w * r2.x + r37.w));
    r17.xyzw = float4((r10.x * r17.x), (r10.y * r17.y), (r10.z * r17.x), (r10.w * r17.y));
    r37.xyzw = float4((r17.x * r2.z + r37.x), (r17.y * r2.z + r37.y), (r17.z * r2.z + r37.z), (r17.w * r2.z + r37.w));
    r10.xyzw = float4((r10.x * r18.x), (r10.y * r18.y), (r10.z * r18.x), (r10.w * r18.y));
    r18.xyzw = float4((r10.x * r2.w + r37.x), (r10.y * r2.w + r37.y), (r10.z * r2.w + r37.z), (r10.w * r2.w + r37.w));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r12.x, r12.z), 0.0);
    r37.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r12.yz = float2(asfloat((((0.6600000262260437) < (r37.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r37.x)) ? 0xFFFFFFFFu : 0u)));
    r0.w = (r5.z + r5.x);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r37.xz = float2((r0.w * r5.x), (r0.w * r5.z));
    r37.y = 0.0;
    r38.xyz = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
    r38.xyz = float3(((asuint(r12.y) != 0u) ? 0.0 : r38.x), ((asuint(r12.y) != 0u) ? 1.0 : r38.y), ((asuint(r12.y) != 0u) ? 0.0 : r38.z));
    r39.xyz = float3(asfloat((((0.0010000000474974513) < (r38.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r39.x) != 0u) {
        r19.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r19.x, r19.y, r19.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
        r40.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r40.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r39.y) != 0u) {
        r20.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r20.x, r20.y, r20.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
        r41.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r41.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r39.z) != 0u) {
        r21.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r21.x, r21.y, r21.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
        r39.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r39.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r0.w = ((r38.x * 1.0) + (r38.y * 1.0) + (r38.z * 1.0));
    r38.xyz = float3((r38.x / r0.w), (r38.y / r0.w), (r38.z / r0.w));
    r42.x = r40.w;
    r42.y = r41.w;
    r42.z = r39.w;
    r38.xyz = float3((r38.x * 3.0 + r42.x), (r38.y * 3.0 + r42.y), (r38.z * 3.0 + r42.z));
    r0.w = max(r38.y, r38.x);
    r0.w = max(r38.z, r0.w);
    r0.w = (r0.w + -(cb0[11].x));
    r38.xyz = float3((-(r0.w) + r38.x), (-(r0.w) + r38.y), (-(r0.w) + r38.z));
    r38.xyz = float3(max(r38.x, 0.0), max(r38.y, 0.0), max(r38.z, 0.0));
    r0.w = ((r38.x * 1.0) + (r38.y * 1.0) + (r38.z * 1.0));
    r38.xyz = float3((r38.x / r0.w), (r38.y / r0.w), (r38.z / r0.w));
    r41.xyzw = float4((r38.y * r41.x), (r38.y * r41.y), (r38.y * r41.z), (r38.y * r41.w));
    r40.xyzw = float4((r40.x * r38.x + r41.x), (r40.y * r38.x + r41.y), (r40.z * r38.x + r41.z), (r40.w * r38.x + r41.w));
    r39.xyzw = float4((r39.x * r38.z + r40.x), (r39.y * r38.z + r40.y), (r39.z * r38.z + r40.z), (r39.w * r38.z + r40.w));
    r40.xyz = float3(asfloat((((0.0) < (r2.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r40.x) != 0u) {
        r14.y = (cb0[14].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.y), 0.0);
        r41.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r12.yz = float2(asfloat((((0.6600000262260437) < (r41.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r41.x)) ? 0xFFFFFFFFu : 0u)));
        r41.xyz = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
        r41.xyz = float3(((asuint(r12.y) != 0u) ? 0.0 : r41.x), ((asuint(r12.y) != 0u) ? 1.0 : r41.y), ((asuint(r12.y) != 0u) ? 0.0 : r41.z));
        r42.xyz = float3(asfloat((((0.0010000000474974513) < (r41.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r42.x) != 0u) {
            r22.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r22.x, r22.y, r22.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
            r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r43.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r42.y) != 0u) {
            r23.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r23.x, r23.y, r23.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
            r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r44.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r42.z) != 0u) {
            r24.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r24.x, r24.y, r24.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
            r42.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r42.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r0.w = ((r41.x * 1.0) + (r41.y * 1.0) + (r41.z * 1.0));
        r41.xyz = float3((r41.x / r0.w), (r41.y / r0.w), (r41.z / r0.w));
        r45.x = r43.w;
        r45.y = r44.w;
        r45.z = r42.w;
        r41.xyz = float3((r41.x * 3.0 + r45.x), (r41.y * 3.0 + r45.y), (r41.z * 3.0 + r45.z));
        r0.w = max(r41.y, r41.x);
        r0.w = max(r41.z, r0.w);
        r0.w = (r0.w + -(cb0[11].x));
        r41.xyz = float3((-(r0.w) + r41.x), (-(r0.w) + r41.y), (-(r0.w) + r41.z));
        r41.xyz = float3(max(r41.x, 0.0), max(r41.y, 0.0), max(r41.z, 0.0));
        r0.w = ((r41.x * 1.0) + (r41.y * 1.0) + (r41.z * 1.0));
        r41.xyz = float3((r41.x / r0.w), (r41.y / r0.w), (r41.z / r0.w));
        r44.xyzw = float4((r41.y * r44.x), (r41.y * r44.y), (r41.y * r44.z), (r41.y * r44.w));
        r43.xyzw = float4((r43.x * r41.x + r44.x), (r43.y * r41.x + r44.y), (r43.z * r41.x + r44.z), (r43.w * r41.x + r44.w));
        r42.xyzw = float4((r42.x * r41.z + r43.x), (r42.y * r41.z + r43.y), (r42.z * r41.z + r43.z), (r42.w * r41.z + r43.w));
    } else {
        r41.xyz = float3(r5.x, r5.y, r5.z);
        r42.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r40.y) != 0u) {
        r16.z = (cb0[14].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.x, r16.z), 0.0);
        r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r12.yz = float2(asfloat((((0.6600000262260437) < (r43.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r43.x)) ? 0xFFFFFFFFu : 0u)));
        r40.xyw = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
        r40.xyw = float3(((asuint(r12.y) != 0u) ? 0.0 : r40.x), ((asuint(r12.y) != 0u) ? 1.0 : r40.y), ((asuint(r12.y) != 0u) ? 0.0 : r40.w));
        r43.xyz = float3(asfloat((((0.0010000000474974513) < (r40.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.w)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r43.x) != 0u) {
            r25.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r25.x, r25.y, r25.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
            r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r44.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r43.y) != 0u) {
            r26.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r26.x, r26.y, r26.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
            r45.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r45.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r43.z) != 0u) {
            r27.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r27.x, r27.y, r27.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
            r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r43.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r0.w = ((r40.x * 1.0) + (r40.y * 1.0) + (r40.w * 1.0));
        r40.xyw = float3((r40.x / r0.w), (r40.y / r0.w), (r40.w / r0.w));
        r46.x = r44.w;
        r46.y = r45.w;
        r46.z = r43.w;
        r40.xyw = float3((r40.x * 3.0 + r46.x), (r40.y * 3.0 + r46.y), (r40.w * 3.0 + r46.z));
        r0.w = max(r40.y, r40.x);
        r0.w = max(r40.w, r0.w);
        r0.w = (r0.w + -(cb0[11].x));
        r40.xyw = float3((-(r0.w) + r40.x), (-(r0.w) + r40.y), (-(r0.w) + r40.w));
        r40.xyw = float3(max(r40.x, 0.0), max(r40.y, 0.0), max(r40.w, 0.0));
        r0.w = ((r40.x * 1.0) + (r40.y * 1.0) + (r40.w * 1.0));
        r40.xyw = float3((r40.x / r0.w), (r40.y / r0.w), (r40.w / r0.w));
        r45.xyzw = float4((r40.y * r45.x), (r40.y * r45.y), (r40.y * r45.z), (r40.y * r45.w));
        r44.xyzw = float4((r44.x * r40.x + r45.x), (r44.y * r40.x + r45.y), (r44.z * r40.x + r45.z), (r44.w * r40.x + r45.w));
        r43.xyzw = float4((r43.x * r40.w + r44.x), (r43.y * r40.w + r44.y), (r43.z * r40.w + r44.z), (r43.w * r40.w + r44.w));
    } else {
        r40.xyw = float3(r5.x, r5.y, r5.z);
        r43.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r40.z) != 0u) {
        r11.y = (cb0[14].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.y), 0.0);
        r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r12.yz = float2(asfloat((((0.6600000262260437) < (r44.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r44.x)) ? 0xFFFFFFFFu : 0u)));
        r37.xyz = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
        r37.xyz = float3(((asuint(r12.y) != 0u) ? 0.0 : r37.x), ((asuint(r12.y) != 0u) ? 1.0 : r37.y), ((asuint(r12.y) != 0u) ? 0.0 : r37.z));
        r44.xyz = float3(asfloat((((0.0010000000474974513) < (r37.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r37.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r37.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r44.x) != 0u) {
            r28.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r28.x, r28.y, r28.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
            r31.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r31.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r44.y) != 0u) {
            r7.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
            r35.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r35.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r44.z) != 0u) {
            r6.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r0.w = ((r37.x * 1.0) + (r37.y * 1.0) + (r37.z * 1.0));
        r37.xyz = float3((r37.x / r0.w), (r37.y / r0.w), (r37.z / r0.w));
        r44.x = r31.w;
        r44.y = r35.w;
        r44.z = r18.w;
        r37.xyz = float3((r37.x * 3.0 + r44.x), (r37.y * 3.0 + r44.y), (r37.z * 3.0 + r44.z));
        r0.w = max(r37.y, r37.x);
        r0.w = max(r37.z, r0.w);
        r0.w = (r0.w + -(cb0[11].x));
        r37.xyz = float3((-(r0.w) + r37.x), (-(r0.w) + r37.y), (-(r0.w) + r37.z));
        r37.xyz = float3(max(r37.x, 0.0), max(r37.y, 0.0), max(r37.z, 0.0));
        r0.w = ((r37.x * 1.0) + (r37.y * 1.0) + (r37.z * 1.0));
        r5.xyz = float3((r37.x / r0.w), (r37.y / r0.w), (r37.z / r0.w));
        r35.xyzw = float4((r5.y * r35.x), (r5.y * r35.y), (r5.y * r35.z), (r5.y * r35.w));
        r31.xyzw = float4((r31.x * r5.x + r35.x), (r31.y * r5.x + r35.y), (r31.z * r5.x + r35.z), (r31.w * r5.x + r35.w));
        r18.xyzw = float4((r18.x * r5.z + r31.x), (r18.y * r5.z + r31.y), (r18.z * r5.z + r31.z), (r18.w * r5.z + r31.w));
    } else {
        r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r12.x, r12.w), 0.0);
    r31.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.w), 0.0);
    r35.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.x, r16.w), 0.0);
    r37.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.w), 0.0);
    r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r44.x = r31.w;
    r44.y = r35.w;
    r44.z = r37.w;
    r31.xyzw = float4((r44.x + cb0[11].x), (r44.y + cb0[11].x), (r44.z + cb0[11].x), (r44.w + cb0[11].x));
    r31.xyzw = float4(max(r31.x, 9.999999747378752e-05), max(r31.y, 9.999999747378752e-05), max(r31.z, 9.999999747378752e-05), max(r31.w, 9.999999747378752e-05));
    r31.xyzw = float4(min(r31.x, 1.0), min(r31.y, 1.0), min(r31.z, 1.0), min(r31.w, 1.0));
    r0.w = ((r31.x * r2.x) + (r31.y * r2.y) + (r31.z * r2.z) + (r31.w * r2.w));
    r3.w = max(r39.w, 0.0010000000474974513);
    r31.x = (r2.x * r3.w);
    r2.x = max(r42.w, 0.0010000000474974513);
    r31.y = (r2.x * r2.y);
    r2.x = max(r43.w, 0.0010000000474974513);
    r31.z = (r2.x * r2.z);
    r2.x = max(r18.w, 0.0010000000474974513);
    r31.w = (r2.x * r2.w);
    r2.x = max(r31.z, r31.y);
    r2.x = max(r2.x, r31.x);
    r2.x = max(r31.w, r2.x);
    r0.w = (r0.w * r2.x);
    r0.w = max(r0.w, 9.999999747378752e-05);
    r2.x = (-(r0.w) + r2.x);
    r0.w = (1.0 / r0.w);
    r2.xyzw = float4((-(r2.x) + r31.x), (-(r2.x) + r31.y), (-(r2.x) + r31.z), (-(r2.x) + r31.w));
    r2.xyzw = float4(saturate((r0.w * r2.x)), saturate((r0.w * r2.y)), saturate((r0.w * r2.z)), saturate((r0.w * r2.w)));
    r0.w = (r2.y + r2.x);
    r0.w = (r2.z + r0.w);
    r0.w = (r2.w + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r2.xyzw = float4((r0.w * r2.x), (r0.w * r2.y), (r0.w * r2.z), (r0.w * r2.w));
    r30.xyzw = float4((r2.y * r30.x), (r2.y * r30.y), (r2.y * r30.z), (r2.y * r30.w));
    r29.xyzw = float4((r29.x * r2.x + r30.x), (r29.y * r2.x + r30.y), (r29.z * r2.x + r30.z), (r29.w * r2.x + r30.w));
    r29.xyzw = float4((r32.x * r2.z + r29.x), (r32.y * r2.z + r29.y), (r32.z * r2.z + r29.z), (r32.w * r2.z + r29.w));
    r8.xyzw = float4((r8.x * r2.w + r29.x), (r8.y * r2.w + r29.y), (r8.z * r2.w + r29.z), (r8.w * r2.w + r29.w));
    r29.xyzw = float4((r2.y * r34.x), (r2.y * r34.y), (r2.y * r34.z), (r2.y * r34.w));
    r29.xyzw = float4((r33.x * r2.x + r29.x), (r33.y * r2.x + r29.y), (r33.z * r2.x + r29.z), (r33.w * r2.x + r29.w));
    r29.xyzw = float4((r36.x * r2.z + r29.x), (r36.y * r2.z + r29.y), (r36.z * r2.z + r29.z), (r36.w * r2.z + r29.w));
    r9.xyzw = float4((r9.x * r2.w + r29.x), (r9.y * r2.w + r29.y), (r9.z * r2.w + r29.z), (r9.w * r2.w + r29.w));
    r15.xyzw = float4((r2.y * r15.x), (r2.y * r15.y), (r2.y * r15.z), (r2.y * r15.w));
    r13.xyzw = float4((r13.x * r2.x + r15.x), (r13.y * r2.x + r15.y), (r13.z * r2.x + r15.z), (r13.w * r2.x + r15.w));
    r13.xyzw = float4((r17.x * r2.z + r13.x), (r17.y * r2.z + r13.y), (r17.z * r2.z + r13.z), (r17.w * r2.z + r13.w));
    r10.xyzw = float4((r10.x * r2.w + r13.x), (r10.y * r2.w + r13.y), (r10.z * r2.w + r13.z), (r10.w * r2.w + r13.w));
    r12.yzw = float3(asfloat((((0.0010000000474974513) < (r38.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r12.y) != 0u) {
        r19.w = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r19.x, r19.y, r19.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
        r13.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r13.xyz = float3(0.5, 0.5, 0.0);
    }
    if (asuint(r12.z) != 0u) {
        r20.w = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r20.x, r20.y, r20.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
        r15.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r15.xyz = float3(0.5, 0.5, 0.0);
    }
    if (asuint(r12.w) != 0u) {
        r21.w = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r21.x, r21.y, r21.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
        r17.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r17.xyz = float3(0.5, 0.5, 0.0);
    }
    r19.yz = float2((r13.x * 2.0 + -1.0), (r13.y * 2.0 + -1.0));
    r20.yz = float2((r15.x * 2.0 + -1.0), (r15.y * 2.0 + -1.0));
    r21.yz = float2((r17.x * 2.0 + -1.0), (r17.y * 2.0 + -1.0));
    r19.x = (r4.x * r19.y);
    r20.x = (r4.y * r20.y);
    r21.x = (r4.z * r21.y);
    r12.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.y);
    r12.w = abs(i.f_TEXCOORD1.x);
    r12.yzw = float3((r12.y + 0.0), (r12.z + 0.0), (r12.w + 1.0));
    r16.yz = float2(-(r19.x), -(r19.z));
    r16.w = 1.0;
    r0.w = ((r12.y * r16.y) + (r12.z * r16.z) + (r12.w * r16.w));
    r13.xyw = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
    r13.xyw = float3((r13.x / r12.w), (r13.y / r12.w), (r13.w / r12.w));
    r19.yzw = float3((-(r16.y) + r13.x), (-(r16.z) + r13.y), (-(r16.w) + r13.w));
    r29.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.z);
    r29.z = abs(i.f_TEXCOORD1.y);
    r13.xyw = float3((r29.x + 0.0), (r29.y + 0.0), (r29.z + 1.0));
    r20.xy = float2((r20.x * 1.0), (r20.z * -1.0));
    r20.z = 1.0;
    r0.w = ((r13.x * r20.x) + (r13.y * r20.y) + (r13.w * r20.z));
    r15.xyw = float3((r0.w * r13.x), (r0.w * r13.y), (r0.w * r13.w));
    r15.xyw = float3((r15.x / r13.w), (r15.y / r13.w), (r15.w / r13.w));
    r20.xyz = float3((-(r20.x) + r15.x), (-(r20.y) + r15.y), (-(r20.z) + r15.w));
    r29.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y);
    r29.z = abs(i.f_TEXCOORD1.z);
    r15.xyw = float3((r29.x + 0.0), (r29.y + 0.0), (r29.z + 1.0));
    r21.xy = float2(-(r21.x), -(r21.z));
    r21.z = 1.0;
    r0.w = ((r15.x * r21.x) + (r15.y * r21.y) + (r15.w * r21.z));
    r16.yzw = float3((r0.w * r15.x), (r0.w * r15.y), (r0.w * r15.w));
    r16.yzw = float3((r16.y / r15.w), (r16.z / r15.w), (r16.w / r15.w));
    r21.xyz = float3((-(r21.x) + r16.y), (-(r21.y) + r16.z), (-(r21.z) + r16.w));
    r19.x = (r4.x * r19.w);
    r20.w = (r4.y * r20.z);
    r21.w = (r4.w * r21.z);
    r16.yzw = float3((r38.y * r20.x), (r38.y * r20.w), (r38.y * r20.y));
    r16.yzw = float3((r19.x * r38.x + r16.y), (r19.z * r38.x + r16.z), (r19.y * r38.x + r16.w));
    r16.yzw = float3((r21.x * r38.z + r16.y), (r21.y * r38.z + r16.z), (r21.w * r38.z + r16.w));
    r17.x = ((i.f_TEXCOORD2.x * r16.y) + (i.f_TEXCOORD2.y * r16.z) + (i.f_TEXCOORD2.z * r16.w));
    r17.y = ((-(r0.x) * r16.y) + (-(r0.y) * r16.z) + (-(r0.z) * r16.w));
    r0.w = (r38.y * r15.z);
    r0.w = (r13.z * r38.x + r0.w);
    r19.z = (r17.z * r38.z + r0.w);
    r16.yzw = float3(asfloat((((0.0) < (r2.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r16.y) != 0u) {
        r20.xyz = float3(asfloat((((0.0010000000474974513) < (r41.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r20.x) != 0u) {
            r22.w = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r22.x, r22.y, r22.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
            r21.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r21.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r20.y) != 0u) {
            r23.w = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r23.x, r23.y, r23.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r20.z) != 0u) {
            r24.w = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r24.x, r24.y, r24.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r20.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r20.xyz = float3(0.5, 0.5, 0.0);
        }
        r23.yz = float2((r21.x * 2.0 + -1.0), (r21.y * 2.0 + -1.0));
        r24.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r29.yz = float2((r20.x * 2.0 + -1.0), (r20.y * 2.0 + -1.0));
        r23.x = (r4.x * r23.y);
        r24.x = (r4.y * r24.y);
        r29.x = (r4.z * r29.y);
        r23.yz = float2(-(r23.x), -(r23.z));
        r23.w = 1.0;
        r0.w = ((r12.y * r23.y) + (r12.z * r23.z) + (r12.w * r23.w));
        r20.xyw = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
        r20.xyw = float3((r20.x / r12.w), (r20.y / r12.w), (r20.w / r12.w));
        r23.yzw = float3((-(r23.y) + r20.x), (-(r23.z) + r20.y), (-(r23.w) + r20.w));
        r24.xy = float2((r24.x * 1.0), (r24.z * -1.0));
        r24.z = 1.0;
        r0.w = ((r13.x * r24.x) + (r13.y * r24.y) + (r13.w * r24.z));
        r20.xyw = float3((r0.w * r13.x), (r0.w * r13.y), (r0.w * r13.w));
        r20.xyw = float3((r20.x / r13.w), (r20.y / r13.w), (r20.w / r13.w));
        r24.xyz = float3((-(r24.x) + r20.x), (-(r24.y) + r20.y), (-(r24.z) + r20.w));
        r29.xy = float2(-(r29.x), -(r29.z));
        r29.z = 1.0;
        r0.w = ((r15.x * r29.x) + (r15.y * r29.y) + (r15.w * r29.z));
        r20.xyw = float3((r0.w * r15.x), (r0.w * r15.y), (r0.w * r15.w));
        r20.xyw = float3((r20.x / r15.w), (r20.y / r15.w), (r20.w / r15.w));
        r29.xyz = float3((-(r29.x) + r20.x), (-(r29.y) + r20.y), (-(r29.z) + r20.w));
        r23.x = (r4.x * r23.w);
        r24.w = (r4.y * r24.z);
        r29.w = (r4.w * r29.z);
        r20.xyw = float3((r41.y * r24.x), (r41.y * r24.w), (r41.y * r24.y));
        r20.xyw = float3((r23.x * r41.x + r20.x), (r23.z * r41.x + r20.y), (r23.y * r41.x + r20.w));
        r20.xyw = float3((r29.x * r41.z + r20.x), (r29.y * r41.z + r20.y), (r29.w * r41.z + r20.w));
        r21.x = ((i.f_TEXCOORD2.x * r20.x) + (i.f_TEXCOORD2.y * r20.y) + (i.f_TEXCOORD2.z * r20.w));
        r21.y = ((-(r0.x) * r20.x) + (-(r0.y) * r20.y) + (-(r0.z) * r20.w));
        r0.w = (r41.y * r22.z);
        r0.w = (r21.z * r41.x + r0.w);
        r20.z = (r20.z * r41.z + r0.w);
    } else {
        r21.xy = float2(0.0, 0.0);
        r20.z = 0.0;
    }
    if (asuint(r16.z) != 0u) {
        r22.xyz = float3(asfloat((((0.0010000000474974513) < (r40.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.w)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r22.x) != 0u) {
            r25.w = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r25.x, r25.y, r25.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
            r23.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r23.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r22.y) != 0u) {
            r26.w = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r26.x, r26.y, r26.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r24.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r24.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r22.z) != 0u) {
            r27.w = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r27.x, r27.y, r27.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyz = float3(0.5, 0.5, 0.0);
        }
        r25.yz = float2((r23.x * 2.0 + -1.0), (r23.y * 2.0 + -1.0));
        r26.yz = float2((r24.x * 2.0 + -1.0), (r24.y * 2.0 + -1.0));
        r27.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r25.x = (r4.x * r25.y);
        r26.x = (r4.y * r26.y);
        r27.x = (r4.z * r27.y);
        r25.yz = float2(-(r25.x), -(r25.z));
        r25.w = 1.0;
        r0.w = ((r12.y * r25.y) + (r12.z * r25.z) + (r12.w * r25.w));
        r22.xyw = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
        r22.xyw = float3((r22.x / r12.w), (r22.y / r12.w), (r22.w / r12.w));
        r25.yzw = float3((-(r25.y) + r22.x), (-(r25.z) + r22.y), (-(r25.w) + r22.w));
        r26.xy = float2((r26.x * 1.0), (r26.z * -1.0));
        r26.z = 1.0;
        r0.w = ((r13.x * r26.x) + (r13.y * r26.y) + (r13.w * r26.z));
        r22.xyw = float3((r0.w * r13.x), (r0.w * r13.y), (r0.w * r13.w));
        r22.xyw = float3((r22.x / r13.w), (r22.y / r13.w), (r22.w / r13.w));
        r26.xyz = float3((-(r26.x) + r22.x), (-(r26.y) + r22.y), (-(r26.z) + r22.w));
        r27.xy = float2(-(r27.x), -(r27.z));
        r27.z = 1.0;
        r0.w = ((r15.x * r27.x) + (r15.y * r27.y) + (r15.w * r27.z));
        r22.xyw = float3((r0.w * r15.x), (r0.w * r15.y), (r0.w * r15.w));
        r22.xyw = float3((r22.x / r15.w), (r22.y / r15.w), (r22.w / r15.w));
        r27.xyz = float3((-(r27.x) + r22.x), (-(r27.y) + r22.y), (-(r27.z) + r22.w));
        r25.x = (r4.x * r25.w);
        r26.w = (r4.y * r26.z);
        r27.w = (r4.w * r27.z);
        r22.xyw = float3((r40.y * r26.x), (r40.y * r26.w), (r40.y * r26.y));
        r22.xyw = float3((r25.x * r40.x + r22.x), (r25.z * r40.x + r22.y), (r25.y * r40.x + r22.w));
        r22.xyw = float3((r27.x * r40.w + r22.x), (r27.y * r40.w + r22.y), (r27.w * r40.w + r22.w));
        r23.x = ((i.f_TEXCOORD2.x * r22.x) + (i.f_TEXCOORD2.y * r22.y) + (i.f_TEXCOORD2.z * r22.w));
        r23.y = ((-(r0.x) * r22.x) + (-(r0.y) * r22.y) + (-(r0.z) * r22.w));
        r0.w = (r40.y * r24.z);
        r0.w = (r23.z * r40.x + r0.w);
        r22.z = (r22.z * r40.w + r0.w);
    } else {
        r23.xy = float2(0.0, 0.0);
        r22.z = 0.0;
    }
    if (asuint(r16.w) != 0u) {
        r16.yzw = float3(asfloat((((0.0010000000474974513) < (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r16.y) != 0u) {
            r28.w = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r28.x, r28.y, r28.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
            r8.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r8.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r16.z) != 0u) {
            r7.w = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r7.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r7.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r16.w) != 0u) {
            r6.w = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r6.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r6.xyz = float3(0.5, 0.5, 0.0);
        }
        r9.yz = float2((r8.x * 2.0 + -1.0), (r8.y * 2.0 + -1.0));
        r10.yz = float2((r7.x * 2.0 + -1.0), (r7.y * 2.0 + -1.0));
        r24.yz = float2((r6.x * 2.0 + -1.0), (r6.y * 2.0 + -1.0));
        r9.x = (r4.x * r9.y);
        r10.x = (r4.y * r10.y);
        r24.x = (r4.z * r24.y);
        r1.yz = float2(-(r9.x), -(r9.z));
        r1.w = 1.0;
        r0.w = ((r12.y * r1.y) + (r12.z * r1.z) + (r12.w * r1.w));
        r6.xyw = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
        r6.xyw = float3((r6.x / r12.w), (r6.y / r12.w), (r6.w / r12.w));
        r9.yzw = float3((-(r1.y) + r6.x), (-(r1.z) + r6.y), (-(r1.w) + r6.w));
        r10.xy = float2((r10.x * 1.0), (r10.z * -1.0));
        r10.z = 1.0;
        r0.w = ((r13.x * r10.x) + (r13.y * r10.y) + (r13.w * r10.z));
        r1.yzw = float3((r0.w * r13.x), (r0.w * r13.y), (r0.w * r13.w));
        r1.yzw = float3((r1.y / r13.w), (r1.z / r13.w), (r1.w / r13.w));
        r10.xyz = float3((-(r10.x) + r1.y), (-(r10.y) + r1.z), (-(r10.z) + r1.w));
        r13.xy = float2(-(r24.x), -(r24.z));
        r13.z = 1.0;
        r0.w = ((r15.x * r13.x) + (r15.y * r13.y) + (r15.w * r13.z));
        r1.yzw = float3((r0.w * r15.x), (r0.w * r15.y), (r0.w * r15.w));
        r1.yzw = float3((r1.y / r15.w), (r1.z / r15.w), (r1.w / r15.w));
        r13.xyz = float3((-(r13.x) + r1.y), (-(r13.y) + r1.z), (-(r13.z) + r1.w));
        r9.x = (r4.x * r9.w);
        r10.w = (r4.y * r10.z);
        r13.w = (r4.w * r13.z);
        r1.yzw = float3((r5.y * r10.x), (r5.y * r10.w), (r5.y * r10.y));
        r1.yzw = float3((r9.x * r5.x + r1.y), (r9.z * r5.x + r1.z), (r9.y * r5.x + r1.w));
        r1.yzw = float3((r13.x * r5.z + r1.y), (r13.y * r5.z + r1.z), (r13.w * r5.z + r1.w));
        r4.x = ((i.f_TEXCOORD2.x * r1.y) + (i.f_TEXCOORD2.y * r1.z) + (i.f_TEXCOORD2.z * r1.w));
        r4.y = ((-(r0.x) * r1.y) + (-(r0.y) * r1.z) + (-(r0.z) * r1.w));
        r0.w = (r5.y * r7.z);
        r0.w = (r8.z * r5.x + r0.w);
        r5.z = (r6.z * r5.z + r0.w);
    } else {
        r4.xy = float2(0.0, 0.0);
        r5.z = 0.0;
    }
    r14.x = r12.x;
    r14.yw = float2((cb0[14].y * 2.5), (cb0[14].y * 2.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.x, r14.y), 0.0);
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.w), 0.0);
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r11.x = r16.x;
    r11.yw = float2((cb0[14].y * 2.5), (cb0[14].y * 2.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.x, r11.y), 0.0);
    r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.w), 0.0);
    r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r19.xy = float2((r6.x * r17.x), (r6.x * r17.y));
    r20.xy = float2((r7.x * r21.x), (r7.x * r21.y));
    r22.xy = float2((r8.x * r23.x), (r8.x * r23.y));
    r5.xy = float2((r4.x * r9.x), (r4.y * r9.x));
    r1.yzw = float3((r2.y * r42.x), (r2.y * r42.y), (r2.y * r42.z));
    r1.yzw = float3((r39.x * r2.x + r1.y), (r39.y * r2.x + r1.z), (r39.z * r2.x + r1.w));
    r1.yzw = float3((r43.x * r2.z + r1.y), (r43.y * r2.z + r1.z), (r43.z * r2.z + r1.w));
    r1.yzw = float3((r18.x * r2.w + r1.y), (r18.y * r2.w + r1.z), (r18.z * r2.w + r1.w));
    r4.xyz = float3((r2.y * r20.x), (r2.y * r20.y), (r2.y * r20.z));
    r4.xyz = float3((r19.x * r2.x + r4.x), (r19.y * r2.x + r4.y), (r19.z * r2.x + r4.z));
    r2.xyz = float3((r22.x * r2.z + r4.x), (r22.y * r2.z + r4.y), (r22.z * r2.z + r4.z));
    r2.xyz = float3((r5.x * r2.w + r2.x), (r5.y * r2.w + r2.y), (r5.z * r2.w + r2.z));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r0.w = min(r0.w, 1.0);
    r0.w = (-(r0.w) + 1.0);
    r2.w = sqrt(r0.w);
    r3.z = r1.x;
    _smp = _Diffuse.SampleLevel(sampler__Diffuse, float3(r3.x, r3.y, r3.z), 11.0);
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = saturate((r4.x + 2.0));
    _smp = _NormalSAO.SampleLevel(sampler__NormalSAO, float3(r3.x, r3.y, r3.z), 11.0);
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = saturate((r3.x + 2.0));
    r0.w = (r0.w * r1.x);
    r1.xyz = float3((r0.w * r1.y), (r0.w * r1.z), (r0.w * r1.w));
    r2.xyw = float3((r0.w * r2.x), (r0.w * r2.y), (r0.w * r2.w));
    r3.xyz = float3((-(i.f_TEXCOORD0.x) + cb2[0].x), (-(i.f_TEXCOORD0.y) + cb2[0].y), (-(i.f_TEXCOORD0.z) + cb2[0].z));
    r0.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r0.w = rsqrt(r0.w);
    r4.xyz = float3((r0.w * r3.x), (r0.w * r3.y), (r0.w * r3.z));
    r5.xyz = float3((-(i.f_TEXCOORD0.x) + cb1[4].x), (-(i.f_TEXCOORD0.y) + cb1[4].y), (-(i.f_TEXCOORD0.z) + cb1[4].z));
    r1.w = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
    r1.w = rsqrt(r1.w);
    r5.xyz = float3((r1.w * r5.x), (r1.w * r5.y), (r1.w * r5.z));
    r0.xyz = float3((-(r0.x) * r2.y), (-(r0.y) * r2.y), (-(r0.z) * r2.y));
    r0.xyz = float3((r2.x * i.f_TEXCOORD2.x + r0.x), (r2.x * i.f_TEXCOORD2.y + r0.y), (r2.x * i.f_TEXCOORD2.z + r0.z));
    r0.xyz = float3((r2.w * i.f_TEXCOORD1.x + r0.x), (r2.w * i.f_TEXCOORD1.y + r0.y), (r2.w * i.f_TEXCOORD1.z + r0.z));
    r1.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r1.w = rsqrt(r1.w);
    r0.xyz = float3((r0.x * r1.w), (r0.y * r1.w), (r0.z * r1.w));
    r2.xyw = float3((i.f_TEXCOORD0.y * cb0[5].x), (i.f_TEXCOORD0.y * cb0[5].y), (i.f_TEXCOORD0.y * cb0[5].z));
    r2.xyw = float3((cb0[4].x * i.f_TEXCOORD0.x + r2.x), (cb0[4].y * i.f_TEXCOORD0.x + r2.y), (cb0[4].z * i.f_TEXCOORD0.x + r2.w));
    r2.xyw = float3((cb0[6].x * i.f_TEXCOORD0.z + r2.x), (cb0[6].y * i.f_TEXCOORD0.z + r2.y), (cb0[6].z * i.f_TEXCOORD0.z + r2.w));
    r2.xyw = float3((r2.x + cb0[7].x), (r2.y + cb0[7].y), (r2.w + cb0[7].z));
    r1.w = asfloat((((cb3[0].x) == (1.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        r1.w = asfloat((((cb3[0].y) == (1.0)) ? 0xFFFFFFFFu : 0u));
        r6.xyz = float3((i.f_TEXCOORD0.y * cb3[2].x), (i.f_TEXCOORD0.y * cb3[2].y), (i.f_TEXCOORD0.y * cb3[2].z));
        r6.xyz = float3((cb3[1].x * i.f_TEXCOORD0.x + r6.x), (cb3[1].y * i.f_TEXCOORD0.x + r6.y), (cb3[1].z * i.f_TEXCOORD0.x + r6.z));
        r6.xyz = float3((cb3[3].x * i.f_TEXCOORD0.z + r6.x), (cb3[3].y * i.f_TEXCOORD0.z + r6.y), (cb3[3].z * i.f_TEXCOORD0.z + r6.z));
        r6.xyz = float3((r6.x + cb3[4].x), (r6.y + cb3[4].y), (r6.z + cb3[4].z));
        r6.xyz = float3(((asuint(r1.w) != 0u) ? r6.x : i.f_TEXCOORD0.x), ((asuint(r1.w) != 0u) ? r6.y : i.f_TEXCOORD0.y), ((asuint(r1.w) != 0u) ? r6.z : i.f_TEXCOORD0.z));
        r6.xyz = float3((r6.x + -(cb3[6].x)), (r6.y + -(cb3[6].y)), (r6.z + -(cb3[6].z)));
        r6.yzw = float3((r6.x * cb3[5].x), (r6.y * cb3[5].y), (r6.z * cb3[5].z));
        r1.w = (r6.y * 0.25 + 0.75);
        r3.w = (cb3[0].z * 0.5 + 0.75);
        r6.x = max(r1.w, r3.w);
        _smp = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, float3(r6.x, r6.z, r6.w));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r6.xyzw = float4(1.0, 1.0, 1.0, 1.0);
    }
    r1.w = saturate(((r6.x * cb2[46].x) + (r6.y * cb2[46].y) + (r6.z * cb2[46].z) + (r6.w * cb2[46].w)));
    r2.x = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.w * r2.w));
    _smp = _LightTexture0.Sample(sampler__LightTexture0, float2(r2.x, r2.x));
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (r1.w * r6.x);
    r2.xyw = float3((r1.w * cb0[2].x), (r1.w * cb0[2].y), (r1.w * cb0[2].z));
    r1.w = (-(r2.z) + 1.0);
    r3.xyz = float3((r3.x * r0.w + r5.x), (r3.y * r0.w + r5.y), (r3.z * r0.w + r5.z));
    r0.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = rsqrt(r0.w);
    r3.xyz = float3((r0.w * r3.x), (r0.w * r3.y), (r0.w * r3.z));
    r0.w = ((r0.x * r5.x) + (r0.y * r5.y) + (r0.z * r5.z));
    r2.z = saturate(((r0.x * r4.x) + (r0.y * r4.y) + (r0.z * r4.z)));
    r0.x = saturate(((r0.x * r3.x) + (r0.y * r3.y) + (r0.z * r3.z)));
    r0.y = saturate(((r4.x * r3.x) + (r4.y * r3.y) + (r4.z * r3.z)));
    r0.z = (r0.y * r0.y);
    r0.z = ((r0.z * r1.w) + (r0.z * r1.w));
    r0.z = (r0.z + -0.5);
    r3.x = (-(r2.z) + 1.0);
    r3.y = (r3.x * r3.x);
    r3.y = (r3.y * r3.y);
    r3.x = (r3.x * r3.y);
    r3.x = (r0.z * r3.x + 1.0);
    r3.y = (-abs(r0.w) + 1.0);
    r3.z = (r3.y * r3.y);
    r3.z = (r3.z * r3.z);
    r3.y = (r3.y * r3.z);
    r0.z = (r0.z * r3.y + 1.0);
    r0.z = (r0.z * r3.x);
    r1.w = (r1.w * r1.w);
    r1.w = max(r1.w, 0.0020000000949949026);
    r3.x = (-(r1.w) + 1.0);
    r3.y = (abs(r0.w) * r3.x + r1.w);
    r3.x = (r2.z * r3.x + r1.w);
    r0.w = (abs(r0.w) * r3.x);
    r0.w = (r2.z * r3.y + r0.w);
    r0.w = (r0.w + 9.999999747378752e-06);
    r0.w = (0.5 / r0.w);
    r1.w = (r1.w * r1.w);
    r3.x = (r0.x * r1.w + -(r0.x));
    r0.x = (r3.x * r0.x + 1.0);
    r1.xyzw = float4((r1.x * 0.9599999785423279), (r1.y * 0.9599999785423279), (r1.z * 0.9599999785423279), (r1.w * 0.31830987334251404));
    r0.x = (r0.x * r0.x + 1.0000000116860974e-07);
    r0.x = (r1.w / r0.x);
    r0.x = (r0.x * r0.w);
    r0.x = (r0.x * 3.1415927410125732);
    r0.xz = float2((r2.z * r0.x), (r2.z * r0.z));
    r0.x = max(r0.x, 0.0);
    r3.xyz = float3((r0.z * r2.x), (r0.z * r2.y), (r0.z * r2.w));
    r0.xzw = float3((r2.x * r0.x), (r2.y * r0.x), (r2.w * r0.x));
    r0.y = (-(r0.y) + 1.0);
    r1.w = (r0.y * r0.y);
    r1.w = (r1.w * r1.w);
    r0.y = (r0.y * r1.w);
    r0.y = (r0.y * 0.9599999785423279 + 0.03999999910593033);
    r0.xyz = float3((r0.y * r0.x), (r0.y * r0.z), (r0.y * r0.w));
    o0.xyz = float3((r1.x * r3.x + r0.x), (r1.y * r3.y + r0.y), (r1.z * r3.z + r0.z));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "Deferred" }
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
    uint a3 : SV_InstanceID;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD9 : TEXCOORD9;
    float4 f_SV_InstanceID0 : VSOUT0;
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
    float4 s2 : SV_Target2;
    float4 s3 : SV_Target3;
};
float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
int unity_BaseInstanceID;
Texture2D _TerrainHeightmapTexture;
SamplerState sampler__TerrainHeightmapTexture;
float4 _UVScale;
float _Contrast;
float4 _Control0_TexelSize;
float4 _PerTexProps_TexelSize;
float _TriplanarContrast;
float4 _TriplanarUVScale;
Texture2D _Control0;
SamplerState sampler__Control0;
Texture2D _Control1;
SamplerState sampler__Control1;
Texture2D _PerTexProps;
SamplerState sampler__PerTexProps;
Texture2DArray _Diffuse;
SamplerState sampler__Diffuse;
Texture2DArray _NormalSAO;
SamplerState sampler__NormalSAO;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 v3 = float4(asfloat(v.a3), 0.0, 0.0, 0.0);
    v2f o = (v2f)0;
    float4 cb0[18];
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
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(_TerrainHeightmapRecipSize.x, _TerrainHeightmapRecipSize.y, _TerrainHeightmapRecipSize.z, _TerrainHeightmapRecipSize.w);
    cb0[17] = float4(_TerrainHeightmapScale.x, _TerrainHeightmapScale.y, _TerrainHeightmapScale.z, _TerrainHeightmapScale.w);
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
    float4 cb3[1];
    cb3[0] = float4((float)(unity_BaseInstanceID), 0.0, 0.0, 0.0);
    float4 cb4[2];
    cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
    r0.x = asfloat((asuint(v3.x) + asuint(cb3[0].x)));
    r0.yz = float2((v.a0.x + cb4[(int)(r0.x)].x), (v.a0.y + cb4[(int)(r0.x)].y));
    r0.xy = float2((r0.y * cb4[(int)(r0.x)].z), (r0.z * cb4[(int)(r0.x)].z));
    r0.zw = float2((r0.x * cb0[16].z), (r0.y * cb0[16].w));
    r0.xy = float2((r0.x * cb0[17].x), (r0.y * cb0[17].z));
    r1.xy = float2((r0.z / cb0[16].z), (r0.w / cb0[16].w));
    o.f_TEXCCOORD3.xy = float2(r0.z, r0.w);
    r0.zw = float2((r1.x + 0.5), (r1.y + 0.5));
    r0.zw = float2((r0.z * cb0[16].x), (r0.w * cb0[16].y));
    _smp = _TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, float2(r0.z, r0.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (r1.x * cb0[17].y);
    r1.xyzw = float4((r0.z * cb1[1].x), (r0.z * cb1[1].y), (r0.z * cb1[1].z), (r0.z * cb1[1].w));
    r1.xyzw = float4((cb1[0].x * r0.x + r1.x), (cb1[0].y * r0.x + r1.y), (cb1[0].z * r0.x + r1.z), (cb1[0].w * r0.x + r1.w));
    r0.xyzw = float4((cb1[2].x * r0.y + r1.x), (cb1[2].y * r0.y + r1.y), (cb1[2].z * r0.y + r1.z), (cb1[2].w * r0.y + r1.w));
    r1.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    o.f_TEXCOORD0.xyz = float3((cb1[3].x * v.a0.w + r0.x), (cb1[3].y * v.a0.w + r0.y), (cb1[3].z * v.a0.w + r0.z));
    r0.xyzw = float4((r1.y * cb2[18].x), (r1.y * cb2[18].y), (r1.y * cb2[18].z), (r1.y * cb2[18].w));
    r0.xyzw = float4((cb2[17].x * r1.x + r0.x), (cb2[17].y * r1.x + r0.y), (cb2[17].z * r1.x + r0.z), (cb2[17].w * r1.x + r0.w));
    r0.xyzw = float4((cb2[19].x * r1.z + r0.x), (cb2[19].y * r1.z + r0.y), (cb2[19].z * r1.z + r0.z), (cb2[19].w * r1.z + r0.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r1.w + r0.x), (cb2[20].y * r1.w + r0.y), (cb2[20].z * r1.w + r0.z), (cb2[20].w * r1.w + r0.w));
    r0.x = ((cb1[1].x * cb1[1].x) + (cb1[1].y * cb1[1].y) + (cb1[1].z * cb1[1].z));
    r0.x = rsqrt(r0.x);
    r0.xyz = float3((r0.x * cb1[1].x), (r0.x * cb1[1].y), (r0.x * cb1[1].z));
    o.f_TEXCOORD1.xyz = float3(r0.x, r0.y, r0.z);
    r1.xyz = float3((r0.z * 0.0), (r0.x * 1.0), (r0.y * 0.0));
    o.f_TEXCOORD2.xyz = float3((r0.y * 1.0 + -(r1.x)), (r0.z * 0.0 + -(r1.y)), (r0.x * 0.0 + -(r1.z)));
    o.f_TEXCOORD2.w = -1.0;
    o.f_TEXCCOORD3.zw = float2(v.a2.z, v.a2.w);
    o.f_TEXCOORD9.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    o.f_SV_InstanceID0.x = v3.x;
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
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    float4 r9 = 0.0;
    float4 r10 = 0.0;
    float4 r11 = 0.0;
    float4 r12 = 0.0;
    float4 r13 = 0.0;
    float4 r14 = 0.0;
    float4 r15 = 0.0;
    float4 r16 = 0.0;
    float4 r17 = 0.0;
    float4 r18 = 0.0;
    float4 r19 = 0.0;
    float4 r20 = 0.0;
    float4 r21 = 0.0;
    float4 r22 = 0.0;
    float4 r23 = 0.0;
    float4 r24 = 0.0;
    float4 r25 = 0.0;
    float4 r26 = 0.0;
    float4 r27 = 0.0;
    float4 r28 = 0.0;
    float4 r29 = 0.0;
    float4 r30 = 0.0;
    float4 r31 = 0.0;
    float4 r32 = 0.0;
    float4 r33 = 0.0;
    float4 r34 = 0.0;
    float4 r35 = 0.0;
    float4 r36 = 0.0;
    float4 r37 = 0.0;
    float4 r38 = 0.0;
    float4 r39 = 0.0;
    float4 r40 = 0.0;
    float4 r41 = 0.0;
    float4 r42 = 0.0;
    float4 r43 = 0.0;
    float4 r44 = 0.0;
    float4 r45 = 0.0;
    float4 r46 = 0.0;
    float4 cb0[13];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_UVScale.x, _UVScale.y, _UVScale.z, _UVScale.w);
    cb0[7] = float4(_Contrast, 0.0, 0.0, 0.0);
    cb0[8] = float4(_Control0_TexelSize.x, _Control0_TexelSize.y, _Control0_TexelSize.z, _Control0_TexelSize.w);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(_PerTexProps_TexelSize.x, _PerTexProps_TexelSize.y, _PerTexProps_TexelSize.z, _PerTexProps_TexelSize.w);
    cb0[11] = float4(_TriplanarContrast, 0.0, 0.0, 0.0);
    cb0[12] = float4(_TriplanarUVScale.x, _TriplanarUVScale.y, _TriplanarUVScale.z, _TriplanarUVScale.w);
    r0.xyz = float3((i.f_TEXCOORD1.y * i.f_TEXCOORD2.z), (i.f_TEXCOORD1.z * i.f_TEXCOORD2.x), (i.f_TEXCOORD1.x * i.f_TEXCOORD2.y));
    r0.xyz = float3((i.f_TEXCOORD2.y * i.f_TEXCOORD1.z + -(r0.x)), (i.f_TEXCOORD2.z * i.f_TEXCOORD1.x + -(r0.y)), (i.f_TEXCOORD2.x * i.f_TEXCOORD1.y + -(r0.z)));
    r0.xyz = float3((r0.x * i.f_TEXCOORD2.w), (r0.y * i.f_TEXCOORD2.w), (r0.z * i.f_TEXCOORD2.w));
    r1.xy = float2((cb0[8].z + -1.0), (cb0[8].w + -1.0));
    r1.xy = float2((i.f_TEXCCOORD3.x * r1.x + 0.5), (i.f_TEXCCOORD3.y * r1.y + 0.5));
    r1.xy = float2((r1.x * cb0[8].x), (r1.y * cb0[8].y));
    _smp = _Control0.Sample(sampler__Control0, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    _smp = _Control1.Sample(sampler__Control1, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    r3.xy = float2((i.f_TEXCCOORD3.x * cb0[6].x + cb0[6].z), (i.f_TEXCCOORD3.y * cb0[6].y + cb0[6].w));
    r0.w = asfloat((((r2.y) >= (0.0)) ? 0xFFFFFFFFu : 0u));
    r4.y = asfloat((asuint(r2.y) & asuint(r0.w)));
    r4.zw = float2(0.0, 0.0);
    r5.x = r2.y;
    r5.yzw = float3(0.0, 0.0, 0.0);
    r6.z = asfloat((asuint(r0.w) & asuint(r5.x)));
    r6.xyw = float3(0.0, 0.0, 0.0);
    r6.yz = float2(((asuint(r0.w) != 0u) ? r5.x : r6.y), ((asuint(r0.w) != 0u) ? r5.w : r6.z));
    r5.xyzw = float4(((asuint(r0.w) != 0u) ? r5.x : r6.x), ((asuint(r0.w) != 0u) ? r5.y : r6.y), ((asuint(r0.w) != 0u) ? r5.z : r6.z), ((asuint(r0.w) != 0u) ? r5.w : r6.w));
    r4.xy = float2(((asuint(r0.w) != 0u) ? 0.0 : r4.y), ((asuint(r0.w) != 0u) ? 0.0 : r4.w));
    r6.y = 0.0;
    r7.xyz = float3(asfloat((((r2.z) >= (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.z) >= (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.z) >= (r5.z)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r2.z) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r8.x = r2.z;
    r8.zw = float2(1.0, 0.0);
    r4.yw = float2(((asuint(r0.w) != 0u) ? r8.x : r4.x), ((asuint(r0.w) != 0u) ? r8.z : r4.y));
    r8.y = r5.z;
    r4.x = r8.y;
    r4.xyzw = float4(((asuint(r7.z) != 0u) ? r8.y : r4.y), ((asuint(r7.z) != 0u) ? r8.x : r4.x), ((asuint(r7.z) != 0u) ? r8.z : r4.z), ((asuint(r7.z) != 0u) ? r8.w : r4.w));
    r6.xzw = float3(r4.x, r4.z, r4.w);
    r6.xyzw = float4(((asuint(r7.y) != 0u) ? r8.y : r6.x), ((asuint(r7.y) != 0u) ? r8.z : r6.y), ((asuint(r7.y) != 0u) ? r8.w : r6.z), ((asuint(r7.y) != 0u) ? r8.w : r6.w));
    r4.x = r8.x;
    r4.z = r5.y;
    r5.yz = float2(((asuint(r7.y) != 0u) ? r4.x : r4.z), ((asuint(r7.y) != 0u) ? r4.z : r4.y));
    r4.y = r5.x;
    r4.w = 1.0;
    r4.xyzw = float4(((asuint(r7.x) != 0u) ? r4.x : r5.x), ((asuint(r7.x) != 0u) ? r4.w : r5.w), ((asuint(r7.x) != 0u) ? r4.y : r5.y), ((asuint(r7.x) != 0u) ? r4.z : r5.z));
    r5.xyzw = float4(((asuint(r7.x) != 0u) ? r8.y : r6.x), ((asuint(r7.x) != 0u) ? r8.w : r6.z), ((asuint(r7.x) != 0u) ? r8.w : r6.y), ((asuint(r7.x) != 0u) ? r8.w : r6.w));
    r6.xyz = float3(asfloat((((r2.w) >= (r4.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.w) >= (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.w) >= (r4.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r2.w) >= (r5.x)) ? 0xFFFFFFFFu : 0u));
    r7.x = r2.w;
    r7.z = 2.0;
    r8.yw = float2(((asuint(r0.w) != 0u) ? r7.x : r5.x), ((asuint(r0.w) != 0u) ? r7.z : r5.w));
    r7.y = r4.w;
    r7.w = r5.y;
    r8.xz = float2(r7.y, r7.w);
    r8.xyzw = float4(((asuint(r6.z) != 0u) ? r7.y : r8.y), ((asuint(r6.z) != 0u) ? r7.x : r8.x), ((asuint(r6.z) != 0u) ? r7.z : r8.z), ((asuint(r6.z) != 0u) ? r7.w : r8.w));
    r5.xyw = float3(r7.y, r7.z, r7.w);
    r9.xzw = float3(r8.x, r8.z, r8.w);
    r9.y = r5.z;
    r9.xyzw = float4(((asuint(r6.y) != 0u) ? r5.x : r9.x), ((asuint(r6.y) != 0u) ? r5.y : r9.y), ((asuint(r6.y) != 0u) ? r5.z : r9.z), ((asuint(r6.y) != 0u) ? r5.w : r9.w));
    r8.x = r7.x;
    r8.z = r4.z;
    r4.zw = float2(((asuint(r6.y) != 0u) ? r8.x : r8.z), ((asuint(r6.y) != 0u) ? r8.z : r8.y));
    r8.y = r4.x;
    r8.w = 2.0;
    r7.xyzw = float4(((asuint(r6.x) != 0u) ? r8.x : r4.x), ((asuint(r6.x) != 0u) ? r8.w : r4.y), ((asuint(r6.x) != 0u) ? r8.y : r4.z), ((asuint(r6.x) != 0u) ? r8.z : r4.w));
    r4.xzw = float3(r5.x, r5.z, r5.w);
    r4.xyzw = float4(((asuint(r6.x) != 0u) ? r4.x : r9.x), ((asuint(r6.x) != 0u) ? r4.z : r9.z), ((asuint(r6.x) != 0u) ? r4.y : r9.y), ((asuint(r6.x) != 0u) ? r4.w : r9.w));
    r5.xyz = float3(asfloat((((r2.x) >= (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.x) >= (r7.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.x) >= (r7.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r2.x) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r2.z = 3.0;
    r6.yw = float2(((asuint(r0.w) != 0u) ? r2.x : r4.x), ((asuint(r0.w) != 0u) ? r2.z : r4.w));
    r2.y = r7.w;
    r2.w = r4.y;
    r6.xz = float2(r2.y, r2.w);
    r6.xyzw = float4(((asuint(r5.z) != 0u) ? r2.y : r6.y), ((asuint(r5.z) != 0u) ? r2.x : r6.x), ((asuint(r5.z) != 0u) ? r2.z : r6.z), ((asuint(r5.z) != 0u) ? r2.w : r6.w));
    r4.xyw = float3(r2.y, r2.z, r2.w);
    r8.xzw = float3(r6.x, r6.z, r6.w);
    r8.y = r4.z;
    r8.xyzw = float4(((asuint(r5.y) != 0u) ? r4.x : r8.x), ((asuint(r5.y) != 0u) ? r4.y : r8.y), ((asuint(r5.y) != 0u) ? r4.z : r8.z), ((asuint(r5.y) != 0u) ? r4.w : r8.w));
    r6.x = r2.x;
    r6.z = r7.z;
    r7.zw = float2(((asuint(r5.y) != 0u) ? r6.x : r6.z), ((asuint(r5.y) != 0u) ? r6.z : r6.y));
    r6.y = r7.x;
    r6.w = 3.0;
    r2.xyzw = float4(((asuint(r5.x) != 0u) ? r6.x : r7.x), ((asuint(r5.x) != 0u) ? r6.w : r7.y), ((asuint(r5.x) != 0u) ? r6.y : r7.z), ((asuint(r5.x) != 0u) ? r6.z : r7.w));
    r7.xzw = float3(r4.x, r4.z, r4.w);
    r4.xyzw = float4(((asuint(r5.x) != 0u) ? r7.x : r8.x), ((asuint(r5.x) != 0u) ? r7.z : r8.z), ((asuint(r5.x) != 0u) ? r7.y : r8.y), ((asuint(r5.x) != 0u) ? r7.w : r8.w));
    r5.xyz = float3(asfloat((((r1.y) >= (r2.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (r2.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.y) >= (r4.x)) ? 0xFFFFFFFFu : 0u));
    r6.x = r1.y;
    r6.z = 4.0;
    r7.yw = float2(((asuint(r0.w) != 0u) ? r6.x : r4.x), ((asuint(r0.w) != 0u) ? r6.z : r4.w));
    r6.y = r2.w;
    r6.w = r4.y;
    r7.xz = float2(r6.y, r6.w);
    r7.xyzw = float4(((asuint(r5.z) != 0u) ? r6.y : r7.y), ((asuint(r5.z) != 0u) ? r6.x : r7.x), ((asuint(r5.z) != 0u) ? r6.z : r7.z), ((asuint(r5.z) != 0u) ? r6.w : r7.w));
    r4.xyw = float3(r6.y, r6.z, r6.w);
    r8.xzw = float3(r7.x, r7.z, r7.w);
    r8.y = r4.z;
    r8.xyzw = float4(((asuint(r5.y) != 0u) ? r4.x : r8.x), ((asuint(r5.y) != 0u) ? r4.y : r8.y), ((asuint(r5.y) != 0u) ? r4.z : r8.z), ((asuint(r5.y) != 0u) ? r4.w : r8.w));
    r7.x = r6.x;
    r7.z = r2.z;
    r2.zw = float2(((asuint(r5.y) != 0u) ? r7.x : r7.z), ((asuint(r5.y) != 0u) ? r7.z : r7.y));
    r7.y = r2.x;
    r7.w = 4.0;
    r6.xyzw = float4(((asuint(r5.x) != 0u) ? r7.x : r2.x), ((asuint(r5.x) != 0u) ? r7.w : r2.y), ((asuint(r5.x) != 0u) ? r7.y : r2.z), ((asuint(r5.x) != 0u) ? r7.z : r2.w));
    r2.xzw = float3(r4.x, r4.z, r4.w);
    r2.xyzw = float4(((asuint(r5.x) != 0u) ? r2.x : r8.x), ((asuint(r5.x) != 0u) ? r2.z : r8.z), ((asuint(r5.x) != 0u) ? r2.y : r8.y), ((asuint(r5.x) != 0u) ? r2.w : r8.w));
    r4.xyz = float3(asfloat((((r1.z) >= (r6.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (r6.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.z) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r5.x = r1.z;
    r5.z = 5.0;
    r7.yw = float2(((asuint(r0.w) != 0u) ? r5.x : r2.x), ((asuint(r0.w) != 0u) ? r5.z : r2.w));
    r5.y = r6.w;
    r5.w = r2.y;
    r7.xz = float2(r5.y, r5.w);
    r7.xyzw = float4(((asuint(r4.z) != 0u) ? r5.y : r7.y), ((asuint(r4.z) != 0u) ? r5.x : r7.x), ((asuint(r4.z) != 0u) ? r5.z : r7.z), ((asuint(r4.z) != 0u) ? r5.w : r7.w));
    r2.xyw = float3(r5.y, r5.z, r5.w);
    r8.xzw = float3(r7.x, r7.z, r7.w);
    r8.y = r2.z;
    r8.xyzw = float4(((asuint(r4.y) != 0u) ? r2.x : r8.x), ((asuint(r4.y) != 0u) ? r2.y : r8.y), ((asuint(r4.y) != 0u) ? r2.z : r8.z), ((asuint(r4.y) != 0u) ? r2.w : r8.w));
    r7.x = r5.x;
    r7.z = r6.z;
    r6.zw = float2(((asuint(r4.y) != 0u) ? r7.x : r7.z), ((asuint(r4.y) != 0u) ? r7.z : r7.y));
    r7.y = r6.x;
    r7.w = 5.0;
    r5.xyzw = float4(((asuint(r4.x) != 0u) ? r7.x : r6.x), ((asuint(r4.x) != 0u) ? r7.w : r6.y), ((asuint(r4.x) != 0u) ? r7.y : r6.z), ((asuint(r4.x) != 0u) ? r7.z : r6.w));
    r6.xzw = float3(r2.x, r2.z, r2.w);
    r2.xyzw = float4(((asuint(r4.x) != 0u) ? r6.x : r8.x), ((asuint(r4.x) != 0u) ? r6.z : r8.z), ((asuint(r4.x) != 0u) ? r6.y : r8.y), ((asuint(r4.x) != 0u) ? r6.w : r8.w));
    r4.xyz = float3(asfloat((((r1.w) >= (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.w) >= (r5.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.w) >= (r5.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.w) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r6.x = r1.w;
    r6.z = 6.0;
    r7.yw = float2(((asuint(r0.w) != 0u) ? r6.x : r2.x), ((asuint(r0.w) != 0u) ? r6.z : r2.w));
    r6.y = r5.w;
    r6.w = r2.y;
    r7.xz = float2(r6.y, r6.w);
    r7.xyzw = float4(((asuint(r4.z) != 0u) ? r6.y : r7.y), ((asuint(r4.z) != 0u) ? r6.x : r7.x), ((asuint(r4.z) != 0u) ? r6.z : r7.z), ((asuint(r4.z) != 0u) ? r6.w : r7.w));
    r2.xyw = float3(r6.y, r6.z, r6.w);
    r8.xzw = float3(r7.x, r7.z, r7.w);
    r8.y = r2.z;
    r8.xyzw = float4(((asuint(r4.y) != 0u) ? r2.x : r8.x), ((asuint(r4.y) != 0u) ? r2.y : r8.y), ((asuint(r4.y) != 0u) ? r2.z : r8.z), ((asuint(r4.y) != 0u) ? r2.w : r8.w));
    r7.x = r6.x;
    r7.z = r5.z;
    r5.zw = float2(((asuint(r4.y) != 0u) ? r7.x : r7.z), ((asuint(r4.y) != 0u) ? r7.z : r7.y));
    r7.y = r5.x;
    r7.w = 6.0;
    r6.xyzw = float4(((asuint(r4.x) != 0u) ? r7.x : r5.x), ((asuint(r4.x) != 0u) ? r7.w : r5.y), ((asuint(r4.x) != 0u) ? r7.y : r5.z), ((asuint(r4.x) != 0u) ? r7.z : r5.w));
    r5.xzw = float3(r2.x, r2.z, r2.w);
    r2.xyzw = float4(((asuint(r4.x) != 0u) ? r5.x : r8.x), ((asuint(r4.x) != 0u) ? r5.y : r8.y), ((asuint(r4.x) != 0u) ? r5.z : r8.z), ((asuint(r4.x) != 0u) ? r5.w : r8.w));
    r4.xyz = float3(asfloat((((r1.x) >= (r6.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.x) >= (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.x) >= (r6.w)) ? 0xFFFFFFFFu : 0u)));
    r0.w = asfloat((((r1.x) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r1.z = 7.0;
    r5.yw = float2(((asuint(r0.w) != 0u) ? r1.x : r2.x), ((asuint(r0.w) != 0u) ? r1.z : r2.w));
    r1.y = r6.w;
    r1.w = r2.z;
    r5.xz = float2(r1.y, r1.w);
    r5.xyzw = float4(((asuint(r4.z) != 0u) ? r1.x : r5.x), ((asuint(r4.z) != 0u) ? r1.y : r5.y), ((asuint(r4.z) != 0u) ? r1.z : r5.z), ((asuint(r4.z) != 0u) ? r1.w : r5.w));
    r7.xw = float2(r1.x, r1.y);
    r7.yz = float2(r6.x, r6.z);
    r8.xy = float2(r7.y, r7.z);
    r8.zw = float2(r5.x, r5.y);
    r8.yzw = float3(((asuint(r4.y) != 0u) ? r7.x : r8.y), ((asuint(r4.y) != 0u) ? r7.z : r8.z), ((asuint(r4.y) != 0u) ? r7.w : r8.w));
    r6.xw = float2(r1.z, r1.w);
    r6.z = r2.y;
    r5.y = r6.z;
    r1.yzw = float3(((asuint(r4.y) != 0u) ? r6.x : r5.y), ((asuint(r4.y) != 0u) ? r6.z : r5.z), ((asuint(r4.y) != 0u) ? r6.w : r5.w));
    r1.x = r6.y;
    r1.xyzw = float4(((asuint(r4.x) != 0u) ? r6.x : r1.x), ((asuint(r4.x) != 0u) ? r6.y : r1.y), ((asuint(r4.x) != 0u) ? r6.z : r1.z), ((asuint(r4.x) != 0u) ? r6.w : r1.w));
    r2.xyzw = float4(((asuint(r4.x) != 0u) ? r7.x : r8.x), ((asuint(r4.x) != 0u) ? r7.y : r8.y), ((asuint(r4.x) != 0u) ? r7.z : r8.z), ((asuint(r4.x) != 0u) ? r7.w : r8.w));
    r0.w = asfloat((((0.0) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r2.xyzw = float4(((asuint(r0.w) != 0u) ? 1.0 : r2.x), ((asuint(r0.w) != 0u) ? 0.0 : r2.y), ((asuint(r0.w) != 0u) ? 0.0 : r2.z), ((asuint(r0.w) != 0u) ? 0.0 : r2.w));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z) + (r2.w * r2.w));
    r0.w = rsqrt(r0.w);
    r2.xyzw = float4((r0.w * r2.x), (r0.w * r2.y), (r0.w * r2.z), (r0.w * r2.w));
    r0.w = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r0.w = rsqrt(r0.w);
    r4.xyzw = float4((r0.w * i.f_TEXCOORD1.x), (r0.w * i.f_TEXCOORD1.y), (r0.w * i.f_TEXCOORD1.z), (r0.w * i.f_TEXCOORD1.z));
    r5.xyz = float3(log2(abs(r4.x)), log2(abs(r4.y)), log2(abs(r4.w)));
    r5.xyz = float3((r5.x * abs(cb0[11].x)), (r5.y * abs(cb0[11].x)), (r5.z * abs(cb0[11].x)));
    r5.xyz = float3(exp2(r5.x), exp2(r5.y), exp2(r5.z));
    r0.w = (r5.y + r5.x);
    r0.w = (r5.z + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r5.xyz = float3((r0.w * r5.x), (r0.w * r5.y), (r0.w * r5.z));
    r4.xyzw = float4(asfloat((((r4.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.z) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.w) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r4.xyzw = float4(((asuint(r4.x) != 0u) ? -1.0 : 1.0), ((asuint(r4.y) != 0u) ? -1.0 : 1.0), ((asuint(r4.z) != 0u) ? 1.0 : -1.0), ((asuint(r4.w) != 0u) ? -1.0 : 1.0));
    r6.xyzw = float4((cb0[12].x * 0.10000000149011612), (cb0[12].y * 0.10000000149011612), (cb0[12].x * 0.10000000149011612), (cb0[12].y * 0.10000000149011612));
    r0.w = (r6.z * i.f_TEXCOORD0.x);
    r3.w = i.f_TEXCOORD0.z;
    r7.y = (r0.w * -1.0);
    r7.z = (r6.w * r3.w);
    r7.yz = float2((r7.y + cb0[12].z), (r7.z + cb0[12].w));
    r6.xyzw = float4((i.f_TEXCOORD0.z * r6.x + cb0[12].z), (i.f_TEXCOORD0.x * r6.z + cb0[12].z), (i.f_TEXCOORD0.y * r6.y + cb0[12].w), (i.f_TEXCOORD0.y * r6.w + cb0[12].w));
    r7.x = (r4.y * r7.y);
    r6.xy = float2((r4.x * r6.x), (r4.z * r6.y));
    r8.xy = float2(ddx(r6.x), ddx(r6.z));
    r8.zw = float2(ddy(r6.x), ddy(r6.z));
    r9.xy = float2(ddx(r7.x), ddx(r7.z));
    r9.zw = float2(ddy(r7.x), ddy(r7.z));
    r10.xy = float2(ddx(r6.y), ddx(r6.w));
    r10.zw = float2(ddy(r6.y), ddy(r6.w));
    r11.xyzw = float4((r1.x * cb0[10].x), (r1.y * cb0[10].x), (r1.w * cb0[10].x), (r1.z * cb0[10].x));
    r12.x = r11.x;
    r12.yzw = float3((cb0[10].y * 0.5), (cb0[10].y * 9.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r12.x, r12.y), 0.0);
    r13.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r14.z = r11.y;
    r14.xw = float2((cb0[10].y * 0.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.x), 0.0);
    r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r16.x = r11.w;
    r16.yw = float2((cb0[10].y * 0.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.x, r16.y), 0.0);
    r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r11.xw = float2((cb0[10].y * 0.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.x), 0.0);
    r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r19.xy = float2((r6.x * r13.x + r13.z), (r6.z * r13.y + r13.w));
    r20.xy = float2((r7.x * r13.x + r13.z), (r7.z * r13.y + r13.w));
    r21.xy = float2((r6.y * r13.x + r13.z), (r6.w * r13.y + r13.w));
    r22.xy = float2((r6.x * r15.x + r15.z), (r6.z * r15.y + r15.w));
    r23.xy = float2((r7.x * r15.x + r15.z), (r7.z * r15.y + r15.w));
    r24.xy = float2((r6.y * r15.x + r15.z), (r6.w * r15.y + r15.w));
    r25.xy = float2((r6.x * r17.x + r17.z), (r6.z * r17.y + r17.w));
    r26.xy = float2((r7.x * r17.x + r17.z), (r7.z * r17.y + r17.w));
    r27.xy = float2((r6.y * r17.x + r17.z), (r6.w * r17.y + r17.w));
    r28.xy = float2((r6.x * r18.x + r18.z), (r6.z * r18.y + r18.w));
    r7.xy = float2((r7.x * r18.x + r18.z), (r7.z * r18.y + r18.w));
    r6.xy = float2((r6.y * r18.x + r18.z), (r6.w * r18.y + r18.w));
    r29.xyzw = float4((r8.x * r13.x), (r8.y * r13.y), (r8.z * r13.x), (r8.w * r13.y));
    r30.xyzw = float4((r8.x * r15.x), (r8.y * r15.y), (r8.z * r15.x), (r8.w * r15.y));
    r31.xyzw = float4((r2.y * r30.x), (r2.y * r30.y), (r2.y * r30.z), (r2.y * r30.w));
    r31.xyzw = float4((r29.x * r2.x + r31.x), (r29.y * r2.x + r31.y), (r29.z * r2.x + r31.z), (r29.w * r2.x + r31.w));
    r32.xyzw = float4((r8.x * r17.x), (r8.y * r17.y), (r8.z * r17.x), (r8.w * r17.y));
    r31.xyzw = float4((r32.x * r2.z + r31.x), (r32.y * r2.z + r31.y), (r32.z * r2.z + r31.z), (r32.w * r2.z + r31.w));
    r8.xyzw = float4((r8.x * r18.x), (r8.y * r18.y), (r8.z * r18.x), (r8.w * r18.y));
    r31.xyzw = float4((r8.x * r2.w + r31.x), (r8.y * r2.w + r31.y), (r8.z * r2.w + r31.z), (r8.w * r2.w + r31.w));
    r33.xyzw = float4((r9.x * r13.x), (r9.y * r13.y), (r9.z * r13.x), (r9.w * r13.y));
    r34.xyzw = float4((r9.x * r15.x), (r9.y * r15.y), (r9.z * r15.x), (r9.w * r15.y));
    r35.xyzw = float4((r2.y * r34.x), (r2.y * r34.y), (r2.y * r34.z), (r2.y * r34.w));
    r35.xyzw = float4((r33.x * r2.x + r35.x), (r33.y * r2.x + r35.y), (r33.z * r2.x + r35.z), (r33.w * r2.x + r35.w));
    r36.xyzw = float4((r9.x * r17.x), (r9.y * r17.y), (r9.z * r17.x), (r9.w * r17.y));
    r35.xyzw = float4((r36.x * r2.z + r35.x), (r36.y * r2.z + r35.y), (r36.z * r2.z + r35.z), (r36.w * r2.z + r35.w));
    r9.xyzw = float4((r9.x * r18.x), (r9.y * r18.y), (r9.z * r18.x), (r9.w * r18.y));
    r35.xyzw = float4((r9.x * r2.w + r35.x), (r9.y * r2.w + r35.y), (r9.z * r2.w + r35.z), (r9.w * r2.w + r35.w));
    r13.xyzw = float4((r10.x * r13.x), (r10.y * r13.y), (r10.z * r13.x), (r10.w * r13.y));
    r15.xyzw = float4((r10.x * r15.x), (r10.y * r15.y), (r10.z * r15.x), (r10.w * r15.y));
    r37.xyzw = float4((r2.y * r15.x), (r2.y * r15.y), (r2.y * r15.z), (r2.y * r15.w));
    r37.xyzw = float4((r13.x * r2.x + r37.x), (r13.y * r2.x + r37.y), (r13.z * r2.x + r37.z), (r13.w * r2.x + r37.w));
    r17.xyzw = float4((r10.x * r17.x), (r10.y * r17.y), (r10.z * r17.x), (r10.w * r17.y));
    r37.xyzw = float4((r17.x * r2.z + r37.x), (r17.y * r2.z + r37.y), (r17.z * r2.z + r37.z), (r17.w * r2.z + r37.w));
    r10.xyzw = float4((r10.x * r18.x), (r10.y * r18.y), (r10.z * r18.x), (r10.w * r18.y));
    r18.xyzw = float4((r10.x * r2.w + r37.x), (r10.y * r2.w + r37.y), (r10.z * r2.w + r37.z), (r10.w * r2.w + r37.w));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r12.x, r12.z), 0.0);
    r37.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r12.yz = float2(asfloat((((0.6600000262260437) < (r37.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r37.x)) ? 0xFFFFFFFFu : 0u)));
    r0.w = (r5.z + r5.x);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r37.xz = float2((r0.w * r5.x), (r0.w * r5.z));
    r37.y = 0.0;
    r38.xyz = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
    r38.xyz = float3(((asuint(r12.y) != 0u) ? 0.0 : r38.x), ((asuint(r12.y) != 0u) ? 1.0 : r38.y), ((asuint(r12.y) != 0u) ? 0.0 : r38.z));
    r39.xyz = float3(asfloat((((0.0010000000474974513) < (r38.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r39.x) != 0u) {
        r19.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r19.x, r19.y, r19.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
        r40.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r40.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r39.y) != 0u) {
        r20.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r20.x, r20.y, r20.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
        r41.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r41.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r39.z) != 0u) {
        r21.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r21.x, r21.y, r21.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
        r39.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r39.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r0.w = ((r38.x * 1.0) + (r38.y * 1.0) + (r38.z * 1.0));
    r38.xyz = float3((r38.x / r0.w), (r38.y / r0.w), (r38.z / r0.w));
    r42.x = r40.w;
    r42.y = r41.w;
    r42.z = r39.w;
    r38.xyz = float3((r38.x * 3.0 + r42.x), (r38.y * 3.0 + r42.y), (r38.z * 3.0 + r42.z));
    r0.w = max(r38.y, r38.x);
    r0.w = max(r38.z, r0.w);
    r0.w = (r0.w + -(cb0[7].x));
    r38.xyz = float3((-(r0.w) + r38.x), (-(r0.w) + r38.y), (-(r0.w) + r38.z));
    r38.xyz = float3(max(r38.x, 0.0), max(r38.y, 0.0), max(r38.z, 0.0));
    r0.w = ((r38.x * 1.0) + (r38.y * 1.0) + (r38.z * 1.0));
    r38.xyz = float3((r38.x / r0.w), (r38.y / r0.w), (r38.z / r0.w));
    r41.xyzw = float4((r38.y * r41.x), (r38.y * r41.y), (r38.y * r41.z), (r38.y * r41.w));
    r40.xyzw = float4((r40.x * r38.x + r41.x), (r40.y * r38.x + r41.y), (r40.z * r38.x + r41.z), (r40.w * r38.x + r41.w));
    r39.xyzw = float4((r39.x * r38.z + r40.x), (r39.y * r38.z + r40.y), (r39.z * r38.z + r40.z), (r39.w * r38.z + r40.w));
    r40.xyz = float3(asfloat((((0.0) < (r2.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r40.x) != 0u) {
        r14.y = (cb0[10].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.y), 0.0);
        r41.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r12.yz = float2(asfloat((((0.6600000262260437) < (r41.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r41.x)) ? 0xFFFFFFFFu : 0u)));
        r41.xyz = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
        r41.xyz = float3(((asuint(r12.y) != 0u) ? 0.0 : r41.x), ((asuint(r12.y) != 0u) ? 1.0 : r41.y), ((asuint(r12.y) != 0u) ? 0.0 : r41.z));
        r42.xyz = float3(asfloat((((0.0010000000474974513) < (r41.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r42.x) != 0u) {
            r22.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r22.x, r22.y, r22.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
            r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r43.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r42.y) != 0u) {
            r23.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r23.x, r23.y, r23.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
            r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r44.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r42.z) != 0u) {
            r24.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r24.x, r24.y, r24.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
            r42.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r42.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r0.w = ((r41.x * 1.0) + (r41.y * 1.0) + (r41.z * 1.0));
        r41.xyz = float3((r41.x / r0.w), (r41.y / r0.w), (r41.z / r0.w));
        r45.x = r43.w;
        r45.y = r44.w;
        r45.z = r42.w;
        r41.xyz = float3((r41.x * 3.0 + r45.x), (r41.y * 3.0 + r45.y), (r41.z * 3.0 + r45.z));
        r0.w = max(r41.y, r41.x);
        r0.w = max(r41.z, r0.w);
        r0.w = (r0.w + -(cb0[7].x));
        r41.xyz = float3((-(r0.w) + r41.x), (-(r0.w) + r41.y), (-(r0.w) + r41.z));
        r41.xyz = float3(max(r41.x, 0.0), max(r41.y, 0.0), max(r41.z, 0.0));
        r0.w = ((r41.x * 1.0) + (r41.y * 1.0) + (r41.z * 1.0));
        r41.xyz = float3((r41.x / r0.w), (r41.y / r0.w), (r41.z / r0.w));
        r44.xyzw = float4((r41.y * r44.x), (r41.y * r44.y), (r41.y * r44.z), (r41.y * r44.w));
        r43.xyzw = float4((r43.x * r41.x + r44.x), (r43.y * r41.x + r44.y), (r43.z * r41.x + r44.z), (r43.w * r41.x + r44.w));
        r42.xyzw = float4((r42.x * r41.z + r43.x), (r42.y * r41.z + r43.y), (r42.z * r41.z + r43.z), (r42.w * r41.z + r43.w));
    } else {
        r41.xyz = float3(r5.x, r5.y, r5.z);
        r42.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r40.y) != 0u) {
        r16.z = (cb0[10].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.x, r16.z), 0.0);
        r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r12.yz = float2(asfloat((((0.6600000262260437) < (r43.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r43.x)) ? 0xFFFFFFFFu : 0u)));
        r40.xyw = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
        r40.xyw = float3(((asuint(r12.y) != 0u) ? 0.0 : r40.x), ((asuint(r12.y) != 0u) ? 1.0 : r40.y), ((asuint(r12.y) != 0u) ? 0.0 : r40.w));
        r43.xyz = float3(asfloat((((0.0010000000474974513) < (r40.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.w)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r43.x) != 0u) {
            r25.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r25.x, r25.y, r25.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
            r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r44.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r43.y) != 0u) {
            r26.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r26.x, r26.y, r26.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
            r45.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r45.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r43.z) != 0u) {
            r27.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r27.x, r27.y, r27.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
            r43.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r43.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r0.w = ((r40.x * 1.0) + (r40.y * 1.0) + (r40.w * 1.0));
        r40.xyw = float3((r40.x / r0.w), (r40.y / r0.w), (r40.w / r0.w));
        r46.x = r44.w;
        r46.y = r45.w;
        r46.z = r43.w;
        r40.xyw = float3((r40.x * 3.0 + r46.x), (r40.y * 3.0 + r46.y), (r40.w * 3.0 + r46.z));
        r0.w = max(r40.y, r40.x);
        r0.w = max(r40.w, r0.w);
        r0.w = (r0.w + -(cb0[7].x));
        r40.xyw = float3((-(r0.w) + r40.x), (-(r0.w) + r40.y), (-(r0.w) + r40.w));
        r40.xyw = float3(max(r40.x, 0.0), max(r40.y, 0.0), max(r40.w, 0.0));
        r0.w = ((r40.x * 1.0) + (r40.y * 1.0) + (r40.w * 1.0));
        r40.xyw = float3((r40.x / r0.w), (r40.y / r0.w), (r40.w / r0.w));
        r45.xyzw = float4((r40.y * r45.x), (r40.y * r45.y), (r40.y * r45.z), (r40.y * r45.w));
        r44.xyzw = float4((r44.x * r40.x + r45.x), (r44.y * r40.x + r45.y), (r44.z * r40.x + r45.z), (r44.w * r40.x + r45.w));
        r43.xyzw = float4((r43.x * r40.w + r44.x), (r43.y * r40.w + r44.y), (r43.z * r40.w + r44.z), (r43.w * r40.w + r44.w));
    } else {
        r40.xyw = float3(r5.x, r5.y, r5.z);
        r43.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r40.z) != 0u) {
        r11.y = (cb0[10].y * 9.5);
        _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.y), 0.0);
        r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r12.yz = float2(asfloat((((0.6600000262260437) < (r44.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.33000001311302185) < (r44.x)) ? 0xFFFFFFFFu : 0u)));
        r37.xyz = float3(((asuint(r12.z) != 0u) ? r37.x : r5.x), ((asuint(r12.z) != 0u) ? r37.y : r5.y), ((asuint(r12.z) != 0u) ? r37.z : r5.z));
        r37.xyz = float3(((asuint(r12.y) != 0u) ? 0.0 : r37.x), ((asuint(r12.y) != 0u) ? 1.0 : r37.y), ((asuint(r12.y) != 0u) ? 0.0 : r37.z));
        r44.xyz = float3(asfloat((((0.0010000000474974513) < (r37.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r37.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r37.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r44.x) != 0u) {
            r28.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r28.x, r28.y, r28.z), float3(r31.x, r31.y, r31.x), float3(r31.z, r31.w, r31.z));
            r31.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r31.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r44.y) != 0u) {
            r7.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r35.x, r35.y, r35.x), float3(r35.z, r35.w, r35.z));
            r35.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r35.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r44.z) != 0u) {
            r6.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r18.x, r18.y, r18.x), float3(r18.z, r18.w, r18.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r0.w = ((r37.x * 1.0) + (r37.y * 1.0) + (r37.z * 1.0));
        r37.xyz = float3((r37.x / r0.w), (r37.y / r0.w), (r37.z / r0.w));
        r44.x = r31.w;
        r44.y = r35.w;
        r44.z = r18.w;
        r37.xyz = float3((r37.x * 3.0 + r44.x), (r37.y * 3.0 + r44.y), (r37.z * 3.0 + r44.z));
        r0.w = max(r37.y, r37.x);
        r0.w = max(r37.z, r0.w);
        r0.w = (r0.w + -(cb0[7].x));
        r37.xyz = float3((-(r0.w) + r37.x), (-(r0.w) + r37.y), (-(r0.w) + r37.z));
        r37.xyz = float3(max(r37.x, 0.0), max(r37.y, 0.0), max(r37.z, 0.0));
        r0.w = ((r37.x * 1.0) + (r37.y * 1.0) + (r37.z * 1.0));
        r5.xyz = float3((r37.x / r0.w), (r37.y / r0.w), (r37.z / r0.w));
        r35.xyzw = float4((r5.y * r35.x), (r5.y * r35.y), (r5.y * r35.z), (r5.y * r35.w));
        r31.xyzw = float4((r31.x * r5.x + r35.x), (r31.y * r5.x + r35.y), (r31.z * r5.x + r35.z), (r31.w * r5.x + r35.w));
        r18.xyzw = float4((r18.x * r5.z + r31.x), (r18.y * r5.z + r31.y), (r18.z * r5.z + r31.z), (r18.w * r5.z + r31.w));
    } else {
        r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r12.x, r12.w), 0.0);
    r31.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.w), 0.0);
    r35.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r16.x, r16.w), 0.0);
    r37.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.w), 0.0);
    r44.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r44.x = r31.w;
    r44.y = r35.w;
    r44.z = r37.w;
    r31.xyzw = float4((r44.x + cb0[7].x), (r44.y + cb0[7].x), (r44.z + cb0[7].x), (r44.w + cb0[7].x));
    r31.xyzw = float4(max(r31.x, 9.999999747378752e-05), max(r31.y, 9.999999747378752e-05), max(r31.z, 9.999999747378752e-05), max(r31.w, 9.999999747378752e-05));
    r31.xyzw = float4(min(r31.x, 1.0), min(r31.y, 1.0), min(r31.z, 1.0), min(r31.w, 1.0));
    r0.w = ((r31.x * r2.x) + (r31.y * r2.y) + (r31.z * r2.z) + (r31.w * r2.w));
    r3.w = max(r39.w, 0.0010000000474974513);
    r31.x = (r2.x * r3.w);
    r2.x = max(r42.w, 0.0010000000474974513);
    r31.y = (r2.x * r2.y);
    r2.x = max(r43.w, 0.0010000000474974513);
    r31.z = (r2.x * r2.z);
    r2.x = max(r18.w, 0.0010000000474974513);
    r31.w = (r2.x * r2.w);
    r2.x = max(r31.z, r31.y);
    r2.x = max(r2.x, r31.x);
    r2.x = max(r31.w, r2.x);
    r0.w = (r0.w * r2.x);
    r0.w = max(r0.w, 9.999999747378752e-05);
    r2.x = (-(r0.w) + r2.x);
    r0.w = (1.0 / r0.w);
    r2.xyzw = float4((-(r2.x) + r31.x), (-(r2.x) + r31.y), (-(r2.x) + r31.z), (-(r2.x) + r31.w));
    r2.xyzw = float4(saturate((r0.w * r2.x)), saturate((r0.w * r2.y)), saturate((r0.w * r2.z)), saturate((r0.w * r2.w)));
    r0.w = (r2.y + r2.x);
    r0.w = (r2.z + r0.w);
    r0.w = (r2.w + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r2.xyzw = float4((r0.w * r2.x), (r0.w * r2.y), (r0.w * r2.z), (r0.w * r2.w));
    r30.xyzw = float4((r2.y * r30.x), (r2.y * r30.y), (r2.y * r30.z), (r2.y * r30.w));
    r29.xyzw = float4((r29.x * r2.x + r30.x), (r29.y * r2.x + r30.y), (r29.z * r2.x + r30.z), (r29.w * r2.x + r30.w));
    r29.xyzw = float4((r32.x * r2.z + r29.x), (r32.y * r2.z + r29.y), (r32.z * r2.z + r29.z), (r32.w * r2.z + r29.w));
    r8.xyzw = float4((r8.x * r2.w + r29.x), (r8.y * r2.w + r29.y), (r8.z * r2.w + r29.z), (r8.w * r2.w + r29.w));
    r29.xyzw = float4((r2.y * r34.x), (r2.y * r34.y), (r2.y * r34.z), (r2.y * r34.w));
    r29.xyzw = float4((r33.x * r2.x + r29.x), (r33.y * r2.x + r29.y), (r33.z * r2.x + r29.z), (r33.w * r2.x + r29.w));
    r29.xyzw = float4((r36.x * r2.z + r29.x), (r36.y * r2.z + r29.y), (r36.z * r2.z + r29.z), (r36.w * r2.z + r29.w));
    r9.xyzw = float4((r9.x * r2.w + r29.x), (r9.y * r2.w + r29.y), (r9.z * r2.w + r29.z), (r9.w * r2.w + r29.w));
    r15.xyzw = float4((r2.y * r15.x), (r2.y * r15.y), (r2.y * r15.z), (r2.y * r15.w));
    r13.xyzw = float4((r13.x * r2.x + r15.x), (r13.y * r2.x + r15.y), (r13.z * r2.x + r15.z), (r13.w * r2.x + r15.w));
    r13.xyzw = float4((r17.x * r2.z + r13.x), (r17.y * r2.z + r13.y), (r17.z * r2.z + r13.z), (r17.w * r2.z + r13.w));
    r10.xyzw = float4((r10.x * r2.w + r13.x), (r10.y * r2.w + r13.y), (r10.z * r2.w + r13.z), (r10.w * r2.w + r13.w));
    r12.yzw = float3(asfloat((((0.0010000000474974513) < (r38.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r38.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r12.y) != 0u) {
        r19.w = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r19.x, r19.y, r19.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
        r13.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r13.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r12.z) != 0u) {
        r20.w = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r20.x, r20.y, r20.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
        r15.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r15.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r12.w) != 0u) {
        r21.w = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r21.x, r21.y, r21.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
        r17.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r17.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    r19.yz = float2((r13.x * 2.0 + -1.0), (r13.y * 2.0 + -1.0));
    r20.yz = float2((r15.x * 2.0 + -1.0), (r15.y * 2.0 + -1.0));
    r21.yz = float2((r17.x * 2.0 + -1.0), (r17.y * 2.0 + -1.0));
    r19.x = (r4.x * r19.y);
    r20.x = (r4.y * r20.y);
    r21.x = (r4.z * r21.y);
    r12.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.y);
    r12.w = abs(i.f_TEXCOORD1.x);
    r12.yzw = float3((r12.y + 0.0), (r12.z + 0.0), (r12.w + 1.0));
    r16.yz = float2(-(r19.x), -(r19.z));
    r16.w = 1.0;
    r0.w = ((r12.y * r16.y) + (r12.z * r16.z) + (r12.w * r16.w));
    r19.xyz = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
    r19.xyz = float3((r19.x / r12.w), (r19.y / r12.w), (r19.z / r12.w));
    r19.yzw = float3((-(r16.y) + r19.x), (-(r16.z) + r19.y), (-(r16.w) + r19.z));
    r29.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.z);
    r29.z = abs(i.f_TEXCOORD1.y);
    r16.yzw = float3((r29.x + 0.0), (r29.y + 0.0), (r29.z + 1.0));
    r20.xy = float2((r20.x * 1.0), (r20.z * -1.0));
    r20.z = 1.0;
    r0.w = ((r16.y * r20.x) + (r16.z * r20.y) + (r16.w * r20.z));
    r29.xyz = float3((r0.w * r16.y), (r0.w * r16.z), (r0.w * r16.w));
    r29.xyz = float3((r29.x / r16.w), (r29.y / r16.w), (r29.z / r16.w));
    r20.xyz = float3((-(r20.x) + r29.x), (-(r20.y) + r29.y), (-(r20.z) + r29.z));
    r29.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y);
    r29.z = abs(i.f_TEXCOORD1.z);
    r29.xyz = float3((r29.x + 0.0), (r29.y + 0.0), (r29.z + 1.0));
    r21.xy = float2(-(r21.x), -(r21.z));
    r21.z = 1.0;
    r0.w = ((r29.x * r21.x) + (r29.y * r21.y) + (r29.z * r21.z));
    r30.xyz = float3((r0.w * r29.x), (r0.w * r29.y), (r0.w * r29.z));
    r30.xyz = float3((r30.x / r29.z), (r30.y / r29.z), (r30.z / r29.z));
    r21.xyz = float3((-(r21.x) + r30.x), (-(r21.y) + r30.y), (-(r21.z) + r30.z));
    r19.x = (r4.x * r19.w);
    r20.w = (r4.y * r20.z);
    r21.w = (r4.w * r21.z);
    r20.xyz = float3((r38.y * r20.x), (r38.y * r20.w), (r38.y * r20.y));
    r19.xyz = float3((r19.x * r38.x + r20.x), (r19.z * r38.x + r20.y), (r19.y * r38.x + r20.z));
    r19.xyz = float3((r21.x * r38.z + r19.x), (r21.y * r38.z + r19.y), (r21.w * r38.z + r19.z));
    r13.x = ((i.f_TEXCOORD2.x * r19.x) + (i.f_TEXCOORD2.y * r19.y) + (i.f_TEXCOORD2.z * r19.z));
    r13.y = ((-(r0.x) * r19.x) + (-(r0.y) * r19.y) + (-(r0.z) * r19.z));
    r15.xy = float2((r38.y * r15.z), (r38.y * r15.w));
    r13.zw = float2((r13.z * r38.x + r15.x), (r13.w * r38.x + r15.y));
    r15.zw = float2((r17.z * r38.z + r13.z), (r17.w * r38.z + r13.w));
    r17.xyz = float3(asfloat((((0.0) < (r2.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r17.x) != 0u) {
        r19.xyz = float3(asfloat((((0.0010000000474974513) < (r41.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r41.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r19.x) != 0u) {
            r22.w = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r22.x, r22.y, r22.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
            r20.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r20.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r19.y) != 0u) {
            r23.w = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r23.x, r23.y, r23.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r21.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r21.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r19.z) != 0u) {
            r24.w = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r24.x, r24.y, r24.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r19.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r19.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r22.yz = float2((r20.x * 2.0 + -1.0), (r20.y * 2.0 + -1.0));
        r23.yz = float2((r21.x * 2.0 + -1.0), (r21.y * 2.0 + -1.0));
        r24.yz = float2((r19.x * 2.0 + -1.0), (r19.y * 2.0 + -1.0));
        r22.x = (r4.x * r22.y);
        r23.x = (r4.y * r23.y);
        r24.x = (r4.z * r24.y);
        r22.yz = float2(-(r22.x), -(r22.z));
        r22.w = 1.0;
        r0.w = ((r12.y * r22.y) + (r12.z * r22.z) + (r12.w * r22.w));
        r30.xyz = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
        r30.xyz = float3((r30.x / r12.w), (r30.y / r12.w), (r30.z / r12.w));
        r22.yzw = float3((-(r22.y) + r30.x), (-(r22.z) + r30.y), (-(r22.w) + r30.z));
        r23.xy = float2((r23.x * 1.0), (r23.z * -1.0));
        r23.z = 1.0;
        r0.w = ((r16.y * r23.x) + (r16.z * r23.y) + (r16.w * r23.z));
        r30.xyz = float3((r0.w * r16.y), (r0.w * r16.z), (r0.w * r16.w));
        r30.xyz = float3((r30.x / r16.w), (r30.y / r16.w), (r30.z / r16.w));
        r23.xyz = float3((-(r23.x) + r30.x), (-(r23.y) + r30.y), (-(r23.z) + r30.z));
        r24.xy = float2(-(r24.x), -(r24.z));
        r24.z = 1.0;
        r0.w = ((r29.x * r24.x) + (r29.y * r24.y) + (r29.z * r24.z));
        r30.xyz = float3((r0.w * r29.x), (r0.w * r29.y), (r0.w * r29.z));
        r30.xyz = float3((r30.x / r29.z), (r30.y / r29.z), (r30.z / r29.z));
        r24.xyz = float3((-(r24.x) + r30.x), (-(r24.y) + r30.y), (-(r24.z) + r30.z));
        r22.x = (r4.x * r22.w);
        r23.w = (r4.y * r23.z);
        r24.w = (r4.w * r24.z);
        r23.xyz = float3((r41.y * r23.x), (r41.y * r23.w), (r41.y * r23.y));
        r22.xyz = float3((r22.x * r41.x + r23.x), (r22.z * r41.x + r23.y), (r22.y * r41.x + r23.z));
        r22.xyz = float3((r24.x * r41.z + r22.x), (r24.y * r41.z + r22.y), (r24.w * r41.z + r22.z));
        r19.x = ((i.f_TEXCOORD2.x * r22.x) + (i.f_TEXCOORD2.y * r22.y) + (i.f_TEXCOORD2.z * r22.z));
        r19.y = ((-(r0.x) * r22.x) + (-(r0.y) * r22.y) + (-(r0.z) * r22.z));
        r13.zw = float2((r41.y * r21.z), (r41.y * r21.w));
        r13.zw = float2((r20.z * r41.x + r13.z), (r20.w * r41.x + r13.w));
        r20.zw = float2((r19.z * r41.z + r13.z), (r19.w * r41.z + r13.w));
    } else {
        r19.xy = float2(0.0, 0.0);
        r20.zw = float2(0.0, 1.0);
    }
    if (asuint(r17.y) != 0u) {
        r17.xyw = float3(asfloat((((0.0010000000474974513) < (r40.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r40.w)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r17.x) != 0u) {
            r25.w = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r25.x, r25.y, r25.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
            r21.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r21.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r17.y) != 0u) {
            r26.w = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r26.x, r26.y, r26.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r17.w) != 0u) {
            r27.w = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r27.x, r27.y, r27.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r23.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r23.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r24.yz = float2((r21.x * 2.0 + -1.0), (r21.y * 2.0 + -1.0));
        r25.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r26.yz = float2((r23.x * 2.0 + -1.0), (r23.y * 2.0 + -1.0));
        r24.x = (r4.x * r24.y);
        r25.x = (r4.y * r25.y);
        r26.x = (r4.z * r26.y);
        r24.yz = float2(-(r24.x), -(r24.z));
        r24.w = 1.0;
        r0.w = ((r12.y * r24.y) + (r12.z * r24.z) + (r12.w * r24.w));
        r17.xyw = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
        r17.xyw = float3((r17.x / r12.w), (r17.y / r12.w), (r17.w / r12.w));
        r24.yzw = float3((-(r24.y) + r17.x), (-(r24.z) + r17.y), (-(r24.w) + r17.w));
        r25.xy = float2((r25.x * 1.0), (r25.z * -1.0));
        r25.z = 1.0;
        r0.w = ((r16.y * r25.x) + (r16.z * r25.y) + (r16.w * r25.z));
        r17.xyw = float3((r0.w * r16.y), (r0.w * r16.z), (r0.w * r16.w));
        r17.xyw = float3((r17.x / r16.w), (r17.y / r16.w), (r17.w / r16.w));
        r25.xyz = float3((-(r25.x) + r17.x), (-(r25.y) + r17.y), (-(r25.z) + r17.w));
        r26.xy = float2(-(r26.x), -(r26.z));
        r26.z = 1.0;
        r0.w = ((r29.x * r26.x) + (r29.y * r26.y) + (r29.z * r26.z));
        r17.xyw = float3((r0.w * r29.x), (r0.w * r29.y), (r0.w * r29.z));
        r17.xyw = float3((r17.x / r29.z), (r17.y / r29.z), (r17.w / r29.z));
        r26.xyz = float3((-(r26.x) + r17.x), (-(r26.y) + r17.y), (-(r26.z) + r17.w));
        r24.x = (r4.x * r24.w);
        r25.w = (r4.y * r25.z);
        r26.w = (r4.w * r26.z);
        r17.xyw = float3((r40.y * r25.x), (r40.y * r25.w), (r40.y * r25.y));
        r17.xyw = float3((r24.x * r40.x + r17.x), (r24.z * r40.x + r17.y), (r24.y * r40.x + r17.w));
        r17.xyw = float3((r26.x * r40.w + r17.x), (r26.y * r40.w + r17.y), (r26.w * r40.w + r17.w));
        r21.x = ((i.f_TEXCOORD2.x * r17.x) + (i.f_TEXCOORD2.y * r17.y) + (i.f_TEXCOORD2.z * r17.w));
        r21.y = ((-(r0.x) * r17.x) + (-(r0.y) * r17.y) + (-(r0.z) * r17.w));
        r1.yz = float2((r40.y * r22.z), (r40.y * r22.w));
        r1.yz = float2((r21.z * r40.x + r1.y), (r21.w * r40.x + r1.z));
        r22.zw = float2((r23.z * r40.w + r1.y), (r23.w * r40.w + r1.z));
    } else {
        r21.xy = float2(0.0, 0.0);
        r22.zw = float2(0.0, 1.0);
    }
    if (asuint(r17.z) != 0u) {
        r17.xyz = float3(asfloat((((0.0010000000474974513) < (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.z)) ? 0xFFFFFFFFu : 0u)));
        if (asuint(r17.x) != 0u) {
            r28.w = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r28.x, r28.y, r28.w), float3(r8.x, r8.y, r8.x), float3(r8.z, r8.w, r8.z));
            r8.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r8.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r17.y) != 0u) {
            r7.w = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r7.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r7.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r17.z) != 0u) {
            r6.w = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r6.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r6.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r9.yz = float2((r8.x * 2.0 + -1.0), (r8.y * 2.0 + -1.0));
        r10.yz = float2((r7.x * 2.0 + -1.0), (r7.y * 2.0 + -1.0));
        r17.yz = float2((r6.x * 2.0 + -1.0), (r6.y * 2.0 + -1.0));
        r9.x = (r4.x * r9.y);
        r10.x = (r4.y * r10.y);
        r17.x = (r4.z * r17.y);
        r1.yz = float2(-(r9.x), -(r9.z));
        r1.w = 1.0;
        r0.w = ((r12.y * r1.y) + (r12.z * r1.z) + (r12.w * r1.w));
        r9.xyz = float3((r0.w * r12.y), (r0.w * r12.z), (r0.w * r12.w));
        r9.xyz = float3((r9.x / r12.w), (r9.y / r12.w), (r9.z / r12.w));
        r9.yzw = float3((-(r1.y) + r9.x), (-(r1.z) + r9.y), (-(r1.w) + r9.z));
        r10.xy = float2((r10.x * 1.0), (r10.z * -1.0));
        r10.z = 1.0;
        r0.w = ((r16.y * r10.x) + (r16.z * r10.y) + (r16.w * r10.z));
        r1.yzw = float3((r0.w * r16.y), (r0.w * r16.z), (r0.w * r16.w));
        r1.yzw = float3((r1.y / r16.w), (r1.z / r16.w), (r1.w / r16.w));
        r10.xyz = float3((-(r10.x) + r1.y), (-(r10.y) + r1.z), (-(r10.z) + r1.w));
        r17.xy = float2(-(r17.x), -(r17.z));
        r17.z = 1.0;
        r0.w = ((r29.x * r17.x) + (r29.y * r17.y) + (r29.z * r17.z));
        r1.yzw = float3((r0.w * r29.x), (r0.w * r29.y), (r0.w * r29.z));
        r1.yzw = float3((r1.y / r29.z), (r1.z / r29.z), (r1.w / r29.z));
        r17.xyz = float3((-(r17.x) + r1.y), (-(r17.y) + r1.z), (-(r17.z) + r1.w));
        r9.x = (r4.x * r9.w);
        r10.w = (r4.y * r10.z);
        r17.w = (r4.w * r17.z);
        r1.yzw = float3((r5.y * r10.x), (r5.y * r10.w), (r5.y * r10.y));
        r1.yzw = float3((r9.x * r5.x + r1.y), (r9.z * r5.x + r1.z), (r9.y * r5.x + r1.w));
        r1.yzw = float3((r17.x * r5.z + r1.y), (r17.y * r5.z + r1.z), (r17.w * r5.z + r1.w));
        r4.x = ((i.f_TEXCOORD2.x * r1.y) + (i.f_TEXCOORD2.y * r1.z) + (i.f_TEXCOORD2.z * r1.w));
        r4.y = ((-(r0.x) * r1.y) + (-(r0.y) * r1.z) + (-(r0.z) * r1.w));
        r1.yz = float2((r5.y * r7.z), (r5.y * r7.w));
        r1.yz = float2((r8.z * r5.x + r1.y), (r8.w * r5.x + r1.z));
        r5.zw = float2((r6.z * r5.z + r1.y), (r6.w * r5.z + r1.z));
    } else {
        r4.xy = float2(0.0, 0.0);
        r5.zw = float2(0.0, 1.0);
    }
    r14.x = r12.x;
    r14.yw = float2((cb0[10].y * 2.5), (cb0[10].y * 2.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.x, r14.y), 0.0);
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r14.z, r14.w), 0.0);
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r11.x = r16.x;
    r11.yw = float2((cb0[10].y * 2.5), (cb0[10].y * 2.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.x, r11.y), 0.0);
    r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r11.z, r11.w), 0.0);
    r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r15.xy = float2((r6.x * r13.x), (r6.x * r13.y));
    r20.xy = float2((r7.x * r19.x), (r7.x * r19.y));
    r22.xy = float2((r8.x * r21.x), (r8.x * r21.y));
    r5.xy = float2((r4.x * r9.x), (r4.y * r9.x));
    r1.yzw = float3((r2.y * r42.x), (r2.y * r42.y), (r2.y * r42.z));
    r1.yzw = float3((r39.x * r2.x + r1.y), (r39.y * r2.x + r1.z), (r39.z * r2.x + r1.w));
    r1.yzw = float3((r43.x * r2.z + r1.y), (r43.y * r2.z + r1.z), (r43.z * r2.z + r1.w));
    r1.yzw = float3((r18.x * r2.w + r1.y), (r18.y * r2.w + r1.z), (r18.z * r2.w + r1.w));
    r4.xyzw = float4((r2.y * r20.x), (r2.y * r20.y), (r2.y * r20.z), (r2.y * r20.w));
    r4.xyzw = float4((r15.x * r2.x + r4.x), (r15.y * r2.x + r4.y), (r15.z * r2.x + r4.z), (r15.w * r2.x + r4.w));
    r4.xyzw = float4((r22.x * r2.z + r4.x), (r22.y * r2.z + r4.y), (r22.z * r2.z + r4.z), (r22.w * r2.z + r4.w));
    r2.xyzw = float4((r5.x * r2.w + r4.x), (r5.y * r2.w + r4.y), (r5.z * r2.w + r4.z), (r5.w * r2.w + r4.w));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r0.w = min(r0.w, 1.0);
    r0.w = (-(r0.w) + 1.0);
    r4.z = sqrt(r0.w);
    r3.z = r1.x;
    _smp = _Diffuse.SampleLevel(sampler__Diffuse, float3(r3.x, r3.y, r3.z), 11.0);
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = saturate((r5.x + 2.0));
    _smp = _NormalSAO.SampleLevel(sampler__NormalSAO, float3(r3.x, r3.y, r3.z), 11.0);
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = saturate((r3.x + 2.0));
    r0.w = (r0.w * r1.x);
    r1.xyz = float3((r0.w * r1.y), (r0.w * r1.z), (r0.w * r1.w));
    r4.xy = float2(r2.x, r2.y);
    r3.xyz = float3((r0.w * r4.x), (r0.w * r4.y), (r0.w * r4.z));
    r0.xyz = float3((-(r0.x) * r3.y), (-(r0.y) * r3.y), (-(r0.z) * r3.y));
    r0.xyz = float3((r3.x * i.f_TEXCOORD2.x + r0.x), (r3.x * i.f_TEXCOORD2.y + r0.y), (r3.x * i.f_TEXCOORD2.z + r0.z));
    r0.xyz = float3((r3.z * i.f_TEXCOORD1.x + r0.x), (r3.z * i.f_TEXCOORD1.y + r0.y), (r3.z * i.f_TEXCOORD1.z + r0.z));
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.w = rsqrt(r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    o.s0.xyz = float3((r1.x * 0.9599999785423279), (r1.y * 0.9599999785423279), (r1.z * 0.9599999785423279));
    o.s2.xyz = float3((r0.x * 0.5 + 0.5), (r0.y * 0.5 + 0.5), (r0.z * 0.5 + 0.5));
    o.s0.w = r2.w;
    o.s1.xyz = float3(0.03999999910593033, 0.03999999910593033, 0.03999999910593033);
    o.s1.w = r2.z;
    o.s2.w = 1.0;
    o.s3.xyzw = float4(1.0, 1.0, 1.0, 1.0);
    return o;
}

            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ShadowCaster" }
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
    uint a3 : SV_InstanceID;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCCOORD3 : TEXCOORD3;
    float4 f_SV_InstanceID0 : VSOUT0;
};
float4 _TerrainHeightmapRecipSize;
float4 _TerrainHeightmapScale;
int unity_BaseInstanceID;
Texture2D _TerrainHeightmapTexture;
SamplerState sampler__TerrainHeightmapTexture;
Texture2D _TerrainHolesTexture;
SamplerState sampler__TerrainHolesTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 v3 = float4(asfloat(v.a3), 0.0, 0.0, 0.0);
    v2f o = (v2f)0;
    float4 cb0[18];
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
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(_TerrainHeightmapRecipSize.x, _TerrainHeightmapRecipSize.y, _TerrainHeightmapRecipSize.z, _TerrainHeightmapRecipSize.w);
    cb0[17] = float4(_TerrainHeightmapScale.x, _TerrainHeightmapScale.y, _TerrainHeightmapScale.z, _TerrainHeightmapScale.w);
    float4 cb1[1];
    cb1[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
    float4 cb2[6];
    cb2[0] = float4(unity_ShadowSplitSpheres[0].x, unity_ShadowSplitSpheres[0].y, unity_ShadowSplitSpheres[0].z, unity_ShadowSplitSpheres[0].w);
    cb2[1] = float4(unity_ShadowSplitSpheres[1].x, unity_ShadowSplitSpheres[1].y, unity_ShadowSplitSpheres[1].z, unity_ShadowSplitSpheres[1].w);
    cb2[2] = float4(unity_ShadowSplitSpheres[2].x, unity_ShadowSplitSpheres[2].y, unity_ShadowSplitSpheres[2].z, unity_ShadowSplitSpheres[2].w);
    cb2[3] = float4(unity_ShadowSplitSpheres[3].x, unity_ShadowSplitSpheres[3].y, unity_ShadowSplitSpheres[3].z, unity_ShadowSplitSpheres[3].w);
    cb2[4] = float4(unity_ShadowSplitSqRadii.x, unity_ShadowSplitSqRadii.y, unity_ShadowSplitSqRadii.z, unity_ShadowSplitSqRadii.w);
    cb2[5] = float4(unity_LightShadowBias.x, unity_LightShadowBias.y, unity_LightShadowBias.z, unity_LightShadowBias.w);
    float4 cb3[4];
    cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb4[21];
    cb4[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb4[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb4[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb4[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb4[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb4[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb4[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb4[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb4[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb4[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb4[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb4[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb4[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb4[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb4[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb4[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb4[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb4[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb4[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb4[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb4[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    float4 cb5[1];
    cb5[0] = float4((float)(unity_BaseInstanceID), 0.0, 0.0, 0.0);
    float4 cb6[2];
    cb6[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb6[1] = float4(0.0, 0.0, 0.0, 0.0);
    r0.x = asfloat((asuint(v3.x) + asuint(cb5[0].x)));
    r0.yz = float2((v.a0.x + cb6[(int)(r0.x)].x), (v.a0.y + cb6[(int)(r0.x)].y));
    r0.xy = float2((r0.y * cb6[(int)(r0.x)].z), (r0.z * cb6[(int)(r0.x)].z));
    r0.zw = float2((r0.x * cb0[16].z), (r0.y * cb0[16].w));
    r0.xy = float2((r0.x * cb0[17].x), (r0.y * cb0[17].z));
    r1.xy = float2((r0.z / cb0[16].z), (r0.w / cb0[16].w));
    o.f_TEXCCOORD3.xy = float2(r0.z, r0.w);
    r0.zw = float2((r1.x + 0.5), (r1.y + 0.5));
    r0.zw = float2((r0.z * cb0[16].x), (r0.w * cb0[16].y));
    _smp = _TerrainHeightmapTexture.SampleLevel(sampler__TerrainHeightmapTexture, float2(r0.z, r0.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (r1.x * cb0[17].y);
    r1.xyzw = float4((r0.z * cb3[1].x), (r0.z * cb3[1].y), (r0.z * cb3[1].z), (r0.z * cb3[1].w));
    r2.xyz = float3((r0.z * cb3[1].x), (r0.z * cb3[1].y), (r0.z * cb3[1].z));
    r2.xyz = float3((cb3[0].x * r0.x + r2.x), (cb3[0].y * r0.x + r2.y), (cb3[0].z * r0.x + r2.z));
    r2.xyz = float3((cb3[2].x * r0.y + r2.x), (cb3[2].y * r0.y + r2.y), (cb3[2].z * r0.y + r2.z));
    o.f_TEXCOORD0.xyz = float3((cb3[3].x * v.a0.w + r2.x), (cb3[3].y * v.a0.w + r2.y), (cb3[3].z * v.a0.w + r2.z));
    r1.xyzw = float4((cb3[0].x * r0.x + r1.x), (cb3[0].y * r0.x + r1.y), (cb3[0].z * r0.x + r1.z), (cb3[0].w * r0.x + r1.w));
    r0.xyzw = float4((cb3[2].x * r0.y + r1.x), (cb3[2].y * r0.y + r1.y), (cb3[2].z * r0.y + r1.z), (cb3[2].w * r0.y + r1.w));
    r0.xyzw = float4((cb3[3].x * v.a0.w + r0.x), (cb3[3].y * v.a0.w + r0.y), (cb3[3].z * v.a0.w + r0.z), (cb3[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) * cb1[0].w + cb1[0].x), (-(r0.y) * cb1[0].w + cb1[0].y), (-(r0.z) * cb1[0].w + cb1[0].z));
    r1.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.w = rsqrt(r1.w);
    r1.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r1.w = ((cb3[1].x * cb3[1].x) + (cb3[1].y * cb3[1].y) + (cb3[1].z * cb3[1].z));
    r1.w = rsqrt(r1.w);
    r2.xyz = float3((r1.w * cb3[1].x), (r1.w * cb3[1].y), (r1.w * cb3[1].z));
    r1.x = ((r2.x * r1.x) + (r2.y * r1.y) + (r2.z * r1.z));
    r1.x = (-(r1.x) * r1.x + 1.0);
    r1.x = sqrt(r1.x);
    r1.x = (r1.x * cb2[5].z);
    r1.xyz = float3((-(r2.x) * r1.x + r0.x), (-(r2.y) * r1.x + r0.y), (-(r2.z) * r1.x + r0.z));
    r1.w = asfloat((((cb2[5].z) != (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.xyz = float3(((asuint(r1.w) != 0u) ? r1.x : r0.x), ((asuint(r1.w) != 0u) ? r1.y : r0.y), ((asuint(r1.w) != 0u) ? r1.z : r0.z));
    r1.xyzw = float4((r0.y * cb4[18].x), (r0.y * cb4[18].y), (r0.y * cb4[18].z), (r0.y * cb4[18].w));
    r1.xyzw = float4((cb4[17].x * r0.x + r1.x), (cb4[17].y * r0.x + r1.y), (cb4[17].z * r0.x + r1.z), (cb4[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb4[19].x * r0.z + r1.x), (cb4[19].y * r0.z + r1.y), (cb4[19].z * r0.z + r1.z), (cb4[19].w * r0.z + r1.w));
    r0.xyzw = float4((cb4[20].x * r0.w + r1.x), (cb4[20].y * r0.w + r1.y), (cb4[20].z * r0.w + r1.z), (cb4[20].w * r0.w + r1.w));
    r1.x = (cb2[5].x / r0.w);
    r1.x = min(r1.x, 0.0);
    r1.x = max(r1.x, -1.0);
    r0.z = (r0.z + r1.x);
    r1.x = min(r0.w, r0.z);
    o.f_SV_Position.xyw = float3(r0.x, r0.y, r0.w);
    r0.x = (-(r0.z) + r1.x);
    o.f_SV_Position.z = (cb2[5].y * r0.x + r0.z);
    o.f_TEXCOORD1.xyz = float3(r2.x, r2.y, r2.z);
    r0.xyz = float3((r2.z * 0.0), (r2.x * 1.0), (r2.y * 0.0));
    o.f_TEXCOORD2.xyz = float3((r2.y * 1.0 + -(r0.x)), (r2.z * 0.0 + -(r0.y)), (r2.x * 0.0 + -(r0.z)));
    o.f_TEXCOORD2.w = -1.0;
    o.f_TEXCCOORD3.zw = float2(v.a2.z, v.a2.w);
    o.f_SV_InstanceID0.x = v3.x;
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    _smp = _TerrainHolesTexture.Sample(sampler__TerrainHolesTexture, float2(i.f_TEXCCOORD3.x, i.f_TEXCCOORD3.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = asfloat((((r0.x) < (0.5)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.x) != 0u) discard;
    o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
