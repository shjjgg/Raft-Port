Shader "ParticleShader"
{
    Properties
{
		_TintColor ("Tint Color", Vector) = (0.5,0.5,0.5,0.5)
		_MainTex ("Particle Texture", 2D) = "white" {}
		_InvFade ("Soft Particles Factor", Range(0.01, 3)) = 1
		_OpacityClamp ("OpacityClamp", Range(0, 1)) = 0
		_TransitionDistance ("TransitionDistance", Float) = 75
		_Falloff ("Falloff", Float) = 0.5
		_AlphaMultiplier ("AlphaMultiplier", Float) = 1
		_EmissionAmount ("EmissionAmount", Range(0, 5)) = 0
		[Toggle(_EMISSIONBYR_ON)] _EmissionByR ("EmissionByR", Float) = 0
		_UseGlobalLight ("UseGlobalLight", Range(0, 1)) = 1
		_MultiplyByLightColor ("MultiplyByLightColor", Range(0, 1)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
	}
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
			ColorMask GBA
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 color : COLOR;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 color : COLOR;
	float4 texcoord : TEXCOORD;
	float4 texcoord3 : TEXCOORD3;
};

Texture2D _MainTex;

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
float4 _LightColor0;
float4 _TintColor;
float4 _MainTex_ST;
float4 _OpacityClamp;
float4 _AlphaMultiplier;
float4 _TransitionDistance;
float4 _Falloff;
float4 LightMultiply;
float4 _UseGlobalLight;
float4 _MultiplyByLightColor;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;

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
	o.color = i.color;
	o.texcoord = i.texcoord;
	o.texcoord3 = float4(i.position.x * cb0[0].xyz + i.position.y * cb0[1].xyz + i.position.z * cb0[2].xyz + i.position.w * cb0[3].xyz, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[9];
cb0[0] = _LightColor0;
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _TintColor;
cb0[5] = _MainTex_ST;
cb0[6] = float4(0.0, _OpacityClamp.x, _AlphaMultiplier.x, _TransitionDistance.x);
cb0[7] = float4(_Falloff.x, LightMultiply.x, _UseGlobalLight.x, 0.0);
cb0[8] = float4(_MultiplyByLightColor.x, 0.0, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);


	float4 o;

	float4 r0;
	float4 r1;
	r0.xyz = i.texcoord3.xyz + -(cb1[4].xyz);
	r0.x = dot(r0.xyz, r0.xyz);
	r0.x = sqrt(r0.x);
	r0.x = r0.x / cb0[6].w;
	r0.x = log2(r0.x);
	r0.x = r0.x * cb0[7].x;
	r0.x = exp2(r0.x);
	r0.x = min(r0.x, 1);
	r0.x = -(r0.x) + 1;
	r0.y = cb0[0].y + cb0[0].x;
	r0.y = r0.y + cb0[0].z;
	r0.y = r0.y * 0.333333343;
	r0.y = max(r0.y, cb0[6].y);
	r0.y = min(r0.y, 1);
	r0.y = saturate(r0.y * cb0[6].z);
	r0.zw = i.texcoord.xy * cb0[5].xy + cb0[5].zw;
	r1.x = _MainTex.Sample(sampler__MainTex, r0.zw);
	r1.yzw = float3(0, 0, 1);
	r0.y = r0.y * r1.w;
	r0.x = saturate(r0.x * r0.y);
	r0.y = cb0[7].y + -1;
	r0.y = cb0[7].z * r0.y + 1;
	r1.w = r0.y * r0.x;
	r0 = r1 * i.color;
	r0 = r0 * cb0[4];
	r1 = cb0[0] * r0 + -(r0);
	o = cb0[8].x * r1 + r0;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
