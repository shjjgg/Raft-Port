Shader "BillboardFade"
{
    Properties
{
		_Diffuse ("Diffuse", 2D) = "white" {}
		_DepthFade ("Depth Fade", Range(0, 1)) = 1
		_Transparency ("Transparency", Range(0, 1)) = 1
		_Color ("Color", Vector) = (0,0,0,0)
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "IsEmissive" = "true" "QUEUE" = "Transparent+0" "RenderType" = "Transparent" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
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
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord7 : TEXCOORD7;
};

Texture2D _CameraDepthTexture;
Texture2D _Diffuse;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__Diffuse;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _texcoord_ST;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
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
float4 _Color;
float4 _Diffuse_ST;
float4 _DepthFade;
float4 _Transparency;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_ProbePosition;
float4 unity_SpecCube1_HDR;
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
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _texcoord_ST;

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

float4 cb2[8];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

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

	float3 t0 = normalize(float3(cb3[9].y, cb3[10].y, cb3[11].y));
	float3 t1 = normalize(float3(cb3[9].x, cb3[10].x, cb3[11].x));
	float3 t2 = normalize(float3(cb3[9].z, cb3[10].z, cb3[11].z));
	float3 t3 = t0 * i.normal.y + t1 * i.normal.x - i.normal.z * t2;
	float3 t4 = normalize(t3);
	float t5 = dot(t4, cb2[4].xyz);
	float t6 = dot(t4, cb2[5].xyz);
	float t7 = dot(t4, cb2[6].xyz);
	float3 t8 = i.position.x * length(cb2[0].xyz) * t1 + i.position.y * length(cb2[1].xyz) * t0 - i.position.z * length(cb2[2].xyz) * t2 + cb2[3].xyz;
	float4 t9 = t8.x * cb2[4] + t8.y * cb2[5] + t8.z * cb2[6] + i.position.w * cb2[7];
	float4 t10 = t9.x * cb2[0] + t9.y * cb2[1] + t9.z * cb2[2];
	float4 t11 = t10 + cb2[3];
	float4 t12 = t11.x * cb3[17] + t11.y * cb3[18] + t11.z * cb3[19];
	float t13 = 0.5 * (t11.w * cb3[20].w + t12.w);
	o.sv_position = t11.w * cb3[20] + t12;
	o.texcoord = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	o.texcoord1 = normalize(float3(t5, t6, t7));
	o.texcoord2 = t9.w * cb2[3].xyz + t10.xyz;
	o.texcoord3 = float4(0.5 * (t11.w * cb3[20].x + t12.x) + t13, 0.5 * (t11.w * cb3[20].y + t12.y) * cb1[5].x + t13, t11.w * cb3[20].zw + t12.zw);
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _Color;
cb0[5] = _Diffuse_ST;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(_DepthFade.x, _Transparency.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = unity_SpecCube0_BoxMax;
cb1[1] = unity_SpecCube0_BoxMin;
cb1[2] = unity_SpecCube0_ProbePosition;
cb1[3] = unity_SpecCube0_HDR;
cb1[4] = unity_SpecCube1_BoxMax;
cb1[5] = unity_SpecCube1_BoxMin;
cb1[6] = unity_SpecCube1_ProbePosition;
cb1[7] = unity_SpecCube1_HDR;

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
	float4 r1;
	int4 r2;
	int4 r3;
	float4 r4;
	float3 r5;
	float4 r6;
	int3 r7;
	float3 r8;
	int3 r9;
	r0.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = r0.www * r0.xyz;
	r2.xy = asint(i.texcoord.xy * cb0[5].xy + cb0[5].zw);
	r2.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r2.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r1.w = i.texcoord3.w + 0.00000000000999999996;
	r2.xyz = asint(i.texcoord3.zxy / r1.www);
	r3.x = asint(_CameraDepthTexture.Sample(sampler__CameraDepthTexture, asfloat(r2.yz)));
	r3.yzw = asint(float3(0, 0, 1));
	r1.w = cb1[7].z * asfloat(r3.x) + cb1[7].w;
	r1.w = 1 / r1.w;
	r2.x = asint(cb1[7].z * asfloat(r2.x) + cb1[7].w);
	r2.x = asint(1 / asfloat(r2.x));
	r1.w = r1.w + -(asfloat(r2.x));
	r1.w = r1.w / cb0[7].x;
	r1.w = min(abs(r1.w), 1);
	r1.w = r1.w * asfloat(r2.w);
	o.w = r1.w * cb0[7].y;
	r2.x = (cb4[0].x == 1) ? -1 : 0;
	if (r2.x != 0) {
		r2.x = (cb4[0].y == 1) ? -1 : 0;
		r2.yzw = asint(i.texcoord2.yyy * cb4[2].xyz);
		r2.yzw = asint(cb4[1].xyz * i.texcoord2.xxx + asfloat(r2.yzw));
		r2.yzw = asint(cb4[3].xyz * i.texcoord2.zzz + asfloat(r2.yzw));
		r2.yzw = asint(asfloat(r2.yzw) + cb4[4].xyz);
		r2.xyz = (r2.xxx != 0) ? r2.yzw : asint(i.texcoord2.xyz);
		r2.xyz = asint(asfloat(r2.xyz) + -(cb4[6].xyz));
		r2.yzw = asint(asfloat(r2.xyz) * cb4[5].xyz);
		r2.y = asint(asfloat(r2.y) * 0.25 + 0.75);
		r3.x = asint(cb4[0].z * 0.5 + 0.75);
		r2.x = asint(max(asfloat(r2.y), asfloat(r3.x)));
		r2.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r2.xzw)));
		r2.yzw = asint(float3(0, 0, 1));
	} else {
		r2 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r2.x = asint(saturate(dot(asfloat(r2), cb2[46])));
	r2.y = asint(dot(-(r1.xyz), i.texcoord1.xyz));
	r2.y = asint(asfloat(r2.y) + asfloat(r2.y));
	r2.yzw = asint(i.texcoord1.xyz * -(asfloat(r2.yyy)) + -(r1.xyz));
	r3.xyz = asint(asfloat(r2.xxx) * cb0[2].xyz);
	r2.x = (0 < cb3[2].w) ? -1 : 0;
	if (r2.x != 0) {
		r2.x = asint(dot(asfloat(r2.yzw), asfloat(r2.yzw)));
		r2.x = asint(rsqrt(asfloat(r2.x)));
		r4.xyz = asfloat(r2.xxx) * asfloat(r2.yzw);
		r5 = -(i.texcoord2.xyz) + cb3[0].xyz;
		r5 = r5.xyz / r4.xyz;
		r6.xyz = -(i.texcoord2.xyz) + cb3[1].xyz;
		r6.xyz = r6.xyz / r4.xyz;
		r7 = (float3(0, 0, 0) < r4.xyz) ? -1 : 0;
		r5 = (r7.xyz != 0) ? r5.xyz : r6.xyz;
		r2.x = asint(min(r5.y, r5.x));
		r2.x = asint(min(r5.z, asfloat(r2.x)));
		r5 = i.texcoord2.xyz + -(cb3[2].xyz);
		r4.xyz = r4.xyz * asfloat(r2.xxx) + r5.xyz;
	} else {
		r4.xyz = asfloat(r2.yzw);
	}
	r4.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r4.xyz, 0);
	r4.yzw = float3(0, 0, 1);
	r2.x = asint(r4.w + -1);
	r2.x = asint(cb3[3].w * asfloat(r2.x) + 1);
	r2.x = asint(log2(asfloat(r2.x)));
	r2.x = asint(asfloat(r2.x) * cb3[3].y);
	r2.x = asint(exp2(asfloat(r2.x)));
	r2.x = asint(asfloat(r2.x) * cb3[3].x);
	r5 = r4.xyz * asfloat(r2.xxx);
	r3.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r3.w != 0) {
		r3.w = (0 < cb3[6].w) ? -1 : 0;
		if (r3.w != 0) {
			r3.w = asint(dot(asfloat(r2.yzw), asfloat(r2.yzw)));
			r3.w = asint(rsqrt(asfloat(r3.w)));
			r6.xyz = asfloat(r2.yzw) * asfloat(r3.www);
			r7 = asint(-(i.texcoord2.xyz) + cb3[4].xyz);
			r7 = asint(asfloat(r7.xyz) / r6.xyz);
			r8 = -(i.texcoord2.xyz) + cb3[5].xyz;
			r8 = r8.xyz / r6.xyz;
			r9 = (float3(0, 0, 0) < r6.xyz) ? -1 : 0;
			r7 = (r9.xyz != 0) ? r7.xyz : asint(r8.xyz);
			r3.w = asint(min(asfloat(r7.y), asfloat(r7.x)));
			r3.w = asint(min(asfloat(r7.z), asfloat(r3.w)));
			r7 = asint(i.texcoord2.xyz + -(cb3[6].xyz));
			r2.yzw = asint(r6.xyz * asfloat(r3.www) + asfloat(r7.xyz));
		}
		r6.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, asfloat(r2.yzw), 0);
		r6.yzw = float3(0, 0, 1);
		r2.y = asint(r6.w + -1);
		r2.y = asint(cb3[7].w * asfloat(r2.y) + 1);
		r2.y = asint(log2(asfloat(r2.y)));
		r2.y = asint(asfloat(r2.y) * cb3[7].y);
		r2.y = asint(exp2(asfloat(r2.y)));
		r2.y = asint(asfloat(r2.y) * cb3[7].x);
		r2.yzw = asint(r6.xyz * asfloat(r2.yyy));
		r4.xyz = asfloat(r2.xxx) * r4.xyz + -(asfloat(r2.yzw));
		r5 = cb3[1].www * r4.xyz + asfloat(r2.yzw);
	}
	r2.x = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r2.x = asint(rsqrt(asfloat(r2.x)));
	r2.xyz = asint(asfloat(r2.xxx) * i.texcoord1.xyz);
	r4.xyz = cb0[4].xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r0.xyz = r0.xyz * r0.www + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(asfloat(r2.xyz), r1.xyz);
	r1.x = saturate(dot(asfloat(r2.xyz), cb2[0].xyz));
	r1.y = saturate(dot(asfloat(r2.xyz), r0.xyz));
	r0.x = saturate(dot(cb2[0].xyz, r0.xyz));
	r0.y = -(r1.x) + 1;
	r0.z = r0.y * r0.y;
	r0.z = r0.z * r0.z;
	r0.y = r0.y * r0.z;
	r0.y = r0.y * -0.5 + 1;
	r0.z = -(abs(r0.w)) + 1;
	r1.z = r0.z * r0.z;
	r1.z = r1.z * r1.z;
	r0.z = r0.z * r1.z;
	r2.xy = asint(r0.zz * float2(-0.5, 0.959999979) + float2(1, 0.0399999991));
	r0.y = r0.y * asfloat(r2.x);
	r0.z = abs(r0.w) * 0.998000026 + 0.00200000009;
	r1.z = r1.x * 0.998000026 + 0.00200000009;
	r0.w = abs(r0.w) * r1.z;
	r0.z = r1.x * r0.z + r0.w;
	r0.z = r0.z + 0.00000999999975;
	r0.w = r1.y * r1.y;
	r0.w = r0.w * -0.999996006 + 1;
	r0.w = r0.w * r0.w + 0.000000100000001;
	r0.zw = float2(0.5, 0.00000127323960) / r0.zw;
	r0.z = r0.w * r0.z;
	r0.z = r0.z * 3.14159274;
	r0.yz = r1.xx * r0.yz;
	r1.xyz = r0.yyy * asfloat(r3.xyz);
	r0.yzw = asfloat(r3.xyz) * r0.zzz;
	r0.x = -(r0.x) + 1;
	r2.x = asint(r0.x * r0.x);
	r2.x = asint(asfloat(r2.x) * asfloat(r2.x));
	r0.x = r0.x * asfloat(r2.x);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	r0.xyz = r4.xyz * r1.xyz + r0.xyz;
	r1.xyz = r5.xyz * float3(0.999995947, 0.999995947, 0.999995947);
	r0.xyz = r1.xyz * asfloat(r2.yyy) + r0.xyz;
	o.xyz = cb0[4].xyz * r1.www + r0.xyz;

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
			Blend SrcAlpha One
			ColorMask GBA
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
};

