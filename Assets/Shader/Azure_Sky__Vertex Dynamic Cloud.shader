Shader "Azure[Sky]/Vertex Dynamic Cloud"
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
	float4 color : COLOR;
	float4 color1 : COLOR1;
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

int4 _Azure_SunsetColorMode;
float4 _Azure_Pi316;
float4 _Azure_Pi14;
float4 _Azure_Scattering;
float4 _Azure_Pi;
float4 _Azure_NightIntensity;
float4 _Azure_LightSpeed;
float4 _Azure_SunSize;
float4 _Azure_MoonSize;
float4 _Azure_MoonBrightRange;
float4 _Azure_MoonEmission;
float4 _Azure_Kr;
float4 _Azure_Km;
float4 _Azure_DynamicCloudLayer1Altitude;
float4 _Azure_DynamicCloudLayer1Direction;
float4 _Azure_DynamicCloudLayer1Speed;
float4 _Azure_SunDirection;
float4 _Azure_MoonDirection;
float4 _Azure_Br;
float4 _Azure_Bm;
float4 _Azure_MieG;
float4 _Azure_RayleighColor;
float4 _Azure_MieColor;
float4 _Azure_MoonColor;
float4 _Azure_MoonBrightColor;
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
float4 _Azure_SunDiskIntensity;
float4 _Azure_Exposure;
float4 _Azure_StarfieldIntensity;
float4 _Azure_MilkyWayIntensity;
float4 _Azure_DynamicCloudLayer1Density;
float4 _Azure_StarfieldColorBalance;
float4 _Azure_SunDiskColor;
float4 _Azure_DynamicCloudLayer1Color1;
float4 _Azure_DynamicCloudLayer1Color2;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[41];
cb0[0] = float4(asfloat(_Azure_SunsetColorMode.x), _Azure_Pi316.x, _Azure_Pi14.x, _Azure_Scattering.x);
cb0[1] = float4(0.0, _Azure_Pi.x, 0.0, _Azure_NightIntensity.x);
cb0[2] = float4(_Azure_LightSpeed.x, _Azure_SunSize.x, _Azure_MoonSize.x, _Azure_MoonBrightRange.x);
cb0[3] = float4(_Azure_MoonEmission.x, 0.0, 0.0, _Azure_Kr.x);
cb0[4] = float4(_Azure_Km.x, _Azure_DynamicCloudLayer1Altitude.x, _Azure_DynamicCloudLayer1Direction.x, _Azure_DynamicCloudLayer1Speed.x);
cb0[5] = float4(0.0, _Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z);
cb0[6] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
cb0[7] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
cb0[8] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, 0.0);
cb0[9] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _Azure_RayleighColor;
cb0[12] = _Azure_MieColor;
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = _Azure_MoonColor;
cb0[15] = _Azure_MoonBrightColor;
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
	float t1 = cb0[4].w * cb1[0].x;
	float3 t2 = position.x * cb2[4].xyz + position.y * cb2[5].xyz + position.z * cb2[6].xyz;
	float t3 = saturate(500 * cb0[5].z / abs(cb0[2].x));
	float3 t4 = normalize(t2);
	float3 t5 = t4.x * cb0[38].xyz + t4.y * cb0[39].xyz + t4.z * cb0[40].xyz;
	float t6 = normalize(t5).x;
	float t7 = normalize(t5).y;
	float t8 = normalize(t5).z;
	float3 t9 = t6 * cb0[34].xyz + t7 * cb0[35].xyz + t8 * cb0[36].xyz;
	float t10 = dot(float3(t6, t7, t8), cb0[5].yzw);
	float t11 = t8 * cos(cb0[4].z) - t6 * sin(cb0[4].z);
	float t12 = t6 * cos(cb0[4].z) + t8 * sin(cb0[4].z);
	float t13 = t7 * cb0[4].y;
	float3 t14 = normalize(float3(t12, t13, t11));
	o.sv_position = t0.x * cb3[17] + t0.y * cb3[18] + t0.z * cb3[19] + t0.w * cb3[20];
	o.texcoord1 = 2 * (position.x * cb0[18].xyz + position.y * cb0[19].xyz + position.z * cb0[20].xyz) * cb0[2].y;
	o.texcoord2 = float3(-1.5, 1.5, 1.5) * ((position.x * cb0[22].xyz + position.y * cb0[23].xyz + position.z * cb0[24].xyz) * cb0[2].z);
	o.texcoord3 = t9.x * cb0[26].xyz + t9.y * cb0[27].xyz + t9.z * cb0[28].xyz;
	o.texcoord4 = position.x * cb0[30].xyz + position.y * cb0[31].xyz + position.z * cb0[32].xyz;
	o.texcoord6 = float4(0.25 * t14.x - 0.00499999989 + 0.0500000007 * t1, 0.25 * t14.z + t1 - 0.00499999989, 0.349999994 * t14.xz + t1 * float2(0.0500000007, 1) - 0.00650000013);
	float3 t15;
	float3 t16;
	float3 t17;
	if (cb0[0].x == 0) {
		float t18 = (((-0.0187292993 * saturate(t7) + 0.0742610022) * saturate(t7) - 0.212114394) * saturate(t7) + 1.57072878) * sqrt(1 - saturate(t7));
		float t19 = 0.150000006 * pow(93.8850021 - 180 * t18 / cb0[1].y, -1.25300002) + cos(t18);
		float t20 = cb0[3].w / t19;
		float t21 = cb0[4].x / t19;
		t15 = exp(-(t20 * cb0[7].xyz + t21 * cb0[8].xyz));
		float3 t22 = cb0[0].y * cb0[7].xyz * (0.5 * t10 * t10 + 2) * cb0[11].xyz;
		float t23 = cb0[9].x / pow(cb0[9].y - t10 * cb0[9].z, 1.5);
		t16 = t22 / (cb0[7].xyz + cb0[8].xyz) * cb0[1].w * (1 - t15);
		t17 = (cb0[0].z * cb0[8].xyz * t23 * cb0[12].xyz * lerp(t15, 1 - t15, clamp(cb0[5].z, 0, 0.5)) * t3 + t22 * lerp(t15, 1 - t15, clamp(cb0[5].z, 0, 0.5))) / (cb0[7].xyz + cb0[8].xyz) * cb0[0].w * (1 - t15) * t3;
	} else {
		float t24 = (((-0.0187292993 * abs(t7) + 0.0742610022) * abs(t7) - 0.212114394) * abs(t7) + 1.57072878) * sqrt(1 - abs(t7));
		float t25 = 0.150000006 * pow(93.8850021 - 180 * t24 / cb0[1].y, -1.25300002) + cos(t24);
		float t26 = cb0[3].w / t25;
		float t27 = cb0[4].x / t25;
		t15 = exp(-(t26 * cb0[7].xyz + t27 * cb0[8].xyz));
		float3 t28 = cb0[0].y * cb0[7].xyz * (0.5 * t10 * t10 + 2) * cb0[11].xyz;
		float t29 = cb0[9].x / pow(cb0[9].y - t10 * cb0[9].z, 1.5);
		t16 = t28 / (cb0[7].xyz + cb0[8].xyz) * cb0[1].w * (1 - t15);
		t17 = (cb0[0].z * cb0[8].xyz * t29 * cb0[12].xyz * t3 + t28) / (cb0[7].xyz + cb0[8].xyz) * cb0[0].w * (1 - t15) * t3;
	}
	float t30 = t6 * -cb0[6].x + t7 * -cb0[6].y - t8 * cb0[6].z + 1;
	float t31 = 1 / (t30 * cb0[2].w + 1);
	float t32 = 1 / (200 * t30 + cb0[3].x);
	o.texcoord = float3(t6, t7, t8);
	o.texcoord5 = t14;
	o.color = float4(t16 + t17 + saturate(500 * cb0[6].y / abs(cb0[2].x)) * (t32 * cb0[14].xyz + t31 * cb0[15].xyz), t15.z * saturate(1000 * t7));
	o.color1 = float4(t15, t10);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[18];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(_Azure_SunDiskIntensity.x, 0.0, _Azure_Exposure.x, 0.0);
