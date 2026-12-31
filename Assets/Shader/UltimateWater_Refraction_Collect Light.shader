Shader "UltimateWater/Refraction/Collect Light"
{
    Properties
{
	
        _GlobalDisplacementMap ("GlobalDisplacementMap", 2D) = "white" {}
        _GlobalDisplacementMap1 ("GlobalDisplacementMap1", 2D) = "white" {}
        _GlobalDisplacementMap2 ("GlobalDisplacementMap2", 2D) = "white" {}
        _GlobalDisplacementMap3 ("GlobalDisplacementMap3", 2D) = "white" {}
        _FoamMap ("FoamMap", 2D) = "white" {}
        _FoamTex ("FoamTex", 2D) = "white" {}
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
        _FoamNormalMap ("FoamNormalMap", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "CustomType" = "Water" "QUEUE" = "Geometry" "RenderType" = "Opaque" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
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
	float4 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _FoamMap;
Texture2D _FoamTex;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__FoamMap;
SamplerState sampler__FoamTex;

float4 _LocalMapsCoords;
float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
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
float4 _LightColor0;
float4 _ScatteringParams;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _LocalMapsCoords;
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[4];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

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
	float4 r4;
	float4 r5;
	int3 r6;
	float3 r7;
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
	r2 = r0.y * cb0[13];
	r2 = cb0[12] * r0.x + r2;
	r2 = cb0[14] * r0.z + r2;
	r2 = cb0[15] * r0.w + r2;
	r3.xz = r2.xw * float2(0.5, 0.5);
	r1.w = r2.y * cb1[5].x;
	r3.w = r1.w * 0.5;
	o.texcoord.xy = r3.zz + r3.xw;
	r3 = r0.xzxz + cb0[11].xzxz;
	r4 = r3.zwzw * cb0[8].xxyy;
	r3 = r3 * cb0[8].zzww;
	r5.xyz = float3(1, 1, 1) / r1.xyz;
	r5.xyz = r5.xyz + float3(-1, -1, -1);
	r6 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r6.x != 0) {
		r7.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r4.xy, r5.x).xyz;
		r7.yz = float2(0, 0);
		r7 = r1.xxx * r7.xyz;
	} else {
		r7 = float3(0, 0, 0);
	}
	if (r6.y != 0) {
		r5.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r4.zw, r5.y).xyz;
		r5.yw = float2(0, 0);
		r7 = r5.xyw * r1.yyy + r7.xyz;
	}
	if (r6.z != 0) {
		r1.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r3.xy, r5.z).xyz;
		r1.yw = float2(0, 0);
		r7 = r1.xyw * r1.zzz + r7.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r3.zw, 0).xyz;
	r1.yz = float2(0, 0);
	r1.xyz = r1.xyz + r7.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	o.sv_position = cb3[20] * r0.w + r1;
	o.texcoord2 = r0.xz * cb0[5].zz + cb0[5].xy;
	o.texcoord.zw = r2.zw;
	o.texcoord1 = float2(0, 0);
	o.texcoord3 = r4;
	o.texcoord4 = r0.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[62];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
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
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(0.0, 0.0, 0.0, 0.0);
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, 0.0, 0.0, 0.0);
cb0[59] = float4(0.0, 0.0, 0.0, 0.0);
cb0[60] = float4(0.0, 0.0, 0.0, 0.0);
cb0[61] = float4(_ScatteringParams.x, _ScatteringParams.y, 0.0, 0.0);

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[10];
cb2[0] = _WorldSpaceLightPos0;
cb2[1] = _LightPositionRangeLocal;
cb2[2] = _LightProjectionParams;
cb2[3] = unity_4LightPosX0;
cb2[4] = unity_4LightPosY0;
cb2[5] = unity_4LightPosZ0;
cb2[6] = unity_4LightAtten0;
cb2[7] = unity_LightColor[0];
cb2[8] = unity_LightColor[1];
cb2[9] = unity_LightColor[2];


	float4 o;

	float4 r0;
	float4 r1;
	float2 r2;
	float3 r3;
	r0.z = 0.899999976;
	r1.xy = i.texcoord3.xy * cb2[8].yz;
	r1.zw = r1.xy * float2(0.773100019, 0.773100019);
	r0.y = (float)0;
	r1.zw = i.texcoord.xy / i.texcoord.ww;
	r2.x = _FoamMap.Sample(sampler__FoamMap, r1.zw).xy;
	r2.y = (float)0;
	r1.zw = r1.zw / i.texcoord.ww;
	r0.w = _FoamMap.Sample(sampler__FoamMap, r1.zw).x;
	r0.w = r0.w * -0.0288539007;
	r0.w = exp2(r0.w);
	r0.w = -(r0.w) + 1;
	r0.w = -(r0.w) + 1;
	r0.w = min(r0.w, 1);
	r3 = r2.xxx + float3(0, -0.25, -0.800000012);
	r3 = saturate(r3.xyz * float3(3.33333325, 1.81818175, 5));
	r0.x = _FoamTex.Sample(sampler__FoamTex, r1.xy).x;
	r1.xy = float2(0, 1);
	r1.xy = r1.yx * float2(2, 2) + float2(-1, -1);
	r0.y = saturate(dot(r0.xyz, r3.xyz));
	r0.z = cb2[7].z + 1;
	r0.z = r0.z * cb2[8].x;
	r0.x = r0.x * r0.z;
	r0.x = r2.x * r0.y + r0.x;
	r0.x = saturate(r2.y + r0.x);
	r0.x = r0.x * cb2[9].w;
	r0.xz = r0.xx * r1.xy;
	r0.y = 1;
	r1.x = dot(r0.xyz, r0.xyz);
	r1.w = rsqrt(r1.x);
	r1.xyz = r0.xyz * r1.www;
	r0.xyz = r1.xwz * float3(-1, 1, -1);
	r1.x = dot(r1.xyz, cb1[0].xyz);
	r1.x = max(r1.x, 0);
	r1.x = r1.x * 0.899999976;
	r0.x = dot(r0.xyz, cb1[0].xyz);
	r0.x = max(r0.x, 0);
	r0.x = r0.x * 0.5;
	r0.x = max(r0.x, r1.x);
	r0.y = -(r0.x) * r0.w + 1;
	r0.xz = r0.wy * r0.xy;
	r0.z = r0.z * r0.z;
	r0.y = r0.z * r0.y + 1;
	r0.x = r0.y * r0.x + -1;
	r0.x = cb0[61].y * r0.x + 1;
	o.xyz = r0.xxx * cb0[2].xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ForwardAdd" }
			Cull Back
			ZWrite Off
			ZTest Always
			Blend One One
			ColorMask GBA
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
	float3 texcoord6 : TEXCOORD6;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _FoamMap;
