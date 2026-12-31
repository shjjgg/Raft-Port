Shader "Hidden/BilateralBlur"
{
    Properties
{
        _MainTex("Texture", any) = "" {}
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _HalfResDepthBuffer ("HalfResDepthBuffer", 2D) = "white" {}
        _HalfResColor ("HalfResColor", 2D) = "white" {}
        _QuarterResColor ("QuarterResColor", 2D) = "white" {}
        _QuarterResDepthBuffer ("QuarterResDepthBuffer", 2D) = "white" {}
        _Source ("Source", 2D) = "white" {}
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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;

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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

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
	o.texcoord = i.texcoord;
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-5, 0));
	r0.yzw = float3(0, 0, 1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-6, 0));
	r1.yzw = float3(0, 0, 1);
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r3.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-7, 0));
	r3.yzw = float3(0, 0, 1);
	r4.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(-7, 0));
	r4.yzw = float3(0, 0, 1);
	r0.w = cb0[7].z * r4.x + cb0[7].w;
	r0.w = 1 / r0.w;
	r4.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r4.yzw = float3(0, 0, 1);
	r1.w = cb0[7].z * r4.x + cb0[7].w;
	r1.w = 1 / r1.w;
	r0.w = -(r0.w) + r1.w;
	r0.w = abs(r0.w) * 0.5;
	r0.w = r0.w * r0.w;
	r0.w = r0.w * -1.44269502;
	r0.w = exp2(r0.w);
	r3.w = r0.w * 0.0277537704;
	r0.w = r0.w * 0.0277537704 + 0.0854876339;
	r3.xyz = r3.xyz * r3.www;
	r2.xyz = r2.xyz * float3(0.0854876339, 0.0854876339, 0.0854876339) + r3.xyz;
	o.w = r2.w;
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(-6, 0));
	r3.yzw = float3(0, 0, 1);
	r2.w = cb0[7].z * r3.x + cb0[7].w;
	r2.w = 1 / r2.w;
	r2.w = r1.w + -(r2.w);
	r2.w = abs(r2.w) * 0.5;
	r2.w = r2.w * r2.w;
	r2.w = r2.w * -1.44269502;
	r2.w = exp2(r2.w);
	r3.x = r2.w * 0.0374063700;
	r0.w = r2.w * 0.0374063700 + r0.w;
	r1.xyz = r3.xxx * r1.xyz + r2.xyz;
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(-5, 0));
	r2.yzw = float3(0, 0, 1);
	r2.x = cb0[7].z * r2.x + cb0[7].w;
	r2.x = 1 / r2.x;
	r2.x = r1.w + -(r2.x);
	r2.x = abs(r2.x) * 0.5;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * -1.44269502;
	r2.x = exp2(r2.x);
	r2.y = r2.x * 0.0481534190;
	r0.w = r2.x * 0.0481534190 + r0.w;
	r0.xyz = r2.yyy * r0.xyz + r1.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-4, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(-4, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0592061132;
	r0.w = r1.x * 0.0592061132 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-3, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(-3, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0695286617;
	r0.w = r1.x * 0.0695286617 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-2, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(-2, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0779864416;
	r0.w = r1.x * 0.0779864416 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-1, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(-1, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0835472643;
	r0.w = r1.x * 0.0835472643 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(1, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(1, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0835472643;
	r0.w = r1.x * 0.0835472643 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(2, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(2, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0779864416;
	r0.w = r1.x * 0.0779864416 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(3, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(3, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0695286617;
	r0.w = r1.x * 0.0695286617 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(4, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(4, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0592061132;
	r0.w = r1.x * 0.0592061132 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(5, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(5, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0481534190;
	r0.w = r1.x * 0.0481534190 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(6, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(6, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0374063700;
	r0.w = r1.x * 0.0374063700 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(7, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(7, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0277537704;
	r0.w = r1.x * 0.0277537704 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	o.xyz = r0.xyz / r0.www;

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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;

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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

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
	o.texcoord = i.texcoord;
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -5));
	r0.yzw = float3(0, 0, 1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -6));
	r1.yzw = float3(0, 0, 1);
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r3.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -7));
	r3.yzw = float3(0, 0, 1);
	r4.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, -7));
	r4.yzw = float3(0, 0, 1);
	r0.w = cb0[7].z * r4.x + cb0[7].w;
	r0.w = 1 / r0.w;
	r4.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r4.yzw = float3(0, 0, 1);
	r1.w = cb0[7].z * r4.x + cb0[7].w;
	r1.w = 1 / r1.w;
	r0.w = -(r0.w) + r1.w;
	r0.w = abs(r0.w) * 0.5;
	r0.w = r0.w * r0.w;
	r0.w = r0.w * -1.44269502;
	r0.w = exp2(r0.w);
	r3.w = r0.w * 0.0277537704;
	r0.w = r0.w * 0.0277537704 + 0.0854876339;
	r3.xyz = r3.xyz * r3.www;
	r2.xyz = r2.xyz * float3(0.0854876339, 0.0854876339, 0.0854876339) + r3.xyz;
	o.w = r2.w;
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, -6));
	r3.yzw = float3(0, 0, 1);
	r2.w = cb0[7].z * r3.x + cb0[7].w;
	r2.w = 1 / r2.w;
	r2.w = r1.w + -(r2.w);
	r2.w = abs(r2.w) * 0.5;
	r2.w = r2.w * r2.w;
	r2.w = r2.w * -1.44269502;
	r2.w = exp2(r2.w);
	r3.x = r2.w * 0.0374063700;
	r0.w = r2.w * 0.0374063700 + r0.w;
	r1.xyz = r3.xxx * r1.xyz + r2.xyz;
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, -5));
	r2.yzw = float3(0, 0, 1);
	r2.x = cb0[7].z * r2.x + cb0[7].w;
	r2.x = 1 / r2.x;
	r2.x = r1.w + -(r2.x);
	r2.x = abs(r2.x) * 0.5;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * -1.44269502;
	r2.x = exp2(r2.x);
	r2.y = r2.x * 0.0481534190;
	r0.w = r2.x * 0.0481534190 + r0.w;
	r0.xyz = r2.yyy * r0.xyz + r1.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -4));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, -4));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0592061132;
	r0.w = r1.x * 0.0592061132 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -3));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, -3));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0695286617;
	r0.w = r1.x * 0.0695286617 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -2));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, -2));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0779864416;
	r0.w = r1.x * 0.0779864416 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -1));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, -1));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0835472643;
	r0.w = r1.x * 0.0835472643 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 1));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, 1));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0835472643;
	r0.w = r1.x * 0.0835472643 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 2));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, 2));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0779864416;
	r0.w = r1.x * 0.0779864416 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 3));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, 3));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0695286617;
	r0.w = r1.x * 0.0695286617 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 4));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, 4));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0592061132;
	r0.w = r1.x * 0.0592061132 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 5));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, 5));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0481534190;
	r0.w = r1.x * 0.0481534190 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 6));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, 6));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0374063700;
	r0.w = r1.x * 0.0374063700 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 7));
	r2.yzw = float3(0, 0, 1);
	r3.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy, int2(0, 7));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0277537704;
	r0.w = r1.x * 0.0277537704 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	o.xyz = r0.xyz / r0.www;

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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _HalfResDepthBuffer;
Texture2D _MainTex;

