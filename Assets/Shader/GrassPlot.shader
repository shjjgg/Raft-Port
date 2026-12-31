Shader "GrassPlot"
{
    Properties
{
		_DiffuseGrass ("DiffuseGrass", 2D) = "white" {}
		_MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
		_NormalGrass ("NormalGrass", 2D) = "bump" {}
		_UVRotation ("UVRotation", Float) = 0
		_Dry ("Dry", Range(0, 1)) = 0
		_Wet_Roughness ("Wet_Roughness", Range(0, 1)) = 0.7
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

Texture2D _DiffuseGrass;
Texture2D _MetallicRSmoothnessA;
Texture2D _NormalGrass;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__DiffuseGrass;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__NormalGrass;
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
float4 _Wet_Roughness;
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
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _texcoord_ST;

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
	o.texcoord = i.texcoord.xy * cb0[5].xy + cb0[5].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t2.xzy).y * normalize(t4).x - normalize(t2.xzy).z * normalize(t4).y), normalize(t4).z, i.position.w * cb1[3].x + t0.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t2.xzy).x * normalize(t4).y - normalize(t2.xzy).y * normalize(t4).z), normalize(t4).x, i.position.w * cb1[3].y + t0.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t2.xzy).z * normalize(t4).z - normalize(t2.xzy).x * normalize(t4).x), normalize(t4).y, i.position.w * cb1[3].z + t0.z);
	o.texcoord6 = 0;
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_Wet_Roughness.x, 0.0, 0.0, 0.0);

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
	int3 r10;
	float3 r11;
	int3 r12;
	r0.x = i.texcoord1.w;
	r0.y = i.texcoord2.w;
	r0.z = i.texcoord3.w;
	r1.xyz = asint(-(r0.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = asint(r0.www * asfloat(r1.xyz));
	r1.w = asint(cb5[0].y * 0.0174532924);
	r3.x = sin(asfloat(r1.w));
	r4.x = cos(asfloat(r1.w));
	r3.yz = i.texcoord.xy + float2(-0.5, -0.5);
	r5.x = asint(-(r3.x));
	r5.y = asint(r4.x);
	r5.z = asint(r3.x);
	r4.x = dot(r3.yz, asfloat(r5.yz));
	r4.y = dot(r3.yz, asfloat(r5.xy));
	r3.xy = r4.xy + float2(0.5, 0.5);
	r4.x = _NormalGrass.Sample(sampler__NormalGrass, r3.xy);
	r4.yzw = float3(0, 0, 1);
	r4.x = r4.w * r4.x;
	r4.xy = r4.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r4.xy, r4.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r4.z = sqrt(asfloat(r1.w));
	r5.w = asint(_DiffuseGrass.Sample(sampler__DiffuseGrass, r3.xy).yzwx);
	r5.xyz = asint(float3(0, 0, 1));
	r1.w = (asfloat(r5.x) >= asfloat(r5.y)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r6.xy = asfloat(r5.yx);
	r6.zw = float2(-1, 0.666666687);
	r7.xy = asfloat(r5.xy) + -(r6.xy);
	r7.zw = float2(1, -1);
	r6 = asfloat(r1.w) * r7 + r6;
	r1.w = (asfloat(r5.w) >= r6.x) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.xyz = asint(r6.xyw);
	r6.xyw = asfloat(r5.wyx);
	r6 = -(asfloat(r5)) + r6;
	r5 = asint(asfloat(r1.w) * r6 + asfloat(r5));
	r1.w = asint(min(asfloat(r5.y), asfloat(r5.w)));
	r1.w = asint(-(asfloat(r1.w)) + asfloat(r5.x));
	r2.w = asint(-(asfloat(r5.y)) + asfloat(r5.w));
	r3.z = asfloat(r1.w) * 6 + 0.000000000100000001;
	r2.w = asint(asfloat(r2.w) / r3.z);
	r2.w = asint(asfloat(r2.w) + asfloat(r5.z));
	r3.z = asfloat(r5.x) + 0.000000000100000001;
	r1.w = asint(asfloat(r1.w) / r3.z);
	r3.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = cb5[0].x * 0.5 + -0.5;
	r3.x = r3.y * r3.x + 1;
	r3.x = r3.x * asfloat(r5.x);
	r5.xyz = asint(abs(asfloat(r2.www)) + float3(1, 0.666666687, 0.333333343));
	r5.xyz = asint(frac(asfloat(r5.xyz)));
	r5.xyz = asint(asfloat(r5.xyz) * float3(6, 6, 6) + float3(-3, -3, -3));
	r5.xyz = asint(saturate(abs(asfloat(r5.xyz)) + float3(-1, -1, -1)));
	r5.xyz = asint(asfloat(r5.xyz) + float3(-1, -1, -1));
	r5.xyz = asint(asfloat(r1.www) * asfloat(r5.xyz) + float3(1, 1, 1));
	r5.xyz = asint(r3.xxx * asfloat(r5.xyz));
	r1.w = asint(-(cb5[0].x) + 1);
	r1.w = asint(r3.y * asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) * cb0[4].x + r3.w);
	r2.w = (cb4[0].x == 1) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = (cb4[0].y == 1) ? -1 : 0;
		r3.xyz = i.texcoord2.www * cb4[2].xyz;
		r3.xyz = cb4[1].xyz * i.texcoord1.www + r3.xyz;
		r3.xyz = cb4[3].xyz * i.texcoord3.www + r3.xyz;
		r3.xyz = r3.xyz + cb4[4].xyz;
		r3.xyz = (r2.www != 0) ? r3.xyz : r0.xyz;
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
	r3.x = dot(i.texcoord1.xyz, r4.xyz);
	r3.y = dot(i.texcoord2.xyz, r4.xyz);
	r3.z = dot(i.texcoord3.xyz, r4.xyz);
	r3.w = dot(r3.xyz, r3.xyz);
	r3.w = rsqrt(r3.w);
	r3.xyz = r3.www * r3.xyz;
	r3.w = -(asfloat(r1.w)) + 1;
	r4.x = dot(-(asfloat(r2.xyz)), r3.xyz);
	r4.x = r4.x + r4.x;
	r4.xyz = r3.xyz * -(r4.xxx) + -(asfloat(r2.xyz));
	r6.xyz = asfloat(r2.www) * cb0[2].xyz;
	r2.w = (0 < cb3[2].w) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = asint(dot(r4.xyz, r4.xyz));
		r2.w = asint(rsqrt(asfloat(r2.w)));
		r7.xyz = asfloat(r2.www) * r4.xyz;
		r8 = -(r0.xyz) + cb3[0].xyz;
		r8 = r8.xyz / r7.xyz;
		r9.xyz = -(r0.xyz) + cb3[1].xyz;
		r9.xyz = r9.xyz / r7.xyz;
		r10 = (float3(0, 0, 0) < r7.xyz) ? -1 : 0;
		r8 = (r10.xyz != 0) ? r8.xyz : r9.xyz;
		r2.w = asint(min(r8.y, r8.x));
		r2.w = asint(min(r8.z, asfloat(r2.w)));
		r8 = r0.xyz + -(cb3[2].xyz);
		r7.xyz = r7.xyz * asfloat(r2.www) + r8.xyz;
	} else {
		r7.xyz = r4.xyz;
	}
	r2.w = asint(-(r3.w) * 0.699999988 + 1.70000005);
	r2.w = asint(asfloat(r2.w) * r3.w);
	r2.w = asint(asfloat(r2.w) * 6);
	r7.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r7.xyz, asfloat(r2.w));
	r7.yzw = float3(0, 0, 1);
	r4.w = r7.w + -1;
	r4.w = cb3[3].w * r4.w + 1;
	r4.w = log2(r4.w);
	r4.w = r4.w * cb3[3].y;
	r4.w = exp2(r4.w);
	r4.w = r4.w * cb3[3].x;
	r8 = r7.xyz * r4.www;
	r5.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r5.w != 0) {
		r5.w = (0 < cb3[6].w) ? -1 : 0;
		if (r5.w != 0) {
			r5.w = asint(dot(r4.xyz, r4.xyz));
			r5.w = asint(rsqrt(asfloat(r5.w)));
			r9.xyz = r4.xyz * asfloat(r5.www);
			r10 = asint(-(r0.xyz) + cb3[4].xyz);
			r10 = asint(asfloat(r10.xyz) / r9.xyz);
			r11 = -(r0.xyz) + cb3[5].xyz;
			r11 = r11.xyz / r9.xyz;
			r12 = (float3(0, 0, 0) < r9.xyz) ? -1 : 0;
			r10 = (r12.xyz != 0) ? r10.xyz : asint(r11.xyz);
			r5.w = asint(min(asfloat(r10.y), asfloat(r10.x)));
			r5.w = asint(min(asfloat(r10.z), asfloat(r5.w)));
			r0.xyz = r0.xyz + -(cb3[6].xyz);
			r4.xyz = r9.xyz * asfloat(r5.www) + r0.xyz;
		}
		r9.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r4.xyz, asfloat(r2.w));
		r9.yzw = float3(0, 0, 1);
		r0.x = r9.w + -1;
		r0.x = cb3[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb3[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb3[7].x;
		r0.xyz = r9.xyz * r0.xxx;
		r4.xyz = r4.www * r7.xyz + -(r0.xyz);
		r8 = cb3[1].www * r4.xyz + r0.xyz;
	}
	r0.xyz = asfloat(r5.xyz) * float3(0.959999979, 0.959999979, 0.959999979);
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
	r1.y = asint(dot(asfloat(r1.yy), r3.ww));
	r1.y = asint(asfloat(r1.y) + -0.5);
	r1.z = asint(-(asfloat(r2.x)) + 1);
	r2.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.z) * asfloat(r2.z));
	r1.z = asint(asfloat(r1.y) * asfloat(r1.z) + 1);
	r2.z = asint(-(abs(r0.w)) + 1);
	r2.w = asint(asfloat(r2.z) * asfloat(r2.z));
	r2.w = asint(asfloat(r2.w) * asfloat(r2.w));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.w));
	r1.y = asint(asfloat(r1.y) * asfloat(r2.z) + 1);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r1.y = asint(asfloat(r2.x) * asfloat(r1.y));
	r1.z = asint(r3.w * r3.w);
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
	r1.w = asint(saturate(asfloat(r1.w) + 0.0400000215));
	r2.xyw = asint(asfloat(r1.yyy) * r6.xyz);
	r3.xyz = r6.xyz * r0.www;
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r0.w = r0.w * 0.959999979 + 0.0399999991;
	r3.xyz = r0.www * r3.xyz;
	r0.xyz = r0.xyz * asfloat(r2.xyw) + r3.xyz;
	r1.xyz = asint(r8.xyz * asfloat(r1.zzz));
	r0.w = asfloat(r1.w) + -0.0399999991;
	r0.w = asfloat(r2.z) * r0.w + 0.0399999991;
	o.xyz = asfloat(r1.xyz) * r0.www + r0.xyz;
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

