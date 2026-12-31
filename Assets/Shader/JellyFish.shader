Shader "JellyFish"
{
    Properties
{
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Diffuse ("Diffuse", 2D) = "white" {}
		_Emission ("Emission", 2D) = "black" {}
		_MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
		_Normal ("Normal", 2D) = "bump" {}
		_EmissionIntensity ("EmissionIntensity", Float) = 1
		_Fresnel_Power ("Fresnel_Power", Float) = 5
		_Fresnel_Scale ("Fresnel_Scale", Float) = 1
		_TentacleSpeed ("TentacleSpeed", Range(0, 2)) = 0.09348452
		_TentacleWaves ("TentacleWaves", Range(0, 0.4)) = 0.4
		_TentacleStrength ("TentacleStrength", Range(0, 1)) = 1
		_TimeOffset ("TimeOffset", Float) = 0
		_HueShift ("HueShift", Range(0, 1)) = 1
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IsEmissive" = "true" "QUEUE" = "Geometry+0" "RenderType" = "TransparentCutout" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

Texture2D _MetallicRSmoothnessA;
Texture2D _Diffuse;
Texture2D _Emission;
Texture2D _Normal;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Diffuse;
SamplerState sampler__Emission;
SamplerState sampler__Normal;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _MetallicRSmoothnessA_ST;
float4 _TentacleStrength;
float4 _texcoord_ST;
float4 unity_LODFade;
float4 unity_WorldTransformParams;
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
float4 _TentacleWaves;
float4 _TentacleSpeed;
float4 _TimeOffset;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _HueShift;
float4 _Fresnel_Scale;
float4 _Fresnel_Power;
float4 _Emission_ST;
float4 _EmissionIntensity;
float4 _Cutoff;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_ProbeVolumeParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _MetallicRSmoothnessA_ST;
cb0[5] = float4(_TentacleStrength.x, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _texcoord_ST;

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[10];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb2[8] = unity_LODFade;
cb2[9] = unity_WorldTransformParams;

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

float4 cb4[1];
cb4[0] = float4(_TentacleWaves.x, _TentacleSpeed.x, _TimeOffset.x, 0.0);


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float3 r3;
	r0.x = i.position.y * cb2[1].y;
	r0.x = cb2[0].y * i.position.x + r0.x;
	r0.x = cb2[2].y * i.position.z + r0.x;
	r0.x = cb2[3].y * i.position.w + r0.x;
	r0.x = r0.x + cb2[7].y;
	r0.yz = i.texcoord.xy * cb0[4].xy + cb0[4].zw;
	r1.x = _MetallicRSmoothnessA.SampleLevel(sampler__MetallicRSmoothnessA, r0.yz, 0);
	r1.yzw = float3(0, 0, 1);
	r0.y = r1.y * 10;
	r0.y = cb1[0].y * cb4[0].y + r0.y;
	r0.y = r0.y + cb4[0].z;
	r0.x = r0.y + r0.x;
	r0.x = r0.x * cb4[0].x;
	r0.x = r0.x * 6.28318548;
	r0.x = sin(r0.x);
	r0.x = r0.x * i.color.z;
	r0.xz = r0.xx * cb0[5].xx;
	r0.y = 0;
	r0.xyz = r0.xyz + i.position.xyz;
	r1 = r0.y * cb2[1];
	r1 = cb2[0] * r0.x + r1;
	r0 = cb2[2] * r0.z + r1;
	r1 = r0 + cb2[3];
	r0.xyz = cb2[3].xyz * i.position.www + r0.xyz;
	r2 = r1.y * cb3[18];
	r2 = cb3[17] * r1.x + r2;
	r2 = cb3[19] * r1.z + r2;
	o.sv_position = cb3[20] * r1.w + r2;
	o.texcoord = i.texcoord.xy * cb0[11].xy + cb0[11].zw;
	o.texcoord1.w = r0.x;
	r1.y = dot(i.normal.xyz, cb2[4].xyz);
	r1.z = dot(i.normal.xyz, cb2[5].xyz);
	r1.x = dot(i.normal.xyz, cb2[6].xyz);
	r0.x = dot(r1.xyz, r1.xyz);
	r0.x = rsqrt(r0.x);
	r1.xyz = r0.xxx * r1.xyz;
	r2.xyz = i.tangent.yyy * cb2[1].yzx;
	r2.xyz = cb2[0].yzx * i.tangent.xxx + r2.xyz;
	r2.xyz = cb2[2].yzx * i.tangent.zzz + r2.xyz;
	r0.x = dot(r2.xyz, r2.xyz);
	r0.x = rsqrt(r0.x);
	r2.xyz = r0.xxx * r2.xyz;
	r3 = r1.xyz * r2.xyz;
	r3 = r1.zxy * r2.yzx + -(r3.xyz);
	r0.x = i.tangent.w * cb2[9].w;
	r3 = r0.xxx * r3.xyz;
	o.texcoord1.y = r3.x;
	o.texcoord1.x = r2.z;
	o.texcoord1.z = r1.y;
	o.texcoord2.w = r0.y;
	o.texcoord3.w = r0.z;
	o.texcoord2.x = r2.x;
	o.texcoord3.x = r2.y;
	o.texcoord2.z = r1.z;
	o.texcoord3.z = r1.x;
	o.texcoord2.y = r3.y;
	o.texcoord3.y = r3.z;
	o.texcoord6 = float4(0, 0, 0, 0);
	o.texcoord7 = float4(0, 0, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[11];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _MetallicRSmoothnessA_ST;
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _Normal_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = float4(_HueShift.x, _Fresnel_Scale.x, _Fresnel_Power.x, 0.0);
cb0[9] = _Emission_ST;
cb0[10] = float4(_EmissionIntensity.x, _Cutoff.x, 0.0, 0.0);

float4 cb1[5];
cb1[0] = unity_SpecCube0_BoxMax;
cb1[1] = unity_SpecCube0_BoxMin;
cb1[2] = unity_SpecCube0_ProbePosition;
cb1[3] = unity_SpecCube0_HDR;
cb1[4] = unity_SpecCube1_BoxMax;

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

float4 cb3[8];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;
cb3[7] = _ZBufferParams;

float4 cb4[7];
cb4[0] = _WorldSpaceLightPos0;
cb4[1] = _LightPositionRangeLocal;
cb4[2] = _LightProjectionParams;
cb4[3] = unity_4LightPosX0;
cb4[4] = unity_4LightPosY0;
cb4[5] = unity_4LightPosZ0;
cb4[6] = unity_4LightAtten0;

float4 cb5[1];
cb5[0] = unity_ProbeVolumeParams;


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	int4 r5;
	float4 r6;
	float4 r7;
	float3 r8;
	float4 r9;
	float3 r10;
	float3 r11;
	int3 r12;
	float3 r13;
	int3 r14;
	r0.x = i.texcoord1.w;
	r0.y = i.texcoord2.w;
	r0.z = i.texcoord3.w;
	r1.xyz = asint(-(r0.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = asint(r0.www * asfloat(r1.xyz));
	r3.xy = i.texcoord.xy * cb0[6].xy + cb0[6].zw;
	r3.x = _Normal.Sample(sampler__Normal, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r3.xy, r3.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r3.z = sqrt(asfloat(r1.w));
	r4.xy = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	r4.x = _Diffuse.Sample(sampler__Diffuse, r4.xy);
	r4.yzw = float3(0, 0, 1);
	r1.w = (r4.y >= r4.z) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.xy = asint(r4.zy);
	r5.zw = int2(-1082130432, 1059760811);
	r6.xy = r4.yz + -(asfloat(r5.xy));
	r6.zw = float2(1, -1);
	r5 = asint(asfloat(r1.w) * r6 + asfloat(r5));
	r1.w = (r4.x >= asfloat(r5.x)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r6.xyz = asfloat(r5.xyw);
	r6.w = r4.x;
	r5.xyw = asint(r6.wyx);
	r5 = asint(-(r6) + asfloat(r5));
	r5 = asint(asfloat(r1.w) * asfloat(r5) + r6);
	r1.w = asint(min(asfloat(r5.y), asfloat(r5.w)));
	r1.w = asint(-(asfloat(r1.w)) + asfloat(r5.x));
	r2.w = asint(-(asfloat(r5.y)) + asfloat(r5.w));
	r3.w = asfloat(r1.w) * 6 + 0.000000000100000001;
	r2.w = asint(asfloat(r2.w) / r3.w);
	r2.w = asint(asfloat(r2.w) + asfloat(r5.z));
	r3.w = asfloat(r5.x) + 0.000000000100000001;
	r1.w = asint(asfloat(r1.w) / r3.w);
	r3.w = cb1[1].w + cb5[0].z;
	r3.w = r3.w + 1;
	r2.w = asint(r3.w * -0.100000001 + abs(asfloat(r2.w)));
	r5.yzw = asint(asfloat(r2.www) + float3(1.10000002, 0.766666710, 0.433333337));
	r5.yzw = asint(frac(asfloat(r5.yzw)));
	r5.yzw = asint(asfloat(r5.yzw) * float3(6, 6, 6) + float3(-3, -3, -3));
	r5.yzw = asint(saturate(abs(asfloat(r5.yzw)) + float3(-1, -1, -1)));
	r5.yzw = asint(asfloat(r5.yzw) + float3(-1, -1, -1));
	r5.yzw = asint(asfloat(r1.www) * asfloat(r5.yzw) + float3(1, 1, 1));
	r5.xyz = asint(asfloat(r5.xxx) * asfloat(r5.yzw) + -(r4.xyz));
	r4.xyz = cb0[8].xxx * asfloat(r5.xyz) + r4.xyz;
	r5.x = asint(dot(i.texcoord1.xyz, r3.xyz));
	r5.y = asint(dot(i.texcoord2.xyz, r3.xyz));
	r5.z = asint(dot(i.texcoord3.xyz, r3.xyz));
	r1.w = asint(dot(asfloat(r5.xyz), asfloat(r2.xyz)));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[8].z);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[8].y);
	r3.xy = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r6.x = _Emission.Sample(sampler__Emission, r3.xy);
	r6.yzw = float3(0, 0, 1);
	r3.xyz = saturate(r4.xyz * asfloat(r1.www) + r6.xyz);
	r3.xyz = r3.xyz * cb0[10].xxx;
	r1.w = asint(r3.w * 0.25 + 0.5);
	r6.xy = i.texcoord.xy * cb0[4].xy + cb0[4].zw;
	r6.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r6.xy);
	r6.yzw = float3(0, 0, 1);
	r2.w = asint(r4.w + -(cb0[10].y));
	r2.w = (asfloat(r2.w) < 0) ? -1 : 0;
	if (r2.w != 0) discard;
	r2.w = (cb4[0].x == 1) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = (cb4[0].y == 1) ? -1 : 0;
		r7.xyz = i.texcoord2.www * cb4[2].xyz;
		r7.xyz = cb4[1].xyz * i.texcoord1.www + r7.xyz;
		r7.xyz = cb4[3].xyz * i.texcoord3.www + r7.xyz;
		r7.xyz = r7.xyz + cb4[4].xyz;
		r7.xyz = (r2.www != 0) ? r7.xyz : r0.xyz;
		r7.xyz = r7.xyz + -(cb4[6].xyz);
		r7.yzw = r7.xyz * cb4[5].xyz;
		r2.w = asint(r7.y * 0.25 + 0.75);
		r3.w = cb4[0].z * 0.5 + 0.75;
		r7.x = max(asfloat(r2.w), r3.w);
		r7.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r7.xzw);
		r7.yzw = float3(0, 0, 1);
	} else {
		r7 = float4(1, 1, 1, 1);
	}
	r2.w = asint(saturate(dot(r7, cb2[46])));
	r3.w = dot(asfloat(r5.xyz), asfloat(r5.xyz));
	r3.w = rsqrt(r3.w);
	r5.xyz = asint(r3.www * asfloat(r5.xyz));
	r3.w = -(r6.w) + 1;
	r4.w = dot(-(asfloat(r2.xyz)), asfloat(r5.xyz));
	r4.w = r4.w + r4.w;
	r7.xyz = asfloat(r5.xyz) * -(r4.www) + -(asfloat(r2.xyz));
	r8 = asfloat(r2.www) * cb0[2].xyz;
	r2.w = (0 < cb3[2].w) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = asint(dot(r7.xyz, r7.xyz));
		r2.w = asint(rsqrt(asfloat(r2.w)));
		r9.xyz = asfloat(r2.www) * r7.xyz;
		r10 = -(r0.xyz) + cb3[0].xyz;
		r10 = r10.xyz / r9.xyz;
		r11 = -(r0.xyz) + cb3[1].xyz;
		r11 = r11.xyz / r9.xyz;
		r12 = (float3(0, 0, 0) < r9.xyz) ? -1 : 0;
		r10 = (r12.xyz != 0) ? r10.xyz : r11.xyz;
		r2.w = asint(min(r10.y, r10.x));
		r2.w = asint(min(r10.z, asfloat(r2.w)));
		r10 = r0.xyz + -(cb3[2].xyz);
		r9.xyz = r9.xyz * asfloat(r2.www) + r10.xyz;
	} else {
		r9.xyz = r7.xyz;
	}
	r2.w = asint(-(r3.w) * 0.699999988 + 1.70000005);
	r2.w = asint(asfloat(r2.w) * r3.w);
	r2.w = asint(asfloat(r2.w) * 6);
	r9.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r9.xyz, asfloat(r2.w));
	r9.yzw = float3(0, 0, 1);
	r4.w = r9.w + -1;
	r4.w = cb3[3].w * r4.w + 1;
	r4.w = log2(r4.w);
	r4.w = r4.w * cb3[3].y;
	r4.w = exp2(r4.w);
	r4.w = r4.w * cb3[3].x;
	r10 = r9.xyz * r4.www;
	r5.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r5.w != 0) {
		r5.w = (0 < cb3[6].w) ? -1 : 0;
		if (r5.w != 0) {
			r5.w = asint(dot(r7.xyz, r7.xyz));
			r5.w = asint(rsqrt(asfloat(r5.w)));
			r11 = asfloat(r5.www) * r7.xyz;
			r12 = asint(-(r0.xyz) + cb3[4].xyz);
			r12 = asint(asfloat(r12.xyz) / r11.xyz);
			r13 = -(r0.xyz) + cb3[5].xyz;
			r13 = r13.xyz / r11.xyz;
			r14 = (float3(0, 0, 0) < r11.xyz) ? -1 : 0;
			r12 = (r14.xyz != 0) ? r12.xyz : asint(r13.xyz);
			r5.w = asint(min(asfloat(r12.y), asfloat(r12.x)));
			r5.w = asint(min(asfloat(r12.z), asfloat(r5.w)));
			r0.xyz = r0.xyz + -(cb3[6].xyz);
			r7.xyz = r11.xyz * asfloat(r5.www) + r0.xyz;
		}
		r7.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r7.xyz, asfloat(r2.w));
		r7.yzw = float3(0, 0, 1);
		r0.x = r7.w + -1;
		r0.x = cb3[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb3[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb3[7].x;
		r0.xyz = r7.xyz * r0.xxx;
		r7.xyz = r4.www * r9.xyz + -(r0.xyz);
		r10 = cb3[1].www * r7.xyz + r0.xyz;
	}
	r0.xyz = r4.xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r0.xyz = r6.xxx * r0.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r2.w = asint(-(r6.x) * 0.959999979 + 0.959999979);
	r4.xyz = asfloat(r2.www) * r4.xyz;
	r1.xyz = asint(asfloat(r1.xyz) * r0.www + cb2[0].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r0.w = dot(asfloat(r5.xyz), asfloat(r2.xyz));
	r2.x = asint(saturate(dot(asfloat(r5.xyz), cb2[0].xyz)));
	r2.y = asint(saturate(dot(asfloat(r5.xyz), asfloat(r1.xyz))));
	r1.x = asint(saturate(dot(cb2[0].xyz, asfloat(r1.xyz))));
	r1.y = asint(asfloat(r1.x) + asfloat(r1.x));
	r1.y = asint(asfloat(r1.x) * asfloat(r1.y));
	r1.y = asint(asfloat(r1.y) * r3.w + -0.5);
	r1.z = asint(-(asfloat(r2.x)) + 1);
	r2.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.y) * asfloat(r1.z) + 1);
	r2.z = asint(-(abs(r0.w)) + 1);
	r4.w = asfloat(r2.z) * asfloat(r2.z);
	r4.w = r4.w * r4.w;
	r2.z = asint(asfloat(r2.z) * r4.w);
	r1.y = asint(asfloat(r1.y) * asfloat(r2.z) + 1);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r1.y = asint(asfloat(r2.x) * asfloat(r1.y));
	r1.z = asint(r3.w * r3.w);
	r1.z = asint(max(asfloat(r1.z), 0.00200000009));
	r3.w = -(asfloat(r1.z)) + 1;
	r4.w = abs(r0.w) * r3.w + asfloat(r1.z);
	r3.w = asfloat(r2.x) * r3.w + asfloat(r1.z);
	r0.w = abs(r0.w) * r3.w;
	r0.w = asfloat(r2.x) * r4.w + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r3.w = asfloat(r1.z) * asfloat(r1.z);
	r4.w = asfloat(r2.y) * r3.w + -(asfloat(r2.y));
	r2.y = asint(r4.w * asfloat(r2.y) + 1);
	r3.w = r3.w * 0.318309873;
	r2.y = asint(asfloat(r2.y) * asfloat(r2.y) + 0.000000100000001);
	r2.y = asint(r3.w / asfloat(r2.y));
	r0.w = r0.w * asfloat(r2.y);
	r0.w = r0.w * 3.14159274;
	r0.w = asfloat(r2.x) * r0.w;
	r0.w = max(r0.w, 0);
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z) + 1);
	r1.z = asint(1 / asfloat(r1.z));
	r2.x = asint(dot(r0.xyz, r0.xyz));
	r2.x = (asfloat(r2.x) != 0) ? -1 : 0;
	r2.x = r2.x & 1065353216;
	r0.w = r0.w * asfloat(r2.x);
	r2.x = asint(-(asfloat(r2.w)) + 1);
	r2.x = asint(saturate(asfloat(r2.x) + r6.w));
	r5.xyz = asint(asfloat(r1.yyy) * r8.xyz);
	r6.xyz = r8.xyz * r0.www;
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r7.xyz = -(r0.xyz) + float3(1, 1, 1);
	r7.xyz = r7.xyz * r0.www + r0.xyz;
	r6.xyz = r6.xyz * r7.xyz;
	r4.xyz = r4.xyz * asfloat(r5.xyz) + r6.xyz;
	r1.xyz = asint(r10.xyz * asfloat(r1.zzz));
	r2.xyw = asint(-(r0.xyz) + asfloat(r2.xxx));
	r0.xyz = asfloat(r2.zzz) * asfloat(r2.xyw) + r0.xyz;
	r0.xyz = asfloat(r1.xyz) * r0.xyz + r4.xyz;
	o.xyz = r3.xyz * asfloat(r1.www) + r0.xyz;
	o.w = 1;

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
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
	float4 texcoord6 : TEXCOORD6;
};