SamplerState sampler__HalfResDepthBuffer;
SamplerState sampler__MainTex;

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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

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
	o.texcoord = i.texcoord;
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-4, 0));
	r0.yzw = float3(0, 0, 1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-5, 0));
	r1.yzw = float3(0, 0, 1);
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(-5, 0));
	r2.yzw = float3(0, 0, 1);
	r0.w = cb0[7].z * r2.x + cb0[7].w;
	r0.w = 1 / r0.w;
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.w = cb0[7].z * r2.x + cb0[7].w;
	r1.w = 1 / r1.w;
	r0.w = -(r0.w) + r1.w;
	r0.w = abs(r0.w) * 0.5;
	r0.w = r0.w * r0.w;
	r0.w = r0.w * -1.44269502;
	r0.w = exp2(r0.w);
	r2.x = r0.w * 0.0388552807;
	r0.w = r0.w * 0.0388552807 + 0.119682692;
	r1.xyz = r1.xyz * r2.xxx;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.xyz = r2.xyz * float3(0.119682692, 0.119682692, 0.119682692) + r1.xyz;
	o.w = r2.w;
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(-4, 0));
	r2.yzw = float3(0, 0, 1);
	r2.x = cb0[7].z * r2.x + cb0[7].w;
	r2.x = 1 / r2.x;
	r2.x = r1.w + -(r2.x);
	r2.x = abs(r2.x) * 0.5;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * -1.44269502;
	r2.x = exp2(r2.x);
	r2.y = r2.x * 0.0582558140;
	r0.w = r2.x * 0.0582558140 + r0.w;
	r0.xyz = r2.yyy * r0.xyz + r1.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-3, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(-3, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0798255801;
	r0.w = r1.x * 0.0798255801 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-2, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(-2, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0999673903;
	r0.w = r1.x * 0.0999673903 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-1, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(-1, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.114416353;
	r0.w = r1.x * 0.114416353 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(1, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(1, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.114416353;
	r0.w = r1.x * 0.114416353 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(2, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(2, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0999673903;
	r0.w = r1.x * 0.0999673903 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(3, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(3, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0798255801;
	r0.w = r1.x * 0.0798255801 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(4, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(4, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0582558140;
	r0.w = r1.x * 0.0582558140 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(5, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(5, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0388552807;
	r0.w = r1.x * 0.0388552807 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	o.xyz = r0.xyz / r0.www;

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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _HalfResDepthBuffer;
Texture2D _MainTex;

SamplerState sampler__HalfResDepthBuffer;
SamplerState sampler__MainTex;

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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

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
	o.texcoord = i.texcoord;
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -4));
	r0.yzw = float3(0, 0, 1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -5));
	r1.yzw = float3(0, 0, 1);
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, -5));
	r2.yzw = float3(0, 0, 1);
	r0.w = cb0[7].z * r2.x + cb0[7].w;
	r0.w = 1 / r0.w;
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.w = cb0[7].z * r2.x + cb0[7].w;
	r1.w = 1 / r1.w;
	r0.w = -(r0.w) + r1.w;
	r0.w = abs(r0.w) * 0.5;
	r0.w = r0.w * r0.w;
	r0.w = r0.w * -1.44269502;
	r0.w = exp2(r0.w);
	r2.x = r0.w * 0.0388552807;
	r0.w = r0.w * 0.0388552807 + 0.119682692;
	r1.xyz = r1.xyz * r2.xxx;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.xyz = r2.xyz * float3(0.119682692, 0.119682692, 0.119682692) + r1.xyz;
	o.w = r2.w;
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, -4));
	r2.yzw = float3(0, 0, 1);
	r2.x = cb0[7].z * r2.x + cb0[7].w;
	r2.x = 1 / r2.x;
	r2.x = r1.w + -(r2.x);
	r2.x = abs(r2.x) * 0.5;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * -1.44269502;
	r2.x = exp2(r2.x);
	r2.y = r2.x * 0.0582558140;
	r0.w = r2.x * 0.0582558140 + r0.w;
	r0.xyz = r2.yyy * r0.xyz + r1.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -3));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, -3));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0798255801;
	r0.w = r1.x * 0.0798255801 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -2));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, -2));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0999673903;
	r0.w = r1.x * 0.0999673903 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -1));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, -1));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.114416353;
	r0.w = r1.x * 0.114416353 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 1));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, 1));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.114416353;
	r0.w = r1.x * 0.114416353 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 2));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, 2));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0999673903;
	r0.w = r1.x * 0.0999673903 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 3));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, 3));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0798255801;
	r0.w = r1.x * 0.0798255801 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 4));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, 4));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0582558140;
	r0.w = r1.x * 0.0582558140 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 5));
	r2.yzw = float3(0, 0, 1);
	r3.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy, int2(0, 5));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0388552807;
	r0.w = r1.x * 0.0388552807 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	o.xyz = r0.xyz / r0.www;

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
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	float4 sv_position : SV_Position;
};