Texture2D _FoamTex;
Texture2D _LightTexture0;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__FoamMap;
SamplerState sampler__FoamTex;
SamplerState sampler__LightTexture0;

float4 _LocalMapsCoords;
float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
float4x4 unity_WorldToLight;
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
float4 _LightColor0;
float4 _Glossiness;
float4 _FoamParameters;
float4 _FoamShoreIntensity;
float4 _FoamTiling;
float4 _FoamNormalScale;
float4 _FoamSpecularColor;
float4 _LightSmoothnessMul;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[64];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _LocalMapsCoords;
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(0.0, 0.0, 0.0, 0.0);
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, 0.0, 0.0, 0.0);
cb0[59] = float4(0.0, 0.0, 0.0, 0.0);
cb0[60] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[61] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[62] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[63] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[1];
cb2[0] = _WorldSpaceLightPos0;

float4 cb3[4];
cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb4[21];
cb4[0] = glstate_lightmodel_ambient;
cb4[1] = unity_AmbientSky;
cb4[2] = unity_AmbientEquator;
cb4[3] = unity_AmbientGround;
cb4[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	int3 r6;
	float3 r7;
	r0 = position.y * cb3[1];
	r0 = cb3[0] * position.x + r0;
	r0 = cb3[2] * position.z + r0;
	r0 = cb3[3] * position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.y * cb0[13];
	r2 = cb0[12] * r0.x + r2;
	r2 = cb0[14] * r0.z + r2;
	r2 = cb0[15] * r0.w + r2;
	r3.xz = r2.xw * float2(0.5, 0.5);
	r1.w = r2.y * cb1[5].x;
	r3.w = r1.w * 0.5;
	o.texcoord.xy = r3.zz + r3.xw;
	r3 = r0.xzxz + cb0[11].xzxz;
	r4 = r3.zwzw * cb0[8].xxyy;
	r3 = r3 * cb0[8].zzww;
	r5.xyz = float3(1, 1, 1) / r1.xyz;
	r5.xyz = r5.xyz + float3(-1, -1, -1);
	r6 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r6.x != 0) {
		r7.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r4.xy, r5.x).xyz;
		r7.yz = float2(0, 0);
		r7 = r1.xxx * r7.xyz;
	} else {
		r7 = float3(0, 0, 0);
	}
	if (r6.y != 0) {
		r5.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r4.zw, r5.y).xyz;
		r5.yw = float2(0, 0);
		r7 = r5.xyw * r1.yyy + r7.xyz;
	}
	if (r6.z != 0) {
		r1.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r3.xy, r5.z).xyz;
		r1.yw = float2(0, 0);
		r7 = r1.xyw * r1.zzz + r7.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r3.zw, 0).xyz;
	r1.yz = float2(0, 0);
	r1.xyz = r1.xyz + r7.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb4[18];
	r1 = cb4[17] * r0.x + r1;
	r1 = cb4[19] * r0.z + r1;
	o.sv_position = cb4[20] * r0.w + r1;
	o.texcoord2 = r0.xz * cb0[5].zz + cb0[5].xy;
	o.texcoord5 = -(r0.xyz) * cb2[0].www + cb2[0].xyz;
	r1.xyz = r0.yyy * cb0[61].xyz;
	r1.xyz = cb0[60].xyz * r0.xxx + r1.xyz;
	r1.xyz = cb0[62].xyz * r0.zzz + r1.xyz;
	o.texcoord6 = cb0[63].xyz * r0.www + r1.xyz;
	o.texcoord.zw = r2.zw;
	o.texcoord1 = float2(0, 0);
	o.texcoord3 = r4;
	o.texcoord4 = r0.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[59];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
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
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(0.0, 0.0, 0.0, 0.0);
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, _Glossiness.x, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);

