Shader "UltimateWater/Depth/Water Depth"
{
    Properties
{
		_LocalDisplacementMap ("", 2D) = "black" {}
		_WaterTileSizeInv ("", Vector) = (180,18,600,1800)
		_SurfaceOffset ("", Vector) = (0,0,0,0)
		_WaterId ("", Vector) = (128,256,0,0)
	
        _GlobalDisplacementMap ("GlobalDisplacementMap", 2D) = "white" {}
        _GlobalDisplacementMap1 ("GlobalDisplacementMap1", 2D) = "white" {}
        _GlobalDisplacementMap2 ("GlobalDisplacementMap2", 2D) = "white" {}
        _GlobalDisplacementMap3 ("GlobalDisplacementMap3", 2D) = "white" {}
        _AdditiveMask ("AdditiveMask", 2D) = "white" {}
        _SubtractiveMask ("SubtractiveMask", 2D) = "white" {}
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite On
			ZTest Less
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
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

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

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
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	r1 = cb3[20] * r0.w + r1;
	r2.xz = r1.xw * float2(0.5, 0.5);
	r0.w = r1.y * cb1[5].x;
	r2.w = r0.w * 0.5;
	o.texcoord.xy = r2.zz + r2.xw;
	o.sv_position = r1;
	o.texcoord.zw = r1.zw;
	o.texcoord1 = r0.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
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


	float4 o;

	int4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float4 r6;
	float4 r7;
	float4 r8;
	r0 = asint(i.texcoord1.xzxz + cb0[11].xzxz);
	r1 = asfloat(r0.zwzw) * cb0[8].xxyy;
	r0 = asint(asfloat(r0) * cb0[8].zzww);
	r2 = r1;
	r3 = asfloat(r0);
	r4.xyz = int3(0, 0, 0);
	while (true) {
		r4.w = (r4.z >= 3) ? -1 : 0;
		if (r4.w != 0) break;
		r5.x = _GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r2.xy, 0);
		r5.yzw = float3(0, 0, 1);
		r6.z = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r2.zw, 0).ywxz;
		r6.xyw = float3(0, 1, 0);
		r7.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r3.xy, 0);
		r7.yzw = float3(0, 0, 1);
		r8.z = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r3.zw, 0).ywxz;
		r8.xyw = float3(0, 1, 0);
		r6.xy = r5.xz;
		r8.xy = r7.xz;
		r5 = r6 + r8;
		r5.xy = r5.zw + r5.xy;
		r4.xy = asint(-(asfloat(r4.xy)) + r5.xy);
		r2 = -(asfloat(r4.xyxy)) * cb0[8].xxyy + r2;
		r3 = -(asfloat(r4.xyxy)) * cb0[8].zzww + r3;
		r4.z = r4.z + 1;
	}
	r0.x = asint(_GlobalDisplacementMap.SampleLevel(sampler__GlobalDisplacementMap, r2.xy, 0));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = _GlobalDisplacementMap1.SampleLevel(sampler__GlobalDisplacementMap1, r2.zw, 0);
	r1.yzw = float3(0, 0, 1);
	r2.x = _GlobalDisplacementMap2.SampleLevel(sampler__GlobalDisplacementMap2, r3.xy, 0);
	r2.yzw = float3(0, 0, 1);
	r3.x = _GlobalDisplacementMap3.SampleLevel(sampler__GlobalDisplacementMap3, r3.zw, 0).xzwy;
	r3.yzw = float3(0, 1, 0);
	r3.x = asfloat(r0.y);
	r3.y = r1.y;
	r3.z = r2.y;
	r0.x = asint(dot(r3, float4(1, 1, 1, 1)));
	r0.x = asint(asfloat(r0.x) + cb0[11].y);
	r0.x = asint(asfloat(r0.x) + 0.0399999991);
	r0.x = (asfloat(r0.x) >= i.texcoord1.y) ? -1 : 0;
	if (r0.x == 0) discard;
	o = i.texcoord.z / i.texcoord.w;

	return o;

}
            ENDCG
        }
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite On
			ZTest Less
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
};

Texture2D _GlobalDisplacementMap;
Texture2D _GlobalDisplacementMap1;
Texture2D _GlobalDisplacementMap2;
Texture2D _GlobalDisplacementMap3;
Texture2D _AdditiveMask;
Texture2D _SubtractiveMask;

SamplerState sampler__GlobalDisplacementMap;
SamplerState sampler__GlobalDisplacementMap1;
SamplerState sampler__GlobalDisplacementMap2;
SamplerState sampler__GlobalDisplacementMap3;
SamplerState sampler__AdditiveMask;
SamplerState sampler__SubtractiveMask;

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
float4 _WaterId;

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

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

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
	r0.xyz = r1.xyz * cb0[11].www + r0.xyz;
	r1 = r0.y * cb3[18];
	r1 = cb3[17] * r0.x + r1;
	r1 = cb3[19] * r0.z + r1;
	r0 = cb3[20] * r0.w + r1;
	r1.xz = r0.xw * float2(0.5, 0.5);
	r1.y = r0.y * cb1[5].x;
	r1.w = r1.y * 0.5;
	o.texcoord.xy = r1.zz + r1.xw;
	o.sv_position = r0;
	o.texcoord.zw = r0.zw;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[14];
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
cb0[13] = float4(0.0, _WaterId.x, _WaterId.y, _WaterId.z);


	float4 o;

	int4 r0;
	int4 r1;
	r0.xyz = asint(i.texcoord.zxy / i.texcoord.www);
	r1.x = asint(_SubtractiveMask.Sample(sampler__SubtractiveMask, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.w = asint(asfloat(r1.x) / cb0[13].z);
	r1.x = (asfloat(r0.w) >= -(asfloat(r0.w))) ? -1 : 0;
	r0.w = asint(frac(abs(asfloat(r0.w))));
	r0.w = (r1.x != 0) ? r0.w : asint(-(asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) * cb0[13].z);
	r0.w = (asfloat(r0.w) >= cb0[13].y) ? -1 : 0;
	r1.x = (asfloat(r1.z) >= asfloat(r0.x)) ? -1 : 0;
	r1.y = (asfloat(r0.x) >= asfloat(r1.y)) ? -1 : 0;
	r1.z = asint(asfloat(r1.w) + -0.00600000005);
	r1.z = (asfloat(r1.z) < 0) ? -1 : 0;
	r1.x = r1.y & r1.x;
	r0.w = r0.w & r1.x;
	r0.w = r1.z & r0.w;
	r1.x = asint(_AdditiveMask.Sample(sampler__AdditiveMask, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.y = (asfloat(r0.x) < asfloat(r1.y)) ? -1 : 0;
	r0.z = (asfloat(r1.z) < asfloat(r0.x)) ? -1 : 0;
	o = asfloat(r0.x);
	r0.x = asint(asfloat(r1.x) / cb0[13].z);
	r0.y = r0.z | r0.y;
	r0.z = (asfloat(r0.x) >= -(asfloat(r0.x))) ? -1 : 0;
	r0.x = asint(frac(abs(asfloat(r0.x))));
	r0.x = (r0.z != 0) ? r0.x : asint(-(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * cb0[13].z);
	r0.x = (asfloat(r0.x) < cb0[13].y) ? -1 : 0;
	r0.x = r0.x | r0.y;
	r0.x = r0.w | r0.x;
	if (r0.x != 0) discard;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