struct PS_IN
{
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	noperspective float4 sv_position : SV_Position;
};

Texture2D _CameraDepthTexture;

SamplerState sampler__CameraDepthTexture;

float4 _CameraDepthTexture_TexelSize;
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
float4 cb0[3];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _CameraDepthTexture_TexelSize;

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
	float2 t1 = -0.5 * cb0[2].xy + i.texcoord;
	o.texcoord = t1;
	o.texcoord1 = float2(t1.x, t1.y + cb0[2].y);
	o.texcoord2 = float2(t1.x + cb0[2].x, t1.y);
	o.texcoord3 = t1 + cb0[2].xy;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];

	return o;

}

float frag(PS_IN i) : SV_Target
{


	float o;

	int4 r0;
	float4 r1;
	float4 r2;
	r0 = asint(i.sv_position.xyxy + i.sv_position.xyxy);
	r0 = (asfloat(r0) >= -(asfloat(r0.zwzw))) ? -1 : 0;
	r0 = (r0 != 0) ? int4(1073741824, 1073741824, 1056964608, 1056964608) : int4(-1073741824, -1073741824, -1090519040, -1090519040);
	r0.zw = asint(asfloat(r0.zw) * i.sv_position.xy);
	r0.zw = asint(frac(asfloat(r0.zw)));
	r0.xy = asint(asfloat(r0.zw) * asfloat(r0.xy));
	r0.xy = (int2)asfloat(r0.xy);
	r0.x = r0.y + r0.x;
	r0.x = (r0.x == 1) ? -1 : 0;
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(min(r1.x, r2.x));
	r0.z = asint(max(r1.x, r2.x));
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord2.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r0.w = asint(min(r1.x, r2.x));
	r1.x = max(r1.x, r2.x);
	r0.z = asint(max(asfloat(r0.z), r1.x));
	r0.y = asint(min(asfloat(r0.w), asfloat(r0.y)));
	o = (r0.x != 0) ? asfloat(r0.y) : asfloat(r0.z);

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
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	float2 texcoord4 : TEXCOORD4;
	float4 sv_position : SV_Position;
};

