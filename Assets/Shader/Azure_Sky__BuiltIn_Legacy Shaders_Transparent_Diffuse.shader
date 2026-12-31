Shader "Azure[Sky]/BuiltIn/Legacy Shaders/Transparent/Diffuse"
{
    Properties
{
		_Color ("Main Color", Vector) = (1,1,1,1)
		_MainTex ("Base (RGB) Trans (A)", 2D) = "white" {}
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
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
			ColorMask GBA
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
};

Texture2D _MainTex;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__MainTex;
SamplerState sampler_unity_ProbeVolumeSH;

float4 _MainTex_ST;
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
float4 _Azure_Br;
float4 _Azure_Bm;
float4 _Azure_Kr;
float4 _Azure_Km;
float4 _Azure_Scattering;
float4 _Azure_NightIntensity;
float4 _Azure_Exposure;
float4 _Azure_RayleighColor;
float4 _Azure_MieColor;
float4 _Azure_MieG;
float4 _Azure_Pi316;
float4 _Azure_Pi14;
float4 _Azure_Pi;
float4 _Azure_MoonBrightColor;
float4 _Azure_MoonBrightRange;
float4 _Azure_MoonEmission;
float4 _Azure_MoonColor;
float4 _Azure_SunDirection;
float4 _Azure_MoonDirection;
float4 _Azure_LightSpeed;
float4 _Azure_MieDepth;
float4 _Azure_FogScale;
int4 _Azure_SunsetColorMode;
float4 _Azure_FogDistance;
float4 _Azure_FogBlend;
float4 _Azure_FogDensity;
float4 _Azure_HeightFogBlend;
float4 _Azure_HeightFogDistance;
float4 _Azure_HeightFogStart;
float4 _Azure_HeightFogEnd;
float4 _Azure_HeightFogDensity;
float4x4 _Azure_UpMatrix;
float4 _Color;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[25];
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
cb0[24] = _MainTex_ST;

float4 cb1[7];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2];
	float4 t1 = t0 + cb1[3];
	float t2 = dot(i.normal, cb1[4].xyz);
	float t3 = dot(i.normal, cb1[5].xyz);
	float t4 = dot(i.normal, cb1[6].xyz);
	o.sv_position = t1.x * cb2[17] + t1.y * cb2[18] + t1.z * cb2[19] + t1.w * cb2[20];
	o.texcoord = i.texcoord.xy * cb0[24].xy + cb0[24].zw;
	o.texcoord1 = normalize(float3(t2, t3, t4));
	o.texcoord2 = i.position.w * cb1[3].xyz + t0.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[24];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
cb0[5] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, _Azure_Kr.x);
cb0[6] = float4(_Azure_Km.x, _Azure_Scattering.x, _Azure_NightIntensity.x, _Azure_Exposure.x);
cb0[7] = _Azure_RayleighColor;
cb0[8] = _Azure_MieColor;
cb0[9] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, _Azure_Pi316.x);
cb0[10] = float4(_Azure_Pi14.x, _Azure_Pi.x, 0.0, 0.0);
cb0[11] = _Azure_MoonBrightColor;
cb0[12] = float4(_Azure_MoonBrightRange.x, _Azure_MoonEmission.x, 0.0, 0.0);
cb0[13] = _Azure_MoonColor;
cb0[14] = float4(_Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z, 0.0);
cb0[15] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, _Azure_LightSpeed.x);
cb0[16] = float4(_Azure_MieDepth.x, _Azure_FogScale.x, asfloat(_Azure_SunsetColorMode.x), _Azure_FogDistance.x);
cb0[17] = float4(_Azure_FogBlend.x, _Azure_FogDensity.x, _Azure_HeightFogBlend.x, _Azure_HeightFogDistance.x);
cb0[18] = float4(_Azure_HeightFogStart.x, _Azure_HeightFogEnd.x, _Azure_HeightFogDensity.x, 0.0);
cb0[19] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
cb0[20] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
cb0[21] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);
cb0[22] = float4(_Azure_UpMatrix[0][3], _Azure_UpMatrix[1][3], _Azure_UpMatrix[2][3], _Azure_UpMatrix[3][3]);
cb0[23] = _Color;

