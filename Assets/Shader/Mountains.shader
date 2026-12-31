Shader "Mountains"
{
    Properties
{
		_MainNormal ("MainNormal", 2D) = "bump" {}
		_RockDiffuse ("RockDiffuse", 2D) = "white" {}
		_RockNormal ("RockNormal", 2D) = "bump" {}
		_RockNormalStrength ("RockNormalStrength", Range(0, 1)) = 1
		_RockMetallicRSmoothnessA ("RockMetallic(R) Smoothness(A)", 2D) = "black" {}
		_FadeMask ("FadeMask", 2D) = "white" {}
		_GrassDiffuse ("GrassDiffuse", 2D) = "white" {}
		_GrassNormal ("GrassNormal", 2D) = "bump" {}
		_GrassMetallicRSmoothnessA ("GrassMetallic(R) Smoothness(A)", 2D) = "black" {}
		_RockTile ("RockTile", Range(1, 100)) = 1
		_GrassTile ("GrassTile", Range(1, 100)) = 1
		_Grassline_Position ("Grassline_Position", Range(-2, 2)) = 0
		_GrassLine_Sharpness ("GrassLine_Sharpness", Range(0, 4)) = 0
		[Toggle] _FadeMaskSwitch ("FadeMaskSwitch", Float) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "QUEUE" = "Geometry+0" "RenderType" = "Opaque" }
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

Texture2D _FadeMask;
Texture2D _GrassDiffuse;
Texture2D _GrassMetallicRSmoothnessA;
Texture2D _GrassNormal;
Texture2D _MainNormal;
Texture2D _RockDiffuse;
Texture2D _RockMetallicRSmoothnessA;
Texture2D _RockNormal;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__FadeMask;
SamplerState sampler__GrassDiffuse;
SamplerState sampler__GrassMetallicRSmoothnessA;
SamplerState sampler__GrassNormal;
SamplerState sampler__MainNormal;
SamplerState sampler__RockDiffuse;
SamplerState sampler__RockMetallicRSmoothnessA;
SamplerState sampler__RockNormal;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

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
float4 _LightColor0;
float4 _RockNormalStrength;
float4 _RockTile;
float4 _GrassTile;
float4 _MainNormal_ST;
float4 _GrassLine_Sharpness;
float4 _Grassline_Position;
float4 _FadeMaskSwitch;
float4 unity_ProbeVolumeParams;
float4x4 unity_ProbeVolumeWorldToObject;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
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

VS_OUT vert(VS_IN i)
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = _texcoord_ST;

float4 cb1[10];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb1[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb1[8] = unity_LODFade;
cb1[9] = unity_WorldTransformParams;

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
	float3 t2 = i.tangent.x * cb1[0].xyz + i.tangent.y * cb1[1].xyz + i.tangent.z * cb1[2].xyz;
	float t3 = i.tangent.w * cb1[9].w;
	float3 t4 = float3(dot(i.normal, cb1[5].xyz), dot(i.normal, cb1[6].xyz), dot(i.normal, cb1[4].xyz));
	o.sv_position = t1.x * cb2[17] + t1.y * cb2[18] + t1.z * cb2[19] + t1.w * cb2[20];
	o.texcoord = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t2.xzy).y * normalize(t4).x - normalize(t2.xzy).z * normalize(t4).y), normalize(t4).z, i.position.w * cb1[3].x + t0.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t2.xzy).x * normalize(t4).y - normalize(t2.xzy).y * normalize(t4).z), normalize(t4).x, i.position.w * cb1[3].y + t0.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t2.xzy).z * normalize(t4).z - normalize(t2.xzy).x * normalize(t4).x), normalize(t4).y, i.position.w * cb1[3].z + t0.z);
	o.texcoord6 = 0;
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[7];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_RockNormalStrength.x, _RockTile.x, _GrassTile.x, 0.0);
cb0[5] = _MainNormal_ST;
cb0[6] = float4(_GrassLine_Sharpness.x, _Grassline_Position.x, _FadeMaskSwitch.x, 0.0);

float4 cb1[5];
cb1[0] = unity_ProbeVolumeParams;
cb1[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);
cb1[2] = float4(unity_ProbeVolumeWorldToObject[0][1], unity_ProbeVolumeWorldToObject[1][1], unity_ProbeVolumeWorldToObject[2][1], unity_ProbeVolumeWorldToObject[3][1]);
cb1[3] = float4(unity_ProbeVolumeWorldToObject[0][2], unity_ProbeVolumeWorldToObject[1][2], unity_ProbeVolumeWorldToObject[2][2], unity_ProbeVolumeWorldToObject[3][2]);
cb1[4] = float4(unity_ProbeVolumeWorldToObject[0][3], unity_ProbeVolumeWorldToObject[1][3], unity_ProbeVolumeWorldToObject[2][3], unity_ProbeVolumeWorldToObject[3][3]);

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