Texture2D _CameraDepthTexture;
Texture2D _HalfResColor;
Texture2D _HalfResDepthBuffer;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__HalfResColor;
SamplerState sampler__HalfResDepthBuffer;

float4 _HalfResDepthBuffer_TexelSize;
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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _HalfResDepthBuffer_TexelSize;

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
	float2 t1 = -0.5 * cb0[3].xy + i.texcoord;
	o.texcoord = i.texcoord;
	o.texcoord1 = t1;
	o.texcoord2 = float2(t1.x, t1.y + cb0[3].y);
	o.texcoord3 = float2(t1.x + cb0[3].x, t1.y);
	o.texcoord4 = t1 + cb0[3].xy;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	float3 r3;
	r0.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(cb0[7].z * asfloat(r0.x) + cb0[7].w);
	r0.x = asint(1 / asfloat(r0.x));
	r1.x = asint(_HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord1));
	r1.yzw = asint(float3(0, 0, 1));
	r0.y = asint(cb0[7].z * asfloat(r1.x) + cb0[7].w);
	r1.x = asint(1 / asfloat(r0.y));
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(cb0[7].z * r2.x + cb0[7].w);
	r1.y = asint(1 / asfloat(r0.y));
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord2.xy);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(cb0[7].z * r2.x + cb0[7].w);
	r1.z = asint(1 / asfloat(r0.y));
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord4.xy);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(cb0[7].z * r2.x + cb0[7].w);
	r1.w = asint(1 / asfloat(r0.y));
	r0 = asint(-(asfloat(r0.x)) + asfloat(r1.zxyw));
	r1.x = asint(dot(abs(asfloat(r0.yzxw)), float4(1, 1, 1, 1)));
	r1.x = (asfloat(r1.x) < 1.5) ? -1 : 0;
	if (r1.x != 0) {
		o.x = _HalfResColor.Sample(sampler__HalfResColor, i.texcoord.xy);
		o.yzw = float3(0, 0, 1);
	}
	if (r1.x == 0) {
		r1.x = (abs(asfloat(r0.z)) < abs(asfloat(r0.y))) ? -1 : 0;
		r2.x = asfloat(asint(abs(asfloat(r0.z))));
		r2.yz = i.texcoord3.xy;
		r3.x = asfloat(asint(abs(asfloat(r0.y))));
		r3.yz = i.texcoord1.xy;
		r1.xyz = asint((r1.xxx != 0) ? r2.xyz : r3.xyz);
		r1.w = (abs(asfloat(r0.x)) < asfloat(r1.x)) ? -1 : 0;
		r0.x = asint(abs(asfloat(r0.x)));
		r0.yz = asint(i.texcoord2.xy);
		r0.xyz = (r1.www != 0) ? r0.xyz : r1.xyz;
		r0.x = (abs(asfloat(r0.w)) < asfloat(r0.x)) ? -1 : 0;
		r0.xy = (r0.xx != 0) ? asint(i.texcoord4.xy) : r0.yz;
		o.x = _HalfResColor.Sample(sampler__HalfResColor, asfloat(r0.xy));
		o.yzw = float3(0, 0, 1);
	}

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
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	float4 sv_position : SV_Position;
};