float4 cb2[13];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
cb2[7] = _FoamParameters;
cb2[8] = float4(_FoamShoreIntensity.x, _FoamTiling.x, _FoamTiling.y, 0.0);
cb2[9] = float4(0.0, 0.0, 0.0, _FoamNormalScale.x);
cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
cb2[11] = _FoamSpecularColor;
cb2[12] = float4(0.0, _LightSmoothnessMul.x, 0.0, 0.0);


	float4 o;

	float4 r0;
	float4 r1;
	float3 r2;
	float2 r3;
	r0.z = 0.899999976;
	r1.xy = i.texcoord.xy / i.texcoord.ww;
	r1.x = _FoamMap.Sample(sampler__FoamMap, r1.xy).xy;
	r1.y = (float)0;
	r2 = r1.xxx + float3(0, -0.25, -0.800000012);
	r2 = saturate(r2.xyz * float3(3.33333325, 1.81818175, 5));
	r1.zw = i.texcoord3.xy * cb2[8].yz;
	r3 = r1.zw * float2(0.773100019, 0.773100019);
	r0.y = (float)0;
	r0.x = _FoamTex.Sample(sampler__FoamTex, r1.zw).x;
	r1.zw = float2(0, 1);
	r1.zw = r1.wz * float2(2, 2) + float2(-1, -1);
	r0.y = saturate(dot(r0.xyz, r2.xyz));
	r0.z = cb2[7].z + 1;
	r0.z = r0.z * cb2[8].x;
	r0.x = r0.x * r0.z;
	r0.x = r1.x * r0.y + r0.x;
	r0.x = saturate(r1.y + r0.x);
	r0.y = -(cb0[58].y) + cb2[11].w;
	r0.y = r0.x * r0.y + cb0[58].y;
	r0.x = r0.x * cb2[9].w;
	r1.xz = r0.xx * r1.zw;
	r0.x = -(r0.y) * cb2[12].y + 1;
	r0.yzw = i.texcoord4.xyz + -(cb1[4].xyz);
	r1.w = dot(i.texcoord5.xyz, i.texcoord5.xyz);
	r1.w = rsqrt(r1.w);
	r0.yzw = i.texcoord5.xyz * r1.www + r0.yzw;
	r2 = r1.www * i.texcoord5.xyz;
	r1.w = dot(r0.yzw, r0.yzw);
	r1.w = rsqrt(r1.w);
	r0.yzw = r0.yzw * r1.www;
	r0.y = dot(r2.xyz, r0.yzw);
	r0.z = max(r2.y, 0);
	r0.y = max(r0.y, 0);
	r0.y = r0.y * r0.y;
	r0.x = dot(r0.yy, r0.xx);
	r0.x = r0.x + -0.5;
	r0.y = -(r0.z) + 1;
	r0.w = r0.y * r0.y;
	r0.w = r0.w * r0.w;
	r0.y = r0.y * r0.w;
	r0.y = r0.x * r0.y + 1;
	r0.x = r0.x * 0.100000001 + 1;
	r0.x = r0.x * r0.y;
	r0.x = r0.z * r0.x;
	r0.y = dot(i.texcoord6.xyz, i.texcoord6.xyz);
	r0.y = _LightTexture0.Sample(sampler__LightTexture0, r0.yy).x;
	r0.yzw = r0.yyy * cb0[2].xyz;
	o.xyz = r0.xxx * r0.yzw;
	r1.y = 1;
	r0.x = dot(r1.xyz, r1.xyz);
	o.w = rsqrt(r0.x);

	return o;

}
            ENDCG
        }
    }
    SubShader
    {
        Tags { "CustomType" = "Water" "QUEUE" = "Geometry" "RenderType" = "Opaque" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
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
	float4 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _FoamMap;
Texture2D _FoamNormalMap;
Texture2D _FoamTex;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__FoamMap;
SamplerState sampler__FoamNormalMap;
SamplerState sampler__FoamTex;

float4 _LocalMapsCoords;
float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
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
float4 _LightColor0;
float4 _ScatteringParams;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _LocalMapsCoords;
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[4];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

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
	float4 r4;
	float4 r5;
	int3 r6;
	float4 r7;
	float4 r8;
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
	r2 = r0.y * cb0[13];
	r2 = cb0[12] * r0.x + r2;
	r2 = cb0[14] * r0.z + r2;
	r2 = cb0[15] * r0.w + r2;
	r3.xz = r2.xw * float2(0.5, 0.5);
	r1.w = r2.y * cb1[5].x;
	r3.w = r1.w * 0.5;
	o.texcoord.xy = r3.zz + r3.xw;
	r3 = r0.xzxz + cb0[11].xzxz;
	r4 = r3.zwzw * cb0[8].xxyy;
	r3 = r3 * cb0[8].zzww;
	r5.xyz = float3(1, 1, 1) / r1.xyz;
	r5.xyz = r5.xyz + float3(-1, -1, -1);
	r6 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r6.x != 0) {
		r7.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r4.xy, r5.x);
		r7.yzw = float3(0, 0, 1);
		r7.xyz = r1.xxx * r7.xyz;
	} else {
		r7.xyz = float3(0, 0, 0);
	}
	if (r6.y != 0) {
		r8.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r4.zw, r5.y);
		r8.yzw = float3(0, 0, 1);
		r7.xyz = r8.xyz * r1.yyy + r7.xyz;
	}
	if (r6.z != 0) {
		r5.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r3.xy, r5.z);
		r5.yzw = float3(0, 0, 1);
		r7.xyz = r5.xyz * r1.zzz + r7.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r3.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r7.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	o.sv_position = cb3[20] * r0.w + r1;
	o.texcoord2 = r0.xz * cb0[5].zz + cb0[5].xy;
	o.texcoord.zw = r2.zw;
	o.texcoord1 = float2(0, 0);
	o.texcoord3 = r4;
	o.texcoord4 = r0.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[62];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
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
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(0.0, 0.0, 0.0, 0.0);
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, 0.0, 0.0, 0.0);
cb0[59] = float4(0.0, 0.0, 0.0, 0.0);
cb0[60] = float4(0.0, 0.0, 0.0, 0.0);
cb0[61] = float4(_ScatteringParams.x, _ScatteringParams.y, 0.0, 0.0);

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[10];
cb2[0] = _WorldSpaceLightPos0;
cb2[1] = _LightPositionRangeLocal;
cb2[2] = _LightProjectionParams;
cb2[3] = unity_4LightPosX0;
cb2[4] = unity_4LightPosY0;
cb2[5] = unity_4LightPosZ0;
cb2[6] = unity_4LightAtten0;
cb2[7] = unity_LightColor[0];
cb2[8] = unity_LightColor[1];
cb2[9] = unity_LightColor[2];


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.x = cb2[7].z + 1;
	r0.x = r0.x * cb2[8].x;
	r0.yz = i.texcoord3.xy * cb2[8].yz;
	r1.x = _FoamTex.Sample(sampler__FoamTex, r0.yz);
	r1.yzw = float3(0, 0, 1);
	r2.x = _FoamNormalMap.Sample(sampler__FoamNormalMap, r0.yz);
	r2.yzw = float3(0, 0, 1);
	r0.yz = r2.wy * float2(2, 2) + float2(-1, -1);
	r0.x = r0.x * r1.x;
	r2.xy = i.texcoord.xy / i.texcoord.ww;
	r3.x = _FoamMap.Sample(sampler__FoamMap, r2.xy);
	r3.yzw = float3(0, 0, 1);
	r2.xy = r2.xy / i.texcoord.ww;
	r2.x = _FoamMap.Sample(sampler__FoamMap, r2.xy);
	r2.yzw = float3(0, 0, 1);
	r0.w = r2.x * -0.0288539007;
	r0.w = exp2(r0.w);
	r0.w = -(r0.w) + 1;
	r0.w = -(r0.w) + 1;
	r0.w = min(r0.w, 1);
	r2.xyz = r3.xxx + float3(0, -0.25, -0.800000012);
	r2.xyz = saturate(r2.xyz * float3(3.33333325, 1.81818175, 5));
	r1.x = saturate(dot(r1.xyz, r2.xyz));
	r0.x = r3.x * r1.x + r0.x;
	r0.x = saturate(r3.y + r0.x);
	r0.x = r0.x * cb2[9].w;
	r0.xz = r0.xx * r0.yz;
	r0.y = 1;
	r1.x = dot(r0.xyz, r0.xyz);
	r1.w = rsqrt(r1.x);
	r1.xyz = r0.xyz * r1.www;
	r0.xyz = r1.xwz * float3(-1, 1, -1);
	r1.x = dot(r1.xyz, cb1[0].xyz);
	r1.x = max(r1.x, 0);
	r1.x = r1.x * 0.899999976;
	r0.x = dot(r0.xyz, cb1[0].xyz);
	r0.x = max(r0.x, 0);
	r0.x = r0.x * 0.5;
	r0.x = max(r0.x, r1.x);
	r0.y = -(r0.x) * r0.w + 1;
	r0.xz = r0.wy * r0.xy;
	r0.z = r0.z * r0.z;
	r0.y = r0.z * r0.y + 1;
	r0.x = r0.y * r0.x + -1;
	r0.x = cb0[61].y * r0.x + 1;
	o.xyz = r0.xxx * cb0[2].xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ForwardAdd" }
			Cull Back
			ZWrite Off
			ZTest Always
			Blend One One
			ColorMask GBA
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
	float3 texcoord6 : TEXCOORD6;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _FoamMap;
