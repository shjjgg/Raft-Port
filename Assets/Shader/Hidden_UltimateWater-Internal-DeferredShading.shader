Shader "Hidden/UltimateWater-Internal-DeferredShading"
{
    Properties
{
		_LightTexture0 ("", any) = "" {}
		_LightTextureB0 ("", 2D) = "" {}
		_ShadowMapTexture ("", any) = "" {}
		_SrcBlend ("", Float) = 1
		_DstBlend ("", Float) = 1
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _CameraGBufferTexture0 ("CameraGBufferTexture0", 2D) = "white" {}
        _CameraGBufferTexture1 ("CameraGBufferTexture1", 2D) = "white" {}
        _CameraGBufferTexture2 ("CameraGBufferTexture2", 2D) = "white" {}
        _GlobalWaterLookupTex ("GlobalWaterLookupTex", 2D) = "white" {}
        _WaterlessDepthTexture ("WaterlessDepthTexture", 2D) = "white" {}
        _LightBuffer ("LightBuffer", 2D) = "white" {}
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
Texture2D _LightTextureB0;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture2;
SamplerState sampler__GlobalWaterLookupTex;
SamplerState sampler__LightTextureB0;
SamplerState sampler__WaterlessDepthTexture;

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
float4 _LightPos;
float4 _LightColor;
float4 _MainWaterWrapSubsurfaceScatteringPack;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;
float4x4 unity_CameraProjection;
float4x4 unity_CameraInvProjection;
float4x4 unity_WorldToCamera;
float4x4 unity_CameraToWorld;
float4 _AbsorptionColor;

VS_OUT vert(VS_IN i)
{
float4 cb0[3];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(_LightAsQuad.x, 0.0, 0.0, 0.0);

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
	o.texcoord1 = float3((t1.xy + i.normal.xy) * cb0[2].x - t1.xy, lerp(t1.z, i.normal.z, cb0[2].x));

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[63];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _LightPos;
cb0[5] = _LightColor;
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
cb0[61] = float4(0.0, 0.0, 0.0, 0.0);
cb0[62] = _MainWaterWrapSubsurfaceScatteringPack;

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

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

float4 cb3[2];
cb3[0] = float4(0.0, 0.0, 0.0, 0.0);
cb3[1] = float4(_AbsorptionColor.x, _AbsorptionColor.y, _AbsorptionColor.z, 0.0);


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	float4 r5;
	float4 r6;
	float4 r7;
	float4 r8;
	float4 r9;
	float4 r10;
	float4 r11;
	float4 r12;
	r0.x = asint(cb1[5].z / i.texcoord1.z);
	r0.xyz = asint(asfloat(r0.xxx) * i.texcoord1.xyz);
	r1.xy = asint(i.texcoord.xy / i.texcoord.ww);
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, asfloat(r1.xy));
	r2.yzw = float3(0, 0, 1);
	r1.zw = asint(cb1[7].xz * r2.xx + cb1[7].yw);
	r1.zw = asint(float2(1, 1) / asfloat(r1.zw));
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r1.zzz));
	r2.xyz = asfloat(r0.yyy) * cb2[19].xyz;
	r0.xyw = asint(cb2[18].xyz * asfloat(r0.xxx) + r2.xyz);
	r0.xyz = asint(cb2[20].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(asfloat(r0.xyz) + cb2[21].xyz);
	r2.xyz = asfloat(r0.xyz) + -(cb1[4].xyz);
	r0.xyz = asint(asfloat(r0.xyz) + -(cb0[4].xyz));
	r0.w = asint(dot(r2.xyz, r2.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r2.xyz = asfloat(r0.www) * r2.xyz;
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r1.z = asint(rsqrt(asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) * cb0[4].w);
	r3.x = _LightTextureB0.Sample(sampler__LightTextureB0, asfloat(r0.ww));
	r3.yzw = float3(0, 0, 1);
	r3.xyz = r3.xxx * cb0[5].xyz;
	r4 = asfloat(r0.xyz) * asfloat(r1.zzz);
	r0.xyz = asint(-(asfloat(r0.xyz)) * asfloat(r1.zzz) + -(r2.xyz));
	r0.w = asint(dot(-(r4.xyz), r2.xyz));
	r1.z = (asfloat(r0.w) < 0) ? -1 : 0;
	r2.w = asfloat(r0.w) * -0.25;
	r0.w = (r1.z != 0) ? asint(r2.w) : r0.w;
	r1.z = asint(asfloat(r0.w) * asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) * asfloat(r1.z));
	r0.w = asint(asfloat(r0.w) * 0.860000014 + 0.140000001);
	r5.x = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, asfloat(r1.xy));
	r5.yzw = float3(0, 0, 1);
	r5.xyz = r5.xyz * float3(2, 2, 2) + float3(-1, -1, -1);
	r1.z = (r5.w < 0.5) ? -1 : 0;
	r2.w = dot(r5.xyz, r5.xyz);
	r2.w = rsqrt(r2.w);
	r5.xyz = r2.www * r5.xyz;
	r2.w = dot(r5.xyz, -(r4.xyz));
	r3.w = abs(r2.w) * 0.524999976 + 1.22500002;
	r2.w = max(r2.w, 0);
	r2.w = r2.w + cb0[62].z;
	r0.w = asint(asfloat(r0.w) * r3.w);
	r6.yzw = float3(0.875, 0.375, 0.125);
	r7.x = _CameraGBufferTexture0.Sample(sampler__CameraGBufferTexture0, asfloat(r1.xy));
	r7.yzw = float3(0, 0, 1);
	r6.x = r7.w;
	r8.x = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, r6.xw, 0);
	r8.yzw = float3(0, 0, 1);
	r8 = r8 * float4(-2.88539004, -2.88539004, -2.88539004, 0.0399999991);
	r8.xyz = exp2(r8.xyz);
	r8.xyz = asfloat(r0.www) * r8.xyz;
	r8.xyz = r3.xyz * r8.xyz;
	r9.x = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, r6.xy, 0);
	r9.yzw = float3(0, 0, 1);
	r6.x = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, r6.xz, 0);
	r6.yzw = float3(0, 0, 1);
	r0.w = asint(r7.y * r9.x);
	r6.x = asfloat(r0.w) / r9.y;
	r6.yz = r7.yz;
	r7.yzw = r8.xyz * r6.xyz;
	r6.xyz = r3.xyz * r6.xyz;
	r7.yzw = r6.www * r7.yzw;
	r0.w = asint(dot(r5.xyz, -(r2.xyz)));
	r10.x = max(asfloat(r0.w), 0);
	r0.w = asint(-(r10.x) * r10.x + 1);
	r2.x = -(asfloat(r0.w)) * 1.77777696 + 1;
	r0.w = (0.562500238 >= asfloat(r0.w)) ? -1 : 0;
	r2.x = sqrt(r2.x);
	r11.x = (r0.w != 0) ? r2.x : r10.x;
	r0.w = ~r0.w;
	r0.w = r0.w & r1.z;
	r11.yzw = float3(0.0204000007, 0.0204000007, 0.0204000007);
	r12.x = _CameraGBufferTexture1.Sample(sampler__CameraGBufferTexture1, asfloat(r1.xy));
	r12.yzw = float3(0, 0, 1);
	r10.yzw = r12.xyz;
	r11 = (r1.z != 0) ? r11 : r10;
	r2.x = max(r12.y, r12.x);
	r2.x = max(r12.z, r2.x);
	r2.x = -(r2.x) + 1;
	r2.x = r12.w * r9.w + -(r2.x);
	r2.y = -(r12.w) * r9.w + 1;
	r2.x = saturate(r2.x + 1);
	r8.xyz = -(r11.yzw) + r2.xxx;
	r2.x = -(r11.x) + 1;
	r2.z = r2.x * r2.x;
	r2.z = r2.z * r2.z;
	r2.x = r2.x * r2.z;
	r8.xyz = r2.xxx * r8.xyz + r11.yzw;
	r8.xyz = -(r8.xyz) + float3(1, 1, 1);
	r8.xyz = (r0.www != 0) ? float3(0, 0, 0) : r8.xyz;
	r7.yzw = r7.yzw * r8.xyz;
	r2.xz = r5.xz * r8.ww + asfloat(r1.xy);
	r8.xy = r5.xz * r8.ww;
	r9.x = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, r2.xz, 0);
	r9.yzw = float3(0, 0, 1);
	r0.w = asint(cb1[7].z * r9.x + cb1[7].w);
	r0.w = asint(1 / asfloat(r0.w));
	r0.w = asint(-(asfloat(r1.w)) + asfloat(r0.w));
	r0.w = asint(saturate(asfloat(r0.w) * 4));
	r1.xy = asint(r8.xy * asfloat(r0.ww) + asfloat(r1.xy));
	r8.x = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, asfloat(r1.xy));
	r8.yzw = float3(0, 0, 1);
	r0.w = asint(cb1[7].z * r8.x + cb1[7].w);
	r0.w = asint(1 / asfloat(r0.w));
	r0.w = asint(-(asfloat(r1.w)) + asfloat(r0.w));
	r1.xyw = asint(asfloat(r0.www) * -(cb3[1].xyz));
	r1.xyw = asint(asfloat(r1.xyw) * float3(1.44269502, 1.44269502, 1.44269502));
	r1.xyw = asint(exp2(asfloat(r1.xyw)));
	r1.xyw = asint(min(asfloat(r1.xyw), float3(1, 1, 1)));
	r1.xyw = asint(-(asfloat(r1.xyw)) + float3(1, 1, 1));
	r0.w = asint(-(r2.w) * cb0[62].w + 1);
	r2.x = r2.w * cb0[62].w;
	r2.z = asfloat(r0.w) * asfloat(r0.w);
	r2.z = r2.z * r2.z;
	r0.w = asint(asfloat(r0.w) * r2.z);
	r2.z = dot(asfloat(r0.xyz), asfloat(r0.xyz));
	r2.z = rsqrt(r2.z);
	r0.xyz = asint(asfloat(r0.xyz) * r2.zzz);
	r2.z = dot(-(r4.xyz), asfloat(r0.xyz));
	r0.x = asint(dot(r5.xyz, asfloat(r0.xyz)));
	r0.x = asint(max(asfloat(r0.x), 0));
	r0.x = asint(log2(asfloat(r0.x)));
	r0.y = asint(max(r2.z, 0));
	r0.z = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.y = asint(-(asfloat(r0.y)) + 1);
	r0.z = asint(dot(asfloat(r0.zz), r2.yy));
	r0.z = asint(asfloat(r0.z) + -0.5);
	r0.w = asint(asfloat(r0.z) * asfloat(r0.w) + 1);
	r2.z = -(r10.x) + 1;
	r2.w = r2.z * r2.z;
	r2.w = r2.w * r2.w;
	r2.z = r2.z * r2.w;
	r0.z = asint(asfloat(r0.z) * r2.z + 1);
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r0.z = asint(r2.x * asfloat(r0.z));
	r4 = asfloat(r0.zzz) * r6.xyz;
	r1.xyw = asint(r7.yzw * asfloat(r1.xyw) + -(r4.xyz));
	r1.xyw = asint(r7.xxx * asfloat(r1.xyw) + r4.xyz);
	r0.z = asint(r2.y * 0.797884583);
	r0.w = asint(-(r2.y) * 0.797884583 + 1);
	r2.y = r2.y * r2.y;
	r2.y = r2.y * r2.y;
	r2.y = max(r2.y, 0.0000999999975);
	r2.y = 2 / r2.y;
	r2.y = r2.y + -2;
	r2.y = max(r2.y, 0.0000999999975);
	r2.z = r10.x * asfloat(r0.w) + asfloat(r0.z);
	r0.z = asint(r2.x * asfloat(r0.w) + asfloat(r0.z));
	r0.z = asint(asfloat(r0.z) * r2.z + 0.00000999999975);
	r0.z = asint(1 / asfloat(r0.z));
	r0.x = asint(asfloat(r0.x) * r2.y);
	r0.w = asint(r2.y + 2);
	r0.zw = asint(asfloat(r0.zw) * float2(0.25, 0.159154937));
	r0.x = asint(exp2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.w) * asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * asfloat(r0.z));
	r0.x = asint(asfloat(r0.x) * 0.0795774683);
	r0.x = asint(r2.x * asfloat(r0.x));
	r0.x = asint(max(asfloat(r0.x), 0));
	r0.x = (r1.z != 0) ? 0 : r0.x;
	r0.xzw = asint(r3.xyz * asfloat(r0.xxx));
	r1.z = asint(asfloat(r0.y) * asfloat(r0.y));
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r0.y = asint(asfloat(r0.y) * asfloat(r1.z));
	r2.xyz = -(r12.xyz) + float3(1, 1, 1);
	r2.xyz = r2.xyz * asfloat(r0.yyy) + r12.xyz;
	r0.xyz = asint(asfloat(r0.xzw) * r2.xyz + asfloat(r1.xyw));
	r0.w = 1065353216;
	o = exp2(-(asfloat(r0)));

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
};

Texture2D _LightBuffer;

SamplerState sampler__LightBuffer;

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

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb1[21];
cb1[0] = glstate_lightmodel_ambient;
cb1[1] = unity_AmbientSky;
cb1[2] = unity_AmbientEquator;
cb1[3] = unity_AmbientGround;
cb1[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = i.position.x * cb0[0] + i.position.y * cb0[1] + i.position.z * cb0[2] + cb0[3];
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float4 r0;
	r0.x = _LightBuffer.Sample(sampler__LightBuffer, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r0 = log2(r0);
	o = -(r0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
