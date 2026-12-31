Shader "UltimateWater/Utilities/Blur (Underwater)"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
		_Offset ("Offset", Vector) = (0,0,0,0)
	
        _UnderwaterMask ("UnderwaterMask", 2D) = "white" {}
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
	float2 texcoord5 : TEXCOORD5;
	float2 texcoord6 : TEXCOORD6;
};

Texture2D _MainTex;
Texture2D _UnderwaterMask;

SamplerState sampler__MainTex;
SamplerState sampler__UnderwaterMask;

float4 _Offset;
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
cb0[2] = float4(_Offset.x, _Offset.y, 0.0, 0.0);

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
	float2 t1 = -3 * cb0[2].xy + i.texcoord;
	float2 t2 = t1 + cb0[2].xy;
	float2 t3 = t2 + cb0[2].xy;
	float2 t4 = t3 + cb0[2].xy;
	float2 t5 = t4 + cb0[2].xy;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord = t1;
	o.texcoord1 = t2;
	o.texcoord2 = t3;
	o.texcoord3 = t4;
	o.texcoord4 = t5;
	o.texcoord5 = t5 + cb0[2].xy;
	o.texcoord6 = t5 + cb0[2].xy + cb0[2].xy;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord1);
	r0.yzw = float3(0, 0, 1);
	r0 = r0 * float4(0.0855000019, 0.0855000019, 0.0855000019, 0.0855000019);
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r0 = r1 * float4(0.0205000006, 0.0205000006, 0.0205000006, 0.0205000006) + r0;
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord2.xy);
	r1.yzw = float3(0, 0, 1);
	r0 = r1 * float4(0.231999993, 0.231999993, 0.231999993, 0.231999993) + r0;
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord3);
	r1.yzw = float3(0, 0, 1);
	r0 = r1 * float4(0.324000001, 0.324000001, 0.324000001, 0.324000001) + r0;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord4.xy);
	r2.yzw = float3(0, 0, 1);
	r0 = r2 * float4(0.231999993, 0.231999993, 0.231999993, 0.231999993) + r0;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord5);
	r2.yzw = float3(0, 0, 1);
	r0 = r2 * float4(0.0855000019, 0.0855000019, 0.0855000019, 0.0855000019) + r0;
	r2.x = _MainTex.Sample(sampler__MainTex, i.texcoord6.xy);
	r2.yzw = float3(0, 0, 1);
	r0 = r2 * float4(0.0205000006, 0.0205000006, 0.0205000006, 0.0205000006) + r0;
	r1 = -(r0) + r1;
	r2.x = _UnderwaterMask.Sample(sampler__UnderwaterMask, i.texcoord3);
	r2.yzw = float3(0, 0, 1);
	r2.x = -(r2.x) + 1;
	o = r2.x * r1 + r0;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