Texture2D _FoamNormalMap;
Texture2D _FoamTex;
Texture2D _LightTexture0;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__FoamMap;
SamplerState sampler__FoamNormalMap;
SamplerState sampler__FoamTex;
SamplerState sampler__LightTexture0;

float4 _LocalMapsCoords;
float4 _DetailFadeFactor;
float4 _WaterTileSizeInv;
float4 _SurfaceOffset;
float4x4 _WaterProjectorVP;
float4x4 unity_WorldToLight;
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
float4 _LightColor0;
float4 _Glossiness;
float4 _FoamParameters;
float4 _FoamShoreIntensity;
float4 _FoamTiling;
float4 _FoamNormalScale;
float4 _FoamSpecularColor;
float4 _LightSmoothnessMul;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[64];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _LocalMapsCoords;
cb0[6] = float4(_DetailFadeFactor.x, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _WaterTileSizeInv;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _SurfaceOffset;
cb0[12] = float4(_WaterProjectorVP[0][0], _WaterProjectorVP[1][0], _WaterProjectorVP[2][0], _WaterProjectorVP[3][0]);
cb0[13] = float4(_WaterProjectorVP[0][1], _WaterProjectorVP[1][1], _WaterProjectorVP[2][1], _WaterProjectorVP[3][1]);
cb0[14] = float4(_WaterProjectorVP[0][2], _WaterProjectorVP[1][2], _WaterProjectorVP[2][2], _WaterProjectorVP[3][2]);
cb0[15] = float4(_WaterProjectorVP[0][3], _WaterProjectorVP[1][3], _WaterProjectorVP[2][3], _WaterProjectorVP[3][3]);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(0.0, 0.0, 0.0, 0.0);
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, 0.0, 0.0, 0.0);
cb0[59] = float4(0.0, 0.0, 0.0, 0.0);
cb0[60] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[61] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[62] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[63] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[1];
cb2[0] = _WorldSpaceLightPos0;

