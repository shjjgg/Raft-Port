Shader "Azure[Sky]/Pixel Sky"
{
    Properties
{
	
        _Azure_MoonTexture ("Azure_MoonTexture", 2D) = "white" {}
        _Azure_StarNoiseTexture ("Azure_StarNoiseTexture", 2D) = "white" {}
        _Azure_StarfieldTexture ("Azure_StarfieldTexture", 2D) = "white" {}
        _Azure_SunTexture ("Azure_SunTexture", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "PreviewType" = "Skybox" "QUEUE" = "Background" "RenderType" = "Background" }
        LOD 200
        Pass
        {
			Cull [_Azure_CullMode]
			ZWrite Off
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord[5] : TEXCOORD;
};

Texture2D _Azure_MoonTexture;
TextureCube _Azure_StarNoiseTexture;
TextureCube _Azure_StarfieldTexture;
Texture2D _Azure_SunTexture;

SamplerState sampler__Azure_MoonTexture;
SamplerState sampler__Azure_StarNoiseTexture;
SamplerState sampler__Azure_StarfieldTexture;
SamplerState sampler__Azure_SunTexture;

float4 _Azure_SunSize;
float4 _Azure_MoonSize;
float4x4 _Azure_SunMatrix;
float4x4 _Azure_MoonMatrix;
float4x4 _Azure_StarMatrix;
float4x4 _Azure_NoiseMatrix;
float4x4 _Azure_RelativeSunMatrix;
float4x4 _Azure_UpMatrix;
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
int4 _Azure_SunsetColorMode;
float4 _Azure_Pi316;
float4 _Azure_Pi14;
float4 _Azure_Scattering;
float4 _Azure_SunDiskIntensity;
float4 _Azure_Pi;
float4 _Azure_Exposure;
float4 _Azure_NightIntensity;
float4 _Azure_LightSpeed;
float4 _Azure_MoonBrightRange;
float4 _Azure_MoonEmission;
float4 _Azure_StarfieldIntensity;
float4 _Azure_MilkyWayIntensity;
float4 _Azure_Kr;
float4 _Azure_Km;
float4 _Azure_SunDirection;
float4 _Azure_MoonDirection;
float4 _Azure_Br;
float4 _Azure_Bm;
float4 _Azure_MieG;
float4 _Azure_StarfieldColorBalance;
float4 _Azure_RayleighColor;
float4 _Azure_MieColor;
float4 _Azure_SunDiskColor;
float4 _Azure_MoonColor;
float4 _Azure_MoonBrightColor;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[38];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, _Azure_SunSize.x, _Azure_MoonSize.x, 0.0);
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
cb0[15] = float4(_Azure_SunMatrix[0][0], _Azure_SunMatrix[1][0], _Azure_SunMatrix[2][0], _Azure_SunMatrix[3][0]);
cb0[16] = float4(_Azure_SunMatrix[0][1], _Azure_SunMatrix[1][1], _Azure_SunMatrix[2][1], _Azure_SunMatrix[3][1]);
cb0[17] = float4(_Azure_SunMatrix[0][2], _Azure_SunMatrix[1][2], _Azure_SunMatrix[2][2], _Azure_SunMatrix[3][2]);
cb0[18] = float4(_Azure_SunMatrix[0][3], _Azure_SunMatrix[1][3], _Azure_SunMatrix[2][3], _Azure_SunMatrix[3][3]);
cb0[19] = float4(_Azure_MoonMatrix[0][0], _Azure_MoonMatrix[1][0], _Azure_MoonMatrix[2][0], _Azure_MoonMatrix[3][0]);
cb0[20] = float4(_Azure_MoonMatrix[0][1], _Azure_MoonMatrix[1][1], _Azure_MoonMatrix[2][1], _Azure_MoonMatrix[3][1]);
cb0[21] = float4(_Azure_MoonMatrix[0][2], _Azure_MoonMatrix[1][2], _Azure_MoonMatrix[2][2], _Azure_MoonMatrix[3][2]);
cb0[22] = float4(_Azure_MoonMatrix[0][3], _Azure_MoonMatrix[1][3], _Azure_MoonMatrix[2][3], _Azure_MoonMatrix[3][3]);
cb0[23] = float4(_Azure_StarMatrix[0][0], _Azure_StarMatrix[1][0], _Azure_StarMatrix[2][0], _Azure_StarMatrix[3][0]);
cb0[24] = float4(_Azure_StarMatrix[0][1], _Azure_StarMatrix[1][1], _Azure_StarMatrix[2][1], _Azure_StarMatrix[3][1]);
cb0[25] = float4(_Azure_StarMatrix[0][2], _Azure_StarMatrix[1][2], _Azure_StarMatrix[2][2], _Azure_StarMatrix[3][2]);
cb0[26] = float4(_Azure_StarMatrix[0][3], _Azure_StarMatrix[1][3], _Azure_StarMatrix[2][3], _Azure_StarMatrix[3][3]);
cb0[27] = float4(_Azure_NoiseMatrix[0][0], _Azure_NoiseMatrix[1][0], _Azure_NoiseMatrix[2][0], _Azure_NoiseMatrix[3][0]);
cb0[28] = float4(_Azure_NoiseMatrix[0][1], _Azure_NoiseMatrix[1][1], _Azure_NoiseMatrix[2][1], _Azure_NoiseMatrix[3][1]);
cb0[29] = float4(_Azure_NoiseMatrix[0][2], _Azure_NoiseMatrix[1][2], _Azure_NoiseMatrix[2][2], _Azure_NoiseMatrix[3][2]);
cb0[30] = float4(_Azure_NoiseMatrix[0][3], _Azure_NoiseMatrix[1][3], _Azure_NoiseMatrix[2][3], _Azure_NoiseMatrix[3][3]);
cb0[31] = float4(_Azure_RelativeSunMatrix[0][0], _Azure_RelativeSunMatrix[1][0], _Azure_RelativeSunMatrix[2][0], _Azure_RelativeSunMatrix[3][0]);
cb0[32] = float4(_Azure_RelativeSunMatrix[0][1], _Azure_RelativeSunMatrix[1][1], _Azure_RelativeSunMatrix[2][1], _Azure_RelativeSunMatrix[3][1]);
cb0[33] = float4(_Azure_RelativeSunMatrix[0][2], _Azure_RelativeSunMatrix[1][2], _Azure_RelativeSunMatrix[2][2], _Azure_RelativeSunMatrix[3][2]);
cb0[34] = float4(_Azure_RelativeSunMatrix[0][3], _Azure_RelativeSunMatrix[1][3], _Azure_RelativeSunMatrix[2][3], _Azure_RelativeSunMatrix[3][3]);
cb0[35] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
cb0[36] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
cb0[37] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);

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

	float4 t0 = position.x * cb1[0] + position.y * cb1[1] + position.z * cb1[2] + cb1[3];
	float3 t1 = position.x * cb1[4].xyz + position.y * cb1[5].xyz + position.z * cb1[6].xyz;
	float3 t2 = normalize(t1);
	float3 t3 = t2.x * cb0[35].xyz + t2.y * cb0[36].xyz + t2.z * cb0[37].xyz;
	float3 t4 = normalize(t3).x * cb0[31].xyz + normalize(t3).y * cb0[32].xyz + normalize(t3).z * cb0[33].xyz;
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord[0] = normalize(t3);
	o.texcoord[1] = (position.x * cb0[15].xyz + position.y * cb0[16].xyz + position.z * cb0[17].xyz) * cb0[2].y;
	o.texcoord[2] = float3(-0.75, 0.75, 0.75) * ((position.x * cb0[19].xyz + position.y * cb0[20].xyz + position.z * cb0[21].xyz) * cb0[2].z);
	o.texcoord[3] = t4.x * cb0[23].xyz + t4.y * cb0[24].xyz + t4.z * cb0[25].xyz;
	o.texcoord[4] = position.x * cb0[27].xyz + position.y * cb0[28].xyz + position.z * cb0[29].xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[15];
