Shader "Hidden/UltimateWater-Internal-DeferredReflections"
{
    Properties
{
		_SrcBlend ("", Float) = 1
		_DstBlend ("", Float) = 1
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _CameraGBufferTexture0 ("CameraGBufferTexture0", 2D) = "white" {}
        _CameraGBufferTexture1 ("CameraGBufferTexture1", 2D) = "white" {}
        _CameraGBufferTexture2 ("CameraGBufferTexture2", 2D) = "white" {}
        _GlobalWaterLookupTex ("GlobalWaterLookupTex", 2D) = "white" {}
        _CameraReflectionsTexture ("CameraReflectionsTexture", 2D) = "white" {}
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _CameraGBufferTexture0;
Texture2D _CameraGBufferTexture1;
Texture2D _CameraGBufferTexture2;
Texture2D _GlobalWaterLookupTex;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture2;
SamplerState sampler__GlobalWaterLookupTex;
SamplerState sampler_unity_SpecCube0;

float4 _LightAsQuad;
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
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_ProbePosition;
float4 unity_SpecCube1_HDR;
float4x4 unity_CameraProjection;
float4x4 unity_CameraInvProjection;
float4x4 unity_WorldToCamera;
float4x4 unity_CameraToWorld;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_LightAsQuad.x, 0.0, 0.0, 0.0);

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

	float4 t0 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2] + cb2[3];
	float3 t1 = t0.x * cb3[9].xyz + t0.y * cb3[10].xyz + t0.z * cb3[11].xyz + t0.w * cb3[12].xyz;
	float4 t2 = t0.x * cb3[17] + t0.y * cb3[18] + t0.z * cb3[19];
	float t3 = 0.5 * (t0.w * cb3[20].w + t2.w);
	o.sv_position = t0.w * cb3[20] + t2;
	o.texcoord = float4(0.5 * (t0.w * cb3[20].x + t2.x) + t3, 0.5 * (t0.w * cb3[20].y + t2.y) * cb1[5].x + t3, t0.w * cb3[20].zw + t2.zw);
	o.texcoord1 = float3((t1.xy + i.normal.xy) * cb0[4].x - t1.xy, lerp(t1.z, i.normal.z, cb0[4].x));

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = unity_SpecCube0_BoxMax;
cb0[1] = unity_SpecCube0_BoxMin;
cb0[2] = unity_SpecCube0_ProbePosition;
cb0[3] = unity_SpecCube0_HDR;
cb0[4] = unity_SpecCube1_BoxMax;
cb0[5] = unity_SpecCube1_BoxMin;
cb0[6] = unity_SpecCube1_ProbePosition;
cb0[7] = unity_SpecCube1_HDR;