Texture2D _DiffuseGrass;
Texture2D _LightTexture0;
Texture2D _MetallicRSmoothnessA;
Texture2D _NormalGrass;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__DiffuseGrass;
SamplerState sampler__LightTexture0;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__NormalGrass;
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
float4 _Wet_Roughness;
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
float4 _Dry;
float4 _UVRotation;

VS_OUT vert(VS_IN i)
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = _texcoord_ST;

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
	o.texcoord = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	o.texcoord1 = float3(normalize(t0.xzy).x, t4 * (normalize(t0.xzy).y * normalize(t5).x - normalize(t0.xzy).z * normalize(t5).y), normalize(t5).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t4 * (normalize(t0.xzy).x * normalize(t5).y - normalize(t0.xzy).y * normalize(t5).z), normalize(t5).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t4 * (normalize(t0.xzy).z * normalize(t5).z - normalize(t0.xzy).x * normalize(t5).x), normalize(t5).y);
	o.texcoord4 = i.position.w * cb1[3].xyz + t1.xyz;
	o.texcoord5 = t3.x * cb0[4].xyz + t3.y * cb0[5].xyz + t3.z * cb0[6].xyz + t3.w * cb0[7].xyz;
	o.texcoord6 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(_Wet_Roughness.x, 0.0, 0.0, 0.0);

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