struct PS_IN
{
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	noperspective float4 sv_position : SV_Position;
};

Texture2D _HalfResDepthBuffer;

SamplerState sampler__HalfResDepthBuffer;

float4 _HalfResDepthBuffer_TexelSize;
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
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _HalfResDepthBuffer_TexelSize;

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
	float2 t1 = -0.5 * cb0[3].xy + i.texcoord;
	o.texcoord = t1;
	o.texcoord1 = float2(t1.x, t1.y + cb0[3].y);
	o.texcoord2 = float2(t1.x + cb0[3].x, t1.y);
	o.texcoord3 = t1 + cb0[3].xy;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];

	return o;

}

float frag(PS_IN i) : SV_Target
{


	float o;

	int4 r0;
	float4 r1;
	float4 r2;
	r0 = asint(i.sv_position.xyxy + i.sv_position.xyxy);
	r0 = (asfloat(r0) >= -(asfloat(r0.zwzw))) ? -1 : 0;
	r0 = (r0 != 0) ? int4(1073741824, 1073741824, 1056964608, 1056964608) : int4(-1073741824, -1073741824, -1090519040, -1090519040);
	r0.zw = asint(asfloat(r0.zw) * i.sv_position.xy);
	r0.zw = asint(frac(asfloat(r0.zw)));
	r0.xy = asint(asfloat(r0.zw) * asfloat(r0.xy));
	r0.xy = (int2)asfloat(r0.xy);
	r0.x = r0.y + r0.x;
	r0.x = (r0.x == 1) ? -1 : 0;
	r1.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(min(r1.x, r2.x));
	r0.z = asint(max(r1.x, r2.x));
	r1.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord2.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r0.w = asint(min(r1.x, r2.x));
	r1.x = max(r1.x, r2.x);
	r0.z = asint(max(asfloat(r0.z), r1.x));
	r0.y = asint(min(asfloat(r0.w), asfloat(r0.y)));
	o = (r0.x != 0) ? asfloat(r0.y) : asfloat(r0.z);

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
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	float2 texcoord4 : TEXCOORD4;
	float4 sv_position : SV_Position;
};

Texture2D _CameraDepthTexture;
Texture2D _QuarterResColor;
Texture2D _QuarterResDepthBuffer;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__QuarterResColor;
SamplerState sampler__QuarterResDepthBuffer;

