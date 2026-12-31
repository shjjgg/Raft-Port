Shader "UltimateWater/Utility/Map Local Displacements"
{
    Properties
{
	
        _GlobalDisplacementMap ("GlobalDisplacementMap", 2D) = "white" {}
        _GlobalDisplacementMap1 ("GlobalDisplacementMap1", 2D) = "white" {}
        _GlobalDisplacementMap2 ("GlobalDisplacementMap2", 2D) = "white" {}
        _GlobalDisplacementMap3 ("GlobalDisplacementMap3", 2D) = "white" {}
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
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;

float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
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

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;

float4 cb1[5];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;

float4 cb3[21];
cb3[0] = glstate_lightmodel_ambient;
cb3[1] = unity_AmbientSky;
cb3[2] = unity_AmbientEquator;
cb3[3] = unity_AmbientGround;
cb3[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	int3 r5;
	float4 r6;
	r0 = position.y * cb2[1];
	r0 = cb2[0] * position.x + r0;
	r0 = cb2[2] * position.z + r0;
	r0 = cb2[3] * position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.xzxz + cb0[11].xzxz;
	r3 = r2.zwzw * cb0[8].xxyy;
	r2 = r2 * cb0[8].zzww;
	r4 = float3(1, 1, 1) / r1.xyz;
	r4 = r4.xyz + float3(-1, -1, -1);
	r5 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r5.x != 0) {
		r6.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r3.xy, r4.x);
		r6.yzw = float3(0, 0, 1);
		r6.xyz = r1.xxx * r6.xyz;
	} else {
		r6.xyz = float3(0, 0, 0);
	}
	if (r5.y != 0) {
		r3.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r3.zw, r4.y);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.yyy + r6.xyz;
	}
	if (r5.z != 0) {
		r3.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r2.xy, r4.z);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.zzz + r6.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r2.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r6.xyz;
	r2.xyz = r1.xyz * cb0[11].www;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	o.sv_position = cb3[20] * r0.w + r1;
	o.texcoord = r2.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return float4(i.texcoord, 1);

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
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;

float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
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

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;

float4 cb1[5];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;

float4 cb3[21];
cb3[0] = glstate_lightmodel_ambient;
cb3[1] = unity_AmbientSky;
cb3[2] = unity_AmbientEquator;
cb3[3] = unity_AmbientGround;
cb3[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	int3 r5;
	float4 r6;
	r0 = position.y * cb2[1];
	r0 = cb2[0] * position.x + r0;
	r0 = cb2[2] * position.z + r0;
	r0 = cb2[3] * position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.xzxz + cb0[11].xzxz;
	r3 = r2.zwzw * cb0[8].xxyy;
	r2 = r2 * cb0[8].zzww;
	r4 = float3(1, 1, 1) / r1.xyz;
	r4 = r4.xyz + float3(-1, -1, -1);
	r5 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r5.x != 0) {
		r6.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r3.xy, r4.x);
		r6.yzw = float3(0, 0, 1);
		r6.xyz = r1.xxx * r6.xyz;
	} else {
		r6.xyz = float3(0, 0, 0);
	}
	if (r5.y != 0) {
		r3.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r3.zw, r4.y);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.yyy + r6.xyz;
	}
	if (r5.z != 0) {
		r3.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r2.xy, r4.z);
		r3.yzw = float3(0, 0, 1);
		r6.xyz = r3.xyz * r1.zzz + r6.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r2.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r6.xyz;
	r2.xyz = r1.xyz * cb0[11].www;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	o.sv_position = cb3[20] * r0.w + r1;
	o.texcoord = r2.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return float4(i.texcoord, 1);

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
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;

float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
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

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;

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

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0 = position.y * cb1[1];
	r0 = cb1[0] * position.x + r0;
	r0 = cb1[2] * position.z + r0;
	r0 = cb1[3] * position.w + r0;
	r1 = r0.xzxz + cb0[11].xzxz;
	r2 = r1.zwzw * cb0[8].xxyy;
	r1 = r1 * cb0[8].zzww;
	r3.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r2.xy, 0);
	r3.yzw = float3(0, 0, 1);
	r2.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r2.zw, 0);
	r2.yzw = float3(0, 0, 1);
	r2.xyz = r2.xyz + r3.xyz;
	r3.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r1.xy, 0);
	r3.yzw = float3(0, 0, 1);
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r1.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r2.xyz = r2.xyz + r3.xyz;
	r1.xyz = r1.xyz + r2.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1.xyz = r1.xyz * cb0[11].www;
	o.texcoord = r1.xyz;
	r1 = r0.y * cb2[18];
	r1 = cb2[17] * r0.x + r1;
	r1 = cb2[19] * r0.z + r1;
	o.sv_position = cb2[20] * r0.w + r1;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return float4(i.texcoord, 1);

}
            ENDCG
        }
    }
    Fallback Off
}
