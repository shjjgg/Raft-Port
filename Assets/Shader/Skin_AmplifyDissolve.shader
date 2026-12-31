Shader "Skin_AmplifyDissolve"
{
    Properties
{
		_Diffuse ("Diffuse", 2D) = "white" {}
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Smoothness ("Smoothness", 2D) = "white" {}
		_Metallic ("Metallic", 2D) = "black" {}
		_Smoothness_Multiply ("Smoothness_Multiply", Range(1, 2)) = 1
		_Normal ("Normal", 2D) = "bump" {}
		_SSS_Mask ("SSS_Mask", 2D) = "white" {}
		_SSS_Power ("SSS_Power", Range(0, 1)) = 1
		_SSS_Sharpness ("SSS_Sharpness", Range(0, 5)) = 1
		_Value ("Value", Range(1, 2)) = 1
		_Saturation ("Saturation", Range(1, 2)) = 1
		_Dither ("Dither", Float) = 1
		_Dissolve ("Dissolve", Range(0, 1)) = 1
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
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
};

Texture2D _Diffuse;
Texture2D _Metallic;
Texture2D _Normal;
Texture2D _SSS_Mask;
Texture2D _Smoothness;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__Metallic;
SamplerState sampler__Normal;
SamplerState sampler__SSS_Mask;
SamplerState sampler__Smoothness;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _texcoord_ST;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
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
float4 _Dither;
float4 _Dissolve;
float4 _Diffuse_ST;
float4 _Normal_ST;
float4 _Metallic_ST;
float4 _Smoothness_ST;
float4 _Smoothness_Multiply;
float4 _Saturation;
float4 _Value;
float4 _SSS_Sharpness;
float4 _SSS_Power;
float4 _SSS_Mask_ST;
float4 _Cutoff;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_ProbePosition;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;

static const float4 icb[16] =
{
	float4(1, 0, 0, 0),
	float4(9, 0, 0, 0),
	float4(3, 0, 0, 0),
	float4(11, 0, 0, 0),
	float4(13, 0, 0, 0),
	float4(5, 0, 0, 0),
	float4(15, 0, 0, 0),
	float4(7, 0, 0, 0),
	float4(4, 0, 0, 0),
	float4(12, 0, 0, 0),
	float4(2, 0, 0, 0),
	float4(10, 0, 0, 0),
	float4(16, 0, 0, 0),
	float4(8, 0, 0, 0),
	float4(14, 0, 0, 0),
	float4(6, 0, 0, 0),
};

VS_OUT vert(VS_IN i)
{
float4 cb0[14];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = _texcoord_ST;

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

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


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float4 t1 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2];
	float4 t2 = t1 + cb2[3];
	float t3 = i.tangent.w * cb2[9].w;
	float4 t4 = t2.x * cb3[17] + t2.y * cb3[18] + t2.z * cb3[19];
	float t5 = 0.5 * (t2.w * cb3[20].w + t4.w);
	float3 t6 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t2.w * cb3[20] + t4;
	o.texcoord = i.texcoord.xy * cb0[13].xy + cb0[13].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t3 * (normalize(t0.xzy).y * normalize(t6).x - normalize(t0.xzy).z * normalize(t6).y), normalize(t6).z, i.position.w * cb2[3].x + t1.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t3 * (normalize(t0.xzy).x * normalize(t6).y - normalize(t0.xzy).y * normalize(t6).z), normalize(t6).x, i.position.w * cb2[3].y + t1.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t3 * (normalize(t0.xzy).z * normalize(t6).z - normalize(t0.xzy).x * normalize(t6).x), normalize(t6).y, i.position.w * cb2[3].z + t1.z);
	o.texcoord4 = float4(0.5 * (t2.w * cb3[20].x + t4.x) + t5, 0.5 * (t2.w * cb3[20].y + t4.y) * cb1[5].x + t5, t2.w * cb3[20].zw + t4.zw);
	o.texcoord7 = 0;
	o.texcoord8 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[13];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_Dither.x, _Dissolve.x, 0.0, 0.0);
cb0[5] = _Diffuse_ST;
cb0[6] = _Normal_ST;
cb0[7] = _Metallic_ST;
cb0[8] = _Smoothness_ST;
cb0[9] = float4(_Smoothness_Multiply.x, _Saturation.x, _Value.x, _SSS_Sharpness.x);
cb0[10] = float4(_SSS_Power.x, 0.0, 0.0, 0.0);
cb0[11] = _SSS_Mask_ST;
cb0[12] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

