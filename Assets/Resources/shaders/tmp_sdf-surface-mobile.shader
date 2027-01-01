// Simplified version of the SDF Surface shader :
// - No support for Bevel, Bump or envmap
// - Diffuse only lighting
// - Fully supports only 1 directional light. Other lights can affect it, but it will be per-vertex/SH.

Shader "TextMeshPro/Mobile/Distance Field (Surface)" {

Properties {
	_FaceTex			("Fill Texture", 2D) = "white" {}
	[HDR]_FaceColor		("Fill Color", Color) = (1,1,1,1)
	_FaceDilate			("Face Dilate", Range(-1,1)) = 0

	[HDR]_OutlineColor	("Outline Color", Color) = (0,0,0,1)
	_OutlineTex			("Outline Texture", 2D) = "white" {}
	_OutlineWidth		("Outline Thickness", Range(0, 1)) = 0
	_OutlineSoftness	("Outline Softness", Range(0,1)) = 0

	[HDR]_GlowColor		("Color", Color) = (0, 1, 0, 0.5)
	_GlowOffset			("Offset", Range(-1,1)) = 0
	_GlowInner			("Inner", Range(0,1)) = 0.05
	_GlowOuter			("Outer", Range(0,1)) = 0.05
	_GlowPower			("Falloff", Range(1, 0)) = 0.75

	_WeightNormal		("Weight Normal", float) = 0
	_WeightBold			("Weight Bold", float) = 0.5

	// Should not be directly exposed to the user
	_ShaderFlags		("Flags", float) = 0
	_ScaleRatioA		("Scale RatioA", float) = 1
	_ScaleRatioB		("Scale RatioB", float) = 1
	_ScaleRatioC		("Scale RatioC", float) = 1

	_MainTex			("Font Atlas", 2D) = "white" {}
	_TextureWidth		("Texture Width", float) = 512
	_TextureHeight		("Texture Height", float) = 512
	_GradientScale		("Gradient Scale", float) = 5.0
	_ScaleX				("Scale X", float) = 1.0
	_ScaleY				("Scale Y", float) = 1.0
	_PerspectiveFilter	("Perspective Correction", Range(0, 1)) = 0.875
	_Sharpness			("Sharpness", Range(-1,1)) = 0

	_VertexOffsetX		("Vertex OffsetX", float) = 0
	_VertexOffsetY		("Vertex OffsetY", float) = 0

	_CullMode			("Cull Mode", Float) = 0
	//_MaskCoord		("Mask Coords", vector) = (0,0,0,0)
	//_MaskSoftness		("Mask Softness", float) = 0
}

SubShader {

	Tags {
		"Queue"="Transparent"
		"IgnoreProjector"="True"
		"RenderType"="Transparent"
	}

	LOD 300
	Cull [_CullMode]

	CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TANGENT0;
    float4 a2 : NORMAL0;
    float4 a3 : TEXCOORD0;
    float4 a4 : TEXCOORD1;
    float4 a5 : TEXCOORD2;
    float4 a6 : TEXCOORD3;
    float4 a7 : COLOR0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD5 : TEXCOORD5;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_COLOR0 : COLOR0;
    float4 f_TEXCOORD6 : TEXCOORD6;
    float4 f_TEXCOORD7 : TEXCOORD7;
};
float _FaceDilate;
float4x4 _EnvMatrix;
float _WeightNormal;
float _WeightBold;
float _ScaleRatioA;
float _VertexOffsetX;
float _VertexOffsetY;
float _GradientScale;
float _ScaleX;
float _ScaleY;
float _PerspectiveFilter;
float4 _MainTex_ST;
float4 _FaceTex_ST;
float4 _OutlineTex_ST;
float4 _LightColor0;
float _FaceUVSpeedX;
float _FaceUVSpeedY;
float4 _FaceColor;
float _OutlineSoftness;
float _OutlineUVSpeedX;
float _OutlineUVSpeedY;
float4 _OutlineColor;
float _OutlineWidth;
#if !UNITY_LIGHT_PROBE_PROXY_VOLUME
float4 unity_ProbeVolumeParams;
#endif
float4x4 unity_ProbeVolumeWorldToObject;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _FaceTex;
SamplerState sampler__FaceTex;
Texture2D _OutlineTex;
SamplerState sampler__OutlineTex;
Texture3D unity_ProbeVolumeSH;
SamplerState sampler_unity_ProbeVolumeSH;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[35];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_FaceDilate, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(_EnvMatrix[0][0], _EnvMatrix[1][0], _EnvMatrix[2][0], _EnvMatrix[3][0]);
    cb0[14] = float4(_EnvMatrix[0][1], _EnvMatrix[1][1], _EnvMatrix[2][1], _EnvMatrix[3][1]);
    cb0[15] = float4(_EnvMatrix[0][2], _EnvMatrix[1][2], _EnvMatrix[2][2], _EnvMatrix[3][2]);
    cb0[16] = float4(_EnvMatrix[0][3], _EnvMatrix[1][3], _EnvMatrix[2][3], _EnvMatrix[3][3]);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[24] = float4(0.0, _WeightNormal, _WeightBold, _ScaleRatioA);
    cb0[25] = float4(0.0, 0.0, _VertexOffsetX, _VertexOffsetY);
    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[30] = float4(_GradientScale, _ScaleX, _ScaleY, _PerspectiveFilter);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    cb0[33] = float4(_FaceTex_ST.x, _FaceTex_ST.y, _FaceTex_ST.z, _FaceTex_ST.w);
    cb0[34] = float4(_OutlineTex_ST.x, _OutlineTex_ST.y, _OutlineTex_ST.z, _OutlineTex_ST.w);
    float4 cb1[7];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    float4 cb2[46];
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
    float4 cb3[10];
    cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb3[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb3[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb3[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    cb3[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
    cb3[8] = float4(unity_LODFade.x, unity_LODFade.y, unity_LODFade.z, unity_LODFade.w);
    cb3[9] = float4(unity_WorldTransformParams.x, unity_WorldTransformParams.y, unity_WorldTransformParams.z, unity_WorldTransformParams.w);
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
    r0.xy = float2((v.a0.x + cb0[25].z), (v.a0.y + cb0[25].w));
    r1.xyzw = float4((r0.y * cb3[1].x), (r0.y * cb3[1].y), (r0.y * cb3[1].z), (r0.y * cb3[1].w));
    r1.xyzw = float4((cb3[0].x * r0.x + r1.x), (cb3[0].y * r0.x + r1.y), (cb3[0].z * r0.x + r1.z), (cb3[0].w * r0.x + r1.w));
    r1.xyzw = float4((cb3[2].x * v.a0.z + r1.x), (cb3[2].y * v.a0.z + r1.y), (cb3[2].z * v.a0.z + r1.z), (cb3[2].w * v.a0.z + r1.w));
    r2.xyzw = float4((r1.x + cb3[3].x), (r1.y + cb3[3].y), (r1.z + cb3[3].z), (r1.w + cb3[3].w));
    r1.xyz = float3((cb3[3].x * v.a0.w + r1.x), (cb3[3].y * v.a0.w + r1.y), (cb3[3].z * v.a0.w + r1.z));
    r3.xyzw = float4((r2.y * cb4[18].x), (r2.y * cb4[18].y), (r2.y * cb4[18].z), (r2.y * cb4[18].w));
    r3.xyzw = float4((cb4[17].x * r2.x + r3.x), (cb4[17].y * r2.x + r3.y), (cb4[17].z * r2.x + r3.z), (cb4[17].w * r2.x + r3.w));
    r3.xyzw = float4((cb4[19].x * r2.z + r3.x), (cb4[19].y * r2.z + r3.y), (cb4[19].z * r2.z + r3.z), (cb4[19].w * r2.z + r3.w));
    o.f_SV_Position.xyzw = float4((cb4[20].x * r2.w + r3.x), (cb4[20].y * r2.w + r3.y), (cb4[20].z * r2.w + r3.z), (cb4[20].w * r2.w + r3.w));
    r0.w = (v.a4.x * 0.000244140625);
    r3.x = floor(r0.w);
    r3.y = (-(r3.x) * 4096.0 + v.a4.x);
    r3.xy = float2((r3.x * 0.001953125), (r3.y * 0.001953125));
    o.f_TEXCOORD0.zw = float2((r3.x * cb0[33].x + cb0[33].z), (r3.y * cb0[33].y + cb0[33].w));
    o.f_TEXCOORD5.xy = float2((r3.x * cb0[34].x + cb0[34].z), (r3.y * cb0[34].y + cb0[34].w));
    o.f_TEXCOORD0.xy = float2((v.a3.x * cb0[32].x + cb0[32].z), (v.a3.y * cb0[32].y + cb0[32].w));
    r0.w = asfloat((((0.0) >= (v.a4.y)) ? 0xFFFFFFFFu : 0u));
    r0.w = asfloat((asuint(r0.w) & asuint(1.0)));
    r1.w = (-(cb0[24].y) + cb0[24].z);
    r0.w = (r0.w * r1.w + cb0[24].y);
    r0.w = (r0.w * 0.25 + cb0[6].x);
    r0.w = (r0.w * cb0[24].w);
    o.f_TEXCOORD5.z = (r0.w * 0.5);
    r0.w = (r2.y * cb4[18].w);
    r0.w = (cb4[17].w * r2.x + r0.w);
    r0.w = (cb4[19].w * r2.z + r0.w);
    r0.w = (cb4[20].w * r2.w + r0.w);
    r2.xy = float2((cb1[6].y * cb4[6].x), (cb1[6].y * cb4[6].y));
    r2.xy = float2((cb4[5].x * cb1[6].x + r2.x), (cb4[5].y * cb1[6].x + r2.y));
    r2.xy = float2((r2.x * cb0[30].y), (r2.y * cb0[30].z));
    r2.xy = float2((r0.w / r2.x), (r0.w / r2.y));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r0.w = rsqrt(r0.w);
    r1.w = (abs(v.a4.y) * cb0[30].x);
    r0.w = (r0.w * r1.w);
    r1.w = (r0.w * 1.5);
    r2.x = (-(cb0[30].w) + 1.0);
    r1.w = (r1.w * r2.x);
    r0.w = (r0.w * 1.5 + -(r1.w));
    r2.xyz = float3((cb1[4].y * cb3[5].x), (cb1[4].y * cb3[5].y), (cb1[4].y * cb3[5].z));
    r2.xyz = float3((cb3[4].x * cb1[4].x + r2.x), (cb3[4].y * cb1[4].x + r2.y), (cb3[4].z * cb1[4].x + r2.z));
    r2.xyz = float3((cb3[6].x * cb1[4].z + r2.x), (cb3[6].y * cb1[4].z + r2.y), (cb3[6].z * cb1[4].z + r2.z));
    r2.xyz = float3((r2.x + cb3[7].x), (r2.y + cb3[7].y), (r2.z + cb3[7].z));
    r0.z = v.a0.z;
    r0.xyz = float3((-(r0.x) + r2.x), (-(r0.y) + r2.y), (-(r0.z) + r2.z));
    r0.x = ((v.a2.x * r0.x) + (v.a2.y * r0.y) + (v.a2.z * r0.z));
    r0.y = asfloat((((0.0) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(-(r0.y)) + asuint(r0.x)));
    r0.x = (float)(asint(r0.x));
    r0.xyz = float3((r0.x * v.a2.x), (r0.x * v.a2.y), (r0.x * v.a2.z));
    r2.x = ((r0.x * cb3[4].x) + (r0.y * cb3[4].y) + (r0.z * cb3[4].z));
    r2.y = ((r0.x * cb3[5].x) + (r0.y * cb3[5].y) + (r0.z * cb3[5].z));
    r2.z = ((r0.x * cb3[6].x) + (r0.y * cb3[6].y) + (r0.z * cb3[6].z));
    r0.x = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.x = rsqrt(r0.x);
    r2.xyzw = float4((r0.x * r2.x), (r0.x * r2.y), (r0.x * r2.z), (r0.x * r2.z));
    r0.xyz = float3((-(r1.x) + cb1[4].x), (-(r1.y) + cb1[4].y), (-(r1.z) + cb1[4].z));
    r3.x = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r3.x = rsqrt(r3.x);
    r3.xyz = float3((r0.x * r3.x), (r0.y * r3.x), (r0.z * r3.x));
    r3.x = ((r2.x * r3.x) + (r2.y * r3.y) + (r2.w * r3.z));
    o.f_TEXCOORD5.w = (abs(r3.x) * r0.w + r1.w);
    o.f_TEXCOORD2.w = r1.x;
    r3.xyz = float3((v.a1.y * cb3[1].y), (v.a1.y * cb3[1].z), (v.a1.y * cb3[1].x));
    r3.xyz = float3((cb3[0].y * v.a1.x + r3.x), (cb3[0].z * v.a1.x + r3.y), (cb3[0].x * v.a1.x + r3.z));
    r3.xyz = float3((cb3[2].y * v.a1.z + r3.x), (cb3[2].z * v.a1.z + r3.y), (cb3[2].x * v.a1.z + r3.z));
    r0.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r0.w = rsqrt(r0.w);
    r3.xyz = float3((r0.w * r3.x), (r0.w * r3.y), (r0.w * r3.z));
    r4.xyz = float3((r2.w * r3.x), (r2.x * r3.y), (r2.y * r3.z));
    r4.xyz = float3((r2.y * r3.y + -(r4.x)), (r2.w * r3.z + -(r4.y)), (r2.x * r3.x + -(r4.z)));
    r0.w = (v.a1.w * cb3[9].w);
    r4.xyz = float3((r0.w * r4.x), (r0.w * r4.y), (r0.w * r4.z));
    o.f_TEXCOORD2.y = r4.x;
    o.f_TEXCOORD2.z = r2.x;
    o.f_TEXCOORD2.x = r3.z;
    o.f_TEXCOORD3.x = r3.x;
    o.f_TEXCOORD4.x = r3.y;
    o.f_TEXCOORD3.w = r1.y;
    o.f_TEXCOORD4.w = r1.z;
    o.f_TEXCOORD3.z = r2.y;
    o.f_TEXCOORD3.y = r4.y;
    o.f_TEXCOORD4.y = r4.z;
    o.f_TEXCOORD4.z = r2.w;
    o.f_COLOR0.xyzw = float4(v.a7.x, v.a7.y, v.a7.z, v.a7.w);
    r1.xyz = float3((r0.y * cb0[14].x), (r0.y * cb0[14].y), (r0.y * cb0[14].z));
    r0.xyw = float3((cb0[13].x * r0.x + r1.x), (cb0[13].y * r0.x + r1.y), (cb0[13].z * r0.x + r1.z));
    o.f_TEXCOORD6.xyz = float3((cb0[15].x * r0.z + r0.x), (cb0[15].y * r0.z + r0.y), (cb0[15].z * r0.z + r0.w));
    r0.x = (r2.y * r2.y);
    r0.x = (r2.x * r2.x + -(r0.x));
    r1.xyzw = float4((r2.y * r2.x), (r2.w * r2.y), (r2.z * r2.z), (r2.x * r2.w));
    r2.x = ((cb2[42].x * r1.x) + (cb2[42].y * r1.y) + (cb2[42].z * r1.z) + (cb2[42].w * r1.w));
    r2.y = ((cb2[43].x * r1.x) + (cb2[43].y * r1.y) + (cb2[43].z * r1.z) + (cb2[43].w * r1.w));
    r2.z = ((cb2[44].x * r1.x) + (cb2[44].y * r1.y) + (cb2[44].z * r1.z) + (cb2[44].w * r1.w));
    o.f_TEXCOORD7.xyz = float3((cb2[45].x * r0.x + r2.x), (cb2[45].y * r0.x + r2.y), (cb2[45].z * r0.x + r2.z));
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
    float4 cb0[25];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_FaceUVSpeedX, _FaceUVSpeedY, 0.0, 0.0);
    cb0[5] = float4(_FaceColor.x, _FaceColor.y, _FaceColor.z, _FaceColor.w);
    cb0[6] = float4(0.0, _OutlineSoftness, _OutlineUVSpeedX, _OutlineUVSpeedY);
    cb0[7] = float4(_OutlineColor.x, _OutlineColor.y, _OutlineColor.z, _OutlineColor.w);
    cb0[8] = float4(_OutlineWidth, 0.0, 0.0, 0.0);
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
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[24] = float4(0.0, 0.0, 0.0, _ScaleRatioA);
    float4 cb1[1];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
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
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (-(r0.w) + 0.5);
    r0.x = (r0.x + -(i.f_TEXCOORD5.z));
    r0.x = (r0.x * i.f_TEXCOORD5.w + 0.5);
    r0.y = (cb0[8].x * cb0[24].w);
    r0.z = (cb0[6].y * cb0[24].w);
    r0.yw = float2((r0.y * i.f_TEXCOORD5.w), (r0.z * i.f_TEXCOORD5.w));
    r1.xyzw = float4((i.f_COLOR0.x * cb0[5].x), (i.f_COLOR0.y * cb0[5].y), (i.f_COLOR0.z * cb0[5].z), (i.f_COLOR0.w * cb0[5].w));
    r2.x = (i.f_COLOR0.w * cb0[7].w);
    r2.yz = float2((cb0[4].x * cb1[0].y + i.f_TEXCOORD0.z), (cb0[4].y * cb1[0].y + i.f_TEXCOORD0.w));
    _smp = _FaceTex.Sample(sampler__FaceTex, float2(r2.y, r2.z));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyzw = float4((r1.x * r3.x), (r1.y * r3.y), (r1.z * r3.z), (r1.w * r3.w));
    r2.yz = float2((cb0[6].z * cb1[0].y + i.f_TEXCOORD5.x), (cb0[6].w * cb1[0].y + i.f_TEXCOORD5.y));
    _smp = _OutlineTex.Sample(sampler__OutlineTex, float2(r2.y, r2.z));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yzw = float3((r3.x * cb0[7].x), (r3.y * cb0[7].y), (r3.z * cb0[7].z));
    r3.w = (r2.x * r3.w);
    r2.x = (-(r0.y) * 0.5 + r0.x);
    r0.w = (r0.w * 0.5 + r2.x);
    r0.z = (r0.z * i.f_TEXCOORD5.w + 1.0);
    r0.z = saturate((r0.w / r0.z));
    r0.z = (-(r0.z) + 1.0);
    r0.x = saturate((r0.y * 0.5 + r0.x));
    r0.y = min(r0.y, 1.0);
    r0.y = sqrt(r0.y);
    r0.x = (r0.y * r0.x);
    r1.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r3.xyz = float3((r2.y * r3.w), (r2.z * r3.w), (r2.w * r3.w));
    r2.xyzw = float4((-(r1.x) + r3.x), (-(r1.y) + r3.y), (-(r1.z) + r3.z), (-(r1.w) + r3.w));
    r1.xyzw = float4((r0.x * r2.x + r1.x), (r0.x * r2.y + r1.y), (r0.x * r2.z + r1.z), (r0.x * r2.w + r1.w));
    r0.xyzw = float4((r0.z * r1.x), (r0.z * r1.y), (r0.z * r1.z), (r0.z * r1.w));
    r1.x = max(r0.w, 9.999999747378752e-05);
    r0.xyz = float3((r0.x / r1.x), (r0.y / r1.x), (r0.z / r1.x));
    r1.x = asfloat((((cb3[0].x) == (1.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.x) != 0u) {
        r1.y = asfloat((((cb3[0].y) == (1.0)) ? 0xFFFFFFFFu : 0u));
        r2.xyz = float3((i.f_TEXCOORD3.w * cb3[2].x), (i.f_TEXCOORD3.w * cb3[2].y), (i.f_TEXCOORD3.w * cb3[2].z));
        r2.xyz = float3((cb3[1].x * i.f_TEXCOORD2.w + r2.x), (cb3[1].y * i.f_TEXCOORD2.w + r2.y), (cb3[1].z * i.f_TEXCOORD2.w + r2.z));
        r2.xyz = float3((cb3[3].x * i.f_TEXCOORD4.w + r2.x), (cb3[3].y * i.f_TEXCOORD4.w + r2.y), (cb3[3].z * i.f_TEXCOORD4.w + r2.z));
        r2.xyz = float3((r2.x + cb3[4].x), (r2.y + cb3[4].y), (r2.z + cb3[4].z));
        r3.y = i.f_TEXCOORD2.w;
        r3.z = i.f_TEXCOORD3.w;
        r3.w = i.f_TEXCOORD4.w;
        r1.yzw = float3(((asuint(r1.y) != 0u) ? r2.x : r3.y), ((asuint(r1.y) != 0u) ? r2.y : r3.z), ((asuint(r1.y) != 0u) ? r2.z : r3.w));
        r1.yzw = float3((r1.y + -(cb3[6].x)), (r1.z + -(cb3[6].y)), (r1.w + -(cb3[6].z)));
        r2.yzw = float3((r1.y * cb3[5].x), (r1.z * cb3[5].y), (r1.w * cb3[5].z));
        r1.y = (r2.y * 0.25 + 0.75);
        r1.z = (cb3[0].z * 0.5 + 0.75);
        r2.x = max(r1.z, r1.y);
        _smp = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, float3(r2.x, r2.z, r2.w));
        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r2.xyzw = float4(1.0, 1.0, 1.0, 1.0);
    }
    r1.y = saturate(((r2.x * cb2[46].x) + (r2.y * cb2[46].y) + (r2.z * cb2[46].z) + (r2.w * cb2[46].w)));
    r2.x = i.f_TEXCOORD2.z;
    r2.y = i.f_TEXCOORD3.z;
    r2.z = i.f_TEXCOORD4.z;
    r1.z = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.z = rsqrt(r1.z);
    r2.xyz = float3((r1.z * r2.x), (r1.z * r2.y), (r1.z * r2.z));
    r1.yzw = float3((r1.y * cb0[2].x), (r1.y * cb0[2].y), (r1.y * cb0[2].z));
    if (asuint(r1.x) != 0u) {
        r1.x = asfloat((((cb3[0].y) == (1.0)) ? 0xFFFFFFFFu : 0u));
        r3.xyz = float3((i.f_TEXCOORD3.w * cb3[2].x), (i.f_TEXCOORD3.w * cb3[2].y), (i.f_TEXCOORD3.w * cb3[2].z));
        r3.xyz = float3((cb3[1].x * i.f_TEXCOORD2.w + r3.x), (cb3[1].y * i.f_TEXCOORD2.w + r3.y), (cb3[1].z * i.f_TEXCOORD2.w + r3.z));
        r3.xyz = float3((cb3[3].x * i.f_TEXCOORD4.w + r3.x), (cb3[3].y * i.f_TEXCOORD4.w + r3.y), (cb3[3].z * i.f_TEXCOORD4.w + r3.z));
        r3.xyz = float3((r3.x + cb3[4].x), (r3.y + cb3[4].y), (r3.z + cb3[4].z));
        r4.y = i.f_TEXCOORD2.w;
        r4.z = i.f_TEXCOORD3.w;
        r4.w = i.f_TEXCOORD4.w;
        r3.xyz = float3(((asuint(r1.x) != 0u) ? r3.x : r4.y), ((asuint(r1.x) != 0u) ? r3.y : r4.z), ((asuint(r1.x) != 0u) ? r3.z : r4.w));
        r3.xyz = float3((r3.x + -(cb3[6].x)), (r3.y + -(cb3[6].y)), (r3.z + -(cb3[6].z)));
        r3.yzw = float3((r3.x * cb3[5].x), (r3.y * cb3[5].y), (r3.z * cb3[5].z));
        r1.x = (r3.y * 0.25);
        r3.y = (cb3[0].z * 0.5);
        r4.x = (-(cb3[0].z) * 0.5 + 0.25);
        r1.x = max(r1.x, r3.y);
        r3.x = min(r4.x, r1.x);
        _smp = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, float3(r3.x, r3.z, r3.w));
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.xyz = float3((r3.x + 0.25), (r3.z + 0.0), (r3.w + 0.0));
        _smp = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, float3(r5.x, r5.y, r5.z));
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r3.xyz = float3((r3.x + 0.5), (r3.z + 0.0), (r3.w + 0.0));
        _smp = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, float3(r3.x, r3.y, r3.z));
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.w = 1.0;
        r4.x = ((r4.x * r2.x) + (r4.y * r2.y) + (r4.z * r2.z) + (r4.w * r2.w));
        r4.y = ((r5.x * r2.x) + (r5.y * r2.y) + (r5.z * r2.z) + (r5.w * r2.w));
        r4.z = ((r3.x * r2.x) + (r3.y * r2.y) + (r3.z * r2.z) + (r3.w * r2.w));
    } else {
        r2.w = 1.0;
        r4.x = ((cb2[39].x * r2.x) + (cb2[39].y * r2.y) + (cb2[39].z * r2.z) + (cb2[39].w * r2.w));
        r4.y = ((cb2[40].x * r2.x) + (cb2[40].y * r2.y) + (cb2[40].z * r2.z) + (cb2[40].w * r2.w));
        r4.z = ((cb2[41].x * r2.x) + (cb2[41].y * r2.y) + (cb2[41].z * r2.z) + (cb2[41].w * r2.w));
    }
    r3.xyz = float3((r4.x + i.f_TEXCOORD7.x), (r4.y + i.f_TEXCOORD7.y), (r4.z + i.f_TEXCOORD7.z));
    r3.xyz = float3(max(r3.x, 0.0), max(r3.y, 0.0), max(r3.z, 0.0));
    r1.x = ((r2.x * cb2[0].x) + (r2.y * cb2[0].y) + (r2.z * cb2[0].z));
    r1.x = max(r1.x, 0.0);
    r1.yzw = float3((r0.x * r1.y), (r0.y * r1.z), (r0.z * r1.w));
    r0.xyz = float3((r0.x * r3.x), (r0.y * r3.y), (r0.z * r3.z));
    o0.xyz = float3((r1.y * r1.x + r0.x), (r1.z * r1.x + r0.y), (r1.w * r1.x + r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG

	// Pass to render object as a shadow caster
	Pass
	{
		Name "Caster"
		Tags { "LightMode" = "ShadowCaster" }
		Offset 1, 1

		Fog {Mode Off}
		ZWrite On ZTest LEqual Cull Off

		CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _MainTex_ST;
float4 _OutlineTex_ST;
float _OutlineWidth;
float _FaceDilate;
float _ScaleRatioA;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    cb0[3] = float4(_OutlineTex_ST.x, _OutlineTex_ST.y, _OutlineTex_ST.z, _OutlineTex_ST.w);
    cb0[4] = float4(_OutlineWidth, _FaceDilate, _ScaleRatioA, 0.0);
    float4 cb1[6];
    cb1[0] = float4(unity_ShadowSplitSpheres[0].x, unity_ShadowSplitSpheres[0].y, unity_ShadowSplitSpheres[0].z, unity_ShadowSplitSpheres[0].w);
    cb1[1] = float4(unity_ShadowSplitSpheres[1].x, unity_ShadowSplitSpheres[1].y, unity_ShadowSplitSpheres[1].z, unity_ShadowSplitSpheres[1].w);
    cb1[2] = float4(unity_ShadowSplitSpheres[2].x, unity_ShadowSplitSpheres[2].y, unity_ShadowSplitSpheres[2].z, unity_ShadowSplitSpheres[2].w);
    cb1[3] = float4(unity_ShadowSplitSpheres[3].x, unity_ShadowSplitSpheres[3].y, unity_ShadowSplitSpheres[3].z, unity_ShadowSplitSpheres[3].w);
    cb1[4] = float4(unity_ShadowSplitSqRadii.x, unity_ShadowSplitSqRadii.y, unity_ShadowSplitSqRadii.z, unity_ShadowSplitSqRadii.w);
    cb1[5] = float4(unity_LightShadowBias.x, unity_LightShadowBias.y, unity_LightShadowBias.z, unity_LightShadowBias.w);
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
    r0.xyzw = float4((cb3[20].x * r0.w + r1.x), (cb3[20].y * r0.w + r1.y), (cb3[20].z * r0.w + r1.z), (cb3[20].w * r0.w + r1.w));
    r1.x = (cb1[5].x / r0.w);
    r1.x = min(r1.x, 0.0);
    r1.x = max(r1.x, -1.0);
    r0.z = (r0.z + r1.x);
    r1.x = min(r0.w, r0.z);
    o.f_SV_Position.xyw = float3(r0.x, r0.y, r0.w);
    r0.x = (-(r0.z) + r1.x);
    o.f_SV_Position.z = (cb1[5].y * r0.x + r0.z);
    o.f_TEXCOORD3.xy = float2((v.a2.x * cb0[2].x + cb0[2].z), (v.a2.y * cb0[2].y + cb0[2].w));
    o.f_TEXCOORD3.zw = float2((v.a2.x * cb0[3].x + cb0[3].z), (v.a2.y * cb0[3].y + cb0[3].w));
    r0.x = (-(cb0[4].x) * cb0[4].z + 1.0);
    r0.x = (-(cb0[4].y) * cb0[4].z + r0.x);
    o.f_TEXCOORD2.x = (r0.x * 0.5);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (r0.w + -(i.f_TEXCOORD2.x));
    r0.x = asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.x) != 0u) discard;
    o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
	}
}

CustomEditor "TMPro.EditorUtilities.TMP_SDFShaderGUI"
}