float4 cb1[6];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;
cb1[5] = unity_4LightPosZ0;

float4 cb2[47];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(0.0, 0.0, 0.0, 0.0);
cb2[7] = float4(0.0, 0.0, 0.0, 0.0);
cb2[8] = float4(0.0, 0.0, 0.0, 0.0);
cb2[9] = float4(0.0, 0.0, 0.0, 0.0);
cb2[10] = float4(0.0, 0.0, 0.0, 0.0);
cb2[11] = float4(0.0, 0.0, 0.0, 0.0);
cb2[12] = float4(0.0, 0.0, 0.0, 0.0);
cb2[13] = float4(0.0, 0.0, 0.0, 0.0);
cb2[14] = float4(0.0, 0.0, 0.0, 0.0);
cb2[15] = float4(0.0, 0.0, 0.0, 0.0);
cb2[16] = float4(0.0, 0.0, 0.0, 0.0);
cb2[17] = float4(0.0, 0.0, 0.0, 0.0);
cb2[18] = float4(0.0, 0.0, 0.0, 0.0);
cb2[19] = float4(0.0, 0.0, 0.0, 0.0);
cb2[20] = float4(0.0, 0.0, 0.0, 0.0);
cb2[21] = float4(0.0, 0.0, 0.0, 0.0);
cb2[22] = float4(0.0, 0.0, 0.0, 0.0);
cb2[23] = float4(0.0, 0.0, 0.0, 0.0);
cb2[24] = float4(0.0, 0.0, 0.0, 0.0);
cb2[25] = float4(0.0, 0.0, 0.0, 0.0);
cb2[26] = float4(0.0, 0.0, 0.0, 0.0);
cb2[27] = float4(0.0, 0.0, 0.0, 0.0);
cb2[28] = float4(0.0, 0.0, 0.0, 0.0);
cb2[29] = float4(0.0, 0.0, 0.0, 0.0);
cb2[30] = float4(0.0, 0.0, 0.0, 0.0);
cb2[31] = float4(0.0, 0.0, 0.0, 0.0);
cb2[32] = float4(0.0, 0.0, 0.0, 0.0);
cb2[33] = float4(0.0, 0.0, 0.0, 0.0);
cb2[34] = float4(0.0, 0.0, 0.0, 0.0);
cb2[35] = float4(0.0, 0.0, 0.0, 0.0);
cb2[36] = float4(0.0, 0.0, 0.0, 0.0);
cb2[37] = float4(0.0, 0.0, 0.0, 0.0);
cb2[38] = float4(0.0, 0.0, 0.0, 0.0);
cb2[39] = float4(0.0, 0.0, 0.0, 0.0);
cb2[40] = float4(0.0, 0.0, 0.0, 0.0);
cb2[41] = float4(0.0, 0.0, 0.0, 0.0);
cb2[42] = float4(0.0, 0.0, 0.0, 0.0);
cb2[43] = float4(0.0, 0.0, 0.0, 0.0);
cb2[44] = float4(0.0, 0.0, 0.0, 0.0);
cb2[45] = float4(0.0, 0.0, 0.0, 0.0);
cb2[46] = float4(0.0, 0.0, 0.0, 0.0);

