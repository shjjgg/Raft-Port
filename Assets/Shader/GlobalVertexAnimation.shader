Shader "GlobalVertexAnimation"
{
    Properties
{
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Diffuse ("Diffuse", 2D) = "white" {}
		_Color0 ("Color 0", Vector) = (1,1,1,0)
		_MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
		_Normal ("Normal", 2D) = "bump" {}
		_ShimmerColor ("ShimmerColor", Vector) = (0,0,0,0)
		_Shimmer ("Shimmer", Range(0, 1)) = 1
		_WindSpeed ("WindSpeed", Range(0, 1)) = 0
		_Waves ("Waves", Range(0, 10)) = 4.774876
		_YMultiplier ("Y Multiplier", Range(0, 1)) = 0.5
		_XMultiplier ("X Multiplier", Range(0, 1)) = 0.5
		_ZMultiplier ("Z Multiplier", Range(0, 1)) = 0.5
		[Toggle] _UVSwitch ("UVSwitch", Float) = 0
		_Global_Waves ("Global_Waves", Range(0, 1)) = 1
		_GlobalWindspeed ("Global Windspeed", Range(0, 3)) = 0
		_GlobalXMultiplier ("Global X Multiplier", Range(0, 1)) = 0.5
		_GlobalYMultiplier ("Global Y Multiplier", Range(0, 1)) = 0.5
		_GlobalZMultiplier ("Global Z Multiplier", Range(0, 1)) = 0.5
		_Emission ("Emission", 2D) = "black" {}
		_EmissionMultiply ("EmissionMultiply", Float) = 1
		_ObjectScaleTimeAddition ("ObjectScaleTimeAddition", Range(0, 1)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "DisableBatching" = "true" "IsEmissive" = "true" "QUEUE" = "Geometry+0" "RenderType" = "TransparentCutout" }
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
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
};

Texture2D _Diffuse;
Texture2D _Emission;
Texture2D _MetallicRSmoothnessA;
Texture2D _Normal;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__Emission;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Normal;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _ObjectScaleTimeAddition;
float4 _GlobalXMultiplier;
float4 _GlobalYMultiplier;
float4 _GlobalZMultiplier;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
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
float4 _Global_Waves;
float4 _GlobalWindspeed;
float4 _Waves;
float4 _WindSpeed;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _Color0;
float4 _ShimmerColor;
float4 _Emission_ST;
float4 _EmissionMultiply;
float4 _MetallicRSmoothnessA_ST;
float4 _Cutoff;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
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
float4x4 unity_ProbeVolumeWorldToObject;

VS_OUT vert(VS_IN i)
{
float4 cb0[15];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_ObjectScaleTimeAddition.x, _GlobalXMultiplier.x, _GlobalYMultiplier.x, _GlobalZMultiplier.x);
cb0[5] = float4(_UVSwitch.x, _XMultiplier.x, _YMultiplier.x, _ZMultiplier.x);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = _texcoord_ST;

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
cb4[0] = float4(_Global_Waves.x, _GlobalWindspeed.x, _Waves.x, _WindSpeed.x);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = 785 * (length(float3(cb2[0].x, cb2[1].x, cb2[2].x)) * cb0[4].x) + cb1[0].y;
	float t2 = sin(6.28318548 * ((i.position.x * cb2[0].y + i.position.y * cb2[1].y + i.position.z * cb2[2].y + i.position.w * cb2[3].y + t1 * cb4[0].y) * cb4[0].x));
	float t3 = 2 * t2 - 1;
	float t4 = 2 * sin(6.28318548 * ((t1 * cb4[0].w + lerp(i.texcoord.x, i.texcoord.y, cb0[5].x)) * cb4[0].z)) - 1;
	float3 t5 = i.position.xyz + mul(float3x2(float2(t3 * cb0[4].y, t4 * cb0[5].y), float2(t3 * cb0[4].z, t4 * cb0[5].z), float2(t3 * cb0[4].w * t2, t4 * cb0[5].w)), i.color.yx);
	float t6 = i.tangent.w * cb2[9].w;
	float4 t7 = t5.x * cb2[0] + t5.y * cb2[1];
	float3 t8 = t5.z * cb2[2].xyz + t7.xyz;
	float4 t9 = float4(t8, t5.z * cb2[2].w + t7.w) + cb2[3];
	float3 t10 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t9.x * cb3[17] + t9.y * cb3[18] + t9.z * cb3[19] + t9.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[14].xy + cb0[14].zw;
	o.texcoord4 = -(t9.x * cb3[9].z + t9.y * cb3[10].z + t9.z * cb3[11].z + t9.w * cb3[12].z);
	o.texcoord1 = float4(normalize(t0.xzy).x, t6 * (normalize(t0.xzy).y * normalize(t10).x - normalize(t0.xzy).z * normalize(t10).y), normalize(t10).z, i.position.w * cb2[3].x + t8.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t6 * (normalize(t0.xzy).x * normalize(t10).y - normalize(t0.xzy).y * normalize(t10).z), normalize(t10).x, i.position.w * cb2[3].y + t8.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t6 * (normalize(t0.xzy).z * normalize(t10).z - normalize(t0.xzy).x * normalize(t10).x), normalize(t10).y, i.position.w * cb2[3].z + t8.z);
	o.color = i.color;
	o.texcoord7 = 0;
	o.texcoord8 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[14];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _Normal_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = _Color0;
cb0[9] = _ShimmerColor;
cb0[10] = _Emission_ST;
cb0[11] = float4(_EmissionMultiply.x, 0.0, 0.0, 0.0);
cb0[12] = _MetallicRSmoothnessA_ST;
cb0[13] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

float4 cb1[6];
cb1[0] = unity_SpecCube0_BoxMax;
cb1[1] = unity_SpecCube0_BoxMin;
cb1[2] = unity_SpecCube0_ProbePosition;
cb1[3] = unity_SpecCube0_HDR;
cb1[4] = unity_SpecCube1_BoxMax;
cb1[5] = unity_SpecCube1_BoxMin;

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

float4 cb5[2];
cb5[0] = unity_ProbeVolumeParams;
cb5[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float4 r6;
	float4 r7;
	float4 r8;
	float3 r9;
	float4 r10;
	float3 r11;
	float3 r12;
	int3 r13;
	float3 r14;
	int3 r15;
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
	r4.xy = asint(i.texcoord.xy * cb0[7].xy + cb0[7].zw);
	r4.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r4.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r5.xyz = asfloat(r4.xyz) * cb0[8].xyz;
	r1.w = asint(i.texcoord4 + -(cb1[5].y));
	r1.w = asint(asfloat(r1.w) + -6);
	r1.w = asint(saturate(-(asfloat(r1.w)) * 0.125 + 1));
	r2.w = asint(cb1[0].y + cb1[0].y);
	r6.x = i.texcoord1.z;
	r6.y = i.texcoord2.z;
	r6.z = i.texcoord3.z;
	r3.w = dot(r6.xyz, asfloat(r2.xyz));
	r3.w = -(r3.w) + 1;
	r5.w = r3.w * r3.w;
	r3.w = r3.w * r5.w;
	r6.xy = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r7.xyz = asfloat(r1.www) * cb0[9].xyz;
	r1.w = asint(sin(asfloat(r2.w)));
	r1.w = asint(asfloat(r1.w) + 1);
	r1.w = asint(asfloat(r1.w) * 0.300000012 + 0.200000003);
	r7.xyz = asfloat(r1.www) * r7.xyz;
	r7.xyz = r3.www * r7.xyz;
	r7.xyz = r7.xyz * i.color.zzz;
	r6.x = _Emission.Sample(sampler__Emission, r6.xy);
	r6.yzw = float3(0, 0, 1);
	r6.xyz = r6.xyz * cb0[11].xxx;
	r6.xyz = r7.xyz * cb5[1].xxx + r6.xyz;
	r7.xy = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
	r7.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r7.xy);
	r7.yzw = float3(0, 0, 1);
	r1.w = asint(asfloat(r4.w) + -(cb0[13].x));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r8.xyz = i.texcoord2.www * cb4[2].xyz;
		r8.xyz = cb4[1].xyz * i.texcoord1.www + r8.xyz;
		r8.xyz = cb4[3].xyz * i.texcoord3.www + r8.xyz;
		r8.xyz = r8.xyz + cb4[4].xyz;
		r8.xyz = (r1.www != 0) ? r8.xyz : r0.xyz;
		r8.xyz = r8.xyz + -(cb4[6].xyz);
		r8.yzw = r8.xyz * cb4[5].xyz;
		r1.w = asint(r8.y * 0.25 + 0.75);
		r2.w = asint(cb4[0].z * 0.5 + 0.75);
		r8.x = max(asfloat(r1.w), asfloat(r2.w));
		r8.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r8.xzw);
		r8.yzw = float3(0, 0, 1);
	} else {
		r8 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r8, cb2[46])));
	r8.x = dot(i.texcoord1.xyz, r3.xyz);
	r8.y = dot(i.texcoord2.xyz, r3.xyz);
	r8.z = dot(i.texcoord3.xyz, r3.xyz);
	r2.w = asint(dot(r8.xyz, r8.xyz));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r3.xyz = asfloat(r2.www) * r8.xyz;
	r2.w = asint(-(r7.w) + 1);
	r3.w = dot(-(asfloat(r2.xyz)), r3.xyz);
	r3.w = r3.w + r3.w;
	r8.xyz = r3.xyz * -(r3.www) + -(asfloat(r2.xyz));
	r9 = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r8.xyz, r8.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r10.xyz = asfloat(r1.www) * r8.xyz;
		r11 = -(r0.xyz) + cb3[0].xyz;
		r11 = r11.xyz / r10.xyz;
		r12 = -(r0.xyz) + cb3[1].xyz;
		r12 = r12.xyz / r10.xyz;
		r13 = (float3(0, 0, 0) < r10.xyz) ? -1 : 0;
		r11 = (r13.xyz != 0) ? r11.xyz : r12.xyz;
		r1.w = asint(min(r11.y, r11.x));
		r1.w = asint(min(r11.z, asfloat(r1.w)));
		r11 = r0.xyz + -(cb3[2].xyz);
		r10.xyz = r10.xyz * asfloat(r1.www) + r11.xyz;
	} else {
		r10.xyz = r8.xyz;
	}
	r1.w = asint(-(asfloat(r2.w)) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w));
	r1.w = asint(asfloat(r1.w) * 6);
	r10.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r10.xyz, asfloat(r1.w));
	r10.yzw = float3(0, 0, 1);
	r3.w = r10.w + -1;
	r3.w = cb3[3].w * r3.w + 1;
	r3.w = log2(r3.w);
	r3.w = r3.w * cb3[3].y;
	r3.w = exp2(r3.w);
	r3.w = r3.w * cb3[3].x;
	r11 = r10.xyz * r3.www;
	r4.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r4.w != 0) {
		r4.w = (0 < cb3[6].w) ? -1 : 0;
		if (r4.w != 0) {
			r4.w = asint(dot(r8.xyz, r8.xyz));
			r4.w = asint(rsqrt(asfloat(r4.w)));
			r12 = asfloat(r4.www) * r8.xyz;
			r13 = asint(-(r0.xyz) + cb3[4].xyz);
			r13 = asint(asfloat(r13.xyz) / r12.xyz);
			r14 = -(r0.xyz) + cb3[5].xyz;
			r14 = r14.xyz / r12.xyz;
			r15 = (float3(0, 0, 0) < r12.xyz) ? -1 : 0;
			r13 = (r15.xyz != 0) ? r13.xyz : asint(r14.xyz);
			r4.w = asint(min(asfloat(r13.y), asfloat(r13.x)));
			r4.w = asint(min(asfloat(r13.z), asfloat(r4.w)));
			r0.xyz = r0.xyz + -(cb3[6].xyz);
			r8.xyz = r12.xyz * asfloat(r4.www) + r0.xyz;
		}
		r8.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r8.xyz, asfloat(r1.w));
		r8.yzw = float3(0, 0, 1);
		r0.x = r8.w + -1;
		r0.x = cb3[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb3[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb3[7].x;
		r0.xyz = r8.xyz * r0.xxx;
		r8.xyz = r3.www * r10.xyz + -(r0.xyz);
		r11 = cb3[1].www * r8.xyz + r0.xyz;
	}
	r0.xyz = asfloat(r4.xyz) * cb0[8].xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r0.xyz = r7.xxx * r0.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r1.w = asint(-(r7.x) * 0.959999979 + 0.959999979);
	r4.xyz = asint(asfloat(r1.www) * r5.xyz);
	r1.xyz = asint(asfloat(r1.xyz) * r0.www + cb2[0].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r0.w = dot(r3.xyz, asfloat(r2.xyz));
	r2.x = asint(saturate(dot(r3.xyz, cb2[0].xyz)));
	r2.y = asint(saturate(dot(r3.xyz, asfloat(r1.xyz))));
	r1.x = asint(saturate(dot(cb2[0].xyz, asfloat(r1.xyz))));
	r1.y = asint(asfloat(r1.x) + asfloat(r1.x));
	r1.y = asint(asfloat(r1.x) * asfloat(r1.y));
	r1.y = asint(asfloat(r1.y) * asfloat(r2.w) + -0.5);
	r1.z = asint(-(asfloat(r2.x)) + 1);
	r2.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.y) * asfloat(r1.z) + 1);
	r2.z = asint(-(abs(r0.w)) + 1);
	r3.x = asfloat(r2.z) * asfloat(r2.z);
	r3.x = r3.x * r3.x;
	r2.z = asint(asfloat(r2.z) * r3.x);
	r1.y = asint(asfloat(r1.y) * asfloat(r2.z) + 1);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r1.y = asint(asfloat(r2.x) * asfloat(r1.y));
	r1.z = asint(asfloat(r2.w) * asfloat(r2.w));
	r1.z = asint(max(asfloat(r1.z), 0.00200000009));
	r2.w = asint(-(asfloat(r1.z)) + 1);
	r3.x = abs(r0.w) * asfloat(r2.w) + asfloat(r1.z);
	r2.w = asint(asfloat(r2.x) * asfloat(r2.w) + asfloat(r1.z));
	r0.w = abs(r0.w) * asfloat(r2.w);
	r0.w = asfloat(r2.x) * r3.x + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r2.w = asint(asfloat(r1.z) * asfloat(r1.z));
	r3.x = asfloat(r2.y) * asfloat(r2.w) + -(asfloat(r2.y));
	r2.y = asint(r3.x * asfloat(r2.y) + 1);
	r2.w = asint(asfloat(r2.w) * 0.318309873);
	r2.y = asint(asfloat(r2.y) * asfloat(r2.y) + 0.000000100000001);
	r2.y = asint(asfloat(r2.w) / asfloat(r2.y));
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
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(saturate(asfloat(r1.w) + r7.w));
	r2.xyw = asint(asfloat(r1.yyy) * r9.xyz);
	r3.xyz = r9.xyz * r0.www;
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r5.xyz = -(r0.xyz) + float3(1, 1, 1);
	r5.xyz = r5.xyz * r0.www + r0.xyz;
	r3.xyz = r3.xyz * r5.xyz;
	r2.xyw = asint(asfloat(r4.xyz) * asfloat(r2.xyw) + r3.xyz);
	r1.xyz = asint(r11.xyz * asfloat(r1.zzz));
	r3.xyz = -(r0.xyz) + asfloat(r1.www);
	r0.xyz = asfloat(r2.zzz) * r3.xyz + r0.xyz;
	r0.xyz = asfloat(r1.xyz) * r0.xyz + asfloat(r2.xyw);
	o.xyz = r6.xyz + r0.xyz;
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
	float texcoord5 : TEXCOORD5;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