float4 cb3[3];
cb3[0] = unity_SpecCube0_BoxMax;
cb3[1] = unity_SpecCube0_BoxMin;
cb3[2] = unity_SpecCube0_ProbePosition;

float4 cb4[8];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;
cb4[7] = _ZBufferParams;

float4 cb5[7];
cb5[0] = _WorldSpaceLightPos0;
cb5[1] = _LightPositionRangeLocal;
cb5[2] = _LightProjectionParams;
cb5[3] = unity_4LightPosX0;
cb5[4] = unity_4LightPosY0;
cb5[5] = unity_4LightPosZ0;
cb5[6] = unity_4LightAtten0;


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float4 r6;
	float3 r7;
	float4 r8;
	float3 r9;
	float3 r10;
	int3 r11;
	float3 r12;
	int3 r13;
	r0.x = i.texcoord1.w;
	r0.y = i.texcoord2.w;
	r0.z = i.texcoord3.w;
	r1.xyz = asint(-(r0.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = asint(r0.www * asfloat(r1.xyz));
	r3.x = cb3[0].x;
	r3.y = cb3[1].x;
	r3.z = cb3[2].x;
	r1.w = asint(dot(r3.xyz, r3.xyz));
	r3.x = sqrt(asfloat(r1.w));
	r4.x = asint(cb3[0].y);
	r4.y = asint(cb3[1].y);
	r4.z = asint(cb3[2].y);
	r1.w = asint(dot(asfloat(r4.xyz), asfloat(r4.xyz)));
	r3.y = sqrt(asfloat(r1.w));
	r4 = asint(i.texcoord.xyxy * cb0[4].yyzz);
	r5 = r3.xyxy * asfloat(r4);
	r3.zw = i.texcoord.xy * cb0[5].xy + cb0[5].zw;
	r6.x = _MainNormal.Sample(sampler__MainNormal, r3.zw);
	r6.yzw = float3(0, 0, 1);
	r6.x = r6.w * r6.x;
	r6.xy = r6.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r6.xy, r6.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r6.z = sqrt(asfloat(r1.w));
	r1.w = asint(dot(i.texcoord2.xyz, r6.xyz));
	r1.w = asint(saturate(asfloat(r1.w) * cb0[6].x + cb0[6].y));
	r2.w = asint(-(asfloat(r1.w)) + 1);
	r3.xy = asfloat(r4.zw) * r3.xy + -(r5.xy);
	r3.xy = cb0[6].zz * r3.xy + r5.xy;
	r3.x = _FadeMask.Sample(sampler__FadeMask, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r1.w = asint(saturate(-(asfloat(r2.w)) * r3.w + asfloat(r1.w)));
	r3.x = _RockNormal.Sample(sampler__RockNormal, r5.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r3.xy = r3.xy * cb0[4].xx;
	r2.w = asint(dot(r3.xy, r3.xy));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r3.z = sqrt(asfloat(r2.w));
	r4.x = asint(_GrassNormal.Sample(sampler__GrassNormal, r5.zw));
	r4.yzw = asint(float3(0, 0, 1));
	r4.x = asint(asfloat(r4.w) * asfloat(r4.x));
	r4.xy = asint(asfloat(r4.xy) * float2(2, 2) + float2(-1, -1));
	r2.w = asint(dot(asfloat(r4.xy), asfloat(r4.xy)));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r4.z = asint(sqrt(asfloat(r2.w)));
	r4.xyz = asint(-(r3.xyz) + asfloat(r4.xyz));
	r3.xyz = asfloat(r1.www) * asfloat(r4.xyz) + r3.xyz;
	r4.xy = asint(r6.xy + r3.xy);
	r4.z = asint(r6.z * r3.z);
	r2.w = asint(dot(asfloat(r4.xyz), asfloat(r4.xyz)));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r3.xyz = asfloat(r2.www) * asfloat(r4.xyz);
	r4.x = asint(_RockDiffuse.Sample(sampler__RockDiffuse, r5.xy));
	r4.yzw = asint(float3(0, 0, 1));
	r6.x = _GrassDiffuse.Sample(sampler__GrassDiffuse, r5.zw);
	r6.yzw = float3(0, 0, 1);
	r6.xyz = -(asfloat(r4.xyz)) + r6.xyz;
	r4.xyz = asint(asfloat(r1.www) * r6.xyz + asfloat(r4.xyz));
	r6.x = _RockMetallicRSmoothnessA.Sample(sampler__RockMetallicRSmoothnessA, r5.xy);
	r6.yzw = float3(0, 0, 1);
	r5.x = _GrassMetallicRSmoothnessA.Sample(sampler__GrassMetallicRSmoothnessA, r5.zw);
	r5.yzw = float3(0, 0, 1);
	r5.xy = -(r6.xw) + r5.xw;
	r5.xy = asfloat(r1.ww) * r5.xy + r6.xw;
	r1.w = (cb5[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb5[0].y == 1) ? -1 : 0;
		r6.xyz = i.texcoord2.www * cb5[2].xyz;
		r6.xyz = cb5[1].xyz * i.texcoord1.www + r6.xyz;
		r6.xyz = cb5[3].xyz * i.texcoord3.www + r6.xyz;
		r6.xyz = r6.xyz + cb5[4].xyz;
		r6.xyz = (r1.www != 0) ? r6.xyz : r0.xyz;
		r6.xyz = r6.xyz + -(cb5[6].xyz);
		r6.yzw = r6.xyz * cb5[5].xyz;
		r1.w = asint(r6.y * 0.25 + 0.75);
		r2.w = asint(cb5[0].z * 0.5 + 0.75);
		r6.x = max(asfloat(r1.w), asfloat(r2.w));
		r6.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r6.xzw);
		r6.yzw = float3(0, 0, 1);
	} else {
		r6 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r6, cb2[46])));
	r6.x = dot(i.texcoord1.xyz, r3.xyz);
	r6.y = dot(i.texcoord2.xyz, r3.xyz);
	r6.z = dot(i.texcoord3.xyz, r3.xyz);
	r2.w = asint(dot(r6.xyz, r6.xyz));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r3.xyz = asfloat(r2.www) * r6.xyz;
	r2.w = asint(-(r5.y) + 1);
	r3.w = dot(-(asfloat(r2.xyz)), r3.xyz);
	r3.w = r3.w + r3.w;
	r6.xyz = r3.xyz * -(r3.www) + -(asfloat(r2.xyz));
	r7 = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb4[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r6.xyz, r6.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r8.xyz = asfloat(r1.www) * r6.xyz;
		r9 = -(r0.xyz) + cb4[0].xyz;
		r9 = r9.xyz / r8.xyz;
		r10 = -(r0.xyz) + cb4[1].xyz;
		r10 = r10.xyz / r8.xyz;
		r11 = (float3(0, 0, 0) < r8.xyz) ? -1 : 0;
		r9 = (r11.xyz != 0) ? r9.xyz : r10.xyz;
		r1.w = asint(min(r9.y, r9.x));
		r1.w = asint(min(r9.z, asfloat(r1.w)));
		r9 = r0.xyz + -(cb4[2].xyz);
		r8.xyz = r8.xyz * asfloat(r1.www) + r9.xyz;
	} else {
		r8.xyz = r6.xyz;
	}
	r1.w = asint(-(asfloat(r2.w)) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w));
	r1.w = asint(asfloat(r1.w) * 6);
	r8.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r8.xyz, asfloat(r1.w));
	r8.yzw = float3(0, 0, 1);
	r3.w = r8.w + -1;
	r3.w = cb4[3].w * r3.w + 1;
	r3.w = log2(r3.w);
	r3.w = r3.w * cb4[3].y;
	r3.w = exp2(r3.w);
	r3.w = r3.w * cb4[3].x;
	r9 = r8.xyz * r3.www;
	r4.w = (cb4[1].w < 0.999989986) ? -1 : 0;
	if (r4.w != 0) {
		r4.w = (0 < cb4[6].w) ? -1 : 0;
		if (r4.w != 0) {
			r4.w = asint(dot(r6.xyz, r6.xyz));
			r4.w = asint(rsqrt(asfloat(r4.w)));
			r10 = asfloat(r4.www) * r6.xyz;
			r11 = asint(-(r0.xyz) + cb4[4].xyz);
			r11 = asint(asfloat(r11.xyz) / r10.xyz);
			r12 = -(r0.xyz) + cb4[5].xyz;
			r12 = r12.xyz / r10.xyz;
			r13 = (float3(0, 0, 0) < r10.xyz) ? -1 : 0;
			r11 = (r13.xyz != 0) ? r11.xyz : asint(r12.xyz);
			r4.w = asint(min(asfloat(r11.y), asfloat(r11.x)));
			r4.w = asint(min(asfloat(r11.z), asfloat(r4.w)));
			r0.xyz = r0.xyz + -(cb4[6].xyz);
			r6.xyz = r10.xyz * asfloat(r4.www) + r0.xyz;
		}
		r6.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r6.xyz, asfloat(r1.w));
		r6.yzw = float3(0, 0, 1);
		r0.x = r6.w + -1;
		r0.x = cb4[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb4[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb4[7].x;
		r0.xyz = r6.xyz * r0.xxx;
		r6.xyz = r3.www * r8.xyz + -(r0.xyz);
		r9 = cb4[1].www * r6.xyz + r0.xyz;
	}
	r0.xyz = asfloat(r4.xyz) + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r0.xyz = r5.xxx * r0.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r1.w = asint(-(r5.x) * 0.959999979 + 0.959999979);
	r4.xyz = asint(asfloat(r1.www) * asfloat(r4.xyz));
	r1.xyz = asint(asfloat(r1.xyz) * r0.www + cb2[0].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r0.w = dot(r3.xyz, asfloat(r2.xyz));
	r2.x = asint(saturate(dot(r3.xyz, cb2[0].xyz)));
	r2.y = asint(saturate(dot(r3.xyz, asfloat(r1.xyz))));
	r1.x = asint(saturate(dot(cb2[0].xyz, asfloat(r1.xyz))));
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(dot(asfloat(r1.yy), asfloat(r2.ww)));
	r1.y = asint(asfloat(r1.y) + -0.5);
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
	r1.w = asint(-(asfloat(r1.w)) + r5.y);
	r1.w = asint(saturate(asfloat(r1.w) + 1));
	r2.xyw = asint(asfloat(r1.yyy) * r7.xyz);
	r3.xyz = r7.xyz * r0.www;
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r5.xyz = -(r0.xyz) + float3(1, 1, 1);
	r5.xyz = r5.xyz * r0.www + r0.xyz;
	r3.xyz = r3.xyz * r5.xyz;
	r2.xyw = asint(asfloat(r4.xyz) * asfloat(r2.xyw) + r3.xyz);
	r1.xyz = asint(r9.xyz * asfloat(r1.zzz));
	r3.xyz = -(r0.xyz) + asfloat(r1.www);
	r0.xyz = asfloat(r2.zzz) * r3.xyz + r0.xyz;
	o.xyz = asfloat(r1.xyz) * r0.xyz + asfloat(r2.xyw);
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

Texture2D _FadeMask;
Texture2D _GrassDiffuse;
Texture2D _GrassMetallicRSmoothnessA;
Texture2D _GrassNormal;
Texture2D _LightTexture0;
Texture2D _MainNormal;
Texture2D _RockDiffuse;
Texture2D _RockMetallicRSmoothnessA;
Texture2D _RockNormal;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__FadeMask;
SamplerState sampler__GrassDiffuse;
SamplerState sampler__GrassMetallicRSmoothnessA;
SamplerState sampler__GrassNormal;
SamplerState sampler__LightTexture0;
SamplerState sampler__MainNormal;
SamplerState sampler__RockDiffuse;
SamplerState sampler__RockMetallicRSmoothnessA;
SamplerState sampler__RockNormal;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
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
float4 _LightColor0;
float4 _RockNormalStrength;
float4 _RockTile;
float4 _GrassTile;
float4 _MainNormal_ST;
float4 _GrassLine_Sharpness;
float4 _Grassline_Position;
float4 _FadeMaskSwitch;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = _texcoord_ST;

float4 cb1[10];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb1[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb1[8] = unity_LODFade;
cb1[9] = unity_WorldTransformParams;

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

	float3 t0 = i.tangent.x * cb1[0].xyz + i.tangent.y * cb1[1].xyz + i.tangent.z * cb1[2].xyz;
	float4 t1 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2];
	float4 t2 = t1 + cb1[3];
	float4 t3 = i.position.w * cb1[3] + t1;
	float t4 = i.tangent.w * cb1[9].w;
	float3 t5 = float3(dot(i.normal, cb1[5].xyz), dot(i.normal, cb1[6].xyz), dot(i.normal, cb1[4].xyz));
	o.sv_position = t2.x * cb2[17] + t2.y * cb2[18] + t2.z * cb2[19] + t2.w * cb2[20];
	o.texcoord = i.texcoord.xy * cb0[11].xy + cb0[11].zw;
	o.texcoord1 = float3(normalize(t0.xzy).x, t4 * (normalize(t0.xzy).y * normalize(t5).x - normalize(t0.xzy).z * normalize(t5).y), normalize(t5).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t4 * (normalize(t0.xzy).x * normalize(t5).y - normalize(t0.xzy).y * normalize(t5).z), normalize(t5).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t4 * (normalize(t0.xzy).z * normalize(t5).z - normalize(t0.xzy).x * normalize(t5).x), normalize(t5).y);
	o.texcoord4 = i.position.w * cb1[3].xyz + t1.xyz;
	o.texcoord5 = t3.x * cb0[2].xyz + t3.y * cb0[3].xyz + t3.z * cb0[4].xyz + t3.w * cb0[5].xyz;
	o.texcoord6 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[11];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(_RockNormalStrength.x, _RockTile.x, _GrassTile.x, 0.0);
cb0[9] = _MainNormal_ST;
cb0[10] = float4(_GrassLine_Sharpness.x, _Grassline_Position.x, _FadeMaskSwitch.x, 0.0);

float4 cb1[5];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);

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

float4 cb3[3];
cb3[0] = _WorldSpaceLightPos0;
cb3[1] = _LightPositionRangeLocal;
cb3[2] = _LightProjectionParams;

float4 cb4[7];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;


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
	r3.x = cb3[0].x;
	r3.y = cb3[1].x;
	r3.z = cb3[2].x;
	r1.w = asint(dot(r3.xyz, r3.xyz));
	r3.x = sqrt(asfloat(r1.w));
	r4.x = cb3[0].y;
	r4.y = cb3[1].y;
	r4.z = cb3[2].y;
	r1.w = asint(dot(r4.xyz, r4.xyz));
	r3.y = sqrt(asfloat(r1.w));
	r4 = i.texcoord.xyxy * cb0[8].yyzz;
	r5 = r3.xyxy * r4;
	r3.zw = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r6.x = _MainNormal.Sample(sampler__MainNormal, r3.zw);
	r6.yzw = float3(0, 0, 1);
	r6.x = r6.w * r6.x;
	r6.xy = r6.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r6.xy, r6.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r6.z = sqrt(asfloat(r1.w));
	r1.w = asint(dot(i.texcoord2.xyz, r6.xyz));
	r1.w = asint(saturate(asfloat(r1.w) * cb0[10].x + cb0[10].y));
	r2.w = -(asfloat(r1.w)) + 1;
	r3.xy = r4.zw * r3.xy + -(r5.xy);
	r3.xy = cb0[10].zz * r3.xy + r5.xy;
	r3.x = _FadeMask.Sample(sampler__FadeMask, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r1.w = asint(saturate(-(r2.w) * r3.w + asfloat(r1.w)));
	r3.x = _RockNormal.Sample(sampler__RockNormal, r5.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r3.xy = r3.xy * cb0[8].xx;
	r2.w = dot(r3.xy, r3.xy);
	r2.w = min(r2.w, 1);
	r2.w = -(r2.w) + 1;
	r3.z = sqrt(r2.w);
	r4.x = _GrassNormal.Sample(sampler__GrassNormal, r5.zw);
	r4.yzw = float3(0, 0, 1);
	r4.x = r4.w * r4.x;
	r4.xy = r4.xy * float2(2, 2) + float2(-1, -1);
	r2.w = dot(r4.xy, r4.xy);
	r2.w = min(r2.w, 1);
	r2.w = -(r2.w) + 1;
	r4.z = sqrt(r2.w);
	r4.xyz = -(r3.xyz) + r4.xyz;
	r3.xyz = asfloat(r1.www) * r4.xyz + r3.xyz;
	r4.xy = r6.xy + r3.xy;
	r4.z = r6.z * r3.z;
	r2.w = dot(r4.xyz, r4.xyz);
	r2.w = rsqrt(r2.w);
	r3.xyz = r2.www * r4.xyz;
	r4.x = _RockDiffuse.Sample(sampler__RockDiffuse, r5.xy);
	r4.yzw = float3(0, 0, 1);
	r6.x = _GrassDiffuse.Sample(sampler__GrassDiffuse, r5.zw);
	r6.yzw = float3(0, 0, 1);
	r6.xyz = -(r4.xyz) + r6.xyz;
	r4.xyz = asfloat(r1.www) * r6.xyz + r4.xyz;
	r6.x = _RockMetallicRSmoothnessA.Sample(sampler__RockMetallicRSmoothnessA, r5.xy);
	r6.yzw = float3(0, 0, 1);
	r5.x = _GrassMetallicRSmoothnessA.Sample(sampler__GrassMetallicRSmoothnessA, r5.zw);
	r5.yzw = float3(0, 0, 1);
	r5.xy = -(r6.xw) + r5.xw;
	r5.xy = asfloat(r1.ww) * r5.xy + r6.xw;
	r6.xyz = i.texcoord4.yyy * cb0[3].xyz;
	r6.xyz = cb0[2].xyz * i.texcoord4.xxx + r6.xyz;
	r6.xyz = cb0[4].xyz * i.texcoord4.zzz + r6.xyz;
	r6.xyz = r6.xyz + cb0[5].xyz;
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r7.xyz = i.texcoord4.yyy * cb4[2].xyz;
		r7.xyz = cb4[1].xyz * i.texcoord4.xxx + r7.xyz;
		r7.xyz = cb4[3].xyz * i.texcoord4.zzz + r7.xyz;
		r7.xyz = r7.xyz + cb4[4].xyz;
		r7.xyz = (r1.www != 0) ? r7.xyz : i.texcoord4.xyz;
		r7.xyz = r7.xyz + -(cb4[6].xyz);
		r7.yzw = r7.xyz * cb4[5].xyz;
		r1.w = asint(r7.y * 0.25 + 0.75);
		r2.w = cb4[0].z * 0.5 + 0.75;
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
	r1.w = asint(-(r5.y) + 1);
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

Texture2D _FadeMask;
Texture2D _GrassDiffuse;
Texture2D _GrassMetallicRSmoothnessA;
Texture2D _GrassNormal;
Texture2D _MainNormal;
Texture2D _RockDiffuse;
Texture2D _RockMetallicRSmoothnessA;
Texture2D _RockNormal;

SamplerState sampler__FadeMask;
SamplerState sampler__GrassDiffuse;
SamplerState sampler__GrassMetallicRSmoothnessA;
SamplerState sampler__GrassNormal;
SamplerState sampler__MainNormal;
SamplerState sampler__RockDiffuse;
SamplerState sampler__RockMetallicRSmoothnessA;
SamplerState sampler__RockNormal;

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
float4 _RockNormalStrength;
float4 _RockTile;
float4 _GrassTile;
float4 _MainNormal_ST;
float4 _GrassLine_Sharpness;
float4 _Grassline_Position;
float4 _FadeMaskSwitch;

VS_OUT vert(VS_IN i)
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = _texcoord_ST;

float4 cb1[10];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb1[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);
cb1[8] = unity_LODFade;
cb1[9] = unity_WorldTransformParams;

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
	float3 t2 = i.tangent.x * cb1[0].xyz + i.tangent.y * cb1[1].xyz + i.tangent.z * cb1[2].xyz;
	float t3 = i.tangent.w * cb1[9].w;
	float3 t4 = float3(dot(i.normal, cb1[5].xyz), dot(i.normal, cb1[6].xyz), dot(i.normal, cb1[4].xyz));
	o.sv_position = t1.x * cb2[17] + t1.y * cb2[18] + t1.z * cb2[19] + t1.w * cb2[20];
	o.texcoord = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t2.xzy).y * normalize(t4).x - normalize(t2.xzy).z * normalize(t4).y), normalize(t4).z, i.position.w * cb1[3].x + t0.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t2.xzy).x * normalize(t4).y - normalize(t2.xzy).y * normalize(t4).z), normalize(t4).x, i.position.w * cb1[3].y + t0.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t2.xzy).z * normalize(t4).z - normalize(t2.xzy).x * normalize(t4).x), normalize(t4).y, i.position.w * cb1[3].z + t0.z);
	o.texcoord5 = 0;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[7];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_RockNormalStrength.x, _RockTile.x, _GrassTile.x, 0.0);