float4 cb1[7];
cb1[0] = unity_SpecCube0_BoxMax;
cb1[1] = unity_SpecCube0_BoxMin;
cb1[2] = unity_SpecCube0_ProbePosition;
cb1[3] = unity_SpecCube0_HDR;
cb1[4] = unity_SpecCube1_BoxMax;
cb1[5] = unity_SpecCube1_BoxMin;
cb1[6] = unity_SpecCube1_ProbePosition;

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

	int4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	float4 r4;
	int4 r5;
	float4 r6;
	float4 r7;
	int4 r8;
	float3 r9;
	float4 r10;
	int3 r11;
	float3 r12;
	int3 r13;
	r0.x = asint(i.texcoord1.w);
	r0.y = asint(i.texcoord2.w);
	r0.z = asint(i.texcoord3.w);
	r1.xyz = asint(-(asfloat(r0.xyz)) + cb1[4].xyz);
	r0.w = asint(dot(asfloat(r1.xyz), asfloat(r1.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r2.xyz = asint(asfloat(r0.www) * asfloat(r1.xyz));
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r3.xyz = asint(i.texcoord2.www * cb4[2].xyz);
		r3.xyz = asint(cb4[1].xyz * i.texcoord1.www + asfloat(r3.xyz));
		r3.xyz = asint(cb4[3].xyz * i.texcoord3.www + asfloat(r3.xyz));
		r3.xyz = asint(asfloat(r3.xyz) + cb4[4].xyz);
		r3.xyz = (r1.www != 0) ? r3.xyz : r0.xyz;
		r3.xyz = asint(asfloat(r3.xyz) + -(cb4[6].xyz));
		r3.yzw = asint(asfloat(r3.xyz) * cb4[5].xyz);
		r1.w = asint(asfloat(r3.y) * 0.25 + 0.75);
		r2.w = asint(cb4[0].z * 0.5 + 0.75);
		r3.x = asint(max(asfloat(r1.w), asfloat(r2.w)));
		r3.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r3.xzw)));
		r3.yzw = asint(float3(0, 0, 1));
	} else {
		r3 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r1.w = asint(saturate(dot(asfloat(r3), cb2[46])));
	r2.w = (cb0[2].w == 0) ? -1 : 0;
	r3.xy = asint(i.texcoord4.xy / i.texcoord4.ww);
	r3.xy = asint(asfloat(r3.xy) * cb1[6].xy);
	r3.xy = asint(asfloat(r3.xy) * float2(0.25, 0.25));
	r3.zw = (asfloat(r3.xy) >= -(asfloat(r3.xy))) ? -1 : 0;
	r3.xy = asint(frac(abs(asfloat(r3.xy))));
	r3.xy = (r3.zw != 0) ? r3.xy : asint(-(asfloat(r3.xy)));
	r3.xy = asint(asfloat(r3.xy) * float2(4, 4));
	r3.xy = (uint2)asfloat(r3.xy);
	r3.y = r3.y << 2;
	r3.x = r3.x + r3.y;
	r3.x = asint(0.0625 * icb[r3.x].x);
	r4.x = i.texcoord1.w * cb0[4].x;
	r4.y = i.texcoord3.w * cb0[4].x;
	r3.y = asint(dot(r4.xy, float2(0.366025418, 0.366025418)));
	r3.yz = asint(asfloat(r3.yy) + r4.xy);
	r3.yz = asint(floor(asfloat(r3.yz)));
	r4.xy = -(asfloat(r3.yz)) + r4.xy;
	r3.w = asint(dot(asfloat(r3.yz), float2(0.211324871, 0.211324871)));
	r4.xy = asfloat(r3.ww) + r4.xy;
	r3.w = (r4.y < r4.x) ? -1 : 0;
	r5 = asint(r4.xyxy + float4(0.211324871, 0.211324871, -0.577350259, -0.577350259));
	r6 = (r3.w != 0) ? float4(0, 1, -1, 0) : float4(1, 0, 0, -1);
	r5.xy = asint(asfloat(r5.xy) + r6.zw);
	r4.zw = asfloat(r3.yz) * float2(0.00346020772, 0.00346020772);
	r4.zw = floor(r4.zw);
	r3.yz = asint(-(r4.zw) * float2(289, 289) + asfloat(r3.yz));
	r7.xz = float2(0, 1);
	r7.y = r6.x;
	r7.xyz = asfloat(r3.zzz) + r7.xyz;
	r8.xyz = asint(r7.xyz * float3(34, 34, 34) + float3(1, 1, 1));
	r7.xyz = r7.xyz * asfloat(r8.xyz);
	r8.xyz = asint(r7.xyz * float3(0.00346020772, 0.00346020772, 0.00346020772));
	r8.xyz = asint(floor(asfloat(r8.xyz)));
	r7.xyz = -(asfloat(r8.xyz)) * float3(289, 289, 289) + r7.xyz;
	r3.yzw = asint(asfloat(r3.yyy) + r7.xyz);
	r6.xz = float2(0, 1);
	r3.yzw = asint(asfloat(r3.yzw) + r6.xyz);
	r6.xyz = asfloat(r3.yzw) * float3(34, 34, 34) + float3(1, 1, 1);
	r3.yzw = asint(asfloat(r3.yzw) * r6.xyz);
	r6.xyz = asfloat(r3.yzw) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r6.xyz = floor(r6.xyz);
	r3.yzw = asint(-(r6.xyz) * float3(289, 289, 289) + asfloat(r3.yzw));
	r6.x = dot(r4.xy, r4.xy);
	r6.y = dot(asfloat(r5.xy), asfloat(r5.xy));
	r6.z = dot(asfloat(r5.zw), asfloat(r5.zw));
	r6.xyz = -(r6.xyz) + float3(0.5, 0.5, 0.5);
	r6.xyz = max(r6.xyz, float3(0, 0, 0));
	r6.xyz = r6.xyz * r6.xyz;
	r6.xyz = r6.xyz * r6.xyz;
	r3.yzw = asint(asfloat(r3.yzw) * float3(0.0243902430, 0.0243902430, 0.0243902430));
	r3.yzw = asint(frac(asfloat(r3.yzw)));
	r7.xyz = asfloat(r3.yzw) * float3(2, 2, 2) + float3(-1, -1, -1);
	r8.xyz = asint(abs(r7.xyz) + float3(-0.5, -0.5, -0.5));
	r3.yzw = asint(asfloat(r3.yzw) * float3(2, 2, 2) + float3(-0.5, -0.5, -0.5));
	r3.yzw = asint(floor(asfloat(r3.yzw)));
	r3.yzw = asint(-(asfloat(r3.yzw)) + r7.xyz);
	r7.xyz = asfloat(r8.xyz) * asfloat(r8.xyz);
	r7.xyz = asfloat(r3.yzw) * asfloat(r3.yzw) + r7.xyz;
	r7.xyz = -(r7.xyz) * float3(0.853734732, 0.853734732, 0.853734732) + float3(1.79284286, 1.79284286, 1.79284286);
	r6.xyz = r6.xyz * r7.xyz;
	r4.y = r4.y * asfloat(r8.x);
	r4.x = asfloat(r3.y) * r4.x + r4.y;
	r5.yw = asint(asfloat(r5.yw) * asfloat(r8.yz));
	r4.yz = asfloat(r3.zw) * asfloat(r5.xz) + asfloat(r5.yw);
	r3.y = asint(dot(r6.xyz, r4.xyz));
	r3.y = asint(saturate(asfloat(r3.y) * 130));
	r3.y = asint(cb0[4].y * 2 + asfloat(r3.y));
	r3.y = asint(asfloat(r3.y) + -1);
	r3.x = (asfloat(r3.y) >= asfloat(r3.x)) ? -1 : 0;
	r3.x = r3.x & 1065353216;
	r3.yz = asint(i.texcoord.xy * cb0[5].xy + cb0[5].zw);
	r4.x = _Diffuse.Sample(sampler__Diffuse, asfloat(r3.yz));
	r4.yzw = float3(0, 0, 1);
	r3.yz = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r5.x = asint(_Normal.Sample(sampler__Normal, asfloat(r3.yz)));
	r5.yzw = asint(float3(0, 0, 1));
	r5.x = asint(asfloat(r5.w) * asfloat(r5.x));
	r5.xy = asint(asfloat(r5.xy) * float2(2, 2) + float2(-1, -1));
	r3.y = asint(dot(asfloat(r5.xy), asfloat(r5.xy)));
	r3.y = asint(min(asfloat(r3.y), 1));
	r3.y = asint(-(asfloat(r3.y)) + 1);
	r5.z = asint(sqrt(asfloat(r3.y)));
	r6.x = dot(i.texcoord1.xyz, asfloat(r5.xyz));
	r6.y = dot(i.texcoord2.xyz, asfloat(r5.xyz));
	r6.z = dot(i.texcoord3.xyz, asfloat(r5.xyz));
	r3.yz = asint(i.texcoord.xy * cb0[7].xy + cb0[7].zw);
	r5.x = asint(_Metallic.Sample(sampler__Metallic, asfloat(r3.yz)));
	r5.yzw = asint(float3(0, 0, 1));
	r3.yz = asint(i.texcoord.xy * cb0[8].xy + cb0[8].zw);
	r7.x = _Smoothness.Sample(sampler__Smoothness, asfloat(r3.yz));
	r7.yzw = float3(0, 0, 1);
	r3.y = asint(-(r7.x) * cb0[9].x + 1);
	r3.z = asint(dot(-(asfloat(r2.xyz)), r6.xyz));
	r3.z = asint(asfloat(r3.z) + asfloat(r3.z));
	r5.yzw = asint(r6.xyz * -(asfloat(r3.zzz)) + -(asfloat(r2.xyz)));
	r7.yzw = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(asfloat(r5.yzw), asfloat(r5.yzw)));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r8.xyz = asint(asfloat(r1.www) * asfloat(r5.yzw));
		r9 = -(asfloat(r0.xyz)) + cb3[0].xyz;
		r9 = r9.xyz / asfloat(r8.xyz);
		r10.xyz = -(asfloat(r0.xyz)) + cb3[1].xyz;
		r10.xyz = r10.xyz / asfloat(r8.xyz);
		r11 = (float3(0, 0, 0) < asfloat(r8.xyz)) ? -1 : 0;
		r9 = (r11.xyz != 0) ? r9.xyz : r10.xyz;
		r1.w = asint(min(r9.y, r9.x));
		r1.w = asint(min(r9.z, asfloat(r1.w)));
		r9 = asfloat(r0.xyz) + -(cb3[2].xyz);
		r8.xyz = asint(asfloat(r8.xyz) * asfloat(r1.www) + r9.xyz);
	} else {
		r8.xyz = r5.yzw;
	}
	r1.w = asint(-(asfloat(r3.y)) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * asfloat(r3.y));
	r1.w = asint(asfloat(r1.w) * 6);
	r8.x = asint(unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, asfloat(r8.xyz), asfloat(r1.w)));
	r8.yzw = asint(float3(0, 0, 1));
	r3.z = asint(asfloat(r8.w) + -1);
	r3.z = asint(cb3[3].w * asfloat(r3.z) + 1);
	r3.z = asint(log2(asfloat(r3.z)));
	r3.z = asint(asfloat(r3.z) * cb3[3].y);
	r3.z = asint(exp2(asfloat(r3.z)));
	r3.z = asint(asfloat(r3.z) * cb3[3].x);
	r9 = asfloat(r8.xyz) * asfloat(r3.zzz);
	r3.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r3.w != 0) {
		r3.w = (0 < cb3[6].w) ? -1 : 0;
		if (r3.w != 0) {
			r3.w = asint(dot(asfloat(r5.yzw), asfloat(r5.yzw)));
			r3.w = asint(rsqrt(asfloat(r3.w)));
			r10.xyz = asfloat(r3.www) * asfloat(r5.yzw);
			r11 = asint(-(asfloat(r0.xyz)) + cb3[4].xyz);
			r11 = asint(asfloat(r11.xyz) / r10.xyz);
			r12 = -(asfloat(r0.xyz)) + cb3[5].xyz;
			r12 = r12.xyz / r10.xyz;
			r13 = (float3(0, 0, 0) < r10.xyz) ? -1 : 0;
			r11 = (r13.xyz != 0) ? r11.xyz : asint(r12.xyz);
			r3.w = asint(min(asfloat(r11.y), asfloat(r11.x)));
			r3.w = asint(min(asfloat(r11.z), asfloat(r3.w)));
			r0.xyz = asint(asfloat(r0.xyz) + -(cb3[6].xyz));
			r5.yzw = asint(r10.xyz * asfloat(r3.www) + asfloat(r0.xyz));
		}
		r10.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, asfloat(r5.yzw), asfloat(r1.w));
		r10.yzw = float3(0, 0, 1);
		r0.x = asint(r10.w + -1);
		r0.x = asint(cb3[7].w * asfloat(r0.x) + 1);
		r0.x = asint(log2(asfloat(r0.x)));
		r0.x = asint(asfloat(r0.x) * cb3[7].y);
		r0.x = asint(exp2(asfloat(r0.x)));
		r0.x = asint(asfloat(r0.x) * cb3[7].x);
		r0.xyz = asint(r10.xyz * asfloat(r0.xxx));
		r5.yzw = asint(asfloat(r3.zzz) * asfloat(r8.xyz) + -(asfloat(r0.xyz)));
		r9 = cb3[1].www * asfloat(r5.yzw) + asfloat(r0.xyz);
	}
	r0.x = asint(dot(r6.xyz, r6.xyz));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r0.xyz = asint(asfloat(r0.xxx) * r6.xyz);
	r5.yzw = asint(r4.xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991));
	r5.yzw = asint(asfloat(r5.xxx) * asfloat(r5.yzw) + float3(0.0399999991, 0.0399999991, 0.0399999991));
	r1.w = asint(-(asfloat(r5.x)) * 0.959999979 + 0.959999979);
	r4.xyz = asfloat(r1.www) * r4.xyz;
	r1.xyz = asint(asfloat(r1.xyz) * asfloat(r0.www) + cb2[0].xyz);
	r0.w = asint(dot(asfloat(r1.xyz), asfloat(r1.xyz)));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r1.xyz = asint(asfloat(r0.www) * asfloat(r1.xyz));
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r2.xyz)));
	r2.x = asint(saturate(dot(asfloat(r0.xyz), cb2[0].xyz)));
	r0.x = asint(saturate(dot(asfloat(r0.xyz), asfloat(r1.xyz))));
	r0.y = asint(saturate(dot(cb2[0].xyz, asfloat(r1.xyz))));
	r0.z = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.z = asint(dot(asfloat(r0.zz), asfloat(r3.yy)));
	r0.z = asint(asfloat(r0.z) + -0.5);
	r1.x = asint(-(asfloat(r2.x)) + 1);
	r1.y = asint(asfloat(r1.x) * asfloat(r1.x));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.x = asint(asfloat(r1.x) * asfloat(r1.y));
	r1.x = asint(asfloat(r0.z) * asfloat(r1.x) + 1);
	r1.y = asint(-(abs(asfloat(r0.w))) + 1);
	r1.z = asint(asfloat(r1.y) * asfloat(r1.y));
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r0.z = asint(asfloat(r0.z) * asfloat(r1.y) + 1);
	r0.z = asint(asfloat(r0.z) * asfloat(r1.x));
	r1.x = asint(asfloat(r3.y) * asfloat(r3.y));
	r1.x = asint(max(asfloat(r1.x), 0.00200000009));
	r1.z = asint(-(asfloat(r1.x)) + 1);
	r2.y = asint(abs(asfloat(r0.w)) * asfloat(r1.z) + asfloat(r1.x));
	r1.z = asint(asfloat(r2.x) * asfloat(r1.z) + asfloat(r1.x));
	r0.w = asint(abs(asfloat(r0.w)) * asfloat(r1.z));
	r0.w = asint(asfloat(r2.x) * asfloat(r2.y) + asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) + 0.00000999999975);
	r0.w = asint(0.5 / asfloat(r0.w));
	r1.z = asint(asfloat(r1.x) * asfloat(r1.x));
	r2.y = asint(asfloat(r0.x) * asfloat(r1.z) + -(asfloat(r0.x)));
	r0.x = asint(asfloat(r2.y) * asfloat(r0.x) + 1);
	r1.z = asint(asfloat(r1.z) * 0.318309873);
	r0.x = asint(asfloat(r0.x) * asfloat(r0.x) + 0.000000100000001);
	r0.x = asint(asfloat(r1.z) / asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * asfloat(r0.w));
	r0.x = asint(asfloat(r0.x) * 3.14159274);
	r0.xz = asint(asfloat(r2.xx) * asfloat(r0.xz));
	r0.x = asint(max(asfloat(r0.x), 0));
	r0.w = asint(asfloat(r1.x) * asfloat(r1.x) + 1);
	r0.w = asint(1 / asfloat(r0.w));
	r1.x = asint(dot(asfloat(r5.yzw), asfloat(r5.yzw)));
	r1.x = (asfloat(r1.x) != 0) ? -1 : 0;
	r1.x = r1.x & 1065353216;
	r0.x = asint(asfloat(r0.x) * asfloat(r1.x));
	r1.x = asint(r7.x * cb0[9].x + -(asfloat(r1.w)));
	r1.x = asint(saturate(asfloat(r1.x) + 1));
	r2.xyz = asint(asfloat(r0.zzz) * r7.yzw);
	r3.yzw = asint(r7.yzw * asfloat(r0.xxx));
	r0.x = asint(-(asfloat(r0.y)) + 1);
	r0.y = asint(asfloat(r0.x) * asfloat(r0.x));
	r0.y = asint(asfloat(r0.y) * asfloat(r0.y));
	r0.x = asint(asfloat(r0.x) * asfloat(r0.y));
	r6.xyz = -(asfloat(r5.yzw)) + float3(1, 1, 1);
	r0.xyz = asint(r6.xyz * asfloat(r0.xxx) + asfloat(r5.yzw));
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r3.yzw));
	r0.xyz = asint(r4.xyz * asfloat(r2.xyz) + asfloat(r0.xyz));
	r2.xyz = asint(r9.xyz * asfloat(r0.www));
	r1.xzw = asint(-(asfloat(r5.yzw)) + asfloat(r1.xxx));
	r1.xyz = asint(asfloat(r1.yyy) * asfloat(r1.xzw) + asfloat(r5.yzw));
	r0.xyw = asint(asfloat(r2.yzx) * asfloat(r1.yzx) + asfloat(r0.yzx));
	r1.x = (asfloat(r0.x) >= asfloat(r0.y)) ? -1 : 0;
	r1.x = r1.x & 1065353216;
	r5.xy = r0.yx;
	r5.zw = int2(-1082130432, 1059760811);
	r6.xy = asfloat(r0.xy) + -(asfloat(r5.xy));
	r6.zw = float2(1, -1);
	r1 = asint(asfloat(r1.x) * r6 + asfloat(r5));
	r2.x = (asfloat(r0.w) >= asfloat(r1.x)) ? -1 : 0;
	r2.x = r2.x & 1065353216;
	r0.xyz = r1.xyw;
	r1.xyw = r0.wyx;
	r1 = asint(-(asfloat(r0)) + asfloat(r1));
	r0 = asint(asfloat(r2.x) * asfloat(r1) + asfloat(r0));
	r1.x = asint(min(asfloat(r0.y), asfloat(r0.w)));
	r1.x = asint(asfloat(r0.x) + -(asfloat(r1.x)));
	r0.y = asint(-(asfloat(r0.y)) + asfloat(r0.w));
	r0.w = asint(asfloat(r1.x) * 6 + 0.000000000100000001);
	r0.y = asint(asfloat(r0.y) / asfloat(r0.w));
	r0.y = asint(asfloat(r0.y) + asfloat(r0.z));
	r0.z = asint(asfloat(r0.x) + 0.000000000100000001);
	r0.z = asint(asfloat(r1.x) / asfloat(r0.z));
	r0.z = asint(asfloat(r0.z) * cb0[9].y);
	r0.x = asint(asfloat(r0.x) * 9 + 1);
	r0.x = asint(log2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * cb0[9].z);
	r0.x = asint(exp2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) + -1);
	r0.x = asint(asfloat(r0.x) * 0.111111112);
	r1.xyz = asint(abs(asfloat(r0.yyy)) + float3(1, 0.666666687, 0.333333343));
	r1.xyz = asint(frac(asfloat(r1.xyz)));
	r1.xyz = asint(asfloat(r1.xyz) * float3(6, 6, 6) + float3(-3, -3, -3));
	r1.xyz = asint(saturate(abs(asfloat(r1.xyz)) + float3(-1, -1, -1)));
	r1.xyz = asint(asfloat(r1.xyz) + float3(-1, -1, -1));
	r0.yzw = asint(asfloat(r0.zzz) * asfloat(r1.xyz) + float3(1, 1, 1));
	r1.x = asint(dot(cb2[0].xyz, cb2[0].xyz));
	r1.x = asint(max(asfloat(r1.x), 0.00100000005));
	r1.x = asint(rsqrt(asfloat(r1.x)));
	r1.xyz = asint(asfloat(r1.xxx) * cb2[0].xyz);
	r2.x = asint(i.texcoord1.z);
	r2.y = asint(i.texcoord2.z);
	r2.z = asint(i.texcoord3.z);
	r1.w = asint(dot(asfloat(r2.xyz), asfloat(r1.xyz)));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb0[9].w);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.x = asint(dot(asfloat(r2.xyz), -(asfloat(r1.xyz))));
	r1.x = asint(-(asfloat(r1.x)) + 1);
	r1.x = asint(log2(asfloat(r1.x)));
	r1.x = asint(asfloat(r1.x) * cb0[9].w);
	r1.x = asint(exp2(asfloat(r1.x)));
	r1.x = asint(-(asfloat(r1.x)) + 1);
	r1.x = asint(max(asfloat(r1.x), 0));
	r1.yz = asint(i.texcoord.xy * cb0[11].xy + cb0[11].zw);
	r1.x = asint(-(asfloat(r1.x)) + asfloat(r1.w));
	r2.xyz = asint(asfloat(r1.xxx) * float3(1, 0, 0));
	r2.xyz = asint(r7.yzw * asfloat(r2.xyz));
	r2.xyz = asint(asfloat(r2.xyz) * cb0[10].xxx);
	r2.xyz = (r2.www != 0) ? int3(0, 0, 0) : r2.xyz;
	r1.x = asint(_SSS_Mask.Sample(sampler__SSS_Mask, asfloat(r1.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.xyz = asint(asfloat(r1.xyz) * asfloat(r2.xyz));
	o.xyz = asfloat(r0.xxx) * asfloat(r0.yzw) + asfloat(r1.xyz);
	r0.x = asint(asfloat(r3.x) * r4.w + -(cb0[12].x));
	r0.x = (asfloat(r0.x) < 0) ? -1 : 0;
	if (r0.x != 0) discard;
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
	float4 texcoord5 : TEXCOORD5;
	float3 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

Texture2D _Diffuse;
Texture2D _LightTexture0;
Texture2D _Metallic;
Texture2D _Normal;
Texture2D _SSS_Mask;
Texture2D _Smoothness;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__LightTexture0;
SamplerState sampler__Metallic;
SamplerState sampler__Normal;
SamplerState sampler__SSS_Mask;
SamplerState sampler__Smoothness;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _texcoord_ST;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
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
float4 _Dither;
float4 _Dissolve;
float4 _Diffuse_ST;
float4 _Normal_ST;
float4 _Metallic_ST;
float4 _Smoothness_ST;
float4 _Smoothness_Multiply;
float4 _Saturation;
float4 _Value;
float4 _SSS_Sharpness;
float4 _SSS_Power;
float4 _SSS_Mask_ST;
float4 _Cutoff;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 _ScreenParams;

static const float4 icb[16] =
{
	float4(1, 0, 0, 0),
	float4(9, 0, 0, 0),
	float4(3, 0, 0, 0),
	float4(11, 0, 0, 0),
	float4(13, 0, 0, 0),
	float4(5, 0, 0, 0),
	float4(15, 0, 0, 0),
	float4(7, 0, 0, 0),
	float4(4, 0, 0, 0),
	float4(12, 0, 0, 0),
	float4(2, 0, 0, 0),
	float4(10, 0, 0, 0),
	float4(16, 0, 0, 0),
	float4(8, 0, 0, 0),
	float4(14, 0, 0, 0),
	float4(6, 0, 0, 0),
};

VS_OUT vert(VS_IN i)
{
float4 cb0[18];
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
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = _texcoord_ST;

float4 cb1[6];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;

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


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float4 t1 = i.position.x * cb2[0] + i.position.y * cb2[1] + i.position.z * cb2[2];
	float4 t2 = t1 + cb2[3];
	float4 t3 = i.position.w * cb2[3] + t1;
	float t4 = i.tangent.w * cb2[9].w;
	float4 t5 = t2.x * cb3[17] + t2.y * cb3[18] + t2.z * cb3[19];
	float t6 = 0.5 * (t2.w * cb3[20].w + t5.w);
	float3 t7 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t2.w * cb3[20] + t5;
	o.texcoord = i.texcoord.xy * cb0[17].xy + cb0[17].zw;
	o.texcoord1 = float3(normalize(t0.xzy).x, t4 * (normalize(t0.xzy).y * normalize(t7).x - normalize(t0.xzy).z * normalize(t7).y), normalize(t7).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t4 * (normalize(t0.xzy).x * normalize(t7).y - normalize(t0.xzy).y * normalize(t7).z), normalize(t7).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t4 * (normalize(t0.xzy).z * normalize(t7).z - normalize(t0.xzy).x * normalize(t7).x), normalize(t7).y);
	o.texcoord4 = i.position.w * cb2[3].xyz + t1.xyz;
	o.texcoord5 = float4(0.5 * (t2.w * cb3[20].x + t5.x) + t6, 0.5 * (t2.w * cb3[20].y + t5.y) * cb1[5].x + t6, t2.w * cb3[20].zw + t5.zw);
	o.texcoord6 = t3.x * cb0[2].xyz + t3.y * cb0[3].xyz + t3.z * cb0[4].xyz + t3.w * cb0[5].xyz;
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[17];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(_Dither.x, _Dissolve.x, 0.0, 0.0);
cb0[9] = _Diffuse_ST;
cb0[10] = _Normal_ST;
cb0[11] = _Metallic_ST;
cb0[12] = _Smoothness_ST;
cb0[13] = float4(_Smoothness_Multiply.x, _Saturation.x, _Value.x, _SSS_Sharpness.x);
cb0[14] = float4(_SSS_Power.x, 0.0, 0.0, 0.0);
cb0[15] = _SSS_Mask_ST;
cb0[16] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

float4 cb1[7];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;
cb1[5] = unity_4LightPosZ0;
cb1[6] = unity_4LightAtten0;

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

	int4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	int4 r4;
	int4 r5;
	float4 r6;
	int4 r7;
	float3 r8;
	float3 r9;
	r0.xyz = asint(-(i.texcoord4.xyz) + cb2[0].xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r1.x = asint(rsqrt(asfloat(r0.w)));
	r1.yzw = asint(asfloat(r0.xyz) * asfloat(r1.xxx));
	r2.xyz = asint(-(i.texcoord4.xyz) + cb1[4].xyz);
	r2.w = asint(dot(asfloat(r2.xyz), asfloat(r2.xyz)));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r2.xyz = asint(asfloat(r2.www) * asfloat(r2.xyz));
	r3.xyz = asint(i.texcoord4.yyy * cb0[3].xyz);
	r3.xyz = asint(cb0[2].xyz * i.texcoord4.xxx + asfloat(r3.xyz));
	r3.xyz = asint(cb0[4].xyz * i.texcoord4.zzz + asfloat(r3.xyz));
	r3.xyz = asint(asfloat(r3.xyz) + cb0[5].xyz);
	r2.w = (cb3[0].x == 1) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = (cb3[0].y == 1) ? -1 : 0;
		r4.xyz = asint(i.texcoord4.yyy * cb3[2].xyz);
		r4.xyz = asint(cb3[1].xyz * i.texcoord4.xxx + asfloat(r4.xyz));
		r4.xyz = asint(cb3[3].xyz * i.texcoord4.zzz + asfloat(r4.xyz));
		r4.xyz = asint(asfloat(r4.xyz) + cb3[4].xyz);
		r4.xyz = (r2.www != 0) ? r4.xyz : asint(i.texcoord4.xyz);
		r4.xyz = asint(asfloat(r4.xyz) + -(cb3[6].xyz));
		r4.yzw = asint(asfloat(r4.xyz) * cb3[5].xyz);
		r2.w = asint(asfloat(r4.y) * 0.25 + 0.75);
		r3.w = asint(cb3[0].z * 0.5 + 0.75);
		r4.x = asint(max(asfloat(r2.w), asfloat(r3.w)));
		r4.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r4.xzw)));
		r4.yzw = asint(float3(0, 0, 1));
	} else {
		r4 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r2.w = asint(saturate(dot(asfloat(r4), cb2[46])));
	r3.x = asint(dot(asfloat(r3.xyz), asfloat(r3.xyz)));
	r3.x = asint(_LightTexture0.Sample(sampler__LightTexture0, asfloat(r3.xx)));
	r3.yzw = asint(float3(0, 0, 1));
	r2.w = asint(asfloat(r2.w) * asfloat(r3.x));
	r3.xyz = asint(asfloat(r2.www) * cb0[6].xyz);
	r4.xyz = asint(cb0[6].xyz + float3(0.000000999999997, 0.000000999999997, 0.000000999999997));
	r4.xyz = asint(asfloat(r3.xyz) / asfloat(r4.xyz));
	r2.w = asint(max(asfloat(r4.y), asfloat(r4.x)));
	r2.w = asint(max(asfloat(r4.z), asfloat(r2.w)));
	r4.xy = asint(i.texcoord5.xy / i.texcoord5.ww);
	r4.xy = asint(asfloat(r4.xy) * cb1[6].xy);
	r4.xy = asint(asfloat(r4.xy) * float2(0.25, 0.25));
	r4.zw = (asfloat(r4.xy) >= -(asfloat(r4.xy))) ? -1 : 0;
	r4.xy = asint(frac(abs(asfloat(r4.xy))));
	r4.xy = (r4.zw != 0) ? r4.xy : asint(-(asfloat(r4.xy)));
	r4.xy = asint(asfloat(r4.xy) * float2(4, 4));
	r4.xy = (uint2)asfloat(r4.xy);
	r3.w = r4.y << 2;
	r3.w = r4.x + r3.w;
	r3.w = asint(0.0625 * icb[r3.w].x);
	r4.xy = asint(i.texcoord4.xz * cb0[8].xx);
	r4.x = asint(dot(asfloat(r4.xy), float2(0.366025418, 0.366025418)));
	r4.xy = asint(i.texcoord4.xz * cb0[8].xx + asfloat(r4.xx));
	r4.xy = asint(floor(asfloat(r4.xy)));
	r4.zw = asint(i.texcoord4.xz * cb0[8].xx + -(asfloat(r4.xy)));
	r5.x = asint(dot(asfloat(r4.xy), float2(0.211324871, 0.211324871)));
	r4.zw = asint(asfloat(r4.zw) + asfloat(r5.xx));
	r5.x = (asfloat(r4.w) < asfloat(r4.z)) ? -1 : 0;
	r6 = asfloat(r4.zwzw) + float4(0.211324871, 0.211324871, -0.577350259, -0.577350259);
	r5 = (r5.x != 0) ? int4(0, 1065353216, -1082130432, -2147483648) : int4(1065353216, 0, -2147483648, -1082130432);
	r6.xy = asfloat(r5.zw) + r6.xy;
	r7.xy = asint(asfloat(r4.xy) * float2(0.00346020772, 0.00346020772));
	r7.xy = asint(floor(asfloat(r7.xy)));
	r4.xy = asint(-(asfloat(r7.xy)) * float2(289, 289) + asfloat(r4.xy));
	r7.xz = int2(0, 1065353216);
	r7.y = r5.x;
	r7.xyz = asint(asfloat(r4.yyy) + asfloat(r7.xyz));
	r8 = asfloat(r7.xyz) * float3(34, 34, 34) + float3(1, 1, 1);
	r7.xyz = asint(asfloat(r7.xyz) * r8.xyz);
	r8 = asfloat(r7.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r8 = floor(r8.xyz);
	r7.xyz = asint(-(r8.xyz) * float3(289, 289, 289) + asfloat(r7.xyz));
	r7.xyz = asint(asfloat(r4.xxx) + asfloat(r7.xyz));
	r5.xz = int2(0, 1065353216);
	r5.xyz = asint(asfloat(r5.xyz) + asfloat(r7.xyz));
	r7.xyz = asint(asfloat(r5.xyz) * float3(34, 34, 34) + float3(1, 1, 1));
	r5.xyz = asint(asfloat(r5.xyz) * asfloat(r7.xyz));
	r7.xyz = asint(asfloat(r5.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772));
	r7.xyz = asint(floor(asfloat(r7.xyz)));
	r5.xyz = asint(-(asfloat(r7.xyz)) * float3(289, 289, 289) + asfloat(r5.xyz));
	r7.x = asint(dot(asfloat(r4.zw), asfloat(r4.zw)));
	r7.y = asint(dot(r6.xy, r6.xy));
	r7.z = asint(dot(r6.zw, r6.zw));
	r7.xyz = asint(-(asfloat(r7.xyz)) + float3(0.5, 0.5, 0.5));
	r7.xyz = asint(max(asfloat(r7.xyz), float3(0, 0, 0)));
	r7.xyz = asint(asfloat(r7.xyz) * asfloat(r7.xyz));
	r7.xyz = asint(asfloat(r7.xyz) * asfloat(r7.xyz));
	r5.xyz = asint(asfloat(r5.xyz) * float3(0.0243902430, 0.0243902430, 0.0243902430));
	r5.xyz = asint(frac(asfloat(r5.xyz)));
	r8 = asfloat(r5.xyz) * float3(2, 2, 2) + float3(-1, -1, -1);
	r9 = abs(r8.xyz) + float3(-0.5, -0.5, -0.5);
	r5.xyz = asint(asfloat(r5.xyz) * float3(2, 2, 2) + float3(-0.5, -0.5, -0.5));
	r5.xyz = asint(floor(asfloat(r5.xyz)));
	r5.xyz = asint(-(asfloat(r5.xyz)) + r8.xyz);
	r8 = r9.xyz * r9.xyz;
	r8 = asfloat(r5.xyz) * asfloat(r5.xyz) + r8.xyz;
	r8 = -(r8.xyz) * float3(0.853734732, 0.853734732, 0.853734732) + float3(1.79284286, 1.79284286, 1.79284286);
	r7.xyz = asint(asfloat(r7.xyz) * r8.xyz);
	r4.x = asint(asfloat(r4.w) * r9.x);
	r4.x = asint(asfloat(r5.x) * asfloat(r4.z) + asfloat(r4.x));
	r5.xw = asint(r6.yw * r9.yz);
	r4.yz = asint(asfloat(r5.yz) * r6.xz + asfloat(r5.xw));
	r4.x = asint(dot(asfloat(r7.xyz), asfloat(r4.xyz)));
	r4.x = asint(saturate(asfloat(r4.x) * 130));
	r4.x = asint(cb0[8].y * 2 + asfloat(r4.x));
	r4.x = asint(asfloat(r4.x) + -1);
	r3.w = (asfloat(r4.x) >= asfloat(r3.w)) ? -1 : 0;
	r3.w = r3.w & 1065353216;
	r4.xy = asint(i.texcoord.xy * cb0[9].xy + cb0[9].zw);
	r4.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r4.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r5.xy = asint(i.texcoord.xy * cb0[10].xy + cb0[10].zw);
	r5.x = asint(_Normal.Sample(sampler__Normal, asfloat(r5.xy)));
	r5.yzw = asint(float3(0, 0, 1));
	r5.x = asint(asfloat(r5.w) * asfloat(r5.x));
	r5.xy = asint(asfloat(r5.xy) * float2(2, 2) + float2(-1, -1));
	r5.w = asint(dot(asfloat(r5.xy), asfloat(r5.xy)));
	r5.w = asint(min(asfloat(r5.w), 1));
	r5.w = asint(-(asfloat(r5.w)) + 1);
	r5.z = asint(sqrt(asfloat(r5.w)));
	r6.x = dot(i.texcoord1.xyz, asfloat(r5.xyz));
	r6.y = dot(i.texcoord2.xyz, asfloat(r5.xyz));
	r6.z = dot(i.texcoord3.xyz, asfloat(r5.xyz));
	r5.xy = asint(i.texcoord.xy * cb0[11].xy + cb0[11].zw);
	r5.x = asint(_Metallic.Sample(sampler__Metallic, asfloat(r5.xy)));
	r5.yzw = asint(float3(0, 0, 1));
	r5.yz = asint(i.texcoord.xy * cb0[12].xy + cb0[12].zw);
	r7.x = asint(_Smoothness.Sample(sampler__Smoothness, asfloat(r5.yz)));
	r7.yzw = asint(float3(0, 0, 1));
	r5.y = asint(dot(r6.xyz, r6.xyz));
	r5.y = asint(rsqrt(asfloat(r5.y)));
	r5.yzw = asint(asfloat(r5.yyy) * r6.xyz);
	r6.xyz = asfloat(r4.xyz) + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r6.xyz = asfloat(r5.xxx) * r6.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r5.x = asint(-(asfloat(r5.x)) * 0.959999979 + 0.959999979);
	r4.xyz = asint(asfloat(r4.xyz) * asfloat(r5.xxx));
	r5.x = asint(-(asfloat(r7.x)) * cb0[13].x + 1);
	r7.xyz = asint(asfloat(r0.xyz) * asfloat(r1.xxx) + asfloat(r2.xyz));
	r1.x = asint(dot(asfloat(r7.xyz), asfloat(r7.xyz)));
	r1.x = asint(max(asfloat(r1.x), 0.00100000005));
	r1.x = asint(rsqrt(asfloat(r1.x)));
	r7.xyz = asint(asfloat(r1.xxx) * asfloat(r7.xyz));
	r1.x = asint(dot(asfloat(r5.yzw), asfloat(r2.xyz)));
	r2.x = asint(saturate(dot(asfloat(r5.yzw), asfloat(r1.yzw))));
	r2.y = asint(saturate(dot(asfloat(r5.yzw), asfloat(r7.xyz))));
	r1.y = asint(saturate(dot(asfloat(r1.yzw), asfloat(r7.xyz))));
	r1.z = asint(asfloat(r1.y) + asfloat(r1.y));
	r1.z = asint(asfloat(r1.y) * asfloat(r1.z));
	r1.z = asint(asfloat(r1.z) * asfloat(r5.x) + -0.5);
	r1.w = asint(-(asfloat(r2.x)) + 1);
	r2.z = asint(asfloat(r1.w) * asfloat(r1.w));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.w = asint(asfloat(r1.w) * asfloat(r2.z));
	r1.w = asint(asfloat(r1.z) * asfloat(r1.w) + 1);
	r2.z = asint(-(abs(asfloat(r1.x))) + 1);
	r5.y = asint(asfloat(r2.z) * asfloat(r2.z));
	r5.y = asint(asfloat(r5.y) * asfloat(r5.y));
	r2.z = asint(asfloat(r2.z) * asfloat(r5.y));
	r1.z = asint(asfloat(r1.z) * asfloat(r2.z) + 1);
	r1.z = asint(asfloat(r1.z) * asfloat(r1.w));
	r1.w = asint(asfloat(r5.x) * asfloat(r5.x));
	r1.w = asint(max(asfloat(r1.w), 0.00200000009));
	r2.z = asint(-(asfloat(r1.w)) + 1);
	r5.x = asint(abs(asfloat(r1.x)) * asfloat(r2.z) + asfloat(r1.w));
	r2.z = asint(asfloat(r2.x) * asfloat(r2.z) + asfloat(r1.w));
	r1.x = asint(abs(asfloat(r1.x)) * asfloat(r2.z));
	r1.x = asint(asfloat(r2.x) * asfloat(r5.x) + asfloat(r1.x));
	r1.x = asint(asfloat(r1.x) + 0.00000999999975);
	r1.x = asint(0.5 / asfloat(r1.x));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r2.z = asint(asfloat(r2.y) * asfloat(r1.w) + -(asfloat(r2.y)));
	r2.y = asint(asfloat(r2.z) * asfloat(r2.y) + 1);
	r1.w = asint(asfloat(r1.w) * 0.318309873);
	r2.y = asint(asfloat(r2.y) * asfloat(r2.y) + 0.000000100000001);
	r1.w = asint(asfloat(r1.w) / asfloat(r2.y));
	r1.x = asint(asfloat(r1.w) * asfloat(r1.x));
	r1.x = asint(asfloat(r1.x) * 3.14159274);
	r1.xz = asint(asfloat(r2.xx) * asfloat(r1.xz));
	r1.x = asint(max(asfloat(r1.x), 0));
	r1.w = asint(dot(r6.xyz, r6.xyz));
	r1.w = (asfloat(r1.w) != 0) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r1.x = asint(asfloat(r1.w) * asfloat(r1.x));
	r2.xyz = asint(asfloat(r1.zzz) * asfloat(r3.xyz));
	r1.xzw = asint(asfloat(r3.xyz) * asfloat(r1.xxx));
	r1.y = asint(-(asfloat(r1.y)) + 1);
	r3.x = asint(asfloat(r1.y) * asfloat(r1.y));
	r3.x = asint(asfloat(r3.x) * asfloat(r3.x));
	r1.y = asint(asfloat(r1.y) * asfloat(r3.x));
	r3.xyz = asint(-(r6.xyz) + float3(1, 1, 1));
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r1.yyy) + r6.xyz);
	r1.xyz = asint(asfloat(r1.xzw) * asfloat(r3.xyz));
	r1.xyw = asint(asfloat(r4.yzx) * asfloat(r2.yzx) + asfloat(r1.yzx));
	r2.x = (asfloat(r1.x) >= asfloat(r1.y)) ? -1 : 0;
	r2.x = r2.x & 1065353216;
	r5.xy = r1.yx;
	r5.zw = int2(-1082130432, 1059760811);
	r6.xy = asfloat(r1.xy) + -(asfloat(r5.xy));
	r6.zw = float2(1, -1);
	r5 = asint(asfloat(r2.x) * r6 + asfloat(r5));
	r2.x = (asfloat(r1.w) >= asfloat(r5.x)) ? -1 : 0;
	r2.x = r2.x & 1065353216;
	r1.xyz = r5.xyw;
	r5.xyw = r1.wyx;
	r5 = asint(-(asfloat(r1)) + asfloat(r5));
	r1 = asint(asfloat(r2.x) * asfloat(r5) + asfloat(r1));
	r2.x = asint(min(asfloat(r1.y), asfloat(r1.w)));
	r2.x = asint(asfloat(r1.x) + -(asfloat(r2.x)));
	r1.y = asint(-(asfloat(r1.y)) + asfloat(r1.w));
	r1.w = asint(asfloat(r2.x) * 6 + 0.000000000100000001);
	r1.y = asint(asfloat(r1.y) / asfloat(r1.w));
	r1.y = asint(asfloat(r1.y) + asfloat(r1.z));
	r1.z = asint(asfloat(r1.x) + 0.000000000100000001);
	r1.z = asint(asfloat(r2.x) / asfloat(r1.z));
	r1.z = asint(asfloat(r1.z) * cb0[13].y);
	r1.x = asint(asfloat(r1.x) * 9 + 1);
	r1.x = asint(log2(asfloat(r1.x)));
	r1.x = asint(asfloat(r1.x) * cb0[13].z);
	r1.x = asint(exp2(asfloat(r1.x)));
	r1.x = asint(asfloat(r1.x) + -1);
	r1.x = asint(asfloat(r1.x) * 0.111111112);
	r2.xyz = asint(abs(asfloat(r1.yyy)) + float3(1, 0.666666687, 0.333333343));
	r2.xyz = asint(frac(asfloat(r2.xyz)));
	r2.xyz = asint(asfloat(r2.xyz) * float3(6, 6, 6) + float3(-3, -3, -3));
	r2.xyz = asint(saturate(abs(asfloat(r2.xyz)) + float3(-1, -1, -1)));
	r2.xyz = asint(asfloat(r2.xyz) + float3(-1, -1, -1));
	r1.yzw = asint(asfloat(r1.zzz) * asfloat(r2.xyz) + float3(1, 1, 1));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r2.x = asint(i.texcoord1.z);
	r2.y = asint(i.texcoord2.z);
	r2.z = asint(i.texcoord3.z);
	r0.w = asint(dot(asfloat(r2.xyz), asfloat(r0.xyz)));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r0.w = asint(log2(asfloat(r0.w)));
	r0.w = asint(asfloat(r0.w) * cb0[13].w);
	r0.w = asint(exp2(asfloat(r0.w)));
	r0.w = asint(min(asfloat(r0.w), 1));
	r0.x = asint(dot(asfloat(r2.xyz), -(asfloat(r0.xyz))));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.x = asint(log2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * cb0[13].w);
	r0.x = asint(exp2(asfloat(r0.x)));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.x = asint(max(asfloat(r0.x), 0));
	r0.yz = asint(i.texcoord.xy * cb0[15].xy + cb0[15].zw);
	r0.x = asint(-(asfloat(r0.x)) + asfloat(r0.w));
	r2.xyz = asint(asfloat(r0.xxx) * float3(1, 0, 0));
	r3.xyz = asint(asfloat(r2.www) * cb0[6].xyz);
	r2.xyz = asint(asfloat(r2.xyz) * asfloat(r3.xyz));
	r2.xyz = asint(asfloat(r2.xyz) * cb0[14].xxx);
	r0.x = asint(_SSS_Mask.Sample(sampler__SSS_Mask, asfloat(r0.yz)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r2.xyz));
	o.xyz = asfloat(r1.xxx) * asfloat(r1.yzw) + asfloat(r0.xyz);
	r0.x = asint(asfloat(r3.w) * asfloat(r4.w) + -(cb0[16].x));
	r0.x = (asfloat(r0.x) < 0) ? -1 : 0;
	if (r0.x != 0) discard;
	o.w = 1;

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
	float4 texcoord1 : TEXCOORD1;
	float2 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 texcoord5 : TEXCOORD5;
};