Texture2D _Diffuse;
Texture2D _LightTexture0;
Texture2D _MetallicRSmoothnessA;
Texture2D _Normal;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__LightTexture0;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Normal;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _ObjectScaleTimeAddition;
float4 _GlobalXMultiplier;
float4 _GlobalYMultiplier;
float4 _GlobalZMultiplier;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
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
float4 _Global_Waves;
float4 _GlobalWindspeed;
float4 _Waves;
float4 _WindSpeed;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _Color0;
float4 _MetallicRSmoothnessA_ST;
float4 _Cutoff;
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
float4 cb0[19];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(_ObjectScaleTimeAddition.x, _GlobalXMultiplier.x, _GlobalYMultiplier.x, _GlobalZMultiplier.x);
cb0[9] = float4(_UVSwitch.x, _XMultiplier.x, _YMultiplier.x, _ZMultiplier.x);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = _texcoord_ST;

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
cb4[0] = float4(_Global_Waves.x, _GlobalWindspeed.x, _Waves.x, _WindSpeed.x);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = 785 * (length(float3(cb2[0].x, cb2[1].x, cb2[2].x)) * cb0[8].x) + cb1[0].y;
	float t2 = sin(6.28318548 * ((i.position.x * cb2[0].y + i.position.y * cb2[1].y + i.position.z * cb2[2].y + i.position.w * cb2[3].y + t1 * cb4[0].y) * cb4[0].x));
	float t3 = 2 * t2 - 1;
	float t4 = 2 * sin(6.28318548 * ((t1 * cb4[0].w + lerp(i.texcoord.x, i.texcoord.y, cb0[9].x)) * cb4[0].z)) - 1;
	float3 t5 = i.position.xyz + mul(float3x2(float2(t3 * cb0[8].y, t4 * cb0[9].y), float2(t3 * cb0[8].z, t4 * cb0[9].z), float2(t3 * cb0[8].w * t2, t4 * cb0[9].w)), i.color.yx);
	float4 t6 = t5.x * cb2[0] + t5.y * cb2[1] + t5.z * cb2[2];
	float4 t7 = t6 + cb2[3];
	float4 t8 = i.position.w * cb2[3] + t6;
	float t9 = i.tangent.w * cb2[9].w;
	float3 t10 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t7.x * cb3[17] + t7.y * cb3[18] + t7.z * cb3[19] + t7.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[18].xy + cb0[18].zw;
	o.texcoord5 = -(t7.x * cb3[9].z + t7.y * cb3[10].z + t7.z * cb3[11].z + t7.w * cb3[12].z);
	o.texcoord1 = float3(normalize(t0.xzy).x, t9 * (normalize(t0.xzy).y * normalize(t10).x - normalize(t0.xzy).z * normalize(t10).y), normalize(t10).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t9 * (normalize(t0.xzy).x * normalize(t10).y - normalize(t0.xzy).y * normalize(t10).z), normalize(t10).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t9 * (normalize(t0.xzy).z * normalize(t10).z - normalize(t0.xzy).x * normalize(t10).x), normalize(t10).y);
	o.texcoord4 = i.position.w * cb2[3].xyz + t6.xyz;
	o.texcoord6 = t8.x * cb0[2].xyz + t8.y * cb0[3].xyz + t8.z * cb0[4].xyz + t8.w * cb0[5].xyz;
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[18];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = _Normal_ST;
cb0[11] = _Diffuse_ST;
cb0[12] = _Color0;
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = _MetallicRSmoothnessA_ST;
cb0[17] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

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
	int4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float3 r5;
	float4 r6;
	float4 r7;
	float4 r8;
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
	r5 = r4.xyz * cb0[12].xyz;
	r6.xy = i.texcoord.xy * cb0[16].xy + cb0[16].zw;
	r6.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r6.xy);
	r6.yzw = float3(0, 0, 1);
	r1.w = asint(r4.w + -(cb0[17].x));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r7.xyz = i.texcoord4.yyy * cb0[3].xyz;
	r7.xyz = cb0[2].xyz * i.texcoord4.xxx + r7.xyz;
	r7.xyz = cb0[4].xyz * i.texcoord4.zzz + r7.xyz;
	r7.xyz = r7.xyz + cb0[5].xyz;
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r8.xyz = i.texcoord4.yyy * cb3[2].xyz;
		r8.xyz = cb3[1].xyz * i.texcoord4.xxx + r8.xyz;
		r8.xyz = cb3[3].xyz * i.texcoord4.zzz + r8.xyz;
		r8.xyz = r8.xyz + cb3[4].xyz;
		r8.xyz = (r1.www != 0) ? r8.xyz : i.texcoord4.xyz;
		r8.xyz = r8.xyz + -(cb3[6].xyz);
		r8.yzw = r8.xyz * cb3[5].xyz;
		r1.w = asint(r8.y * 0.25 + 0.75);
		r2.w = cb3[0].z * 0.5 + 0.75;
		r8.x = max(asfloat(r1.w), r2.w);
		r8.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r8.xzw);
		r8.yzw = float3(0, 0, 1);
	} else {
		r8 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r8, cb2[46])));
	r2.w = dot(r7.xyz, r7.xyz);
	r7.x = _LightTexture0.Sample(sampler__LightTexture0, r2.ww);
	r7.yzw = float3(0, 0, 1);
	r1.w = asint(asfloat(r1.w) * r7.x);
	r7.x = dot(i.texcoord1.xyz, r3.xyz);
	r7.y = dot(i.texcoord2.xyz, r3.xyz);
	r7.z = dot(i.texcoord3.xyz, r3.xyz);
	r2.w = dot(r7.xyz, r7.xyz);
	r2.w = rsqrt(r2.w);
	r3.xyz = r2.www * r7.xyz;
	r7.xyz = asfloat(r1.www) * cb0[6].xyz;
	r4.xyz = r4.xyz * cb0[12].xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r4.xyz = r6.xxx * r4.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r1.w = asint(-(r6.x) * 0.959999979 + 0.959999979);
	r5 = asfloat(r1.www) * r5.xyz;
	r1.w = asint(-(r6.w) + 1);
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r0.www) + r2.xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r0.w = asint(dot(r3.xyz, r2.xyz));
	r2.x = saturate(dot(r3.xyz, asfloat(r1.xyz)));
	r2.y = saturate(dot(r3.xyz, asfloat(r0.xyz)));
	r0.x = asint(saturate(dot(asfloat(r1.xyz), asfloat(r0.xyz))));
	r0.y = asint(asfloat(r0.x) * asfloat(r0.x));
	r0.y = asint(dot(asfloat(r0.yy), asfloat(r1.ww)));
	r0.y = asint(asfloat(r0.y) + -0.5);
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
	r0.w = asint(dot(r4.xyz, r4.xyz));
	r0.w = (asfloat(r0.w) != 0) ? -1 : 0;
	r0.w = r0.w & 1065353216;
	r0.z = asint(asfloat(r0.w) * asfloat(r0.z));
	r1.xyz = asint(asfloat(r0.yyy) * r7.xyz);
	r0.yzw = asint(r7.xyz * asfloat(r0.zzz));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r1.w = asint(asfloat(r0.x) * asfloat(r0.x));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = asint(asfloat(r0.x) * asfloat(r1.w));
	r2.xyz = -(r4.xyz) + float3(1, 1, 1);
	r2.xyz = r2.xyz * asfloat(r0.xxx) + r4.xyz;
	r0.xyz = asint(asfloat(r0.yzw) * r2.xyz);
	o.xyz = r5.xyz * asfloat(r1.xyz) + asfloat(r0.xyz);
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
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float4 texcoord6 : TEXCOORD6;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _Diffuse;
Texture2D _Emission;
Texture2D _MetallicRSmoothnessA;
Texture2D _Normal;