float4 cb1[22];
cb1[0] = unity_CameraWorldClipPlanes[0];
cb1[1] = unity_CameraWorldClipPlanes[1];
cb1[2] = unity_CameraWorldClipPlanes[2];
cb1[3] = unity_CameraWorldClipPlanes[3];
cb1[4] = unity_CameraWorldClipPlanes[4];
cb1[5] = unity_CameraWorldClipPlanes[5];
cb1[6] = float4(unity_CameraProjection[0][0], unity_CameraProjection[1][0], unity_CameraProjection[2][0], unity_CameraProjection[3][0]);
cb1[7] = float4(unity_CameraProjection[0][1], unity_CameraProjection[1][1], unity_CameraProjection[2][1], unity_CameraProjection[3][1]);
cb1[8] = float4(unity_CameraProjection[0][2], unity_CameraProjection[1][2], unity_CameraProjection[2][2], unity_CameraProjection[3][2]);
cb1[9] = float4(unity_CameraProjection[0][3], unity_CameraProjection[1][3], unity_CameraProjection[2][3], unity_CameraProjection[3][3]);
cb1[10] = float4(unity_CameraInvProjection[0][0], unity_CameraInvProjection[1][0], unity_CameraInvProjection[2][0], unity_CameraInvProjection[3][0]);
cb1[11] = float4(unity_CameraInvProjection[0][1], unity_CameraInvProjection[1][1], unity_CameraInvProjection[2][1], unity_CameraInvProjection[3][1]);
cb1[12] = float4(unity_CameraInvProjection[0][2], unity_CameraInvProjection[1][2], unity_CameraInvProjection[2][2], unity_CameraInvProjection[3][2]);
cb1[13] = float4(unity_CameraInvProjection[0][3], unity_CameraInvProjection[1][3], unity_CameraInvProjection[2][3], unity_CameraInvProjection[3][3]);
cb1[14] = float4(unity_WorldToCamera[0][0], unity_WorldToCamera[1][0], unity_WorldToCamera[2][0], unity_WorldToCamera[3][0]);
cb1[15] = float4(unity_WorldToCamera[0][1], unity_WorldToCamera[1][1], unity_WorldToCamera[2][1], unity_WorldToCamera[3][1]);
cb1[16] = float4(unity_WorldToCamera[0][2], unity_WorldToCamera[1][2], unity_WorldToCamera[2][2], unity_WorldToCamera[3][2]);
cb1[17] = float4(unity_WorldToCamera[0][3], unity_WorldToCamera[1][3], unity_WorldToCamera[2][3], unity_WorldToCamera[3][3]);
cb1[18] = float4(unity_CameraToWorld[0][0], unity_CameraToWorld[1][0], unity_CameraToWorld[2][0], unity_CameraToWorld[3][0]);
cb1[19] = float4(unity_CameraToWorld[0][1], unity_CameraToWorld[1][1], unity_CameraToWorld[2][1], unity_CameraToWorld[3][1]);
cb1[20] = float4(unity_CameraToWorld[0][2], unity_CameraToWorld[1][2], unity_CameraToWorld[2][2], unity_CameraToWorld[3][2]);
cb1[21] = float4(unity_CameraToWorld[0][3], unity_CameraToWorld[1][3], unity_CameraToWorld[2][3], unity_CameraToWorld[3][3]);