Texture2D _Diffuse;

SamplerState sampler__Diffuse;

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
float4 _Dither;
float4 _Dissolve;
float4 _Diffuse_ST;
float4 _Cutoff;
float4 _ScreenParams;

static const float4 icb[16] =
{
	float4(1, 0, 0, 0),
	float4(9, 0, 0, 0),
	float4(3, 0, 0, 0),
	float4(11, 0, 0, 0),
	float4(13, 0, 0, 0),
	float4(5, 0, 0, 0),
	float4(15, 0, 0, 0),
	float4(7, 0, 0, 0),
	float4(4, 0, 0, 0),
	float4(12, 0, 0, 0),
	float4(2, 0, 0, 0),
	float4(10, 0, 0, 0),
	float4(16, 0, 0, 0),
	float4(8, 0, 0, 0),
	float4(14, 0, 0, 0),
	float4(6, 0, 0, 0),
};

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;

float4 cb1[1];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);

float4 cb2[6];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
cb2[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);

float4 cb3[10];
cb3[0] = _WorldSpaceLightPos0;
cb3[1] = _LightPositionRangeLocal;
cb3[2] = _LightProjectionParams;
cb3[3] = unity_4LightPosX0;
cb3[4] = unity_4LightPosY0;
cb3[5] = unity_4LightPosZ0;
cb3[6] = unity_4LightAtten0;
cb3[7] = unity_LightColor[0];
cb3[8] = unity_LightColor[1];
cb3[9] = unity_LightColor[2];

