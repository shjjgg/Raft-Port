Shader "UltimateWater/IME/Water Drops Normal"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
		_NormalMap ("Overlay", 2D) = "" {}
		_Intensity ("Intensity", Float) = 0.5
	
        _Mask ("Mask", 2D) = "white" {}
        _SubtractiveMask ("SubtractiveMask", 2D) = "white" {}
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
};

Texture2D _MainTex;
Texture2D _Mask;
Texture2D _NormalMap;
Texture2D _SubtractiveMask;
Texture2D _UnderwaterMask;

SamplerState sampler__MainTex;
SamplerState sampler__Mask;
SamplerState sampler__NormalMap;
SamplerState sampler__SubtractiveMask;
SamplerState sampler__UnderwaterMask;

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
float4 _Intensity;

VS_OUT vert(VS_IN i)
{
float4 cb0[7];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb0[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb0[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb0[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2] + cb1[3];
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord = i.texcoord;
	o.texcoord1 = float2(i.texcoord.x, i.texcoord.y * max(cb0[6].y / cb0[6].x, 0.850000024));

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[3];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(_Intensity.x, 0.0, 0.0, 0.0);


	float4 o;

	int4 r0;
	float4 r1;
	r0.x = asint(_UnderwaterMask.Sample(sampler__UnderwaterMask, i.texcoord.xy));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r1.x = _Mask.Sample(sampler__Mask, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r0.x = asint(asfloat(r0.x) * r1.x);
	r1.x = _SubtractiveMask.Sample(sampler__SubtractiveMask, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r0.y = (900000 >= r1.x) ? -1 : 0;
	r0.y = r0.y & 1065353216;
	r0.x = asint(asfloat(r0.y) * asfloat(r0.x));
	r1.x = _NormalMap.Sample(sampler__NormalMap, i.texcoord1);
	r1.yzw = float3(0, 0, 1);
	r1.x = r1.w * r1.x;
	r0.yz = asint(r1.xy * float2(2, 2) + float2(-1, -1));
	r0.xy = asint(asfloat(r0.xx) * asfloat(r0.yz));
	r0.xy = asint(asfloat(r0.xy) * cb0[2].xx + i.texcoord.xy);
	o.x = _MainTex.Sample(sampler__MainTex, asfloat(r0.xy));
	o.yzw = float3(0, 0, 1);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
