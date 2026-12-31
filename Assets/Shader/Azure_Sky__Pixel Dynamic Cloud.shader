Shader "Azure[Sky]/Pixel Dynamic Cloud"
{
    Properties
{
	
        _Azure_CloudNoise ("Azure_CloudNoise", 2D) = "white" {}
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
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
	float4 texcoord6 : TEXCOORD6;
};

Texture2D _Azure_CloudNoise;
Texture2D _Azure_MoonTexture;
TextureCube _Azure_StarNoiseTexture;
TextureCube _Azure_StarfieldTexture;
Texture2D _Azure_SunTexture;

SamplerState sampler__Azure_CloudNoise;
SamplerState sampler__Azure_MoonTexture;
SamplerState sampler__Azure_StarNoiseTexture;
SamplerState sampler__Azure_StarfieldTexture;
SamplerState sampler__Azure_SunTexture;

float4 _Azure_SunSize;
float4 _Azure_MoonSize;
float4 _Azure_DynamicCloudLayer1Altitude;
float4 _Azure_DynamicCloudLayer1Direction;
float4 _Azure_DynamicCloudLayer1Speed;
float4x4 _Azure_SunMatrix;
float4x4 _Azure_MoonMatrix;
float4x4 _Azure_StarMatrix;
float4x4 _Azure_NoiseMatrix;
float4x4 _Azure_RelativeSunMatrix;
float4x4 _Azure_UpMatrix;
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
float4 _Azure_DynamicCloudLayer1Density;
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
float4 _Azure_DynamicCloudLayer1Color1;
float4 _Azure_DynamicCloudLayer1Color2;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[41];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, _Azure_SunSize.x, _Azure_MoonSize.x, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, _Azure_DynamicCloudLayer1Altitude.x, _Azure_DynamicCloudLayer1Direction.x, _Azure_DynamicCloudLayer1Speed.x);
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
cb0[18] = float4(_Azure_SunMatrix[0][0], _Azure_SunMatrix[1][0], _Azure_SunMatrix[2][0], _Azure_SunMatrix[3][0]);
cb0[19] = float4(_Azure_SunMatrix[0][1], _Azure_SunMatrix[1][1], _Azure_SunMatrix[2][1], _Azure_SunMatrix[3][1]);
cb0[20] = float4(_Azure_SunMatrix[0][2], _Azure_SunMatrix[1][2], _Azure_SunMatrix[2][2], _Azure_SunMatrix[3][2]);
cb0[21] = float4(_Azure_SunMatrix[0][3], _Azure_SunMatrix[1][3], _Azure_SunMatrix[2][3], _Azure_SunMatrix[3][3]);
cb0[22] = float4(_Azure_MoonMatrix[0][0], _Azure_MoonMatrix[1][0], _Azure_MoonMatrix[2][0], _Azure_MoonMatrix[3][0]);
cb0[23] = float4(_Azure_MoonMatrix[0][1], _Azure_MoonMatrix[1][1], _Azure_MoonMatrix[2][1], _Azure_MoonMatrix[3][1]);
cb0[24] = float4(_Azure_MoonMatrix[0][2], _Azure_MoonMatrix[1][2], _Azure_MoonMatrix[2][2], _Azure_MoonMatrix[3][2]);
cb0[25] = float4(_Azure_MoonMatrix[0][3], _Azure_MoonMatrix[1][3], _Azure_MoonMatrix[2][3], _Azure_MoonMatrix[3][3]);
cb0[26] = float4(_Azure_StarMatrix[0][0], _Azure_StarMatrix[1][0], _Azure_StarMatrix[2][0], _Azure_StarMatrix[3][0]);
cb0[27] = float4(_Azure_StarMatrix[0][1], _Azure_StarMatrix[1][1], _Azure_StarMatrix[2][1], _Azure_StarMatrix[3][1]);
cb0[28] = float4(_Azure_StarMatrix[0][2], _Azure_StarMatrix[1][2], _Azure_StarMatrix[2][2], _Azure_StarMatrix[3][2]);
cb0[29] = float4(_Azure_StarMatrix[0][3], _Azure_StarMatrix[1][3], _Azure_StarMatrix[2][3], _Azure_StarMatrix[3][3]);
cb0[30] = float4(_Azure_NoiseMatrix[0][0], _Azure_NoiseMatrix[1][0], _Azure_NoiseMatrix[2][0], _Azure_NoiseMatrix[3][0]);
cb0[31] = float4(_Azure_NoiseMatrix[0][1], _Azure_NoiseMatrix[1][1], _Azure_NoiseMatrix[2][1], _Azure_NoiseMatrix[3][1]);
cb0[32] = float4(_Azure_NoiseMatrix[0][2], _Azure_NoiseMatrix[1][2], _Azure_NoiseMatrix[2][2], _Azure_NoiseMatrix[3][2]);
cb0[33] = float4(_Azure_NoiseMatrix[0][3], _Azure_NoiseMatrix[1][3], _Azure_NoiseMatrix[2][3], _Azure_NoiseMatrix[3][3]);
cb0[34] = float4(_Azure_RelativeSunMatrix[0][0], _Azure_RelativeSunMatrix[1][0], _Azure_RelativeSunMatrix[2][0], _Azure_RelativeSunMatrix[3][0]);
cb0[35] = float4(_Azure_RelativeSunMatrix[0][1], _Azure_RelativeSunMatrix[1][1], _Azure_RelativeSunMatrix[2][1], _Azure_RelativeSunMatrix[3][1]);
cb0[36] = float4(_Azure_RelativeSunMatrix[0][2], _Azure_RelativeSunMatrix[1][2], _Azure_RelativeSunMatrix[2][2], _Azure_RelativeSunMatrix[3][2]);
cb0[37] = float4(_Azure_RelativeSunMatrix[0][3], _Azure_RelativeSunMatrix[1][3], _Azure_RelativeSunMatrix[2][3], _Azure_RelativeSunMatrix[3][3]);
cb0[38] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
cb0[39] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
cb0[40] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);