float4 cb3[7];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;


	float4 o;

	int4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	float3 r6;
	float3 r7;
	float3 r8;
	float3 r9;
	r0.x = asint(_MainTex.Sample(sampler__MainTex, i.texcoord.xy));
	r0.yzw = asint(float3(0, 0, 1));
	r1 = asfloat(r0) * cb0[23];
	r0.x = (cb3[0].x == 1) ? -1 : 0;
	if (r0.x != 0) {
		r0.x = (cb3[0].y == 1) ? -1 : 0;
		r2.xyz = i.texcoord2.yyy * cb3[2].xyz;
		r2.xyz = cb3[1].xyz * i.texcoord2.xxx + r2.xyz;
		r2.xyz = cb3[3].xyz * i.texcoord2.zzz + r2.xyz;
		r2.xyz = r2.xyz + cb3[4].xyz;
		r0.xyz = asint((r0.xxx != 0) ? r2.xyz : i.texcoord2.xyz);
		r0.xyz = asint(asfloat(r0.xyz) + -(cb3[6].xyz));
		r2.yzw = asfloat(r0.xyz) * cb3[5].xyz;
		r0.x = asint(r2.y * 0.25 + 0.75);
		r0.y = asint(cb3[0].z * 0.5 + 0.75);
		r2.x = max(asfloat(r0.y), asfloat(r0.x));
		r2.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r2.xzw);
		r2.yzw = float3(0, 0, 1);
	} else {
		r2 = float4(1, 1, 1, 1);
	}
	r0.x = asint(saturate(dot(r2, cb2[46])));
	r0.xyz = asint(asfloat(r0.xxx) * cb0[2].xyz);
	r2.x = dot(i.texcoord1.xyz, cb2[0].xyz);
	r2.x = max(r2.x, 0);
	r0.xyz = asint(asfloat(r0.xyz) * r1.xyz);
	r1.xyz = r2.xxx * asfloat(r0.xyz);
	r2.yzw = -(i.texcoord2.xyz) + cb1[4].xyz;
	r3.x = dot(r2.yzw, r2.yzw);
	r3.y = rsqrt(r3.x);
	r2.yzw = r2.yzw * r3.yyy;
	r3.y = dot(-(r2.yzw), cb0[14].xyz);
	r3.x = sqrt(r3.x);
	r3.z = r3.x * cb1[5].w;
	r3.z = r3.z * 4 + -1;
	r3.z = saturate(cb0[16].x * r3.z + 1);
	if (asint(cb0[16].z) == 0) {
		r3.w = dot(-(r2.yzw), -(r2.yzw));
		r3.w = sqrt(r3.w);
		r3.w = saturate(dot(float3(-1, 1, -1), r3.www));
		r4.x = -(r3.w) + 1;
		r4.x = sqrt(r4.x);
		r4.y = r3.w * -0.0187292993 + 0.0742610022;
		r4.y = r4.y * r3.w + -0.212114394;
		r3.w = r4.y * r3.w + 1.57072878;
		r3.w = r4.x * r3.w;
		r3.w = r3.w * cb0[16].y;
		r4.x = cos(r3.w);
		r3.w = r3.w * 180;
		r3.w = r3.w / cb0[10].y;
		r3.w = -(r3.w) + 93.8850021;
		r3.w = log2(r3.w);
		r3.w = r3.w * -1.25300002;
		r3.w = exp2(r3.w);
		r3.w = r3.w * 0.150000006 + r4.x;
		r4.x = cb0[5].w / r3.w;
		r3.w = cb0[6].x / r3.w;
		r4.yzw = r3.www * cb0[5].xyz;
		r4.xyz = cb0[4].xyz * r4.xxx + r4.yzw;
		r4.xyz = r4.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r4.xyz = exp2(r4.xyz);
		r3.w = max(cb0[14].y, 0);
		r3.w = min(r3.w, 0.5);
		r5.xyz = -(r4.xyz) + float3(1, 1, 1);
		r6 = -(r4.xyz) + r5.xyz;
		r4.xyz = r3.www * r6.xyz + r4.xyz;
		r3.w = r3.y * r3.y;
		r3.w = r3.w * 0.5 + 2;
		r4.w = -(cb0[9].z) * r3.y + cb0[9].y;
		r4.w = log2(r4.w);
		r4.w = r4.w * 1.5;
		r4.w = exp2(r4.w);
		r4.w = cb0[9].x / r4.w;
		r5.w = cb0[14].y * 500;
		r5.w = saturate(r5.w / abs(cb0[15].w));
		r6 = cb0[4].xyz * cb0[9].www;
		r6 = r3.www * r6.xyz;
		r6 = r6.xyz * cb0[7].xyz;
		r7 = cb0[5].xyz * cb0[10].xxx;
		r7 = r4.www * r7.xyz;
		r7 = r7.xyz * cb0[8].xyz;
		r7 = r4.xyz * r7.xyz;
		r7 = r5.www * r7.xyz;
		r7 = r3.zzz * r7.xyz;
		r4.xyz = r6.xyz * r4.xyz + r7.xyz;
		r7 = cb0[4].xyz + cb0[5].xyz;
		r4.xyz = r4.xyz / r7.xyz;
		r4.xyz = r4.xyz * cb0[6].yyy;
		r4.xyz = r5.xyz * r4.xyz;
		r4.xyz = r5.www * r4.xyz;
		r6 = r6.xyz / r7.xyz;
		r6 = r6.xyz * cb0[6].zzz;
		r5.xyz = r5.xyz * r6.xyz;
	} else {
		r3.w = abs(r2.z);
		r4.w = -(r3.w) + 1;
		r4.w = sqrt(r4.w);
		r5.w = r3.w * -0.0187292993 + 0.0742610022;
		r5.w = r5.w * r3.w + -0.212114394;
		r3.w = r5.w * r3.w + 1.57072878;
		r3.w = r4.w * r3.w;
		r4.w = cos(r3.w);
		r3.w = r3.w * 180;
		r3.w = r3.w / cb0[10].y;
		r3.w = -(r3.w) + 93.8850021;
		r3.w = log2(r3.w);
		r3.w = r3.w * -1.25300002;
		r3.w = exp2(r3.w);
		r3.w = r3.w * 0.150000006 + r4.w;
		r4.w = cb0[5].w / r3.w;
		r3.w = cb0[6].x / r3.w;
		r6 = r3.www * cb0[5].xyz;
		r6 = cb0[4].xyz * r4.www + r6.xyz;
		r6 = r6.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r6 = exp2(r6.xyz);
		r3.w = r3.y * r3.y;
		r3.w = r3.w * 0.5 + 2;
		r3.y = -(cb0[9].z) * r3.y + cb0[9].y;
		r3.y = log2(r3.y);
		r3.y = r3.y * 1.5;
		r3.y = exp2(r3.y);
		r3.y = cb0[9].x / r3.y;
		r4.w = cb0[14].y * 500;
		r4.w = saturate(r4.w / abs(cb0[15].w));
		r7 = cb0[4].xyz * cb0[9].www;
		r7 = r3.www * r7.xyz;
		r7 = r7.xyz * cb0[7].xyz;
		r8 = cb0[5].xyz * cb0[10].xxx;
		r8 = r3.yyy * r8.xyz;
		r8 = r8.xyz * cb0[8].xyz;
		r8 = r4.www * r8.xyz;
		r8 = r8.xyz * r3.zzz + r7.xyz;
		r9 = cb0[4].xyz + cb0[5].xyz;
		r8 = r8.xyz / r9.xyz;
		r8 = r8.xyz * cb0[6].yyy;
		r6 = -(r6.xyz) + float3(1, 1, 1);
		r8 = r6.xyz * r8.xyz;
		r4.xyz = r4.www * r8.xyz;
		r7 = r7.xyz / r9.xyz;
		r7 = r7.xyz * cb0[6].zzz;
		r5.xyz = r6.xyz * r7.xyz;
	}
	r3.y = cb0[15].y * 500;
	r3.y = saturate(r3.y / abs(cb0[15].w));
	r2.y = dot(-(r2.yzw), -(cb0[15].xyz));
	r2.y = r2.y + 1;
	r2.z = r2.y * cb0[12].x + 1;
	r2.z = 1 / r2.z;
	r2.y = r2.y * 200 + cb0[12].y;
	r2.y = 1 / r2.y;
	r6 = r2.yyy * cb0[13].xyz;
	r2.yzw = r2.zzz * cb0[11].xyz + r6.xyz;
	r2.yzw = r3.yyy * r2.yzw;
	r4.xyz = r4.xyz + r5.xyz;
	r2.yzw = r2.yzw * r3.zzz + r4.xyz;
	r2.yzw = r2.yzw * -(cb0[6].www);
	r2.yzw = r2.yzw * float3(1.44269502, 1.44269502, 1.44269502);
	r2.yzw = exp2(r2.yzw);
	r2.yzw = -(r2.yzw) + float3(1, 1, 1);
	r2.yzw = max(r2.yzw, float3(0, 0, 0));
	r2.yzw = log2(r2.yzw);
	r2.yzw = r2.yzw * float3(2.20000005, 2.20000005, 2.20000005);
	r2.yzw = exp2(r2.yzw);
	r3.y = r3.x / cb0[16].w;
	r3.zw = cb0[17].xz + float2(1.25, 1.25);
	r3.y = r3.y + cb0[17].x;
	r3.zw = float2(1, 1) / r3.zw;
	r3.y = saturate(r3.z * r3.y);
	r3.z = r3.y * -2 + 3;
	r3.y = r3.y * r3.y;
	r3.y = r3.y * r3.z;
	r3.x = r3.x / cb0[17].w;
	r3.x = r3.x + cb0[17].z;
	r3.x = saturate(r3.w * r3.x);
	r3.z = r3.x * -2 + 3;
	r3.x = r3.x * r3.x;
	r3.x = r3.x * r3.z;
	r3.z = i.texcoord2.y * cb0[20].y;
	r3.z = cb0[19].y * i.texcoord2.x + r3.z;
	r3.z = cb0[21].y * i.texcoord2.z + r3.z;
	r3.z = r3.z + -(cb0[18].x);
	r3.w = cb0[18].x + cb0[18].y;
	r3.z = saturate(r3.z / r3.w);
	r3.z = -(r3.z) + 1;
	r3.z = r3.z * r3.z;
	r3.x = r3.x * r3.z;
	r3.x = r3.x * cb0[18].z;
	r3.x = saturate(r3.y * cb0[17].y + r3.x);
	r3.y = -(r3.x) + 2;
	r0.w = asint(-(asfloat(r0.w)) * cb0[23].w + 1);
	r0.w = asint(r3.y * asfloat(r0.w) + r1.w);
	r0.w = asint(asfloat(r0.w) * r3.x);
	r0.xyz = asint(-(asfloat(r0.xyz)) * r2.xxx + r2.yzw);
	o.xyz = asfloat(r0.www) * asfloat(r0.xyz) + r1.xyz;
	o.w = r1.w;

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
			Blend SrcAlpha One
			ColorMask GBA
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
};