cb0[0] = float4(asfloat(_Azure_SunsetColorMode.x), _Azure_Pi316.x, _Azure_Pi14.x, _Azure_Scattering.x);
cb0[1] = float4(_Azure_SunDiskIntensity.x, _Azure_Pi.x, _Azure_Exposure.x, _Azure_NightIntensity.x);
cb0[2] = float4(_Azure_LightSpeed.x, 0.0, _Azure_MoonSize.x, _Azure_MoonBrightRange.x);
cb0[3] = float4(_Azure_MoonEmission.x, _Azure_StarfieldIntensity.x, _Azure_MilkyWayIntensity.x, _Azure_Kr.x);
cb0[4] = float4(_Azure_Km.x, _Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z);
cb0[5] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
cb0[6] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
cb0[7] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, 0.0);
cb0[8] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, 0.0);
cb0[9] = float4(_Azure_StarfieldColorBalance.x, _Azure_StarfieldColorBalance.y, _Azure_StarfieldColorBalance.z, 0.0);
cb0[10] = _Azure_RayleighColor;
cb0[11] = _Azure_MieColor;
cb0[12] = _Azure_SunDiskColor;
cb0[13] = _Azure_MoonColor;
cb0[14] = _Azure_MoonBrightColor;


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	float3 r3;
	float3 r4;
	int4 r5;
	float4 r6;
	float4 r7;
	r0.x = dot(i.texcoord[0].xyz, i.texcoord[0].xyz);
	r0.x = rsqrt(r0.x);
	r0.xyz = r0.xxx * i.texcoord[0].xyz;
	r0.w = dot(r0.xyz, cb0[4].yzw);
	r1.x = asint(saturate(dot(r0.xyz, cb0[5].xyz)));
	r1.y = asint(cb0[4].z * 500);
	r1.y = asint(saturate(asfloat(r1.y) / abs(cb0[2].x)));
	if (asint(cb0[0].x) == 0) {
		r1.z = asint(saturate(r0.y));
		r1.w = asint(-(asfloat(r1.z)) + 1);
		r1.w = asint(sqrt(asfloat(r1.w)));
		r2.x = asfloat(r1.z) * -0.0187292993 + 0.0742610022;
		r2.x = r2.x * asfloat(r1.z) + -0.212114394;
		r1.z = asint(r2.x * asfloat(r1.z) + 1.57072878);
		r1.z = asint(asfloat(r1.w) * asfloat(r1.z));
		r1.w = asint(cos(asfloat(r1.z)));
		r1.z = asint(asfloat(r1.z) * 180);
		r1.z = asint(asfloat(r1.z) / cb0[1].y);
		r1.z = asint(-(asfloat(r1.z)) + 93.8850021);
		r1.z = asint(log2(asfloat(r1.z)));
		r1.z = asint(asfloat(r1.z) * -1.25300002);
		r1.z = asint(exp2(asfloat(r1.z)));
		r1.z = asint(asfloat(r1.z) * 0.150000006 + asfloat(r1.w));
		r1.w = asint(cb0[3].w / asfloat(r1.z));
		r1.z = asint(cb0[4].x / asfloat(r1.z));
		r2.xyz = asfloat(r1.zzz) * cb0[7].xyz;
		r2.xyz = cb0[6].xyz * asfloat(r1.www) + r2.xyz;
		r2.xyz = r2.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r2.xyz = exp2(r2.zxy);
		r1.z = asint(max(cb0[4].z, 0));
		r1.z = asint(min(asfloat(r1.z), 0.5));
		r3 = -(r2.yzx) + float3(1, 1, 1);
		r4 = -(r2.yzx) + r3.xyz;
		r4 = asfloat(r1.zzz) * r4.xyz + r2.yzx;
		r1.z = asint(r0.w * r0.w);
		r1.z = asint(asfloat(r1.z) * 0.5 + 2);
		r1.w = asint(-(cb0[8].z) * r0.w + cb0[8].y);
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * 1.5);
		r1.w = asint(exp2(asfloat(r1.w)));
		r1.w = asint(cb0[8].x / asfloat(r1.w));
		r5.xyz = asint(cb0[0].yyy * cb0[6].xyz);
		r5.xyz = asint(asfloat(r1.zzz) * asfloat(r5.xyz));
		r5.xyz = asint(asfloat(r5.xyz) * cb0[10].xyz);
		r6.xyz = cb0[0].zzz * cb0[7].xyz;
		r6.xyz = asfloat(r1.www) * r6.xyz;
		r6.xyz = r6.xyz * cb0[11].xyz;
		r6.xyz = r4.xyz * r6.xyz;
		r6.xyz = asfloat(r1.yyy) * r6.xyz;
		r4 = asfloat(r5.xyz) * r4.xyz + r6.xyz;
		r6.xyz = cb0[6].xyz + cb0[7].xyz;
		r4 = r4.xyz / r6.xyz;
		r4 = r4.xyz * cb0[0].www;
		r4 = r3.xyz * r4.xyz;
		r4 = asfloat(r1.yyy) * r4.xyz;
		r5.xyz = asint(asfloat(r5.xyz) / r6.xyz);
		r5.xyz = asint(asfloat(r5.xyz) * cb0[1].www);
		r3 = r3.xyz * asfloat(r5.xyz);
	} else {
		r1.z = asint(-(abs(r0.y)) + 1);
		r1.z = asint(sqrt(asfloat(r1.z)));
		r1.w = asint(abs(r0.y) * -0.0187292993 + 0.0742610022);
		r1.w = asint(asfloat(r1.w) * abs(r0.y) + -0.212114394);
		r1.w = asint(asfloat(r1.w) * abs(r0.y) + 1.57072878);
		r1.z = asint(asfloat(r1.z) * asfloat(r1.w));
		r1.w = asint(cos(asfloat(r1.z)));
		r1.z = asint(asfloat(r1.z) * 180);
		r1.z = asint(asfloat(r1.z) / cb0[1].y);
		r1.z = asint(-(asfloat(r1.z)) + 93.8850021);
		r1.z = asint(log2(asfloat(r1.z)));
		r1.z = asint(asfloat(r1.z) * -1.25300002);
		r1.z = asint(exp2(asfloat(r1.z)));
		r1.z = asint(asfloat(r1.z) * 0.150000006 + asfloat(r1.w));
		r1.w = asint(cb0[3].w / asfloat(r1.z));
		r1.z = asint(cb0[4].x / asfloat(r1.z));
		r5.xyz = asint(asfloat(r1.zzz) * cb0[7].xyz);
		r5.xyz = asint(cb0[6].xyz * asfloat(r1.www) + asfloat(r5.xyz));
		r5.xyz = asint(asfloat(r5.xyz) * float3(-1.44269502, -1.44269502, -1.44269502));
		r2.xyz = exp2(asfloat(r5.zxy));
		r1.z = asint(r0.w * r0.w);
		r1.z = asint(asfloat(r1.z) * 0.5 + 2);
		r1.w = asint(-(cb0[8].z) * r0.w + cb0[8].y);
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * 1.5);
		r1.w = asint(exp2(asfloat(r1.w)));
		r1.w = asint(cb0[8].x / asfloat(r1.w));
		r5.xyz = asint(cb0[0].yyy * cb0[6].xyz);
		r5.xyz = asint(asfloat(r1.zzz) * asfloat(r5.xyz));
		r5.xyz = asint(asfloat(r5.xyz) * cb0[10].xyz);
		r6.xyz = cb0[0].zzz * cb0[7].xyz;
		r6.xyz = asfloat(r1.www) * r6.xyz;
		r6.xyz = r6.xyz * cb0[11].xyz;
		r6.xyz = r6.xyz * asfloat(r1.yyy) + asfloat(r5.xyz);
		r7.xyz = cb0[6].xyz + cb0[7].xyz;
		r6.xyz = r6.xyz / r7.xyz;
		r6.xyz = r6.xyz * cb0[0].www;
		r2.yzw = -(r2.yzx) + float3(1, 1, 1);
		r6.xyz = r2.yzw * r6.xyz;
		r4 = asfloat(r1.yyy) * r6.xyz;
		r1.yzw = asint(asfloat(r5.xyz) / r7.xyz);
		r1.yzw = asint(asfloat(r1.yzw) * cb0[1].www);
		r3 = r2.yzw * asfloat(r1.yzw);
	}
	r1.y = asint(saturate(r0.y * 1000));
	r1.y = asint(r2.x * asfloat(r1.y));
	r1.zw = asint(i.texcoord[1].xy + float2(0.5, 0.5));
	r5.x = asint(_Azure_SunTexture.Sample(sampler__Azure_SunTexture, asfloat(r1.zw)));
	r5.yzw = asint(float3(0, 0, 1));
	r2.yzw = asfloat(r5.xyz) * cb0[12].xyz;
	r2.yzw = r2.yzw * cb0[1].xxx;
	r2.yzw = r2.yzw * r2.yzw;
	r0.w = saturate(r0.w);
	r0.w = r0.w * r2.x;
	r5.xyz = asint(cb0[2].zzz * cb0[5].xyz);
	r5.xyz = asint(asfloat(r5.xyz) * float3(38400, 38400, 38400));
	r1.zw = asint(i.texcoord[2].xy + float2(0.5, 0.5));
	r6.x = _Azure_MoonTexture.Sample(sampler__Azure_MoonTexture, asfloat(r1.zw));
	r6.yzw = float3(0, 0, 1);
	r7 = asfloat(r1.x) * r6;
	r1.x = asint(-(r6.w) * asfloat(r1.x) + 1);
	r1.z = asint(dot(-(asfloat(r5.xyz)), -(asfloat(r5.xyz))));
	r1.z = asint(asfloat(r1.z) + -301716896);
	r1.w = asint(dot(r0.xyz, -(asfloat(r5.xyz))));
	r1.z = asint(asfloat(r1.w) * asfloat(r1.w) + -(asfloat(r1.z)));
	r2.x = sqrt(abs(asfloat(r1.z)));
	r1.w = asint(-(asfloat(r1.w)) + -(r2.x));
	r1.z = asint(min(asfloat(r1.z), asfloat(r1.w)));
	r1.z = (asfloat(r1.z) >= 0) ? -1 : 0;
	r5.xyz = asint(r0.xyz * asfloat(r1.www) + -(asfloat(r5.xyz)));
	r1.w = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r5.xyz = asint(asfloat(r1.www) * asfloat(r5.xyz));
	r1.w = asint(dot(asfloat(r5.xyz), cb0[4].yzw));
	r1.w = asint(max(asfloat(r1.w), 0));
	r1.w = asint(dot(asfloat(r1.ww), r7.ww));
	r5.xyz = asint(asfloat(r1.www) * r7.xyz);
	r5.xyz = asint(asfloat(r5.xyz) * cb0[13].xyz);
	r5.xyz = asint(asfloat(r1.yyy) * asfloat(r5.xyz));
	r5.xyz = r1.zzz & r5.xyz;
	r1.z = asint(cb0[5].y * 500);
	r1.z = asint(saturate(asfloat(r1.z) / abs(cb0[2].x)));
	r0.x = dot(r0.xyz, -(cb0[5].xyz));
	r0.x = r0.x + 1;
	r0.y = r0.x * cb0[2].w + 1;
	r0.y = 1 / r0.y;
	r0.x = r0.x * 200 + cb0[3].x;
	r0.x = 1 / r0.x;
	r6.xyz = r0.xxx * cb0[13].xyz;
	r0.xyz = r0.yyy * cb0[14].xyz + r6.xyz;
	r6.x = _Azure_StarNoiseTexture.Sample(sampler__Azure_StarNoiseTexture, i.texcoord[4].xyz);
	r6.yzw = float3(0, 0, 1);
	r1.w = asint(r6.x + r6.x);
	r6.x = _Azure_StarfieldTexture.Sample(sampler__Azure_StarfieldTexture, i.texcoord[3].xyz);
	r6.yzw = float3(0, 0, 1);
	r7.xyz = r6.www * r6.xyz;
	r6.xyz = log2(r6.xyz);
	r6.xyz = r6.xyz * float3(1.5, 1.5, 1.5);
	r6.xyz = exp2(r6.xyz);
	r6.xyz = r6.xyz * cb0[3].zzz;
	r6.xyz = r7.xyz * asfloat(r1.www) + r6.xyz;
	r6.xyz = r6.xyz * cb0[9].xyz;
	r6.xyz = asfloat(r1.xxx) * r6.xyz;
	r1.xyw = asint(asfloat(r1.yyy) * r6.xyz);
	r2.xyz = r2.yzw * r0.www + r4.xyz;
	r2.xyz = r3.xyz + r2.xyz;
	r1.xyw = asint(asfloat(r1.xyw) * cb0[3].yyy + r2.xyz);
	r1.xyw = asint(asfloat(r5.xyz) + asfloat(r1.xyw));
	r0.xyz = r0.xyz * asfloat(r1.zzz) + asfloat(r1.xyw);
	r0.xyz = r0.xyz * -(cb0[1].zzz);
	r0.xyz = r0.xyz * float3(1.44269502, 1.44269502, 1.44269502);
	r0.xyz = exp2(r0.xyz);
	r0.xyz = -(r0.xyz) + float3(1, 1, 1);
	r0.xyz = max(r0.xyz, float3(0, 0, 0));
	r0.xyz = log2(r0.xyz);
	r0.xyz = r0.xyz * float3(2.20000005, 2.20000005, 2.20000005);
	o.xyz = exp2(r0.xyz);
	o.w = 1;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
