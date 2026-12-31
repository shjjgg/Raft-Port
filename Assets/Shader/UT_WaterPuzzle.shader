Shader "UT_WaterPuzzle"
{
    Properties
{
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Diffuse ("Diffuse", 2D) = "white" {}
		_MetallicRSmoothnessA ("Metallic(R) Smoothness( (A)", 2D) = "black" {}
		_Normal ("Normal", 2D) = "bump" {}
		_WaveSpeed ("WaveSpeed", Range(0, 1)) = 0
		_Waves ("Waves", Range(0, 10)) = 4.774876
		[Toggle] _UVSwitch ("UVSwitch", Float) = 1
		_VertexOffsetMultiplier ("VertexOffsetMultiplier", Float) = 0
		_WaveDirection ("WaveDirection", Range(0, 1)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "QUEUE" = "AlphaTest+0" "RenderType" = "TransparentCutout" }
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

Texture2D _Diffuse;
Texture2D _MetallicRSmoothnessA;
Texture2D _Normal;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Normal;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _UVSwitch;
float4 _VertexOffsetMultiplier;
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
float4 _Waves;
float4 _WaveSpeed;
float4 _WaveDirection;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _MetallicRSmoothnessA_ST;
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

VS_OUT vert(VS_IN i)
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_UVSwitch.x, _VertexOffsetMultiplier.x, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = _texcoord_ST;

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
cb4[0] = float4(_Waves.x, _WaveSpeed.x, _WaveDirection.x, 0.0);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = max(sin(6.28318548 * (((-2 * cb4[0].y * cb4[0].z + cb4[0].y) * cb1[0].y + lerp(i.texcoord.x, i.texcoord.y, cb0[4].x)) * cb4[0].x)), 0);
	float3 t2 = i.color.z * i.normal * t1 * cb0[4].y + i.position.xyz;
	float4 t3 = t2.x * cb2[0] + t2.y * cb2[1] + t2.z * cb2[2];
	float4 t4 = t3 + cb2[3];
	float t5 = i.tangent.w * cb2[9].w;
	float3 t6 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t4.x * cb3[17] + t4.y * cb3[18] + t4.z * cb3[19] + t4.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t5 * (normalize(t0.xzy).y * normalize(t6).x - normalize(t0.xzy).z * normalize(t6).y), normalize(t6).z, i.position.w * cb2[3].x + t3.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t5 * (normalize(t0.xzy).x * normalize(t6).y - normalize(t0.xzy).y * normalize(t6).z), normalize(t6).x, i.position.w * cb2[3].y + t3.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t5 * (normalize(t0.xzy).z * normalize(t6).z - normalize(t0.xzy).x * normalize(t6).x), normalize(t6).y, i.position.w * cb2[3].z + t3.z);
	o.texcoord6 = 0;
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _Normal_ST;
cb0[6] = _Diffuse_ST;
cb0[7] = _MetallicRSmoothnessA_ST;
cb0[8] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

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
	r3.xy = i.texcoord.xy * cb0[5].xy + cb0[5].zw;
	r3.x = _Normal.Sample(sampler__Normal, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r3.xy, r3.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r3.z = sqrt(asfloat(r1.w));
	r4.xy = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r4.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r4.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r5.xy = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	r5.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r5.xy);
	r5.yzw = float3(0, 0, 1);
	r1.w = asint(asfloat(r4.w) + -(cb0[8].x));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r6.xyz = i.texcoord2.www * cb4[2].xyz;
		r6.xyz = cb4[1].xyz * i.texcoord1.www + r6.xyz;
		r6.xyz = cb4[3].xyz * i.texcoord3.www + r6.xyz;
		r6.xyz = r6.xyz + cb4[4].xyz;
		r6.xyz = (r1.www != 0) ? r6.xyz : r0.xyz;
		r6.xyz = r6.xyz + -(cb4[6].xyz);
		r6.yzw = r6.xyz * cb4[5].xyz;
		r1.w = asint(r6.y * 0.25 + 0.75);
		r2.w = asint(cb4[0].z * 0.5 + 0.75);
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
	r2.w = asint(-(r5.w) + 1);
	r3.w = dot(-(asfloat(r2.xyz)), r3.xyz);
	r3.w = r3.w + r3.w;
	r6.xyz = r3.xyz * -(r3.www) + -(asfloat(r2.xyz));
	r7 = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r6.xyz, r6.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r8.xyz = asfloat(r1.www) * r6.xyz;
		r9 = -(r0.xyz) + cb3[0].xyz;
		r9 = r9.xyz / r8.xyz;
		r10 = -(r0.xyz) + cb3[1].xyz;
		r10 = r10.xyz / r8.xyz;
		r11 = (float3(0, 0, 0) < r8.xyz) ? -1 : 0;
		r9 = (r11.xyz != 0) ? r9.xyz : r10.xyz;
		r1.w = asint(min(r9.y, r9.x));
		r1.w = asint(min(r9.z, asfloat(r1.w)));
		r9 = r0.xyz + -(cb3[2].xyz);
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
	r3.w = cb3[3].w * r3.w + 1;
	r3.w = log2(r3.w);
	r3.w = r3.w * cb3[3].y;
	r3.w = exp2(r3.w);
	r3.w = r3.w * cb3[3].x;
	r9 = r8.xyz * r3.www;
	r4.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r4.w != 0) {
		r4.w = (0 < cb3[6].w) ? -1 : 0;
		if (r4.w != 0) {
			r4.w = asint(dot(r6.xyz, r6.xyz));
			r4.w = asint(rsqrt(asfloat(r4.w)));
			r10 = asfloat(r4.www) * r6.xyz;
			r11 = asint(-(r0.xyz) + cb3[4].xyz);
			r11 = asint(asfloat(r11.xyz) / r10.xyz);
			r12 = -(r0.xyz) + cb3[5].xyz;
			r12 = r12.xyz / r10.xyz;
			r13 = (float3(0, 0, 0) < r10.xyz) ? -1 : 0;
			r11 = (r13.xyz != 0) ? r11.xyz : asint(r12.xyz);
			r4.w = asint(min(asfloat(r11.y), asfloat(r11.x)));
			r4.w = asint(min(asfloat(r11.z), asfloat(r4.w)));
			r0.xyz = r0.xyz + -(cb3[6].xyz);
			r6.xyz = r10.xyz * asfloat(r4.www) + r0.xyz;
		}
		r6.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r6.xyz, asfloat(r1.w));
		r6.yzw = float3(0, 0, 1);
		r0.x = r6.w + -1;
		r0.x = cb3[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb3[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb3[7].x;
		r0.xyz = r6.xyz * r0.xxx;
		r6.xyz = r3.www * r8.xyz + -(r0.xyz);
		r9 = cb3[1].www * r6.xyz + r0.xyz;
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
	r1.w = asint(-(asfloat(r1.w)) + r5.w);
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
float4 _UVSwitch;
float4 _VertexOffsetMultiplier;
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
float4 _Waves;
float4 _WaveSpeed;
float4 _WaveDirection;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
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
float4 cb0[14];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(_UVSwitch.x, _VertexOffsetMultiplier.x, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = _texcoord_ST;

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
cb4[0] = float4(_Waves.x, _WaveSpeed.x, _WaveDirection.x, 0.0);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = max(sin(6.28318548 * (((-2 * cb4[0].y * cb4[0].z + cb4[0].y) * cb1[0].y + lerp(i.texcoord.x, i.texcoord.y, cb0[8].x)) * cb4[0].x)), 0);
	float3 t2 = i.color.z * i.normal * t1 * cb0[8].y + i.position.xyz;
	float4 t3 = t2.x * cb2[0] + t2.y * cb2[1] + t2.z * cb2[2];
	float4 t4 = t3 + cb2[3];
	float4 t5 = i.position.w * cb2[3] + t3;
	float t6 = i.tangent.w * cb2[9].w;
	float3 t7 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t4.x * cb3[17] + t4.y * cb3[18] + t4.z * cb3[19] + t4.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[13].xy + cb0[13].zw;
	o.texcoord1 = float3(normalize(t0.xzy).x, t6 * (normalize(t0.xzy).y * normalize(t7).x - normalize(t0.xzy).z * normalize(t7).y), normalize(t7).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t6 * (normalize(t0.xzy).x * normalize(t7).y - normalize(t0.xzy).y * normalize(t7).z), normalize(t7).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t6 * (normalize(t0.xzy).z * normalize(t7).z - normalize(t0.xzy).x * normalize(t7).x), normalize(t7).y);
	o.texcoord4 = i.position.w * cb2[3].xyz + t3.xyz;
	o.texcoord5 = t5.x * cb0[4].xyz + t5.y * cb0[5].xyz + t5.z * cb0[6].xyz + t5.w * cb0[7].xyz;
	o.texcoord6 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[13];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = _Normal_ST;
cb0[10] = _Diffuse_ST;
cb0[11] = _MetallicRSmoothnessA_ST;
cb0[12] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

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
	r3.xy = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r3.x = _Normal.Sample(sampler__Normal, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r3.xy, r3.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r3.z = sqrt(asfloat(r1.w));
	r4.xy = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r4.x = _Diffuse.Sample(sampler__Diffuse, r4.xy);
	r4.yzw = float3(0, 0, 1);
	r5.xy = i.texcoord.xy * cb0[11].xy + cb0[11].zw;
	r5.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r5.xy);
	r5.yzw = float3(0, 0, 1);
	r1.w = asint(r4.w + -(cb0[12].x));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r6.xyz = i.texcoord4.yyy * cb0[5].xyz;
	r6.xyz = cb0[4].xyz * i.texcoord4.xxx + r6.xyz;
	r6.xyz = cb0[6].xyz * i.texcoord4.zzz + r6.xyz;
	r6.xyz = r6.xyz + cb0[7].xyz;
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
	r6.xyz = asfloat(r1.www) * cb0[2].xyz;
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

Texture2D _Diffuse;
Texture2D _MetallicRSmoothnessA;
Texture2D _Normal;

SamplerState sampler__Diffuse;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__Normal;

float4 _UVSwitch;
float4 _VertexOffsetMultiplier;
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
float4 _Waves;
float4 _WaveSpeed;
float4 _WaveDirection;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _MetallicRSmoothnessA_ST;
float4 _Cutoff;

VS_OUT vert(VS_IN i)
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_UVSwitch.x, _VertexOffsetMultiplier.x, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = _texcoord_ST;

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
cb4[0] = float4(_Waves.x, _WaveSpeed.x, _WaveDirection.x, 0.0);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = max(sin(6.28318548 * (((-2 * cb4[0].y * cb4[0].z + cb4[0].y) * cb1[0].y + lerp(i.texcoord.x, i.texcoord.y, cb0[4].x)) * cb4[0].x)), 0);
	float3 t2 = i.color.z * i.normal * t1 * cb0[4].y + i.position.xyz;
	float4 t3 = t2.x * cb2[0] + t2.y * cb2[1] + t2.z * cb2[2];
	float4 t4 = t3 + cb2[3];
	float t5 = i.tangent.w * cb2[9].w;
	float3 t6 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t4.x * cb3[17] + t4.y * cb3[18] + t4.z * cb3[19] + t4.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t5 * (normalize(t0.xzy).y * normalize(t6).x - normalize(t0.xzy).z * normalize(t6).y), normalize(t6).z, i.position.w * cb2[3].x + t3.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t5 * (normalize(t0.xzy).x * normalize(t6).y - normalize(t0.xzy).y * normalize(t6).z), normalize(t6).x, i.position.w * cb2[3].y + t3.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t5 * (normalize(t0.xzy).z * normalize(t6).z - normalize(t0.xzy).x * normalize(t6).x), normalize(t6).y, i.position.w * cb2[3].z + t3.z);
	o.texcoord5 = 0;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _Normal_ST;
cb0[6] = _Diffuse_ST;
cb0[7] = _MetallicRSmoothnessA_ST;
cb0[8] = float4(_Cutoff.x, 0.0, 0.0, 0.0);


	PS_OUT o;

	int4 r0;
	float4 r1;
	r0.xy = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.w = asint(asfloat(r0.w) + -(cb0[8].x));
	r0.w = (asfloat(r0.w) < 0) ? -1 : 0;
	if (r0.w != 0) discard;
	r1.xy = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	r1.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r0.w = asint(-(r1.x) * 0.959999979 + 0.959999979);
	o.sv_target.xyz = asfloat(r0.www) * asfloat(r0.xyz);
	r0.xyz = asint(asfloat(r0.xyz) + float3(-0.0399999991, -0.0399999991, -0.0399999991));
	o.sv_target1.xyz = r1.xxx * asfloat(r0.xyz) + float3(0.0399999991, 0.0399999991, 0.0399999991);
	o.sv_target1.w = r1.w;
	o.sv_target.w = 1;
	r0.xy = asint(i.texcoord.xy * cb0[5].xy + cb0[5].zw);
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
	float3 normal : NORMAL;
	float4 texcoord : TEXCOORD;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
};

Texture2D _Diffuse;

SamplerState sampler__Diffuse;

float4 _UVSwitch;
float4 _VertexOffsetMultiplier;
float4 _texcoord_ST;
#if defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)
float4 unity_ShadowSplitSpheres[4];
#endif
float4 unity_ShadowSplitSqRadii;
float4 unity_LightShadowBias;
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
float4 _Waves;
float4 _WaveSpeed;
float4 _WaveDirection;
float4 _Diffuse_ST;
float4 _Cutoff;

VS_OUT vert(VS_IN i)
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_UVSwitch.x, _VertexOffsetMultiplier.x, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = _texcoord_ST;

float4 cb1[1];
cb1[0] = _Time;

float4 cb2[1];
cb2[0] = _WorldSpaceLightPos0;

float4 cb3[6];
cb3[0] = unity_ShadowSplitSpheres[0];
cb3[1] = unity_ShadowSplitSpheres[1];
cb3[2] = unity_ShadowSplitSpheres[2];
cb3[3] = unity_ShadowSplitSpheres[3];
cb3[4] = unity_ShadowSplitSqRadii;
cb3[5] = unity_LightShadowBias;

float4 cb4[7];
cb4[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb4[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb4[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb4[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb4[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb4[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb4[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

float4 cb5[21];
cb5[0] = glstate_lightmodel_ambient;
cb5[1] = unity_AmbientSky;
cb5[2] = unity_AmbientEquator;
cb5[3] = unity_AmbientGround;
cb5[4] = unity_IndirectSpecColor;
cb5[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb5[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb5[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb5[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb5[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb5[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb5[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb5[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb5[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb5[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb5[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb5[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb5[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb5[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb5[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb5[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

float4 cb6[1];
cb6[0] = float4(_Waves.x, _WaveSpeed.x, _WaveDirection.x, 0.0);


	VS_OUT o;

	float t0 = dot(i.normal, cb4[4].xyz);
	float t1 = dot(i.normal, cb4[5].xyz);
	float t2 = dot(i.normal, cb4[6].xyz);
	float3 t3 = normalize(float3(t0, t1, t2));
	float t4 = max(sin(6.28318548 * (((-2 * cb6[0].y * cb6[0].z + cb6[0].y) * cb1[0].y + lerp(i.texcoord.x, i.texcoord.y, cb0[4].x)) * cb6[0].x)), 0);
	float3 t5 = i.color.z * i.normal * t4 * cb0[4].y + i.position.xyz;
	float4 t6 = t5.x * cb4[0] + t5.y * cb4[1] + t5.z * cb4[2] + i.position.w * cb4[3];
	float3 t7 = cb2[0].xyz - t6.xyz * cb2[0].w;
	float t8 = dot(t3, normalize(t7));
	float t9 = sqrt(1 - t8 * t8) * cb3[5].z;
	float3 t10 = cb3[5].z != 0 ? t6.xyz - t9 * t3 : t6.xyz;
	float4 t11 = t10.x * cb5[17] + t10.y * cb5[18] + t10.z * cb5[19];
	float4 t12 = t6.w * cb5[20];
	float2 t13 = t11.zw + t12.zw;
	float t14 = t13.x + max(min(cb3[5].x / t13.y, 0), -1);
	o.sv_position = float4(t11.xy + t12.xy, lerp(t14, min(t13.y, t14), cb3[5].y), t13.y);
	o.texcoord1 = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	o.texcoord2 = t5.x * cb4[0].xyz + t5.y * cb4[1].xyz + t5.z * cb4[2].xyz + i.position.w * cb4[3].xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _Diffuse_ST;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(_Cutoff.x, 0.0, 0.0, 0.0);


	float4 o;

	int4 r0;
	r0.xy = asint(i.texcoord1.xy * cb0[6].xy + cb0[6].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.w) + -(cb0[8].x));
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
