Shader "UltimateWater/Foam/Global"
{
    Properties
{
		_MainTex ("Texture", 2D) = "black" {}
		_FoamParameters ("Foam Parameters", Vector) = (0, 0, 0, 0)
	
        _DisplacementMap0 ("DisplacementMap0", 2D) = "white" {}
        _DisplacementMap1 ("DisplacementMap1", 2D) = "white" {}
        _DisplacementMap2 ("DisplacementMap2", 2D) = "white" {}
        _DisplacementMap3 ("DisplacementMap3", 2D) = "white" {}
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	float2 texcoord4 : TEXCOORD4;
};

Texture2D _DisplacementMap0;
Texture2D _DisplacementMap1;
Texture2D _DisplacementMap2;
Texture2D _DisplacementMap3;
Texture2D _MainTex;

SamplerState sampler__DisplacementMap0;
SamplerState sampler__DisplacementMap1;
SamplerState sampler__DisplacementMap2;
SamplerState sampler__DisplacementMap3;
SamplerState sampler__MainTex;

float4 _MainTex_TexelSize;
float4 _SampleDir1;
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
float4 _FoamParameters;
float4 _FoamIntensity;

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
cb0[5] = _SampleDir1;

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

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2] + cb1[3];
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord = -0.00000199999999 * cb0[5].zw + i.texcoord;
	o.texcoord1 = float2(i.texcoord.x + cb0[4].x, i.texcoord.y);
	o.texcoord2 = float2(i.texcoord.x, i.texcoord.y + cb0[4].x);
	o.texcoord3 = float2(i.texcoord.x - cb0[4].x, i.texcoord.y);
	o.texcoord4 = float2(i.texcoord.x, i.texcoord.y - cb0[4].x);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _FoamParameters;
cb0[7] = _FoamIntensity;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.x = _DisplacementMap0.Sample(sampler__DisplacementMap0, i.texcoord1);
	r0.yzw = float3(0, 0, 1);
	r1.x = _DisplacementMap0.Sample(sampler__DisplacementMap0, i.texcoord3);
	r1.yzw = float3(0, 0, 1);
	r0.xz = -(r0.xz) + r1.xz;
	r1.x = _DisplacementMap0.Sample(sampler__DisplacementMap0, i.texcoord2.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _DisplacementMap0.Sample(sampler__DisplacementMap0, i.texcoord4.xy);
	r2.yzw = float3(0, 0, 1);
	r0.y = -(r1.z) + r2.z;
	r0.xyz = r0.xyz * cb0[7].xxx;
	r0.z = r0.z * -0.699999988;
	r0.xy = r0.xy * float2(-0.699999988, -0.699999988) + float2(1, 1);
	r0.z = r0.z * r0.z;
	r0.x = r0.x * r0.y + -(r0.z);
	r0.x = -(r0.x) + 0.939999998;
	r0.x = max(r0.x, 0);
	r1.x = _DisplacementMap1.Sample(sampler__DisplacementMap1, i.texcoord1);
	r1.yzw = float3(0, 0, 1);
	r2.x = _DisplacementMap1.Sample(sampler__DisplacementMap1, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r1.xz = -(r1.xz) + r2.xz;
	r2.x = _DisplacementMap1.Sample(sampler__DisplacementMap1, i.texcoord2.xy);
	r2.yzw = float3(0, 0, 1);
	r3.x = _DisplacementMap1.Sample(sampler__DisplacementMap1, i.texcoord4.xy);
	r3.yzw = float3(0, 0, 1);
	r1.y = -(r2.z) + r3.z;
	r1.xyz = r1.xyz * cb0[7].yyy;
	r1.z = r1.z * -0.699999988;
	r1.xy = r1.xy * float2(-0.699999988, -0.699999988) + float2(1, 1);
	r1.z = r1.z * r1.z;
	r1.x = r1.x * r1.y + -(r1.z);
	r1.x = -(r1.x) + 0.939999998;
	r0.y = max(r1.x, 0);
	r1.x = _DisplacementMap2.Sample(sampler__DisplacementMap2, i.texcoord1);
	r1.yzw = float3(0, 0, 1);
	r2.x = _DisplacementMap2.Sample(sampler__DisplacementMap2, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r1.xz = -(r1.xz) + r2.xz;
	r2.x = _DisplacementMap2.Sample(sampler__DisplacementMap2, i.texcoord2.xy);
	r2.yzw = float3(0, 0, 1);
	r3.x = _DisplacementMap2.Sample(sampler__DisplacementMap2, i.texcoord4.xy);
	r3.yzw = float3(0, 0, 1);
	r1.y = -(r2.z) + r3.z;
	r1.xyz = r1.xyz * cb0[7].zzz;
	r1.z = r1.z * -0.699999988;
	r1.xy = r1.xy * float2(-0.699999988, -0.699999988) + float2(1, 1);
	r1.z = r1.z * r1.z;
	r1.x = r1.x * r1.y + -(r1.z);
	r1.x = -(r1.x) + 0.939999998;
	r0.z = max(r1.x, 0);
	r1.x = _DisplacementMap3.Sample(sampler__DisplacementMap3, i.texcoord1);
	r1.yzw = float3(0, 0, 1);
	r2.x = _DisplacementMap3.Sample(sampler__DisplacementMap3, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r1.xz = -(r1.xz) + r2.xz;
	r2.x = _DisplacementMap3.Sample(sampler__DisplacementMap3, i.texcoord2.xy);
	r2.yzw = float3(0, 0, 1);
	r3.x = _DisplacementMap3.Sample(sampler__DisplacementMap3, i.texcoord4.xy);
	r3.yzw = float3(0, 0, 1);
	r1.y = -(r2.z) + r3.z;
	r1.xyz = r1.xyz * cb0[7].www;
	r1.z = r1.z * -0.699999988;
	r1.xy = r1.xy * float2(-0.699999988, -0.699999988) + float2(1, 1);
	r1.z = r1.z * r1.z;
	r1.x = r1.x * r1.y + -(r1.z);
	r1.x = -(r1.x) + 0.939999998;
	r0.w = max(r1.x, 0);
	r1.x = cb0[6].x * 6;
	r0 = r0 * r1.x;
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	o = r1 * cb0[6].w + r0;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
};

Texture2D _MainTex;

SamplerState sampler__MainTex;

float4 _WaterTileSizeInvSRT;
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
float4 _FoamParameters;

VS_OUT vert(VS_IN i)
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(_WaterTileSizeInvSRT.x, 0.0, 0.0, 0.0);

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

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2] + cb1[3];
	float t1 = lerp(0.200000003 * cb0[9].x, 0.0750000030, 0.00300000003);
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord = float2(t1, 0.000225000011) + i.texcoord;
	o.texcoord1 = i.texcoord - float2(t1, 0.000225000011);
	o.texcoord2 = i.texcoord + float2(0.000225000011, t1);
	o.texcoord3 = i.texcoord - float2(0.000225000011, t1);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[7];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _FoamParameters;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r1.yzw = float3(0, 0, 1);
	r0.xy = r0.xz + -(r1.xz);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord2.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r0.z = r1.z + -(r2.z);
	r0.xyz = r0.xyz * cb0[6].yyy;
	r0.w = abs(r0.y);
	r1.xyz = r0.xwz + float3(1, 0, 1);
	o.xyz = r0.xwz + float3(0.25, 0, 0.25);
	r0.x = r1.z * r1.x;
	r0.x = r1.y * r1.y + -(r0.x);
	r0.x = r0.x + 0.939999998;
	o.w = max(r0.x, 0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