float4 _QuarterResDepthBuffer_TexelSize;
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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _QuarterResDepthBuffer_TexelSize;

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
	float2 t1 = -0.5 * cb0[4].xy + i.texcoord;
	o.texcoord = i.texcoord;
	o.texcoord1 = t1;
	o.texcoord2 = float2(t1.x, t1.y + cb0[4].y);
	o.texcoord3 = float2(t1.x + cb0[4].x, t1.y);
	o.texcoord4 = t1 + cb0[4].xy;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	float3 r3;
	r0.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(cb0[7].z * asfloat(r0.x) + cb0[7].w);
	r0.x = asint(1 / asfloat(r0.x));
	r1.x = asint(_QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord1));
	r1.yzw = asint(float3(0, 0, 1));
	r0.y = asint(cb0[7].z * asfloat(r1.x) + cb0[7].w);
	r1.x = asint(1 / asfloat(r0.y));
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(cb0[7].z * r2.x + cb0[7].w);
	r1.y = asint(1 / asfloat(r0.y));
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord2.xy);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(cb0[7].z * r2.x + cb0[7].w);
	r1.z = asint(1 / asfloat(r0.y));
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord4.xy);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(cb0[7].z * r2.x + cb0[7].w);
	r1.w = asint(1 / asfloat(r0.y));
	r0 = asint(-(asfloat(r0.x)) + asfloat(r1.zxyw));
	r1.x = asint(dot(abs(asfloat(r0.yzxw)), float4(1, 1, 1, 1)));
	r1.x = (asfloat(r1.x) < 1.5) ? -1 : 0;
	if (r1.x != 0) {
		o.x = _QuarterResColor.Sample(sampler__QuarterResColor, i.texcoord.xy);
		o.yzw = float3(0, 0, 1);
	}
	if (r1.x == 0) {
		r1.x = (abs(asfloat(r0.z)) < abs(asfloat(r0.y))) ? -1 : 0;
		r2.x = asfloat(asint(abs(asfloat(r0.z))));
		r2.yz = i.texcoord3.xy;
		r3.x = asfloat(asint(abs(asfloat(r0.y))));
		r3.yz = i.texcoord1.xy;
		r1.xyz = asint((r1.xxx != 0) ? r2.xyz : r3.xyz);
		r1.w = (abs(asfloat(r0.x)) < asfloat(r1.x)) ? -1 : 0;
		r0.x = asint(abs(asfloat(r0.x)));
		r0.yz = asint(i.texcoord2.xy);
		r0.xyz = (r1.www != 0) ? r0.xyz : r1.xyz;
		r0.x = (abs(asfloat(r0.w)) < asfloat(r0.x)) ? -1 : 0;
		r0.xy = (r0.xx != 0) ? asint(i.texcoord4.xy) : r0.yz;
		o.x = _QuarterResColor.Sample(sampler__QuarterResColor, asfloat(r0.xy));
		o.yzw = float3(0, 0, 1);
	}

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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _MainTex;
Texture2D _QuarterResDepthBuffer;

