Shader "Azure[Sky]/BuiltIn/Particles/Alpha Blended"
{
    Properties
{
		_TintColor ("Tint Color", Vector) = (0.5,0.5,0.5,0.5)
		_MainTex ("Particle Texture", 2D) = "white" {}
		_InvFade ("Soft Particles Factor", Range(0.01, 3)) = 1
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
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 color : COLOR;
	float2 texcoord : TEXCOORD;
	float3 texcoord3 : TEXCOORD3;
};

Texture2D _MainTex;

SamplerState sampler__MainTex;

float4 _TintColor;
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
float4 cb0[23];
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
cb0[21] = _TintColor;
cb0[22] = _MainTex_ST;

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
	o.color = i.color * cb0[21];
	o.texcoord = i.texcoord * cb0[22].xy + cb0[22].zw;
	o.texcoord3 = i.position.w * cb1[3].xyz + t0.xyz;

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
	float4 r4;
	float4 r5;
	float4 r6;
	float3 r7;
	float3 r8;
	float3 r9;
	r0 = i.color + i.color;
	r1.x = _MainTex.Sample(sampler__MainTex, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r2 = r0 * r1;
	r2.w = saturate(r2.w);
	r3.xyz = -(i.texcoord3.xyz) + cb1[4].xyz;
	r0.w = dot(r3.xyz, r3.xyz);
	r1.w = rsqrt(r0.w);
	r3.xyz = r1.www * r3.xyz;
	r1.w = dot(-(r3.xyz), cb0[12].xyz);
	r0.w = sqrt(r0.w);
	r3.w = r0.w * cb1[5].w;
	r3.w = r3.w * 4 + -1;
	r3.w = saturate(cb0[14].x * r3.w + 1);
	if (asint(cb0[14].z) == 0) {
		r4.x = dot(-(r3.xyz), -(r3.xyz));
		r4.x = sqrt(r4.x);
		r4.x = saturate(dot(float3(-1, 1, -1), r4.xxx));
		r4.y = -(r4.x) + 1;
		r4.y = sqrt(r4.y);
		r4.z = r4.x * -0.0187292993 + 0.0742610022;
		r4.z = r4.z * r4.x + -0.212114394;
		r4.x = r4.z * r4.x + 1.57072878;
		r4.x = r4.y * r4.x;
		r4.x = r4.x * cb0[14].y;
		r4.y = cos(r4.x);
		r4.x = r4.x * 180;
		r4.x = r4.x / cb0[8].y;
		r4.x = -(r4.x) + 93.8850021;
		r4.x = log2(r4.x);
		r4.x = r4.x * -1.25300002;
		r4.x = exp2(r4.x);
		r4.x = r4.x * 0.150000006 + r4.y;
		r4.y = cb0[3].w / r4.x;
		r4.x = cb0[4].x / r4.x;
		r4.xzw = r4.xxx * cb0[3].xyz;
		r4.xyz = cb0[2].xyz * r4.yyy + r4.xzw;
		r4.xyz = r4.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r4.xyz = exp2(r4.xyz);
		r4.w = max(cb0[12].y, 0);
		r4.w = min(r4.w, 0.5);
		r5.xyz = -(r4.xyz) + float3(1, 1, 1);
		r6.xyz = -(r4.xyz) + r5.xyz;
		r4.xyz = r4.www * r6.xyz + r4.xyz;
		r4.w = r1.w * r1.w;
		r4.w = r4.w * 0.5 + 2;
		r5.w = -(cb0[7].z) * r1.w + cb0[7].y;
		r5.w = log2(r5.w);
		r5.w = r5.w * 1.5;
		r5.w = exp2(r5.w);
		r5.w = cb0[7].x / r5.w;
		r6.x = cb0[12].y * 500;
		r6.x = saturate(r6.x / abs(cb0[13].w));
		r6.yzw = cb0[2].xyz * cb0[7].www;
		r6.yzw = r4.www * r6.yzw;
		r6.yzw = r6.yzw * cb0[5].xyz;
		r7 = cb0[3].xyz * cb0[8].xxx;
		r7 = r5.www * r7.xyz;
		r7 = r7.xyz * cb0[6].xyz;
		r7 = r4.xyz * r7.xyz;
		r7 = r6.xxx * r7.xyz;
		r7 = r3.www * r7.xyz;
		r4.xyz = r6.yzw * r4.xyz + r7.xyz;
		r7 = cb0[2].xyz + cb0[3].xyz;
		r4.xyz = r4.xyz / r7.xyz;
		r4.xyz = r4.xyz * cb0[4].yyy;
		r4.xyz = r5.xyz * r4.xyz;
		r4.xyz = r6.xxx * r4.xyz;
		r6.xyz = r6.yzw / r7.xyz;
		r6.xyz = r6.xyz * cb0[4].zzz;
		r5.xyz = r5.xyz * r6.xyz;
	} else {
		r4.w = abs(r3.y);
		r5.w = -(r4.w) + 1;
		r5.w = sqrt(r5.w);
		r6.x = r4.w * -0.0187292993 + 0.0742610022;
		r6.x = r6.x * r4.w + -0.212114394;
		r4.w = r6.x * r4.w + 1.57072878;
		r4.w = r5.w * r4.w;
		r5.w = cos(r4.w);
		r4.w = r4.w * 180;
		r4.w = r4.w / cb0[8].y;
		r4.w = -(r4.w) + 93.8850021;
		r4.w = log2(r4.w);
		r4.w = r4.w * -1.25300002;
		r4.w = exp2(r4.w);
		r4.w = r4.w * 0.150000006 + r5.w;
		r5.w = cb0[3].w / r4.w;
		r4.w = cb0[4].x / r4.w;
		r6.xyz = r4.www * cb0[3].xyz;
		r6.xyz = cb0[2].xyz * r5.www + r6.xyz;
		r6.xyz = r6.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r6.xyz = exp2(r6.xyz);
		r4.w = r1.w * r1.w;
		r4.w = r4.w * 0.5 + 2;
		r1.w = -(cb0[7].z) * r1.w + cb0[7].y;
		r1.w = log2(r1.w);
		r1.w = r1.w * 1.5;
		r1.w = exp2(r1.w);
		r1.w = cb0[7].x / r1.w;
		r5.w = cb0[12].y * 500;
		r5.w = saturate(r5.w / abs(cb0[13].w));
		r7 = cb0[2].xyz * cb0[7].www;
		r7 = r4.www * r7.xyz;
		r7 = r7.xyz * cb0[5].xyz;
		r8 = cb0[3].xyz * cb0[8].xxx;
		r8 = r1.www * r8.xyz;
		r8 = r8.xyz * cb0[6].xyz;
		r8 = r5.www * r8.xyz;
		r8 = r8.xyz * r3.www + r7.xyz;
		r9 = cb0[2].xyz + cb0[3].xyz;
		r8 = r8.xyz / r9.xyz;
		r8 = r8.xyz * cb0[4].yyy;
		r6.xyz = -(r6.xyz) + float3(1, 1, 1);
		r8 = r6.xyz * r8.xyz;
		r4.xyz = r5.www * r8.xyz;
		r7 = r7.xyz / r9.xyz;
		r7 = r7.xyz * cb0[4].zzz;
		r5.xyz = r6.xyz * r7.xyz;
	}
	r1.w = cb0[13].y * 500;
	r1.w = saturate(r1.w / abs(cb0[13].w));
	r3.x = dot(-(r3.xyz), -(cb0[13].xyz));
	r3.x = r3.x + 1;
	r3.y = r3.x * cb0[10].x + 1;
	r3.y = 1 / r3.y;
	r3.x = r3.x * 200 + cb0[10].y;
	r3.x = 1 / r3.x;
	r6.xyz = r3.xxx * cb0[11].xyz;
	r3.xyz = r3.yyy * cb0[9].xyz + r6.xyz;
	r3.xyz = r1.www * r3.xyz;
	r4.xyz = r4.xyz + r5.xyz;
	r3.xyz = r3.xyz * r3.www + r4.xyz;
	r3.xyz = r3.xyz * -(cb0[4].www);
	r3.xyz = r3.xyz * float3(1.44269502, 1.44269502, 1.44269502);
	r3.xyz = exp2(r3.xyz);
	r3.xyz = -(r3.xyz) + float3(1, 1, 1);
	r3.xyz = max(r3.xyz, float3(0, 0, 0));
	r3.xyz = log2(r3.xyz);
	r3.xyz = r3.xyz * float3(2.20000005, 2.20000005, 2.20000005);
	r3.xyz = exp2(r3.xyz);
	r1.w = r0.w / cb0[14].w;
	r4.xy = cb0[15].xz + float2(1.25, 1.25);
	r1.w = r1.w + cb0[15].x;
	r4.xy = float2(1, 1) / r4.xy;
	r1.w = saturate(r1.w * r4.x);
	r3.w = r1.w * -2 + 3;
	r1.w = r1.w * r1.w;
	r1.w = r1.w * r3.w;
	r0.w = r0.w / cb0[15].w;
	r0.w = r0.w + cb0[15].z;
	r0.w = saturate(r4.y * r0.w);
	r3.w = r0.w * -2 + 3;
	r0.w = r0.w * r0.w;
	r0.w = r0.w * r3.w;
	r3.w = i.texcoord3.y * cb0[18].y;
	r3.w = cb0[17].y * i.texcoord3.x + r3.w;
	r3.w = cb0[19].y * i.texcoord3.z + r3.w;
	r3.w = r3.w + -(cb0[16].x);
	r4.x = cb0[16].x + cb0[16].y;
	r3.w = saturate(r3.w / r4.x);
	r3.w = -(r3.w) + 1;
	r3.w = r3.w * r3.w;
	r0.w = r0.w * r3.w;
	r0.w = r0.w * cb0[16].z;
	r0.w = saturate(r1.w * cb0[15].y + r0.w);
	r1.w = -(r0.w) + 2;
	r3.w = -(r2.w) + 1;
	r1.w = r1.w * r3.w + r2.w;
	r0.w = r0.w * r1.w;
	r0.xyz = -(r0.xyz) * r1.xyz + r3.xyz;
	o.xyz = r0.www * r0.xyz + r2.xyz;
	o.w = r2.w;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