SamplerState sampler__Diffuse;
SamplerState sampler__Emission;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Normal;

float4 _ObjectScaleTimeAddition;
float4 _GlobalXMultiplier;
float4 _GlobalYMultiplier;
float4 _GlobalZMultiplier;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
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
float4 _Global_Waves;
float4 _GlobalWindspeed;
float4 _Waves;
float4 _WindSpeed;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _Color0;
float4 _ShimmerColor;
float4 _Emission_ST;
float4 _EmissionMultiply;
float4 _MetallicRSmoothnessA_ST;
float4 _Cutoff;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _Shimmer;

VS_OUT vert(VS_IN i)
{
float4 cb0[15];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_ObjectScaleTimeAddition.x, _GlobalXMultiplier.x, _GlobalYMultiplier.x, _GlobalZMultiplier.x);
cb0[5] = float4(_UVSwitch.x, _XMultiplier.x, _YMultiplier.x, _ZMultiplier.x);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = _texcoord_ST;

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
cb4[0] = float4(_Global_Waves.x, _GlobalWindspeed.x, _Waves.x, _WindSpeed.x);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = 785 * (length(float3(cb2[0].x, cb2[1].x, cb2[2].x)) * cb0[4].x) + cb1[0].y;
	float t2 = sin(6.28318548 * ((i.position.x * cb2[0].y + i.position.y * cb2[1].y + i.position.z * cb2[2].y + i.position.w * cb2[3].y + t1 * cb4[0].y) * cb4[0].x));
	float t3 = 2 * t2 - 1;
	float t4 = 2 * sin(6.28318548 * ((t1 * cb4[0].w + lerp(i.texcoord.x, i.texcoord.y, cb0[5].x)) * cb4[0].z)) - 1;
	float3 t5 = i.position.xyz + mul(float3x2(float2(t3 * cb0[4].y, t4 * cb0[5].y), float2(t3 * cb0[4].z, t4 * cb0[5].z), float2(t3 * cb0[4].w * t2, t4 * cb0[5].w)), i.color.yx);
	float t6 = i.tangent.w * cb2[9].w;
	float4 t7 = t5.x * cb2[0] + t5.y * cb2[1];
	float3 t8 = t5.z * cb2[2].xyz + t7.xyz;
	float4 t9 = float4(t8, t5.z * cb2[2].w + t7.w) + cb2[3];
	float3 t10 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t9.x * cb3[17] + t9.y * cb3[18] + t9.z * cb3[19] + t9.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[14].xy + cb0[14].zw;
	o.texcoord4 = -(t9.x * cb3[9].z + t9.y * cb3[10].z + t9.z * cb3[11].z + t9.w * cb3[12].z);
	o.texcoord1 = float4(normalize(t0.xzy).x, t6 * (normalize(t0.xzy).y * normalize(t10).x - normalize(t0.xzy).z * normalize(t10).y), normalize(t10).z, i.position.w * cb2[3].x + t8.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t6 * (normalize(t0.xzy).x * normalize(t10).y - normalize(t0.xzy).y * normalize(t10).z), normalize(t10).x, i.position.w * cb2[3].y + t8.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t6 * (normalize(t0.xzy).z * normalize(t10).z - normalize(t0.xzy).x * normalize(t10).x), normalize(t10).y, i.position.w * cb2[3].z + t8.z);
	o.color = i.color;
	o.texcoord6 = 0;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[14];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _Normal_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = _Color0;