float4 cb4[21];
cb4[0] = unity_ShadowSplitSpheres[0];
cb4[1] = unity_ShadowSplitSpheres[1];
cb4[2] = unity_ShadowSplitSpheres[2];
cb4[3] = unity_ShadowSplitSpheres[3];
cb4[4] = unity_ShadowSplitSqRadii;
cb4[5] = unity_LightShadowBias;
cb4[6] = _LightSplitsNear;
cb4[7] = _LightSplitsFar;
cb4[8] = float4(unity_WorldToShadow[0][0][0], unity_WorldToShadow[0][1][0], unity_WorldToShadow[0][2][0], unity_WorldToShadow[0][3][0]);
cb4[9] = float4(unity_WorldToShadow[0][0][1], unity_WorldToShadow[0][1][1], unity_WorldToShadow[0][2][1], unity_WorldToShadow[0][3][1]);
cb4[10] = float4(unity_WorldToShadow[0][0][2], unity_WorldToShadow[0][1][2], unity_WorldToShadow[0][2][2], unity_WorldToShadow[0][3][2]);
cb4[11] = float4(unity_WorldToShadow[0][0][3], unity_WorldToShadow[0][1][3], unity_WorldToShadow[0][2][3], unity_WorldToShadow[0][3][3]);
cb4[12] = float4(unity_WorldToShadow[1][0][0], unity_WorldToShadow[1][1][0], unity_WorldToShadow[1][2][0], unity_WorldToShadow[1][3][0]);
cb4[13] = float4(unity_WorldToShadow[1][0][1], unity_WorldToShadow[1][1][1], unity_WorldToShadow[1][2][1], unity_WorldToShadow[1][3][1]);
cb4[14] = float4(unity_WorldToShadow[1][0][2], unity_WorldToShadow[1][1][2], unity_WorldToShadow[1][2][2], unity_WorldToShadow[1][3][2]);
cb4[15] = float4(unity_WorldToShadow[1][0][3], unity_WorldToShadow[1][1][3], unity_WorldToShadow[1][2][3], unity_WorldToShadow[1][3][3]);
cb4[16] = float4(unity_WorldToShadow[2][0][0], unity_WorldToShadow[2][1][0], unity_WorldToShadow[2][2][0], unity_WorldToShadow[2][3][0]);
cb4[17] = float4(unity_WorldToShadow[2][0][1], unity_WorldToShadow[2][1][1], unity_WorldToShadow[2][2][1], unity_WorldToShadow[2][3][1]);
cb4[18] = float4(unity_WorldToShadow[2][0][2], unity_WorldToShadow[2][1][2], unity_WorldToShadow[2][2][2], unity_WorldToShadow[2][3][2]);
cb4[19] = float4(unity_WorldToShadow[2][0][3], unity_WorldToShadow[2][1][3], unity_WorldToShadow[2][2][3], unity_WorldToShadow[2][3][3]);
cb4[20] = float4(unity_WorldToShadow[3][0][0], unity_WorldToShadow[3][1][0], unity_WorldToShadow[3][2][0], unity_WorldToShadow[3][3][0]);


	VS_OUT o;

	float4 t0 = i.position.x * cb3[0] + i.position.y * cb3[1] + i.position.z * cb3[2];
	float4 t1 = i.position.w * cb3[3] + t0;
	float3 t2 = cb1[0].xyz - t1.xyz * cb1[0].w;
	float4 t3 = t0 + cb3[3];
	float3 t4 = i.tangent.x * cb3[0].xyz + i.tangent.y * cb3[1].xyz + i.tangent.z * cb3[2].xyz;
	float t5 = dot(i.normal, cb3[6].xyz);
	float t6 = dot(i.normal, cb3[4].xyz);
	float t7 = dot(i.normal, cb3[5].xyz);
	float t8 = dot(normalize(float3(t6, t7, t5)), normalize(t2));
	float t9 = sqrt(1 - t8 * t8) * cb2[5].z;
	float3 t10 = cb2[5].z != 0 ? t1.xyz - t9 * normalize(float3(t6, t7, t5)) : t1.xyz;
	float4 t11 = t10.x * cb4[17] + t10.y * cb4[18] + t10.z * cb4[19];
	float t12 = i.tangent.w * cb3[9].w;
	float4 t13 = t1.w * cb4[20];
	float2 t14 = t11.zw + t13.zw;
	float t15 = t14.x + max(min(cb2[5].x / t14.y, 0), -1);
	float4 t16 = t3.x * cb4[17] + t3.y * cb4[18] + t3.z * cb4[19];
	float t17 = 0.5 * (t3.w * cb4[20].w + t16.w);
	float2 t18 = t3.w * cb4[20].xy + t16.xy;
	o.sv_position = float4(t11.xy + t13.xy, lerp(t15, min(t14.y, t15), cb2[5].y), t14.y);
	o.texcoord1 = float4(0.5 * t18.x + t17, 0.5 * t18.y * cb0[5].x + t17, t3.w * cb4[20].zw + t16.zw);
	o.texcoord2 = i.texcoord.xy;
	o.texcoord3 = float4(normalize(t4.xzy).x, t12 * (normalize(float3(t5, t6, t7)).z * normalize(t4.xzy).y - normalize(float3(t5, t6, t7)).x * normalize(t4.xzy).z), normalize(float3(t5, t6, t7)).y, i.position.w * cb3[3].x + t0.x);
	o.texcoord4 = float4(normalize(t4.xzy).z, t12 * (normalize(float3(t5, t6, t7)).x * normalize(t4.xzy).x - normalize(float3(t5, t6, t7)).y * normalize(t4.xzy).y), normalize(float3(t5, t6, t7)).z, i.position.w * cb3[3].y + t0.y);
	o.texcoord5 = float4(normalize(t4.xzy).y, t12 * (normalize(float3(t5, t6, t7)).y * normalize(t4.xzy).z - normalize(float3(t5, t6, t7)).z * normalize(t4.xzy).x), normalize(float3(t5, t6, t7)).x, i.position.w * cb3[3].z + t0.z);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[13];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_Dither.x, _Dissolve.x, 0.0, 0.0);
