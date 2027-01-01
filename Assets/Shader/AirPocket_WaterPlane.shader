Shader "AirPocket_WaterPlane"
{
    Properties
{
		_Smoothness ("Smoothness", Range(0, 1)) = 0.7
		_FoamTexture ("FoamTexture", 2D) = "white" {}
		_WarpTexture ("WarpTexture", 2D) = "white" {}
		_Warp_Distance ("Warp_Distance", Range(0, 2)) = 1
		_Warp_Intensity ("Warp_Intensity", Range(0, 1)) = 0
		_Warp_Tiling ("Warp_Tiling", Range(0, 5)) = 1
		_Normal ("Normal", 2D) = "white" {}
		_NormalTiling ("NormalTiling", Range(0, 1)) = 1
		_NormalStrength ("NormalStrength", Range(0, 1)) = 0
		_Color ("Color", Vector) = (0.263261,0.6072127,0.6415094,0)
		_FresnelColor ("FresnelColor", Vector) = (0.263261,0.6072127,0.6415094,0)
		_FoamColor ("FoamColor", Vector) = (1,1,1,0)
		_Emission ("Emission", Vector) = (0,0,0,0)
		_EmissionAmount ("EmissionAmount", Float) = 0
		_FresnelPower ("FresnelPower", Float) = 2
		_FresnelScale ("FresnelScale", Float) = 1.5
		_FoamDistance ("FoamDistance", Float) = 1
		_FoamTiling ("FoamTiling", Float) = 1
		_FoamHardness ("FoamHardness", Float) = 0
		_FoamStrength ("FoamStrength", Range(0, 1)) = 1
		_ElectricityColor ("ElectricityColor", Vector) = (0,0,0,0)
		_ElectricityTiling ("ElectricityTiling", Float) = 1
		_ElectricityEmissionAmount ("ElectricityEmissionAmount", Float) = 3
		_ElectricityTexture ("ElectricityTexture", 2D) = "white" {}
		_ElectricityAmount ("ElectricityAmount", Range(0, 1)) = 0
		_WorldPosition0_UV1 ("WorldPosition0_UV1", Range(0, 1)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "IsEmissive" = "true" "QUEUE" = "Transparent" "RenderType" = "Opaque" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
			ZWrite Off
			ZTest LEqual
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
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_TEXCOORD7 : TEXCOORD7;
    float4 f_TEXCOORD8 : TEXCOORD8;
};
float4 _texcoord_ST;
float4 _LightColor0;
float _NormalStrength;
float _Warp_Distance;
float _WorldPosition0_UV1;
float _NormalTiling;
float _Warp_Tiling;
float _Warp_Intensity;
float4 _Color;
float4 _FresnelColor;
float _FresnelScale;
float _FresnelPower;
float4 _FoamColor;
float _FoamDistance;
float _FoamTiling;
float _FoamHardness;
float _FoamStrength;
float4 _ElectricityColor;
float _ElectricityEmissionAmount;
float _ElectricityTiling;
float _ElectricityAmount;
float4 _Emission;
float _EmissionAmount;
float _Smoothness;
#if !UNITY_LIGHT_PROBE_PROXY_VOLUME
float4 unity_ProbeVolumeParams;
#endif
float4x4 unity_ProbeVolumeWorldToObject;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
Texture2D _WarpTexture;
SamplerState sampler__WarpTexture;
Texture2D _Normal;
SamplerState sampler__Normal;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _FoamTexture;
SamplerState sampler__FoamTexture;
Texture2D _ElectricityTexture;
SamplerState sampler__ElectricityTexture;
Texture3D unity_ProbeVolumeSH;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[17];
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
    cb0[16] = float4(_texcoord_ST.x, _texcoord_ST.y, _texcoord_ST.z, _texcoord_ST.w);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[10];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
    cb2[8] = float4(unity_LODFade.x, unity_LODFade.y, unity_LODFade.z, unity_LODFade.w);
    cb2[9] = float4(unity_WorldTransformParams.x, unity_WorldTransformParams.y, unity_WorldTransformParams.z, unity_WorldTransformParams.w);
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
    r0.xyz = float3((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z));
    r2.xyzw = float4((r1.y * cb3[18].x), (r1.y * cb3[18].y), (r1.y * cb3[18].z), (r1.y * cb3[18].w));
    r2.xyzw = float4((cb3[17].x * r1.x + r2.x), (cb3[17].y * r1.x + r2.y), (cb3[17].z * r1.x + r2.z), (cb3[17].w * r1.x + r2.w));
    r2.xyzw = float4((cb3[19].x * r1.z + r2.x), (cb3[19].y * r1.z + r2.y), (cb3[19].z * r1.z + r2.z), (cb3[19].w * r1.z + r2.w));
    r1.xyzw = float4((cb3[20].x * r1.w + r2.x), (cb3[20].y * r1.w + r2.y), (cb3[20].z * r1.w + r2.z), (cb3[20].w * r1.w + r2.w));
    o.f_SV_Position.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    o.f_TEXCOORD0.xy = float2((v.a3.x * cb0[16].x + cb0[16].z), (v.a3.y * cb0[16].y + cb0[16].w));
    o.f_TEXCOORD1.w = r0.x;
    r2.y = ((v.a2.x * cb2[4].x) + (v.a2.y * cb2[4].y) + (v.a2.z * cb2[4].z));
    r2.z = ((v.a2.x * cb2[5].x) + (v.a2.y * cb2[5].y) + (v.a2.z * cb2[5].z));
    r2.x = ((v.a2.x * cb2[6].x) + (v.a2.y * cb2[6].y) + (v.a2.z * cb2[6].z));
    r0.x = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.x = rsqrt(r0.x);
    r2.xyz = float3((r0.x * r2.x), (r0.x * r2.y), (r0.x * r2.z));
    r3.xyz = float3((v.a1.y * cb2[1].y), (v.a1.y * cb2[1].z), (v.a1.y * cb2[1].x));
    r3.xyz = float3((cb2[0].y * v.a1.x + r3.x), (cb2[0].z * v.a1.x + r3.y), (cb2[0].x * v.a1.x + r3.z));
    r3.xyz = float3((cb2[2].y * v.a1.z + r3.x), (cb2[2].z * v.a1.z + r3.y), (cb2[2].x * v.a1.z + r3.z));
    r0.x = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r0.x = rsqrt(r0.x);
    r3.xyz = float3((r0.x * r3.x), (r0.x * r3.y), (r0.x * r3.z));
    r4.xyz = float3((r2.x * r3.x), (r2.y * r3.y), (r2.z * r3.z));
    r4.xyz = float3((r2.z * r3.y + -(r4.x)), (r2.x * r3.z + -(r4.y)), (r2.y * r3.x + -(r4.z)));
    r0.x = (v.a1.w * cb2[9].w);
    r4.xyz = float3((r0.x * r4.x), (r0.x * r4.y), (r0.x * r4.z));
    o.f_TEXCOORD1.y = r4.x;
    o.f_TEXCOORD1.x = r3.z;
    o.f_TEXCOORD1.z = r2.y;
    o.f_TEXCOORD2.x = r3.x;
    o.f_TEXCOORD3.x = r3.y;
    o.f_TEXCOORD2.z = r2.z;
    o.f_TEXCOORD3.z = r2.x;
    o.f_TEXCOORD2.w = r0.y;
    o.f_TEXCOORD3.w = r0.z;
    o.f_TEXCOORD2.y = r4.y;
    o.f_TEXCOORD3.y = r4.z;
    r0.x = (r1.y * cb1[5].x);
    r0.w = (r0.x * 0.5);
    r0.xz = float2((r1.x * 0.5), (r1.w * 0.5));
    o.f_TEXCOORD4.zw = float2(r1.z, r1.w);
    o.f_TEXCOORD4.xy = float2((r0.z + r0.x), (r0.z + r0.w));
    o.f_TEXCOORD7.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    o.f_TEXCOORD8.xyzw = float4(0.0, 0.0, 0.0, 0.0);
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
    float4 cb0[16];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_NormalStrength, _Warp_Distance, _WorldPosition0_UV1, _NormalTiling);
    cb0[5] = float4(_Warp_Tiling, _Warp_Intensity, 0.0, 0.0);
    cb0[6] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
    cb0[7] = float4(_FresnelColor.x, _FresnelColor.y, _FresnelColor.z, _FresnelColor.w);
    cb0[8] = float4(_FresnelScale, _FresnelPower, 0.0, 0.0);
    cb0[9] = float4(_FoamColor.x, _FoamColor.y, _FoamColor.z, _FoamColor.w);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_FoamDistance, _FoamTiling, _FoamHardness, _FoamStrength);
    cb0[12] = float4(_ElectricityColor.x, _ElectricityColor.y, _ElectricityColor.z, _ElectricityColor.w);
    cb0[13] = float4(_ElectricityEmissionAmount, _ElectricityTiling, _ElectricityAmount, 0.0);
    cb0[14] = float4(_Emission.x, _Emission.y, _Emission.z, _Emission.w);
    cb0[15] = float4(_EmissionAmount, _Smoothness, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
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
    r0.x = i.f_TEXCOORD1.w;
    r0.y = i.f_TEXCOORD2.w;
    r0.z = i.f_TEXCOORD3.w;
    r1.xyz = float3((-(r0.x) + cb1[4].x), (-(r0.y) + cb1[4].y), (-(r0.z) + cb1[4].z));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.w = rsqrt(r0.w);
    r2.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    r3.xyzw = float4((-(r0.x) + i.f_TEXCOORD0.x), (-(r0.z) + i.f_TEXCOORD0.y), (-(r0.x) + i.f_TEXCOORD0.x), (-(r0.z) + i.f_TEXCOORD0.y));
    r4.x = (cb0[4].z * r3.x + i.f_TEXCOORD1.w);
    r4.y = (cb0[4].z * r3.y + i.f_TEXCOORD3.w);
    r3.xy = float2((r4.x * cb0[4].w), (r4.y * cb0[4].w));
    r1.w = (cb0[4].y * cb1[0].y);
    r4.xy = float2((r1.w * 0.4000000059604645 + r3.x), (r1.w * -0.6000000238418579 + r3.y));
    r4.xy = float2((r4.x * cb0[5].x), (r4.y * cb0[5].x));
    _smp = _WarpTexture.Sample(sampler__WarpTexture, float2(r4.x, r4.y));
    r1.w = _smp.x;
    r4.xy = float2((cb1[0].y * 0.04000000283122063), (cb1[0].y * 0.00800000037997961));
    r4.zw = float2((cb1[0].y * 0.05000000074505806 + r3.x), (cb1[0].y * 0.020000001415610313 + r3.y));
    r3.xy = float2((r3.x * 2.200000047683716 + r4.x), (r3.y * 2.200000047683716 + r4.y));
    r4.xy = float2((r1.w * cb0[5].y + r4.z), (r1.w * cb0[5].y + r4.w));
    _smp = _Normal.Sample(sampler__Normal, float2(r4.x, r4.y));
    r4.xyz = float3(_smp.x, _smp.y, _smp.w);
    r4.x = (r4.z * r4.x);
    r4.xy = float2((r4.x * 2.0 + -1.0), (r4.y * 2.0 + -1.0));
    r4.zw = float2((r4.x * cb0[4].x), (r4.y * cb0[4].x));
    r2.w = ((r4.z * r4.z) + (r4.w * r4.w));
    r2.w = min(r2.w, 1.0);
    r2.w = (-(r2.w) + 1.0);
    r2.w = sqrt(r2.w);
    r3.xy = float2((r1.w * cb0[5].y + r3.x), (r1.w * cb0[5].y + r3.y));
    _smp = _Normal.Sample(sampler__Normal, float2(r3.x, r3.y));
    r5.xyz = float3(_smp.x, _smp.y, _smp.w);
    r5.x = (r5.z * r5.x);
    r3.xy = float2((r5.x * 2.0 + -1.0), (r5.y * 2.0 + -1.0));
    r3.xy = float2((r3.x * cb0[4].x), (r3.y * cb0[4].x));
    r1.w = ((r3.x * r3.x) + (r3.y * r3.y));
    r1.w = min(r1.w, 1.0);
    r1.w = (-(r1.w) + 1.0);
    r1.w = sqrt(r1.w);
    r4.xy = float2((r4.x * cb0[4].x + r3.x), (r4.y * cb0[4].x + r3.y));
    r4.z = (r1.w * r2.w);
    r1.w = ((r4.x * r4.x) + (r4.y * r4.y) + (r4.z * r4.z));
    r1.w = rsqrt(r1.w);
    r4.xyz = float3((r1.w * r4.x), (r1.w * r4.y), (r1.w * r4.z));
    r5.x = ((i.f_TEXCOORD1.x * r4.x) + (i.f_TEXCOORD1.y * r4.y) + (i.f_TEXCOORD1.z * r4.z));
    r5.y = ((i.f_TEXCOORD2.x * r4.x) + (i.f_TEXCOORD2.y * r4.y) + (i.f_TEXCOORD2.z * r4.z));
    r5.z = ((i.f_TEXCOORD3.x * r4.x) + (i.f_TEXCOORD3.y * r4.y) + (i.f_TEXCOORD3.z * r4.z));
    r1.w = ((r5.x * r2.x) + (r5.y * r2.y) + (r5.z * r2.z));
    r1.w = (-(r1.w) + 1.0);
    r1.w = log2(r1.w);
    r1.w = (r1.w * cb0[8].y);
    r1.w = exp2(r1.w);
    r1.w = (r1.w * cb0[8].x);
    r4.xyz = float3((-(cb0[6].x) + cb0[7].x), (-(cb0[6].y) + cb0[7].y), (-(cb0[6].z) + cb0[7].z));
    r4.xyz = float3((r1.w * r4.x + cb0[6].x), (r1.w * r4.y + cb0[6].y), (r1.w * r4.z + cb0[6].z));
    r2.w = (i.f_TEXCOORD4.w + 9.999999960041972e-12);
    r6.xyz = float3((i.f_TEXCOORD4.z / r2.w), (i.f_TEXCOORD4.x / r2.w), (i.f_TEXCOORD4.y / r2.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r6.y, r6.z));
    r2.w = _smp.x;
    r2.w = (cb1[7].z * r2.w + cb1[7].w);
    r2.w = (1.0 / r2.w);
    r3.x = (cb1[7].z * r6.x + cb1[7].w);
    r3.x = (1.0 / r3.x);
    r2.w = (r2.w + -(r3.x));
    r2.w = (r2.w / cb0[11].x);
    r2.w = min(abs(r2.w), 1.0);
    r3.xy = float2((cb0[4].z * r3.z + r0.x), (cb0[4].z * r3.w + r0.z));
    r6.xyz = float3((cb1[0].y * 0.20000000298023224), (cb1[0].y * 0.30000001192092896), (cb1[0].y * 5.0));
    r3.xy = float2((r3.x * cb0[11].y + r6.x), (r3.y * cb0[11].y + r6.y));
    r3.zw = float2((-(r2.w) + 1.0), (-(r2.w) + 0.5));
    _smp = _FoamTexture.Sample(sampler__FoamTexture, float2(r3.x, r3.y));
    r3.xy = float2(_smp.x, _smp.w);
    r2.w = ((2.0 * r3.x) + (-0.5 * r3.y));
    r3.x = asfloat((((0.5) < (r3.z)) ? 0xFFFFFFFFu : 0u));
    r3.yz = float2((r3.z * 2.0 + r2.w), (r3.w * 2.0 + r2.w));
    r2.w = (r3.y + -1.0);
    r2.w = saturate(((asuint(r3.x) != 0u) ? r2.w : r3.z));
    r2.w = saturate((r2.w * cb0[11].z));
    r3.x = (r2.w * cb0[11].w);
    r3.yzw = float3((-(r4.x) + cb0[9].x), (-(r4.y) + cb0[9].y), (-(r4.z) + cb0[9].z));
    r3.xyz = float3((r3.x * r3.y + r4.x), (r3.x * r3.z + r4.y), (r3.x * r3.w + r4.z));
    r4.xy = float2((i.f_TEXCOORD0.x * 2.0 + -1.0), (i.f_TEXCOORD0.y * 2.0 + -1.0));
    r4.xy = float2((r4.x * r4.x), (r4.y * r4.y));
    r3.w = (r4.y + r4.x);
    r4.x = (cb0[13].z * 0.5);
    r3.w = (r3.w * r3.w + r4.x);
    r3.w = (r3.w * cb0[13].z);
    r3.w = (r3.w * 5.0);
    r3.w = (r3.w * r3.w);
    r3.w = saturate((r3.w * r3.w));
    r1.w = saturate((r2.w * cb0[11].w + r1.w));
    r4.xyz = float3((cb0[12].x * cb0[13].x), (cb0[12].y * cb0[13].x), (cb0[12].z * cb0[13].x));
    r4.w = ceil(r6.z);
    r4.w = (r4.w * 0.30000001192092896);
    r6.xy = float2((r0.x * cb0[13].y + r4.w), (r0.z * cb0[13].y + r4.w));
    _smp = _ElectricityTexture.Sample(sampler__ElectricityTexture, float2(r6.x, r6.y));
    r4.w = _smp.x;
    r2.w = (r2.w * cb0[11].w + r4.w);
    r4.xyz = float3((r2.w * r4.x), (r2.w * r4.y), (r2.w * r4.z));
    r6.xyz = float3((cb0[14].x * cb0[15].x), (cb0[14].y * cb0[15].x), (cb0[14].z * cb0[15].x));
    r6.xyz = float3((r1.w * r6.x), (r1.w * r6.y), (r1.w * r6.z));
    r4.xyz = float3((r4.x * r3.w + r6.x), (r4.y * r3.w + r6.y), (r4.z * r3.w + r6.z));
    r1.w = asfloat((((cb4[0].x) == (1.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        r1.w = asfloat((((cb4[0].y) == (1.0)) ? 0xFFFFFFFFu : 0u));
        r6.xyz = float3((i.f_TEXCOORD2.w * cb4[2].x), (i.f_TEXCOORD2.w * cb4[2].y), (i.f_TEXCOORD2.w * cb4[2].z));
        r6.xyz = float3((cb4[1].x * i.f_TEXCOORD1.w + r6.x), (cb4[1].y * i.f_TEXCOORD1.w + r6.y), (cb4[1].z * i.f_TEXCOORD1.w + r6.z));
        r6.xyz = float3((cb4[3].x * i.f_TEXCOORD3.w + r6.x), (cb4[3].y * i.f_TEXCOORD3.w + r6.y), (cb4[3].z * i.f_TEXCOORD3.w + r6.z));
        r6.xyz = float3((r6.x + cb4[4].x), (r6.y + cb4[4].y), (r6.z + cb4[4].z));
        r6.xyz = float3(((asuint(r1.w) != 0u) ? r6.x : r0.x), ((asuint(r1.w) != 0u) ? r6.y : r0.y), ((asuint(r1.w) != 0u) ? r6.z : r0.z));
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
    r2.w = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
    r2.w = rsqrt(r2.w);
    r5.xyz = float3((r2.w * r5.x), (r2.w * r5.y), (r2.w * r5.z));
    r2.w = (-(cb0[15].y) + 1.0);
    r3.w = ((-(r2.x) * r5.x) + (-(r2.y) * r5.y) + (-(r2.z) * r5.z));
    r3.w = (r3.w + r3.w);
    r6.xyz = float3((r5.x * -(r3.w) + -(r2.x)), (r5.y * -(r3.w) + -(r2.y)), (r5.z * -(r3.w) + -(r2.z)));
    r7.xyz = float3((r1.w * cb0[2].x), (r1.w * cb0[2].y), (r1.w * cb0[2].z));
    r1.w = asfloat((((0.0) < (cb3[2].w)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        r1.w = ((r6.x * r6.x) + (r6.y * r6.y) + (r6.z * r6.z));
        r1.w = rsqrt(r1.w);
        r8.xyz = float3((r1.w * r6.x), (r1.w * r6.y), (r1.w * r6.z));
        r9.xyz = float3((-(r0.x) + cb3[0].x), (-(r0.y) + cb3[0].y), (-(r0.z) + cb3[0].z));
        r9.xyz = float3((r9.x / r8.x), (r9.y / r8.y), (r9.z / r8.z));
        r10.xyz = float3((-(r0.x) + cb3[1].x), (-(r0.y) + cb3[1].y), (-(r0.z) + cb3[1].z));
        r10.xyz = float3((r10.x / r8.x), (r10.y / r8.y), (r10.z / r8.z));
        r11.xyz = float3(asfloat((((0.0) < (r8.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r8.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r8.z)) ? 0xFFFFFFFFu : 0u)));
        r9.xyz = float3(((asuint(r11.x) != 0u) ? r9.x : r10.x), ((asuint(r11.y) != 0u) ? r9.y : r10.y), ((asuint(r11.z) != 0u) ? r9.z : r10.z));
        r1.w = min(r9.y, r9.x);
        r1.w = min(r9.z, r1.w);
        r9.xyz = float3((r0.x + -(cb3[2].x)), (r0.y + -(cb3[2].y)), (r0.z + -(cb3[2].z)));
        r8.xyz = float3((r8.x * r1.w + r9.x), (r8.y * r1.w + r9.y), (r8.z * r1.w + r9.z));
    } else {
        r8.xyz = float3(r6.x, r6.y, r6.z);
    }
    r1.w = (-(r2.w) * 0.699999988079071 + 1.7000000476837158);
    r1.w = (r1.w * r2.w);
    r1.w = (r1.w * 6.0);
    _smp = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, float3(r8.x, r8.y, r8.z), r1.w);
    r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r3.w = (r8.w + -1.0);
    r3.w = (cb3[3].w * r3.w + 1.0);
    r3.w = log2(r3.w);
    r3.w = (r3.w * cb3[3].y);
    r3.w = exp2(r3.w);
    r3.w = (r3.w * cb3[3].x);
    r9.xyz = float3((r8.x * r3.w), (r8.y * r3.w), (r8.z * r3.w));
    r4.w = asfloat((((cb3[1].w) < (0.9999899864196777)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r4.w) != 0u) {
        r4.w = asfloat((((0.0) < (cb3[6].w)) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.w) != 0u) {
            r4.w = ((r6.x * r6.x) + (r6.y * r6.y) + (r6.z * r6.z));
            r4.w = rsqrt(r4.w);
            r10.xyz = float3((r4.w * r6.x), (r4.w * r6.y), (r4.w * r6.z));
            r11.xyz = float3((-(r0.x) + cb3[4].x), (-(r0.y) + cb3[4].y), (-(r0.z) + cb3[4].z));
            r11.xyz = float3((r11.x / r10.x), (r11.y / r10.y), (r11.z / r10.z));
            r12.xyz = float3((-(r0.x) + cb3[5].x), (-(r0.y) + cb3[5].y), (-(r0.z) + cb3[5].z));
            r12.xyz = float3((r12.x / r10.x), (r12.y / r10.y), (r12.z / r10.z));
            r13.xyz = float3(asfloat((((0.0) < (r10.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r10.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r10.z)) ? 0xFFFFFFFFu : 0u)));
            r11.xyz = float3(((asuint(r13.x) != 0u) ? r11.x : r12.x), ((asuint(r13.y) != 0u) ? r11.y : r12.y), ((asuint(r13.z) != 0u) ? r11.z : r12.z));
            r4.w = min(r11.y, r11.x);
            r4.w = min(r11.z, r4.w);
            r0.xyz = float3((r0.x + -(cb3[6].x)), (r0.y + -(cb3[6].y)), (r0.z + -(cb3[6].z)));
            r6.xyz = float3((r10.x * r4.w + r0.x), (r10.y * r4.w + r0.y), (r10.z * r4.w + r0.z));
        }
        _smp = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, float3(r6.x, r6.y, r6.z), r1.w);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.x = (r6.w + -1.0);
        r0.x = (cb3[7].w * r0.x + 1.0);
        r0.x = log2(r0.x);
        r0.x = (r0.x * cb3[7].y);
        r0.x = exp2(r0.x);
        r0.x = (r0.x * cb3[7].x);
        r0.xyz = float3((r6.x * r0.x), (r6.y * r0.x), (r6.z * r0.x));
        r6.xyz = float3((r3.w * r8.x + -(r0.x)), (r3.w * r8.y + -(r0.y)), (r3.w * r8.z + -(r0.z)));
        r9.xyz = float3((cb3[1].w * r6.x + r0.x), (cb3[1].w * r6.y + r0.y), (cb3[1].w * r6.z + r0.z));
    }
    r0.xyz = float3((r3.x * 0.9599999785423279), (r3.y * 0.9599999785423279), (r3.z * 0.9599999785423279));
    r1.xyz = float3((r1.x * r0.w + cb2[0].x), (r1.y * r0.w + cb2[0].y), (r1.z * r0.w + cb2[0].z));
    r0.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = rsqrt(r0.w);
    r1.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    r0.w = ((r5.x * r2.x) + (r5.y * r2.y) + (r5.z * r2.z));
    r1.w = saturate(((r5.x * cb2[0].x) + (r5.y * cb2[0].y) + (r5.z * cb2[0].z)));
    r2.x = saturate(((r5.x * r1.x) + (r5.y * r1.y) + (r5.z * r1.z)));
    r1.x = saturate(((cb2[0].x * r1.x) + (cb2[0].y * r1.y) + (cb2[0].z * r1.z)));
    r1.y = (r1.x * r1.x);
    r1.y = ((r1.y * r2.w) + (r1.y * r2.w));
    r1.y = (r1.y + -0.5);
    r1.z = (-(r1.w) + 1.0);
    r2.y = (r1.z * r1.z);
    r2.y = (r2.y * r2.y);
    r1.z = (r1.z * r2.y);
    r1.z = (r1.y * r1.z + 1.0);
    r2.y = (-abs(r0.w) + 1.0);
    r2.z = (r2.y * r2.y);
    r2.z = (r2.z * r2.z);
    r2.y = (r2.y * r2.z);
    r1.y = (r1.y * r2.y + 1.0);
    r1.y = (r1.y * r1.z);
    r1.y = (r1.w * r1.y);
    r1.z = (r2.w * r2.w);
    r1.z = max(r1.z, 0.0020000000949949026);
    r2.z = (-(r1.z) + 1.0);
    r2.w = (abs(r0.w) * r2.z + r1.z);
    r2.z = (r1.w * r2.z + r1.z);
    r0.w = (abs(r0.w) * r2.z);
    r0.w = (r1.w * r2.w + r0.w);
    r0.w = (r0.w + 9.999999747378752e-06);
    r0.w = (0.5 / r0.w);
    r2.z = (r1.z * r1.z);
    r2.w = (r2.x * r2.z + -(r2.x));
    r2.x = (r2.w * r2.x + 1.0);
    r2.z = (r2.z * 0.31830987334251404);
    r2.x = (r2.x * r2.x + 1.0000000116860974e-07);
    r2.x = (r2.z / r2.x);
    r0.w = (r0.w * r2.x);
    r0.w = (r0.w * 3.1415927410125732);
    r0.w = (r1.w * r0.w);
    r0.w = max(r0.w, 0.0);
    r1.z = (r1.z * r1.z + 1.0);
    r1.z = (1.0 / r1.z);
    r1.w = saturate((cb0[15].y + 0.04000002145767212));
    r2.xzw = float3((r1.y * r7.x), (r1.y * r7.y), (r1.y * r7.z));
    r3.xyz = float3((r7.x * r0.w), (r7.y * r0.w), (r7.z * r0.w));
    r0.w = (-(r1.x) + 1.0);
    r1.x = (r0.w * r0.w);
    r1.x = (r1.x * r1.x);
    r0.w = (r0.w * r1.x);
    r0.w = (r0.w * 0.9599999785423279 + 0.03999999910593033);
    r3.xyz = float3((r0.w * r3.x), (r0.w * r3.y), (r0.w * r3.z));
    r0.xyz = float3((r0.x * r2.x + r3.x), (r0.y * r2.z + r3.y), (r0.z * r2.w + r3.z));
    r1.xyz = float3((r9.x * r1.z), (r9.y * r1.z), (r9.z * r1.z));
    r0.w = (r1.w + -0.03999999910593033);
    r0.w = (r2.y * r0.w + 0.03999999910593033);
    r0.xyz = float3((r1.x * r0.w + r0.x), (r1.y * r0.w + r0.y), (r1.z * r0.w + r0.z));
    o0.xyz = float3((r4.x + r0.x), (r4.y + r0.y), (r4.z + r0.z));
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
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_TEXCOORD5 : TEXCOORD5;
    float4 f_TEXCOORD6 : TEXCOORD6;
    float4 f_TEXCOORD7 : TEXCOORD7;
};
float4x4 unity_WorldToLight;
float4 _texcoord_ST;
float4 _LightColor0;
float _NormalStrength;
float _Warp_Distance;
float _WorldPosition0_UV1;
float _NormalTiling;
float _Warp_Tiling;
float _Warp_Intensity;
float4 _Color;
float4 _FresnelColor;
float _FresnelScale;
float _FresnelPower;
float4 _FoamColor;
float _FoamDistance;
float _FoamTiling;
float _FoamHardness;
float _FoamStrength;
float _Smoothness;
#if !UNITY_LIGHT_PROBE_PROXY_VOLUME
float4 unity_ProbeVolumeParams;
#endif
float4x4 unity_ProbeVolumeWorldToObject;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
Texture2D _WarpTexture;
SamplerState sampler__WarpTexture;
Texture2D _Normal;
SamplerState sampler__Normal;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _FoamTexture;
SamplerState sampler__FoamTexture;
Texture3D unity_ProbeVolumeSH;
SamplerState sampler_unity_ProbeVolumeSH;
Texture2D _LightTexture0;
SamplerState sampler__LightTexture0;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[21];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
    cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
    cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
    cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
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
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(_texcoord_ST.x, _texcoord_ST.y, _texcoord_ST.z, _texcoord_ST.w);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[10];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
    cb2[8] = float4(unity_LODFade.x, unity_LODFade.y, unity_LODFade.z, unity_LODFade.w);
    cb2[9] = float4(unity_WorldTransformParams.x, unity_WorldTransformParams.y, unity_WorldTransformParams.z, unity_WorldTransformParams.w);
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
    r2.xyzw = float4((r1.y * cb3[18].x), (r1.y * cb3[18].y), (r1.y * cb3[18].z), (r1.y * cb3[18].w));
    r2.xyzw = float4((cb3[17].x * r1.x + r2.x), (cb3[17].y * r1.x + r2.y), (cb3[17].z * r1.x + r2.z), (cb3[17].w * r1.x + r2.w));
    r2.xyzw = float4((cb3[19].x * r1.z + r2.x), (cb3[19].y * r1.z + r2.y), (cb3[19].z * r1.z + r2.z), (cb3[19].w * r1.z + r2.w));
    r1.xyzw = float4((cb3[20].x * r1.w + r2.x), (cb3[20].y * r1.w + r2.y), (cb3[20].z * r1.w + r2.z), (cb3[20].w * r1.w + r2.w));
    o.f_SV_Position.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    o.f_TEXCOORD0.xy = float2((v.a3.x * cb0[20].x + cb0[20].z), (v.a3.y * cb0[20].y + cb0[20].w));
    r2.y = ((v.a2.x * cb2[4].x) + (v.a2.y * cb2[4].y) + (v.a2.z * cb2[4].z));
    r2.z = ((v.a2.x * cb2[5].x) + (v.a2.y * cb2[5].y) + (v.a2.z * cb2[5].z));
    r2.x = ((v.a2.x * cb2[6].x) + (v.a2.y * cb2[6].y) + (v.a2.z * cb2[6].z));
    r2.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r2.w = rsqrt(r2.w);
    r2.xyz = float3((r2.w * r2.x), (r2.w * r2.y), (r2.w * r2.z));
    r3.xyz = float3((v.a1.y * cb2[1].y), (v.a1.y * cb2[1].z), (v.a1.y * cb2[1].x));
    r3.xyz = float3((cb2[0].y * v.a1.x + r3.x), (cb2[0].z * v.a1.x + r3.y), (cb2[0].x * v.a1.x + r3.z));
    r3.xyz = float3((cb2[2].y * v.a1.z + r3.x), (cb2[2].z * v.a1.z + r3.y), (cb2[2].x * v.a1.z + r3.z));
    r2.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r2.w = rsqrt(r2.w);
    r3.xyz = float3((r2.w * r3.x), (r2.w * r3.y), (r2.w * r3.z));
    r4.xyz = float3((r2.x * r3.x), (r2.y * r3.y), (r2.z * r3.z));
    r4.xyz = float3((r2.z * r3.y + -(r4.x)), (r2.x * r3.z + -(r4.y)), (r2.y * r3.x + -(r4.z)));
    r2.w = (v.a1.w * cb2[9].w);
    r4.xyz = float3((r2.w * r4.x), (r2.w * r4.y), (r2.w * r4.z));
    o.f_TEXCOORD1.y = r4.x;
    o.f_TEXCOORD1.x = r3.z;
    o.f_TEXCOORD1.z = r2.y;
    o.f_TEXCOORD2.x = r3.x;
    o.f_TEXCOORD3.x = r3.y;
    o.f_TEXCOORD2.z = r2.z;
    o.f_TEXCOORD3.z = r2.x;
    o.f_TEXCOORD2.y = r4.y;
    o.f_TEXCOORD3.y = r4.z;
    o.f_TEXCOORD4.xyz = float3((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z));
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r1.y = (r1.y * cb1[5].x);
    r2.xzw = float3((r1.x * 0.5), (r1.w * 0.5), (r1.y * 0.5));
    o.f_TEXCOORD5.zw = float2(r1.z, r1.w);
    o.f_TEXCOORD5.xy = float2((r2.z + r2.x), (r2.z + r2.w));
    r1.xyz = float3((r0.y * cb0[3].x), (r0.y * cb0[3].y), (r0.y * cb0[3].z));
    r1.xyz = float3((cb0[2].x * r0.x + r1.x), (cb0[2].y * r0.x + r1.y), (cb0[2].z * r0.x + r1.z));
    r0.xyz = float3((cb0[4].x * r0.z + r1.x), (cb0[4].y * r0.z + r1.y), (cb0[4].z * r0.z + r1.z));
    o.f_TEXCOORD6.xyz = float3((cb0[5].x * r0.w + r0.x), (cb0[5].y * r0.w + r0.y), (cb0[5].z * r0.w + r0.z));
    o.f_TEXCOORD7.xyzw = float4(0.0, 0.0, 0.0, 0.0);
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
    float4 cb0[20];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
    cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
    cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
    cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
    cb0[6] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(_NormalStrength, _Warp_Distance, _WorldPosition0_UV1, _NormalTiling);
    cb0[9] = float4(_Warp_Tiling, _Warp_Intensity, 0.0, 0.0);
    cb0[10] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
    cb0[11] = float4(_FresnelColor.x, _FresnelColor.y, _FresnelColor.z, _FresnelColor.w);
    cb0[12] = float4(_FresnelScale, _FresnelPower, 0.0, 0.0);
    cb0[13] = float4(_FoamColor.x, _FoamColor.y, _FoamColor.z, _FoamColor.w);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(_FoamDistance, _FoamTiling, _FoamHardness, _FoamStrength);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, _Smoothness, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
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
    r0.xyz = float3((-(i.f_TEXCOORD4.x) + cb2[0].x), (-(i.f_TEXCOORD4.y) + cb2[0].y), (-(i.f_TEXCOORD4.z) + cb2[0].z));
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.w = rsqrt(r0.w);
    r1.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r2.xyz = float3((-(i.f_TEXCOORD4.x) + cb1[4].x), (-(i.f_TEXCOORD4.y) + cb1[4].y), (-(i.f_TEXCOORD4.z) + cb1[4].z));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.w = rsqrt(r1.w);
    r2.xyz = float3((r1.w * r2.x), (r1.w * r2.y), (r1.w * r2.z));
    r3.xyzw = float4((i.f_TEXCOORD0.x + -(i.f_TEXCOORD4.x)), (i.f_TEXCOORD0.y + -(i.f_TEXCOORD4.z)), (i.f_TEXCOORD0.x + -(i.f_TEXCOORD4.x)), (i.f_TEXCOORD0.y + -(i.f_TEXCOORD4.z)));
    r3.xyzw = float4((cb0[8].z * r3.x + i.f_TEXCOORD4.x), (cb0[8].z * r3.y + i.f_TEXCOORD4.z), (cb0[8].z * r3.z + i.f_TEXCOORD4.x), (cb0[8].z * r3.w + i.f_TEXCOORD4.z));
    r3.xy = float2((r3.x * cb0[8].w), (r3.y * cb0[8].w));
    r1.w = (cb0[8].y * cb1[0].y);
    r4.xy = float2((r1.w * 0.4000000059604645 + r3.x), (r1.w * -0.6000000238418579 + r3.y));
    r4.xy = float2((r4.x * cb0[9].x), (r4.y * cb0[9].x));
    _smp = _WarpTexture.Sample(sampler__WarpTexture, float2(r4.x, r4.y));
    r1.w = _smp.x;
    r4.xy = float2((cb1[0].y * 0.04000000283122063), (cb1[0].y * 0.00800000037997961));
    r4.zw = float2((cb1[0].y * 0.05000000074505806 + r3.x), (cb1[0].y * 0.020000001415610313 + r3.y));
    r3.xy = float2((r3.x * 2.200000047683716 + r4.x), (r3.y * 2.200000047683716 + r4.y));
    r4.xy = float2((r1.w * cb0[9].y + r4.z), (r1.w * cb0[9].y + r4.w));
    _smp = _Normal.Sample(sampler__Normal, float2(r4.x, r4.y));
    r4.xyz = float3(_smp.x, _smp.y, _smp.w);
    r4.x = (r4.z * r4.x);
    r4.xy = float2((r4.x * 2.0 + -1.0), (r4.y * 2.0 + -1.0));
    r4.zw = float2((r4.x * cb0[8].x), (r4.y * cb0[8].x));
    r2.w = ((r4.z * r4.z) + (r4.w * r4.w));
    r2.w = min(r2.w, 1.0);
    r2.w = (-(r2.w) + 1.0);
    r2.w = sqrt(r2.w);
    r3.xy = float2((r1.w * cb0[9].y + r3.x), (r1.w * cb0[9].y + r3.y));
    _smp = _Normal.Sample(sampler__Normal, float2(r3.x, r3.y));
    r5.xyz = float3(_smp.x, _smp.y, _smp.w);
    r5.x = (r5.z * r5.x);
    r3.xy = float2((r5.x * 2.0 + -1.0), (r5.y * 2.0 + -1.0));
    r3.xy = float2((r3.x * cb0[8].x), (r3.y * cb0[8].x));
    r1.w = ((r3.x * r3.x) + (r3.y * r3.y));
    r1.w = min(r1.w, 1.0);
    r1.w = (-(r1.w) + 1.0);
    r1.w = sqrt(r1.w);
    r4.xy = float2((r4.x * cb0[8].x + r3.x), (r4.y * cb0[8].x + r3.y));
    r4.z = (r1.w * r2.w);
    r1.w = ((r4.x * r4.x) + (r4.y * r4.y) + (r4.z * r4.z));
    r1.w = rsqrt(r1.w);
    r4.xyz = float3((r1.w * r4.x), (r1.w * r4.y), (r1.w * r4.z));
    r5.x = ((i.f_TEXCOORD1.x * r4.x) + (i.f_TEXCOORD1.y * r4.y) + (i.f_TEXCOORD1.z * r4.z));
    r5.y = ((i.f_TEXCOORD2.x * r4.x) + (i.f_TEXCOORD2.y * r4.y) + (i.f_TEXCOORD2.z * r4.z));
    r5.z = ((i.f_TEXCOORD3.x * r4.x) + (i.f_TEXCOORD3.y * r4.y) + (i.f_TEXCOORD3.z * r4.z));
    r1.w = ((r5.x * r2.x) + (r5.y * r2.y) + (r5.z * r2.z));
    r1.w = (-(r1.w) + 1.0);
    r1.w = log2(r1.w);
    r1.w = (r1.w * cb0[12].y);
    r1.w = exp2(r1.w);
    r1.w = (r1.w * cb0[12].x);
    r4.xyz = float3((-(cb0[10].x) + cb0[11].x), (-(cb0[10].y) + cb0[11].y), (-(cb0[10].z) + cb0[11].z));
    r4.xyz = float3((r1.w * r4.x + cb0[10].x), (r1.w * r4.y + cb0[10].y), (r1.w * r4.z + cb0[10].z));
    r1.w = (i.f_TEXCOORD5.w + 9.999999960041972e-12);
    r6.xyz = float3((i.f_TEXCOORD5.z / r1.w), (i.f_TEXCOORD5.x / r1.w), (i.f_TEXCOORD5.y / r1.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r6.y, r6.z));
    r1.w = _smp.x;
    r1.w = (cb1[7].z * r1.w + cb1[7].w);
    r1.w = (1.0 / r1.w);
    r2.w = (cb1[7].z * r6.x + cb1[7].w);
    r2.w = (1.0 / r2.w);
    r1.w = (r1.w + -(r2.w));
    r1.w = (r1.w / cb0[15].x);
    r1.w = min(abs(r1.w), 1.0);
    r3.xy = float2((r3.z * cb0[15].y), (r3.w * cb0[15].y));
    r3.xy = float2((cb1[0].y * 0.20000000298023224 + r3.x), (cb1[0].y * 0.30000001192092896 + r3.y));
    r3.zw = float2((-(r1.w) + 1.0), (-(r1.w) + 0.5));
    _smp = _FoamTexture.Sample(sampler__FoamTexture, float2(r3.x, r3.y));
    r3.xy = float2(_smp.x, _smp.w);
    r1.w = ((2.0 * r3.x) + (-0.5 * r3.y));
    r2.w = asfloat((((0.5) < (r3.z)) ? 0xFFFFFFFFu : 0u));
    r3.xy = float2((r3.z * 2.0 + r1.w), (r3.w * 2.0 + r1.w));
    r1.w = (r3.x + -1.0);
    r1.w = saturate(((asuint(r2.w) != 0u) ? r1.w : r3.y));
    r1.w = saturate((r1.w * cb0[15].z));
    r1.w = (r1.w * cb0[15].w);
    r3.xyz = float3((-(r4.x) + cb0[13].x), (-(r4.y) + cb0[13].y), (-(r4.z) + cb0[13].z));
    r3.xyz = float3((r1.w * r3.x + r4.x), (r1.w * r3.y + r4.y), (r1.w * r3.z + r4.z));
    r4.xyz = float3((i.f_TEXCOORD4.y * cb0[3].x), (i.f_TEXCOORD4.y * cb0[3].y), (i.f_TEXCOORD4.y * cb0[3].z));
    r4.xyz = float3((cb0[2].x * i.f_TEXCOORD4.x + r4.x), (cb0[2].y * i.f_TEXCOORD4.x + r4.y), (cb0[2].z * i.f_TEXCOORD4.x + r4.z));
    r4.xyz = float3((cb0[4].x * i.f_TEXCOORD4.z + r4.x), (cb0[4].y * i.f_TEXCOORD4.z + r4.y), (cb0[4].z * i.f_TEXCOORD4.z + r4.z));
    r4.xyz = float3((r4.x + cb0[5].x), (r4.y + cb0[5].y), (r4.z + cb0[5].z));
    r1.w = asfloat((((cb3[0].x) == (1.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.w) != 0u) {
        r1.w = asfloat((((cb3[0].y) == (1.0)) ? 0xFFFFFFFFu : 0u));
        r6.xyz = float3((i.f_TEXCOORD4.y * cb3[2].x), (i.f_TEXCOORD4.y * cb3[2].y), (i.f_TEXCOORD4.y * cb3[2].z));
        r6.xyz = float3((cb3[1].x * i.f_TEXCOORD4.x + r6.x), (cb3[1].y * i.f_TEXCOORD4.x + r6.y), (cb3[1].z * i.f_TEXCOORD4.x + r6.z));
        r6.xyz = float3((cb3[3].x * i.f_TEXCOORD4.z + r6.x), (cb3[3].y * i.f_TEXCOORD4.z + r6.y), (cb3[3].z * i.f_TEXCOORD4.z + r6.z));
        r6.xyz = float3((r6.x + cb3[4].x), (r6.y + cb3[4].y), (r6.z + cb3[4].z));
        r6.xyz = float3(((asuint(r1.w) != 0u) ? r6.x : i.f_TEXCOORD4.x), ((asuint(r1.w) != 0u) ? r6.y : i.f_TEXCOORD4.y), ((asuint(r1.w) != 0u) ? r6.z : i.f_TEXCOORD4.z));
        r6.xyz = float3((r6.x + -(cb3[6].x)), (r6.y + -(cb3[6].y)), (r6.z + -(cb3[6].z)));
        r6.yzw = float3((r6.x * cb3[5].x), (r6.y * cb3[5].y), (r6.z * cb3[5].z));
        r1.w = (r6.y * 0.25 + 0.75);
        r2.w = (cb3[0].z * 0.5 + 0.75);
        r6.x = max(r1.w, r2.w);
        _smp = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, float3(r6.x, r6.z, r6.w));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    } else {
        r6.xyzw = float4(1.0, 1.0, 1.0, 1.0);
    }
    r1.w = saturate(((r6.x * cb2[46].x) + (r6.y * cb2[46].y) + (r6.z * cb2[46].z) + (r6.w * cb2[46].w)));
    r2.w = ((r4.x * r4.x) + (r4.y * r4.y) + (r4.z * r4.z));
    _smp = _LightTexture0.Sample(sampler__LightTexture0, float2(r2.w, r2.w));
    r2.w = _smp.x;
    r1.w = (r1.w * r2.w);
    r2.w = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
    r2.w = rsqrt(r2.w);
    r4.xyz = float3((r2.w * r5.x), (r2.w * r5.y), (r2.w * r5.z));
    r5.xyz = float3((r1.w * cb0[6].x), (r1.w * cb0[6].y), (r1.w * cb0[6].z));
    r3.xyz = float3((r3.x * 0.9599999785423279), (r3.y * 0.9599999785423279), (r3.z * 0.9599999785423279));
    r1.w = (-(cb0[19].y) + 1.0);
    r0.xyz = float3((r0.x * r0.w + r2.x), (r0.y * r0.w + r2.y), (r0.z * r0.w + r2.z));
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.w = max(r0.w, 0.0010000000474974513);
    r0.w = rsqrt(r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.w = ((r4.x * r2.x) + (r4.y * r2.y) + (r4.z * r2.z));
    r2.x = saturate(((r4.x * r1.x) + (r4.y * r1.y) + (r4.z * r1.z)));
    r2.y = saturate(((r4.x * r0.x) + (r4.y * r0.y) + (r4.z * r0.z)));
    r0.x = saturate(((r1.x * r0.x) + (r1.y * r0.y) + (r1.z * r0.z)));
    r0.y = (r0.x * r0.x);
    r0.y = ((r0.y * r1.w) + (r0.y * r1.w));
    r0.y = (r0.y + -0.5);
    r0.z = (-(r2.x) + 1.0);
    r1.x = (r0.z * r0.z);
    r1.x = (r1.x * r1.x);
    r0.z = (r0.z * r1.x);
    r0.z = (r0.y * r0.z + 1.0);
    r1.x = (-abs(r0.w) + 1.0);
    r1.y = (r1.x * r1.x);
    r1.y = (r1.y * r1.y);
    r1.x = (r1.x * r1.y);
    r0.y = (r0.y * r1.x + 1.0);
    r0.y = (r0.y * r0.z);
    r0.z = (r1.w * r1.w);
    r0.z = max(r0.z, 0.0020000000949949026);
    r1.x = (-(r0.z) + 1.0);
    r1.y = (abs(r0.w) * r1.x + r0.z);
    r1.x = (r2.x * r1.x + r0.z);
    r0.w = (abs(r0.w) * r1.x);
    r0.w = (r2.x * r1.y + r0.w);
    r0.w = (r0.w + 9.999999747378752e-06);
    r0.w = (0.5 / r0.w);
    r0.z = (r0.z * r0.z);
    r1.x = (r2.y * r0.z + -(r2.y));
    r1.x = (r1.x * r2.y + 1.0);
    r0.z = (r0.z * 0.31830987334251404);
    r1.x = (r1.x * r1.x + 1.0000000116860974e-07);
    r0.z = (r0.z / r1.x);
    r0.z = (r0.z * r0.w);
    r0.z = (r0.z * 3.1415927410125732);
    r0.yz = float2((r2.x * r0.y), (r2.x * r0.z));
    r0.z = max(r0.z, 0.0);
    r1.xyz = float3((r0.y * r5.x), (r0.y * r5.y), (r0.y * r5.z));
    r0.yzw = float3((r5.x * r0.z), (r5.y * r0.z), (r5.z * r0.z));
    r0.x = (-(r0.x) + 1.0);
    r1.w = (r0.x * r0.x);
    r1.w = (r1.w * r1.w);
    r0.x = (r0.x * r1.w);
    r0.x = (r0.x * 0.9599999785423279 + 0.03999999910593033);
    r0.xyz = float3((r0.x * r0.y), (r0.x * r0.z), (r0.x * r0.w));
    o0.xyz = float3((r3.x * r1.x + r0.x), (r3.y * r1.y + r0.y), (r3.z * r1.z + r0.z));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : COLOR0;
};
struct v2f {
    float4 f_COLOR0 : COLOR0;
    float4 f_SV_Position : SV_Position;
};

v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb1[21];
    cb1[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb1[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb1[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb1[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb1[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb1[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb1[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb1[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb1[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb1[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb1[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb1[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb1[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb1[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb1[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb1[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb1[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb1[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb1[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb1[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb1[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    o.f_COLOR0.xyzw = float4(saturate(v.a1.x), saturate(v.a1.y), saturate(v.a1.z), saturate(v.a1.w));
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyzw = float4(i.f_COLOR0.x, i.f_COLOR0.y, i.f_COLOR0.z, i.f_COLOR0.w);
    return o0;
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
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_TEXCOORD5 : TEXCOORD5;
};

v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[6];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb1[1];
    cb1[0] = float4(_WorldSpaceLightPos0.x, _WorldSpaceLightPos0.y, _WorldSpaceLightPos0.z, _WorldSpaceLightPos0.w);
    float4 cb2[6];
    cb2[0] = float4(unity_ShadowSplitSpheres[0].x, unity_ShadowSplitSpheres[0].y, unity_ShadowSplitSpheres[0].z, unity_ShadowSplitSpheres[0].w);
    cb2[1] = float4(unity_ShadowSplitSpheres[1].x, unity_ShadowSplitSpheres[1].y, unity_ShadowSplitSpheres[1].z, unity_ShadowSplitSpheres[1].w);
    cb2[2] = float4(unity_ShadowSplitSpheres[2].x, unity_ShadowSplitSpheres[2].y, unity_ShadowSplitSpheres[2].z, unity_ShadowSplitSpheres[2].w);
    cb2[3] = float4(unity_ShadowSplitSpheres[3].x, unity_ShadowSplitSpheres[3].y, unity_ShadowSplitSpheres[3].z, unity_ShadowSplitSpheres[3].w);
    cb2[4] = float4(unity_ShadowSplitSqRadii.x, unity_ShadowSplitSqRadii.y, unity_ShadowSplitSqRadii.z, unity_ShadowSplitSqRadii.w);
    cb2[5] = float4(unity_LightShadowBias.x, unity_LightShadowBias.y, unity_LightShadowBias.z, unity_LightShadowBias.w);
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
    r0.xyzw = float4((v.a0.y * cb3[1].x), (v.a0.y * cb3[1].y), (v.a0.y * cb3[1].z), (v.a0.y * cb3[1].w));
    r0.xyzw = float4((cb3[0].x * v.a0.x + r0.x), (cb3[0].y * v.a0.x + r0.y), (cb3[0].z * v.a0.x + r0.z), (cb3[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb3[2].x * v.a0.z + r0.x), (cb3[2].y * v.a0.z + r0.y), (cb3[2].z * v.a0.z + r0.z), (cb3[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb3[3].x * v.a0.w + r0.x), (cb3[3].y * v.a0.w + r0.y), (cb3[3].z * v.a0.w + r0.z), (cb3[3].w * v.a0.w + r0.w));
    r1.xyz = float3((-(r0.x) * cb1[0].w + cb1[0].x), (-(r0.y) * cb1[0].w + cb1[0].y), (-(r0.z) * cb1[0].w + cb1[0].z));
    r1.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.w = rsqrt(r1.w);
    r1.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r2.x = ((v.a2.x * cb3[4].x) + (v.a2.y * cb3[4].y) + (v.a2.z * cb3[4].z));
    r2.y = ((v.a2.x * cb3[5].x) + (v.a2.y * cb3[5].y) + (v.a2.z * cb3[5].z));
    r2.z = ((v.a2.x * cb3[6].x) + (v.a2.y * cb3[6].y) + (v.a2.z * cb3[6].z));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.w = rsqrt(r1.w);
    r2.xyz = float3((r1.w * r2.x), (r1.w * r2.y), (r1.w * r2.z));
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
    r1.x = (r0.z + r1.x);
    r1.y = min(r0.w, r1.x);
    r1.y = (-(r1.x) + r1.y);
    r0.z = (cb2[5].y * r1.y + r1.x);
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD2.zw = float2(r0.z, r0.w);
    o.f_TEXCOORD1.xy = float2(v.a3.x, v.a3.y);
    r0.y = (r0.y * cb0[5].x);
    r0.xz = float2((r0.x * 0.5), (r0.w * 0.5));
    r0.w = (r0.y * 0.5);
    o.f_TEXCOORD2.xy = float2((r0.z + r0.x), (r0.z + r0.w));
    r0.xyz = float3((v.a1.y * cb3[1].y), (v.a1.y * cb3[1].z), (v.a1.y * cb3[1].x));
    r0.xyz = float3((cb3[0].y * v.a1.x + r0.x), (cb3[0].z * v.a1.x + r0.y), (cb3[0].x * v.a1.x + r0.z));
    r0.xyz = float3((cb3[2].y * v.a1.z + r0.x), (cb3[2].z * v.a1.z + r0.y), (cb3[2].x * v.a1.z + r0.z));
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.w = rsqrt(r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r1.xyz = float3((r0.x * r2.z), (r0.y * r2.x), (r0.z * r2.y));
    r1.xyz = float3((r2.y * r0.y + -(r1.x)), (r2.z * r0.z + -(r1.y)), (r2.x * r0.x + -(r1.z)));
    r0.w = (v.a1.w * cb3[9].w);
    r1.xyz = float3((r0.w * r1.x), (r0.w * r1.y), (r0.w * r1.z));
    o.f_TEXCOORD3.y = r1.x;
    o.f_TEXCOORD3.z = r2.x;
    r3.xyz = float3((v.a0.y * cb3[1].x), (v.a0.y * cb3[1].y), (v.a0.y * cb3[1].z));
    r3.xyz = float3((cb3[0].x * v.a0.x + r3.x), (cb3[0].y * v.a0.x + r3.y), (cb3[0].z * v.a0.x + r3.z));
    r3.xyz = float3((cb3[2].x * v.a0.z + r3.x), (cb3[2].y * v.a0.z + r3.y), (cb3[2].z * v.a0.z + r3.z));
    r3.xyz = float3((cb3[3].x * v.a0.w + r3.x), (cb3[3].y * v.a0.w + r3.y), (cb3[3].z * v.a0.w + r3.z));
    o.f_TEXCOORD3.w = r3.x;
    o.f_TEXCOORD3.x = r0.z;
    o.f_TEXCOORD4.x = r0.x;
    o.f_TEXCOORD5.x = r0.y;
    o.f_TEXCOORD4.z = r2.y;
    o.f_TEXCOORD5.z = r2.z;
    o.f_TEXCOORD4.w = r3.y;
    o.f_TEXCOORD5.w = r3.z;
    o.f_TEXCOORD4.y = r1.y;
    o.f_TEXCOORD5.y = r1.z;
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