Texture2D _LightTexture0;
Texture2D _MainTex;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__LightTexture0;
SamplerState sampler__MainTex;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _MainTex_ST;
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
float4 _Azure_FogDistance;
float4 _Azure_FogBlend;
float4 _Azure_FogDensity;
float4 _Azure_HeightFogBlend;
float4 _Azure_HeightFogDistance;
float4 _Azure_HeightFogStart;
float4 _Azure_HeightFogEnd;
float4 _Azure_HeightFogDensity;
float4x4 _Azure_UpMatrix;
float4 _Color;
float4 unity_ProbeVolumeParams;
float4x4 unity_ProbeVolumeWorldToObject;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 unity_LightPosition[8];
float4 unity_LightAtten[8];
float4 unity_SpotDirection[8];
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4 unity_OcclusionMaskSelector;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[29];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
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
cb0[28] = _MainTex_ST;

float4 cb1[7];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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
	float4 t5 = i.position.w * cb1[3] + t3;
	o.sv_position = t4.x * cb2[17] + t4.y * cb2[18] + t4.z * cb2[19] + t4.w * cb2[20];
	o.texcoord = i.texcoord.xy * cb0[28].xy + cb0[28].zw;
	o.texcoord1 = normalize(float3(t0, t1, t2));
	o.texcoord2 = i.position.w * cb1[3].xyz + t3.xyz;
	o.texcoord3 = t5.x * cb0[4].xyz + t5.y * cb0[5].xyz + t5.z * cb0[6].xyz + t5.w * cb0[7].xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[28];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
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
cb0[20] = float4(0.0, 0.0, 0.0, _Azure_FogDistance.x);
cb0[21] = float4(_Azure_FogBlend.x, _Azure_FogDensity.x, _Azure_HeightFogBlend.x, _Azure_HeightFogDistance.x);
cb0[22] = float4(_Azure_HeightFogStart.x, _Azure_HeightFogEnd.x, _Azure_HeightFogDensity.x, 0.0);
cb0[23] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
cb0[24] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
cb0[25] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);
cb0[26] = float4(_Azure_UpMatrix[0][3], _Azure_UpMatrix[1][3], _Azure_UpMatrix[2][3], _Azure_UpMatrix[3][3]);
cb0[27] = _Color;

