Shader "Shader Forge/ParticleShader"
{
    Properties
{
		_MainTex ("MainTex", 2D) = "white" {}
		_TintColor ("Color", Vector) = (1,1,1,1)
		_Softness ("Softness", Range(0, 1)) = 0
		_LightOpacityPower ("LightOpacityPower", Range(1, 10)) = 1
		_OpacityClamp ("OpacityClamp", Range(0, 0.2)) = 0
		_OpacityMultiply ("OpacityMultiply", Range(1, 10)) = 1
		_Fresnel_Exp ("Fresnel_Exp", Float) = 2
		[MaterialToggle] _Fresnel ("Fresnel", Float) = 0
		[HideInInspector] _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.5
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
	float2 texcoord : TEXCOORD;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float4 color : COLOR;
	float4 texcoord3 : TEXCOORD3;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;

float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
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
float4 _MainTex_ST;
float4 _TintColor;
float4 _Softness;
float4 _LightOpacityPower;
float4 _OpacityClamp;
float4 _OpacityMultiply;
float4 _Fresnel_Exp;
float4 _Fresnel;
float4 _ZBufferParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb0[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb0[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb1[7];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;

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

	float t0 = dot(i.normal, cb1[4].xyz);
	float t1 = dot(i.normal, cb1[5].xyz);
	float t2 = dot(i.normal, cb1[6].xyz);
	float4 t3 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2];
	float4 t4 = t3 + cb1[3];
	float4 t5 = t4.x * cb2[17] + t4.y * cb2[18] + t4.z * cb2[19];
	float t6 = 0.5 * (t4.w * cb2[20].w + t5.w);
	o.sv_position = t4.w * cb2[20] + t5;
	o.texcoord = i.texcoord;
	o.texcoord1 = i.position.w * cb1[3] + t3;
	o.texcoord2 = normalize(float3(t0, t1, t2));
	o.color = i.color;
	o.texcoord3 = float4(0.5 * (t4.w * cb2[20].x + t5.x) + t6, 0.5 * (t4.w * cb2[20].y + t5.y) * cb0[5].x + t6, -(t4.x * cb2[9].z + t4.y * cb2[10].z + t4.z * cb2[11].z + t4.w * cb2[12].z), t4.w * cb2[20].w + t5.w);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[7];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = _MainTex_ST;
cb0[4] = _TintColor;
cb0[5] = float4(_Softness.x, _LightOpacityPower.x, _OpacityClamp.x, _OpacityMultiply.x);
cb0[6] = float4(_Fresnel_Exp.x, _Fresnel.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	r0.xyz = -(i.texcoord1.xyz) + cb1[4].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(i.texcoord2.xyz, i.texcoord2.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = r0.www * i.texcoord2.xyz;
	r0.x = dot(r1.xyz, r0.xyz);
	r0.x = max(r0.x, 0);
	r0.x = -(r0.x) + 1;
	r0.x = log2(r0.x);
	r0.x = r0.x * cb0[6].x;
	r0.x = exp2(r0.x);
	r0.y = cb0[2].y + cb0[2].x;
	r0.y = r0.y + cb0[2].z;
	r0.y = r0.y * 0.333333343;
	r0.y = log2(r0.y);
	r0.y = r0.y * cb0[5].y;
	r0.y = exp2(r0.y);
	r0.y = max(r0.y, cb0[5].z);
	r0.y = min(r0.y, 1);
	r0.zw = i.texcoord3.xy / i.texcoord3.ww;
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, r0.zw);
	r1.yzw = float3(0, 0, 1);
	r0.z = cb1[7].z * r1.x + cb1[7].w;
	r0.z = 1 / r0.z;
	r0.z = r0.z + -(cb1[5].y);
	r0.w = i.texcoord3.z + -(cb1[5].y);
	r0.zw = max(r0.zw, float2(0, 0));
	r0.z = -(r0.w) + r0.z;
	r0.z = saturate(r0.z / cb0[5].x);
	r1.xy = i.texcoord.xy * cb0[3].xy + cb0[3].zw;
	r1.x = _MainTex.Sample(sampler__MainTex, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1 = r1 * i.color;
	r0.w = r1.w * cb0[4].w;
	o.xyz = r1.xyz * cb0[4].xyz;
	r0.z = r0.z * r0.w;
	r0.y = r0.y * r0.z;
	r0.y = r0.y * cb0[5].w;
	r0.x = r0.y * r0.x + -(r0.y);
	o.w = saturate(cb0[6].y * r0.x + r0.y);

	return o;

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
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
	float2 texcoord : TEXCOORD;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float4 color : COLOR;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
};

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

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[7];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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

	float t0 = dot(i.normal, cb2[4].xyz);
	float t1 = dot(i.normal, cb2[5].xyz);
	float t2 = dot(i.normal, cb2[6].xyz);
	float4 t3 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2];
	float4 t4 = t3 + cb2[3];
	float4 t5 = t4.x * cb3[17] + t4.y * cb3[18] + t4.z * cb3[19];
	float t6 = 0.5 * (t4.w * cb3[20].w + t5.w);
	o.sv_position = t4.w * cb3[20] + t5;
	o.texcoord = i.texcoord;
	o.texcoord1 = i.position.w * cb2[3] + t3;
	o.texcoord2 = normalize(float3(t0, t1, t2));
	o.color = i.color;
	o.texcoord3 = float4(0.5 * (t4.w * cb3[20].x + t5.x) + t6, 0.5 * (t4.w * cb3[20].y + t5.y) * cb1[5].x + t6, -(t4.x * cb3[9].z + t4.y * cb3[10].z + t4.z * cb3[11].z + t4.w * cb3[12].z), t4.w * cb3[20].w + t5.w);
	o.texcoord4 = (i.position.w * cb2[3].x + t3.x) * cb0[2].xyz + (i.position.w * cb2[3].y + t3.y) * cb0[3].xyz + (i.position.w * cb2[3].z + t3.z) * cb0[4].xyz + (i.position.w * cb2[3].w + t3.w) * cb0[5].xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return 0;

}
            ENDCG
        }
    }
    Fallback Off
}
