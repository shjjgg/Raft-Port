Shader "Knife/Decals/PBR"
{
    Properties
{
		_Color ("Color", Vector) = (1,1,1,1)
		[PerRendererData] _Tint ("Tint", Vector) = (1,1,1,1)
		[PerRendererData] _UV ("UV", Vector) = (1,1,0,0)
		_MainTex ("Diffuse", 2D) = "white" {}
		[NoScaleOffset] _BumpMap ("Normals", 2D) = "bump" {}
		_NormalScale ("Normal Scale", Float) = 1
		[NoScaleOffset] _SpecularMap ("Specular", 2D) = "black" {}
		[HDR] _EmissionColor ("Emission Color", Vector) = (1,1,1,1)
		[NoScaleOffset] _EmissionMap ("Emission", 2D) = "black" {}
		_Smoothness ("Smoothness", Range(0, 1)) = 1
		_BlendNormals ("Blend normals", Range(0, 1)) = 1
		[Toggle(TERRAIN_DECAL)] _TerrainDecal ("Terrain Decal", Float) = 0
		[Toggle(NORMAL_CLIP)] _NormalBlendOrClip ("Clip by Normals", Float) = 0
		[Toggle(NORMAL_EDGE_BLENDING)] _NormalEdgeBlending ("Normal Edge Blending", Float) = 0
		[Toggle(NORMAL_MASK)] _NormalsMask ("Normal Mask", Float) = 0
		_ClipNormals ("Clip normals", Range(0, 1)) = 0.1
		_TerrainClipHeight ("Terrain height clip", Range(-0.01, 0.01)) = 0.001
		_TerrainClipHeightPower ("Terrain height clip power", Range(0, 15)) = 1
		[Toggle(NOEXCLUSIONMASK)] _NoExclusionMask ("Ignore Exclusion Mask", Float) = 0
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _NormalsCopy ("NormalsCopy", 2D) = "white" {}
        _SpecularCopy ("SpecularCopy", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "PreviewType" = "Plane" }
        LOD 200
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
};

Texture2D _BumpMap;
Texture2D _CameraDepthTexture;
Texture2D _EmissionMap;
Texture2D _MainTex;
Texture2D _NormalsCopy;

SamplerState sampler__BumpMap;
SamplerState sampler__CameraDepthTexture;
SamplerState sampler__EmissionMap;
SamplerState sampler__MainTex;
SamplerState sampler__NormalsCopy;

float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _MainTex_ST;
float4 _Color;
float4 _NotInstancedColor;
float4 _NotInstancedUV;
float4 _EmissionColor;
float4 _NormalScale;
float4 _BlendNormals;
float4 _ClipNormals;
float4x4 unity_CameraProjection;
float4x4 unity_CameraInvProjection;
float4x4 unity_WorldToCamera;
float4x4 unity_CameraToWorld;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 unity_LightPosition[8];
float4 unity_LightAtten[8];
float4 unity_SpotDirection[8];
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _Tint;
float4 _UV;

VS_OUT vert(float3 position : POSITION)
{
float4 cb0[6];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;

float4 cb1[4];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb2[21];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = position.x * cb1[0] + position.y * cb1[1] + position.z * cb1[2] + cb1[3];
	float4 t1 = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19];
	float t2 = 0.5 * (t0.w * cb2[20].w + t1.w);
	float3 t3 = cb1[3].x * cb2[9].xyz + cb1[3].y * cb2[10].xyz + cb1[3].z * cb2[11].xyz + cb1[3].w * cb2[12].xyz;
	float3 t4 = position.x * (cb1[0].x * cb2[9].xyz + cb1[0].y * cb2[10].xyz + cb1[0].z * cb2[11].xyz + cb1[0].w * cb2[12].xyz) + position.y * (cb1[1].x * cb2[9].xyz + cb1[1].y * cb2[10].xyz + cb1[1].z * cb2[11].xyz + cb1[1].w * cb2[12].xyz) + position.z * (cb1[2].x * cb2[9].xyz + cb1[2].y * cb2[10].xyz + cb1[2].z * cb2[11].xyz + cb1[2].w * cb2[12].xyz);
	float3 t5 = t3 + t4;
	o.sv_position = t0.w * cb2[20] + t1;
	o.texcoord = position.xz + 0.5;
	o.texcoord1 = float4(0.5 * (t0.w * cb2[20].x + t1.x) + t2, 0.5 * (t0.w * cb2[20].y + t1.y) * cb0[5].x + t2, t0.w * cb2[20].zw + t1.zw);
	o.texcoord2 = float3(-t5.xy, t5.z);
	o.texcoord3 = normalize(cb1[1].xyz);
	o.texcoord4 = normalize(cb1[0].xyz);
	o.texcoord5 = normalize(cb1[2].xyz);

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _MainTex_ST;
cb0[3] = _Color;
cb0[4] = _NotInstancedColor;
cb0[5] = _NotInstancedUV;
cb0[6] = _EmissionColor;
cb0[7] = float4(_NormalScale.x, 0.0, _BlendNormals.x, _ClipNormals.x);

float4 cb1[8];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb1[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

float4 cb2[22];
cb2[0] = unity_CameraWorldClipPlanes[0];
cb2[1] = unity_CameraWorldClipPlanes[1];
cb2[2] = unity_CameraWorldClipPlanes[2];
cb2[3] = unity_CameraWorldClipPlanes[3];
cb2[4] = unity_CameraWorldClipPlanes[4];
cb2[5] = unity_CameraWorldClipPlanes[5];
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
cb2[17] = float4(unity_WorldToCamera[0][3], unity_WorldToCamera[1][3], unity_WorldToCamera[2][3], unity_WorldToCamera[3][3]);
cb2[18] = float4(unity_CameraToWorld[0][0], unity_CameraToWorld[1][0], unity_CameraToWorld[2][0], unity_CameraToWorld[3][0]);
cb2[19] = float4(unity_CameraToWorld[0][1], unity_CameraToWorld[1][1], unity_CameraToWorld[2][1], unity_CameraToWorld[3][1]);
cb2[20] = float4(unity_CameraToWorld[0][2], unity_CameraToWorld[1][2], unity_CameraToWorld[2][2], unity_CameraToWorld[3][2]);
cb2[21] = float4(unity_CameraToWorld[0][3], unity_CameraToWorld[1][3], unity_CameraToWorld[2][3], unity_CameraToWorld[3][3]);

float4 cb3[46];
cb3[0] = _WorldSpaceLightPos0;
cb3[1] = _LightPositionRangeLocal;
cb3[2] = _LightProjectionParams;
cb3[3] = unity_4LightPosX0;
cb3[4] = unity_4LightPosY0;
cb3[5] = unity_4LightPosZ0;
cb3[6] = unity_4LightAtten0;
cb3[7] = unity_LightColor[0];
cb3[8] = unity_LightColor[1];
cb3[9] = unity_LightColor[2];
cb3[10] = unity_LightColor[3];
cb3[11] = unity_LightColor[4];
cb3[12] = unity_LightColor[5];
cb3[13] = unity_LightColor[6];
cb3[14] = unity_LightColor[7];
cb3[15] = unity_LightPosition[0];
cb3[16] = unity_LightPosition[1];
cb3[17] = unity_LightPosition[2];
cb3[18] = unity_LightPosition[3];
cb3[19] = unity_LightPosition[4];
cb3[20] = unity_LightPosition[5];
cb3[21] = unity_LightPosition[6];
cb3[22] = unity_LightPosition[7];
cb3[23] = unity_LightAtten[0];
cb3[24] = unity_LightAtten[1];
cb3[25] = unity_LightAtten[2];
cb3[26] = unity_LightAtten[3];
cb3[27] = unity_LightAtten[4];
cb3[28] = unity_LightAtten[5];
cb3[29] = unity_LightAtten[6];
cb3[30] = unity_LightAtten[7];
cb3[31] = unity_SpotDirection[0];
cb3[32] = unity_SpotDirection[1];
cb3[33] = unity_SpotDirection[2];
cb3[34] = unity_SpotDirection[3];
cb3[35] = unity_SpotDirection[4];
cb3[36] = unity_SpotDirection[5];
cb3[37] = unity_SpotDirection[6];
cb3[38] = unity_SpotDirection[7];
cb3[39] = unity_SHAr;
cb3[40] = unity_SHAg;
cb3[41] = unity_SHAb;
cb3[42] = unity_SHBr;
cb3[43] = unity_SHBg;
cb3[44] = unity_SHBb;
cb3[45] = unity_SHC;

float4 cb4[8];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;
cb4[7] = _ZBufferParams;

float4 cb5[2];
cb5[0] = _Tint;
cb5[1] = _UV;


	PS_OUT o;

	int4 r0;
	float4 r1;
	int4 r2;
	float4 r3;
	float3 r4;
	r0.x = asint(cb1[5].z / i.texcoord2.z);
	r0.xyz = asint(asfloat(r0.xxx) * i.texcoord2.xyz);
	r1.xy = i.texcoord1.xy / i.texcoord1.ww;
	r2.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, r1.xy));
	r2.yzw = asint(float3(0, 0, 1));
	r1.x = _NormalsCopy.Sample(sampler__NormalsCopy, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz * float3(2, 2, 2) + float3(-1, -1, -1);
	r0.w = asint(cb1[7].x * asfloat(r2.x) + cb1[7].y);
	r0.w = asint(1 / asfloat(r0.w));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r2.xyz = asint(asfloat(r0.yyy) * cb2[19].xyz);
	r0.xyw = asint(cb2[18].xyz * asfloat(r0.xxx) + asfloat(r2.xyz));
	r0.xyz = asint(cb2[20].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(asfloat(r0.xyz) + cb2[21].xyz);
	r2.xyz = asint(asfloat(r0.yyy) * cb4[5].xyz);
	r0.xyw = asint(cb4[4].xyz * asfloat(r0.xxx) + asfloat(r2.xyz));
	r0.xyz = asint(cb4[6].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(asfloat(r0.xyz) + cb4[7].xyz);
	r2.xyz = asint(-(abs(asfloat(r0.xyz))) + float3(0.5, 1, 0.5));
	r0.xy = asint(asfloat(r0.xz) + float2(0.5, 0.5));
	r0.xy = asint(asfloat(r0.xy) * cb0[2].xy);
	r2.xyz = (asfloat(r2.xyz) < float3(0, 0, 0)) ? -1 : 0;
	r0.z = r2.y | r2.x;
	r0.z = r2.z | r0.z;
	if (r0.z != 0) discard;
	r0.z = asint(dot(r1.xyz, i.texcoord3.xyz));
	r0.w = asint(1 / cb0[7].w);
	r0.z = asint(saturate(asfloat(r0.w) * asfloat(r0.z)));
	r0.w = asint(asfloat(r0.z) * -2 + 3);
	r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r2.xy = asint(cb0[5].xy * cb5[1].xy);
	r0.xy = asint(asfloat(r0.xy) * asfloat(r2.xy) + cb0[2].zw);
	r0.xy = asint(asfloat(r0.xy) + cb5[1].zw);
	r0.xy = asint(asfloat(r0.xy) + cb0[5].zw);
	r2.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r0.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r2 = asint(asfloat(r2) * cb0[3]);
	r2 = asint(asfloat(r2) * cb0[4]);
	r2.w = asint(asfloat(r0.z) * asfloat(r2.w));
	r2 = asint(asfloat(r2) * cb5[0]);
	o.sv_target = asfloat(r2);
	r3.x = _BumpMap.Sample(sampler__BumpMap, asfloat(r0.xy));
	r3.yzw = float3(0, 0, 1);
	r0.x = asint(_EmissionMap.Sample(sampler__EmissionMap, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.xyz = asint(asfloat(r0.xyz) * cb0[6].xyz);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r3.xy = r3.xy * cb0[7].xx;
	r4 = r3.yyy * i.texcoord5.xyz;
	r4 = r3.xxx * i.texcoord4.xyz + r4.xyz;
	r0.w = asint(dot(r3.xy, r3.xy));
	r0.w = asint(min(asfloat(r0.w), 1));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r0.w = asint(sqrt(asfloat(r0.w)));
	r3.xyz = asfloat(r0.www) * i.texcoord3.xyz + r4.xyz;
	r0.w = asint(-(cb0[7].z) + 1);
	r1.xyz = asfloat(r0.www) * r1.xyz + r3.xyz;
	r0.w = asint(dot(r1.xyz, r1.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r1.xyz = asfloat(r0.www) * r1.xyz;
	r1.xyz = r1.xyz * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target1.xyz = r1.xyz;
	o.sv_target1.w = asfloat(r2.w) * cb0[7].z;
	r0.w = asint(r1.y * r1.y);
	r0.w = asint(r1.x * r1.x + -(asfloat(r0.w)));
	r3 = r1.yzzx * r1.xyzz;
	r4.x = dot(cb3[42], r3);
	r4.y = dot(cb3[43], r3);
	r4.z = dot(cb3[44], r3);
	r3.xyz = cb3[45].xyz * asfloat(r0.www) + r4.xyz;
	r1.w = 1;
	r4.x = dot(cb3[39], r1);
	r4.y = dot(cb3[40], r1);
	r4.z = dot(cb3[41], r1);
	r1.xyz = r3.xyz + r4.xyz;
	r1.xyz = asfloat(r2.xyz) * r1.xyz;
	r1.xyz = exp2(-(r1.xyz));
	o.sv_target2.xyz = asfloat(r0.xyz) * asfloat(r2.www) + r1.xyz;
	o.sv_target2.w = asfloat(r2.w);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
	float3 texcoord6 : TEXCOORD6;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;
Texture2D _NormalsCopy;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;
SamplerState sampler__NormalsCopy;

float4 _CosTime;
float4 unity_DeltaTime;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _MainTex_ST;
float4 _Color;
float4 _NotInstancedColor;
float4 _NotInstancedUV;
float4 SelectionTime;
float4x4 unity_CameraProjection;
float4x4 unity_CameraInvProjection;
float4x4 unity_WorldToCamera;
float4x4 unity_CameraToWorld;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(float3 position : POSITION)
{
float4 cb0[6];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb0[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb0[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb1[4];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;

float4 cb2[21];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = position.x * cb1[0] + position.y * cb1[1] + position.z * cb1[2] + cb1[3];
	float4 t1 = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19];
	float t2 = 0.5 * (t0.w * cb2[20].w + t1.w);
	float3 t3 = cb1[3].x * cb2[9].xyz + cb1[3].y * cb2[10].xyz + cb1[3].z * cb2[11].xyz + cb1[3].w * cb2[12].xyz;
	float3 t4 = position.x * (cb1[0].x * cb2[9].xyz + cb1[0].y * cb2[10].xyz + cb1[0].z * cb2[11].xyz + cb1[0].w * cb2[12].xyz) + position.y * (cb1[1].x * cb2[9].xyz + cb1[1].y * cb2[10].xyz + cb1[1].z * cb2[11].xyz + cb1[1].w * cb2[12].xyz) + position.z * (cb1[2].x * cb2[9].xyz + cb1[2].y * cb2[10].xyz + cb1[2].z * cb2[11].xyz + cb1[2].w * cb2[12].xyz);
	float3 t5 = t3 + t4;
	o.sv_position = t0.w * cb2[20] + t1;
	o.texcoord = position.xz + 0.5;
	o.texcoord1 = float4(0.5 * (t0.w * cb2[20].x + t1.x) + t2, 0.5 * (t0.w * cb2[20].y + t1.y) * cb0[5].x + t2, t0.w * cb2[20].zw + t1.zw);
	o.texcoord2 = float3(-t5.xy, t5.z);
	o.texcoord3 = normalize(cb1[1].xyz);
	o.texcoord4 = normalize(cb1[0].xyz);
	o.texcoord5 = normalize(cb1[2].xyz);
	o.texcoord6 = float3(length(cb1[0].xyz), length(cb1[1].xyz), length(cb1[2].xyz));

	return o;

}

float4 frag(VS_OUT i) : SV_TARGET
{
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _MainTex_ST;
cb0[5] = _Color;
cb0[6] = _NotInstancedColor;
cb0[7] = _NotInstancedUV;
cb0[8] = float4(0.0, SelectionTime.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb1[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

float4 cb2[22];
cb2[0] = unity_CameraWorldClipPlanes[0];
cb2[1] = unity_CameraWorldClipPlanes[1];
cb2[2] = unity_CameraWorldClipPlanes[2];
cb2[3] = unity_CameraWorldClipPlanes[3];
cb2[4] = unity_CameraWorldClipPlanes[4];
cb2[5] = unity_CameraWorldClipPlanes[5];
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
cb2[17] = float4(unity_WorldToCamera[0][3], unity_WorldToCamera[1][3], unity_WorldToCamera[2][3], unity_WorldToCamera[3][3]);
cb2[18] = float4(unity_CameraToWorld[0][0], unity_CameraToWorld[1][0], unity_CameraToWorld[2][0], unity_CameraToWorld[3][0]);
cb2[19] = float4(unity_CameraToWorld[0][1], unity_CameraToWorld[1][1], unity_CameraToWorld[2][1], unity_CameraToWorld[3][1]);
cb2[20] = float4(unity_CameraToWorld[0][2], unity_CameraToWorld[1][2], unity_CameraToWorld[2][2], unity_CameraToWorld[3][2]);
cb2[21] = float4(unity_CameraToWorld[0][3], unity_CameraToWorld[1][3], unity_CameraToWorld[2][3], unity_CameraToWorld[3][3]);

float4 cb3[8];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;
cb3[7] = _ZBufferParams;


	float4 o;

	int4 r0;
	float4 r1;
	int4 r2;
	int4 r3;
	float4 r4;
	r0.x = asint(cb1[5].z / i.texcoord2.z);
	r0.xyz = asint(asfloat(r0.xxx) * i.texcoord2.xyz);
	r1.xy = i.texcoord1.xy / i.texcoord1.ww;
	r2.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, r1.xy));
	r2.yzw = asint(float3(0, 0, 1));
	r0.w = asint(cb1[7].x * asfloat(r2.x) + cb1[7].y);
	r0.w = asint(1 / asfloat(r0.w));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r2.yzw = asint(asfloat(r0.yyy) * cb2[19].xyz);
	r0.xyw = asint(cb2[18].xyz * asfloat(r0.xxx) + asfloat(r2.yzw));
	r0.xyz = asint(cb2[20].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(asfloat(r0.xyz) + cb2[21].xyz);
	r2.yzw = asint(asfloat(r0.yyy) * cb3[5].xyz);
	r0.xyw = asint(cb3[4].xyz * asfloat(r0.xxx) + asfloat(r2.yzw));
	r0.xyz = asint(cb3[6].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(asfloat(r0.xyz) + cb3[7].xyz);
	r2.yzw = asint(-(abs(asfloat(r0.xyz))) + float3(0.5, 1, 0.5));
	r2.yzw = (asfloat(r2.yzw) < float3(0, 0, 0)) ? -1 : 0;
	r0.y = r2.z | r2.y;
	r0.y = r2.w | r0.y;
	if (r0.y != 0) discard;
	r0.xy = asint(asfloat(r0.xz) + float2(0.5, 0.5));
	r0.xy = asint(asfloat(r0.xy) * cb0[4].xy);
	r0.xy = asint(asfloat(r0.xy) * cb0[7].xy + cb0[4].zw);
	r0.xy = asint(asfloat(r0.xy) + cb0[7].zw);
	r1.x = _NormalsCopy.Sample(sampler__NormalsCopy, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz * float3(2, 2, 2) + float3(-1, -1, -1);
	r0.z = asint(dot(r1.xyz, i.texcoord3.xyz));
	r0.z = asint(asfloat(r0.z) + -0.100000001);
	r0.z = (asfloat(r0.z) < 0) ? -1 : 0;
	if (r0.z != 0) discard;
	r1.x = _MainTex.Sample(sampler__MainTex, asfloat(r0.xy));
	r1.yzw = float3(0, 0, 1);
	r0.z = asint(r1.w * cb0[5].w);
	r0.z = asint(asfloat(r0.z) * cb0[6].w);
	r0.w = asint(dot(i.texcoord6.xz, i.texcoord6.xz));
	r1.x = 0.000199999995 / asfloat(r2.x);
	r2.y = asint(r1.x / asfloat(r0.w));
	r0.w = (0 < cb0[5].w) ? -1 : 0;
	if (r0.w != 0) {
		r2.x = 0;
		r1.xy = asfloat(r0.xy) + asfloat(r2.yx);
		r3.xy = asint(cb0[4].zw + cb0[4].xy);
		r1.xy = max(r1.xy, float2(0, 0));
		r1.xy = min(asfloat(r3.xy), r1.xy);
		r3.x = asint(_MainTex.Sample(sampler__MainTex, r1.xy));
		r3.yzw = asint(float3(0, 0, 1));
		r1.x = asfloat(r3.w) * cb0[5].w;
		r1.x = r1.x * cb0[6].w;
	} else {
		r2.z = 0;
		r1.yz = asfloat(r0.xy) + asfloat(r2.yz);
		r3.xy = asint(cb0[4].zw + cb0[4].xy);
		r1.yz = max(r1.yz, float2(0, 0));
		r1.yz = min(asfloat(r3.xy), r1.yz);
		r3.x = asint(_MainTex.Sample(sampler__MainTex, r1.yz));
		r3.yzw = asint(float3(0, 0, 1));
		r1.x = -(asfloat(r3.w)) + 1;
	}
	r3.x = asint(-(asfloat(r2.y)));
	if (r0.w != 0) {
		r3.y = 0;
		r1.yz = asfloat(r0.xy) + asfloat(r3.xy);
		r3.yw = asint(cb0[4].zw + cb0[4].xy);
		r1.yz = max(r1.yz, float2(0, 0));
		r1.yz = min(asfloat(r3.yw), r1.yz);
		r4.x = _MainTex.Sample(sampler__MainTex, r1.yz);
		r4.yzw = float3(0, 0, 1);
		r0.w = asint(r4.w * cb0[5].w);
		r0.w = asint(asfloat(r0.w) * cb0[6].w);
		r2.w = 0;
		r1.yz = asfloat(r0.xy) + asfloat(r2.wy);
		r1.yz = max(r1.yz, float2(0, 0));
		r1.yz = min(asfloat(r3.yw), r1.yz);
		r4.x = _MainTex.Sample(sampler__MainTex, r1.yz);
		r4.yzw = float3(0, 0, 1);
		r1.y = r4.w * cb0[5].w;
		r1.y = r1.y * cb0[6].w;
		r2.zw = asint(asfloat(r2.wy) * float2(1, -1) + asfloat(r0.xy));
		r2.zw = asint(max(asfloat(r2.zw), float2(0, 0)));
		r2.zw = asint(min(asfloat(r3.yw), asfloat(r2.zw)));
		r4.x = _MainTex.Sample(sampler__MainTex, asfloat(r2.zw));
		r4.yzw = float3(0, 0, 1);
		r1.z = r4.w * cb0[5].w;
		r1.z = r1.z * cb0[6].w;
	} else {
		r3.z = 0;
		r3 = asint(asfloat(r0.xyxy) + asfloat(r3.xzzx));
		r2.zw = asint(cb0[4].zw + cb0[4].xy);
		r3 = asint(max(asfloat(r3), float4(0, 0, 0, 0)));
		r3 = asint(min(asfloat(r2.zwzw), asfloat(r3)));
		r4.x = _MainTex.Sample(sampler__MainTex, asfloat(r3.xy));
		r4.yzw = float3(0, 0, 1);
		r0.w = asint(-(r4.w) + 1);
		r2.x = 0;
		r0.xy = asint(asfloat(r0.xy) + asfloat(r2.xy));
		r0.xy = asint(max(asfloat(r0.xy), float2(0, 0)));
		r0.xy = asint(min(asfloat(r2.zw), asfloat(r0.xy)));
		r2.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r0.xy)));
		r2.yzw = asint(float3(0, 0, 1));
		r1.y = -(asfloat(r2.w)) + 1;
		r2.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r3.zw)));
		r2.yzw = asint(float3(0, 0, 1));
		r1.z = -(asfloat(r2.w)) + 1;
	}
	r0.x = (r1.x < 0.200000003) ? -1 : 0;
	r0.y = (asfloat(r0.w) < 0.200000003) ? -1 : 0;
	r0.x = r0.y | r0.x;
	r0.y = (r1.y < 0.200000003) ? -1 : 0;
	r0.x = r0.y | r0.x;
	r0.y = (r1.z < 0.200000003) ? -1 : 0;
	r0.x = r0.y | r0.x;
	r0.x = r0.x & 1065353216;
	r0.y = asint(rsqrt(asfloat(r0.z)));
	r0.y = asint(1 / asfloat(r0.y));
	r0.x = asint(dot(asfloat(r0.xx), asfloat(r0.yy)));
	r0.x = asint(asfloat(r0.x) * cb0[8].y);
	r0.y = asint(r1.w * cb0[8].y);
	o.w = asfloat(r0.x) * asfloat(r0.y);
	o.xyz = cb0[8].yyy * float3(0, 1.36470592, 1.87450981);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;
Texture2D _NormalsCopy;
Texture2D _SpecularMap;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;
SamplerState sampler__NormalsCopy;
SamplerState sampler__SpecularMap;

float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _MainTex_ST;
float4 _Color;
float4 _NotInstancedColor;
float4 _NotInstancedUV;
float4 _ClipNormals;
float4 _BlendNormals;
float4 _Smoothness;
float4x4 unity_CameraProjection;
float4x4 unity_CameraInvProjection;
float4x4 unity_WorldToCamera;
float4x4 unity_CameraToWorld;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _Tint;
float4 _UV;

VS_OUT vert(float3 position : POSITION)
{
float4 cb0[6];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;

float4 cb1[4];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb2[21];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = position.x * cb1[0] + position.y * cb1[1] + position.z * cb1[2] + cb1[3];
	float4 t1 = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19];
	float t2 = 0.5 * (t0.w * cb2[20].w + t1.w);
	float3 t3 = cb1[3].x * cb2[9].xyz + cb1[3].y * cb2[10].xyz + cb1[3].z * cb2[11].xyz + cb1[3].w * cb2[12].xyz;
	float3 t4 = position.x * (cb1[0].x * cb2[9].xyz + cb1[0].y * cb2[10].xyz + cb1[0].z * cb2[11].xyz + cb1[0].w * cb2[12].xyz) + position.y * (cb1[1].x * cb2[9].xyz + cb1[1].y * cb2[10].xyz + cb1[1].z * cb2[11].xyz + cb1[1].w * cb2[12].xyz) + position.z * (cb1[2].x * cb2[9].xyz + cb1[2].y * cb2[10].xyz + cb1[2].z * cb2[11].xyz + cb1[2].w * cb2[12].xyz);
	float3 t5 = t3 + t4;
	o.sv_position = t0.w * cb2[20] + t1;
	o.texcoord = position.xz + 0.5;
	o.texcoord1 = float4(0.5 * (t0.w * cb2[20].x + t1.x) + t2, 0.5 * (t0.w * cb2[20].y + t1.y) * cb0[5].x + t2, t0.w * cb2[20].zw + t1.zw);
	o.texcoord2 = float3(-t5.xy, t5.z);
	o.texcoord3 = normalize(cb1[1].xyz);
	o.texcoord4 = normalize(cb1[0].xyz);
	o.texcoord5 = normalize(cb1[2].xyz);

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[7];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _MainTex_ST;
cb0[3] = _Color;
cb0[4] = _NotInstancedColor;
cb0[5] = _NotInstancedUV;
cb0[6] = float4(_ClipNormals.x, _BlendNormals.x, _Smoothness.x, 0.0);

float4 cb1[8];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb1[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

float4 cb2[22];
cb2[0] = unity_CameraWorldClipPlanes[0];
cb2[1] = unity_CameraWorldClipPlanes[1];
cb2[2] = unity_CameraWorldClipPlanes[2];
cb2[3] = unity_CameraWorldClipPlanes[3];
cb2[4] = unity_CameraWorldClipPlanes[4];
cb2[5] = unity_CameraWorldClipPlanes[5];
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
cb2[17] = float4(unity_WorldToCamera[0][3], unity_WorldToCamera[1][3], unity_WorldToCamera[2][3], unity_WorldToCamera[3][3]);
cb2[18] = float4(unity_CameraToWorld[0][0], unity_CameraToWorld[1][0], unity_CameraToWorld[2][0], unity_CameraToWorld[3][0]);
cb2[19] = float4(unity_CameraToWorld[0][1], unity_CameraToWorld[1][1], unity_CameraToWorld[2][1], unity_CameraToWorld[3][1]);
cb2[20] = float4(unity_CameraToWorld[0][2], unity_CameraToWorld[1][2], unity_CameraToWorld[2][2], unity_CameraToWorld[3][2]);
cb2[21] = float4(unity_CameraToWorld[0][3], unity_CameraToWorld[1][3], unity_CameraToWorld[2][3], unity_CameraToWorld[3][3]);

float4 cb3[8];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;
cb3[7] = _ZBufferParams;

float4 cb4[2];
cb4[0] = _Tint;
cb4[1] = _UV;


	PS_OUT o;

	int4 r0;
	int4 r1;
	float4 r2;
	r0.x = asint(cb1[5].z / i.texcoord2.z);
	r0.xyz = asint(asfloat(r0.xxx) * i.texcoord2.xyz);
	r1.xy = asint(i.texcoord1.xy / i.texcoord1.ww);
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, asfloat(r1.xy));
	r2.yzw = float3(0, 0, 1);
	r1.x = asint(_NormalsCopy.Sample(sampler__NormalsCopy, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.xyz = asint(asfloat(r1.xyz) * float3(2, 2, 2) + float3(-1, -1, -1));
	r0.w = asint(dot(asfloat(r1.xyz), i.texcoord3.xyz));
	r1.x = asint(cb1[7].x * r2.x + cb1[7].y);
	r1.x = asint(1 / asfloat(r1.x));
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r1.xxx));
	r1.xyz = asint(asfloat(r0.yyy) * cb2[19].xyz);
	r1.xyz = asint(cb2[18].xyz * asfloat(r0.xxx) + asfloat(r1.xyz));
	r0.xyz = asint(cb2[20].xyz * asfloat(r0.zzz) + asfloat(r1.xyz));
	r0.xyz = asint(asfloat(r0.xyz) + cb2[21].xyz);
	r1.xyz = asint(asfloat(r0.yyy) * cb3[5].xyz);
	r1.xyz = asint(cb3[4].xyz * asfloat(r0.xxx) + asfloat(r1.xyz));
	r0.xyz = asint(cb3[6].xyz * asfloat(r0.zzz) + asfloat(r1.xyz));
	r0.xyz = asint(asfloat(r0.xyz) + cb3[7].xyz);
	r1.xyz = asint(-(abs(asfloat(r0.xyz))) + float3(0.5, 1, 0.5));
	r0.xy = asint(asfloat(r0.xz) + float2(0.5, 0.5));
	r0.xy = asint(asfloat(r0.xy) * cb0[2].xy);
	r1.xyz = (asfloat(r1.xyz) < float3(0, 0, 0)) ? -1 : 0;
	r0.z = r1.y | r1.x;
	r0.z = r1.z | r0.z;
	if (r0.z != 0) discard;
	r0.z = asint(1 / cb0[6].x);
	r0.z = asint(saturate(asfloat(r0.z) * asfloat(r0.w)));
	r0.w = asint(asfloat(r0.z) * -2 + 3);
	r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r1.xy = asint(cb0[5].xy * cb4[1].xy);
	r0.xy = asint(asfloat(r0.xy) * asfloat(r1.xy) + cb0[2].zw);
	r0.xy = asint(asfloat(r0.xy) + cb4[1].zw);
	r0.xy = asint(asfloat(r0.xy) + cb0[5].zw);
	r1.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r0.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r2.x = _SpecularMap.Sample(sampler__SpecularMap, asfloat(r0.xy));
	r2.yzw = float3(0, 0, 1);
	r0.x = asint(asfloat(r1.w) * cb0[3].w);
	r0.x = asint(asfloat(r0.x) * cb0[4].w);
	r0.x = asint(asfloat(r0.z) * asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * cb4[0].w);
	r0.x = asint(asfloat(r0.x) * cb0[6].y);
	o.sv_target.w = asfloat(r0.x);
	o.sv_target.xyz = r2.xyz;
	r0.y = asint(asfloat(r0.x) * cb0[6].z);
	o.sv_target1.w = asfloat(r0.x);
	o.sv_target1.x = asfloat(r0.y) * r2.w;
	o.sv_target1.yz = float2(0, 0);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _BumpMap;
Texture2D _CameraDepthTexture;
Texture2D _EmissionMap;
Texture2D _MainTex;
Texture2D _NormalsCopy;
Texture2D _SpecularCopy;
Texture2D _SpecularMap;

SamplerState sampler__BumpMap;
SamplerState sampler__CameraDepthTexture;
SamplerState sampler__EmissionMap;
SamplerState sampler__MainTex;
SamplerState sampler__NormalsCopy;
SamplerState sampler__SpecularCopy;
SamplerState sampler__SpecularMap;

float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _MainTex_ST;
float4 _Color;
float4 _NotInstancedColor;
float4 _NotInstancedUV;
float4 _EmissionColor;
float4 _NormalScale;
float4 _Smoothness;
float4 _BlendNormals;
float4 _ClipNormals;
float4x4 unity_CameraProjection;
float4x4 unity_CameraInvProjection;
float4x4 unity_WorldToCamera;
float4x4 unity_CameraToWorld;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 unity_LightPosition[8];
float4 unity_LightAtten[8];
float4 unity_SpotDirection[8];
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _Tint;
float4 _UV;

VS_OUT vert(float3 position : POSITION)
{
float4 cb0[6];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;

float4 cb1[4];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb2[21];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = position.x * cb1[0] + position.y * cb1[1] + position.z * cb1[2] + cb1[3];
	float4 t1 = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19];
	float t2 = 0.5 * (t0.w * cb2[20].w + t1.w);
	float3 t3 = cb1[3].x * cb2[9].xyz + cb1[3].y * cb2[10].xyz + cb1[3].z * cb2[11].xyz + cb1[3].w * cb2[12].xyz;
	float3 t4 = position.x * (cb1[0].x * cb2[9].xyz + cb1[0].y * cb2[10].xyz + cb1[0].z * cb2[11].xyz + cb1[0].w * cb2[12].xyz) + position.y * (cb1[1].x * cb2[9].xyz + cb1[1].y * cb2[10].xyz + cb1[1].z * cb2[11].xyz + cb1[1].w * cb2[12].xyz) + position.z * (cb1[2].x * cb2[9].xyz + cb1[2].y * cb2[10].xyz + cb1[2].z * cb2[11].xyz + cb1[2].w * cb2[12].xyz);
	float3 t5 = t3 + t4;
	o.sv_position = t0.w * cb2[20] + t1;
	o.texcoord = position.xz + 0.5;
	o.texcoord1 = float4(0.5 * (t0.w * cb2[20].x + t1.x) + t2, 0.5 * (t0.w * cb2[20].y + t1.y) * cb0[5].x + t2, t0.w * cb2[20].zw + t1.zw);
	o.texcoord2 = float3(-t5.xy, t5.z);
	o.texcoord3 = normalize(cb1[1].xyz);
	o.texcoord4 = normalize(cb1[0].xyz);
	o.texcoord5 = normalize(cb1[2].xyz);

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _MainTex_ST;
cb0[3] = _Color;
cb0[4] = _NotInstancedColor;
cb0[5] = _NotInstancedUV;
cb0[6] = _EmissionColor;
cb0[7] = float4(_NormalScale.x, _Smoothness.x, _BlendNormals.x, _ClipNormals.x);

float4 cb1[8];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb1[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

float4 cb2[22];
cb2[0] = unity_CameraWorldClipPlanes[0];
cb2[1] = unity_CameraWorldClipPlanes[1];
cb2[2] = unity_CameraWorldClipPlanes[2];
cb2[3] = unity_CameraWorldClipPlanes[3];
cb2[4] = unity_CameraWorldClipPlanes[4];
cb2[5] = unity_CameraWorldClipPlanes[5];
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
cb2[17] = float4(unity_WorldToCamera[0][3], unity_WorldToCamera[1][3], unity_WorldToCamera[2][3], unity_WorldToCamera[3][3]);
cb2[18] = float4(unity_CameraToWorld[0][0], unity_CameraToWorld[1][0], unity_CameraToWorld[2][0], unity_CameraToWorld[3][0]);
cb2[19] = float4(unity_CameraToWorld[0][1], unity_CameraToWorld[1][1], unity_CameraToWorld[2][1], unity_CameraToWorld[3][1]);
cb2[20] = float4(unity_CameraToWorld[0][2], unity_CameraToWorld[1][2], unity_CameraToWorld[2][2], unity_CameraToWorld[3][2]);
cb2[21] = float4(unity_CameraToWorld[0][3], unity_CameraToWorld[1][3], unity_CameraToWorld[2][3], unity_CameraToWorld[3][3]);

float4 cb3[46];
cb3[0] = _WorldSpaceLightPos0;
cb3[1] = _LightPositionRangeLocal;
cb3[2] = _LightProjectionParams;
cb3[3] = unity_4LightPosX0;
cb3[4] = unity_4LightPosY0;
cb3[5] = unity_4LightPosZ0;
cb3[6] = unity_4LightAtten0;
cb3[7] = unity_LightColor[0];
cb3[8] = unity_LightColor[1];
cb3[9] = unity_LightColor[2];
cb3[10] = unity_LightColor[3];
cb3[11] = unity_LightColor[4];
cb3[12] = unity_LightColor[5];
cb3[13] = unity_LightColor[6];
cb3[14] = unity_LightColor[7];
cb3[15] = unity_LightPosition[0];
cb3[16] = unity_LightPosition[1];
cb3[17] = unity_LightPosition[2];
cb3[18] = unity_LightPosition[3];
cb3[19] = unity_LightPosition[4];
cb3[20] = unity_LightPosition[5];
cb3[21] = unity_LightPosition[6];
cb3[22] = unity_LightPosition[7];
cb3[23] = unity_LightAtten[0];
cb3[24] = unity_LightAtten[1];
cb3[25] = unity_LightAtten[2];
cb3[26] = unity_LightAtten[3];
cb3[27] = unity_LightAtten[4];
cb3[28] = unity_LightAtten[5];
cb3[29] = unity_LightAtten[6];
cb3[30] = unity_LightAtten[7];
cb3[31] = unity_SpotDirection[0];
cb3[32] = unity_SpotDirection[1];
cb3[33] = unity_SpotDirection[2];
cb3[34] = unity_SpotDirection[3];
cb3[35] = unity_SpotDirection[4];
cb3[36] = unity_SpotDirection[5];
cb3[37] = unity_SpotDirection[6];
cb3[38] = unity_SpotDirection[7];
cb3[39] = unity_SHAr;
cb3[40] = unity_SHAg;
cb3[41] = unity_SHAb;
cb3[42] = unity_SHBr;
cb3[43] = unity_SHBg;
cb3[44] = unity_SHBb;
cb3[45] = unity_SHC;

float4 cb4[8];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;
cb4[7] = _ZBufferParams;

float4 cb5[2];
cb5[0] = _Tint;
cb5[1] = _UV;


	PS_OUT o;

	int4 r0;
	float4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	r0.x = asint(cb1[5].z / i.texcoord2.z);
	r0.xyz = asint(asfloat(r0.xxx) * i.texcoord2.xyz);
	r1.xy = i.texcoord1.xy / i.texcoord1.ww;
	r2.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, r1.xy));
	r2.yzw = asint(float3(0, 0, 1));
	r0.w = asint(cb1[7].x * asfloat(r2.x) + cb1[7].y);
	r0.w = asint(1 / asfloat(r0.w));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r2.xyz = asint(asfloat(r0.yyy) * cb2[19].xyz);
	r0.xyw = asint(cb2[18].xyz * asfloat(r0.xxx) + asfloat(r2.xyz));
	r0.xyz = asint(cb2[20].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(asfloat(r0.xyz) + cb2[21].xyz);
	r2.xyz = asint(asfloat(r0.yyy) * cb4[5].xyz);
	r0.xyw = asint(cb4[4].xyz * asfloat(r0.xxx) + asfloat(r2.xyz));
	r0.xyz = asint(cb4[6].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(asfloat(r0.xyz) + cb4[7].xyz);
	r2.xyz = asint(-(abs(asfloat(r0.xyz))) + float3(0.5, 1, 0.5));
	r0.xy = asint(asfloat(r0.xz) + float2(0.5, 0.5));
	r0.xy = asint(asfloat(r0.xy) * cb0[2].xy);
	r2.xyz = (asfloat(r2.xyz) < float3(0, 0, 0)) ? -1 : 0;
	r0.z = r2.y | r2.x;
	r0.z = r2.z | r0.z;
	if (r0.z != 0) discard;
	r2.x = asint(_NormalsCopy.Sample(sampler__NormalsCopy, r1.xy));
	r2.yzw = asint(float3(0, 0, 1));
	r1.x = _SpecularCopy.Sample(sampler__SpecularCopy, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = asfloat(r2.xyz) * float3(2, 2, 2) + float3(-1, -1, -1);
	r0.z = asint(dot(r1.xyz, i.texcoord3.xyz));
	r0.w = asint(1 / cb0[7].w);
	r0.z = asint(saturate(asfloat(r0.w) * asfloat(r0.z)));
	r0.w = asint(asfloat(r0.z) * -2 + 3);
	r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r2.xy = asint(cb0[5].xy * cb5[1].xy);
	r0.xy = asint(asfloat(r0.xy) * asfloat(r2.xy) + cb0[2].zw);
	r0.xy = asint(asfloat(r0.xy) + cb5[1].zw);
	r0.xy = asint(asfloat(r0.xy) + cb0[5].zw);
	r2.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r0.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r2 = asint(asfloat(r2) * cb0[3]);
	r2 = asint(asfloat(r2) * cb0[4]);
	r2.w = asint(asfloat(r0.z) * asfloat(r2.w));
	r2 = asint(asfloat(r2) * cb5[0]);
	o.sv_target = asfloat(r2);
	r3.x = _BumpMap.Sample(sampler__BumpMap, asfloat(r0.xy));
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r0.zw = asint(r3.xy * float2(2, 2) + float2(-1, -1));
	r0.zw = asint(asfloat(r0.zw) * cb0[7].xx);
	r3.xyz = asfloat(r0.www) * i.texcoord5.xyz;
	r3.xyz = asfloat(r0.zzz) * i.texcoord4.xyz + r3.xyz;
	r0.z = asint(dot(asfloat(r0.zw), asfloat(r0.zw)));
	r0.z = asint(min(asfloat(r0.z), 1));
	r0.z = asint(-(asfloat(r0.z)) + 1);
	r0.z = asint(sqrt(asfloat(r0.z)));
	r3.xyz = asfloat(r0.zzz) * i.texcoord3.xyz + r3.xyz;
	r0.z = asint(-(cb0[7].z) + 1);
	r1.xyz = asfloat(r0.zzz) * r1.xyz + r3.xyz;
	r0.z = asint(dot(r1.xyz, r1.xyz));
	r0.z = asint(rsqrt(asfloat(r0.z)));
	r1.xyz = asfloat(r0.zzz) * r1.xyz;
	r3.xyz = r1.xyz * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target1.xyz = r3.xyz;
	r0.z = asint(asfloat(r2.w) * cb0[7].z);
	o.sv_target1.w = asfloat(r0.z);
	r0.w = asint(r3.y * r3.y);
	r0.w = asint(r3.x * r3.x + -(asfloat(r0.w)));
	r4 = r3.yzzx * r3.xyzz;
	r1.x = dot(cb3[42], r4);
	r1.y = dot(cb3[43], r4);
	r1.z = dot(cb3[44], r4);
	r1.xyz = cb3[45].xyz * asfloat(r0.www) + r1.xyz;
	r3.w = 1;
	r4.x = dot(cb3[39], r3);
	r4.y = dot(cb3[40], r3);
	r4.z = dot(cb3[41], r3);
	r1.xyz = r1.xyz + r4.xyz;
	r1.xyz = asfloat(r2.xyz) * r1.xyz;
	r1.xyz = exp2(-(r1.xyz));
	r3.x = _EmissionMap.Sample(sampler__EmissionMap, asfloat(r0.xy));
	r3.yzw = float3(0, 0, 1);
	r4.x = _SpecularMap.Sample(sampler__SpecularMap, asfloat(r0.xy));
	r4.yzw = float3(0, 0, 1);
	r0.xyw = asint(r3.xyz * cb0[6].xyz);
	o.sv_target2.xyz = asfloat(r0.xyw) * asfloat(r2.www) + r1.xyz;
	o.sv_target2.w = asfloat(r2.w);
	r0.x = asint(-(cb0[7].z) * asfloat(r2.w) + 1);
	r0.x = asint(r1.w * asfloat(r0.x));
	r0.y = asint(asfloat(r0.z) * cb0[7].y);
	r0.y = asint(asfloat(r0.y) * r4.w);
	o.sv_target3.w = asfloat(r0.z) * asfloat(r0.y) + asfloat(r0.x);
	o.sv_target3.xyz = float3(0, 0, 0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