SamplerState sampler__MainTex;
SamplerState sampler__QuarterResDepthBuffer;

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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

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
	o.texcoord = i.texcoord;
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-5, 0));
	r0.yzw = float3(0, 0, 1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-6, 0));
	r1.yzw = float3(0, 0, 1);
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(-6, 0));
	r2.yzw = float3(0, 0, 1);
	r0.w = cb0[7].z * r2.x + cb0[7].w;
	r0.w = 1 / r0.w;
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.w = cb0[7].z * r2.x + cb0[7].w;
	r1.w = 1 / r1.w;
	r0.w = -(r0.w) + r1.w;
	r0.w = abs(r0.w) * 0.5;
	r0.w = r0.w * r0.w;
	r0.w = r0.w * -1.44269502;
	r0.w = exp2(r0.w);
	r2.x = r0.w * 0.0323794000;
	r0.w = r0.w * 0.0323794000 + 0.0997355729;
	r1.xyz = r1.xyz * r2.xxx;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.xyz = r2.xyz * float3(0.0997355729, 0.0997355729, 0.0997355729) + r1.xyz;
	o.w = r2.w;
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(-5, 0));
	r2.yzw = float3(0, 0, 1);
	r2.x = cb0[7].z * r2.x + cb0[7].w;
	r2.x = 1 / r2.x;
	r2.x = r1.w + -(r2.x);
	r2.x = abs(r2.x) * 0.5;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * -1.44269502;
	r2.x = exp2(r2.x);
	r2.y = r2.x * 0.0456622727;
	r0.w = r2.x * 0.0456622727 + r0.w;
	r0.xyz = r2.yyy * r0.xyz + r1.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-4, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(-4, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0604926832;
	r0.w = r1.x * 0.0604926832 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-3, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(-3, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0752843618;
	r0.w = r1.x * 0.0752843618 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-2, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(-2, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0880163312;
	r0.w = r1.x * 0.0880163312 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(-1, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(-1, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0966670290;
	r0.w = r1.x * 0.0966670290 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(1, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(1, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0966670290;
	r0.w = r1.x * 0.0966670290 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(2, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(2, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0880163312;
	r0.w = r1.x * 0.0880163312 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(3, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(3, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0752843618;
	r0.w = r1.x * 0.0752843618 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(4, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(4, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0604926832;
	r0.w = r1.x * 0.0604926832 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(5, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(5, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0456622727;
	r0.w = r1.x * 0.0456622727 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(6, 0));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(6, 0));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0323794000;
	r0.w = r1.x * 0.0323794000 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	o.xyz = r0.xyz / r0.www;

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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _MainTex;
Texture2D _QuarterResDepthBuffer;

SamplerState sampler__MainTex;
SamplerState sampler__QuarterResDepthBuffer;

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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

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
	o.texcoord = i.texcoord;
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -5));
	r0.yzw = float3(0, 0, 1);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -6));
	r1.yzw = float3(0, 0, 1);
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, -6));
	r2.yzw = float3(0, 0, 1);
	r0.w = cb0[7].z * r2.x + cb0[7].w;
	r0.w = 1 / r0.w;
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.w = cb0[7].z * r2.x + cb0[7].w;
	r1.w = 1 / r1.w;
	r0.w = -(r0.w) + r1.w;
	r0.w = abs(r0.w) * 0.5;
	r0.w = r0.w * r0.w;
	r0.w = r0.w * -1.44269502;
	r0.w = exp2(r0.w);
	r2.x = r0.w * 0.0323794000;
	r0.w = r0.w * 0.0323794000 + 0.0997355729;
	r1.xyz = r1.xyz * r2.xxx;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r2.yzw = float3(0, 0, 1);
	r1.xyz = r2.xyz * float3(0.0997355729, 0.0997355729, 0.0997355729) + r1.xyz;
	o.w = r2.w;
	r2.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, -5));
	r2.yzw = float3(0, 0, 1);
	r2.x = cb0[7].z * r2.x + cb0[7].w;
	r2.x = 1 / r2.x;
	r2.x = r1.w + -(r2.x);
	r2.x = abs(r2.x) * 0.5;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * -1.44269502;
	r2.x = exp2(r2.x);
	r2.y = r2.x * 0.0456622727;
	r0.w = r2.x * 0.0456622727 + r0.w;
	r0.xyz = r2.yyy * r0.xyz + r1.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -4));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, -4));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0604926832;
	r0.w = r1.x * 0.0604926832 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -3));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, -3));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0752843618;
	r0.w = r1.x * 0.0752843618 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -2));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, -2));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0880163312;
	r0.w = r1.x * 0.0880163312 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, -1));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, -1));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0966670290;
	r0.w = r1.x * 0.0966670290 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 1));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, 1));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0966670290;
	r0.w = r1.x * 0.0966670290 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 2));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, 2));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0880163312;
	r0.w = r1.x * 0.0880163312 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 3));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, 3));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0752843618;
	r0.w = r1.x * 0.0752843618 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 4));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, 4));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0604926832;
	r0.w = r1.x * 0.0604926832 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 5));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, 5));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0456622727;
	r0.w = r1.x * 0.0456622727 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy, int2(0, 6));
	r2.yzw = float3(0, 0, 1);
	r3.x = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, i.texcoord.xy, int2(0, 6));
	r3.yzw = float3(0, 0, 1);
	r1.x = cb0[7].z * r3.x + cb0[7].w;
	r1.x = 1 / r1.x;
	r1.x = -(r1.x) + r1.w;
	r1.x = abs(r1.x) * 0.5;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * -1.44269502;
	r1.x = exp2(r1.x);
	r1.y = r1.x * 0.0323794000;
	r0.w = r1.x * 0.0323794000 + r0.w;
	r0.xyz = r1.yyy * r2.xyz + r0.xyz;
	o.xyz = r0.xyz / r0.www;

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
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	float4 sv_position : SV_Position;
};

struct PS_IN
{
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	noperspective float4 sv_position : SV_Position;
};

Texture2D _CameraDepthTexture;

SamplerState sampler__CameraDepthTexture;

float4 _CameraDepthTexture_TexelSize;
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
float4 cb0[3];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _CameraDepthTexture_TexelSize;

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
	float2 t1 = -0.5 * cb0[2].xy + i.texcoord;
	o.texcoord = t1;
	o.texcoord1 = float2(t1.x, t1.y + cb0[2].y);
	o.texcoord2 = float2(t1.x + cb0[2].x, t1.y);
	o.texcoord3 = t1 + cb0[2].xy;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];

	return o;

}

