Shader "Azure[Sky]/Vertex Static Cloud"
{
    Properties
{
	
        _Azure_MoonTexture ("Azure_MoonTexture", 2D) = "white" {}
        _Azure_StarNoiseTexture ("Azure_StarNoiseTexture", 2D) = "white" {}
        _Azure_StarfieldTexture ("Azure_StarfieldTexture", 2D) = "white" {}
        _Azure_StaticCloudTextureDestination ("Azure_StaticCloudTextureDestination", 2D) = "white" {}
        _Azure_StaticCloudTextureSource ("Azure_StaticCloudTextureSource", 2D) = "white" {}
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
	float4 color : COLOR;
	float4 color1 : COLOR1;
};

Texture2D _Azure_MoonTexture;
TextureCube _Azure_StarNoiseTexture;
TextureCube _Azure_StarfieldTexture;
Texture2D _Azure_StaticCloudTextureDestination;
Texture2D _Azure_StaticCloudTextureSource;
Texture2D _Azure_SunTexture;

SamplerState sampler__Azure_MoonTexture;
SamplerState sampler__Azure_StarNoiseTexture;
SamplerState sampler__Azure_StarfieldTexture;
SamplerState sampler__Azure_StaticCloudTextureDestination;
SamplerState sampler__Azure_StaticCloudTextureSource;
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
float4 _Azure_StaticCloudScattering;
float4 _Azure_StaticCloudExtinction;
float4 _Azure_StaticCloudPower;
float4 _Azure_StaticCloudIntensity;
float4 _Azure_StaticCloudRotationSpeed;
float4 _Azure_WeatherTransitionTime;
float4 _Azure_StarfieldColorBalance;
float4 _Azure_SunDiskColor;
float4 _Azure_StaticCloudColor;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[41];
cb0[0] = float4(asfloat(_Azure_SunsetColorMode.x), _Azure_Pi316.x, _Azure_Pi14.x, _Azure_Scattering.x);
cb0[1] = float4(0.0, _Azure_Pi.x, 0.0, _Azure_NightIntensity.x);
cb0[2] = float4(_Azure_LightSpeed.x, _Azure_SunSize.x, _Azure_MoonSize.x, _Azure_MoonBrightRange.x);
cb0[3] = float4(_Azure_MoonEmission.x, 0.0, 0.0, _Azure_Kr.x);
cb0[4] = float4(_Azure_Km.x, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(_Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z, 0.0);
cb0[7] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
cb0[8] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
cb0[9] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, 0.0);
cb0[10] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = _Azure_RayleighColor;
cb0[13] = _Azure_MieColor;
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = _Azure_MoonColor;
cb0[16] = _Azure_MoonBrightColor;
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
	float t2 = saturate(500 * cb0[6].y / abs(cb0[2].x));
	float3 t3 = normalize(t1);
	float3 t4 = normalize(t3.x * cb0[38].xyz + t3.y * cb0[39].xyz + t3.z * cb0[40].xyz);
	float3 t5 = t4.x * cb0[34].xyz + t4.y * cb0[35].xyz + t4.z * cb0[36].xyz;
	float t6 = dot(t4, cb0[6].xyz);
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.texcoord[1] = 2 * (position.x * cb0[18].xyz + position.y * cb0[19].xyz + position.z * cb0[20].xyz) * cb0[2].y;
	o.texcoord[2] = float3(-1.5, 1.5, 1.5) * ((position.x * cb0[22].xyz + position.y * cb0[23].xyz + position.z * cb0[24].xyz) * cb0[2].z);
	o.texcoord[3] = t5.x * cb0[26].xyz + t5.y * cb0[27].xyz + t5.z * cb0[28].xyz;
	o.texcoord[4] = position.x * cb0[30].xyz + position.y * cb0[31].xyz + position.z * cb0[32].xyz;
	float3 t7;
	float3 t8;
	float3 t9;
	if (cb0[0].x == 0) {
		float3 t10 = cb0[0].y * cb0[8].xyz * (0.5 * t6 * t6 + 2) * cb0[12].xyz;
		float t11 = cb0[10].x / pow(cb0[10].y - t6 * cb0[10].z, 1.5);
		float t12 = saturate(t4.y);
		float t13 = sqrt(1 - t12) * (t12 * (t12 * (-0.0187292993 * t12 + 0.0742610022) - 0.212114394) + 1.57072878);
		float t14 = 0.150000006 * pow(93.8850021 - 180 * t13 / cb0[1].y, -1.25300002) + cos(t13);
		float t15 = cb0[3].w / t14;
		float t16 = cb0[4].x / t14;
		t7 = exp(-(t15 * cb0[8].xyz + t16 * cb0[9].xyz));
		t8 = t10 / (cb0[8].xyz + cb0[9].xyz) * cb0[1].w * (1 - t7);
		t9 = (cb0[0].z * cb0[9].xyz * t11 * cb0[13].xyz * lerp(t7, 1 - t7, clamp(cb0[6].y, 0, 0.5)) * t2 + t10 * lerp(t7, 1 - t7, clamp(cb0[6].y, 0, 0.5))) / (cb0[8].xyz + cb0[9].xyz) * cb0[0].w * (1 - t7) * t2;
	} else {
		float3 t17 = cb0[0].y * cb0[8].xyz * (0.5 * t6 * t6 + 2) * cb0[12].xyz;
		float t18 = cb0[10].x / pow(cb0[10].y - t6 * cb0[10].z, 1.5);
		float t19 = abs(t4.y);
		float t20 = sqrt(1 - t19) * (t19 * (t19 * (-0.0187292993 * t19 + 0.0742610022) - 0.212114394) + 1.57072878);
		float t21 = 0.150000006 * pow(93.8850021 - 180 * t20 / cb0[1].y, -1.25300002) + cos(t20);
		float t22 = cb0[3].w / t21;
		float t23 = cb0[4].x / t21;
		t7 = exp(-(t22 * cb0[8].xyz + t23 * cb0[9].xyz));
		t8 = t17 / (cb0[8].xyz + cb0[9].xyz) * cb0[1].w * (1 - t7);
		t9 = (cb0[0].z * cb0[9].xyz * t18 * cb0[13].xyz * t2 + t17) / (cb0[8].xyz + cb0[9].xyz) * cb0[0].w * (1 - t7) * t2;
	}
	float t24 = dot(t4, -cb0[7].xyz) + 1;
	float t25 = 1 / (t24 * cb0[2].w + 1);
	float t26 = 1 / (200 * t24 + cb0[3].x);
	o.texcoord[0] = t4;
	o.color = float4(t8 + t9 + saturate(500 * cb0[7].y / abs(cb0[2].x)) * (t26 * cb0[15].xyz + t25 * cb0[16].xyz), t7.z * saturate(1000 * t4.y));
	o.color1 = float4(t7, t6);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[18];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(_Azure_SunDiskIntensity.x, _Azure_Pi.x, _Azure_Exposure.x, 0.0);
cb0[2] = float4(0.0, 0.0, _Azure_MoonSize.x, 0.0);
cb0[3] = float4(0.0, _Azure_StarfieldIntensity.x, _Azure_MilkyWayIntensity.x, 0.0);
cb0[4] = float4(0.0, _Azure_StaticCloudScattering.x, _Azure_StaticCloudExtinction.x, _Azure_StaticCloudPower.x);
cb0[5] = float4(_Azure_StaticCloudIntensity.x, _Azure_StaticCloudRotationSpeed.x, _Azure_WeatherTransitionTime.x, 0.0);
cb0[6] = float4(_Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z, 0.0);
cb0[7] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(_Azure_StarfieldColorBalance.x, _Azure_StarfieldColorBalance.y, _Azure_StarfieldColorBalance.z, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = _Azure_SunDiskColor;
cb0[15] = _Azure_MoonColor;
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = _Azure_StaticCloudColor;


	float4 o;

	int4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	r0.xyz = asint(cb0[2].zzz * cb0[7].xyz);
	r0.xyz = asint(asfloat(r0.xyz) * float3(38400, 38400, 38400));
	r0.w = asint(dot(-(asfloat(r0.xyz)), -(asfloat(r0.xyz))));
	r0.w = asint(asfloat(r0.w) + -301716896);
	r1.x = asint(dot(i.texcoord[0].xyz, i.texcoord[0].xyz));
	r1.x = asint(rsqrt(asfloat(r1.x)));
	r1.xyz = asint(asfloat(r1.xxx) * i.texcoord[0].xyz);
	r1.w = asint(dot(asfloat(r1.xyz), -(asfloat(r0.xyz))));
	r0.w = asint(asfloat(r1.w) * asfloat(r1.w) + -(asfloat(r0.w)));
	r2.x = asint(sqrt(abs(asfloat(r0.w))));
	r1.w = asint(-(asfloat(r1.w)) + -(asfloat(r2.x)));
	r0.xyz = asint(asfloat(r1.xyz) * asfloat(r1.www) + -(asfloat(r0.xyz)));
	r0.w = asint(min(asfloat(r0.w), asfloat(r1.w)));
	r0.w = (asfloat(r0.w) >= 0) ? -1 : 0;
	r1.x = asint(saturate(dot(asfloat(r1.xyz), cb0[7].xyz)));
	r1.y = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r1.y = asint(rsqrt(asfloat(r1.y)));
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r1.yyy));
	r0.x = asint(dot(asfloat(r0.xyz), cb0[6].xyz));
	r0.x = asint(max(asfloat(r0.x), 0));
	r0.yz = asint(i.texcoord[2].xy + float2(0.5, 0.5));
	r2.x = asint(_Azure_MoonTexture.Sample(sampler__Azure_MoonTexture, asfloat(r0.yz)));
	r2.yzw = asint(float3(0, 0, 1));
	r3 = asfloat(r1.x) * asfloat(r2);
	r0.y = asint(-(asfloat(r2.w)) * asfloat(r1.x) + 1);
	r0.x = asint(dot(asfloat(r0.xx), r3.ww));
	r1.xyz = asint(asfloat(r0.xxx) * r3.xyz);
	r1.xyz = asint(asfloat(r1.xyz) * cb0[15].xyz);
	r1.xyz = asint(asfloat(r1.xyz) * i.color.www);
	r0.xzw = r0.www & r1.xyz;
	r1.x = asint(_Azure_StarNoiseTexture.Sample(sampler__Azure_StarNoiseTexture, i.texcoord[4].xyz));
	r1.yzw = asint(float3(0, 0, 1));
	r1.x = asint(asfloat(r1.x) + asfloat(r1.x));
	r2.x = asint(_Azure_StarfieldTexture.Sample(sampler__Azure_StarfieldTexture, i.texcoord[3].xyz));
	r2.yzw = asint(float3(0, 0, 1));
	r1.yzw = asint(log2(asfloat(r2.xyz)));
	r2.xyz = asint(asfloat(r2.www) * asfloat(r2.xyz));
	r1.yzw = asint(asfloat(r1.yzw) * float3(1.5, 1.5, 1.5));
	r1.yzw = asint(exp2(asfloat(r1.yzw)));
	r1.yzw = asint(asfloat(r1.yzw) * cb0[3].zzz);
	r1.xyz = asint(asfloat(r2.xyz) * asfloat(r1.xxx) + asfloat(r1.yzw));
	r1.xyz = asint(asfloat(r1.xyz) * cb0[11].xyz);
	r1.xyz = asint(asfloat(r0.yyy) * asfloat(r1.xyz));
	r1.xyz = asint(asfloat(r1.xyz) * i.color.www);
	r1.xyz = asint(asfloat(r1.xyz) * cb0[3].yyy);
	r2.xy = asint(i.texcoord[1].xy + float2(0.5, 0.5));
	r2.x = asint(_Azure_SunTexture.Sample(sampler__Azure_SunTexture, asfloat(r2.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r2.xyz = asint(asfloat(r2.xyz) * cb0[14].xyz);
	r2.xyz = asint(asfloat(r2.xyz) * cb0[1].xxx);
	r2.xyz = asint(asfloat(r2.xyz) * asfloat(r2.xyz));
	r0.y = asint(saturate(i.color1.w));
	r0.y = asint(asfloat(r0.y) * i.color1.z);
	r1.xyz = asint(asfloat(r2.xyz) * asfloat(r0.yyy) + asfloat(r1.xyz));
	r0.xyz = asint(asfloat(r0.xzw) + asfloat(r1.xyz));
	r0.w = asint(max(abs(i.texcoord[0].x), abs(i.texcoord[0].z)));
	r0.w = asint(1 / asfloat(r0.w));
	r1.x = asint(min(abs(i.texcoord[0].x), abs(i.texcoord[0].z)));
	r0.w = asint(asfloat(r0.w) * asfloat(r1.x));
	r1.x = asint(asfloat(r0.w) * asfloat(r0.w));
	r1.y = asint(asfloat(r1.x) * 0.0208350997 + -0.0851330012);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.y) + 0.180141002);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.y) + -0.330299497);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.y) + 0.999866009);
	r1.y = asint(asfloat(r0.w) * asfloat(r1.x));
	r1.y = asint(asfloat(r1.y) * -2 + 1.57079637);
	r1.z = (abs(i.texcoord[0].x) < abs(i.texcoord[0].z)) ? -1 : 0;
	r1.y = r1.z & r1.y;
	r0.w = asint(asfloat(r0.w) * asfloat(r1.x) + asfloat(r1.y));
	r1.xy = (i.texcoord[0].xy < -(i.texcoord[0].xy)) ? -1 : 0;
	r1.x = r1.x & -1068953637;
	r0.w = asint(asfloat(r0.w) + asfloat(r1.x));
	r1.x = asint(min(i.texcoord[0].x, i.texcoord[0].z));
	r1.x = (asfloat(r1.x) < -(asfloat(r1.x))) ? -1 : 0;
	r1.z = asint(max(i.texcoord[0].x, i.texcoord[0].z));
	r1.z = (asfloat(r1.z) >= -(asfloat(r1.z))) ? -1 : 0;
	r1.x = r1.z & r1.x;
	r0.w = (r1.x != 0) ? asint(-(asfloat(r0.w))) : r0.w;
	r2.x = asint(-(asfloat(r0.w)));
	r0.w = asint(abs(i.texcoord[0].y) * -0.0187292993 + 0.0742610022);
	r0.w = asint(asfloat(r0.w) * abs(i.texcoord[0].y) + -0.212114394);
	r0.w = asint(asfloat(r0.w) * abs(i.texcoord[0].y) + 1.57072878);
	r1.x = asint(-(abs(i.texcoord[0].y)) + 1);
	r1.x = asint(sqrt(asfloat(r1.x)));
	r1.z = asint(asfloat(r0.w) * asfloat(r1.x));
	r1.z = asint(asfloat(r1.z) * -2 + 3.14159274);
	r1.y = r1.y & r1.z;
	r0.w = asint(asfloat(r0.w) * asfloat(r1.x) + asfloat(r1.y));
	r2.y = asint(-(asfloat(r0.w)));
	r1.xy = asint(cb0[1].yy * float2(2, 1));
	r1.xy = asint(asfloat(r2.xy) / asfloat(r1.xy));
	r1.x = asint(asfloat(r1.x) + -(cb0[5].y));
	r2.x = asint(_Azure_StaticCloudTextureDestination.Sample(sampler__Azure_StaticCloudTextureDestination, asfloat(r1.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r1.x = asint(_Azure_StaticCloudTextureSource.Sample(sampler__Azure_StaticCloudTextureSource, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.yw = asint(-(asfloat(r1.xz)) + asfloat(r2.xz));
	r1.xy = asint(cb0[5].zz * asfloat(r1.yw) + asfloat(r1.xz));
	r0.w = asint(log2(i.color1.x));
	r0.w = asint(asfloat(r0.w) * cb0[4].z);
	r0.w = asint(exp2(asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) * asfloat(r1.x));
	r1.xzw = asint(i.color.xyz * cb0[4].yyy);
	r2.xyz = asint(-(i.color.xyz) * cb0[4].yyy + cb0[17].xyz);
	r1.xzw = asint(asfloat(r0.www) * asfloat(r2.xyz) + asfloat(r1.xzw));
	r1.xzw = asint(asfloat(r1.xzw) * cb0[5].xxx);
	r1.xzw = asint(log2(asfloat(r1.xzw)));
	r1.xzw = asint(asfloat(r1.xzw) * cb0[4].www);
	r1.xzw = asint(exp2(asfloat(r1.xzw)));
	r1.xzw = asint(asfloat(r1.xzw) + i.color.xyz);
	r0.w = asint(saturate(cb0[5].x));
	r0.w = asint(asfloat(r0.w) * -(asfloat(r1.y)) + 1);
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r0.www) + asfloat(r1.xzw));
	r0.xyz = asint(asfloat(r0.xyz) * -(cb0[1].zzz));
	r0.xyz = asint(asfloat(r0.xyz) * float3(1.44269502, 1.44269502, 1.44269502));
	r0.xyz = asint(exp2(asfloat(r0.xyz)));
	r0.xyz = asint(-(asfloat(r0.xyz)) + float3(1, 1, 1));
	r0.xyz = asint(max(asfloat(r0.xyz), float3(0, 0, 0)));
	r0.xyz = asint(log2(asfloat(r0.xyz)));
	r0.xyz = asint(asfloat(r0.xyz) * float3(2.20000005, 2.20000005, 2.20000005));
	o.xyz = exp2(asfloat(r0.xyz));
	o.w = 1;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