float4 cb3[4];
cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb4[21];
cb4[0] = glstate_lightmodel_ambient;
cb4[1] = unity_AmbientSky;
cb4[2] = unity_AmbientEquator;
cb4[3] = unity_AmbientGround;
cb4[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	int3 r6;
	float4 r7;
	float4 r8;
	r0 = position.y * cb3[1];
	r0 = cb3[0] * position.x + r0;
	r0 = cb3[2] * position.z + r0;
	r0 = cb3[3] * position.w + r0;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r1.x = dot(r1.xyz, r1.xyz);
	r1.x = sqrt(r1.x);
	r1.xyz = r1.xxx * cb0[8].xyz + float3(-1, -1, -1);
	r1.xyz = saturate(r1.xyz * cb0[6].xxx);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r2 = r0.y * cb0[13];
	r2 = cb0[12] * r0.x + r2;
	r2 = cb0[14] * r0.z + r2;
	r2 = cb0[15] * r0.w + r2;
	r3.xz = r2.xw * float2(0.5, 0.5);
	r1.w = r2.y * cb1[5].x;
	r3.w = r1.w * 0.5;
	o.texcoord.xy = r3.zz + r3.xw;
	r3 = r0.xzxz + cb0[11].xzxz;
	r4 = r3.zwzw * cb0[8].xxyy;
	r3 = r3 * cb0[8].zzww;
	r5.xyz = float3(1, 1, 1) / r1.xyz;
	r5.xyz = r5.xyz + float3(-1, -1, -1);
	r6 = (r1.xyz >= float3(0.0500000007, 0.0500000007, 0.0500000007)) ? -1 : 0;
	if (r6.x != 0) {
		r7.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r4.xy, r5.x);
		r7.yzw = float3(0, 0, 1);
		r7.xyz = r1.xxx * r7.xyz;
	} else {
		r7.xyz = float3(0, 0, 0);
	}
	if (r6.y != 0) {
		r8.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r4.zw, r5.y);
		r8.yzw = float3(0, 0, 1);
		r7.xyz = r8.xyz * r1.yyy + r7.xyz;
	}
	if (r6.z != 0) {
		r5.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r3.xy, r5.z);
		r5.yzw = float3(0, 0, 1);
		r7.xyz = r5.xyz * r1.zzz + r7.xyz;
	}
	r1.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r3.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + r7.xyz;
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb4[18];
	r1 = cb4[17] * r0.x + r1;
	r1 = cb4[19] * r0.z + r1;
	o.sv_position = cb4[20] * r0.w + r1;
	o.texcoord2 = r0.xz * cb0[5].zz + cb0[5].xy;
	o.texcoord5 = -(r0.xyz) * cb2[0].www + cb2[0].xyz;
	r1.xyz = r0.yyy * cb0[61].xyz;
	r1.xyz = cb0[60].xyz * r0.xxx + r1.xyz;
	r1.xyz = cb0[62].xyz * r0.zzz + r1.xyz;
	o.texcoord6 = cb0[63].xyz * r0.www + r1.xyz;
	o.texcoord.zw = r2.zw;
	o.texcoord1 = float2(0, 0);
	o.texcoord3 = r4;
	o.texcoord4 = r0.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[59];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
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
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(0.0, 0.0, 0.0, 0.0);
cb0[54] = float4(0.0, 0.0, 0.0, 0.0);
cb0[55] = float4(0.0, 0.0, 0.0, 0.0);
cb0[56] = float4(0.0, 0.0, 0.0, 0.0);
cb0[57] = float4(0.0, 0.0, 0.0, 0.0);
cb0[58] = float4(0.0, _Glossiness.x, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);