float4 cb1[5];
cb1[0] = unity_ProbeVolumeParams;
cb1[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);
cb1[2] = float4(unity_ProbeVolumeWorldToObject[0][1], unity_ProbeVolumeWorldToObject[1][1], unity_ProbeVolumeWorldToObject[2][1], unity_ProbeVolumeWorldToObject[3][1]);
cb1[3] = float4(unity_ProbeVolumeWorldToObject[0][2], unity_ProbeVolumeWorldToObject[1][2], unity_ProbeVolumeWorldToObject[2][2], unity_ProbeVolumeWorldToObject[3][2]);
cb1[4] = float4(unity_ProbeVolumeWorldToObject[0][3], unity_ProbeVolumeWorldToObject[1][3], unity_ProbeVolumeWorldToObject[2][3], unity_ProbeVolumeWorldToObject[3][3]);

float4 cb2[47];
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
cb2[10] = unity_LightColor[3];
cb2[11] = unity_LightColor[4];
cb2[12] = unity_LightColor[5];
cb2[13] = unity_LightColor[6];
cb2[14] = unity_LightColor[7];
cb2[15] = unity_LightPosition[0];
cb2[16] = unity_LightPosition[1];
cb2[17] = unity_LightPosition[2];
cb2[18] = unity_LightPosition[3];
cb2[19] = unity_LightPosition[4];
cb2[20] = unity_LightPosition[5];
cb2[21] = unity_LightPosition[6];
cb2[22] = unity_LightPosition[7];
cb2[23] = unity_LightAtten[0];
cb2[24] = unity_LightAtten[1];
cb2[25] = unity_LightAtten[2];
cb2[26] = unity_LightAtten[3];
cb2[27] = unity_LightAtten[4];
cb2[28] = unity_LightAtten[5];
cb2[29] = unity_LightAtten[6];
cb2[30] = unity_LightAtten[7];
cb2[31] = unity_SpotDirection[0];
cb2[32] = unity_SpotDirection[1];
cb2[33] = unity_SpotDirection[2];
cb2[34] = unity_SpotDirection[3];
cb2[35] = unity_SpotDirection[4];
cb2[36] = unity_SpotDirection[5];
cb2[37] = unity_SpotDirection[6];
cb2[38] = unity_SpotDirection[7];
cb2[39] = unity_SHAr;
cb2[40] = unity_SHAg;
cb2[41] = unity_SHAb;
cb2[42] = unity_SHBr;
cb2[43] = unity_SHBg;
cb2[44] = unity_SHBb;
cb2[45] = unity_SHC;
cb2[46] = unity_OcclusionMaskSelector;