cb0[5] = _MainNormal_ST;
cb0[6] = float4(_GrassLine_Sharpness.x, _Grassline_Position.x, _FadeMaskSwitch.x, 0.0);

float4 cb1[3];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);


	PS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	r0.xy = i.texcoord.xy * cb0[5].xy + cb0[5].zw;
	r0.x = _MainNormal.Sample(sampler__MainNormal, r0.xy);
	r0.yzw = float3(0, 0, 1);
	r0.x = r0.w * r0.x;
	r0.xy = r0.xy * float2(2, 2) + float2(-1, -1);
	r0.w = dot(r0.xy, r0.xy);
	r0.w = min(r0.w, 1);
	r0.w = -(r0.w) + 1;
	r0.z = sqrt(r0.w);
	r0.w = dot(i.texcoord2.xyz, r0.xyz);
	r0.w = saturate(r0.w * cb0[6].x + cb0[6].y);
	r1.x = -(r0.w) + 1;
	r2.x = cb1[0].x;
	r2.y = cb1[1].x;
	r2.z = cb1[2].x;
	r1.y = dot(r2.xyz, r2.xyz);
	r2.x = sqrt(r1.y);
	r3.x = cb1[0].y;
	r3.y = cb1[1].y;
	r3.z = cb1[2].y;
	r1.y = dot(r3.xyz, r3.xyz);
	r2.y = sqrt(r1.y);
	r3 = i.texcoord.xyxy * cb0[4].yyzz;
	r4 = r2.xyxy * r3;
	r1.yz = r3.zw * r2.xy + -(r4.xy);
	r1.yz = cb0[6].zz * r1.yz + r4.xy;
	r2.x = _FadeMask.Sample(sampler__FadeMask, r1.yz);
	r2.yzw = float3(0, 0, 1);
	r0.w = saturate(-(r1.x) * r2.w + r0.w);
	r1.x = _GrassDiffuse.Sample(sampler__GrassDiffuse, r4.zw);
	r1.yzw = float3(0, 0, 1);
	r2.x = _RockDiffuse.Sample(sampler__RockDiffuse, r4.xy);
	r2.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz + -(r2.xyz);
	r1.xyz = r0.www * r1.xyz + r2.xyz;
	r2.x = _GrassMetallicRSmoothnessA.Sample(sampler__GrassMetallicRSmoothnessA, r4.zw);
	r2.yzw = float3(0, 0, 1);
	r3.x = _RockMetallicRSmoothnessA.Sample(sampler__RockMetallicRSmoothnessA, r4.xy);
	r3.yzw = float3(0, 0, 1);
	r2.xy = r2.xw + -(r3.xw);
	r1.w = r0.w * r2.x + r3.x;
	o.sv_target1.w = r0.w * r2.y + r3.w;
	r2.x = -(r1.w) * 0.959999979 + 0.959999979;
	o.sv_target.xyz = r1.xyz * r2.xxx;
	r1.xyz = r1.xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	o.sv_target1.xyz = r1.www * r1.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	o.sv_target.w = 1;
	r1.x = _GrassNormal.Sample(sampler__GrassNormal, r4.zw);
	r1.yzw = float3(0, 0, 1);
	r2.x = _RockNormal.Sample(sampler__RockNormal, r4.xy);
	r2.yzw = float3(0, 0, 1);
	r1.x = r1.w * r1.x;
	r1.xy = r1.xy * float2(2, 2) + float2(-1, -1);
	r1.w = dot(r1.xy, r1.xy);
	r1.w = min(r1.w, 1);
	r1.w = -(r1.w) + 1;
	r1.z = sqrt(r1.w);
	r2.x = r2.w * r2.x;
	r2.xy = r2.xy * float2(2, 2) + float2(-1, -1);
	r2.xy = r2.xy * cb0[4].xx;
	r1.w = dot(r2.xy, r2.xy);
	r1.w = min(r1.w, 1);
	r1.w = -(r1.w) + 1;
	r2.z = sqrt(r1.w);
	r1.xyz = r1.xyz + -(r2.xyz);
	r1.xyz = r0.www * r1.xyz + r2.xyz;
	r2.xy = r0.xy + r1.xy;
	r2.z = r0.z * r1.z;
	r0.x = dot(r2.xyz, r2.xyz);
	r0.x = rsqrt(r0.x);
	r0.xyz = r0.xxx * r2.xyz;
	r1.x = dot(i.texcoord1.xyz, r0.xyz);
	r1.y = dot(i.texcoord2.xyz, r0.xyz);
	r1.z = dot(i.texcoord3.xyz, r0.xyz);
	r0.x = dot(r1.xyz, r1.xyz);
	r0.x = rsqrt(r0.x);
	r0.xyz = r0.xxx * r1.xyz;
	o.sv_target2.xyz = r0.xyz * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target2.w = 1;
	o.sv_target3 = float4(1, 1, 1, 1);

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
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
};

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

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);

