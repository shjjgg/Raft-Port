Shader "Azure[Sky]/BuiltIn/Unlit/Transparent"
{
    Properties
{
		_MainTex ("Base (RGB) Trans (A)", 2D) = "white" {}
	}
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
        LOD 200
        Pass
        {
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
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord2 : TEXCOORD2;
};

Texture2D _MainTex;

SamplerState sampler__MainTex;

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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;

VS_OUT vert(VS_IN i)
{
float4 cb0[22];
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
cb0[21] = _MainTex_ST;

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

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2];
	float4 t1 = t0 + cb1[3];
	o.sv_position = t1.x * cb2[17] + t1.y * cb2[18] + t1.z * cb2[19] + t1.w * cb2[20];
	o.texcoord = i.texcoord * cb0[21].xy + cb0[21].zw;
	o.texcoord2 = i.position.w * cb1[3].xyz + t0.xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[20];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
cb0[3] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, _Azure_Kr.x);
cb0[4] = float4(_Azure_Km.x, _Azure_Scattering.x, _Azure_NightIntensity.x, _Azure_Exposure.x);
cb0[5] = _Azure_RayleighColor;
cb0[6] = _Azure_MieColor;
cb0[7] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, _Azure_Pi316.x);
cb0[8] = float4(_Azure_Pi14.x, _Azure_Pi.x, 0.0, 0.0);
cb0[9] = _Azure_MoonBrightColor;
cb0[10] = float4(_Azure_MoonBrightRange.x, _Azure_MoonEmission.x, 0.0, 0.0);
cb0[11] = _Azure_MoonColor;
cb0[12] = float4(_Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z, 0.0);
cb0[13] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, _Azure_LightSpeed.x);
cb0[14] = float4(_Azure_MieDepth.x, _Azure_FogScale.x, asfloat(_Azure_SunsetColorMode.x), _Azure_FogDistance.x);
cb0[15] = float4(_Azure_FogBlend.x, _Azure_FogDensity.x, _Azure_HeightFogBlend.x, _Azure_HeightFogDistance.x);
cb0[16] = float4(_Azure_HeightFogStart.x, _Azure_HeightFogEnd.x, _Azure_HeightFogDensity.x, 0.0);
cb0[17] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
cb0[18] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
cb0[19] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	float3 r5;
	float3 r6;
	float3 r7;
	float3 r8;
	r0.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r1.w = dot(r1.xyz, r1.xyz);
	r2.x = rsqrt(r1.w);
	r1.xyz = r1.xyz * r2.xxx;
	r2.x = dot(-(r1.xyz), cb0[12].xyz);
	r1.w = sqrt(r1.w);
	r2.y = r1.w * cb1[5].w;
	r2.y = r2.y * 4 + -1;
	r2.y = saturate(cb0[14].x * r2.y + 1);
	if (asint(cb0[14].z) == 0) {
		r2.z = dot(-(r1.xyz), -(r1.xyz));
		r2.z = sqrt(r2.z);
		r2.z = saturate(dot(float3(-1, 1, -1), r2.zzz));
		r2.w = -(r2.z) + 1;
		r2.w = sqrt(r2.w);
		r3.x = r2.z * -0.0187292993 + 0.0742610022;
		r3.x = r3.x * r2.z + -0.212114394;
		r2.z = r3.x * r2.z + 1.57072878;
		r2.z = r2.w * r2.z;
		r2.z = r2.z * cb0[14].y;
		r2.w = cos(r2.z);
		r2.z = r2.z * 180;
		r2.z = r2.z / cb0[8].y;
		r2.z = -(r2.z) + 93.8850021;
		r2.z = log2(r2.z);
		r2.z = r2.z * -1.25300002;
		r2.z = exp2(r2.z);
		r2.z = r2.z * 0.150000006 + r2.w;
		r2.w = cb0[3].w / r2.z;
		r2.z = cb0[4].x / r2.z;
		r3.xyz = r2.zzz * cb0[3].xyz;
		r3.xyz = cb0[2].xyz * r2.www + r3.xyz;
		r3.xyz = r3.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r3.xyz = exp2(r3.xyz);
		r2.z = max(cb0[12].y, 0);
		r2.z = min(r2.z, 0.5);
		r4 = -(r3.xyz) + float3(1, 1, 1);
		r5 = -(r3.xyz) + r4.xyz;
		r3.xyz = r2.zzz * r5.xyz + r3.xyz;
		r2.z = r2.x * r2.x;
		r2.z = r2.z * 0.5 + 2;
		r2.w = -(cb0[7].z) * r2.x + cb0[7].y;
		r2.w = log2(r2.w);
		r2.w = r2.w * 1.5;
		r2.w = exp2(r2.w);
		r2.w = cb0[7].x / r2.w;
		r3.w = cb0[12].y * 500;
		r3.w = saturate(r3.w / abs(cb0[13].w));
		r5 = cb0[2].xyz * cb0[7].www;
		r5 = r2.zzz * r5.xyz;
		r5 = r5.xyz * cb0[5].xyz;
		r6 = cb0[3].xyz * cb0[8].xxx;
		r6 = r2.www * r6.xyz;
		r6 = r6.xyz * cb0[6].xyz;
		r6 = r3.xyz * r6.xyz;
		r6 = r3.www * r6.xyz;
		r6 = r2.yyy * r6.xyz;
		r3.xyz = r5.xyz * r3.xyz + r6.xyz;
		r6 = cb0[2].xyz + cb0[3].xyz;
		r3.xyz = r3.xyz / r6.xyz;
		r3.xyz = r3.xyz * cb0[4].yyy;
		r3.xyz = r4.xyz * r3.xyz;
		r3.xyz = r3.www * r3.xyz;
		r5 = r5.xyz / r6.xyz;
		r5 = r5.xyz * cb0[4].zzz;
		r4 = r4.xyz * r5.xyz;
	} else {
		r2.z = abs(r1.y);
		r2.w = -(r2.z) + 1;
		r2.w = sqrt(r2.w);
		r3.w = r2.z * -0.0187292993 + 0.0742610022;
		r3.w = r3.w * r2.z + -0.212114394;
		r2.z = r3.w * r2.z + 1.57072878;
		r2.z = r2.w * r2.z;
		r2.w = cos(r2.z);
		r2.z = r2.z * 180;
		r2.z = r2.z / cb0[8].y;
		r2.z = -(r2.z) + 93.8850021;
		r2.z = log2(r2.z);
		r2.z = r2.z * -1.25300002;
		r2.z = exp2(r2.z);
		r2.z = r2.z * 0.150000006 + r2.w;
		r2.w = cb0[3].w / r2.z;
		r2.z = cb0[4].x / r2.z;
		r5 = r2.zzz * cb0[3].xyz;
		r5 = cb0[2].xyz * r2.www + r5.xyz;
		r5 = r5.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r5 = exp2(r5.xyz);
		r2.z = r2.x * r2.x;
		r2.z = r2.z * 0.5 + 2;
		r2.x = -(cb0[7].z) * r2.x + cb0[7].y;
		r2.x = log2(r2.x);
		r2.x = r2.x * 1.5;
		r2.x = exp2(r2.x);
		r2.x = cb0[7].x / r2.x;
		r2.w = cb0[12].y * 500;
		r2.w = saturate(r2.w / abs(cb0[13].w));
		r6 = cb0[2].xyz * cb0[7].www;
		r6 = r2.zzz * r6.xyz;
		r6 = r6.xyz * cb0[5].xyz;
		r7 = cb0[3].xyz * cb0[8].xxx;
		r7 = r2.xxx * r7.xyz;
		r7 = r7.xyz * cb0[6].xyz;
		r7 = r2.www * r7.xyz;
		r7 = r7.xyz * r2.yyy + r6.xyz;
		r8 = cb0[2].xyz + cb0[3].xyz;
		r7 = r7.xyz / r8.xyz;
		r7 = r7.xyz * cb0[4].yyy;
		r5 = -(r5.xyz) + float3(1, 1, 1);
		r7 = r5.xyz * r7.xyz;
		r3.xyz = r2.www * r7.xyz;
		r2.xzw = r6.xyz / r8.xyz;
		r2.xzw = r2.xzw * cb0[4].zzz;
		r4 = r5.xyz * r2.xzw;
	}
	r2.x = cb0[13].y * 500;
	r2.x = saturate(r2.x / abs(cb0[13].w));
	r1.x = dot(-(r1.xyz), -(cb0[13].xyz));
	r1.x = r1.x + 1;
	r1.y = r1.x * cb0[10].x + 1;
	r1.y = 1 / r1.y;
	r1.x = r1.x * 200 + cb0[10].y;
	r1.x = 1 / r1.x;
	r5 = r1.xxx * cb0[11].xyz;
	r1.xyz = r1.yyy * cb0[9].xyz + r5.xyz;
	r1.xyz = r2.xxx * r1.xyz;
	r2.xzw = r3.xyz + r4.xyz;
	r1.xyz = r1.xyz * r2.yyy + r2.xzw;
	r1.xyz = r1.xyz * -(cb0[4].www);
	r1.xyz = r1.xyz * float3(1.44269502, 1.44269502, 1.44269502);
	r1.xyz = exp2(r1.xyz);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r1.xyz = max(r1.xyz, float3(0, 0, 0));
	r1.xyz = log2(r1.xyz);
	r1.xyz = r1.xyz * float3(2.20000005, 2.20000005, 2.20000005);
	r1.xyz = exp2(r1.xyz);
	r2.x = r1.w / cb0[14].w;
	r2.yz = cb0[15].xz + float2(1.25, 1.25);
	r2.x = r2.x + cb0[15].x;
	r2.yz = float2(1, 1) / r2.yz;
	r2.x = saturate(r2.y * r2.x);
	r2.y = r2.x * -2 + 3;
	r2.x = r2.x * r2.x;
	r2.x = r2.x * r2.y;
	r1.w = r1.w / cb0[15].w;
	r1.w = r1.w + cb0[15].z;
	r1.w = saturate(r2.z * r1.w);
	r2.y = r1.w * -2 + 3;
	r1.w = r1.w * r1.w;
	r1.w = r1.w * r2.y;
	r2.y = i.texcoord2.y * cb0[18].y;
	r2.y = cb0[17].y * i.texcoord2.x + r2.y;
	r2.y = cb0[19].y * i.texcoord2.z + r2.y;
	r2.y = r2.y + -(cb0[16].x);
	r2.z = cb0[16].x + cb0[16].y;
	r2.y = saturate(r2.y / r2.z);
	r2.y = -(r2.y) + 1;
	r2.y = r2.y * r2.y;
	r1.w = r1.w * r2.y;
	r1.w = r1.w * cb0[16].z;
	r1.w = saturate(r2.x * cb0[15].y + r1.w);
	r2.x = -(r1.w) + 2;
	r2.y = -(r0.w) + 1;
	r2.x = r2.x * r2.y + r0.w;
	r1.w = r1.w * r2.x;
	r1.xyz = -(r0.xyz) + r1.xyz;
	o.xyz = r1.www * r1.xyz + r0.xyz;
	o.w = r0.w;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