float4 cb2[7];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;
cb2[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb2[5] = _ProjectionParams;
cb2[6] = _ScreenParams;


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	float4 r5;
	float3 r6;
	float3 r7;
	float3 r8;
	int3 r9;
	r0.x = cb0[5].z / i.texcoord1.z;
	r0.xyz = r0.xxx * i.texcoord1.xyz;
	r1.xy = asint(i.texcoord.xy / i.texcoord.ww);
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, asfloat(r1.xy));
	r2.yzw = float3(0, 0, 1);
	r0.w = cb0[7].x * r2.x + cb0[7].y;
	r0.w = 1 / r0.w;
	r0.xyz = r0.www * r0.xyz;
	r2.xyz = r0.yyy * cb1[19].xyz;
	r0.xyw = cb1[18].xyz * r0.xxx + r2.xyz;
	r0.xyz = cb1[20].xyz * r0.zzz + r0.xyw;
	r0.xyz = r0.xyz + cb1[21].xyz;
	r2.y = _CameraGBufferTexture0.Sample(sampler__CameraGBufferTexture0, asfloat(r1.xy)).wxyz;
	r2.xzw = float3(1, 0, 0);
	r3.x = _CameraGBufferTexture1.Sample(sampler__CameraGBufferTexture1, asfloat(r1.xy));
	r3.yzw = float3(0, 0, 1);
	r1.x = asint(_CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r2.y = 0.375;
	r2.x = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, r2.xy, 0);
	r2.yzw = float3(0, 0, 1);
	r1.xyz = asint(asfloat(r1.xyz) * float3(2, 2, 2) + float3(-1, -1, -1));
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r4 = r0.xyz + -(cb0[4].xyz);
	r0.w = dot(r4.xyz, r4.xyz);
	r0.w = rsqrt(r0.w);
	r4 = r0.www * r4.xyz;
	r0.w = max(r3.y, r3.x);
	r0.w = max(r3.z, r0.w);
	r0.w = -(r0.w) + 1;
	r1.w = asint(dot(r4.xyz, asfloat(r1.xyz)));
	r1.w = asint(asfloat(r1.w) + asfloat(r1.w));
	r5.xzw = asfloat(r1.xzy) * -(asfloat(r1.www)) + r4.xzy;
	r5.y = abs(r5.w);
	r1.w = (0 < cb2[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r6 = cb2[1].xyz + -(cb2[6].www);
		r7 = cb2[0].xyz + cb2[6].www;
		r1.w = asint(dot(r5.xyz, r5.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r8 = asfloat(r1.www) * r5.xyz;
		r7 = -(r0.xyz) + r7.xyz;
		r7 = r7.xyz / r8.xyz;
		r6 = -(r0.xyz) + r6.xyz;
		r6 = r6.xyz / r8.xyz;
		r9 = (float3(0, 0, 0) < r8.xyz) ? -1 : 0;
		r6 = (r9.xyz != 0) ? r7.xyz : r6.xyz;
		r1.w = asint(min(r6.y, r6.x));
		r1.w = asint(min(r6.z, asfloat(r1.w)));
		r6 = r0.xyz + -(cb2[2].xyz);
		r5.xyz = r8.xyz * asfloat(r1.www) + r6.xyz;
	}
	r1.w = asint(-(r3.w) + 1);
	r2.w = -(asfloat(r1.w)) * 0.699999988 + 1.70000005;
	r2.w = asfloat(r1.w) * r2.w;
	r2.w = r2.w * 7;
	r5.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r5.xyz, r2.w);
	r5.yzw = float3(0, 0, 1);
	r2.w = r5.w + -1;
	r2.w = cb2[3].w * r2.w + 1;
	r2.w = log2(r2.w);
	r2.w = r2.w * cb2[3].y;
	r2.w = exp2(r2.w);
	r2.w = r2.w * cb2[3].x;
	r5.xyz = r5.xyz * r2.www;
	r1.x = asint(dot(asfloat(r1.xyz), -(r4.xyz)));
	r1.y = asint(asfloat(r1.w) * asfloat(r1.w));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y) + 1);
	r1.y = asint(1 / asfloat(r1.y));
	r0.w = -(r0.w) + r3.w;
	r0.w = saturate(r0.w + 1);
	r1.yzw = asint(r5.xyz * asfloat(r1.yyy));
	r1.x = asint(-(abs(asfloat(r1.x))) + 1);
	r2.w = asfloat(r1.x) * asfloat(r1.x);
	r2.w = r2.w * r2.w;
	r1.x = asint(asfloat(r1.x) * r2.w);
	r4 = -(r3.xyz) + r0.www;
	r3.xyz = asfloat(r1.xxx) * r4.xyz + r3.xyz;
	r1.xyz = asint(asfloat(r1.yzw) * r3.xyz);
	r3.xyz = r0.xyz + -(cb2[0].xyz);
	r0.xyz = -(r0.xyz) + cb2[1].xyz;
	r0.xyz = max(r0.xyz, r3.xyz);
	r0.xyz = max(r0.xyz, float3(0, 0, 0));
	r0.x = dot(r0.xyz, r0.xyz);
	r0.x = sqrt(r0.x);
	r0.x = r0.x / cb2[6].w;
	o.w = saturate(-(r0.x) + 1);
	o.xyz = r2.xyz * asfloat(r1.xyz);

	return o;

}
            ENDCG
        }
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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _CameraReflectionsTexture;

SamplerState sampler__CameraReflectionsTexture;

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
	o.texcoord = 0.5 * float2(t0.w * cb2[20].x + t1.x, (t0.w * cb2[20].y + t1.y) * cb0[5].x) + t2;
	o.sv_position = t0.w * cb2[20] + t1;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float4 r0;
	r0.x = _CameraReflectionsTexture.Sample(sampler__CameraReflectionsTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	o = exp2(-(r0));

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