float4 cb4[1];
cb4[0] = float4(_Dry.x, _UVRotation.x, 0.0, 0.0);


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	float4 r5;
	float4 r6;
	float4 r7;
	r0.xyz = -(i.texcoord4.xyz) + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xyz = asint(-(i.texcoord4.xyz) + cb1[4].xyz);
	r1.w = asint(dot(asfloat(r2.xyz), asfloat(r2.xyz)));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asint(asfloat(r1.www) * asfloat(r2.xyz));
	r1.w = asint(cb4[0].y * 0.0174532924);
	r3.x = sin(asfloat(r1.w));
	r4.x = cos(asfloat(r1.w));
	r3.yz = i.texcoord.xy + float2(-0.5, -0.5);
	r5.x = -(r3.x);
	r5.y = r4.x;
	r5.z = r3.x;
	r4.x = dot(r3.yz, r5.yz);
	r4.y = dot(r3.yz, r5.xy);
	r3.xy = r4.xy + float2(0.5, 0.5);
	r4.x = _NormalGrass.Sample(sampler__NormalGrass, r3.xy);
	r4.yzw = float3(0, 0, 1);
	r4.x = r4.w * r4.x;
	r4.xy = r4.xy * float2(2, 2) + float2(-1, -1);
	r1.w = asint(dot(r4.xy, r4.xy));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r4.z = sqrt(asfloat(r1.w));
	r5.w = _DiffuseGrass.Sample(sampler__DiffuseGrass, r3.xy).yzwx;
	r5.xyz = float3(0, 0, 1);
	r1.w = (r5.x >= r5.y) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r6.xy = r5.yx;
	r6.zw = float2(-1, 0.666666687);
	r7.xy = r5.xy + -(r6.xy);
	r7.zw = float2(1, -1);
	r6 = asfloat(r1.w) * r7 + r6;
	r1.w = (r5.w >= r6.x) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.xyz = r6.xyw;
	r6.xyw = r5.wyx;
	r6 = -(r5) + r6;
	r5 = asfloat(r1.w) * r6 + r5;
	r1.w = asint(min(r5.y, r5.w));
	r1.w = asint(-(asfloat(r1.w)) + r5.x);
	r2.w = asint(-(r5.y) + r5.w);
	r3.z = asfloat(r1.w) * 6 + 0.000000000100000001;
	r2.w = asint(asfloat(r2.w) / r3.z);
	r2.w = asint(asfloat(r2.w) + r5.z);
	r3.z = r5.x + 0.000000000100000001;
	r1.w = asint(asfloat(r1.w) / r3.z);
	r3.x = _MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = cb4[0].x * 0.5 + -0.5;
	r3.x = r3.y * r3.x + 1;
	r3.x = r3.x * r5.x;
	r5.xyz = abs(asfloat(r2.www)) + float3(1, 0.666666687, 0.333333343);
	r5.xyz = frac(r5.xyz);
	r5.xyz = r5.xyz * float3(6, 6, 6) + float3(-3, -3, -3);
	r5.xyz = saturate(abs(r5.xyz) + float3(-1, -1, -1));
	r5.xyz = r5.xyz + float3(-1, -1, -1);
	r5.xyz = asfloat(r1.www) * r5.xyz + float3(1, 1, 1);
	r5.xyz = r3.xxx * r5.xyz;
	r1.w = asint(-(cb4[0].x) + 1);
	r1.w = asint(r3.y * asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) * cb0[8].x + r3.w);
	r3.xyz = i.texcoord4.yyy * cb0[5].xyz;
	r3.xyz = cb0[4].xyz * i.texcoord4.xxx + r3.xyz;
	r3.xyz = cb0[6].xyz * i.texcoord4.zzz + r3.xyz;
	r3.xyz = r3.xyz + cb0[7].xyz;
	r2.w = (cb3[0].x == 1) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = (cb3[0].y == 1) ? -1 : 0;
		r6.xyz = i.texcoord4.yyy * cb3[2].xyz;
		r6.xyz = cb3[1].xyz * i.texcoord4.xxx + r6.xyz;
		r6.xyz = cb3[3].xyz * i.texcoord4.zzz + r6.xyz;
		r6.xyz = r6.xyz + cb3[4].xyz;
		r6.xyz = (r2.www != 0) ? r6.xyz : i.texcoord4.xyz;
		r6.xyz = r6.xyz + -(cb3[6].xyz);
		r6.yzw = r6.xyz * cb3[5].xyz;
		r2.w = asint(r6.y * 0.25 + 0.75);
		r3.w = cb3[0].z * 0.5 + 0.75;
		r6.x = max(asfloat(r2.w), r3.w);
		r6.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r6.xzw);
		r6.yzw = float3(0, 0, 1);
	} else {
		r6 = float4(1, 1, 1, 1);
	}
	r2.w = asint(saturate(dot(r6, cb2[46])));
	r3.x = dot(r3.xyz, r3.xyz);
	r3.x = _LightTexture0.Sample(sampler__LightTexture0, r3.xx);
	r3.yzw = float3(0, 0, 1);
	r2.w = asint(asfloat(r2.w) * r3.x);
	r3.x = dot(i.texcoord1.xyz, r4.xyz);
	r3.y = dot(i.texcoord2.xyz, r4.xyz);
	r3.z = dot(i.texcoord3.xyz, r4.xyz);
	r3.w = dot(r3.xyz, r3.xyz);
	r3.w = rsqrt(r3.w);
	r3.xyz = r3.www * r3.xyz;
	r4.xyz = asfloat(r2.www) * cb0[2].xyz;
	r5.xyz = r5.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r0.xyz = r0.xyz * r0.www + asfloat(r2.xyz);
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r3.xyz, asfloat(r2.xyz));
	r2.x = asint(saturate(dot(r3.xyz, asfloat(r1.xyz))));
	r2.y = asint(saturate(dot(r3.xyz, r0.xyz)));
	r0.x = saturate(dot(asfloat(r1.xyz), r0.xyz));
	r0.y = r0.x * r0.x;
	r0.y = dot(r0.yy, asfloat(r1.ww));
	r0.y = r0.y + -0.5;
	r0.z = -(asfloat(r2.x)) + 1;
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
	r0.z = asfloat(r1.w) * asfloat(r1.w);
	r0.z = max(r0.z, 0.00200000009);
	r1.x = asint(-(r0.z) + 1);
	r1.y = asint(abs(r0.w) * asfloat(r1.x) + r0.z);
	r1.x = asint(asfloat(r2.x) * asfloat(r1.x) + r0.z);
	r0.w = abs(r0.w) * asfloat(r1.x);
	r0.w = asfloat(r2.x) * asfloat(r1.y) + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r0.z = r0.z * r0.z;
	r1.x = asint(asfloat(r2.y) * r0.z + -(asfloat(r2.y)));
	r1.x = asint(asfloat(r1.x) * asfloat(r2.y) + 1);
	r0.z = r0.z * 0.318309873;
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x) + 0.000000100000001);
	r0.z = r0.z / asfloat(r1.x);
	r0.z = r0.z * r0.w;
	r0.z = r0.z * 3.14159274;
	r0.yz = asfloat(r2.xx) * r0.yz;
	r0.z = max(r0.z, 0);
	r1.xyz = asint(r0.yyy * r4.xyz);
	r0.yzw = r4.xyz * r0.zzz;
	r0.x = -(r0.x) + 1;
	r1.w = asint(r0.x * r0.x);
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = r0.x * asfloat(r1.w);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	o.xyz = r5.xyz * asfloat(r1.xyz) + r0.xyz;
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