float4 cb1[6];
cb1[0] = glstate_lightmodel_ambient;
cb1[1] = unity_AmbientSky;
cb1[2] = unity_AmbientEquator;
cb1[3] = unity_AmbientGround;
cb1[4] = unity_IndirectSpecColor;
cb1[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);

float4 cb2[10];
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

float4 cb3[21];
cb3[0] = unity_ShadowSplitSpheres[0];
cb3[1] = unity_ShadowSplitSpheres[1];
cb3[2] = unity_ShadowSplitSpheres[2];
cb3[3] = unity_ShadowSplitSpheres[3];
cb3[4] = unity_ShadowSplitSqRadii;
cb3[5] = unity_LightShadowBias;
cb3[6] = _LightSplitsNear;
cb3[7] = _LightSplitsFar;
cb3[8] = float4(unity_WorldToShadow[0][0][0], unity_WorldToShadow[0][1][0], unity_WorldToShadow[0][2][0], unity_WorldToShadow[0][3][0]);
cb3[9] = float4(unity_WorldToShadow[0][0][1], unity_WorldToShadow[0][1][1], unity_WorldToShadow[0][2][1], unity_WorldToShadow[0][3][1]);
cb3[10] = float4(unity_WorldToShadow[0][0][2], unity_WorldToShadow[0][1][2], unity_WorldToShadow[0][2][2], unity_WorldToShadow[0][3][2]);
cb3[11] = float4(unity_WorldToShadow[0][0][3], unity_WorldToShadow[0][1][3], unity_WorldToShadow[0][2][3], unity_WorldToShadow[0][3][3]);
cb3[12] = float4(unity_WorldToShadow[1][0][0], unity_WorldToShadow[1][1][0], unity_WorldToShadow[1][2][0], unity_WorldToShadow[1][3][0]);
cb3[13] = float4(unity_WorldToShadow[1][0][1], unity_WorldToShadow[1][1][1], unity_WorldToShadow[1][2][1], unity_WorldToShadow[1][3][1]);
cb3[14] = float4(unity_WorldToShadow[1][0][2], unity_WorldToShadow[1][1][2], unity_WorldToShadow[1][2][2], unity_WorldToShadow[1][3][2]);
cb3[15] = float4(unity_WorldToShadow[1][0][3], unity_WorldToShadow[1][1][3], unity_WorldToShadow[1][2][3], unity_WorldToShadow[1][3][3]);
cb3[16] = float4(unity_WorldToShadow[2][0][0], unity_WorldToShadow[2][1][0], unity_WorldToShadow[2][2][0], unity_WorldToShadow[2][3][0]);
cb3[17] = float4(unity_WorldToShadow[2][0][1], unity_WorldToShadow[2][1][1], unity_WorldToShadow[2][2][1], unity_WorldToShadow[2][3][1]);
cb3[18] = float4(unity_WorldToShadow[2][0][2], unity_WorldToShadow[2][1][2], unity_WorldToShadow[2][2][2], unity_WorldToShadow[2][3][2]);
cb3[19] = float4(unity_WorldToShadow[2][0][3], unity_WorldToShadow[2][1][3], unity_WorldToShadow[2][2][3], unity_WorldToShadow[2][3][3]);
cb3[20] = float4(unity_WorldToShadow[3][0][0], unity_WorldToShadow[3][1][0], unity_WorldToShadow[3][2][0], unity_WorldToShadow[3][3][0]);


	VS_OUT o;

	float4 t0 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2] + i.position.w * cb2[3];
	float3 t1 = cb0[0].xyz - t0.xyz * cb0[0].w;
	float3 t2 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t3 = dot(i.normal, cb2[6].xyz);
	float t4 = dot(i.normal, cb2[4].xyz);
	float t5 = dot(i.normal, cb2[5].xyz);
	float t6 = dot(normalize(float3(t4, t5, t3)), normalize(t1));
	float t7 = sqrt(1 - t6 * t6) * cb1[5].z;
	float3 t8 = cb1[5].z != 0 ? t0.xyz - t7 * normalize(float3(t4, t5, t3)) : t0.xyz;
	float4 t9 = t8.x * cb3[17] + t8.y * cb3[18] + t8.z * cb3[19];
	float t10 = i.tangent.w * cb2[9].w;
	float4 t11 = t0.w * cb3[20];
	float2 t12 = t9.zw + t11.zw;
	float t13 = t12.x + max(min(cb1[5].x / t12.y, 0), -1);
	float3 t14 = i.position.x * cb2[0].xyz + i.position.y * cb2[1].xyz + i.position.z * cb2[2].xyz;
	o.sv_position = float4(t9.xy + t11.xy, lerp(t13, min(t12.y, t13), cb1[5].y), t12.y);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = float4(normalize(t2.xzy).x, t10 * (normalize(float3(t3, t4, t5)).z * normalize(t2.xzy).y - normalize(float3(t3, t4, t5)).x * normalize(t2.xzy).z), normalize(float3(t3, t4, t5)).y, i.position.w * cb2[3].x + t14.x);
	o.texcoord3 = float4(normalize(t2.xzy).z, t10 * (normalize(float3(t3, t4, t5)).x * normalize(t2.xzy).x - normalize(float3(t3, t4, t5)).y * normalize(t2.xzy).y), normalize(float3(t3, t4, t5)).z, i.position.w * cb2[3].y + t14.y);
	o.texcoord4 = float4(normalize(t2.xzy).y, t10 * (normalize(float3(t3, t4, t5)).y * normalize(t2.xzy).z - normalize(float3(t3, t4, t5)).z * normalize(t2.xzy).x), normalize(float3(t3, t4, t5)).x, i.position.w * cb2[3].z + t14.z);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	return 0;

}
            ENDCG
        }
    }
    Fallback Off
}
