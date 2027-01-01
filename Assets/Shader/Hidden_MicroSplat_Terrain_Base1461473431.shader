Shader "Hidden/MicroSplat/Terrain_Base1461473431"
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
float2 _AlphaData;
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
Texture2DArray _Diffuse;
SamplerState sampler__Diffuse;
Texture2DArray _NormalSAO;
SamplerState sampler__NormalSAO;
Texture2D _PerTexProps;
SamplerState sampler__PerTexProps;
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
    cb0[11] = float4(_AlphaData.x, _AlphaData.y, _TriplanarContrast, 0.0);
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
    r6.xyzw = float4((r1.w * r4.x), (r1.w * r4.y), (r1.w * r4.z), (r1.w * r4.w));
    r2.w = asfloat((int)(r3.x));
    r4.x = round(cb0[11].x);
    r4.x = asfloat((int)(r4.x));
    r2.w = asfloat((((asint(r2.w)) == (asint(r4.x))) ? 0xFFFFFFFFu : 0u));
    if (asuint(r2.w) != 0u) {
        if (asuint(asfloat(0xFFFFFFFFu)) != 0u) discard;
    } else {
        r7.xyz = float3(asfloat((int)(r3.y)), asfloat((int)(r3.z)), asfloat((int)(r3.w)));
        r7.xyz = float3(asfloat((((asint(r4.x)) == (asint(r7.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((asint(r4.x)) == (asint(r7.y))) ? 0xFFFFFFFFu : 0u)), asfloat((((asint(r4.x)) == (asint(r7.z))) ? 0xFFFFFFFFu : 0u)));
        r8.xyz = float3(asfloat((((0.0) < (r6.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r6.w)) ? 0xFFFFFFFFu : 0u)));
        r9.xyz = float3((r6.z + r6.x), (r6.y + r6.x), (r6.y + r6.x));
        r4.xyz = float3((r4.w * r1.w + r9.x), (r4.w * r1.w + r9.y), (r4.z * r1.w + r9.z));
        r4.xyz = float3(max(r4.x, 0.0010000000474974513), max(r4.y, 0.0010000000474974513), max(r4.z, 0.0010000000474974513));
        r4.xyz = float3((1.0 / r4.x), (1.0 / r4.y), (1.0 / r4.z));
        r9.xzw = float3((r4.x * r6.x), (r4.x * r6.z), (r4.x * r6.w));
        r9.y = 0.0;
        r10.xyw = float3((r4.y * r6.x), (r4.y * r6.y), (r4.y * r6.w));
        r10.z = 0.0;
        r4.xyw = float3(asfloat((asuint(r7.x) & asuint(r8.x))), asfloat((asuint(r7.y) & asuint(r8.y))), asfloat((asuint(r7.z) & asuint(r8.z))));
        r7.xyz = float3((r4.z * r6.x), (r4.z * r6.y), (r4.z * r6.z));
        r7.w = 0.0;
        r7.xyzw = float4(((asuint(r4.w) != 0u) ? r7.x : r6.x), ((asuint(r4.w) != 0u) ? r7.y : r6.y), ((asuint(r4.w) != 0u) ? r7.z : r6.z), ((asuint(r4.w) != 0u) ? r7.w : r6.w));
        r7.xyzw = float4(((asuint(r4.y) != 0u) ? r10.x : r7.x), ((asuint(r4.y) != 0u) ? r10.y : r7.y), ((asuint(r4.y) != 0u) ? r10.z : r7.z), ((asuint(r4.y) != 0u) ? r10.w : r7.w));
        r6.xyzw = float4(((asuint(r4.x) != 0u) ? r9.x : r7.x), ((asuint(r4.x) != 0u) ? r9.y : r7.y), ((asuint(r4.x) != 0u) ? r9.z : r7.z), ((asuint(r4.x) != 0u) ? r9.w : r7.w));
    }
    r1.w = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r1.w = rsqrt(r1.w);
    r4.xyzw = float4((r1.w * i.f_TEXCOORD1.x), (r1.w * i.f_TEXCOORD1.y), (r1.w * i.f_TEXCOORD1.z), (r1.w * i.f_TEXCOORD1.z));
    r7.xyz = float3(log2(abs(r4.x)), log2(abs(r4.y)), log2(abs(r4.w)));
    r7.xyz = float3((r7.x * abs(cb0[11].z)), (r7.y * abs(cb0[11].z)), (r7.z * abs(cb0[11].z)));
    r7.xyz = float3(exp2(r7.x), exp2(r7.y), exp2(r7.z));
    r1.w = (r7.y + r7.x);
    r1.w = (r7.z + r1.w);
    r1.w = max(r1.w, 0.0010000000474974513);
    r1.w = (1.0 / r1.w);
    r7.xyz = float3((r1.w * r7.x), (r1.w * r7.y), (r1.w * r7.z));
    r4.xyzw = float4(asfloat((((r4.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.z) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r4.w) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r4.xyzw = float4(((asuint(r4.x) != 0u) ? -1.0 : 1.0), ((asuint(r4.y) != 0u) ? -1.0 : 1.0), ((asuint(r4.z) != 0u) ? 1.0 : -1.0), ((asuint(r4.w) != 0u) ? -1.0 : 1.0));
    r8.xyzw = float4((cb0[12].x * 0.10000000149011612), (cb0[12].y * 0.10000000149011612), (cb0[12].x * 0.10000000149011612), (cb0[12].y * 0.10000000149011612));
    r1.w = (r8.z * i.f_TEXCOORD0.x);
    r2.w = i.f_TEXCOORD0.z;
    r9.y = (r1.w * -1.0);
    r9.z = (r8.w * r2.w);
    r9.yz = float2((r9.z + cb0[12].w), (r9.y + cb0[12].z));
    r8.xyzw = float4((i.f_TEXCOORD0.z * r8.x + cb0[12].z), (i.f_TEXCOORD0.y * r8.y + cb0[12].w), (i.f_TEXCOORD0.x * r8.z + cb0[12].z), (i.f_TEXCOORD0.y * r8.w + cb0[12].w));
    r9.x = (r4.y * r9.z);
    r10.xy = float2((r4.x * r8.x), (r4.z * r8.z));
    r11.x = ddx(r10.x);
    r11.y = ddx(r8.y);
    r11.z = ddy(r10.x);
    r11.w = ddy(r8.y);
    r12.xy = float2(ddx(r9.x), ddx(r9.y));
    r12.zw = float2(ddy(r9.x), ddy(r9.y));
    r13.x = ddx(r10.y);
    r13.y = ddx(r8.w);
    r13.z = ddy(r10.y);
    r13.w = ddy(r8.w);
    r14.xyzw = float4((r6.y * r11.x), (r6.y * r11.y), (r6.y * r11.z), (r6.y * r11.w));
    r14.xyzw = float4((r11.x * r6.x + r14.x), (r11.y * r6.x + r14.y), (r11.z * r6.x + r14.z), (r11.w * r6.x + r14.w));
    r14.xyzw = float4((r11.x * r6.z + r14.x), (r11.y * r6.z + r14.y), (r11.z * r6.z + r14.z), (r11.w * r6.z + r14.w));
    r11.xyzw = float4((r11.x * r6.w + r14.x), (r11.y * r6.w + r14.y), (r11.z * r6.w + r14.z), (r11.w * r6.w + r14.w));
    r14.xyzw = float4((r6.y * r12.x), (r6.y * r12.y), (r6.y * r12.z), (r6.y * r12.w));
    r14.xyzw = float4((r12.x * r6.x + r14.x), (r12.y * r6.x + r14.y), (r12.z * r6.x + r14.z), (r12.w * r6.x + r14.w));
    r14.xyzw = float4((r12.x * r6.z + r14.x), (r12.y * r6.z + r14.y), (r12.z * r6.z + r14.z), (r12.w * r6.z + r14.w));
    r12.xyzw = float4((r12.x * r6.w + r14.x), (r12.y * r6.w + r14.y), (r12.z * r6.w + r14.z), (r12.w * r6.w + r14.w));
    r14.xyzw = float4((r6.y * r13.x), (r6.y * r13.y), (r6.y * r13.z), (r6.y * r13.w));
    r14.xyzw = float4((r13.x * r6.x + r14.x), (r13.y * r6.x + r14.y), (r13.z * r6.x + r14.z), (r13.w * r6.x + r14.w));
    r14.xyzw = float4((r13.x * r6.z + r14.x), (r13.y * r6.z + r14.y), (r13.z * r6.z + r14.z), (r13.w * r6.z + r14.w));
    r13.xyzw = float4((r13.x * r6.w + r14.x), (r13.y * r6.w + r14.y), (r13.z * r6.w + r14.z), (r13.w * r6.w + r14.w));
    r14.xyz = float3(asfloat((((0.0010000000474974513) < (r7.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r7.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r7.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r14.x) != 0u) {
        r10.z = r8.y;
        r10.w = r3.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r10.x, r10.z, r10.w), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
        r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r15.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r14.y) != 0u) {
        r9.w = r3.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r9.x, r9.y, r9.w), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
        r16.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r14.z) != 0u) {
        r17.x = r10.y;
        r17.y = r8.w;
        r17.z = r3.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r17.x, r17.y, r17.z), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
        r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r16.xyzw = float4((r7.y * r16.x), (r7.y * r16.y), (r7.y * r16.z), (r7.y * r16.w));
    r15.xyzw = float4((r15.x * r7.x + r16.x), (r15.y * r7.x + r16.y), (r15.z * r7.x + r16.z), (r15.w * r7.x + r16.w));
    r15.xyzw = float4((r17.x * r7.z + r15.x), (r17.y * r7.z + r15.y), (r17.z * r7.z + r15.z), (r17.w * r7.z + r15.w));
    r16.xyz = float3(asfloat((((0.0) < (r6.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r6.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r16.x) != 0u) {
        if (asuint(r14.x) != 0u) {
            r8.x = r10.x;
            r8.z = r3.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r8.x, r8.y, r8.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r14.y) != 0u) {
            r9.z = r3.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r9.x, r9.y, r9.z), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r14.z) != 0u) {
            r19.x = r10.y;
            r19.y = r8.w;
            r19.z = r3.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r19.x, r19.y, r19.z), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
            r19.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r19.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r18.xyzw = float4((r7.y * r18.x), (r7.y * r18.y), (r7.y * r18.z), (r7.y * r18.w));
        r17.xyzw = float4((r17.x * r7.x + r18.x), (r17.y * r7.x + r18.y), (r17.z * r7.x + r18.z), (r17.w * r7.x + r18.w));
        r17.xyzw = float4((r19.x * r7.z + r17.x), (r19.y * r7.z + r17.y), (r19.z * r7.z + r17.z), (r19.w * r7.z + r17.w));
    } else {
        r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r16.y) != 0u) {
        if (asuint(r14.x) != 0u) {
            r8.x = r10.x;
            r8.z = r3.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r8.x, r8.y, r8.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r14.y) != 0u) {
            r9.z = r3.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r9.x, r9.y, r9.z), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r19.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r19.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r14.z) != 0u) {
            r20.x = r10.y;
            r20.y = r8.w;
            r20.z = r3.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r20.x, r20.y, r20.z), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
            r20.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r20.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r19.xyzw = float4((r7.y * r19.x), (r7.y * r19.y), (r7.y * r19.z), (r7.y * r19.w));
        r18.xyzw = float4((r18.x * r7.x + r19.x), (r18.y * r7.x + r19.y), (r18.z * r7.x + r19.z), (r18.w * r7.x + r19.w));
        r18.xyzw = float4((r20.x * r7.z + r18.x), (r20.y * r7.z + r18.y), (r20.z * r7.z + r18.z), (r20.w * r7.z + r18.w));
    } else {
        r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r16.z) != 0u) {
        if (asuint(r14.x) != 0u) {
            r8.x = r10.x;
            r8.z = r3.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r8.x, r8.y, r8.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r16.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r14.y) != 0u) {
            r9.z = r3.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r9.x, r9.y, r9.z), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r19.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r19.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r14.z) != 0u) {
            r20.x = r10.y;
            r20.y = r8.w;
            r20.z = r3.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r20.x, r20.y, r20.z), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
            r20.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r20.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r19.xyzw = float4((r7.y * r19.x), (r7.y * r19.y), (r7.y * r19.z), (r7.y * r19.w));
        r16.xyzw = float4((r16.x * r7.x + r19.x), (r16.y * r7.x + r19.y), (r16.z * r7.x + r19.z), (r16.w * r7.x + r19.w));
        r16.xyzw = float4((r20.x * r7.z + r16.x), (r20.y * r7.z + r16.y), (r20.z * r7.z + r16.z), (r20.w * r7.z + r16.w));
    } else {
        r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r1.w = max(r15.w, 0.0010000000474974513);
    r19.x = (r1.w * r6.x);
    r1.w = max(r17.w, 0.0010000000474974513);
    r19.y = (r1.w * r6.y);
    r1.w = max(r18.w, 0.0010000000474974513);
    r19.z = (r1.w * r6.z);
    r1.w = max(r16.w, 0.0010000000474974513);
    r19.w = (r1.w * r6.w);
    r1.w = max(r19.z, r19.y);
    r1.w = max(r1.w, r19.x);
    r1.w = max(r19.w, r1.w);
    r2.w = (r1.w * cb0[7].x);
    r2.w = max(r2.w, 9.999999747378752e-05);
    r1.w = (r1.w + -(r2.w));
    r2.w = (1.0 / r2.w);
    r6.xyzw = float4((-(r1.w) + r19.x), (-(r1.w) + r19.y), (-(r1.w) + r19.z), (-(r1.w) + r19.w));
    r6.xyzw = float4(saturate((r2.w * r6.x)), saturate((r2.w * r6.y)), saturate((r2.w * r6.z)), saturate((r2.w * r6.w)));
    r1.w = (r6.y + r6.x);
    r1.w = (r6.z + r1.w);
    r1.w = (r6.w + r1.w);
    r1.w = max(r1.w, 0.0010000000474974513);
    r1.w = (1.0 / r1.w);
    r6.xyzw = float4((r1.w * r6.x), (r1.w * r6.y), (r1.w * r6.z), (r1.w * r6.w));
    if (asuint(r14.x) != 0u) {
        r8.x = r10.x;
        r8.z = r3.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r8.x, r8.y, r8.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
        r19.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r19.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r14.y) != 0u) {
        r9.z = r3.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r9.x, r9.y, r9.z), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
        r20.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r20.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r14.z) != 0u) {
        r21.x = r10.y;
        r21.y = r8.w;
        r21.z = r3.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r21.x, r21.y, r21.z), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
        r21.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r21.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    r22.yz = float2((r19.x * 2.0 + -1.0), (r19.y * 2.0 + -1.0));
    r23.yz = float2((r20.x * 2.0 + -1.0), (r20.y * 2.0 + -1.0));
    r24.yz = float2((r21.x * 2.0 + -1.0), (r21.y * 2.0 + -1.0));
    r22.x = (r4.x * r22.y);
    r23.x = (r4.y * r23.y);
    r24.x = (r4.z * r24.y);
    r25.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.y);
    r25.w = abs(i.f_TEXCOORD1.x);
    r25.xyz = float3((r25.y + 0.0), (r25.z + 0.0), (r25.w + 1.0));
    r22.yz = float2(-(r22.x), -(r22.z));
    r22.w = 1.0;
    r1.w = ((r25.x * r22.y) + (r25.y * r22.z) + (r25.z * r22.w));
    r26.xyz = float3((r1.w * r25.x), (r1.w * r25.y), (r1.w * r25.z));
    r26.xyz = float3((r26.x / r25.z), (r26.y / r25.z), (r26.z / r25.z));
    r22.yzw = float3((-(r22.y) + r26.x), (-(r22.z) + r26.y), (-(r22.w) + r26.z));
    r26.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.z);
    r26.z = abs(i.f_TEXCOORD1.y);
    r26.xyz = float3((r26.x + 0.0), (r26.y + 0.0), (r26.z + 1.0));
    r23.xy = float2((r23.x * 1.0), (r23.z * -1.0));
    r23.z = 1.0;
    r1.w = ((r26.x * r23.x) + (r26.y * r23.y) + (r26.z * r23.z));
    r27.xyz = float3((r1.w * r26.x), (r1.w * r26.y), (r1.w * r26.z));
    r27.xyz = float3((r27.x / r26.z), (r27.y / r26.z), (r27.z / r26.z));
    r23.xyz = float3((-(r23.x) + r27.x), (-(r23.y) + r27.y), (-(r23.z) + r27.z));
    r27.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y);
    r27.z = abs(i.f_TEXCOORD1.z);
    r27.xyz = float3((r27.x + 0.0), (r27.y + 0.0), (r27.z + 1.0));
    r24.xy = float2(-(r24.x), -(r24.z));
    r24.z = 1.0;
    r1.w = ((r27.x * r24.x) + (r27.y * r24.y) + (r27.z * r24.z));
    r28.xyz = float3((r1.w * r27.x), (r1.w * r27.y), (r1.w * r27.z));
    r28.xyz = float3((r28.x / r27.z), (r28.y / r27.z), (r28.z / r27.z));
    r24.xyz = float3((-(r24.x) + r28.x), (-(r24.y) + r28.y), (-(r24.z) + r28.z));
    r22.x = (r4.x * r22.w);
    r23.w = (r4.y * r23.z);
    r24.w = (r4.w * r24.z);
    r23.xyz = float3((r7.y * r23.x), (r7.y * r23.w), (r7.y * r23.y));
    r22.xyz = float3((r22.x * r7.x + r23.x), (r22.z * r7.x + r23.y), (r22.y * r7.x + r23.z));
    r22.xyz = float3((r24.x * r7.z + r22.x), (r24.y * r7.z + r22.y), (r24.w * r7.z + r22.z));
    r23.x = ((i.f_TEXCOORD2.x * r22.x) + (i.f_TEXCOORD2.y * r22.y) + (i.f_TEXCOORD2.z * r22.z));
    r23.y = ((-(r0.x) * r22.x) + (-(r0.y) * r22.y) + (-(r0.z) * r22.z));
    r10.zw = float2((r7.y * r20.z), (r7.y * r20.w));
    r10.zw = float2((r19.z * r7.x + r10.z), (r19.w * r7.x + r10.w));
    r23.zw = float2((r21.z * r7.z + r10.z), (r21.w * r7.z + r10.w));
    r19.xyz = float3(asfloat((((0.0) < (r6.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r6.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r6.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r19.x) != 0u) {
        if (asuint(r14.x) != 0u) {
            r8.x = r10.x;
            r8.z = r3.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r8.x, r8.y, r8.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r20.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r20.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r14.y) != 0u) {
            r9.z = r3.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r9.x, r9.y, r9.z), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r21.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r21.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r14.z) != 0u) {
            r22.x = r10.y;
            r22.y = r8.w;
            r22.z = r3.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r22.x, r22.y, r22.z), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r24.yz = float2((r20.x * 2.0 + -1.0), (r20.y * 2.0 + -1.0));
        r28.yz = float2((r21.x * 2.0 + -1.0), (r21.y * 2.0 + -1.0));
        r29.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r24.x = (r4.x * r24.y);
        r28.x = (r4.y * r28.y);
        r29.x = (r4.z * r29.y);
        r24.yz = float2(-(r24.x), -(r24.z));
        r24.w = 1.0;
        r1.w = ((r25.x * r24.y) + (r25.y * r24.z) + (r25.z * r24.w));
        r30.xyz = float3((r1.w * r25.x), (r1.w * r25.y), (r1.w * r25.z));
        r30.xyz = float3((r30.x / r25.z), (r30.y / r25.z), (r30.z / r25.z));
        r24.yzw = float3((-(r24.y) + r30.x), (-(r24.z) + r30.y), (-(r24.w) + r30.z));
        r28.xy = float2((r28.x * 1.0), (r28.z * -1.0));
        r28.z = 1.0;
        r1.w = ((r26.x * r28.x) + (r26.y * r28.y) + (r26.z * r28.z));
        r30.xyz = float3((r1.w * r26.x), (r1.w * r26.y), (r1.w * r26.z));
        r30.xyz = float3((r30.x / r26.z), (r30.y / r26.z), (r30.z / r26.z));
        r28.xyz = float3((-(r28.x) + r30.x), (-(r28.y) + r30.y), (-(r28.z) + r30.z));
        r29.xy = float2(-(r29.x), -(r29.z));
        r29.z = 1.0;
        r1.w = ((r27.x * r29.x) + (r27.y * r29.y) + (r27.z * r29.z));
        r30.xyz = float3((r1.w * r27.x), (r1.w * r27.y), (r1.w * r27.z));
        r30.xyz = float3((r30.x / r27.z), (r30.y / r27.z), (r30.z / r27.z));
        r29.xyz = float3((-(r29.x) + r30.x), (-(r29.y) + r30.y), (-(r29.z) + r30.z));
        r24.x = (r4.x * r24.w);
        r28.w = (r4.y * r28.z);
        r29.w = (r4.w * r29.z);
        r28.xyz = float3((r7.y * r28.x), (r7.y * r28.w), (r7.y * r28.y));
        r24.xyz = float3((r24.x * r7.x + r28.x), (r24.z * r7.x + r28.y), (r24.y * r7.x + r28.z));
        r24.xyz = float3((r29.x * r7.z + r24.x), (r29.y * r7.z + r24.y), (r29.w * r7.z + r24.z));
        r28.x = ((i.f_TEXCOORD2.x * r24.x) + (i.f_TEXCOORD2.y * r24.y) + (i.f_TEXCOORD2.z * r24.z));
        r28.y = ((-(r0.x) * r24.x) + (-(r0.y) * r24.y) + (-(r0.z) * r24.z));
        r10.zw = float2((r7.y * r21.z), (r7.y * r21.w));
        r10.zw = float2((r20.z * r7.x + r10.z), (r20.w * r7.x + r10.w));
        r28.zw = float2((r22.z * r7.z + r10.z), (r22.w * r7.z + r10.w));
    } else {
        r28.xyzw = float4(0.0, 0.0, 0.0, 1.0);
    }
    if (asuint(r19.y) != 0u) {
        if (asuint(r14.x) != 0u) {
            r8.x = r10.x;
            r8.z = r3.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r8.x, r8.y, r8.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r20.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r20.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r14.y) != 0u) {
            r9.z = r3.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r9.x, r9.y, r9.z), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r21.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r21.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r14.z) != 0u) {
            r22.x = r10.y;
            r22.y = r8.w;
            r22.z = r3.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r22.x, r22.y, r22.z), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r24.yz = float2((r20.x * 2.0 + -1.0), (r20.y * 2.0 + -1.0));
        r29.yz = float2((r21.x * 2.0 + -1.0), (r21.y * 2.0 + -1.0));
        r30.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r24.x = (r4.x * r24.y);
        r29.x = (r4.y * r29.y);
        r30.x = (r4.z * r30.y);
        r24.yz = float2(-(r24.x), -(r24.z));
        r24.w = 1.0;
        r1.w = ((r25.x * r24.y) + (r25.y * r24.z) + (r25.z * r24.w));
        r19.xyw = float3((r1.w * r25.x), (r1.w * r25.y), (r1.w * r25.z));
        r19.xyw = float3((r19.x / r25.z), (r19.y / r25.z), (r19.w / r25.z));
        r24.yzw = float3((-(r24.y) + r19.x), (-(r24.z) + r19.y), (-(r24.w) + r19.w));
        r29.xy = float2((r29.x * 1.0), (r29.z * -1.0));
        r29.z = 1.0;
        r1.w = ((r26.x * r29.x) + (r26.y * r29.y) + (r26.z * r29.z));
        r19.xyw = float3((r1.w * r26.x), (r1.w * r26.y), (r1.w * r26.z));
        r19.xyw = float3((r19.x / r26.z), (r19.y / r26.z), (r19.w / r26.z));
        r29.xyz = float3((-(r29.x) + r19.x), (-(r29.y) + r19.y), (-(r29.z) + r19.w));
        r30.xy = float2(-(r30.x), -(r30.z));
        r30.z = 1.0;
        r1.w = ((r27.x * r30.x) + (r27.y * r30.y) + (r27.z * r30.z));
        r19.xyw = float3((r1.w * r27.x), (r1.w * r27.y), (r1.w * r27.z));
        r19.xyw = float3((r19.x / r27.z), (r19.y / r27.z), (r19.w / r27.z));
        r30.xyz = float3((-(r30.x) + r19.x), (-(r30.y) + r19.y), (-(r30.z) + r19.w));
        r24.x = (r4.x * r24.w);
        r29.w = (r4.y * r29.z);
        r30.w = (r4.w * r30.z);
        r19.xyw = float3((r7.y * r29.x), (r7.y * r29.w), (r7.y * r29.y));
        r19.xyw = float3((r24.x * r7.x + r19.x), (r24.z * r7.x + r19.y), (r24.y * r7.x + r19.w));
        r19.xyw = float3((r30.x * r7.z + r19.x), (r30.y * r7.z + r19.y), (r30.w * r7.z + r19.w));
        r24.x = ((i.f_TEXCOORD2.x * r19.x) + (i.f_TEXCOORD2.y * r19.y) + (i.f_TEXCOORD2.z * r19.w));
        r24.y = ((-(r0.x) * r19.x) + (-(r0.y) * r19.y) + (-(r0.z) * r19.w));
        r10.zw = float2((r7.y * r21.z), (r7.y * r21.w));
        r10.zw = float2((r20.z * r7.x + r10.z), (r20.w * r7.x + r10.w));
        r24.zw = float2((r22.z * r7.z + r10.z), (r22.w * r7.z + r10.w));
    } else {
        r24.xyzw = float4(0.0, 0.0, 0.0, 1.0);
    }
    if (asuint(r19.z) != 0u) {
        if (asuint(r14.x) != 0u) {
            r8.x = r10.x;
            r8.z = r3.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r8.x, r8.y, r8.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r11.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r11.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r14.y) != 0u) {
            r9.z = r3.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r9.x, r9.y, r9.z), float3(r12.x, r12.y, r12.x), float3(r12.z, r12.w, r12.z));
            r9.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r9.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r14.z) != 0u) {
            r8.x = r10.y;
            r8.y = r3.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r8.x, r8.w, r8.y), float3(r13.x, r13.y, r13.x), float3(r13.z, r13.w, r13.z));
            r8.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r8.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r10.yz = float2((r11.x * 2.0 + -1.0), (r11.y * 2.0 + -1.0));
        r12.yz = float2((r9.x * 2.0 + -1.0), (r9.y * 2.0 + -1.0));
        r13.yz = float2((r8.x * 2.0 + -1.0), (r8.y * 2.0 + -1.0));
        r10.x = (r4.x * r10.y);
        r12.x = (r4.y * r12.y);
        r13.x = (r4.z * r13.y);
        r10.yz = float2(-(r10.x), -(r10.z));
        r10.w = 1.0;
        r1.w = ((r25.x * r10.y) + (r25.y * r10.z) + (r25.z * r10.w));
        r14.xyz = float3((r1.w * r25.x), (r1.w * r25.y), (r1.w * r25.z));
        r14.xyz = float3((r14.x / r25.z), (r14.y / r25.z), (r14.z / r25.z));
        r10.yzw = float3((-(r10.y) + r14.x), (-(r10.z) + r14.y), (-(r10.w) + r14.z));
        r12.xy = float2((r12.x * 1.0), (r12.z * -1.0));
        r12.z = 1.0;
        r1.w = ((r26.x * r12.x) + (r26.y * r12.y) + (r26.z * r12.z));
        r14.xyz = float3((r1.w * r26.x), (r1.w * r26.y), (r1.w * r26.z));
        r14.xyz = float3((r14.x / r26.z), (r14.y / r26.z), (r14.z / r26.z));
        r12.xyz = float3((-(r12.x) + r14.x), (-(r12.y) + r14.y), (-(r12.z) + r14.z));
        r13.xy = float2(-(r13.x), -(r13.z));
        r13.z = 1.0;
        r1.w = ((r27.x * r13.x) + (r27.y * r13.y) + (r27.z * r13.z));
        r14.xyz = float3((r1.w * r27.x), (r1.w * r27.y), (r1.w * r27.z));
        r14.xyz = float3((r14.x / r27.z), (r14.y / r27.z), (r14.z / r27.z));
        r13.xyz = float3((-(r13.x) + r14.x), (-(r13.y) + r14.y), (-(r13.z) + r14.z));
        r10.x = (r4.x * r10.w);
        r12.w = (r4.y * r12.z);
        r13.w = (r4.w * r13.z);
        r4.xyz = float3((r7.y * r12.x), (r7.y * r12.w), (r7.y * r12.y));
        r4.xyz = float3((r10.x * r7.x + r4.x), (r10.z * r7.x + r4.y), (r10.y * r7.x + r4.z));
        r4.xyz = float3((r13.x * r7.z + r4.x), (r13.y * r7.z + r4.y), (r13.w * r7.z + r4.z));
        r10.x = ((i.f_TEXCOORD2.x * r4.x) + (i.f_TEXCOORD2.y * r4.y) + (i.f_TEXCOORD2.z * r4.z));
        r10.y = ((-(r0.x) * r4.x) + (-(r0.y) * r4.y) + (-(r0.z) * r4.z));
        r4.xy = float2((r7.y * r9.z), (r7.y * r9.w));
        r4.xy = float2((r11.z * r7.x + r4.x), (r11.w * r7.x + r4.y));
        r10.zw = float2((r8.z * r7.z + r4.x), (r8.w * r7.z + r4.y));
    } else {
        r10.xyzw = float4(0.0, 0.0, 0.0, 1.0);
    }
    r4.xyzw = float4((r3.z * cb0[10].x), (r3.x * cb0[10].x), (r3.w * cb0[10].x), (r3.y * cb0[10].x));
    r7.xz = float2(r4.y, r4.w);
    r7.yw = float2((cb0[10].y * 1.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r7.x, r7.y), 0.0);
    r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r7.z, r7.w), 0.0);
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.yw = float2((cb0[10].y * 1.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r4.x, r4.y), 0.0);
    r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r4.z, r4.w), 0.0);
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.yzw = float3((r8.x * r15.x), (r8.y * r15.y), (r8.z * r15.z));
    r7.xyz = float3((r7.x * r17.x), (r7.y * r17.y), (r7.z * r17.z));
    r8.xyz = float3((r9.x * r18.x), (r9.y * r18.y), (r9.z * r18.z));
    r4.xyz = float3((r4.x * r16.x), (r4.y * r16.y), (r4.z * r16.z));
    r7.xyz = float3((r6.y * r7.x), (r6.y * r7.y), (r6.y * r7.z));
    r3.yzw = float3((r3.y * r6.x + r7.x), (r3.z * r6.x + r7.y), (r3.w * r6.x + r7.z));
    r3.yzw = float3((r8.x * r6.z + r3.y), (r8.y * r6.z + r3.z), (r8.z * r6.z + r3.w));
    r3.yzw = float3((r4.x * r6.w + r3.y), (r4.y * r6.w + r3.z), (r4.z * r6.w + r3.w));
    r4.xyzw = float4((r6.y * r28.x), (r6.y * r28.y), (r6.y * r28.z), (r6.y * r28.w));
    r4.xyzw = float4((r23.x * r6.x + r4.x), (r23.y * r6.x + r4.y), (r23.z * r6.x + r4.z), (r23.w * r6.x + r4.w));
    r4.xyzw = float4((r24.x * r6.z + r4.x), (r24.y * r6.z + r4.y), (r24.z * r6.z + r4.z), (r24.w * r6.z + r4.w));
    r4.xyzw = float4((r10.x * r6.w + r4.x), (r10.y * r6.w + r4.y), (r10.z * r6.w + r4.z), (r10.w * r6.w + r4.w));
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
    r0.z = (r0.y + r0.y);
    r0.z = (r0.y * r0.z);
    r0.z = (r0.z * r2.w + -0.5);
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
float2 _AlphaData;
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
Texture2DArray _Diffuse;
SamplerState sampler__Diffuse;
Texture2DArray _NormalSAO;
SamplerState sampler__NormalSAO;
Texture2D _PerTexProps;
SamplerState sampler__PerTexProps;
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
    cb0[15] = float4(_AlphaData.x, _AlphaData.y, _TriplanarContrast, 0.0);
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
    r4.xyzw = float4((r0.w * r2.x), (r0.w * r2.y), (r0.w * r2.z), (r0.w * r2.w));
    r2.x = asfloat((int)(r1.x));
    r2.y = round(cb0[15].x);
    r2.y = asfloat((int)(r2.y));
    r2.x = asfloat((((asint(r2.y)) == (asint(r2.x))) ? 0xFFFFFFFFu : 0u));
    if (asuint(r2.x) != 0u) {
        if (asuint(asfloat(0xFFFFFFFFu)) != 0u) discard;
    } else {
        r5.xyz = float3(asfloat((int)(r1.y)), asfloat((int)(r1.z)), asfloat((int)(r1.w)));
        r5.xyz = float3(asfloat((((asint(r2.y)) == (asint(r5.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((asint(r2.y)) == (asint(r5.y))) ? 0xFFFFFFFFu : 0u)), asfloat((((asint(r2.y)) == (asint(r5.z))) ? 0xFFFFFFFFu : 0u)));
        r6.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
        r7.xyz = float3((r4.z + r4.x), (r4.y + r4.x), (r4.y + r4.x));
        r2.xyz = float3((r2.w * r0.w + r7.x), (r2.w * r0.w + r7.y), (r2.z * r0.w + r7.z));
        r2.xyz = float3(max(r2.x, 0.0010000000474974513), max(r2.y, 0.0010000000474974513), max(r2.z, 0.0010000000474974513));
        r2.xyz = float3((1.0 / r2.x), (1.0 / r2.y), (1.0 / r2.z));
        r7.xzw = float3((r2.x * r4.x), (r2.x * r4.z), (r2.x * r4.w));
        r7.y = 0.0;
        r8.xyw = float3((r2.y * r4.x), (r2.y * r4.y), (r2.y * r4.w));
        r8.z = 0.0;
        r2.xyw = float3(asfloat((asuint(r5.x) & asuint(r6.x))), asfloat((asuint(r5.y) & asuint(r6.y))), asfloat((asuint(r5.z) & asuint(r6.z))));
        r5.xyz = float3((r2.z * r4.x), (r2.z * r4.y), (r2.z * r4.z));
        r5.w = 0.0;
        r5.xyzw = float4(((asuint(r2.w) != 0u) ? r5.x : r4.x), ((asuint(r2.w) != 0u) ? r5.y : r4.y), ((asuint(r2.w) != 0u) ? r5.z : r4.z), ((asuint(r2.w) != 0u) ? r5.w : r4.w));
        r5.xyzw = float4(((asuint(r2.y) != 0u) ? r8.x : r5.x), ((asuint(r2.y) != 0u) ? r8.y : r5.y), ((asuint(r2.y) != 0u) ? r8.z : r5.z), ((asuint(r2.y) != 0u) ? r8.w : r5.w));
        r4.xyzw = float4(((asuint(r2.x) != 0u) ? r7.x : r5.x), ((asuint(r2.x) != 0u) ? r7.y : r5.y), ((asuint(r2.x) != 0u) ? r7.z : r5.z), ((asuint(r2.x) != 0u) ? r7.w : r5.w));
    }
    r0.w = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r0.w = rsqrt(r0.w);
    r2.xyzw = float4((r0.w * i.f_TEXCOORD1.x), (r0.w * i.f_TEXCOORD1.y), (r0.w * i.f_TEXCOORD1.z), (r0.w * i.f_TEXCOORD1.z));
    r5.xyz = float3(log2(abs(r2.x)), log2(abs(r2.y)), log2(abs(r2.w)));
    r5.xyz = float3((r5.x * abs(cb0[15].z)), (r5.y * abs(cb0[15].z)), (r5.z * abs(cb0[15].z)));
    r5.xyz = float3(exp2(r5.x), exp2(r5.y), exp2(r5.z));
    r0.w = (r5.y + r5.x);
    r0.w = (r5.z + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r5.xyz = float3((r0.w * r5.x), (r0.w * r5.y), (r0.w * r5.z));
    r2.xyzw = float4(asfloat((((r2.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.z) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.w) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r2.xyzw = float4(((asuint(r2.x) != 0u) ? -1.0 : 1.0), ((asuint(r2.y) != 0u) ? -1.0 : 1.0), ((asuint(r2.z) != 0u) ? 1.0 : -1.0), ((asuint(r2.w) != 0u) ? -1.0 : 1.0));
    r6.xyzw = float4((cb0[16].x * 0.10000000149011612), (cb0[16].y * 0.10000000149011612), (cb0[16].x * 0.10000000149011612), (cb0[16].y * 0.10000000149011612));
    r0.w = (r6.z * i.f_TEXCOORD0.x);
    r3.w = i.f_TEXCOORD0.z;
    r7.y = (r0.w * -1.0);
    r7.z = (r6.w * r3.w);
    r7.yz = float2((r7.z + cb0[16].w), (r7.y + cb0[16].z));
    r6.xyzw = float4((i.f_TEXCOORD0.z * r6.x + cb0[16].z), (i.f_TEXCOORD0.y * r6.y + cb0[16].w), (i.f_TEXCOORD0.x * r6.z + cb0[16].z), (i.f_TEXCOORD0.y * r6.w + cb0[16].w));
    r7.x = (r2.y * r7.z);
    r8.xy = float2((r2.x * r6.x), (r2.z * r6.z));
    r9.x = ddx(r8.x);
    r9.y = ddx(r6.y);
    r9.z = ddy(r8.x);
    r9.w = ddy(r6.y);
    r10.xy = float2(ddx(r7.x), ddx(r7.y));
    r10.zw = float2(ddy(r7.x), ddy(r7.y));
    r11.x = ddx(r8.y);
    r11.y = ddx(r6.w);
    r11.z = ddy(r8.y);
    r11.w = ddy(r6.w);
    r12.xyzw = float4((r4.y * r9.x), (r4.y * r9.y), (r4.y * r9.z), (r4.y * r9.w));
    r12.xyzw = float4((r9.x * r4.x + r12.x), (r9.y * r4.x + r12.y), (r9.z * r4.x + r12.z), (r9.w * r4.x + r12.w));
    r12.xyzw = float4((r9.x * r4.z + r12.x), (r9.y * r4.z + r12.y), (r9.z * r4.z + r12.z), (r9.w * r4.z + r12.w));
    r9.xyzw = float4((r9.x * r4.w + r12.x), (r9.y * r4.w + r12.y), (r9.z * r4.w + r12.z), (r9.w * r4.w + r12.w));
    r12.xyzw = float4((r4.y * r10.x), (r4.y * r10.y), (r4.y * r10.z), (r4.y * r10.w));
    r12.xyzw = float4((r10.x * r4.x + r12.x), (r10.y * r4.x + r12.y), (r10.z * r4.x + r12.z), (r10.w * r4.x + r12.w));
    r12.xyzw = float4((r10.x * r4.z + r12.x), (r10.y * r4.z + r12.y), (r10.z * r4.z + r12.z), (r10.w * r4.z + r12.w));
    r10.xyzw = float4((r10.x * r4.w + r12.x), (r10.y * r4.w + r12.y), (r10.z * r4.w + r12.z), (r10.w * r4.w + r12.w));
    r12.xyzw = float4((r4.y * r11.x), (r4.y * r11.y), (r4.y * r11.z), (r4.y * r11.w));
    r12.xyzw = float4((r11.x * r4.x + r12.x), (r11.y * r4.x + r12.y), (r11.z * r4.x + r12.z), (r11.w * r4.x + r12.w));
    r12.xyzw = float4((r11.x * r4.z + r12.x), (r11.y * r4.z + r12.y), (r11.z * r4.z + r12.z), (r11.w * r4.z + r12.w));
    r11.xyzw = float4((r11.x * r4.w + r12.x), (r11.y * r4.w + r12.y), (r11.z * r4.w + r12.z), (r11.w * r4.w + r12.w));
    r12.xyz = float3(asfloat((((0.0010000000474974513) < (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r12.x) != 0u) {
        r8.z = r6.y;
        r8.w = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r8.x, r8.z, r8.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
        r13.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r13.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r12.y) != 0u) {
        r7.w = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
        r14.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r14.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r12.z) != 0u) {
        r15.x = r8.y;
        r15.y = r6.w;
        r15.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r15.x, r15.y, r15.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
        r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r15.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r14.xyzw = float4((r5.y * r14.x), (r5.y * r14.y), (r5.y * r14.z), (r5.y * r14.w));
    r13.xyzw = float4((r13.x * r5.x + r14.x), (r13.y * r5.x + r14.y), (r13.z * r5.x + r14.z), (r13.w * r5.x + r14.w));
    r13.xyzw = float4((r15.x * r5.z + r13.x), (r15.y * r5.z + r13.y), (r15.z * r5.z + r13.z), (r15.w * r5.z + r13.w));
    r14.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r14.x) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r15.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r16.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r17.x = r8.y;
            r17.y = r6.w;
            r17.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r17.x, r17.y, r17.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r16.xyzw = float4((r5.y * r16.x), (r5.y * r16.y), (r5.y * r16.z), (r5.y * r16.w));
        r15.xyzw = float4((r15.x * r5.x + r16.x), (r15.y * r5.x + r16.y), (r15.z * r5.x + r16.z), (r15.w * r5.x + r16.w));
        r15.xyzw = float4((r17.x * r5.z + r15.x), (r17.y * r5.z + r15.y), (r17.z * r5.z + r15.z), (r17.w * r5.z + r15.w));
    } else {
        r15.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r14.y) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r16.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r18.x = r8.y;
            r18.y = r6.w;
            r18.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r18.x, r18.y, r18.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r17.xyzw = float4((r5.y * r17.x), (r5.y * r17.y), (r5.y * r17.z), (r5.y * r17.w));
        r16.xyzw = float4((r16.x * r5.x + r17.x), (r16.y * r5.x + r17.y), (r16.z * r5.x + r17.z), (r16.w * r5.x + r17.w));
        r16.xyzw = float4((r18.x * r5.z + r16.x), (r18.y * r5.z + r16.y), (r18.z * r5.z + r16.z), (r18.w * r5.z + r16.w));
    } else {
        r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r14.z) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r14.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r14.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r18.x = r8.y;
            r18.y = r6.w;
            r18.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r18.x, r18.y, r18.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r17.xyzw = float4((r5.y * r17.x), (r5.y * r17.y), (r5.y * r17.z), (r5.y * r17.w));
        r14.xyzw = float4((r14.x * r5.x + r17.x), (r14.y * r5.x + r17.y), (r14.z * r5.x + r17.z), (r14.w * r5.x + r17.w));
        r14.xyzw = float4((r18.x * r5.z + r14.x), (r18.y * r5.z + r14.y), (r18.z * r5.z + r14.z), (r18.w * r5.z + r14.w));
    } else {
        r14.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r0.w = max(r13.w, 0.0010000000474974513);
    r17.x = (r0.w * r4.x);
    r0.w = max(r15.w, 0.0010000000474974513);
    r17.y = (r0.w * r4.y);
    r0.w = max(r16.w, 0.0010000000474974513);
    r17.z = (r0.w * r4.z);
    r0.w = max(r14.w, 0.0010000000474974513);
    r17.w = (r0.w * r4.w);
    r0.w = max(r17.z, r17.y);
    r0.w = max(r0.w, r17.x);
    r0.w = max(r17.w, r0.w);
    r3.w = (r0.w * cb0[11].x);
    r3.w = max(r3.w, 9.999999747378752e-05);
    r0.w = (r0.w + -(r3.w));
    r3.w = (1.0 / r3.w);
    r4.xyzw = float4((-(r0.w) + r17.x), (-(r0.w) + r17.y), (-(r0.w) + r17.z), (-(r0.w) + r17.w));
    r4.xyzw = float4(saturate((r3.w * r4.x)), saturate((r3.w * r4.y)), saturate((r3.w * r4.z)), saturate((r3.w * r4.w)));
    r0.w = (r4.y + r4.x);
    r0.w = (r4.z + r0.w);
    r0.w = (r4.w + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r4.xyzw = float4((r0.w * r4.x), (r0.w * r4.y), (r0.w * r4.z), (r0.w * r4.w));
    if (asuint(r12.x) != 0u) {
        r6.x = r8.x;
        r6.z = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
        r17.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r17.xyz = float3(0.5, 0.5, 0.0);
    }
    if (asuint(r12.y) != 0u) {
        r7.z = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
        r18.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r18.xyz = float3(0.5, 0.5, 0.0);
    }
    if (asuint(r12.z) != 0u) {
        r19.x = r8.y;
        r19.y = r6.w;
        r19.z = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r19.x, r19.y, r19.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
        r19.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r19.xyz = float3(0.5, 0.5, 0.0);
    }
    r20.yz = float2((r17.x * 2.0 + -1.0), (r17.y * 2.0 + -1.0));
    r21.yz = float2((r18.x * 2.0 + -1.0), (r18.y * 2.0 + -1.0));
    r22.yz = float2((r19.x * 2.0 + -1.0), (r19.y * 2.0 + -1.0));
    r20.x = (r2.x * r20.y);
    r21.x = (r2.y * r21.y);
    r22.x = (r2.z * r22.y);
    r23.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.y);
    r23.w = abs(i.f_TEXCOORD1.x);
    r17.xyw = float3((r23.y + 0.0), (r23.z + 0.0), (r23.w + 1.0));
    r20.yz = float2(-(r20.x), -(r20.z));
    r20.w = 1.0;
    r0.w = ((r17.x * r20.y) + (r17.y * r20.z) + (r17.w * r20.w));
    r18.xyw = float3((r0.w * r17.x), (r0.w * r17.y), (r0.w * r17.w));
    r18.xyw = float3((r18.x / r17.w), (r18.y / r17.w), (r18.w / r17.w));
    r20.yzw = float3((-(r20.y) + r18.x), (-(r20.z) + r18.y), (-(r20.w) + r18.w));
    r23.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.z);
    r23.z = abs(i.f_TEXCOORD1.y);
    r18.xyw = float3((r23.x + 0.0), (r23.y + 0.0), (r23.z + 1.0));
    r21.xy = float2((r21.x * 1.0), (r21.z * -1.0));
    r21.z = 1.0;
    r0.w = ((r18.x * r21.x) + (r18.y * r21.y) + (r18.w * r21.z));
    r19.xyw = float3((r0.w * r18.x), (r0.w * r18.y), (r0.w * r18.w));
    r19.xyw = float3((r19.x / r18.w), (r19.y / r18.w), (r19.w / r18.w));
    r21.xyz = float3((-(r21.x) + r19.x), (-(r21.y) + r19.y), (-(r21.z) + r19.w));
    r23.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y);
    r23.z = abs(i.f_TEXCOORD1.z);
    r19.xyw = float3((r23.x + 0.0), (r23.y + 0.0), (r23.z + 1.0));
    r22.xy = float2(-(r22.x), -(r22.z));
    r22.z = 1.0;
    r0.w = ((r19.x * r22.x) + (r19.y * r22.y) + (r19.w * r22.z));
    r23.xyz = float3((r0.w * r19.x), (r0.w * r19.y), (r0.w * r19.w));
    r23.xyz = float3((r23.x / r19.w), (r23.y / r19.w), (r23.z / r19.w));
    r22.xyz = float3((-(r22.x) + r23.x), (-(r22.y) + r23.y), (-(r22.z) + r23.z));
    r20.x = (r2.x * r20.w);
    r21.w = (r2.y * r21.z);
    r22.w = (r2.w * r22.z);
    r21.xyz = float3((r5.y * r21.x), (r5.y * r21.w), (r5.y * r21.y));
    r20.xyz = float3((r20.x * r5.x + r21.x), (r20.z * r5.x + r21.y), (r20.y * r5.x + r21.z));
    r20.xyz = float3((r22.x * r5.z + r20.x), (r22.y * r5.z + r20.y), (r22.w * r5.z + r20.z));
    r21.x = ((i.f_TEXCOORD2.x * r20.x) + (i.f_TEXCOORD2.y * r20.y) + (i.f_TEXCOORD2.z * r20.z));
    r21.y = ((-(r0.x) * r20.x) + (-(r0.y) * r20.y) + (-(r0.z) * r20.z));
    r0.w = (r5.y * r18.z);
    r0.w = (r17.z * r5.x + r0.w);
    r21.z = (r19.z * r5.z + r0.w);
    r20.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r20.x) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r23.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r23.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r24.x = r8.y;
            r24.y = r6.w;
            r24.z = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r24.x, r24.y, r24.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r24.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r24.xyz = float3(0.5, 0.5, 0.0);
        }
        r25.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r26.yz = float2((r23.x * 2.0 + -1.0), (r23.y * 2.0 + -1.0));
        r27.yz = float2((r24.x * 2.0 + -1.0), (r24.y * 2.0 + -1.0));
        r25.x = (r2.x * r25.y);
        r26.x = (r2.y * r26.y);
        r27.x = (r2.z * r27.y);
        r25.yz = float2(-(r25.x), -(r25.z));
        r25.w = 1.0;
        r0.w = ((r17.x * r25.y) + (r17.y * r25.z) + (r17.w * r25.w));
        r22.xyw = float3((r0.w * r17.x), (r0.w * r17.y), (r0.w * r17.w));
        r22.xyw = float3((r22.x / r17.w), (r22.y / r17.w), (r22.w / r17.w));
        r25.yzw = float3((-(r25.y) + r22.x), (-(r25.z) + r22.y), (-(r25.w) + r22.w));
        r26.xy = float2((r26.x * 1.0), (r26.z * -1.0));
        r26.z = 1.0;
        r0.w = ((r18.x * r26.x) + (r18.y * r26.y) + (r18.w * r26.z));
        r22.xyw = float3((r0.w * r18.x), (r0.w * r18.y), (r0.w * r18.w));
        r22.xyw = float3((r22.x / r18.w), (r22.y / r18.w), (r22.w / r18.w));
        r26.xyz = float3((-(r26.x) + r22.x), (-(r26.y) + r22.y), (-(r26.z) + r22.w));
        r27.xy = float2(-(r27.x), -(r27.z));
        r27.z = 1.0;
        r0.w = ((r19.x * r27.x) + (r19.y * r27.y) + (r19.w * r27.z));
        r22.xyw = float3((r0.w * r19.x), (r0.w * r19.y), (r0.w * r19.w));
        r22.xyw = float3((r22.x / r19.w), (r22.y / r19.w), (r22.w / r19.w));
        r27.xyz = float3((-(r27.x) + r22.x), (-(r27.y) + r22.y), (-(r27.z) + r22.w));
        r25.x = (r2.x * r25.w);
        r26.w = (r2.y * r26.z);
        r27.w = (r2.w * r27.z);
        r22.xyw = float3((r5.y * r26.x), (r5.y * r26.w), (r5.y * r26.y));
        r22.xyw = float3((r25.x * r5.x + r22.x), (r25.z * r5.x + r22.y), (r25.y * r5.x + r22.w));
        r22.xyw = float3((r27.x * r5.z + r22.x), (r27.y * r5.z + r22.y), (r27.w * r5.z + r22.w));
        r25.x = ((i.f_TEXCOORD2.x * r22.x) + (i.f_TEXCOORD2.y * r22.y) + (i.f_TEXCOORD2.z * r22.w));
        r25.y = ((-(r0.x) * r22.x) + (-(r0.y) * r22.y) + (-(r0.z) * r22.w));
        r0.w = (r5.y * r23.z);
        r0.w = (r22.z * r5.x + r0.w);
        r25.z = (r24.z * r5.z + r0.w);
    } else {
        r25.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r20.y) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r22.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r22.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r23.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r23.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r24.x = r8.y;
            r24.y = r6.w;
            r24.z = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r24.x, r24.y, r24.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r24.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r24.xyz = float3(0.5, 0.5, 0.0);
        }
        r26.yz = float2((r22.x * 2.0 + -1.0), (r22.y * 2.0 + -1.0));
        r27.yz = float2((r23.x * 2.0 + -1.0), (r23.y * 2.0 + -1.0));
        r28.yz = float2((r24.x * 2.0 + -1.0), (r24.y * 2.0 + -1.0));
        r26.x = (r2.x * r26.y);
        r27.x = (r2.y * r27.y);
        r28.x = (r2.z * r28.y);
        r26.yz = float2(-(r26.x), -(r26.z));
        r26.w = 1.0;
        r0.w = ((r17.x * r26.y) + (r17.y * r26.z) + (r17.w * r26.w));
        r20.xyw = float3((r0.w * r17.x), (r0.w * r17.y), (r0.w * r17.w));
        r20.xyw = float3((r20.x / r17.w), (r20.y / r17.w), (r20.w / r17.w));
        r26.yzw = float3((-(r26.y) + r20.x), (-(r26.z) + r20.y), (-(r26.w) + r20.w));
        r27.xy = float2((r27.x * 1.0), (r27.z * -1.0));
        r27.z = 1.0;
        r0.w = ((r18.x * r27.x) + (r18.y * r27.y) + (r18.w * r27.z));
        r20.xyw = float3((r0.w * r18.x), (r0.w * r18.y), (r0.w * r18.w));
        r20.xyw = float3((r20.x / r18.w), (r20.y / r18.w), (r20.w / r18.w));
        r27.xyz = float3((-(r27.x) + r20.x), (-(r27.y) + r20.y), (-(r27.z) + r20.w));
        r28.xy = float2(-(r28.x), -(r28.z));
        r28.z = 1.0;
        r0.w = ((r19.x * r28.x) + (r19.y * r28.y) + (r19.w * r28.z));
        r20.xyw = float3((r0.w * r19.x), (r0.w * r19.y), (r0.w * r19.w));
        r20.xyw = float3((r20.x / r19.w), (r20.y / r19.w), (r20.w / r19.w));
        r28.xyz = float3((-(r28.x) + r20.x), (-(r28.y) + r20.y), (-(r28.z) + r20.w));
        r26.x = (r2.x * r26.w);
        r27.w = (r2.y * r27.z);
        r28.w = (r2.w * r28.z);
        r20.xyw = float3((r5.y * r27.x), (r5.y * r27.w), (r5.y * r27.y));
        r20.xyw = float3((r26.x * r5.x + r20.x), (r26.z * r5.x + r20.y), (r26.y * r5.x + r20.w));
        r20.xyw = float3((r28.x * r5.z + r20.x), (r28.y * r5.z + r20.y), (r28.w * r5.z + r20.w));
        r26.x = ((i.f_TEXCOORD2.x * r20.x) + (i.f_TEXCOORD2.y * r20.y) + (i.f_TEXCOORD2.z * r20.w));
        r26.y = ((-(r0.x) * r20.x) + (-(r0.y) * r20.y) + (-(r0.z) * r20.w));
        r0.w = (r5.y * r23.z);
        r0.w = (r22.z * r5.x + r0.w);
        r26.z = (r24.z * r5.z + r0.w);
    } else {
        r26.xyz = float3(0.0, 0.0, 0.0);
    }
    if (asuint(r20.z) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r9.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r9.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r7.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r7.xyz = float3(0.5, 0.5, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r6.x = r8.y;
            r6.y = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.w, r6.y), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r6.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r6.xyz = float3(0.5, 0.5, 0.0);
        }
        r8.yz = float2((r9.x * 2.0 + -1.0), (r9.y * 2.0 + -1.0));
        r10.yz = float2((r7.x * 2.0 + -1.0), (r7.y * 2.0 + -1.0));
        r11.yz = float2((r6.x * 2.0 + -1.0), (r6.y * 2.0 + -1.0));
        r8.x = (r2.x * r8.y);
        r10.x = (r2.y * r10.y);
        r11.x = (r2.z * r11.y);
        r8.yz = float2(-(r8.x), -(r8.z));
        r8.w = 1.0;
        r0.w = ((r17.x * r8.y) + (r17.y * r8.z) + (r17.w * r8.w));
        r6.xyw = float3((r0.w * r17.x), (r0.w * r17.y), (r0.w * r17.w));
        r6.xyw = float3((r6.x / r17.w), (r6.y / r17.w), (r6.w / r17.w));
        r8.yzw = float3((-(r8.y) + r6.x), (-(r8.z) + r6.y), (-(r8.w) + r6.w));
        r10.xy = float2((r10.x * 1.0), (r10.z * -1.0));
        r10.z = 1.0;
        r0.w = ((r18.x * r10.x) + (r18.y * r10.y) + (r18.w * r10.z));
        r6.xyw = float3((r0.w * r18.x), (r0.w * r18.y), (r0.w * r18.w));
        r6.xyw = float3((r6.x / r18.w), (r6.y / r18.w), (r6.w / r18.w));
        r10.xyz = float3((-(r10.x) + r6.x), (-(r10.y) + r6.y), (-(r10.z) + r6.w));
        r11.xy = float2(-(r11.x), -(r11.z));
        r11.z = 1.0;
        r0.w = ((r19.x * r11.x) + (r19.y * r11.y) + (r19.w * r11.z));
        r6.xyw = float3((r0.w * r19.x), (r0.w * r19.y), (r0.w * r19.w));
        r6.xyw = float3((r6.x / r19.w), (r6.y / r19.w), (r6.w / r19.w));
        r11.xyz = float3((-(r11.x) + r6.x), (-(r11.y) + r6.y), (-(r11.z) + r6.w));
        r8.x = (r2.x * r8.w);
        r10.w = (r2.y * r10.z);
        r11.w = (r2.w * r11.z);
        r2.xyz = float3((r5.y * r10.x), (r5.y * r10.w), (r5.y * r10.y));
        r2.xyz = float3((r8.x * r5.x + r2.x), (r8.z * r5.x + r2.y), (r8.y * r5.x + r2.z));
        r2.xyz = float3((r11.x * r5.z + r2.x), (r11.y * r5.z + r2.y), (r11.w * r5.z + r2.z));
        r8.x = ((i.f_TEXCOORD2.x * r2.x) + (i.f_TEXCOORD2.y * r2.y) + (i.f_TEXCOORD2.z * r2.z));
        r8.y = ((-(r0.x) * r2.x) + (-(r0.y) * r2.y) + (-(r0.z) * r2.z));
        r0.w = (r5.y * r7.z);
        r0.w = (r9.z * r5.x + r0.w);
        r8.z = (r6.z * r5.z + r0.w);
    } else {
        r8.xyz = float3(0.0, 0.0, 0.0);
    }
    r2.xyzw = float4((r1.z * cb0[14].x), (r1.x * cb0[14].x), (r1.w * cb0[14].x), (r1.y * cb0[14].x));
    r5.xz = float2(r2.y, r2.w);
    r5.yw = float2((cb0[14].y * 1.5), (cb0[14].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r5.x, r5.y), 0.0);
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r5.z, r5.w), 0.0);
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yw = float2((cb0[14].y * 1.5), (cb0[14].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r2.x, r2.y), 0.0);
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r2.z, r2.w), 0.0);
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.yzw = float3((r6.x * r13.x), (r6.y * r13.y), (r6.z * r13.z));
    r5.xyz = float3((r5.x * r15.x), (r5.y * r15.y), (r5.z * r15.z));
    r6.xyz = float3((r7.x * r16.x), (r7.y * r16.y), (r7.z * r16.z));
    r2.xyz = float3((r2.x * r14.x), (r2.y * r14.y), (r2.z * r14.z));
    r5.xyz = float3((r4.y * r5.x), (r4.y * r5.y), (r4.y * r5.z));
    r1.yzw = float3((r1.y * r4.x + r5.x), (r1.z * r4.x + r5.y), (r1.w * r4.x + r5.z));
    r1.yzw = float3((r6.x * r4.z + r1.y), (r6.y * r4.z + r1.z), (r6.z * r4.z + r1.w));
    r1.yzw = float3((r2.x * r4.w + r1.y), (r2.y * r4.w + r1.z), (r2.z * r4.w + r1.w));
    r2.xyz = float3((r4.y * r25.x), (r4.y * r25.y), (r4.y * r25.z));
    r2.xyz = float3((r21.x * r4.x + r2.x), (r21.y * r4.x + r2.y), (r21.z * r4.x + r2.z));
    r2.xyz = float3((r26.x * r4.z + r2.x), (r26.y * r4.z + r2.y), (r26.z * r4.z + r2.z));
    r2.xyz = float3((r8.x * r4.w + r2.x), (r8.y * r4.w + r2.y), (r8.z * r4.w + r2.z));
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
    r0.z = (r0.y + r0.y);
    r0.z = (r0.y * r0.z);
    r0.z = (r0.z * r1.w + -0.5);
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
float2 _AlphaData;
float _TriplanarContrast;
float4 _TriplanarUVScale;
Texture2D _Control0;
SamplerState sampler__Control0;
Texture2D _Control1;
SamplerState sampler__Control1;
Texture2DArray _Diffuse;
SamplerState sampler__Diffuse;
Texture2DArray _NormalSAO;
SamplerState sampler__NormalSAO;
Texture2D _PerTexProps;
SamplerState sampler__PerTexProps;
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
    cb0[11] = float4(_AlphaData.x, _AlphaData.y, _TriplanarContrast, 0.0);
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
    r4.xyzw = float4((r0.w * r2.x), (r0.w * r2.y), (r0.w * r2.z), (r0.w * r2.w));
    r2.x = asfloat((int)(r1.x));
    r2.y = round(cb0[11].x);
    r2.y = asfloat((int)(r2.y));
    r2.x = asfloat((((asint(r2.y)) == (asint(r2.x))) ? 0xFFFFFFFFu : 0u));
    if (asuint(r2.x) != 0u) {
        if (asuint(asfloat(0xFFFFFFFFu)) != 0u) discard;
    } else {
        r5.xyz = float3(asfloat((int)(r1.y)), asfloat((int)(r1.z)), asfloat((int)(r1.w)));
        r5.xyz = float3(asfloat((((asint(r2.y)) == (asint(r5.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((asint(r2.y)) == (asint(r5.y))) ? 0xFFFFFFFFu : 0u)), asfloat((((asint(r2.y)) == (asint(r5.z))) ? 0xFFFFFFFFu : 0u)));
        r6.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
        r7.xyz = float3((r4.z + r4.x), (r4.y + r4.x), (r4.y + r4.x));
        r2.xyz = float3((r2.w * r0.w + r7.x), (r2.w * r0.w + r7.y), (r2.z * r0.w + r7.z));
        r2.xyz = float3(max(r2.x, 0.0010000000474974513), max(r2.y, 0.0010000000474974513), max(r2.z, 0.0010000000474974513));
        r2.xyz = float3((1.0 / r2.x), (1.0 / r2.y), (1.0 / r2.z));
        r7.xzw = float3((r2.x * r4.x), (r2.x * r4.z), (r2.x * r4.w));
        r7.y = 0.0;
        r8.xyw = float3((r2.y * r4.x), (r2.y * r4.y), (r2.y * r4.w));
        r8.z = 0.0;
        r2.xyw = float3(asfloat((asuint(r5.x) & asuint(r6.x))), asfloat((asuint(r5.y) & asuint(r6.y))), asfloat((asuint(r5.z) & asuint(r6.z))));
        r5.xyz = float3((r2.z * r4.x), (r2.z * r4.y), (r2.z * r4.z));
        r5.w = 0.0;
        r5.xyzw = float4(((asuint(r2.w) != 0u) ? r5.x : r4.x), ((asuint(r2.w) != 0u) ? r5.y : r4.y), ((asuint(r2.w) != 0u) ? r5.z : r4.z), ((asuint(r2.w) != 0u) ? r5.w : r4.w));
        r5.xyzw = float4(((asuint(r2.y) != 0u) ? r8.x : r5.x), ((asuint(r2.y) != 0u) ? r8.y : r5.y), ((asuint(r2.y) != 0u) ? r8.z : r5.z), ((asuint(r2.y) != 0u) ? r8.w : r5.w));
        r4.xyzw = float4(((asuint(r2.x) != 0u) ? r7.x : r5.x), ((asuint(r2.x) != 0u) ? r7.y : r5.y), ((asuint(r2.x) != 0u) ? r7.z : r5.z), ((asuint(r2.x) != 0u) ? r7.w : r5.w));
    }
    r0.w = ((i.f_TEXCOORD1.x * i.f_TEXCOORD1.x) + (i.f_TEXCOORD1.y * i.f_TEXCOORD1.y) + (i.f_TEXCOORD1.z * i.f_TEXCOORD1.z));
    r0.w = rsqrt(r0.w);
    r2.xyzw = float4((r0.w * i.f_TEXCOORD1.x), (r0.w * i.f_TEXCOORD1.y), (r0.w * i.f_TEXCOORD1.z), (r0.w * i.f_TEXCOORD1.z));
    r5.xyz = float3(log2(abs(r2.x)), log2(abs(r2.y)), log2(abs(r2.w)));
    r5.xyz = float3((r5.x * abs(cb0[11].z)), (r5.y * abs(cb0[11].z)), (r5.z * abs(cb0[11].z)));
    r5.xyz = float3(exp2(r5.x), exp2(r5.y), exp2(r5.z));
    r0.w = (r5.y + r5.x);
    r0.w = (r5.z + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r5.xyz = float3((r0.w * r5.x), (r0.w * r5.y), (r0.w * r5.z));
    r2.xyzw = float4(asfloat((((r2.x) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.y) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.z) < (0.0)) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.w) < (0.0)) ? 0xFFFFFFFFu : 0u)));
    r2.xyzw = float4(((asuint(r2.x) != 0u) ? -1.0 : 1.0), ((asuint(r2.y) != 0u) ? -1.0 : 1.0), ((asuint(r2.z) != 0u) ? 1.0 : -1.0), ((asuint(r2.w) != 0u) ? -1.0 : 1.0));
    r6.xy = float2((cb0[12].x * 0.10000000149011612), (cb0[12].y * 0.10000000149011612));
    r6.zw = float2((i.f_TEXCOORD0.x * -1.0), (i.f_TEXCOORD0.z * 1.0));
    r7.yz = float2((r6.w * r6.y + cb0[12].w), (r6.z * r6.x + cb0[12].z));
    r6.xyzw = float4((i.f_TEXCOORD0.z * r6.x + cb0[12].z), (i.f_TEXCOORD0.y * r6.y + cb0[12].w), (i.f_TEXCOORD0.x * r6.x + cb0[12].z), (i.f_TEXCOORD0.y * r6.y + cb0[12].w));
    r7.x = (r2.y * r7.z);
    r8.xy = float2((r2.x * r6.x), (r2.z * r6.z));
    r9.x = ddx(r8.x);
    r9.y = ddx(r6.y);
    r9.z = ddy(r8.x);
    r9.w = ddy(r6.y);
    r10.xy = float2(ddx(r7.x), ddx(r7.y));
    r10.zw = float2(ddy(r7.x), ddy(r7.y));
    r11.x = ddx(r8.y);
    r11.y = ddx(r6.w);
    r11.z = ddy(r8.y);
    r11.w = ddy(r6.w);
    r12.xyzw = float4((r4.y * r9.x), (r4.y * r9.y), (r4.y * r9.z), (r4.y * r9.w));
    r12.xyzw = float4((r9.x * r4.x + r12.x), (r9.y * r4.x + r12.y), (r9.z * r4.x + r12.z), (r9.w * r4.x + r12.w));
    r12.xyzw = float4((r9.x * r4.z + r12.x), (r9.y * r4.z + r12.y), (r9.z * r4.z + r12.z), (r9.w * r4.z + r12.w));
    r9.xyzw = float4((r9.x * r4.w + r12.x), (r9.y * r4.w + r12.y), (r9.z * r4.w + r12.z), (r9.w * r4.w + r12.w));
    r12.xyzw = float4((r4.y * r10.x), (r4.y * r10.y), (r4.y * r10.z), (r4.y * r10.w));
    r12.xyzw = float4((r10.x * r4.x + r12.x), (r10.y * r4.x + r12.y), (r10.z * r4.x + r12.z), (r10.w * r4.x + r12.w));
    r12.xyzw = float4((r10.x * r4.z + r12.x), (r10.y * r4.z + r12.y), (r10.z * r4.z + r12.z), (r10.w * r4.z + r12.w));
    r10.xyzw = float4((r10.x * r4.w + r12.x), (r10.y * r4.w + r12.y), (r10.z * r4.w + r12.z), (r10.w * r4.w + r12.w));
    r12.xyzw = float4((r4.y * r11.x), (r4.y * r11.y), (r4.y * r11.z), (r4.y * r11.w));
    r12.xyzw = float4((r11.x * r4.x + r12.x), (r11.y * r4.x + r12.y), (r11.z * r4.x + r12.z), (r11.w * r4.x + r12.w));
    r12.xyzw = float4((r11.x * r4.z + r12.x), (r11.y * r4.z + r12.y), (r11.z * r4.z + r12.z), (r11.w * r4.z + r12.w));
    r11.xyzw = float4((r11.x * r4.w + r12.x), (r11.y * r4.w + r12.y), (r11.z * r4.w + r12.z), (r11.w * r4.w + r12.w));
    r12.xyz = float3(asfloat((((0.0010000000474974513) < (r5.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0010000000474974513) < (r5.z)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r12.x) != 0u) {
        r8.z = r6.y;
        r8.w = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r8.x, r8.z, r8.w), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
        r13.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r13.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r12.y) != 0u) {
        r7.w = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.w), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
        r14.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r14.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r12.z) != 0u) {
        r15.x = r8.y;
        r15.y = r6.w;
        r15.z = r1.x;
        _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r15.x, r15.y, r15.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
        r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r15.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r14.xyzw = float4((r5.y * r14.x), (r5.y * r14.y), (r5.y * r14.z), (r5.y * r14.w));
    r13.xyzw = float4((r13.x * r5.x + r14.x), (r13.y * r5.x + r14.y), (r13.z * r5.x + r14.z), (r13.w * r5.x + r14.w));
    r13.xyzw = float4((r15.x * r5.z + r13.x), (r15.y * r5.z + r13.y), (r15.z * r5.z + r13.z), (r15.w * r5.z + r13.w));
    r14.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r14.x) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r15.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r15.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r16.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r17.x = r8.y;
            r17.y = r6.w;
            r17.z = r1.y;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r17.x, r17.y, r17.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r16.xyzw = float4((r5.y * r16.x), (r5.y * r16.y), (r5.y * r16.z), (r5.y * r16.w));
        r15.xyzw = float4((r15.x * r5.x + r16.x), (r15.y * r5.x + r16.y), (r15.z * r5.x + r16.z), (r15.w * r5.x + r16.w));
        r15.xyzw = float4((r17.x * r5.z + r15.x), (r17.y * r5.z + r15.y), (r17.z * r5.z + r15.z), (r17.w * r5.z + r15.w));
    } else {
        r15.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r14.y) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r16.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r18.x = r8.y;
            r18.y = r6.w;
            r18.z = r1.z;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r18.x, r18.y, r18.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r17.xyzw = float4((r5.y * r17.x), (r5.y * r17.y), (r5.y * r17.z), (r5.y * r17.w));
        r16.xyzw = float4((r16.x * r5.x + r17.x), (r16.y * r5.x + r17.y), (r16.z * r5.x + r17.z), (r16.w * r5.x + r17.w));
        r16.xyzw = float4((r18.x * r5.z + r16.x), (r18.y * r5.z + r16.y), (r18.z * r5.z + r16.z), (r18.w * r5.z + r16.w));
    } else {
        r16.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    if (asuint(r14.z) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r14.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r14.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r17.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r17.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        if (asuint(r12.z) != 0u) {
            r18.x = r8.y;
            r18.y = r6.w;
            r18.z = r1.w;
            _smp = _Diffuse.SampleGrad(sampler__Diffuse, float3(r18.x, r18.y, r18.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r18.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r18.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
        r17.xyzw = float4((r5.y * r17.x), (r5.y * r17.y), (r5.y * r17.z), (r5.y * r17.w));
        r14.xyzw = float4((r14.x * r5.x + r17.x), (r14.y * r5.x + r17.y), (r14.z * r5.x + r17.z), (r14.w * r5.x + r17.w));
        r14.xyzw = float4((r18.x * r5.z + r14.x), (r18.y * r5.z + r14.y), (r18.z * r5.z + r14.z), (r18.w * r5.z + r14.w));
    } else {
        r14.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    r0.w = max(r13.w, 0.0010000000474974513);
    r17.x = (r0.w * r4.x);
    r0.w = max(r15.w, 0.0010000000474974513);
    r17.y = (r0.w * r4.y);
    r0.w = max(r16.w, 0.0010000000474974513);
    r17.z = (r0.w * r4.z);
    r0.w = max(r14.w, 0.0010000000474974513);
    r17.w = (r0.w * r4.w);
    r0.w = max(r17.z, r17.y);
    r0.w = max(r0.w, r17.x);
    r0.w = max(r17.w, r0.w);
    r3.w = (r0.w * cb0[7].x);
    r3.w = max(r3.w, 9.999999747378752e-05);
    r0.w = (r0.w + -(r3.w));
    r3.w = (1.0 / r3.w);
    r4.xyzw = float4((-(r0.w) + r17.x), (-(r0.w) + r17.y), (-(r0.w) + r17.z), (-(r0.w) + r17.w));
    r4.xyzw = float4(saturate((r3.w * r4.x)), saturate((r3.w * r4.y)), saturate((r3.w * r4.z)), saturate((r3.w * r4.w)));
    r0.w = (r4.y + r4.x);
    r0.w = (r4.z + r0.w);
    r0.w = (r4.w + r0.w);
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = (1.0 / r0.w);
    r4.xyzw = float4((r0.w * r4.x), (r0.w * r4.y), (r0.w * r4.z), (r0.w * r4.w));
    if (asuint(r12.x) != 0u) {
        r6.x = r8.x;
        r6.z = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
        r17.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r17.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r12.y) != 0u) {
        r7.z = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
        r18.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r18.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    if (asuint(r12.z) != 0u) {
        r19.x = r8.y;
        r19.y = r6.w;
        r19.z = r1.x;
        _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r19.x, r19.y, r19.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
        r19.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
    } else {
        r19.xyzw = float4(0.5, 0.5, 0.0, 1.0);
    }
    r20.yz = float2((r17.x * 2.0 + -1.0), (r17.y * 2.0 + -1.0));
    r21.yz = float2((r18.x * 2.0 + -1.0), (r18.y * 2.0 + -1.0));
    r22.yz = float2((r19.x * 2.0 + -1.0), (r19.y * 2.0 + -1.0));
    r20.x = (r2.x * r20.y);
    r21.x = (r2.y * r21.y);
    r22.x = (r2.z * r22.y);
    r23.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.y);
    r23.w = abs(i.f_TEXCOORD1.x);
    r23.xyz = float3((r23.y + 0.0), (r23.z + 0.0), (r23.w + 1.0));
    r20.yz = float2(-(r20.x), -(r20.z));
    r20.w = 1.0;
    r0.w = ((r23.x * r20.y) + (r23.y * r20.z) + (r23.z * r20.w));
    r24.xyz = float3((r0.w * r23.x), (r0.w * r23.y), (r0.w * r23.z));
    r24.xyz = float3((r24.x / r23.z), (r24.y / r23.z), (r24.z / r23.z));
    r20.yzw = float3((-(r20.y) + r24.x), (-(r20.z) + r24.y), (-(r20.w) + r24.z));
    r24.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.z);
    r24.z = abs(i.f_TEXCOORD1.y);
    r24.xyz = float3((r24.x + 0.0), (r24.y + 0.0), (r24.z + 1.0));
    r21.xy = float2((r21.x * 1.0), (r21.z * -1.0));
    r21.z = 1.0;
    r0.w = ((r24.x * r21.x) + (r24.y * r21.y) + (r24.z * r21.z));
    r25.xyz = float3((r0.w * r24.x), (r0.w * r24.y), (r0.w * r24.z));
    r25.xyz = float3((r25.x / r24.z), (r25.y / r24.z), (r25.z / r24.z));
    r21.xyz = float3((-(r21.x) + r25.x), (-(r21.y) + r25.y), (-(r21.z) + r25.z));
    r25.xy = float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y);
    r25.z = abs(i.f_TEXCOORD1.z);
    r25.xyz = float3((r25.x + 0.0), (r25.y + 0.0), (r25.z + 1.0));
    r22.xy = float2(-(r22.x), -(r22.z));
    r22.z = 1.0;
    r0.w = ((r25.x * r22.x) + (r25.y * r22.y) + (r25.z * r22.z));
    r26.xyz = float3((r0.w * r25.x), (r0.w * r25.y), (r0.w * r25.z));
    r26.xyz = float3((r26.x / r25.z), (r26.y / r25.z), (r26.z / r25.z));
    r22.xyz = float3((-(r22.x) + r26.x), (-(r22.y) + r26.y), (-(r22.z) + r26.z));
    r20.x = (r2.x * r20.w);
    r21.w = (r2.y * r21.z);
    r22.w = (r2.w * r22.z);
    r21.xyz = float3((r5.y * r21.x), (r5.y * r21.w), (r5.y * r21.y));
    r20.xyz = float3((r20.x * r5.x + r21.x), (r20.z * r5.x + r21.y), (r20.y * r5.x + r21.z));
    r20.xyz = float3((r22.x * r5.z + r20.x), (r22.y * r5.z + r20.y), (r22.w * r5.z + r20.z));
    r21.x = ((i.f_TEXCOORD2.x * r20.x) + (i.f_TEXCOORD2.y * r20.y) + (i.f_TEXCOORD2.z * r20.z));
    r21.y = ((-(r0.x) * r20.x) + (-(r0.y) * r20.y) + (-(r0.z) * r20.z));
    r8.zw = float2((r5.y * r18.z), (r5.y * r18.w));
    r8.zw = float2((r17.z * r5.x + r8.z), (r17.w * r5.x + r8.w));
    r21.zw = float2((r19.z * r5.z + r8.z), (r19.w * r5.z + r8.w));
    r17.xyz = float3(asfloat((((0.0) < (r4.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r4.w)) ? 0xFFFFFFFFu : 0u)));
    if (asuint(r17.x) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r18.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r18.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r19.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r19.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r12.z) != 0u) {
            r20.x = r8.y;
            r20.y = r6.w;
            r20.z = r1.y;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r20.x, r20.y, r20.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r20.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r20.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r22.yz = float2((r18.x * 2.0 + -1.0), (r18.y * 2.0 + -1.0));
        r26.yz = float2((r19.x * 2.0 + -1.0), (r19.y * 2.0 + -1.0));
        r27.yz = float2((r20.x * 2.0 + -1.0), (r20.y * 2.0 + -1.0));
        r22.x = (r2.x * r22.y);
        r26.x = (r2.y * r26.y);
        r27.x = (r2.z * r27.y);
        r22.yz = float2(-(r22.x), -(r22.z));
        r22.w = 1.0;
        r0.w = ((r23.x * r22.y) + (r23.y * r22.z) + (r23.z * r22.w));
        r28.xyz = float3((r0.w * r23.x), (r0.w * r23.y), (r0.w * r23.z));
        r28.xyz = float3((r28.x / r23.z), (r28.y / r23.z), (r28.z / r23.z));
        r22.yzw = float3((-(r22.y) + r28.x), (-(r22.z) + r28.y), (-(r22.w) + r28.z));
        r26.xy = float2((r26.x * 1.0), (r26.z * -1.0));
        r26.z = 1.0;
        r0.w = ((r24.x * r26.x) + (r24.y * r26.y) + (r24.z * r26.z));
        r28.xyz = float3((r0.w * r24.x), (r0.w * r24.y), (r0.w * r24.z));
        r28.xyz = float3((r28.x / r24.z), (r28.y / r24.z), (r28.z / r24.z));
        r26.xyz = float3((-(r26.x) + r28.x), (-(r26.y) + r28.y), (-(r26.z) + r28.z));
        r27.xy = float2(-(r27.x), -(r27.z));
        r27.z = 1.0;
        r0.w = ((r25.x * r27.x) + (r25.y * r27.y) + (r25.z * r27.z));
        r28.xyz = float3((r0.w * r25.x), (r0.w * r25.y), (r0.w * r25.z));
        r28.xyz = float3((r28.x / r25.z), (r28.y / r25.z), (r28.z / r25.z));
        r27.xyz = float3((-(r27.x) + r28.x), (-(r27.y) + r28.y), (-(r27.z) + r28.z));
        r22.x = (r2.x * r22.w);
        r26.w = (r2.y * r26.z);
        r27.w = (r2.w * r27.z);
        r26.xyz = float3((r5.y * r26.x), (r5.y * r26.w), (r5.y * r26.y));
        r22.xyz = float3((r22.x * r5.x + r26.x), (r22.z * r5.x + r26.y), (r22.y * r5.x + r26.z));
        r22.xyz = float3((r27.x * r5.z + r22.x), (r27.y * r5.z + r22.y), (r27.w * r5.z + r22.z));
        r26.x = ((i.f_TEXCOORD2.x * r22.x) + (i.f_TEXCOORD2.y * r22.y) + (i.f_TEXCOORD2.z * r22.z));
        r26.y = ((-(r0.x) * r22.x) + (-(r0.y) * r22.y) + (-(r0.z) * r22.z));
        r8.zw = float2((r5.y * r19.z), (r5.y * r19.w));
        r8.zw = float2((r18.z * r5.x + r8.z), (r18.w * r5.x + r8.w));
        r26.zw = float2((r20.z * r5.z + r8.z), (r20.w * r5.z + r8.w));
    } else {
        r26.xyzw = float4(0.0, 0.0, 0.0, 1.0);
    }
    if (asuint(r17.y) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r18.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r18.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r19.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r19.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r12.z) != 0u) {
            r20.x = r8.y;
            r20.y = r6.w;
            r20.z = r1.z;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r20.x, r20.y, r20.z), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r20.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r20.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r22.yz = float2((r18.x * 2.0 + -1.0), (r18.y * 2.0 + -1.0));
        r27.yz = float2((r19.x * 2.0 + -1.0), (r19.y * 2.0 + -1.0));
        r28.yz = float2((r20.x * 2.0 + -1.0), (r20.y * 2.0 + -1.0));
        r22.x = (r2.x * r22.y);
        r27.x = (r2.y * r27.y);
        r28.x = (r2.z * r28.y);
        r22.yz = float2(-(r22.x), -(r22.z));
        r22.w = 1.0;
        r0.w = ((r23.x * r22.y) + (r23.y * r22.z) + (r23.z * r22.w));
        r17.xyw = float3((r0.w * r23.x), (r0.w * r23.y), (r0.w * r23.z));
        r17.xyw = float3((r17.x / r23.z), (r17.y / r23.z), (r17.w / r23.z));
        r22.yzw = float3((-(r22.y) + r17.x), (-(r22.z) + r17.y), (-(r22.w) + r17.w));
        r27.xy = float2((r27.x * 1.0), (r27.z * -1.0));
        r27.z = 1.0;
        r0.w = ((r24.x * r27.x) + (r24.y * r27.y) + (r24.z * r27.z));
        r17.xyw = float3((r0.w * r24.x), (r0.w * r24.y), (r0.w * r24.z));
        r17.xyw = float3((r17.x / r24.z), (r17.y / r24.z), (r17.w / r24.z));
        r27.xyz = float3((-(r27.x) + r17.x), (-(r27.y) + r17.y), (-(r27.z) + r17.w));
        r28.xy = float2(-(r28.x), -(r28.z));
        r28.z = 1.0;
        r0.w = ((r25.x * r28.x) + (r25.y * r28.y) + (r25.z * r28.z));
        r17.xyw = float3((r0.w * r25.x), (r0.w * r25.y), (r0.w * r25.z));
        r17.xyw = float3((r17.x / r25.z), (r17.y / r25.z), (r17.w / r25.z));
        r28.xyz = float3((-(r28.x) + r17.x), (-(r28.y) + r17.y), (-(r28.z) + r17.w));
        r22.x = (r2.x * r22.w);
        r27.w = (r2.y * r27.z);
        r28.w = (r2.w * r28.z);
        r17.xyw = float3((r5.y * r27.x), (r5.y * r27.w), (r5.y * r27.y));
        r17.xyw = float3((r22.x * r5.x + r17.x), (r22.z * r5.x + r17.y), (r22.y * r5.x + r17.w));
        r17.xyw = float3((r28.x * r5.z + r17.x), (r28.y * r5.z + r17.y), (r28.w * r5.z + r17.w));
        r22.x = ((i.f_TEXCOORD2.x * r17.x) + (i.f_TEXCOORD2.y * r17.y) + (i.f_TEXCOORD2.z * r17.w));
        r22.y = ((-(r0.x) * r17.x) + (-(r0.y) * r17.y) + (-(r0.z) * r17.w));
        r8.zw = float2((r5.y * r19.z), (r5.y * r19.w));
        r8.zw = float2((r18.z * r5.x + r8.z), (r18.w * r5.x + r8.w));
        r22.zw = float2((r20.z * r5.z + r8.z), (r20.w * r5.z + r8.w));
    } else {
        r22.xyzw = float4(0.0, 0.0, 0.0, 1.0);
    }
    if (asuint(r17.z) != 0u) {
        if (asuint(r12.x) != 0u) {
            r6.x = r8.x;
            r6.z = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.y, r6.z), float3(r9.x, r9.y, r9.x), float3(r9.z, r9.w, r9.z));
            r9.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r9.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r12.y) != 0u) {
            r7.z = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r7.x, r7.y, r7.z), float3(r10.x, r10.y, r10.x), float3(r10.z, r10.w, r10.z));
            r7.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r7.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        if (asuint(r12.z) != 0u) {
            r6.x = r8.y;
            r6.y = r1.w;
            _smp = _NormalSAO.SampleGrad(sampler__NormalSAO, float3(r6.x, r6.w, r6.y), float3(r11.x, r11.y, r11.x), float3(r11.z, r11.w, r11.z));
            r6.xyzw = float4(_smp.w, _smp.y, _smp.x, _smp.z);
        } else {
            r6.xyzw = float4(0.5, 0.5, 0.0, 1.0);
        }
        r8.yz = float2((r9.x * 2.0 + -1.0), (r9.y * 2.0 + -1.0));
        r10.yz = float2((r7.x * 2.0 + -1.0), (r7.y * 2.0 + -1.0));
        r11.yz = float2((r6.x * 2.0 + -1.0), (r6.y * 2.0 + -1.0));
        r8.x = (r2.x * r8.y);
        r10.x = (r2.y * r10.y);
        r11.x = (r2.z * r11.y);
        r8.yz = float2(-(r8.x), -(r8.z));
        r8.w = 1.0;
        r0.w = ((r23.x * r8.y) + (r23.y * r8.z) + (r23.z * r8.w));
        r12.xyz = float3((r0.w * r23.x), (r0.w * r23.y), (r0.w * r23.z));
        r12.xyz = float3((r12.x / r23.z), (r12.y / r23.z), (r12.z / r23.z));
        r8.yzw = float3((-(r8.y) + r12.x), (-(r8.z) + r12.y), (-(r8.w) + r12.z));
        r10.xy = float2((r10.x * 1.0), (r10.z * -1.0));
        r10.z = 1.0;
        r0.w = ((r24.x * r10.x) + (r24.y * r10.y) + (r24.z * r10.z));
        r12.xyz = float3((r0.w * r24.x), (r0.w * r24.y), (r0.w * r24.z));
        r12.xyz = float3((r12.x / r24.z), (r12.y / r24.z), (r12.z / r24.z));
        r10.xyz = float3((-(r10.x) + r12.x), (-(r10.y) + r12.y), (-(r10.z) + r12.z));
        r11.xy = float2(-(r11.x), -(r11.z));
        r11.z = 1.0;
        r0.w = ((r25.x * r11.x) + (r25.y * r11.y) + (r25.z * r11.z));
        r12.xyz = float3((r0.w * r25.x), (r0.w * r25.y), (r0.w * r25.z));
        r12.xyz = float3((r12.x / r25.z), (r12.y / r25.z), (r12.z / r25.z));
        r11.xyz = float3((-(r11.x) + r12.x), (-(r11.y) + r12.y), (-(r11.z) + r12.z));
        r8.x = (r2.x * r8.w);
        r10.w = (r2.y * r10.z);
        r11.w = (r2.w * r11.z);
        r2.xyz = float3((r5.y * r10.x), (r5.y * r10.w), (r5.y * r10.y));
        r2.xyz = float3((r8.x * r5.x + r2.x), (r8.z * r5.x + r2.y), (r8.y * r5.x + r2.z));
        r2.xyz = float3((r11.x * r5.z + r2.x), (r11.y * r5.z + r2.y), (r11.w * r5.z + r2.z));
        r8.x = ((i.f_TEXCOORD2.x * r2.x) + (i.f_TEXCOORD2.y * r2.y) + (i.f_TEXCOORD2.z * r2.z));
        r8.y = ((-(r0.x) * r2.x) + (-(r0.y) * r2.y) + (-(r0.z) * r2.z));
        r2.xy = float2((r5.y * r7.z), (r5.y * r7.w));
        r2.xy = float2((r9.z * r5.x + r2.x), (r9.w * r5.x + r2.y));
        r8.zw = float2((r6.z * r5.z + r2.x), (r6.w * r5.z + r2.y));
    } else {
        r8.xyzw = float4(0.0, 0.0, 0.0, 1.0);
    }
    r2.xyzw = float4((r1.z * cb0[10].x), (r1.x * cb0[10].x), (r1.w * cb0[10].x), (r1.y * cb0[10].x));
    r5.xz = float2(r2.y, r2.w);
    r5.yw = float2((cb0[10].y * 1.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r5.x, r5.y), 0.0);
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r5.z, r5.w), 0.0);
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yw = float2((cb0[10].y * 1.5), (cb0[10].y * 1.5));
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r2.x, r2.y), 0.0);
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _PerTexProps.SampleLevel(sampler__PerTexProps, float2(r2.z, r2.w), 0.0);
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.yzw = float3((r6.x * r13.x), (r6.y * r13.y), (r6.z * r13.z));
    r5.xyz = float3((r5.x * r15.x), (r5.y * r15.y), (r5.z * r15.z));
    r6.xyz = float3((r7.x * r16.x), (r7.y * r16.y), (r7.z * r16.z));
    r2.xyz = float3((r2.x * r14.x), (r2.y * r14.y), (r2.z * r14.z));
    r5.xyz = float3((r4.y * r5.x), (r4.y * r5.y), (r4.y * r5.z));
    r1.yzw = float3((r1.y * r4.x + r5.x), (r1.z * r4.x + r5.y), (r1.w * r4.x + r5.z));
    r1.yzw = float3((r6.x * r4.z + r1.y), (r6.y * r4.z + r1.z), (r6.z * r4.z + r1.w));
    r1.yzw = float3((r2.x * r4.w + r1.y), (r2.y * r4.w + r1.z), (r2.z * r4.w + r1.w));
    r2.xyzw = float4((r4.y * r26.x), (r4.y * r26.y), (r4.y * r26.z), (r4.y * r26.w));
    r2.xyzw = float4((r21.x * r4.x + r2.x), (r21.y * r4.x + r2.y), (r21.z * r4.x + r2.z), (r21.w * r4.x + r2.w));
    r2.xyzw = float4((r22.x * r4.z + r2.x), (r22.y * r4.z + r2.y), (r22.z * r4.z + r2.z), (r22.w * r4.z + r2.w));
    r2.xyzw = float4((r8.x * r4.w + r2.x), (r8.y * r4.w + r2.y), (r8.z * r4.w + r2.z), (r8.w * r4.w + r2.w));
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
float4 _Control0_TexelSize;
float2 _AlphaData;
Texture2D _TerrainHolesTexture;
SamplerState sampler__TerrainHolesTexture;
Texture2D _Control0;
SamplerState sampler__Control0;
Texture2D _Control1;
SamplerState sampler__Control1;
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
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[13];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(_Control0_TexelSize.x, _Control0_TexelSize.y, _Control0_TexelSize.z, _Control0_TexelSize.w);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(_AlphaData.x, _AlphaData.y, 0.0, 0.0);
    _smp = _TerrainHolesTexture.Sample(sampler__TerrainHolesTexture, float2(i.f_TEXCCOORD3.x, i.f_TEXCCOORD3.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = asfloat((((r0.x) < (0.5)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.x) != 0u) discard;
    r0.xy = float2((cb0[9].z + -1.0), (cb0[9].w + -1.0));
    r0.xy = float2((i.f_TEXCCOORD3.x * r0.x + 0.5), (i.f_TEXCCOORD3.y * r0.y + 0.5));
    r0.xy = float2((r0.x * cb0[9].x), (r0.y * cb0[9].y));
    _smp = _Control0.Sample(sampler__Control0, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.z, _smp.x, _smp.w, _smp.y);
    _smp = _Control1.Sample(sampler__Control1, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.z, _smp.x, _smp.y, _smp.w);
    r2.x = asfloat((((r1.y) >= (0.0)) ? 0xFFFFFFFFu : 0u));
    r2.x = asfloat((asuint(r1.y) & asuint(r2.x)));
    r3.x = asfloat((((r1.w) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r2.z = r1.w;
    r2.yw = float2(0.0, 1.0);
    r2.xy = float2(((asuint(r3.x) != 0u) ? r2.z : r2.x), ((asuint(r3.x) != 0u) ? r2.w : r2.y));
    r2.z = asfloat((((r1.x) >= (r2.x)) ? 0xFFFFFFFFu : 0u));
    r1.yw = float2(2.0, 3.0);
    r1.xy = float2(((asuint(r2.z) != 0u) ? r1.x : r2.x), ((asuint(r2.z) != 0u) ? r1.y : r2.y));
    r2.x = asfloat((((r1.z) >= (r1.x)) ? 0xFFFFFFFFu : 0u));
    r1.xy = float2(((asuint(r2.x) != 0u) ? r1.z : r1.x), ((asuint(r2.x) != 0u) ? r1.w : r1.y));
    r1.z = asfloat((((r0.y) >= (r1.x)) ? 0xFFFFFFFFu : 0u));
    r2.xz = float2(r0.y, r0.z);
    r2.yw = float2(4.0, 5.0);
    r1.xy = float2(((asuint(r1.z) != 0u) ? r2.x : r1.x), ((asuint(r1.z) != 0u) ? r2.y : r1.y));
    r0.z = asfloat((((r0.z) >= (r1.x)) ? 0xFFFFFFFFu : 0u));
    r1.xy = float2(((asuint(r0.z) != 0u) ? r2.z : r1.x), ((asuint(r0.z) != 0u) ? r2.w : r1.y));
    r0.z = asfloat((((r0.x) >= (r1.x)) ? 0xFFFFFFFFu : 0u));
    r0.y = 6.0;
    r0.xy = float2(((asuint(r0.z) != 0u) ? r0.x : r1.x), ((asuint(r0.z) != 0u) ? r0.y : r1.y));
    r0.x = asfloat((((r0.w) >= (r0.x)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((int)(r0.y));
    r0.x = ((asuint(r0.x) != 0u) ? 9.80908925027372e-45 : r0.y);
    r0.y = round(cb0[12].x);
    r0.y = asfloat((int)(r0.y));
    r0.x = asfloat((((asint(r0.y)) == (asint(r0.x))) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.x) != 0u) {
        if (asuint(asfloat(0xFFFFFFFFu)) != 0u) discard;
    }
    o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