float4 cb3[7];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;


	float4 o;

	int4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.xyz = asint(-(i.texcoord2.xyz) + cb2[0].xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r2 = r1 * cb0[27];
	r1.xyz = i.texcoord2.yyy * cb0[5].xyz;
	r1.xyz = cb0[4].xyz * i.texcoord2.xxx + r1.xyz;
	r1.xyz = cb0[6].xyz * i.texcoord2.zzz + r1.xyz;
	r1.xyz = r1.xyz + cb0[7].xyz;
	r0.w = (cb3[0].x == 1) ? -1 : 0;
	if (r0.w != 0) {
		r0.w = (cb3[0].y == 1) ? -1 : 0;
		r3.xyz = i.texcoord2.yyy * cb3[2].xyz;
		r3.xyz = cb3[1].xyz * i.texcoord2.xxx + r3.xyz;
		r3.xyz = cb3[3].xyz * i.texcoord2.zzz + r3.xyz;
		r3.xyz = r3.xyz + cb3[4].xyz;
		r3.xyz = (r0.www != 0) ? r3.xyz : i.texcoord2.xyz;
		r3.xyz = r3.xyz + -(cb3[6].xyz);
		r3.yzw = r3.xyz * cb3[5].xyz;
		r0.w = asint(r3.y * 0.25 + 0.75);
		r3.y = cb3[0].z * 0.5 + 0.75;
		r3.x = max(asfloat(r0.w), r3.y);
		r3.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r3.xzw);
		r3.yzw = float3(0, 0, 1);
	} else {
		r3 = float4(1, 1, 1, 1);
	}
	r0.w = asint(saturate(dot(r3, cb2[46])));
	r1.x = dot(r1.xyz, r1.xyz);
	r3.x = _LightTexture0.Sample(sampler__LightTexture0, r1.xx);
	r3.yzw = float3(0, 0, 1);
	r0.w = asint(asfloat(r0.w) * r3.x);
	r1.xyz = asfloat(r0.www) * cb0[2].xyz;
	r0.x = asint(dot(i.texcoord1.xyz, asfloat(r0.xyz)));
	r0.x = asint(max(asfloat(r0.x), 0));
	r0.yzw = asint(r1.xyz * r2.xyz);
	r0.xyz = asint(asfloat(r0.xxx) * asfloat(r0.yzw));
	r1.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r0.w = asint(dot(r1.xyz, r1.xyz));
	r0.w = asint(sqrt(asfloat(r0.w)));
	r1.x = asfloat(r0.w) / cb0[20].w;
	r1.yz = cb0[21].xz + float2(1.25, 1.25);
	r1.x = r1.x + cb0[21].x;
	r1.yz = float2(1, 1) / r1.yz;
	r1.x = saturate(r1.y * r1.x);
	r1.y = r1.x * -2 + 3;
	r1.x = r1.x * r1.x;
	r1.x = r1.x * r1.y;
	r0.w = asint(asfloat(r0.w) / cb0[21].w);
	r0.w = asint(asfloat(r0.w) + cb0[21].z);
	r0.w = asint(saturate(r1.z * asfloat(r0.w)));
	r1.y = asfloat(r0.w) * -2 + 3;
	r0.w = asint(asfloat(r0.w) * asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) * r1.y);
	r1.y = i.texcoord2.y * cb0[24].y;
	r1.y = cb0[23].y * i.texcoord2.x + r1.y;
	r1.y = cb0[25].y * i.texcoord2.z + r1.y;
	r1.y = r1.y + -(cb0[22].x);
	r1.z = cb0[22].x + cb0[22].y;
	r1.y = saturate(r1.y / r1.z);
	r1.y = -(r1.y) + 1;
	r1.y = r1.y * r1.y;
	r0.w = asint(asfloat(r0.w) * r1.y);
	r0.w = asint(asfloat(r0.w) * cb0[22].z);
	r0.w = asint(saturate(r1.x * cb0[21].y + asfloat(r0.w)));
	r1.x = -(asfloat(r0.w)) + 2;
	r1.y = -(r1.w) * cb0[27].w + 1;
	r1.x = r1.x * r1.y + r2.w;
	r0.w = asint(asfloat(r0.w) * r1.x);
	o.xyz = asfloat(r0.www) * -(asfloat(r0.xyz)) + asfloat(r0.xyz);
	o.w = r2.w;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