cb0[2] = float4(0.0, 0.0, _Azure_MoonSize.x, 0.0);
cb0[3] = float4(0.0, _Azure_StarfieldIntensity.x, _Azure_MilkyWayIntensity.x, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(_Azure_DynamicCloudLayer1Density.x, _Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z);
cb0[6] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(_Azure_StarfieldColorBalance.x, _Azure_StarfieldColorBalance.y, _Azure_StarfieldColorBalance.z, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = _Azure_SunDiskColor;
cb0[14] = _Azure_MoonColor;
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = _Azure_DynamicCloudLayer1Color1;
cb0[17] = _Azure_DynamicCloudLayer1Color2;


	float4 o;

	int4 r0;
	float4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	r0.x = (cb0[5].x < 25) ? -1 : 0;
	if (r0.x != 0) {
		r0.x = asint(_Azure_CloudNoise.Sample(sampler__Azure_CloudNoise, i.texcoord6.xy));
		r0.yzw = asint(float3(0, 0, 1));
		r1.x = _Azure_CloudNoise.Sample(sampler__Azure_CloudNoise, i.texcoord6.zw);
		r1.yzw = float3(0, 0, 1);
		r2.xyz = asint(log2(cb0[16].xyz));
		r2.xyz = asint(asfloat(r2.xyz) * float3(2.20000005, 2.20000005, 2.20000005));
		r2.xyz = asint(exp2(asfloat(r2.xyz)));
		r3.xyz = log2(cb0[17].xyz);
		r3.xyz = r3.xyz * float3(2.20000005, 2.20000005, 2.20000005);
		r3.xyz = exp2(r3.xyz);
		r0.y = asint(asfloat(r0.y) + r1.y);
		r0.y = asint(log2(asfloat(r0.y)));
		r0.y = asint(asfloat(r0.y) * 0.100000001);
		r0.y = asint(exp2(asfloat(r0.y)));
		r0.x = asint(asfloat(r0.x) * r1.z);
		r0.x = asint(log2(asfloat(r0.x)));
		r0.x = asint(asfloat(r0.x) * 0.25);
		r0.x = asint(exp2(asfloat(r0.x)));
		r0.z = asint(asfloat(r0.x) * asfloat(r0.y));
		r0.w = asint(log2(asfloat(r0.z)));
		r0.w = asint(asfloat(r0.w) * cb0[5].x);
		r0.w = asint(exp2(asfloat(r0.w)));
		r1.x = min(asfloat(r0.w), 1);
		r1.yzw = asfloat(r0.yyy) * -(asfloat(r2.xyz)) + asfloat(r2.xyz);
		r3.xyz = -(asfloat(r2.xyz)) + r3.xyz;
		r2.xyz = asint(asfloat(r0.xxx) * r3.xyz + asfloat(r2.xyz));
		r2.xyz = asint(asfloat(r2.xyz) * float3(2.5, 2.5, 2.5) + -(r1.yzw));
		r0.xyz = asint(asfloat(r0.zzz) * asfloat(r2.xyz) + r1.yzw);
		r1.x = -(r1.x) + 1;
		r1.y = i.texcoord5.y * i.texcoord5.y;
		r1.y = r1.y * r1.y;
		r1.y = r1.y * i.texcoord5.y;
		r0.w = asint(saturate(asfloat(r0.w) * r1.y));
	} else {
		r1.x = 1;
		r0 = int4(0, 0, 0, 0);
	}
	r1.yz = i.texcoord1.xy + float2(0.5, 0.5);
	r2.x = asint(_Azure_SunTexture.Sample(sampler__Azure_SunTexture, r1.yz));
	r2.yzw = asint(float3(0, 0, 1));
	r1.yzw = asfloat(r2.xyz) * cb0[13].xyz;
	r1.yzw = r1.yzw * cb0[1].xxx;
	r1.yzw = r1.yzw * r1.yzw;
	r2.x = asint(saturate(i.color1.w));
	r2.x = asint(asfloat(r2.x) * i.color1.z);
	r2.y = asint(dot(i.texcoord.xyz, i.texcoord.xyz));
	r2.y = asint(rsqrt(asfloat(r2.y)));
	r2.yzw = asint(asfloat(r2.yyy) * i.texcoord.xyz);
	r3.x = saturate(dot(asfloat(r2.yzw), cb0[6].xyz));
	r3.yzw = cb0[2].zzz * cb0[6].xyz;
	r3.yzw = r3.yzw * float3(38400, 38400, 38400);
	r4.xy = asint(i.texcoord2.xy + float2(0.5, 0.5));
	r4.x = asint(_Azure_MoonTexture.Sample(sampler__Azure_MoonTexture, asfloat(r4.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r5 = r3.x * asfloat(r4);
	r3.x = -(asfloat(r4.w)) * r3.x + 1;
	r4.x = asint(dot(-(r3.yzw), -(r3.yzw)));
	r4.x = asint(asfloat(r4.x) + -301716896);
	r4.y = asint(dot(asfloat(r2.yzw), -(r3.yzw)));
	r4.x = asint(asfloat(r4.y) * asfloat(r4.y) + -(asfloat(r4.x)));
	r4.z = asint(sqrt(abs(asfloat(r4.x))));
	r4.y = asint(-(asfloat(r4.z)) + -(asfloat(r4.y)));
	r4.x = asint(min(asfloat(r4.x), asfloat(r4.y)));
	r4.x = (asfloat(r4.x) >= 0) ? -1 : 0;
	r2.yzw = asint(asfloat(r2.yzw) * asfloat(r4.yyy) + -(r3.yzw));
	r3.y = dot(asfloat(r2.yzw), asfloat(r2.yzw));
	r3.y = rsqrt(r3.y);
	r2.yzw = asint(asfloat(r2.yzw) * r3.yyy);
	r2.y = asint(dot(asfloat(r2.yzw), cb0[5].yzw));
	r2.y = asint(max(asfloat(r2.y), 0));
	r2.y = asint(dot(asfloat(r2.yy), r5.ww));
	r2.yzw = asint(asfloat(r2.yyy) * r5.xyz);
	r2.yzw = asint(asfloat(r2.yzw) * cb0[14].xyz);
	r2.yzw = asint(asfloat(r2.yzw) * i.color.www);
	r2 = asint(r1.x * asfloat(r2));
	r2.yzw = r2.yzw & r4.xxx;
	r4.x = asint(_Azure_StarNoiseTexture.Sample(sampler__Azure_StarNoiseTexture, i.texcoord4.xyz));
	r4.yzw = asint(float3(0, 0, 1));
	r3.y = asfloat(r4.x) + asfloat(r4.x);
	r4.x = asint(_Azure_StarfieldTexture.Sample(sampler__Azure_StarfieldTexture, i.texcoord3.xyz));
	r4.yzw = asint(float3(0, 0, 1));
	r5.xyz = asfloat(r4.www) * asfloat(r4.xyz);
	r4.xyz = asint(log2(asfloat(r4.xyz)));
	r4.xyz = asint(asfloat(r4.xyz) * float3(1.5, 1.5, 1.5));
	r4.xyz = asint(exp2(asfloat(r4.xyz)));
	r4.xyz = asint(asfloat(r4.xyz) * cb0[3].zzz);
	r3.yzw = r5.xyz * r3.yyy + asfloat(r4.xyz);
	r3.yzw = r3.yzw * cb0[10].xyz;
	r3.xyz = r3.xxx * r3.yzw;
	r3.xyz = r3.xyz * i.color.www;
	r3.xyz = r3.xyz * cb0[3].yyy;
	r1.yzw = r1.yzw * asfloat(r2.xxx) + i.color.xyz;
	r1.xyz = r3.xyz * r1.xxx + r1.yzw;
	r1.xyz = asfloat(r2.yzw) + r1.xyz;
	r1.xyz = r1.xyz * -(cb0[1].zzz);
	r1.xyz = r1.xyz * float3(1.44269502, 1.44269502, 1.44269502);
	r1.xyz = exp2(r1.xyz);
	r1.xyz = -(r1.xyz) + float3(1, 1, 1);
	r1.xyz = max(r1.xyz, float3(0, 0, 0));
	r1.xyz = log2(r1.xyz);
	r1.xyz = r1.xyz * float3(2.20000005, 2.20000005, 2.20000005);
	r1.xyz = exp2(r1.xyz);
	r0.xyz = asint(asfloat(r0.xyz) + -(r1.xyz));
	o.xyz = asfloat(r0.www) * asfloat(r0.xyz) + r1.xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