cb0[9] = _ShimmerColor;
cb0[10] = _Emission_ST;
cb0[11] = float4(_EmissionMultiply.x, 0.0, 0.0, 0.0);
cb0[12] = _MetallicRSmoothnessA_ST;
cb0[13] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[2];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(_Shimmer.x, 0.0, 0.0, 0.0);


	PS_OUT o;

	int4 r0;
	float4 r1;
	float4 r2;
	r0.xy = asint(i.texcoord.xy * cb0[7].xy + cb0[7].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.w = asint(asfloat(r0.w) + -(cb0[13].x));
	r0.w = (asfloat(r0.w) < 0) ? -1 : 0;
	if (r0.w != 0) discard;
	r1.xyz = asfloat(r0.xyz) * cb0[8].xyz;
	r0.xyz = asint(asfloat(r0.xyz) * cb0[8].xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991));
	r2.xy = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
	r2.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r2.xy);
	r2.yzw = float3(0, 0, 1);
	r0.w = asint(-(r2.x) * 0.959999979 + 0.959999979);
	o.sv_target.xyz = asfloat(r0.www) * r1.xyz;
	o.sv_target.w = 1;
	o.sv_target1.xyz = r2.xxx * asfloat(r0.xyz) + float3(0.0399999991, 0.0399999991, 0.0399999991);
	o.sv_target1.w = r2.w;
	r0.xy = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r0.x = asint(_Normal.Sample(sampler__Normal, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.w) * asfloat(r0.x));
	r0.xy = asint(asfloat(r0.xy) * float2(2, 2) + float2(-1, -1));
	r0.w = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.w = asint(min(asfloat(r0.w), 1));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r0.z = asint(sqrt(asfloat(r0.w)));
	r1.x = dot(i.texcoord1.xyz, asfloat(r0.xyz));
	r1.y = dot(i.texcoord2.xyz, asfloat(r0.xyz));
	r1.z = dot(i.texcoord3.xyz, asfloat(r0.xyz));
	r0.x = asint(dot(r1.xyz, r1.xyz));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r0.xyz = asint(asfloat(r0.xxx) * r1.xyz);
	o.sv_target2.xyz = asfloat(r0.xyz) * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target2.w = 1;
	r0.x = asint(i.texcoord1.w);
	r0.y = asint(i.texcoord2.w);
	r0.z = asint(i.texcoord3.w);
	r0.xyz = asint(-(asfloat(r0.xyz)) + cb1[4].xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r1.x = i.texcoord1.z;
	r1.y = i.texcoord2.z;
	r1.z = i.texcoord3.z;
	r0.x = asint(dot(r1.xyz, asfloat(r0.xyz)));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.y = asint(asfloat(r0.x) * asfloat(r0.x));
	r0.x = asint(asfloat(r0.y) * asfloat(r0.x));
	r0.y = asint(i.texcoord4 + -(cb1[5].y));
	r0.y = asint(asfloat(r0.y) + -6);
	r0.y = asint(saturate(-(asfloat(r0.y)) * 0.125 + 1));
	r0.yzw = asint(asfloat(r0.yyy) * cb0[9].xyz);
	r1.x = cb1[0].y + cb1[0].y;
	r1.x = sin(r1.x);
	r1.x = r1.x + 1;
	r1.x = r1.x * 0.300000012 + 0.200000003;
	r0.yzw = asint(asfloat(r0.yzw) * r1.xxx);
	r0.xyz = asint(asfloat(r0.xxx) * asfloat(r0.yzw));
	r0.xyz = asint(asfloat(r0.xyz) * i.color.zzz);
	r1.xy = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r1.x = _Emission.Sample(sampler__Emission, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz * cb0[11].xxx;
	r0.xyz = asint(asfloat(r0.xyz) * cb2[1].xxx + r1.xyz);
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
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 color : COLOR;
};

Texture2D _Diffuse;

SamplerState sampler__Diffuse;

float4 _ObjectScaleTimeAddition;
float4 _GlobalXMultiplier;
float4 _GlobalYMultiplier;
float4 _GlobalZMultiplier;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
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
float4 _Global_Waves;
float4 _GlobalWindspeed;
float4 _Waves;
float4 _WindSpeed;
float4 _Diffuse_ST;
float4 _Cutoff;

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_ObjectScaleTimeAddition.x, _GlobalXMultiplier.x, _GlobalYMultiplier.x, _GlobalZMultiplier.x);
cb0[5] = float4(_UVSwitch.x, _XMultiplier.x, _YMultiplier.x, _ZMultiplier.x);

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
cb6[0] = float4(_Global_Waves.x, _GlobalWindspeed.x, _Waves.x, _WindSpeed.x);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb4[0].xyz + i.tangent.y * cb4[1].xyz + i.tangent.z * cb4[2].xyz;
	float t1 = dot(i.normal, cb4[6].xyz);
	float t2 = dot(i.normal, cb4[4].xyz);
	float t3 = dot(i.normal, cb4[5].xyz);
	float t4 = 785 * (length(float3(cb4[0].x, cb4[1].x, cb4[2].x)) * cb0[4].x) + cb1[0].y;
	float t5 = sin(6.28318548 * ((i.position.x * cb4[0].y + i.position.y * cb4[1].y + i.position.z * cb4[2].y + i.position.w * cb4[3].y + t4 * cb6[0].y) * cb6[0].x));
	float t6 = 2 * t5 - 1;
	float t7 = 2 * sin(6.28318548 * ((t4 * cb6[0].w + lerp(i.texcoord.x, i.texcoord.y, cb0[5].x)) * cb6[0].z)) - 1;
	float3 t8 = i.position.xyz + mul(float3x2(float2(t6 * cb0[4].y, t7 * cb0[5].y), float2(t6 * cb0[4].z, t7 * cb0[5].z), float2(t6 * cb0[4].w * t5, t7 * cb0[5].w)), i.color.yx);
	float4 t9 = t8.x * cb4[0] + t8.y * cb4[1] + t8.z * cb4[2];
	float4 t10 = i.position.w * cb4[3] + t9;
	float3 t11 = cb2[0].xyz - t10.xyz * cb2[0].w;
	float t12 = dot(normalize(float3(t2, t3, t1)), normalize(t11));
	float t13 = sqrt(1 - t12 * t12) * cb3[5].z;
	float3 t14 = cb3[5].z != 0 ? t10.xyz - t13 * normalize(float3(t2, t3, t1)) : t10.xyz;
	float4 t15 = t14.x * cb5[17] + t14.y * cb5[18] + t14.z * cb5[19];
	float t16 = i.tangent.w * cb4[9].w;
	float4 t17 = t10.w * cb5[20];
	float2 t18 = t15.zw + t17.zw;
	float t19 = t18.x + max(min(cb3[5].x / t18.y, 0), -1);
	float4 t20 = t9 + cb4[3];
	o.sv_position = float4(t15.xy + t17.xy, lerp(t19, min(t18.y, t19), cb3[5].y), t18.y);
	o.texcoord1 = float3(i.texcoord.xy, -(t20.x * cb5[9].z + t20.y * cb5[10].z + t20.z * cb5[11].z + t20.w * cb5[12].z));
	o.texcoord2 = float4(normalize(t0.xzy).x, t16 * (normalize(float3(t1, t2, t3)).z * normalize(t0.xzy).y - normalize(float3(t1, t2, t3)).x * normalize(t0.xzy).z), normalize(float3(t1, t2, t3)).y, i.position.w * cb4[3].x + t9.x);
	o.texcoord3 = float4(normalize(t0.xzy).z, t16 * (normalize(float3(t1, t2, t3)).x * normalize(t0.xzy).x - normalize(float3(t1, t2, t3)).y * normalize(t0.xzy).y), normalize(float3(t1, t2, t3)).z, i.position.w * cb4[3].y + t9.y);
	o.texcoord4 = float4(normalize(t0.xzy).y, t16 * (normalize(float3(t1, t2, t3)).y * normalize(t0.xzy).z - normalize(float3(t1, t2, t3)).z * normalize(t0.xzy).x), normalize(float3(t1, t2, t3)).x, i.position.w * cb4[3].z + t9.z);
	o.color = i.color;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[14];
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
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(_Cutoff.x, 0.0, 0.0, 0.0);


	float4 o;

	int4 r0;
	r0.xy = asint(i.texcoord1.xy * cb0[7].xy + cb0[7].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.w) + -(cb0[13].x));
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