float4 cb2[13];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
cb2[7] = _FoamParameters;
cb2[8] = float4(_FoamShoreIntensity.x, _FoamTiling.x, _FoamTiling.y, 0.0);
cb2[9] = float4(0.0, 0.0, 0.0, _FoamNormalScale.x);
cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
cb2[11] = _FoamSpecularColor;
cb2[12] = float4(0.0, _LightSmoothnessMul.x, 0.0, 0.0);


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	r0.xyz = i.texcoord4.xyz + -(cb1[4].xyz);
	r0.w = dot(i.texcoord5.xyz, i.texcoord5.xyz);
	r0.w = rsqrt(r0.w);
	r0.xyz = i.texcoord5.xyz * r0.www + r0.xyz;
	r1.xyz = r0.www * i.texcoord5.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.x = dot(r1.xyz, r0.xyz);
	r0.y = max(r1.y, 0);
	r0.x = max(r0.x, 0);
	r0.x = r0.x * r0.x;
	r0.z = cb2[7].z + 1;
	r0.z = r0.z * cb2[8].x;
	r1.xy = i.texcoord3.xy * cb2[8].yz;
	r2.x = _FoamTex.Sample(sampler__FoamTex, r1.xy);
	r2.yzw = float3(0, 0, 1);
	r1.x = _FoamNormalMap.Sample(sampler__FoamNormalMap, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.xy = r1.wy * float2(2, 2) + float2(-1, -1);
	r0.z = r0.z * r2.x;
	r1.zw = i.texcoord.xy / i.texcoord.ww;
	r3.x = _FoamMap.Sample(sampler__FoamMap, r1.zw);
	r3.yzw = float3(0, 0, 1);
	r4 = r3.xxx + float3(0, -0.25, -0.800000012);
	r4 = saturate(r4.xyz * float3(3.33333325, 1.81818175, 5));
	r0.w = saturate(dot(r2.xyz, r4.xyz));
	r0.z = r3.x * r0.w + r0.z;
	r0.z = saturate(r3.y + r0.z);
	r0.w = -(cb0[58].y) + cb2[11].w;
	r0.w = r0.z * r0.w + cb0[58].y;
	r0.z = r0.z * cb2[9].w;
	r1.xz = r0.zz * r1.xy;
	r0.z = -(r0.w) * cb2[12].y + 1;
	r0.x = dot(r0.xx, r0.zz);
	r0.x = r0.x + -0.5;
	r0.z = -(r0.y) + 1;
	r0.w = r0.z * r0.z;
	r0.w = r0.w * r0.w;
	r0.z = r0.z * r0.w;
	r0.z = r0.x * r0.z + 1;
	r0.x = r0.x * 0.100000001 + 1;
	r0.x = r0.x * r0.z;
	r0.x = r0.y * r0.x;
	r0.y = dot(i.texcoord6.xyz, i.texcoord6.xyz);
	r2.x = _LightTexture0.Sample(sampler__LightTexture0, r0.yy);
	r2.yzw = float3(0, 0, 1);
	r0.yzw = r2.xxx * cb0[2].xyz;
	o.xyz = r0.xxx * r0.yzw;
	r1.y = 1;
	r0.x = dot(r1.xyz, r1.xyz);
	o.w = rsqrt(r0.x);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
