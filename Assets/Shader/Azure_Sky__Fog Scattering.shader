Shader "Azure[Sky]/Fog Scattering"
{
    Properties
{
		_MainTex ("Texture", 2D) = "white" {}
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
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
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord1 : TEXCOORD1;
};

Texture2D _CameraDepthTexture;
Texture2D _MainTex;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__MainTex;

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
float4 unity_ProbesOcclusion;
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
float4 _Azure_SunsetColorMode;
float4 _Azure_Pi316;
float4 _Azure_Pi14;
float4 _Azure_Scattering;
float4 _Azure_Pi;
float4 _Azure_Exposure;
float4 _Azure_NightIntensity;
float4 _Azure_LightSpeed;
float4 _Azure_MoonBrightRange;
float4 _Azure_MoonEmission;
float4 _Azure_FogBlend;
float4 _Azure_FogDensity;
float4 _Azure_FogDistance;
float4 _Azure_FogScale;
float4 _Azure_HeightFogBlend;
float4 _Azure_HeightFogDensity;
float4 _Azure_HeightFogDistance;
float4 _Azure_HeightFogStart;
float4 _Azure_HeightFogEnd;
float4 _Azure_MieDepth;
float4 _Azure_Kr;
float4 _Azure_Km;
float4 _Azure_SunDirection;
float4 _Azure_MoonDirection;
float4 _Azure_Br;
float4 _Azure_Bm;
float4 _Azure_MieG;
float4 _Azure_RayleighColor;
float4 _Azure_MieColor;
float4 _Azure_MoonColor;
float4 _Azure_MoonBrightColor;
float4x4 _Azure_UpMatrix;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[64];
cb0[0] = _WorldSpaceLightPos0;
cb0[1] = _LightPositionRangeLocal;
cb0[2] = _LightProjectionParams;
cb0[3] = unity_4LightPosX0;
cb0[4] = unity_4LightPosY0;
cb0[5] = unity_4LightPosZ0;
cb0[6] = unity_4LightAtten0;
cb0[7] = unity_LightColor[0];
cb0[8] = unity_LightColor[1];
cb0[9] = unity_LightColor[2];
cb0[10] = unity_LightColor[3];
cb0[11] = unity_LightColor[4];
cb0[12] = unity_LightColor[5];
cb0[13] = unity_LightColor[6];
cb0[14] = unity_LightColor[7];
cb0[15] = unity_LightPosition[0];
cb0[16] = unity_LightPosition[1];
cb0[17] = unity_LightPosition[2];
cb0[18] = unity_LightPosition[3];
cb0[19] = unity_LightPosition[4];
cb0[20] = unity_LightPosition[5];
cb0[21] = unity_LightPosition[6];
cb0[22] = unity_LightPosition[7];
cb0[23] = unity_LightAtten[0];
cb0[24] = unity_LightAtten[1];
cb0[25] = unity_LightAtten[2];
cb0[26] = unity_LightAtten[3];
cb0[27] = unity_LightAtten[4];
cb0[28] = unity_LightAtten[5];
cb0[29] = unity_LightAtten[6];
cb0[30] = unity_LightAtten[7];
cb0[31] = unity_SpotDirection[0];
cb0[32] = unity_SpotDirection[1];
cb0[33] = unity_SpotDirection[2];
cb0[34] = unity_SpotDirection[3];
cb0[35] = unity_SpotDirection[4];
cb0[36] = unity_SpotDirection[5];
cb0[37] = unity_SpotDirection[6];
cb0[38] = unity_SpotDirection[7];
cb0[39] = unity_SHAr;
cb0[40] = unity_SHAg;
cb0[41] = unity_SHAb;
cb0[42] = unity_SHBr;
cb0[43] = unity_SHBg;
cb0[44] = unity_SHBb;
cb0[45] = unity_SHC;
cb0[46] = unity_OcclusionMaskSelector;
cb0[47] = unity_ProbesOcclusion;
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
cb0[62] = float4(0.0, 0.0, 0.0, 0.0);
cb0[63] = float4(0.0, 0.0, 0.0, 0.0);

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

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + 0.100000001 * cb1[2] + cb1[3];
	float t1 = cb0[6].y < 0 ? 1 - i.texcoord.y : i.texcoord.y;
	float t2 = 2 * t1 + i.texcoord.x;
	int t3 = (int)t2;
	float t4 = cb0[4 + (uint)(t3)];
	float t5 = cb0[2 + (uint)(t3)];
	float t6 = cb0[3 + (uint)(t3)];
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord = float2(i.texcoord.x, t1);
	o.texcoord2 = i.texcoord.xy;
	o.texcoord1 = float4(t5 * cb0[38].xyz + t6 * cb0[39].xyz + t4 * cb0[40].xyz, trunc(t2));

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[41];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(_Azure_SunsetColorMode.x, _Azure_Pi316.x, _Azure_Pi14.x, _Azure_Scattering.x);
cb0[8] = float4(_Azure_Pi.x, _Azure_Exposure.x, _Azure_NightIntensity.x, _Azure_LightSpeed.x);
cb0[9] = float4(_Azure_MoonBrightRange.x, _Azure_MoonEmission.x, _Azure_FogBlend.x, _Azure_FogDensity.x);
cb0[10] = float4(_Azure_FogDistance.x, _Azure_FogScale.x, _Azure_HeightFogBlend.x, _Azure_HeightFogDensity.x);
cb0[11] = float4(_Azure_HeightFogDistance.x, _Azure_HeightFogStart.x, _Azure_HeightFogEnd.x, _Azure_MieDepth.x);
cb0[12] = float4(_Azure_Kr.x, _Azure_Km.x, 0.0, 0.0);
cb0[13] = float4(_Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z, 0.0);
cb0[14] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
cb0[15] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
cb0[16] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, 0.0);
cb0[17] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, 0.0);
cb0[18] = _Azure_RayleighColor;
cb0[19] = _Azure_MieColor;
cb0[20] = _Azure_MoonColor;
cb0[21] = _Azure_MoonBrightColor;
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
cb0[38] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
cb0[39] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
cb0[40] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);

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
	int4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float3 r5;
	float3 r6;
	float3 r7;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord2));
	r1.yzw = asint(float3(0, 0, 1));
	r0.w = cb1[7].x * asfloat(r1.x) + cb1[7].y;
	r0.w = 1 / r0.w;
	r1.x = (r0.w == 1) ? -1 : 0;
	if (r1.x != 0) {
		o.xyz = r0.xyz;
		o.w = 1;
		return o;
	}
	r1.xyz = asint(r0.www * i.texcoord1.xyz);
	r1.w = asint(dot(asfloat(r1.xyz), asfloat(r1.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r1.xyz = asint(asfloat(r1.www) * asfloat(r1.xyz));
	r1.w = asint(dot(asfloat(r1.xyz), cb0[13].xyz));
	r2.x = r0.w * 4 + -1;
	r2.x = saturate(cb0[11].w * r2.x + 1);
	if (asint(cb0[7].x) == 0) {
		r2.y = saturate(dot(float3(-1, 1, -1), r0.www));
		r2.z = -(r2.y) + 1;
		r2.z = sqrt(r2.z);
		r2.w = r2.y * -0.0187292993 + 0.0742610022;
		r2.w = r2.w * r2.y + -0.212114394;
		r2.y = r2.w * r2.y + 1.57072878;
		r2.y = r2.z * r2.y;
		r2.y = r2.y * cb0[10].y;
		r2.z = cos(r2.y);
		r2.y = r2.y * 180;
		r2.y = r2.y / cb0[8].x;
		r2.y = -(r2.y) + 93.8850021;
		r2.y = log2(r2.y);
		r2.y = r2.y * -1.25300002;
		r2.y = exp2(r2.y);
		r2.y = r2.y * 0.150000006 + r2.z;
		r2.yz = cb0[12].xy / r2.yy;
		r3.xyz = r2.zzz * cb0[16].xyz;
		r2.yzw = cb0[15].xyz * r2.yyy + r3.xyz;
		r2.yzw = r2.yzw * float3(-1.44269502, -1.44269502, -1.44269502);
		r2.yzw = exp2(r2.yzw);
		r3.x = max(cb0[13].y, 0);
		r3.x = min(r3.x, 0.5);
		r3.yzw = -(r2.yzw) + float3(1, 1, 1);
		r4.xyz = -(r2.yzw) + r3.yzw;
		r2.yzw = r3.xxx * r4.xyz + r2.yzw;
		r3.x = asfloat(r1.w) * asfloat(r1.w);
		r3.x = r3.x * 0.5 + 2;
		r4.x = -(cb0[17].z) * asfloat(r1.w) + cb0[17].y;
		r4.x = log2(r4.x);
		r4.x = r4.x * 1.5;
		r4.x = exp2(r4.x);
		r4.x = cb0[17].x / r4.x;
		r4.y = cb0[13].y * 500;
		r4.y = saturate(r4.y / abs(cb0[8].w));
		r5 = cb0[7].yyy * cb0[15].xyz;
		r5 = r3.xxx * r5.xyz;
		r5 = r5.xyz * cb0[18].xyz;
		r6 = cb0[7].zzz * cb0[16].xyz;
		r4.xzw = r4.xxx * r6.xyz;
		r4.xzw = r4.xzw * cb0[19].xyz;
		r4.xzw = r2.yzw * r4.xzw;
		r4.xzw = r4.yyy * r4.xzw;
		r4.xzw = r2.xxx * r4.xzw;
		r2.yzw = r5.xyz * r2.yzw + r4.xzw;
		r4.xzw = cb0[15].xyz + cb0[16].xyz;
		r2.yzw = r2.yzw / r4.xzw;
		r2.yzw = r2.yzw * cb0[7].www;
		r2.yzw = r3.yzw * r2.yzw;
		r2.yzw = r4.yyy * r2.yzw;
		r4.xyz = r5.xyz / r4.xzw;
		r4.xyz = r4.xyz * cb0[8].zzz;
		r3.xyz = r3.yzw * r4.xyz;
	} else {
		r3.w = -(abs(asfloat(r1.y))) + 1;
		r3.w = sqrt(r3.w);
		r4.x = abs(asfloat(r1.y)) * -0.0187292993 + 0.0742610022;
		r4.x = r4.x * abs(asfloat(r1.y)) + -0.212114394;
		r4.x = r4.x * abs(asfloat(r1.y)) + 1.57072878;
		r3.w = r3.w * r4.x;
		r4.x = cos(r3.w);
		r3.w = r3.w * 180;
		r3.w = r3.w / cb0[8].x;
		r3.w = -(r3.w) + 93.8850021;
		r3.w = log2(r3.w);
		r3.w = r3.w * -1.25300002;
		r3.w = exp2(r3.w);
		r3.w = r3.w * 0.150000006 + r4.x;
		r4.xy = cb0[12].xy / r3.ww;
		r4.yzw = r4.yyy * cb0[16].xyz;
		r4.xyz = cb0[15].xyz * r4.xxx + r4.yzw;
		r4.xyz = r4.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r4.xyz = exp2(r4.xyz);
		r3.w = asfloat(r1.w) * asfloat(r1.w);
		r3.w = r3.w * 0.5 + 2;
		r1.w = asint(-(cb0[17].z) * asfloat(r1.w) + cb0[17].y);
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * 1.5);
		r1.w = asint(exp2(asfloat(r1.w)));
		r1.w = asint(cb0[17].x / asfloat(r1.w));
		r4.w = cb0[13].y * 500;
		r4.w = saturate(r4.w / abs(cb0[8].w));
		r5 = cb0[7].yyy * cb0[15].xyz;
		r5 = r3.www * r5.xyz;
		r5 = r5.xyz * cb0[18].xyz;
		r6 = cb0[7].zzz * cb0[16].xyz;
		r6 = asfloat(r1.www) * r6.xyz;
		r6 = r6.xyz * cb0[19].xyz;
		r6 = r4.www * r6.xyz;
		r6 = r6.xyz * r2.xxx + r5.xyz;
		r7 = cb0[15].xyz + cb0[16].xyz;
		r6 = r6.xyz / r7.xyz;
		r6 = r6.xyz * cb0[7].www;
		r4.xyz = -(r4.xyz) + float3(1, 1, 1);
		r6 = r4.xyz * r6.xyz;
		r2.yzw = r4.www * r6.xyz;
		r5 = r5.xyz / r7.xyz;
		r5 = r5.xyz * cb0[8].zzz;
		r3.xyz = r4.xyz * r5.xyz;
	}
	r1.w = asint(cb0[14].y * 500);
	r1.w = asint(saturate(asfloat(r1.w) / abs(cb0[8].w)));
	r1.x = asint(dot(asfloat(r1.xyz), -(cb0[14].xyz)));
	r1.x = asint(asfloat(r1.x) + 1);
	r1.y = asint(asfloat(r1.x) * cb0[9].x + 1);
	r1.y = asint(1 / asfloat(r1.y));
	r1.x = asint(asfloat(r1.x) * 200 + cb0[9].y);
	r1.x = asint(1 / asfloat(r1.x));
	r4.xyz = asfloat(r1.xxx) * cb0[20].xyz;
	r1.xyz = asint(asfloat(r1.yyy) * cb0[21].xyz + r4.xyz);
	r1.xyz = asint(asfloat(r1.www) * asfloat(r1.xyz));
	r2.yzw = r2.yzw + r3.xyz;
	r1.xyz = asint(asfloat(r1.xyz) * r2.xxx + r2.yzw);
	r1.xyz = asint(asfloat(r1.xyz) * -(cb0[8].yyy));
	r1.xyz = asint(asfloat(r1.xyz) * float3(1.44269502, 1.44269502, 1.44269502));
	r1.xyz = asint(exp2(asfloat(r1.xyz)));
	r1.xyz = asint(-(asfloat(r1.xyz)) + float3(1, 1, 1));
	r1.xyz = asint(max(asfloat(r1.xyz), float3(0, 0, 0)));
	r1.xyz = asint(log2(asfloat(r1.xyz)));
	r1.xyz = asint(asfloat(r1.xyz) * float3(2.20000005, 2.20000005, 2.20000005));
	r1.xyz = asint(exp2(asfloat(r1.xyz)));
	r1.w = asint(r0.w * cb1[5].z);
	r2.x = asfloat(r1.w) / cb0[10].x;
	r2.y = cb0[9].z + 1.25;
	r2.x = r2.x + cb0[9].z;
	r2.y = 1 / r2.y;
	r2.x = saturate(r2.y * r2.x);
	r2.y = r2.x * -2 + 3;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * r2.y;
	r1.w = asint(asfloat(r1.w) / cb0[11].x);
	r2.y = cb0[10].z + 1.25;
	r1.w = asint(asfloat(r1.w) + cb0[10].z);
	r2.y = 1 / r2.y;
	r1.w = asint(saturate(asfloat(r1.w) * r2.y));
	r2.y = asfloat(r1.w) * -2 + 3;
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) * r2.y);
	r2.y = cb0[39].y * cb1[4].y;
	r2.y = cb0[38].y * cb1[4].x + r2.y;
	r2.y = cb0[40].y * cb1[4].z + r2.y;
	r0.w = r0.w * i.texcoord1.y + r2.y;
	r0.w = r0.w + -(cb0[11].y);
	r2.y = cb0[11].y + cb0[11].z;
	r0.w = saturate(r0.w / r2.y);
	r0.w = -(r0.w) + 1;
	r0.w = r0.w * r0.w;
	r0.w = asfloat(r1.w) * r0.w;
	r0.w = r0.w * cb0[10].w;
	r0.w = saturate(r2.x * cb0[9].w + r0.w);
	r1.xyz = asint(-(r0.xyz) + asfloat(r1.xyz));
	o.xyz = r0.www * asfloat(r1.xyz) + r0.xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