float4 cb1[1];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);

float4 cb2[7];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;
cb2[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb2[5] = _ProjectionParams;
cb2[6] = _ScreenParams;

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

	float4 t0 = position.x * cb2[0] + position.y * cb2[1] + position.z * cb2[2] + cb2[3];
	float3 t1 = position.x * cb2[4].xyz + position.y * cb2[5].xyz + position.z * cb2[6].xyz;
	float3 t2 = normalize(t1);
	float3 t3 = t2.x * cb0[38].xyz + t2.y * cb0[39].xyz + t2.z * cb0[40].xyz;
	float t4 = cb0[4].w * cb1[0].x;
	float3 t5 = normalize(t3);
	float3 t6 = t5.x * cb0[34].xyz + t5.y * cb0[35].xyz + t5.z * cb0[36].xyz;
	float t7 = t5.x * cos(cb0[4].z) + t5.z * sin(cb0[4].z);
	float t8 = t5.y * cb0[4].y;
	float t9 = t5.z * cos(cb0[4].z) - t5.x * sin(cb0[4].z);
	float3 t10 = normalize(float3(t7, t8, t9));
	o.sv_position = t0.x * cb3[17] + t0.y * cb3[18] + t0.z * cb3[19] + t0.w * cb3[20];
	o.texcoord = t5;
	o.texcoord1 = (position.x * cb0[18].xyz + position.y * cb0[19].xyz + position.z * cb0[20].xyz) * cb0[2].y;
	o.texcoord2 = float3(-0.75, 0.75, 0.75) * ((position.x * cb0[22].xyz + position.y * cb0[23].xyz + position.z * cb0[24].xyz) * cb0[2].z);
	o.texcoord3 = t6.x * cb0[26].xyz + t6.y * cb0[27].xyz + t6.z * cb0[28].xyz;
	o.texcoord4 = position.x * cb0[30].xyz + position.y * cb0[31].xyz + position.z * cb0[32].xyz;
	o.texcoord5 = t10;
	o.texcoord6 = float4(0.25 * t10.x - 0.00499999989 + 0.0500000007 * t4, 0.25 * t10.z + t4 - 0.00499999989, 0.349999994 * t10.xz + t4 * float2(0.0500000007, 1) - 0.00650000013);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[18];
cb0[0] = float4(asfloat(_Azure_SunsetColorMode.x), _Azure_Pi316.x, _Azure_Pi14.x, _Azure_Scattering.x);
cb0[1] = float4(_Azure_SunDiskIntensity.x, _Azure_Pi.x, _Azure_Exposure.x, _Azure_NightIntensity.x);
cb0[2] = float4(_Azure_LightSpeed.x, 0.0, _Azure_MoonSize.x, _Azure_MoonBrightRange.x);
cb0[3] = float4(_Azure_MoonEmission.x, _Azure_StarfieldIntensity.x, _Azure_MilkyWayIntensity.x, _Azure_Kr.x);
cb0[4] = float4(_Azure_Km.x, 0.0, 0.0, 0.0);
cb0[5] = float4(_Azure_DynamicCloudLayer1Density.x, _Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z);
cb0[6] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
cb0[7] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
cb0[8] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, 0.0);
cb0[9] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, 0.0);
cb0[10] = float4(_Azure_StarfieldColorBalance.x, _Azure_StarfieldColorBalance.y, _Azure_StarfieldColorBalance.z, 0.0);
cb0[11] = _Azure_RayleighColor;
cb0[12] = _Azure_MieColor;
cb0[13] = _Azure_SunDiskColor;
cb0[14] = _Azure_MoonColor;
cb0[15] = _Azure_MoonBrightColor;
cb0[16] = _Azure_DynamicCloudLayer1Color1;
cb0[17] = _Azure_DynamicCloudLayer1Color2;


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	int4 r6;
	float4 r7;
	float4 r8;
	r0.x = dot(i.texcoord.xyz, i.texcoord.xyz);
	r0.x = rsqrt(r0.x);
	r0.xyz = r0.xxx * i.texcoord.xyz;
	r0.w = dot(r0.xyz, cb0[5].yzw);
	r1.x = asint(saturate(dot(r0.xyz, cb0[6].xyz)));
	r1.y = asint(cb0[5].z * 500);
	r1.y = asint(saturate(asfloat(r1.y) / abs(cb0[2].x)));
	if (asint(cb0[0].x) == 0) {
		r1.z = asint(saturate(r0.y));
		r1.w = asint(-(asfloat(r1.z)) + 1);
		r1.w = asint(sqrt(asfloat(r1.w)));
		r2.x = asint(asfloat(r1.z) * -0.0187292993 + 0.0742610022);
		r2.x = asint(asfloat(r2.x) * asfloat(r1.z) + -0.212114394);
		r1.z = asint(asfloat(r2.x) * asfloat(r1.z) + 1.57072878);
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
		r2.xyz = asint(asfloat(r1.zzz) * cb0[8].xyz);
		r2.xyz = asint(cb0[7].xyz * asfloat(r1.www) + asfloat(r2.xyz));
		r2.xyz = asint(asfloat(r2.xyz) * float3(-1.44269502, -1.44269502, -1.44269502));
		r2.xyz = asint(exp2(asfloat(r2.zxy)));
		r1.z = asint(max(cb0[5].z, 0));
		r1.z = asint(min(asfloat(r1.z), 0.5));
		r3.xyz = -(asfloat(r2.yzx)) + float3(1, 1, 1);
		r4.xyz = -(asfloat(r2.yzx)) + r3.xyz;
		r4.xyz = asfloat(r1.zzz) * r4.xyz + asfloat(r2.yzx);
		r1.z = asint(r0.w * r0.w);
		r1.z = asint(asfloat(r1.z) * 0.5 + 2);
		r1.w = asint(-(cb0[9].z) * r0.w + cb0[9].y);
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * 1.5);
		r1.w = asint(exp2(asfloat(r1.w)));
		r1.w = asint(cb0[9].x / asfloat(r1.w));
		r5.xyz = cb0[0].yyy * cb0[7].xyz;
		r5.xyz = asfloat(r1.zzz) * r5.xyz;
		r5.xyz = r5.xyz * cb0[11].xyz;
		r6.xyz = asint(cb0[0].zzz * cb0[8].xyz);
		r6.xyz = asint(asfloat(r1.www) * asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r6.xyz) * cb0[12].xyz);
		r6.xyz = asint(r4.xyz * asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r1.yyy) * asfloat(r6.xyz));
		r4.xyz = r5.xyz * r4.xyz + asfloat(r6.xyz);
		r6.xyz = asint(cb0[7].xyz + cb0[8].xyz);
		r4.xyz = r4.xyz / asfloat(r6.xyz);
		r4.xyz = r4.xyz * cb0[0].www;
		r4.xyz = r3.xyz * r4.xyz;
		r4.xyz = asfloat(r1.yyy) * r4.xyz;
		r5.xyz = r5.xyz / asfloat(r6.xyz);
		r5.xyz = r5.xyz * cb0[1].www;
		r3.xyz = r3.xyz * r5.xyz;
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
		r5.xyz = asfloat(r1.zzz) * cb0[8].xyz;
		r5.xyz = cb0[7].xyz * asfloat(r1.www) + r5.xyz;
		r5.xyz = r5.xyz * float3(-1.44269502, -1.44269502, -1.44269502);
		r2.xyz = asint(exp2(r5.zxy));
		r1.z = asint(r0.w * r0.w);
		r1.z = asint(asfloat(r1.z) * 0.5 + 2);
		r1.w = asint(-(cb0[9].z) * r0.w + cb0[9].y);
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * 1.5);
		r1.w = asint(exp2(asfloat(r1.w)));
		r1.w = asint(cb0[9].x / asfloat(r1.w));
		r5.xyz = cb0[0].yyy * cb0[7].xyz;
		r5.xyz = asfloat(r1.zzz) * r5.xyz;
		r5.xyz = r5.xyz * cb0[11].xyz;
		r6.xyz = asint(cb0[0].zzz * cb0[8].xyz);
		r6.xyz = asint(asfloat(r1.www) * asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r6.xyz) * cb0[12].xyz);
		r6.xyz = asint(asfloat(r6.xyz) * asfloat(r1.yyy) + r5.xyz);
		r7.xyz = cb0[7].xyz + cb0[8].xyz;
		r6.xyz = asint(asfloat(r6.xyz) / r7.xyz);
		r6.xyz = asint(asfloat(r6.xyz) * cb0[0].www);
		r2.yzw = asint(-(asfloat(r2.yzx)) + float3(1, 1, 1));
		r6.xyz = asint(asfloat(r2.yzw) * asfloat(r6.xyz));
		r4.xyz = asfloat(r1.yyy) * asfloat(r6.xyz);
		r1.yzw = asint(r5.xyz / r7.xyz);
		r1.yzw = asint(asfloat(r1.yzw) * cb0[1].www);
		r3.xyz = asfloat(r2.yzw) * asfloat(r1.yzw);
	}
	r1.y = asint(saturate(r0.y * 1000));
	r1.y = asint(asfloat(r2.x) * asfloat(r1.y));
	r1.z = (cb0[5].x < 25) ? -1 : 0;
	if (r1.z != 0) {
		r5.x = _Azure_CloudNoise.Sample(sampler__Azure_CloudNoise, i.texcoord6.xy);
		r5.yzw = float3(0, 0, 1);
		r6.x = asint(_Azure_CloudNoise.Sample(sampler__Azure_CloudNoise, i.texcoord6.zw));
		r6.yzw = asint(float3(0, 0, 1));
		r2.yzw = asint(log2(cb0[16].xyz));
		r2.yzw = asint(asfloat(r2.yzw) * float3(2.20000005, 2.20000005, 2.20000005));
		r2.yzw = asint(exp2(asfloat(r2.yzw)));
		r7.xyz = log2(cb0[17].xyz);
		r7.xyz = r7.xyz * float3(2.20000005, 2.20000005, 2.20000005);
		r7.xyz = exp2(r7.xyz);
		r1.z = asint(r5.y + asfloat(r6.y));
		r1.z = asint(log2(asfloat(r1.z)));
		r1.z = asint(asfloat(r1.z) * 0.100000001);
		r1.z = asint(exp2(asfloat(r1.z)));
		r1.w = asint(r5.x * asfloat(r6.z));
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * 0.25);
		r1.w = asint(exp2(asfloat(r1.w)));
		r3.w = asfloat(r1.w) * asfloat(r1.z);
		r4.w = log2(r3.w);
		r4.w = r4.w * cb0[5].x;
		r4.w = exp2(r4.w);
		r5.x = min(r4.w, 1);
		r5.yzw = asfloat(r1.zzz) * -(asfloat(r2.yzw)) + asfloat(r2.yzw);
		r6.xyz = asint(-(asfloat(r2.yzw)) + r7.xyz);
		r2.yzw = asint(asfloat(r1.www) * asfloat(r6.xyz) + asfloat(r2.yzw));
		r2.yzw = asint(asfloat(r2.yzw) * float3(2.5, 2.5, 2.5) + -(r5.yzw));
		r2.yzw = asint(r3.www * asfloat(r2.yzw) + r5.yzw);
		r1.z = asint(-(r5.x) + 1);
		r1.w = asint(i.texcoord5.y * i.texcoord5.y);
		r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
		r1.w = asint(asfloat(r1.w) * i.texcoord5.y);
		r1.w = asint(saturate(r4.w * asfloat(r1.w)));
	} else {
		r2.yzw = int3(0, 0, 0);
		r1.zw = int2(1065353216, 0);
	}
	r5.xy = i.texcoord1.xy + float2(0.5, 0.5);
	r5.x = _Azure_SunTexture.Sample(sampler__Azure_SunTexture, r5.xy);
	r5.yzw = float3(0, 0, 1);
	r5.xyz = r5.xyz * cb0[13].xyz;
	r5.xyz = r5.xyz * cb0[1].xxx;
	r5.xyz = r5.xyz * r5.xyz;
	r0.w = saturate(r0.w);
	r0.w = r0.w * asfloat(r2.x);
	r0.w = asfloat(r1.z) * r0.w;
	r6.xyz = asint(cb0[2].zzz * cb0[6].xyz);
	r6.xyz = asint(asfloat(r6.xyz) * float3(38400, 38400, 38400));
	r7.xy = i.texcoord2.xy + float2(0.5, 0.5);
	r7.x = _Azure_MoonTexture.Sample(sampler__Azure_MoonTexture, r7.xy);
	r7.yzw = float3(0, 0, 1);
	r8 = asfloat(r1.x) * r7;
	r1.x = asint(-(r7.w) * asfloat(r1.x) + 1);
	r2.x = asint(dot(-(asfloat(r6.xyz)), -(asfloat(r6.xyz))));
	r2.x = asint(asfloat(r2.x) + -301716896);
	r3.w = dot(r0.xyz, -(asfloat(r6.xyz)));
	r2.x = asint(r3.w * r3.w + -(asfloat(r2.x)));
	r4.w = sqrt(abs(asfloat(r2.x)));
	r3.w = -(r3.w) + -(r4.w);
	r2.x = asint(min(asfloat(r2.x), r3.w));
	r2.x = (asfloat(r2.x) >= 0) ? -1 : 0;
	r6.xyz = asint(r0.xyz * r3.www + -(asfloat(r6.xyz)));
	r3.w = dot(asfloat(r6.xyz), asfloat(r6.xyz));
	r3.w = rsqrt(r3.w);
	r6.xyz = asint(r3.www * asfloat(r6.xyz));
	r3.w = dot(asfloat(r6.xyz), cb0[5].yzw);
	r3.w = max(r3.w, 0);
	r3.w = dot(r3.ww, r8.ww);
	r6.xyz = asint(r3.www * r8.xyz);
	r6.xyz = asint(asfloat(r6.xyz) * cb0[14].xyz);
	r6.xyz = asint(asfloat(r1.yyy) * asfloat(r6.xyz));
	r6.xyz = asint(asfloat(r1.zzz) * asfloat(r6.xyz));
	r6.xyz = r2.xxx & r6.xyz;
	r2.x = asint(cb0[6].y * 500);
	r2.x = asint(saturate(asfloat(r2.x) / abs(cb0[2].x)));
	r0.x = dot(r0.xyz, -(cb0[6].xyz));
	r0.x = r0.x + 1;
	r0.y = r0.x * cb0[2].w + 1;
	r0.y = 1 / r0.y;
	r0.x = r0.x * 200 + cb0[3].x;
	r0.x = 1 / r0.x;
	r7.xyz = r0.xxx * cb0[14].xyz;
	r0.xyz = r0.yyy * cb0[15].xyz + r7.xyz;
	r7.x = _Azure_StarNoiseTexture.Sample(sampler__Azure_StarNoiseTexture, i.texcoord4.xyz);
	r7.yzw = float3(0, 0, 1);
	r3.w = r7.x + r7.x;
	r7.x = _Azure_StarfieldTexture.Sample(sampler__Azure_StarfieldTexture, i.texcoord3.xyz);
	r7.yzw = float3(0, 0, 1);
	r8.xyz = r7.www * r7.xyz;
	r7.xyz = log2(r7.xyz);
	r7.xyz = r7.xyz * float3(1.5, 1.5, 1.5);
	r7.xyz = exp2(r7.xyz);
	r7.xyz = r7.xyz * cb0[3].zzz;
	r7.xyz = r8.xyz * r3.www + r7.xyz;
	r7.xyz = r7.xyz * cb0[10].xyz;
	r7.xyz = asfloat(r1.xxx) * r7.xyz;
	r7.xyz = asfloat(r1.yyy) * r7.xyz;
	r7.xyz = r7.xyz * cb0[3].yyy;
	r4.xyz = r5.xyz * r0.www + r4.xyz;
	r3.xyz = r3.xyz + r4.xyz;
	r1.xyz = asint(r7.xyz * asfloat(r1.zzz) + r3.xyz);
	r1.xyz = asint(asfloat(r6.xyz) + asfloat(r1.xyz));
	r0.xyz = r0.xyz * asfloat(r2.xxx) + asfloat(r1.xyz);
	r0.xyz = r0.xyz * -(cb0[1].zzz);
	r0.xyz = r0.xyz * float3(1.44269502, 1.44269502, 1.44269502);
	r0.xyz = exp2(r0.xyz);
	r0.xyz = -(r0.xyz) + float3(1, 1, 1);
	r0.xyz = max(r0.xyz, float3(0, 0, 0));
	r0.xyz = log2(r0.xyz);
	r0.xyz = r0.xyz * float3(2.20000005, 2.20000005, 2.20000005);
	r0.xyz = exp2(r0.xyz);
	r1.xyz = asint(-(r0.xyz) + asfloat(r2.yzw));
	o.xyz = asfloat(r1.www) * asfloat(r1.xyz) + r0.xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