float frag(PS_IN i) : SV_Target
{


	float o;

	int4 r0;
	float4 r1;
	float4 r2;
	r0 = asint(i.sv_position.xyxy + i.sv_position.xyxy);
	r0 = (asfloat(r0) >= -(asfloat(r0.zwzw))) ? -1 : 0;
	r0 = (r0 != 0) ? int4(1073741824, 1073741824, 1056964608, 1056964608) : int4(-1073741824, -1073741824, -1090519040, -1090519040);
	r0.zw = asint(asfloat(r0.zw) * i.sv_position.xy);
	r0.zw = asint(frac(asfloat(r0.zw)));
	r0.xy = asint(asfloat(r0.zw) * asfloat(r0.xy));
	r0.xy = (int2)asfloat(r0.xy);
	r0.x = r0.y + r0.x;
	r0.x = (r0.x == 1) ? -1 : 0;
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(min(r1.x, r2.x));
	r0.z = asint(max(r1.x, r2.x));
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord2.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r0.w = asint(min(r1.x, r2.x));
	r1.x = max(r1.x, r2.x);
	r0.z = asint(max(asfloat(r0.z), r1.x));
	r0.y = asint(min(asfloat(r0.w), asfloat(r0.y)));
	o = (r0.x != 0) ? asfloat(r0.y) : asfloat(r0.z);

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
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	float4 sv_position : SV_Position;
};

struct PS_IN
{
	float2 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float2 texcoord3 : TEXCOORD3;
	noperspective float4 sv_position : SV_Position;
};

Texture2D _HalfResDepthBuffer;

SamplerState sampler__HalfResDepthBuffer;

float4 _HalfResDepthBuffer_TexelSize;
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
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = _HalfResDepthBuffer_TexelSize;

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
	float2 t1 = -0.5 * cb0[3].xy + i.texcoord;
	o.texcoord = t1;
	o.texcoord1 = float2(t1.x, t1.y + cb0[3].y);
	o.texcoord2 = float2(t1.x + cb0[3].x, t1.y);
	o.texcoord3 = t1 + cb0[3].xy;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];

	return o;

}

float frag(PS_IN i) : SV_Target
{


	float o;

	int4 r0;
	float4 r1;
	float4 r2;
	r0 = asint(i.sv_position.xyxy + i.sv_position.xyxy);
	r0 = (asfloat(r0) >= -(asfloat(r0.zwzw))) ? -1 : 0;
	r0 = (r0 != 0) ? int4(1073741824, 1073741824, 1056964608, 1056964608) : int4(-1073741824, -1073741824, -1090519040, -1090519040);
	r0.zw = asint(asfloat(r0.zw) * i.sv_position.xy);
	r0.zw = asint(frac(asfloat(r0.zw)));
	r0.xy = asint(asfloat(r0.zw) * asfloat(r0.xy));
	r0.xy = (int2)asfloat(r0.xy);
	r0.x = r0.y + r0.x;
	r0.x = (r0.x == 1) ? -1 : 0;
	r1.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord1);
	r2.yzw = float3(0, 0, 1);
	r0.y = asint(min(r1.x, r2.x));
	r0.z = asint(max(r1.x, r2.x));
	r1.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord2.xy);
	r1.yzw = float3(0, 0, 1);
	r2.x = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r0.w = asint(min(r1.x, r2.x));
	r1.x = max(r1.x, r2.x);
	r0.z = asint(max(asfloat(r0.z), r1.x));
	r0.y = asint(min(asfloat(r0.w), asfloat(r0.y)));
	o = (r0.x != 0) ? asfloat(r0.y) : asfloat(r0.z);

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
	float2 texcoord : TEXCOORD;
	float4 sv_position : SV_Position;
};

Texture2D _HalfResColor;
Texture2D _Source;

SamplerState sampler__HalfResColor;
SamplerState sampler__Source;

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
float4 _Source_TexelSize;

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
	o.texcoord = i.texcoord;
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _Source_TexelSize;


	float4 o;

	int4 r0;
	float4 r1;
	r0.x = (cb0[5].y < 0) ? -1 : 0;
	r0.y = asint(-(i.texcoord.y) + 1);
	r0.y = (r0.x != 0) ? r0.y : asint(i.texcoord.y);
	r0.x = asint(i.texcoord.x);
	r0.x = asint(_Source.Sample(sampler__Source, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = _HalfResColor.Sample(sampler__HalfResColor, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r0.w = asint(asfloat(r0.w) * r1.w);
	o.xyz = asfloat(r0.xyz) * r1.www + r1.xyz;
	o.w = asfloat(r0.w);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