cb0[5] = _Diffuse_ST;
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(_Cutoff.x, 0.0, 0.0, 0.0);

float4 cb1[7];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	int4 r3;
	float3 r4;
	float3 r5;
	float4 r6;
	r0.xz = int2(0, 1065353216);
	r1.x = asint(i.texcoord3.w * cb0[4].x);
	r1.y = asint(i.texcoord5.w * cb0[4].x);
	r0.w = asint(dot(asfloat(r1.xy), float2(0.366025418, 0.366025418)));
	r1.zw = asint(asfloat(r0.ww) + asfloat(r1.xy));
	r1.zw = asint(floor(asfloat(r1.zw)));
	r2.xy = asfloat(r1.zw) * float2(0.00346020772, 0.00346020772);
	r2.xy = floor(r2.xy);
	r2.xy = -(r2.xy) * float2(289, 289) + asfloat(r1.zw);
	r1.xy = asint(-(asfloat(r1.zw)) + asfloat(r1.xy));
	r0.w = asint(dot(asfloat(r1.zw), float2(0.211324871, 0.211324871)));
	r1.xy = asint(asfloat(r0.ww) + asfloat(r1.xy));
	r0.w = (asfloat(r1.y) < asfloat(r1.x)) ? -1 : 0;
	r3 = (r0.w != 0) ? int4(1065353216, 0, -1082130432, -2147483648) : int4(0, 1065353216, -2147483648, -1082130432);
	r0.y = r3.y;
	r0.xyz = asint(asfloat(r0.xyz) + r2.yyy);
	r2.yzw = asfloat(r0.xyz) * float3(34, 34, 34) + float3(1, 1, 1);
	r0.xyz = asint(asfloat(r0.xyz) * r2.yzw);
	r2.yzw = asfloat(r0.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r2.yzw = floor(r2.yzw);
	r0.xyz = asint(-(r2.yzw) * float3(289, 289, 289) + asfloat(r0.xyz));
	r0.xyz = asint(r2.xxx + asfloat(r0.xyz));
	r2.xz = float2(0, 1);
	r2.y = asfloat(r3.x);
	r0.xyz = asint(asfloat(r0.xyz) + r2.xyz);
	r2.xyz = asfloat(r0.xyz) * float3(34, 34, 34) + float3(1, 1, 1);
	r0.xyz = asint(asfloat(r0.xyz) * r2.xyz);
	r2.xyz = asfloat(r0.xyz) * float3(0.00346020772, 0.00346020772, 0.00346020772);
	r2.xyz = floor(r2.xyz);
	r0.xyz = asint(-(r2.xyz) * float3(289, 289, 289) + asfloat(r0.xyz));
	r0.xyz = asint(asfloat(r0.xyz) * float3(0.0243902430, 0.0243902430, 0.0243902430));
	r0.xyz = asint(frac(asfloat(r0.xyz)));
	r2.xyz = asfloat(r0.xyz) * float3(2, 2, 2) + float3(-0.5, -0.5, -0.5);
	r0.xyz = asint(asfloat(r0.xyz) * float3(2, 2, 2) + float3(-1, -1, -1));
	r2.xyz = floor(r2.xyz);
	r2.xyz = asfloat(r0.xyz) + -(r2.xyz);
	r0.xyz = asint(abs(asfloat(r0.xyz)) + float3(-0.5, -0.5, -0.5));
	r4 = asfloat(r0.xyz) * asfloat(r0.xyz);
	r4 = r2.xyz * r2.xyz + r4.xyz;
	r4 = -(r4.xyz) * float3(0.853734732, 0.853734732, 0.853734732) + float3(1.79284286, 1.79284286, 1.79284286);
	r5.x = dot(asfloat(r1.xy), asfloat(r1.xy));
	r6 = asfloat(r1.xyxy) + float4(0.211324871, 0.211324871, -0.577350259, -0.577350259);
	r6.xy = asfloat(r3.zw) + r6.xy;
	r5.y = dot(r6.xy, r6.xy);
	r5.z = dot(r6.zw, r6.zw);
	r3.xyz = asint(-(r5.xyz) + float3(0.5, 0.5, 0.5));
	r3.xyz = asint(max(asfloat(r3.xyz), float3(0, 0, 0)));
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r3.xyz));
	r3.xyz = asint(asfloat(r3.xyz) * asfloat(r3.xyz));
	r3.xyz = asint(r4.xyz * asfloat(r3.xyz));
	r0.x = asint(asfloat(r1.y) * asfloat(r0.x));
	r0.yz = asint(asfloat(r0.yz) * r6.yw);
	r4.yz = r2.yz * r6.xz + asfloat(r0.yz);
	r4.x = r2.x * asfloat(r1.x) + asfloat(r0.x);
	r0.x = asint(dot(asfloat(r3.xyz), r4.xyz));
	r0.x = asint(saturate(asfloat(r0.x) * 130));
	r0.x = asint(cb0[4].y * 2 + asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) + -1);
	r0.yz = asint(i.texcoord1.xy / i.texcoord1.ww);
	r0.yz = asint(asfloat(r0.yz) * cb1[6].xy);
	r0.yz = asint(asfloat(r0.yz) * float2(0.25, 0.25));
	r1.xy = (asfloat(r0.yz) >= -(asfloat(r0.yz))) ? -1 : 0;
	r0.yz = asint(frac(abs(asfloat(r0.yz))));
	r0.yz = (r1.xy != 0) ? r0.yz : asint(-(asfloat(r0.yz)));
	r0.yz = asint(asfloat(r0.yz) * float2(4, 4));
	r0.yz = (uint2)asfloat(r0.yz);
	r0.z = r0.z << 2;
	r0.y = r0.y + r0.z;
	r0.y = asint(0.0625 * icb[r0.y].x);
	r0.x = (asfloat(r0.x) >= asfloat(r0.y)) ? -1 : 0;
	r0.x = r0.x & 1065353216;
	r0.yz = asint(i.texcoord2.xy * cb0[5].xy + cb0[5].zw);
	r1.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.yz)));
	r1.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.x) * asfloat(r1.w) + -(cb0[12].x));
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