Texture2D _CameraDepthTexture;
Texture2D _Diffuse;
Texture2D _LightTexture0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__Diffuse;
SamplerState sampler__LightTexture0;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _texcoord_ST;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;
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
float4 _Color;
float4 _Diffuse_ST;
float4 _DepthFade;
float4 _Transparency;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];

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
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = _texcoord_ST;

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[8];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;
cb2[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb2[5] = _ProjectionParams;
cb2[6] = _ScreenParams;
cb2[7] = _ZBufferParams;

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

	float3 t0 = normalize(float3(cb3[9].y, cb3[10].y, cb3[11].y));
	float3 t1 = normalize(float3(cb3[9].x, cb3[10].x, cb3[11].x));
	float3 t2 = normalize(float3(cb3[9].z, cb3[10].z, cb3[11].z));
	float3 t3 = t0 * i.normal.y + t1 * i.normal.x - i.normal.z * t2;
	float3 t4 = normalize(t3);
	float t5 = dot(t4, cb2[4].xyz);
	float t6 = dot(t4, cb2[5].xyz);
	float t7 = dot(t4, cb2[6].xyz);
	float3 t8 = i.position.x * length(cb2[0].xyz) * t1 + i.position.y * length(cb2[1].xyz) * t0 - i.position.z * length(cb2[2].xyz) * t2 + cb2[3].xyz;
	float4 t9 = t8.x * cb2[4] + t8.y * cb2[5] + t8.z * cb2[6] + i.position.w * cb2[7];
	float4 t10 = t9.x * cb2[0] + t9.y * cb2[1] + t9.z * cb2[2];
	float4 t11 = t10 + cb2[3];
	float4 t12 = t9.w * cb2[3] + t10;
	float4 t13 = t11.x * cb3[17] + t11.y * cb3[18] + t11.z * cb3[19];
	float t14 = 0.5 * (t11.w * cb3[20].w + t13.w);
	o.sv_position = t11.w * cb3[20] + t13;
	o.texcoord = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
	o.texcoord1 = normalize(float3(t5, t6, t7));
	o.texcoord2 = t9.w * cb2[3].xyz + t10.xyz;
	o.texcoord3 = float4(0.5 * (t11.w * cb3[20].x + t13.x) + t14, 0.5 * (t11.w * cb3[20].y + t13.y) * cb1[5].x + t14, t11.w * cb3[20].zw + t13.zw);
	o.texcoord4 = t12.x * cb0[4].xyz + t12.y * cb0[5].xyz + t12.z * cb0[6].xyz + t12.w * cb0[7].xyz;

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
cb0[8] = _Color;
cb0[9] = _Diffuse_ST;
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(_DepthFade.x, _Transparency.x, 0.0, 0.0);

float4 cb1[8];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;
cb1[5] = unity_4LightPosZ0;
cb1[6] = unity_4LightAtten0;
cb1[7] = unity_LightColor[0];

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


	float4 o;

	float4 r0;
	int4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	float3 r5;
	r0.xyz = -(i.texcoord2.xyz) + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asfloat(r1.www) * r2.xyz;
	r3.xy = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r3.x = _Diffuse.Sample(sampler__Diffuse, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r1.w = asint(i.texcoord3.w + 0.00000000000999999996);
	r3.xyz = i.texcoord3.zxy / asfloat(r1.www);
	r4.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, r3.yz);
	r4.yzw = float3(0, 0, 1);
	r1.w = asint(cb1[7].z * r4.x + cb1[7].w);
	r1.w = asint(1 / asfloat(r1.w));
	r2.w = cb1[7].z * r3.x + cb1[7].w;
	r2.w = 1 / r2.w;
	r1.w = asint(asfloat(r1.w) + -(r2.w));
	r1.w = asint(asfloat(r1.w) / cb0[11].x);
	r1.w = asint(min(abs(asfloat(r1.w)), 1));
	r1.w = asint(asfloat(r1.w) * r3.w);
	o.w = asfloat(r1.w) * cb0[11].y;
	r3.xyz = i.texcoord2.yyy * cb0[5].xyz;
	r3.xyz = cb0[4].xyz * i.texcoord2.xxx + r3.xyz;
	r3.xyz = cb0[6].xyz * i.texcoord2.zzz + r3.xyz;
	r3.xyz = r3.xyz + cb0[7].xyz;
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r4.xyz = i.texcoord2.yyy * cb3[2].xyz;
		r4.xyz = cb3[1].xyz * i.texcoord2.xxx + r4.xyz;
		r4.xyz = cb3[3].xyz * i.texcoord2.zzz + r4.xyz;
		r4.xyz = r4.xyz + cb3[4].xyz;
		r4.xyz = (r1.www != 0) ? r4.xyz : i.texcoord2.xyz;
		r4.xyz = r4.xyz + -(cb3[6].xyz);
		r4.yzw = r4.xyz * cb3[5].xyz;
		r1.w = asint(r4.y * 0.25 + 0.75);
		r2.w = cb3[0].z * 0.5 + 0.75;
		r4.x = max(asfloat(r1.w), r2.w);
		r4.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r4.xzw);
		r4.yzw = float3(0, 0, 1);
	} else {
		r4 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r4, cb2[46])));
	r2.w = dot(r3.xyz, r3.xyz);
	r3.x = _LightTexture0.Sample(sampler__LightTexture0, r2.ww);
	r3.yzw = float3(0, 0, 1);
	r1.w = asint(asfloat(r1.w) * r3.x);
	r3.xyz = asfloat(r1.www) * cb0[2].xyz;
	r1.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r4.xyz = asfloat(r1.www) * i.texcoord1.xyz;
	r5 = cb0[8].xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r0.xyz = r0.xyz * r0.www + r2.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r4.xyz, r2.xyz);
	r1.w = asint(saturate(dot(r4.xyz, asfloat(r1.xyz))));
	r2.x = saturate(dot(r4.xyz, r0.xyz));
	r0.x = saturate(dot(asfloat(r1.xyz), r0.xyz));
	r0.y = -(asfloat(r1.w)) + 1;
	r0.z = r0.y * r0.y;
	r0.z = r0.z * r0.z;
	r0.y = r0.y * r0.z;
	r0.y = r0.y * -0.5 + 1;
	r0.z = -(abs(r0.w)) + 1;
	r1.x = asint(r0.z * r0.z);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.z = r0.z * asfloat(r1.x);
	r0.z = r0.z * -0.5 + 1;
	r0.y = r0.z * r0.y;
	r0.z = abs(r0.w) * 0.998000026 + 0.00200000009;
	r1.x = asint(asfloat(r1.w) * 0.998000026 + 0.00200000009);
	r0.w = abs(r0.w) * asfloat(r1.x);
	r0.z = asfloat(r1.w) * r0.z + r0.w;
	r0.z = r0.z + 0.00000999999975;
	r0.w = r2.x * r2.x;
	r0.w = r0.w * -0.999996006 + 1;
	r0.w = r0.w * r0.w + 0.000000100000001;
	r0.zw = float2(0.5, 0.00000127323960) / r0.zw;
	r0.z = r0.w * r0.z;
	r0.z = r0.z * 3.14159274;
	r0.yz = asfloat(r1.ww) * r0.yz;
	r1.xyz = asint(r0.yyy * r3.xyz);
	r0.yzw = r3.xyz * r0.zzz;
	r0.x = -(r0.x) + 1;
	r1.w = asint(r0.x * r0.x);
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = r0.x * asfloat(r1.w);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	o.xyz = r5.xyz * asfloat(r1.xyz) + r0.xyz;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
