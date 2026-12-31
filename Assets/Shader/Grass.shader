Shader "Grass"
{
    Properties
{
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_TextureSample0 ("Texture Sample 0", 2D) = "white" {}
		_Tint ("Tint", Vector) = (1,1,1,0)
		_WindTiling ("WindTiling", Float) = 1
		_Texture0 ("Texture 0", 2D) = "black" {}
		_TimeScale ("TimeScale", Range(0, 1)) = 0
		_WindAmount ("WindAmount", Range(0, 2)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "QUEUE" = "Geometry+0" "RenderType" = "TransparentCutout" }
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
	float4 texcoord5 : TEXCOORD5;
};

Texture2D _Texture0;
Texture2D _TextureSample0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Texture0;
SamplerState sampler__TextureSample0;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _WindTiling;
float4 _TimeScale;
float4 _WindAmount;
float4 _texcoord_ST;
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
float4 _TextureSample0_ST;
float4 _Tint;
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

VS_OUT vert(VS_IN i)
{
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_WindTiling.x, _TimeScale.x, _WindAmount.x, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _texcoord_ST;

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[46];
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

float4 cb3[7];
cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb3[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb3[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb3[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

float4 cb4[21];
cb4[0] = glstate_lightmodel_ambient;
cb4[1] = unity_AmbientSky;
cb4[2] = unity_AmbientEquator;
cb4[3] = unity_AmbientGround;
cb4[4] = unity_IndirectSpecColor;
cb4[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb4[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb4[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb4[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb4[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb4[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb4[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb4[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb4[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb4[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb4[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb4[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb4[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb4[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb4[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb4[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	VS_OUT o;

	float4 r0;
	float4 r1;
	r0.xy = i.position.yy * cb3[1].xz;
	r0.xy = cb3[0].xz * i.position.xx + r0.xy;
	r0.xy = cb3[2].xz * i.position.zz + r0.xy;
	r0.xy = cb3[3].xz * i.position.ww + r0.xy;
	r0.zw = r0.xy * cb0[4].xx;
	r1.x = cb0[4].y * cb1[0].y;
	r0.zw = r1.xx * float2(1.20000005, 1.20000005) + r0.zw;
	r0.xy = r0.xy * cb0[4].xx + r1.xx;
	r1.x = _Texture0.SampleLevel(sampler__Texture0, r0.xy, 0);
	r1.yzw = float3(0, 0, 1);
	r0.x = _Texture0.SampleLevel(sampler__Texture0, r0.zw, 0);
	r0.yzw = float3(0, 0, 1);
	r1.z = r0.x;
	r1.y = 0;
	r0.xyz = r1.xyz * i.color.xxx;
	r0.xyz = r0.xyz * cb0[4].zzz + i.position.xyz;
	r1 = r0.y * cb3[1];
	r1 = cb3[0] * r0.x + r1;
	r0 = cb3[2] * r0.z + r1;
	r1 = r0 + cb3[3];
	o.texcoord2 = cb3[3].xyz * i.position.www + r0.xyz;
	r0 = r1.y * cb4[18];
	r0 = cb4[17] * r1.x + r0;
	r0 = cb4[19] * r1.z + r0;
	o.sv_position = cb4[20] * r1.w + r0;
	o.texcoord = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r0.x = dot(i.normal.xyz, cb3[4].xyz);
	r0.y = dot(i.normal.xyz, cb3[5].xyz);
	r0.z = dot(i.normal.xyz, cb3[6].xyz);
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	o.texcoord1 = r0.xyz;
	r0.w = r0.y * r0.y;
	r0.w = r0.x * r0.x + -(r0.w);
	r1 = r0.yzzx * r0.xyzz;
	r0.x = dot(cb2[42], r1);
	r0.y = dot(cb2[43], r1);
	r0.z = dot(cb2[44], r1);
	o.texcoord3 = cb2[45].xyz * r0.www + r0.xyz;
	o.texcoord5 = float4(0, 0, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _TextureSample0_ST;
cb0[6] = _Tint;
cb0[7] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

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


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	float3 r4;
	float4 r5;
	float4 r6;
	float4 r7;
	float4 r8;
	int3 r9;
	float3 r10;
	int3 r11;
	r0.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xy = asint(i.texcoord.xy * cb0[5].xy + cb0[5].zw);
	r2.x = asint(_TextureSample0.Sample(sampler__TextureSample0, asfloat(r2.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r2.xyz = asint(asfloat(r2.xyz) * cb0[6].xyz);
	r1.w = asint(asfloat(r2.w) + -(cb0[7].x));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r2.w = (cb4[0].y == 1) ? -1 : 0;
		r3.xyz = i.texcoord2.yyy * cb4[2].xyz;
		r3.xyz = cb4[1].xyz * i.texcoord2.xxx + r3.xyz;
		r3.xyz = cb4[3].xyz * i.texcoord2.zzz + r3.xyz;
		r3.xyz = r3.xyz + cb4[4].xyz;
		r3.xyz = (r2.www != 0) ? r3.xyz : i.texcoord2.xyz;
		r3.xyz = r3.xyz + -(cb4[6].xyz);
		r3.yzw = r3.xyz * cb4[5].xyz;
		r2.w = asint(r3.y * 0.25 + 0.75);
		r3.y = cb4[0].z * 0.5 + 0.75;
		r3.x = max(asfloat(r2.w), r3.y);
		r3.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r3.xzw);
		r3.yzw = float3(0, 0, 1);
	} else {
		r3 = float4(1, 1, 1, 1);
	}
	r2.w = asint(saturate(dot(r3, cb2[46])));
	r3.x = dot(-(asfloat(r1.xyz)), i.texcoord1.xyz);
	r3.x = r3.x + r3.x;
	r3.xyz = i.texcoord1.xyz * -(r3.xxx) + -(asfloat(r1.xyz));
	r4 = asfloat(r2.www) * cb0[2].xyz;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r5.xyz = i.texcoord2.yyy * cb4[2].xyz;
		r5.xyz = cb4[1].xyz * i.texcoord2.xxx + r5.xyz;
		r5.xyz = cb4[3].xyz * i.texcoord2.zzz + r5.xyz;
		r5.xyz = r5.xyz + cb4[4].xyz;
		r5.xyz = (r1.www != 0) ? r5.xyz : i.texcoord2.xyz;
		r5.xyz = r5.xyz + -(cb4[6].xyz);
		r5.yzw = r5.xyz * cb4[5].xyz;
		r1.w = asint(r5.y * 0.25);
		r2.w = asint(cb4[0].z * 0.5);
		r3.w = -(cb4[0].z) * 0.5 + 0.25;
		r1.w = asint(max(asfloat(r1.w), asfloat(r2.w)));
		r5.x = min(r3.w, asfloat(r1.w));
		r6.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r5.xzw);
		r6.yzw = float3(0, 0, 1);
		r7.xyz = r5.xzw + float3(0.25, 0, 0);
		r7.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r7.xyz);
		r7.yzw = float3(0, 0, 1);
		r5.xyz = r5.xzw + float3(0.5, 0, 0);
		r5.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r5.xyz);
		r5.yzw = float3(0, 0, 1);
		r8.xyz = i.texcoord1.xyz;
		r8.w = 1;
		r6.x = dot(r6, r8);
		r6.y = dot(r7, r8);
		r6.z = dot(r5, r8);
	} else {
		r5.xyz = i.texcoord1.xyz;
		r5.w = 1;
		r6.x = dot(cb2[39], r5);
		r6.y = dot(cb2[40], r5);
		r6.z = dot(cb2[41], r5);
	}
	r5.xyz = r6.xyz + i.texcoord3.xyz;
	r5.xyz = max(r5.xyz, float3(0, 0, 0));
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r3.xyz, r3.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r6.xyz = asfloat(r1.www) * r3.xyz;
		r7.xyz = -(i.texcoord2.xyz) + cb3[0].xyz;
		r7.xyz = r7.xyz / r6.xyz;
		r8.xyz = -(i.texcoord2.xyz) + cb3[1].xyz;
		r8.xyz = r8.xyz / r6.xyz;
		r9 = (float3(0, 0, 0) < r6.xyz) ? -1 : 0;
		r7.xyz = (r9.xyz != 0) ? r7.xyz : r8.xyz;
		r1.w = asint(min(r7.y, r7.x));
		r1.w = asint(min(r7.z, asfloat(r1.w)));
		r7.xyz = i.texcoord2.xyz + -(cb3[2].xyz);
		r6.xyz = r6.xyz * asfloat(r1.www) + r7.xyz;
	} else {
		r6.xyz = r3.xyz;
	}
	r6.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r6.xyz, 6);
	r6.yzw = float3(0, 0, 1);
	r1.w = asint(r6.w + -1);
	r1.w = asint(cb3[3].w * asfloat(r1.w) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb3[3].y);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb3[3].x);
	r7.xyz = r6.xyz * asfloat(r1.www);
	r2.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = (0 < cb3[6].w) ? -1 : 0;
		if (r2.w != 0) {
			r2.w = asint(dot(r3.xyz, r3.xyz));
			r2.w = asint(rsqrt(asfloat(r2.w)));
			r8.xyz = asfloat(r2.www) * r3.xyz;
			r9 = asint(-(i.texcoord2.xyz) + cb3[4].xyz);
			r9 = asint(asfloat(r9.xyz) / r8.xyz);
			r10 = -(i.texcoord2.xyz) + cb3[5].xyz;
			r10 = r10.xyz / r8.xyz;
			r11 = (float3(0, 0, 0) < r8.xyz) ? -1 : 0;
			r9 = (r11.xyz != 0) ? r9.xyz : asint(r10.xyz);
			r2.w = asint(min(asfloat(r9.y), asfloat(r9.x)));
			r2.w = asint(min(asfloat(r9.z), asfloat(r2.w)));
			r9 = asint(i.texcoord2.xyz + -(cb3[6].xyz));
			r3.xyz = r8.xyz * asfloat(r2.www) + asfloat(r9.xyz);
		}
		r3.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r3.xyz, 6);
		r3.yzw = float3(0, 0, 1);
		r2.w = asint(r3.w + -1);
		r2.w = asint(cb3[7].w * asfloat(r2.w) + 1);
		r2.w = asint(log2(asfloat(r2.w)));
		r2.w = asint(asfloat(r2.w) * cb3[7].y);
		r2.w = asint(exp2(asfloat(r2.w)));
		r2.w = asint(asfloat(r2.w) * cb3[7].x);
		r3.xyz = r3.xyz * asfloat(r2.www);
		r6.xyz = asfloat(r1.www) * r6.xyz + -(r3.xyz);
		r7.xyz = cb3[1].www * r6.xyz + r3.xyz;
	}
	r1.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r3.xyz = asfloat(r1.www) * i.texcoord1.xyz;
	r2.xyz = asint(asfloat(r2.xyz) * float3(0.959999979, 0.959999979, 0.959999979));
	r0.xyz = r0.xyz * r0.www + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r3.xyz, asfloat(r1.xyz));
	r1.x = asint(saturate(dot(r3.xyz, cb2[0].xyz)));
	r0.x = saturate(dot(cb2[0].xyz, r0.xyz));
	r0.y = dot(r0.xx, r0.xx);
	r0.y = r0.y + -0.5;
	r0.z = -(asfloat(r1.x)) + 1;
	r1.y = asint(r0.z * r0.z);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r0.z = r0.z * asfloat(r1.y);
	r0.z = r0.y * r0.z + 1;
	r1.y = asint(-(abs(r0.w)) + 1);
	r1.z = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r0.y = r0.y * asfloat(r1.y) + 1;
	r0.y = r0.y * r0.z;
	r0.z = abs(r0.w) + asfloat(r1.x);
	r0.z = r0.z + 0.00000999999975;
	r0.z = 0.5 / r0.z;
	r0.z = r0.z * 0.999999881;
	r0.yz = asfloat(r1.xx) * r0.yz;
	r1.xzw = asint(r4.xyz * r0.yyy + r5.xyz);
	r0.yzw = r4.xyz * r0.zzz;
	r0.x = -(r0.x) + 1;
	r2.w = asint(r0.x * r0.x);
	r2.w = asint(asfloat(r2.w) * asfloat(r2.w));
	r0.x = r0.x * asfloat(r2.w);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	r0.xyz = asfloat(r2.xyz) * asfloat(r1.xzw) + r0.xyz;
	r1.xzw = asint(r7.xyz * float3(0.5, 0.5, 0.5));
	r0.w = asfloat(r1.y) * 0.0000000223517418 + 0.0399999991;
	o.xyz = asfloat(r1.xzw) * r0.www + r0.xyz;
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
	float4 texcoord4 : TEXCOORD4;
};

Texture2D _Texture0;
Texture2D _LightTexture0;
Texture2D _TextureSample0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Texture0;
SamplerState sampler__LightTexture0;
SamplerState sampler__TextureSample0;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _WindTiling;
float4 _TimeScale;
float4 _WindAmount;
float4 _texcoord_ST;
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
float4 _LightColor0;
float4 _TextureSample0_ST;
float4 _Tint;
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

VS_OUT vert(VS_IN i)
{
float4 cb0[13];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(_WindTiling.x, _TimeScale.x, _WindAmount.x, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = _texcoord_ST;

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

	float4 r0;
	float4 r1;
	float4 r2;
	r0.xy = i.position.yy * cb2[1].xz;
	r0.xy = cb2[0].xz * i.position.xx + r0.xy;
	r0.xy = cb2[2].xz * i.position.zz + r0.xy;
	r0.xy = cb2[3].xz * i.position.ww + r0.xy;
	r0.zw = r0.xy * cb0[8].xx;
	r1.x = cb0[8].y * cb1[0].y;
	r0.zw = r1.xx * float2(1.20000005, 1.20000005) + r0.zw;
	r0.xy = r0.xy * cb0[8].xx + r1.xx;
	r1.x = _Texture0.SampleLevel(sampler__Texture0, r0.xy, 0);
	r1.yzw = float3(0, 0, 1);
	r0.x = _Texture0.SampleLevel(sampler__Texture0, r0.zw, 0);
	r0.yzw = float3(0, 0, 1);
	r1.z = r0.x;
	r1.y = 0;
	r0.xyz = r1.xyz * i.color.xxx;
	r0.xyz = r0.xyz * cb0[8].zzz + i.position.xyz;
	r1 = r0.y * cb2[1];
	r1 = cb2[0] * r0.x + r1;
	r0 = cb2[2] * r0.z + r1;
	r1 = r0 + cb2[3];
	r2 = r1.y * cb3[18];
	r2 = cb3[17] * r1.x + r2;
	r2 = cb3[19] * r1.z + r2;
	o.sv_position = cb3[20] * r1.w + r2;
	o.texcoord = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
	r1.x = dot(i.normal.xyz, cb2[4].xyz);
	r1.y = dot(i.normal.xyz, cb2[5].xyz);
	r1.z = dot(i.normal.xyz, cb2[6].xyz);
	r1.w = dot(r1.xyz, r1.xyz);
	r1.w = rsqrt(r1.w);
	o.texcoord1 = r1.www * r1.xyz;
	o.texcoord2 = cb2[3].xyz * i.position.www + r0.xyz;
	r0 = cb2[3] * i.position.w + r0;
	r1.xyz = r0.yyy * cb0[5].xyz;
	r1.xyz = cb0[4].xyz * r0.xxx + r1.xyz;
	r0.xyz = cb0[6].xyz * r0.zzz + r1.xyz;
	o.texcoord3 = cb0[7].xyz * r0.www + r0.xyz;
	o.texcoord4 = float4(0, 0, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = _TextureSample0_ST;
cb0[10] = _Tint;
cb0[11] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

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

	float4 r0;
	int4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	r0.xyz = -(i.texcoord2.xyz) + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asfloat(r1.www) * r2.xyz;
	r3.xy = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r3.x = _TextureSample0.Sample(sampler__TextureSample0, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.xyz = r3.xyz * cb0[10].xyz;
	r1.w = asint(r3.w + -(cb0[11].x));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r4.xyz = i.texcoord2.yyy * cb0[5].xyz;
	r4.xyz = cb0[4].xyz * i.texcoord2.xxx + r4.xyz;
	r4.xyz = cb0[6].xyz * i.texcoord2.zzz + r4.xyz;
	r4.xyz = r4.xyz + cb0[7].xyz;
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r5.xyz = i.texcoord2.yyy * cb3[2].xyz;
		r5.xyz = cb3[1].xyz * i.texcoord2.xxx + r5.xyz;
		r5.xyz = cb3[3].xyz * i.texcoord2.zzz + r5.xyz;
		r5.xyz = r5.xyz + cb3[4].xyz;
		r5.xyz = (r1.www != 0) ? r5.xyz : i.texcoord2.xyz;
		r5.xyz = r5.xyz + -(cb3[6].xyz);
		r5.yzw = r5.xyz * cb3[5].xyz;
		r1.w = asint(r5.y * 0.25 + 0.75);
		r2.w = cb3[0].z * 0.5 + 0.75;
		r5.x = max(asfloat(r1.w), r2.w);
		r5.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r5.xzw);
		r5.yzw = float3(0, 0, 1);
	} else {
		r5 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r5, cb2[46])));
	r2.w = dot(r4.xyz, r4.xyz);
	r4.x = _LightTexture0.Sample(sampler__LightTexture0, r2.ww);
	r4.yzw = float3(0, 0, 1);
	r1.w = asint(asfloat(r1.w) * r4.x);
	r4.xyz = asfloat(r1.www) * cb0[2].xyz;
	r1.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r5.xyz = asfloat(r1.www) * i.texcoord1.xyz;
	r3.xyz = r3.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r0.xyz = r0.xyz * r0.www + r2.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r5.xyz, r2.xyz);
	r1.w = asint(saturate(dot(r5.xyz, asfloat(r1.xyz))));
	r0.x = saturate(dot(asfloat(r1.xyz), r0.xyz));
	r0.y = dot(r0.xx, r0.xx);
	r0.y = r0.y + -0.5;
	r0.z = -(asfloat(r1.w)) + 1;
	r1.x = asint(r0.z * r0.z);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.z = r0.z * asfloat(r1.x);
	r0.z = r0.y * r0.z + 1;
	r1.x = asint(-(abs(r0.w)) + 1);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.y));
	r0.y = r0.y * asfloat(r1.x) + 1;
	r0.y = r0.y * r0.z;
	r0.z = abs(r0.w) + asfloat(r1.w);
	r0.z = r0.z + 0.00000999999975;
	r0.z = 0.5 / r0.z;
	r0.z = r0.z * 0.999999881;
	r0.yz = asfloat(r1.ww) * r0.yz;
	r1.xyz = asint(r0.yyy * r4.xyz);
	r0.yzw = r4.xyz * r0.zzz;
	r0.x = -(r0.x) + 1;
	r1.w = asint(r0.x * r0.x);
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = r0.x * asfloat(r1.w);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	o.xyz = r3.xyz * asfloat(r1.xyz) + r0.xyz;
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
	float4 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _Texture0;
Texture2D _TextureSample0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Texture0;
SamplerState sampler__TextureSample0;
SamplerState sampler_unity_ProbeVolumeSH;

float4 _WindTiling;
float4 _TimeScale;
float4 _WindAmount;
float4 _texcoord_ST;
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
float4 _TextureSample0_ST;
float4 _Tint;
float4 _Cutoff;
float4 unity_ProbeVolumeParams;
float4x4 unity_ProbeVolumeWorldToObject;
float4 unity_ProbeVolumeSizeInv;
float4 unity_ProbeVolumeMin;

VS_OUT vert(VS_IN i)
{
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_WindTiling.x, _TimeScale.x, _WindAmount.x, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _texcoord_ST;

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[46];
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

float4 cb3[7];
cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb3[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb3[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb3[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

float4 cb4[21];
cb4[0] = glstate_lightmodel_ambient;
cb4[1] = unity_AmbientSky;
cb4[2] = unity_AmbientEquator;
cb4[3] = unity_AmbientGround;
cb4[4] = unity_IndirectSpecColor;
cb4[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb4[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb4[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb4[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb4[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb4[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb4[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb4[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb4[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb4[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb4[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb4[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb4[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb4[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb4[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb4[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	VS_OUT o;

	float4 r0;
	float4 r1;
	r0.xy = i.position.yy * cb3[1].xz;
	r0.xy = cb3[0].xz * i.position.xx + r0.xy;
	r0.xy = cb3[2].xz * i.position.zz + r0.xy;
	r0.xy = cb3[3].xz * i.position.ww + r0.xy;
	r0.zw = r0.xy * cb0[4].xx;
	r1.x = cb0[4].y * cb1[0].y;
	r0.zw = r1.xx * float2(1.20000005, 1.20000005) + r0.zw;
	r0.xy = r0.xy * cb0[4].xx + r1.xx;
	r1.x = _Texture0.SampleLevel(sampler__Texture0, r0.xy, 0);
	r1.yzw = float3(0, 0, 1);
	r0.x = _Texture0.SampleLevel(sampler__Texture0, r0.zw, 0);
	r0.yzw = float3(0, 0, 1);
	r1.z = r0.x;
	r1.y = 0;
	r0.xyz = r1.xyz * i.color.xxx;
	r0.xyz = r0.xyz * cb0[4].zzz + i.position.xyz;
	r1 = r0.y * cb3[1];
	r1 = cb3[0] * r0.x + r1;
	r0 = cb3[2] * r0.z + r1;
	r1 = r0 + cb3[3];
	o.texcoord2 = cb3[3].xyz * i.position.www + r0.xyz;
	r0 = r1.y * cb4[18];
	r0 = cb4[17] * r1.x + r0;
	r0 = cb4[19] * r1.z + r0;
	o.sv_position = cb4[20] * r1.w + r0;
	o.texcoord = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r0.x = dot(i.normal.xyz, cb3[4].xyz);
	r0.y = dot(i.normal.xyz, cb3[5].xyz);
	r0.z = dot(i.normal.xyz, cb3[6].xyz);
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	o.texcoord1 = r0.xyz;
	o.texcoord4 = float4(0, 0, 0, 0);
	r0.w = r0.y * r0.y;
	r0.w = r0.x * r0.x + -(r0.w);
	r1 = r0.yzzx * r0.xyzz;
	r0.x = dot(cb2[42], r1);
	r0.y = dot(cb2[43], r1);
	r0.z = dot(cb2[44], r1);
	o.texcoord5 = cb2[45].xyz * r0.www + r0.xyz;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _TextureSample0_ST;
cb0[6] = _Tint;
cb0[7] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

float4 cb1[42];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;
cb1[5] = unity_4LightPosZ0;
cb1[6] = unity_4LightAtten0;
cb1[7] = unity_LightColor[0];
cb1[8] = unity_LightColor[1];
cb1[9] = unity_LightColor[2];
cb1[10] = unity_LightColor[3];
cb1[11] = unity_LightColor[4];
cb1[12] = unity_LightColor[5];
cb1[13] = unity_LightColor[6];
cb1[14] = unity_LightColor[7];
cb1[15] = unity_LightPosition[0];
cb1[16] = unity_LightPosition[1];
cb1[17] = unity_LightPosition[2];
cb1[18] = unity_LightPosition[3];
cb1[19] = unity_LightPosition[4];
cb1[20] = unity_LightPosition[5];
cb1[21] = unity_LightPosition[6];
cb1[22] = unity_LightPosition[7];
cb1[23] = unity_LightAtten[0];
cb1[24] = unity_LightAtten[1];
cb1[25] = unity_LightAtten[2];
cb1[26] = unity_LightAtten[3];
cb1[27] = unity_LightAtten[4];
cb1[28] = unity_LightAtten[5];
cb1[29] = unity_LightAtten[6];
cb1[30] = unity_LightAtten[7];
cb1[31] = unity_SpotDirection[0];
cb1[32] = unity_SpotDirection[1];
cb1[33] = unity_SpotDirection[2];
cb1[34] = unity_SpotDirection[3];
cb1[35] = unity_SpotDirection[4];
cb1[36] = unity_SpotDirection[5];
cb1[37] = unity_SpotDirection[6];
cb1[38] = unity_SpotDirection[7];
cb1[39] = unity_SHAr;
cb1[40] = unity_SHAg;
cb1[41] = unity_SHAb;

float4 cb2[7];
cb2[0] = unity_ProbeVolumeParams;
cb2[1] = float4(unity_ProbeVolumeWorldToObject[0][0], unity_ProbeVolumeWorldToObject[1][0], unity_ProbeVolumeWorldToObject[2][0], unity_ProbeVolumeWorldToObject[3][0]);
cb2[2] = float4(unity_ProbeVolumeWorldToObject[0][1], unity_ProbeVolumeWorldToObject[1][1], unity_ProbeVolumeWorldToObject[2][1], unity_ProbeVolumeWorldToObject[3][1]);
cb2[3] = float4(unity_ProbeVolumeWorldToObject[0][2], unity_ProbeVolumeWorldToObject[1][2], unity_ProbeVolumeWorldToObject[2][2], unity_ProbeVolumeWorldToObject[3][2]);
cb2[4] = float4(unity_ProbeVolumeWorldToObject[0][3], unity_ProbeVolumeWorldToObject[1][3], unity_ProbeVolumeWorldToObject[2][3], unity_ProbeVolumeWorldToObject[3][3]);
cb2[5] = float4(unity_ProbeVolumeSizeInv.x, unity_ProbeVolumeSizeInv.y, unity_ProbeVolumeSizeInv.z, 0.0);
cb2[6] = float4(unity_ProbeVolumeMin.x, unity_ProbeVolumeMin.y, unity_ProbeVolumeMin.z, 0.0);


	PS_OUT o;

	int4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	r0.xy = asint(i.texcoord.xy * cb0[5].xy + cb0[5].zw);
	r0.x = asint(_TextureSample0.Sample(sampler__TextureSample0, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.xyz = asint(asfloat(r0.xyz) * cb0[6].xyz);
	r0.w = asint(asfloat(r0.w) + -(cb0[7].x));
	r0.w = (asfloat(r0.w) < 0) ? -1 : 0;
	if (r0.w != 0) discard;
	r0.w = (cb2[0].x == 1) ? -1 : 0;
	if (r0.w != 0) {
		r0.w = (cb2[0].y == 1) ? -1 : 0;
		r1.xyz = i.texcoord2.yyy * cb2[2].xyz;
		r1.xyz = cb2[1].xyz * i.texcoord2.xxx + r1.xyz;
		r1.xyz = cb2[3].xyz * i.texcoord2.zzz + r1.xyz;
		r1.xyz = r1.xyz + cb2[4].xyz;
		r1.xyz = (r0.www != 0) ? r1.xyz : i.texcoord2.xyz;
		r1.xyz = r1.xyz + -(cb2[6].xyz);
		r1.yzw = r1.xyz * cb2[5].xyz;
		r0.w = asint(r1.y * 0.25);
		r1.y = cb2[0].z * 0.5;
		r2.x = -(cb2[0].z) * 0.5 + 0.25;
		r0.w = asint(max(asfloat(r0.w), r1.y));
		r1.x = min(r2.x, asfloat(r0.w));
		r2.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r1.xzw);
		r2.yzw = float3(0, 0, 1);
		r3.xyz = r1.xzw + float3(0.25, 0, 0);
		r3.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r3.xyz);
		r3.yzw = float3(0, 0, 1);
		r1.xyz = r1.xzw + float3(0.5, 0, 0);
		r1.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r1.xyz);
		r1.yzw = float3(0, 0, 1);
		r4.xyz = i.texcoord1.xyz;
		r4.w = 1;
		r2.x = dot(r2, r4);
		r2.y = dot(r3, r4);
		r2.z = dot(r1, r4);
	} else {
		r1.xyz = i.texcoord1.xyz;
		r1.w = 1;
		r2.x = dot(cb1[39], r1);
		r2.y = dot(cb1[40], r1);
		r2.z = dot(cb1[41], r1);
	}
	r1.xyz = r2.xyz + i.texcoord5.xyz;
	r1.xyz = max(r1.xyz, float3(0, 0, 0));
	r0.xyz = asint(asfloat(r0.xyz) * float3(0.959999979, 0.959999979, 0.959999979));
	r1.xyz = r1.xyz * asfloat(r0.xyz);
	o.sv_target3.xyz = exp2(-(r1.xyz));
	o.sv_target.xyz = asfloat(r0.xyz);
	o.sv_target.w = 1;
	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, 0);
	o.sv_target2.xyz = i.texcoord1.xyz * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target2.w = 1;
	o.sv_target3.w = 1;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