Texture2D _DiffuseGrass;
Texture2D _MetallicRSmoothnessA;
Texture2D _NormalGrass;

SamplerState sampler__DiffuseGrass;
SamplerState sampler__MetallicRSmoothnessA;
SamplerState sampler__NormalGrass;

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
float4 _Wet_Roughness;
float4 _Dry;
float4 _UVRotation;

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = _texcoord_ST;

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
	o.texcoord = i.texcoord.xy * cb0[5].xy + cb0[5].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t2.xzy).y * normalize(t4).x - normalize(t2.xzy).z * normalize(t4).y), normalize(t4).z, i.position.w * cb1[3].x + t0.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t2.xzy).x * normalize(t4).y - normalize(t2.xzy).y * normalize(t4).z), normalize(t4).x, i.position.w * cb1[3].y + t0.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t2.xzy).z * normalize(t4).z - normalize(t2.xzy).x * normalize(t4).x), normalize(t4).y, i.position.w * cb1[3].z + t0.z);
	o.texcoord5 = 0;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_Wet_Roughness.x, 0.0, 0.0, 0.0);

float4 cb1[1];
cb1[0] = float4(_Dry.x, _UVRotation.x, 0.0, 0.0);


	PS_OUT o;

	float4 r0;
	int4 r1;
	int4 r2;
	float4 r3;
	float3 r4;
	r0.zw = float2(-1, 0.666666687);
	r1.zw = int2(1065353216, -1082130432);
	r2.x = asint(cb1[0].y * 0.0174532924);
	float angle0 = asfloat(r2.x);
	r2.x = asint(sin(angle0));
	r3.x = cos(angle0);
	r4.z = asfloat(r2.x);
	r2.yz = asint(i.texcoord.xy + float2(-0.5, -0.5));
	r4.y = r3.x;
	r4.x = asfloat(asint(-(asfloat(r2.x))));
	r3.y = dot(asfloat(r2.yz), r4.xy);
	r3.x = dot(asfloat(r2.yz), r4.yz);
	r2.xy = asint(r3.xy + float2(0.5, 0.5));
	r3.w = _DiffuseGrass.Sample(sampler__DiffuseGrass, asfloat(r2.xy)).yzwx;
	r3.xyz = float3(0, 0, 1);
	r2.z = (r3.x >= r3.y) ? -1 : 0;
	r2.z = r2.z & 1065353216;
	r0.xy = r3.yx;
	r1.xy = asint(-(r0.xy) + r3.xy);
	r0 = asfloat(r2.z) * asfloat(r1) + r0;
	r1.x = (r3.w >= r0.x) ? -1 : 0;
	r1.x = r1.x & 1065353216;
	r3.xyz = r0.xyw;
	r0.xyw = r3.wyx;
	r0 = -(r3) + r0;
	r0 = asfloat(r1.x) * r0 + r3;
	r1.x = asint(min(r0.y, r0.w));
	r1.x = asint(r0.x + -(asfloat(r1.x)));
	r1.y = asint(asfloat(r1.x) * 6 + 0.000000000100000001);
	r0.y = -(r0.y) + r0.w;
	r0.y = r0.y / asfloat(r1.y);
	r0.y = r0.y + r0.z;
	r0.yzw = abs(r0.yyy) + float3(1, 0.666666687, 0.333333343);
	r0.yzw = frac(r0.yzw);
	r0.yzw = r0.yzw * float3(6, 6, 6) + float3(-3, -3, -3);
	r0.yzw = saturate(abs(r0.yzw) + float3(-1, -1, -1));
	r0.yzw = r0.yzw + float3(-1, -1, -1);
	r1.y = asint(r0.x + 0.000000000100000001);
	r1.x = asint(asfloat(r1.x) / asfloat(r1.y));
	r0.yzw = asfloat(r1.xxx) * r0.yzw + float3(1, 1, 1);
	r1.x = asint(_MetallicRSmoothnessA.Sample(sampler__MetallicRSmoothnessA, asfloat(r2.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r2.x = asint(_NormalGrass.Sample(sampler__NormalGrass, asfloat(r2.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r1.x = asint(cb1[0].x * 0.5 + -0.5);
	r1.x = asint(asfloat(r1.y) * asfloat(r1.x) + 1);
	r0.x = r0.x * asfloat(r1.x);
	r0.xyz = r0.yzw * r0.xxx;
	o.sv_target.xyz = r0.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	o.sv_target.w = 1;
	r0.x = -(cb1[0].x) + 1;
	r0.x = asfloat(r1.y) * r0.x;
	o.sv_target1.w = r0.x * cb0[4].x + asfloat(r1.w);
	o.sv_target1.xyz = float3(0.0399999991, 0.0399999991, 0.0399999991);
	r2.x = asint(asfloat(r2.w) * asfloat(r2.x));
	r0.xy = asfloat(r2.xy) * float2(2, 2) + float2(-1, -1);
	r0.w = dot(r0.xy, r0.xy);
	r0.w = min(r0.w, 1);
	r0.w = -(r0.w) + 1;
	r0.z = sqrt(r0.w);
	r1.x = asint(dot(i.texcoord1.xyz, r0.xyz));
	r1.y = asint(dot(i.texcoord2.xyz, r0.xyz));
	r1.z = asint(dot(i.texcoord3.xyz, r0.xyz));
	r0.x = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.x = rsqrt(r0.x);
	r0.xyz = r0.xxx * asfloat(r1.xyz);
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
	float3 normal : NORMAL;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord1 : TEXCOORD1;
};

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

VS_OUT vert(VS_IN i)
{
float4 cb0[1];
cb0[0] = _WorldSpaceLightPos0;

float4 cb1[6];
cb1[0] = unity_ShadowSplitSpheres[0];
cb1[1] = unity_ShadowSplitSpheres[1];
cb1[2] = unity_ShadowSplitSpheres[2];
cb1[3] = unity_ShadowSplitSpheres[3];
cb1[4] = unity_ShadowSplitSqRadii;
cb1[5] = unity_LightShadowBias;

float4 cb2[7];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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

	float4 t0 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2] + i.position.w * cb2[3];
	float t1 = dot(i.normal, cb2[4].xyz);
	float t2 = dot(i.normal, cb2[5].xyz);
	float t3 = dot(i.normal, cb2[6].xyz);
	float3 t4 = normalize(float3(t1, t2, t3));
	float3 t5 = cb0[0].xyz - t0.xyz * cb0[0].w;
	float t6 = dot(t4, normalize(t5));
	float t7 = sqrt(1 - t6 * t6) * cb1[5].z;
	float3 t8 = cb1[5].z != 0 ? t0.xyz - t7 * t4 : t0.xyz;
	float4 t9 = t8.x * cb3[17] + t8.y * cb3[18] + t8.z * cb3[19];
	float4 t10 = t0.w * cb3[20];
	float2 t11 = t9.zw + t10.zw;
	float t12 = t11.x + max(min(cb1[5].x / t11.y, 0), -1);
	o.sv_position = float4(t9.xy + t10.xy, lerp(t12, min(t11.y, t12), cb1[5].y), t11.y);
	o.texcoord1 = i.position.x * cb2[0].xyz + i.position.y * cb2[1].xyz + i.position.z * cb2[2].xyz + i.position.w * cb2[3].xyz;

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