Texture2D _MetallicRSmoothnessA;
Texture2D _Diffuse;
Texture2D _LightTexture0;
Texture2D _Normal;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Diffuse;
SamplerState sampler__LightTexture0;
SamplerState sampler__Normal;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _MetallicRSmoothnessA_ST;
float4 _TentacleStrength;
float4 _texcoord_ST;
float4 unity_LODFade;
float4 unity_WorldTransformParams;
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
float4 _TentacleWaves;
float4 _TentacleSpeed;
float4 _TimeOffset;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _HueShift;
float4 _Cutoff;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 unity_ProbeVolumeParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _MetallicRSmoothnessA_ST;
cb0[9] = float4(_TentacleStrength.x, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = _texcoord_ST;

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[10];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb2[8] = unity_LODFade;
cb2[9] = unity_WorldTransformParams;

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

float4 cb4[1];
cb4[0] = float4(_TentacleWaves.x, _TentacleSpeed.x, _TimeOffset.x, 0.0);


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float3 r3;
	r0.x = i.position.y * cb2[1].y;
	r0.x = cb2[0].y * i.position.x + r0.x;
	r0.x = cb2[2].y * i.position.z + r0.x;
	r0.x = cb2[3].y * i.position.w + r0.x;
	r0.x = r0.x + cb2[7].y;
	r0.yz = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r1.x = _MetallicRSmoothnessA.SampleLevel(sampler__MetallicRSmoothnessA, r0.yz, 0);
	r1.yzw = float3(0, 0, 1);
	r0.y = r1.y * 10;
	r0.y = cb1[0].y * cb4[0].y + r0.y;
	r0.y = r0.y + cb4[0].z;
	r0.x = r0.y + r0.x;
	r0.x = r0.x * cb4[0].x;
	r0.x = r0.x * 6.28318548;
	r0.x = sin(r0.x);
	r0.x = r0.x * i.color.z;
	r0.xz = r0.xx * cb0[9].xx;
	r0.y = 0;
	r0.xyz = r0.xyz + i.position.xyz;
	r1 = r0.y * cb2[1];
	r1 = cb2[0] * r0.x + r1;
	r0 = cb2[2] * r0.z + r1;
	r1 = r0 + cb2[3];
	r2 = r1.y * cb3[18];
	r2 = cb3[17] * r1.x + r2;
	r2 = cb3[19] * r1.z + r2;
	o.sv_position = cb3[20] * r1.w + r2;
	o.texcoord = i.texcoord.xy * cb0[15].xy + cb0[15].zw;
	r1.y = dot(i.normal.xyz, cb2[4].xyz);
	r1.z = dot(i.normal.xyz, cb2[5].xyz);
	r1.x = dot(i.normal.xyz, cb2[6].xyz);
	r1.w = dot(r1.xyz, r1.xyz);
	r1.w = rsqrt(r1.w);
	r1.xyz = r1.www * r1.xyz;
	r2.xyz = i.tangent.yyy * cb2[1].yzx;
	r2.xyz = cb2[0].yzx * i.tangent.xxx + r2.xyz;
	r2.xyz = cb2[2].yzx * i.tangent.zzz + r2.xyz;
	r1.w = dot(r2.xyz, r2.xyz);
	r1.w = rsqrt(r1.w);
	r2.xyz = r1.www * r2.xyz;
	r3 = r1.xyz * r2.xyz;
	r3 = r1.zxy * r2.yzx + -(r3.xyz);
	r1.w = i.tangent.w * cb2[9].w;
	r3 = r1.www * r3.xyz;
	o.texcoord1.y = r3.x;
	o.texcoord1.x = r2.z;
	o.texcoord1.z = r1.y;
	o.texcoord2.x = r2.x;
	o.texcoord3.x = r2.y;
	o.texcoord2.z = r1.z;
	o.texcoord3.z = r1.x;
	o.texcoord2.y = r3.y;
	o.texcoord3.y = r3.z;
	o.texcoord4 = cb2[3].xyz * i.position.www + r0.xyz;
	r0 = cb2[3] * i.position.w + r0;
	r1.xyz = r0.yyy * cb0[3].xyz;
	r1.xyz = cb0[2].xyz * r0.xxx + r1.xyz;
	r0.xyz = cb0[4].xyz * r0.zzz + r1.xyz;
	o.texcoord5 = cb0[5].xyz * r0.www + r0.xyz;
	o.texcoord6 = float4(0, 0, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[15];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _MetallicRSmoothnessA_ST;
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = _Normal_ST;
cb0[11] = _Diffuse_ST;
cb0[12] = float4(_HueShift.x, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, _Cutoff.x, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;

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

float4 cb4[1];
cb4[0] = unity_ProbeVolumeParams;


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	float4 r6;
	float4 r7;
	r0.xyz = asint(-(i.texcoord4.xyz) + cb2[0].xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r1.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r2.xyz = -(i.texcoord4.xyz) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asfloat(r1.www) * r2.xyz;
	r3.xy = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r3.x = _Normal.Sample(sampler__Normal, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r3.xy, r3.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r3.z = sqrt(asfloat(r1.w));
	r4.xy = i.texcoord.xy * cb0[11].xy + cb0[11].zw;
	r4.x = _Diffuse.Sample(sampler__Diffuse, r4.xy);
	r4.yzw = float3(0, 0, 1);
	r1.w = (r4.y >= r4.z) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.xy = r4.zy;
	r5.zw = float2(-1, 0.666666687);
	r6.xy = r4.yz + -(r5.xy);
	r6.zw = float2(1, -1);
	r5 = asfloat(r1.w) * r6 + r5;
	r1.w = (r4.x >= r5.x) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r6.xyz = r5.xyw;
	r6.w = r4.x;
	r5.xyw = r6.wyx;
	r5 = -(r6) + r5;
	r5 = asfloat(r1.w) * r5 + r6;
	r1.w = asint(min(r5.y, r5.w));
	r1.w = asint(-(asfloat(r1.w)) + r5.x);
	r2.w = -(r5.y) + r5.w;
	r3.w = asfloat(r1.w) * 6 + 0.000000000100000001;
	r2.w = r2.w / r3.w;
	r2.w = r2.w + r5.z;
	r3.w = r5.x + 0.000000000100000001;
	r1.w = asint(asfloat(r1.w) / r3.w);
	r3.w = cb1[1].w + cb4[0].z;
	r3.w = r3.w + 1;
	r2.w = r3.w * -0.100000001 + abs(r2.w);
	r5.yzw = r2.www + float3(1.10000002, 0.766666710, 0.433333337);
	r5.yzw = frac(r5.yzw);
	r5.yzw = r5.yzw * float3(6, 6, 6) + float3(-3, -3, -3);
	r5.yzw = saturate(abs(r5.yzw) + float3(-1, -1, -1));
	r5.yzw = r5.yzw + float3(-1, -1, -1);
	r5.yzw = asfloat(r1.www) * r5.yzw + float3(1, 1, 1);
	r5.xyz = r5.xxx * r5.yzw + -(r4.xyz);
	r4.xyz = cb0[12].xxx * r5.xyz + r4.xyz;
	r5.xy = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r5.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r5.xy);
	r5.yzw = float3(0, 0, 1);
	r1.w = asint(r4.w + -(cb0[14].y));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r6.xyz = i.texcoord4.yyy * cb0[3].xyz;
	r6.xyz = cb0[2].xyz * i.texcoord4.xxx + r6.xyz;
	r6.xyz = cb0[4].xyz * i.texcoord4.zzz + r6.xyz;
	r6.xyz = r6.xyz + cb0[5].xyz;
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r7.xyz = i.texcoord4.yyy * cb3[2].xyz;
		r7.xyz = cb3[1].xyz * i.texcoord4.xxx + r7.xyz;
		r7.xyz = cb3[3].xyz * i.texcoord4.zzz + r7.xyz;
		r7.xyz = r7.xyz + cb3[4].xyz;
		r7.xyz = (r1.www != 0) ? r7.xyz : i.texcoord4.xyz;
		r7.xyz = r7.xyz + -(cb3[6].xyz);
		r7.yzw = r7.xyz * cb3[5].xyz;
		r1.w = asint(r7.y * 0.25 + 0.75);
		r2.w = cb3[0].z * 0.5 + 0.75;
		r7.x = max(asfloat(r1.w), r2.w);
		r7.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r7.xzw);
		r7.yzw = float3(0, 0, 1);
	} else {
		r7 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r7, cb2[46])));
	r2.w = dot(r6.xyz, r6.xyz);
	r6.x = _LightTexture0.Sample(sampler__LightTexture0, r2.ww);
	r6.yzw = float3(0, 0, 1);
	r1.w = asint(asfloat(r1.w) * r6.x);
	r6.x = dot(i.texcoord1.xyz, r3.xyz);
	r6.y = dot(i.texcoord2.xyz, r3.xyz);
	r6.z = dot(i.texcoord3.xyz, r3.xyz);
	r2.w = dot(r6.xyz, r6.xyz);
	r2.w = rsqrt(r2.w);
	r3.xyz = r2.www * r6.xyz;
	r6.xyz = asfloat(r1.www) * cb0[6].xyz;
	r7.xyz = r4.xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r7.xyz = r5.xxx * r7.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r1.w = asint(-(r5.x) * 0.959999979 + 0.959999979);
	r4.xyz = asfloat(r1.www) * r4.xyz;
	r1.w = asint(-(r5.w) + 1);
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r0.www) + r2.xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r0.w = asint(dot(r3.xyz, r2.xyz));
	r2.x = saturate(dot(r3.xyz, asfloat(r1.xyz)));
	r2.y = saturate(dot(r3.xyz, asfloat(r0.xyz)));
	r0.x = asint(saturate(dot(asfloat(r1.xyz), asfloat(r0.xyz))));
	r0.y = asint(asfloat(r0.x) + asfloat(r0.x));
	r0.y = asint(asfloat(r0.x) * asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * asfloat(r1.w) + -0.5);
	r0.z = asint(-(r2.x) + 1);
	r1.x = asint(asfloat(r0.z) * asfloat(r0.z));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.z = asint(asfloat(r0.z) * asfloat(r1.x));
	r0.z = asint(asfloat(r0.y) * asfloat(r0.z) + 1);
	r1.x = asint(-(abs(asfloat(r0.w))) + 1);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.y));
	r0.y = asint(asfloat(r0.y) * asfloat(r1.x) + 1);
	r0.y = asint(asfloat(r0.y) * asfloat(r0.z));
	r0.z = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.z = asint(max(asfloat(r0.z), 0.00200000009));
	r1.x = asint(-(asfloat(r0.z)) + 1);
	r1.y = asint(abs(asfloat(r0.w)) * asfloat(r1.x) + asfloat(r0.z));
	r1.x = asint(r2.x * asfloat(r1.x) + asfloat(r0.z));
	r0.w = asint(abs(asfloat(r0.w)) * asfloat(r1.x));
	r0.w = asint(r2.x * asfloat(r1.y) + asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) + 0.00000999999975);
	r0.w = asint(0.5 / asfloat(r0.w));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
	r1.x = asint(r2.y * asfloat(r0.z) + -(r2.y));
	r1.x = asint(asfloat(r1.x) * r2.y + 1);
	r0.z = asint(asfloat(r0.z) * 0.318309873);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x) + 0.000000100000001);
	r0.z = asint(asfloat(r0.z) / asfloat(r1.x));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r0.z = asint(asfloat(r0.z) * 3.14159274);
	r0.yz = asint(r2.xx * asfloat(r0.yz));
	r0.z = asint(max(asfloat(r0.z), 0));
	r0.w = asint(dot(r7.xyz, r7.xyz));
	r0.w = (asfloat(r0.w) != 0) ? -1 : 0;
	r0.w = r0.w & 1065353216;
	r0.z = asint(asfloat(r0.w) * asfloat(r0.z));
	r1.xyz = asint(asfloat(r0.yyy) * r6.xyz);
	r0.yzw = asint(r6.xyz * asfloat(r0.zzz));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r1.w = asint(asfloat(r0.x) * asfloat(r0.x));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = asint(asfloat(r0.x) * asfloat(r1.w));
	r2.xyz = -(r7.xyz) + float3(1, 1, 1);
	r2.xyz = r2.xyz * asfloat(r0.xxx) + r7.xyz;
	r0.xyz = asint(asfloat(r0.yzw) * r2.xyz);
	o.xyz = r4.xyz * asfloat(r1.xyz) + asfloat(r0.xyz);
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "Deferred" }
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord5 : TEXCOORD5;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _MetallicRSmoothnessA;
Texture2D _Diffuse;
Texture2D _Emission;
Texture2D _Normal;

SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Diffuse;
SamplerState sampler__Emission;
SamplerState sampler__Normal;

float4 _MetallicRSmoothnessA_ST;
float4 _TentacleStrength;
float4 _texcoord_ST;
float4 unity_LODFade;
float4 unity_WorldTransformParams;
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
float4 _TentacleWaves;
float4 _TentacleSpeed;
float4 _TimeOffset;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _HueShift;
float4 _Fresnel_Scale;
float4 _Fresnel_Power;
float4 _Emission_ST;
float4 _EmissionIntensity;
float4 _Cutoff;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;

VS_OUT vert(VS_IN i)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _MetallicRSmoothnessA_ST;
cb0[5] = float4(_TentacleStrength.x, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _texcoord_ST;

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[10];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb2[8] = unity_LODFade;
cb2[9] = unity_WorldTransformParams;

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

float4 cb4[1];
cb4[0] = float4(_TentacleWaves.x, _TentacleSpeed.x, _TimeOffset.x, 0.0);


	VS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float3 r3;
	r0.x = i.position.y * cb2[1].y;
	r0.x = cb2[0].y * i.position.x + r0.x;
	r0.x = cb2[2].y * i.position.z + r0.x;
	r0.x = cb2[3].y * i.position.w + r0.x;
	r0.x = r0.x + cb2[7].y;
	r0.yz = i.texcoord.xy * cb0[4].xy + cb0[4].zw;
	r1.x = _MetallicRSmoothnessA.SampleLevel(sampler__MetallicRSmoothnessA, r0.yz, 0);
	r1.yzw = float3(0, 0, 1);
	r0.y = r1.y * 10;
	r0.y = cb1[0].y * cb4[0].y + r0.y;
	r0.y = r0.y + cb4[0].z;
	r0.x = r0.y + r0.x;
	r0.x = r0.x * cb4[0].x;
	r0.x = r0.x * 6.28318548;
	r0.x = sin(r0.x);
	r0.x = r0.x * i.color.z;
	r0.xz = r0.xx * cb0[5].xx;
	r0.y = 0;
	r0.xyz = r0.xyz + i.position.xyz;
	r1 = r0.y * cb2[1];
	r1 = cb2[0] * r0.x + r1;
	r0 = cb2[2] * r0.z + r1;
	r1 = r0 + cb2[3];
	r0.xyz = cb2[3].xyz * i.position.www + r0.xyz;
	r2 = r1.y * cb3[18];
	r2 = cb3[17] * r1.x + r2;
	r2 = cb3[19] * r1.z + r2;
	o.sv_position = cb3[20] * r1.w + r2;
	o.texcoord = i.texcoord.xy * cb0[11].xy + cb0[11].zw;
	o.texcoord1.w = r0.x;
	r1.y = dot(i.normal.xyz, cb2[4].xyz);
	r1.z = dot(i.normal.xyz, cb2[5].xyz);
	r1.x = dot(i.normal.xyz, cb2[6].xyz);
	r0.x = dot(r1.xyz, r1.xyz);
	r0.x = rsqrt(r0.x);
	r1.xyz = r0.xxx * r1.xyz;
	r2.xyz = i.tangent.yyy * cb2[1].yzx;
	r2.xyz = cb2[0].yzx * i.tangent.xxx + r2.xyz;
	r2.xyz = cb2[2].yzx * i.tangent.zzz + r2.xyz;
	r0.x = dot(r2.xyz, r2.xyz);
	r0.x = rsqrt(r0.x);
	r2.xyz = r0.xxx * r2.xyz;
	r3 = r1.xyz * r2.xyz;
	r3 = r1.zxy * r2.yzx + -(r3.xyz);
	r0.x = i.tangent.w * cb2[9].w;
	r3 = r0.xxx * r3.xyz;
	o.texcoord1.y = r3.x;
	o.texcoord1.x = r2.z;
	o.texcoord1.z = r1.y;
	o.texcoord2.w = r0.y;
	o.texcoord3.w = r0.z;
	o.texcoord2.x = r2.x;
	o.texcoord3.x = r2.y;
	o.texcoord2.z = r1.z;
	o.texcoord3.z = r1.x;
	o.texcoord2.y = r3.y;
	o.texcoord3.y = r3.z;
	o.texcoord5 = float4(0, 0, 0, 0);

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[11];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _MetallicRSmoothnessA_ST;
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _Normal_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = float4(_HueShift.x, _Fresnel_Scale.x, _Fresnel_Power.x, 0.0);
cb0[9] = _Emission_ST;
cb0[10] = float4(_EmissionIntensity.x, _Cutoff.x, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);

float4 cb2[1];
cb2[0] = float4(0.0, 0.0, _TimeOffset.x, 0.0);


	PS_OUT o;

	int4 r0;
	float4 r1;
	float4 r2;
	float3 r3;
	r0.xy = asint(i.texcoord.xy * cb0[7].xy + cb0[7].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.w = asint(asfloat(r0.w) + -(cb0[10].y));
	r0.w = (asfloat(r0.w) < 0) ? -1 : 0;
	if (r0.w != 0) discard;
	r1.zw = float2(-1, 0.666666687);
	r2.zw = float2(1, -1);
	r1.xy = asfloat(r0.zy);
	r2.xy = asfloat(r0.yz) + -(r1.xy);
	r0.w = (r1.y >= asfloat(r0.z)) ? -1 : 0;
	r0.w = r0.w & 1065353216;
	r1 = asfloat(r0.w) * r2.xywz + r1.xywz;
	r0.w = (asfloat(r0.x) >= r1.x) ? -1 : 0;
	r0.w = r0.w & 1065353216;
	r2.z = r1.w;
	r1.w = asfloat(r0.x);
	r2.xyw = r1.wyx;
	r2 = -(r1) + r2;
	r1 = asfloat(r0.w) * r2 + r1;
	r0.w = asint(min(r1.y, r1.w));
	r0.w = asint(-(asfloat(r0.w)) + r1.x);
	r2.x = asfloat(r0.w) * 6 + 0.000000000100000001;
	r1.y = -(r1.y) + r1.w;
	r1.y = r1.y / r2.x;
	r1.y = r1.y + r1.z;
	r1.z = cb1[1].w + cb2[0].z;
	r1.z = r1.z + 1;
	r1.y = r1.z * -0.100000001 + abs(r1.y);
	r1.z = r1.z * 0.25 + 0.5;
	r2.xyz = r1.yyy + float3(1.10000002, 0.766666710, 0.433333337);
	r2.xyz = frac(r2.xyz);
	r2.xyz = r2.xyz * float3(6, 6, 6) + float3(-3, -3, -3);
	r2.xyz = saturate(abs(r2.xyz) + float3(-1, -1, -1));
	r2.xyz = r2.xyz + float3(-1, -1, -1);
	r1.y = r1.x + 0.000000000100000001;
	r0.w = asint(asfloat(r0.w) / r1.y);
	r2.xyz = asfloat(r0.www) * r2.xyz + float3(1, 1, 1);
	r1.xyw = r1.xxx * r2.xyz + -(asfloat(r0.xyz));
	r0.xyz = asint(cb0[8].xxx * r1.xyw + asfloat(r0.xyz));
	r1.xy = i.texcoord.xy * cb0[4].xy + cb0[4].zw;
	r2.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r1.xy);
	r2.yzw = float3(0, 0, 1);
	r0.w = asint(-(r2.x) * 0.959999979 + 0.959999979);
	o.sv_target.xyz = asfloat(r0.www) * asfloat(r0.xyz);
	o.sv_target.w = 1;
	r1.xyw = asfloat(r0.xyz) + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	o.sv_target1.xyz = r2.xxx * r1.xyw + float3(0.0399999991, 0.0399999991, 0.0399999991);
	o.sv_target1.w = r2.w;
	r1.xy = i.texcoord.xy * cb0[6].xy + cb0[6].zw;
	r2.x = _Normal.Sample(sampler__Normal, r1.xy);
	r2.yzw = float3(0, 0, 1);
	r2.x = r2.w * r2.x;
	r2.xy = r2.xy * float2(2, 2) + float2(-1, -1);
	r0.w = asint(dot(r2.xy, r2.xy));
	r0.w = asint(min(asfloat(r0.w), 1));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r2.z = sqrt(asfloat(r0.w));
	r3.x = dot(i.texcoord1.xyz, r2.xyz);
	r3.y = dot(i.texcoord2.xyz, r2.xyz);
	r3.z = dot(i.texcoord3.xyz, r2.xyz);
	r0.w = asint(dot(r3.xyz, r3.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r1.xyw = asfloat(r0.www) * r3.xyz;
	o.sv_target2.xyz = r1.xyw * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target2.w = 1;
	r2.x = i.texcoord1.w;
	r2.y = i.texcoord2.w;
	r2.z = i.texcoord3.w;
	r1.xyw = -(r2.xyz) + cb1[4].xyz;
	r0.w = asint(dot(r1.xyw, r1.xyw));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r1.xyw = asfloat(r0.www) * r1.xyw;
	r0.w = asint(dot(r3.xyz, r1.xyw));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r0.w = asint(log2(asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) * cb0[8].z);
	r0.w = asint(exp2(asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) * cb0[8].y);
	r1.xy = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r2.x = _Emission.Sample(sampler__Emission, r1.xy);
	r2.yzw = float3(0, 0, 1);
	r0.xyz = asint(saturate(asfloat(r0.xyz) * asfloat(r0.www) + r2.xyz));
	r0.xyz = asint(asfloat(r0.xyz) * cb0[10].xxx);
	r0.xyz = asint(r1.zzz * asfloat(r0.xyz));
	o.sv_target3.xyz = exp2(-(asfloat(r0.xyz)));
	o.sv_target3.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ShadowCaster" }
			Cull Back
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
};

Texture2D _MetallicRSmoothnessA;
Texture2D _Diffuse;

SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Diffuse;

float4 _MetallicRSmoothnessA_ST;
float4 _TentacleStrength;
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
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
#if defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)
float4 unity_ShadowSplitSpheres[4];
#endif
float4 unity_ShadowSplitSqRadii;
float4 unity_LightShadowBias;
float4 _LightSplitsNear;
float4 _LightSplitsFar;
float4x4 unity_WorldToShadow[4];
float4 _TentacleWaves;
float4 _TentacleSpeed;
float4 _TimeOffset;
float4 _Diffuse_ST;
float4 _Cutoff;

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _MetallicRSmoothnessA_ST;
cb0[5] = float4(_TentacleStrength.x, 0.0, 0.0, 0.0);

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[1];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);

float4 cb3[6];
cb3[0] = glstate_lightmodel_ambient;
cb3[1] = unity_AmbientSky;
cb3[2] = unity_AmbientEquator;
cb3[3] = unity_AmbientGround;
cb3[4] = unity_IndirectSpecColor;
cb3[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);

float4 cb4[10];
cb4[0] = _WorldSpaceLightPos0;
cb4[1] = _LightPositionRangeLocal;
cb4[2] = _LightProjectionParams;
cb4[3] = unity_4LightPosX0;
cb4[4] = unity_4LightPosY0;
cb4[5] = unity_4LightPosZ0;
cb4[6] = unity_4LightAtten0;
cb4[7] = unity_LightColor[0];
cb4[8] = unity_LightColor[1];
cb4[9] = unity_LightColor[2];

float4 cb5[21];
cb5[0] = unity_ShadowSplitSpheres[0];
cb5[1] = unity_ShadowSplitSpheres[1];
cb5[2] = unity_ShadowSplitSpheres[2];
cb5[3] = unity_ShadowSplitSpheres[3];
cb5[4] = unity_ShadowSplitSqRadii;
cb5[5] = unity_LightShadowBias;
cb5[6] = _LightSplitsNear;
cb5[7] = _LightSplitsFar;
cb5[8] = float4(unity_WorldToShadow[0][0][0], unity_WorldToShadow[0][1][0], unity_WorldToShadow[0][2][0], unity_WorldToShadow[0][3][0]);
cb5[9] = float4(unity_WorldToShadow[0][0][1], unity_WorldToShadow[0][1][1], unity_WorldToShadow[0][2][1], unity_WorldToShadow[0][3][1]);
cb5[10] = float4(unity_WorldToShadow[0][0][2], unity_WorldToShadow[0][1][2], unity_WorldToShadow[0][2][2], unity_WorldToShadow[0][3][2]);
cb5[11] = float4(unity_WorldToShadow[0][0][3], unity_WorldToShadow[0][1][3], unity_WorldToShadow[0][2][3], unity_WorldToShadow[0][3][3]);
cb5[12] = float4(unity_WorldToShadow[1][0][0], unity_WorldToShadow[1][1][0], unity_WorldToShadow[1][2][0], unity_WorldToShadow[1][3][0]);
cb5[13] = float4(unity_WorldToShadow[1][0][1], unity_WorldToShadow[1][1][1], unity_WorldToShadow[1][2][1], unity_WorldToShadow[1][3][1]);
cb5[14] = float4(unity_WorldToShadow[1][0][2], unity_WorldToShadow[1][1][2], unity_WorldToShadow[1][2][2], unity_WorldToShadow[1][3][2]);
cb5[15] = float4(unity_WorldToShadow[1][0][3], unity_WorldToShadow[1][1][3], unity_WorldToShadow[1][2][3], unity_WorldToShadow[1][3][3]);
cb5[16] = float4(unity_WorldToShadow[2][0][0], unity_WorldToShadow[2][1][0], unity_WorldToShadow[2][2][0], unity_WorldToShadow[2][3][0]);
cb5[17] = float4(unity_WorldToShadow[2][0][1], unity_WorldToShadow[2][1][1], unity_WorldToShadow[2][2][1], unity_WorldToShadow[2][3][1]);
cb5[18] = float4(unity_WorldToShadow[2][0][2], unity_WorldToShadow[2][1][2], unity_WorldToShadow[2][2][2], unity_WorldToShadow[2][3][2]);
cb5[19] = float4(unity_WorldToShadow[2][0][3], unity_WorldToShadow[2][1][3], unity_WorldToShadow[2][2][3], unity_WorldToShadow[2][3][3]);
cb5[20] = float4(unity_WorldToShadow[3][0][0], unity_WorldToShadow[3][1][0], unity_WorldToShadow[3][2][0], unity_WorldToShadow[3][3][0]);

float4 cb6[1];
cb6[0] = float4(_TentacleWaves.x, _TentacleSpeed.x, _TimeOffset.x, 0.0);


	VS_OUT o;

	int4 r0;
	float4 r1;
	float4 r2;
	float3 r3;
	r0.x = asint(i.position.y * cb4[1].y);
	r0.x = asint(cb4[0].y * i.position.x + asfloat(r0.x));
	r0.x = asint(cb4[2].y * i.position.z + asfloat(r0.x));
	r0.x = asint(cb4[3].y * i.position.w + asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) + cb4[7].y);
	r0.yz = asint(i.texcoord.xy * cb0[4].xy + cb0[4].zw);
	r1.x = _MetallicRSmoothnessA.SampleLevel(sampler__MetallicRSmoothnessA, asfloat(r0.yz), 0);
	r1.yzw = float3(0, 0, 1);
	r0.y = asint(r1.y * 10);
	r0.y = asint(cb1[0].y * cb6[0].y + asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) + cb6[0].z);
	r0.x = asint(asfloat(r0.y) + asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * cb6[0].x);
	r0.x = asint(asfloat(r0.x) * 6.28318548);
	r0.x = asint(sin(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * i.color.z);
	r0.xz = asint(asfloat(r0.xx) * cb0[5].xx);
	r0.y = 0;
	r0.xyz = asint(asfloat(r0.xyz) + i.position.xyz);
	r1 = asfloat(r0.y) * cb4[1];
	r1 = cb4[0] * asfloat(r0.x) + r1;
	r1 = cb4[2] * asfloat(r0.z) + r1;
	r1 = cb4[3] * i.position.w + r1;
	r2.xyz = -(r1.xyz) * cb2[0].www + cb2[0].xyz;
	r0.w = asint(dot(r2.xyz, r2.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r2.xyz = asfloat(r0.www) * r2.xyz;
	r3.x = dot(i.normal.xyz, cb4[4].xyz);
	r3.y = dot(i.normal.xyz, cb4[5].xyz);
	r3.z = dot(i.normal.xyz, cb4[6].xyz);
	r0.w = asint(dot(r3.xyz, r3.xyz));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r3 = asfloat(r0.www) * r3.xyz;
	r0.w = asint(dot(r3.xyz, r2.xyz));
	r0.w = asint(-(asfloat(r0.w)) * asfloat(r0.w) + 1);
	r0.w = asint(sqrt(asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) * cb3[5].z);
	r2.xyz = -(r3.xyz) * asfloat(r0.www) + r1.xyz;
	r0.w = (cb3[5].z != 0) ? -1 : 0;
	r1.xyz = (r0.www != 0) ? r2.xyz : r1.xyz;
	r2 = r1.y * cb5[18];
	r2 = cb5[17] * r1.x + r2;
	r2 = cb5[19] * r1.z + r2;
	r1 = cb5[20] * r1.w + r2;
	r0.w = asint(cb3[5].x / r1.w);
	r0.w = asint(min(asfloat(r0.w), 0));
	r0.w = asint(max(asfloat(r0.w), -1));
	r0.w = asint(asfloat(r0.w) + r1.z);
	r1.z = min(r1.w, asfloat(r0.w));
	o.sv_position.xyw = r1.xyw;
	r1.x = -(asfloat(r0.w)) + r1.z;
	o.sv_position.z = cb3[5].y * r1.x + asfloat(r0.w);
	o.texcoord1 = i.texcoord.xy;
	r1.xyz = asfloat(r0.yyy) * cb4[1].xyz;
	r0.xyw = asint(cb4[0].xyz * asfloat(r0.xxx) + r1.xyz);
	r0.xyz = asint(cb4[2].xyz * asfloat(r0.zzz) + asfloat(r0.xyw));
	r0.xyz = asint(cb4[3].xyz * i.position.www + asfloat(r0.xyz));
	o.texcoord2.w = asfloat(r0.x);
	r1.xyz = i.tangent.yyy * cb4[1].yzx;
	r1.xyz = cb4[0].yzx * i.tangent.xxx + r1.xyz;
	r1.xyz = cb4[2].yzx * i.tangent.zzz + r1.xyz;
	r0.x = asint(dot(r1.xyz, r1.xyz));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r1.xyz = asfloat(r0.xxx) * r1.xyz;
	r2.xyz = r1.xyz * r3.zxy;
	r2.xyz = r3.yzx * r1.yzx + -(r2.xyz);
	r0.x = asint(i.tangent.w * cb4[9].w);
	r2.xyz = asfloat(r0.xxx) * r2.xyz;
	o.texcoord2.y = r2.x;
	o.texcoord2.z = r3.x;
	o.texcoord2.x = r1.z;
	o.texcoord3.w = asfloat(r0.y);
	o.texcoord4.w = asfloat(r0.z);
	o.texcoord3.x = r1.x;
	o.texcoord4.x = r1.y;
	o.texcoord3.z = r3.y;
	o.texcoord4.z = r3.z;
	o.texcoord3.y = r2.y;
	o.texcoord4.y = r2.z;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[11];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = _Diffuse_ST;
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, _Cutoff.x, 0.0, 0.0);


	float4 o;

	int4 r0;
	r0.xy = asint(i.texcoord1.xy * cb0[7].xy + cb0[7].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.w) + -(cb0[10].y));
	r0.x = (asfloat(r0.x) < 0) ? -1 : 0;
	if (r0.x != 0) discard;
	o = float4(0, 0, 0, 0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
