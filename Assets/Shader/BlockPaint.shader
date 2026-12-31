Shader " BlockPaint"
{
    Properties
{
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Diffuse ("Diffuse", 2D) = "white" {}
		_MetallicRPaintMaskGSmoothnessA ("Metallic(R) PaintMask(G) Smoothness(A)", 2D) = "black" {}
		_Normal ("Normal", 2D) = "bump" {}
		_Emission ("Emission", 2D) = "black" {}
		_EmissionMultiplier ("EmissionMultiplier", Float) = 1
		_EmissionSwitch ("EmissionSwitch", Range(0, 1)) = 1
		_Side1_Base ("Side1_Base", Vector) = (1,1,1,0)
		_Side1_Pattern ("Side1_Pattern", Vector) = (1,1,1,0)
		_Side2_Base ("Side2_Base", Vector) = (0,0,0,0)
		_Side2_Pattern ("Side2_Pattern", Vector) = (0,0,0,0)
		_PaintSide ("PaintSide", Range(0, 3)) = 0
		_DecoPaintSelect ("DecoPaintSelect", Range(0, 3)) = 0
		_PatternArray ("PatternArray", 2DArray) = "black" {}
		_Pattern_Index1 ("Pattern_Index1", Range(0, 7)) = 0
		_Pattern_Index2 ("Pattern_Index2", Range(0, 7)) = 0
		_TriplanarFalloff ("TriplanarFalloff", Float) = 1
		_Pattern1_Masked ("Pattern1_Masked", Range(0, 1)) = 1
		_Pattern2_Masked ("Pattern2_Masked", Range(0, 1)) = 1
		_Pattern1_MaskFlip ("Pattern1_MaskFlip", Range(0, 1)) = 1
		_Pattern2_MaskFlip ("Pattern2_MaskFlip", Range(0, 1)) = 1
		_GreenChannelMultiply ("GreenChannelMultiply", Range(0, 0.5)) = 0
		_RedChannelMultiply ("RedChannelMultiply", Range(0, 0.5)) = 0
		_WindSpeed ("WindSpeed", Range(0, 1)) = 0
		_Waves ("Waves", Range(0, 10)) = 4.774876
		_YMultiplier ("Y Multiplier", Range(0, 1)) = 0.5
		_XMultiplier ("X Multiplier", Range(0, 1)) = 0.5
		_ZMultiplier ("Z Multiplier", Range(0, 1)) = 0.5
		[Toggle] _UVSwitch ("UVSwitch", Float) = 1
		[Toggle] _UV_VertexPos_Switch ("UV_VertexPos_Switch", Float) = 0
		_BuildingEmission ("BuildingEmission", Vector) = (0,0,0,0)
		_Destroy_Overlay ("Destroy_Overlay", Range(0, 1)) = 0
		_PaintMaskOverride ("PaintMaskOverride", Range(0, 1)) = 0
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
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord6 : TEXCOORD6;
	float4 texcoord7 : TEXCOORD7;
};

Texture2D _Diffuse;
Texture2D _Emission;
Texture2D _MetallicRPaintMaskGSmoothnessA;
Texture2D _Normal;
Texture2DArray _PatternArray;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__Emission;
SamplerState sampler__MetallicRPaintMaskGSmoothnessA;
SamplerState sampler__Normal;
SamplerState sampler__PatternArray;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _UV_VertexPos_Switch;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
float4 _GreenChannelMultiply;
float4 _RedChannelMultiply;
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
float4 _WindSpeed;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _MetallicRPaintMaskGSmoothnessA_ST;
float4 _TriplanarFalloff;
float4 _PaintMaskOverride;
float4 _Emission_ST;
float4 _EmissionMultiplier;
float4 _Cutoff;
float4 unity_ProbeVolumeParams;
float4x4 unity_ProbeVolumeWorldToObject;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_ProbePosition;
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
cb0[4] = float4(_UV_VertexPos_Switch.x, _UVSwitch.x, _XMultiplier.x, _YMultiplier.x);
cb0[5] = float4(_ZMultiplier.x, _GreenChannelMultiply.x, _RedChannelMultiply.x, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = _texcoord_ST;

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

float4 cb4[8];
cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
cb4[2] = float4(0.0, 0.0, 0.0, 0.0);
cb4[3] = float4(0.0, 0.0, 0.0, 0.0);
cb4[4] = float4(0.0, 0.0, 0.0, 0.0);
cb4[5] = float4(0.0, 0.0, 0.0, 0.0);
cb4[6] = float4(0.0, _Waves.x, 0.0, 0.0);
cb4[7] = float4(0.0, _WindSpeed.x, 0.0, 0.0);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = 2 * sin(6.28318548 * ((cb1[0].y * cb4[7].y + lerp(lerp(i.texcoord.x, i.texcoord.y, cb0[4].y), i.position.y, cb0[4].x) + 1000 * length(float3(cb2[0].x, cb2[1].x, cb2[2].x))) * cb4[6].y)) - 1;
	float3 t2 = t1 * float3(cb0[5].x, cb0[4].zw);
	float3 t3 = t2.yzx * i.color.x * cb0[5].z + t2.yzx * i.color.y * cb0[5].y + i.position.xyz;
	float t4 = i.tangent.w * cb2[9].w;
	float4 t5 = t3.x * cb2[0] + t3.y * cb2[1];
	float3 t6 = t3.z * cb2[2].xyz + t5.xyz;
	float4 t7 = float4(t6, t3.z * cb2[2].w + t5.w) + cb2[3];
	float3 t8 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t7.x * cb3[17] + t7.y * cb3[18] + t7.z * cb3[19] + t7.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t0.xzy).y * normalize(t8).x - normalize(t0.xzy).z * normalize(t8).y), normalize(t8).z, i.position.w * cb2[3].x + t6.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t0.xzy).x * normalize(t8).y - normalize(t0.xzy).y * normalize(t8).z), normalize(t8).x, i.position.w * cb2[3].y + t6.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t0.xzy).z * normalize(t8).z - normalize(t0.xzy).x * normalize(t8).x), normalize(t8).y, i.position.w * cb2[3].z + t6.z);
	o.texcoord6 = 0;
	o.texcoord7 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _Normal_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = _MetallicRPaintMaskGSmoothnessA_ST;
cb0[9] = float4(_TriplanarFalloff.x, _PaintMaskOverride.x, 0.0, 0.0);
cb0[10] = _Emission_ST;
cb0[11] = float4(_EmissionMultiplier.x, _Cutoff.x, 0.0, 0.0);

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

float4 cb3[8];
cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb3[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb3[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb3[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb3[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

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
cb5[0] = unity_SpecCube0_BoxMax;
cb5[1] = unity_SpecCube0_BoxMin;
cb5[2] = unity_SpecCube0_ProbePosition;
cb5[3] = unity_SpecCube0_HDR;
cb5[4] = unity_SpecCube1_BoxMax;
cb5[5] = unity_SpecCube1_BoxMin;
cb5[6] = unity_SpecCube1_ProbePosition;

float4 cb6[8];
cb6[0] = _WorldSpaceLightPos0;
cb6[1] = _LightPositionRangeLocal;
cb6[2] = _LightProjectionParams;
cb6[3] = unity_4LightPosX0;
cb6[4] = unity_4LightPosY0;
cb6[5] = unity_4LightPosZ0;
cb6[6] = unity_4LightAtten0;
cb6[7] = unity_LightColor[0];


	float4 o;

	float4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	float4 r4;
	int4 r5;
	int4 r6;
	float4 r7;
	int4 r8;
	int4 r9;
	int4 r10;
	int4 r11;
	int3 r12;
	int4 r13;
	int4 r14;
	r0.x = i.texcoord1.w;
	r0.y = i.texcoord2.w;
	r0.z = i.texcoord3.w;
	r1.xyz = asint(-(r0.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = asint(r0.www * asfloat(r1.xyz));
	r3.xy = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r3.x = asint(_Normal.Sample(sampler__Normal, asfloat(r3.xy)));
	r3.yzw = asint(float3(0, 0, 1));
	r3.x = asint(asfloat(r3.w) * asfloat(r3.x));
	r3.xy = asint(asfloat(r3.xy) * float2(2, 2) + float2(-1, -1));
	r1.w = asint(dot(asfloat(r3.xy), asfloat(r3.xy)));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r3.z = asint(sqrt(asfloat(r1.w)));
	r4.xy = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	r4.x = _Diffuse.Sample(sampler__Diffuse, r4.xy);
	r4.yzw = float3(0, 0, 1);
	r1.w = (r4.y >= r4.z) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.xy = asint(r4.zy);
	r5.zw = int2(-1082130432, 1059760811);
	r6.xy = asint(r4.yz + -(asfloat(r5.xy)));
	r6.zw = int2(1065353216, -1082130432);
	r5 = asint(asfloat(r1.w) * asfloat(r6) + asfloat(r5));
	r1.w = (r4.x >= asfloat(r5.x)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r6.xyz = r5.xyw;
	r6.w = asint(r4.x);
	r5.xyw = r6.wyx;
	r5 = asint(-(asfloat(r6)) + asfloat(r5));
	r5 = asint(asfloat(r1.w) * asfloat(r5) + asfloat(r6));
	r1.w = asint(min(asfloat(r5.y), asfloat(r5.w)));
	r1.w = asint(-(asfloat(r1.w)) + asfloat(r5.x));
	r2.w = asint(-(asfloat(r5.y)) + asfloat(r5.w));
	r3.w = asint(asfloat(r1.w) * 6 + 0.000000000100000001);
	r2.w = asint(asfloat(r2.w) / asfloat(r3.w));
	r2.w = asint(asfloat(r2.w) + asfloat(r5.z));
	r3.w = asint(asfloat(r5.x) + 0.000000000100000001);
	r1.w = asint(asfloat(r1.w) / asfloat(r3.w));
	r1.w = asint(asfloat(r1.w) * 0.400000006 + -0.429999977);
	r3.w = asint(asfloat(r5.x) * 0.600000024 + 0.200000003);
	r3.w = asint(asfloat(r3.w) * 1.57999992);
	r5.xyz = asint(abs(asfloat(r2.www)) * float3(0.100000001, 0.100000001, 0.100000001) + float3(2.04500008, 1.71166670, 1.37833333));
	r5.xyz = asint(frac(asfloat(r5.xyz)));
	r5.xyz = asint(asfloat(r5.xyz) * float3(6, 6, 6) + float3(-3, -3, -3));
	r5.xyz = asint(saturate(abs(asfloat(r5.xyz)) + float3(-1, -1, -1)));
	r5.xyz = asint(asfloat(r5.xyz) + float3(-1, -1, -1));
	r5.xyz = asint(asfloat(r1.www) * asfloat(r5.xyz) + float3(1, 1, 1));
	r5.xyz = asint(asfloat(r3.www) * asfloat(r5.xyz));
	r1.w = (3 < cb6[7].x) ? -1 : 0;
	r6.xy = r1.ww & int2(-1065353216, 1065353216);
	r2.w = asint(asfloat(r6.x) + cb6[7].x);
	r6.xzw = (float3(0, 1, 2) < asfloat(r2.www)) ? -1 : 0;
	r6.xzw = r6.xzw & int3(1065353216, 1065353216, 1065353216);
	r7.xy = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r7.x = _MetallicRPaintMaskGSmoothnessA.Sample(sampler__MetallicRPaintMaskGSmoothnessA, r7.xy);
	r7.yzw = float3(0, 0, 1);
	r2.w = asint(saturate(r7.z));
	r8 = (float4(3, 0.5, 0, 1) < cb6[6].wzzz) ? -1 : 0;
	r9 = r8.xyxz & int4(1065353216, 1065353216, -1065353216, 1065353216);
	r1.w = (r1.w != 0) ? -1082130432 : -2147483648;
	r1.w = asint(asfloat(r1.w) + asfloat(r9.x));
	r8.z = asint(asfloat(r2.w) * asfloat(r1.w) + asfloat(r6.y));
	r10.xyz = asint(i.texcoord2.www * cb3[5].xyz);
	r10.xyz = asint(cb3[4].xyz * i.texcoord1.www + asfloat(r10.xyz));
	r10.xyz = asint(cb3[6].xyz * i.texcoord3.www + asfloat(r10.xyz));
	r10.xyz = asint(asfloat(r10.xyz) + cb3[7].xyz);
	r11.xyz = asint(i.texcoord2.zzz * cb3[5].xyz);
	r11.xyz = asint(cb3[4].xyz * i.texcoord1.zzz + asfloat(r11.xyz));
	r11.xyz = asint(cb3[6].xyz * i.texcoord3.zzz + asfloat(r11.xyz));
	r12 = asint(log2(abs(asfloat(r11.xyz))));
	r12 = asint(asfloat(r12.xyz) * cb0[9].xxx);
	r12 = asint(exp2(asfloat(r12.xyz)));
	r1.w = asint(asfloat(r12.y) + asfloat(r12.x));
	r1.w = asint(asfloat(r12.z) + asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) + 0.00000999999975);
	r12 = asint(asfloat(r12.xyz) / asfloat(r1.www));
	r13.xyz = (float3(0, 0, 0) < asfloat(r11.xyz)) ? -1 : 0;
	r11.xyz = (asfloat(r11.xyz) < float3(0, 0, 0)) ? -1 : 0;
	r11.xyz = -(r13.xyz) + r11.xyz;
	r11.xyz = asint((float3)r11.xyz);
	r13.xy = asint(asfloat(r10.zx) * asfloat(r11.xy));
	r13.zw = r10.yz;
	r8.xy = asint(asfloat(r13.xz) * float2(0.666000009, 0.666000009));
	r14.x = asint(_PatternArray.Sample(sampler__PatternArray, asfloat(r8.xyz)));
	r14.yzw = asint(float3(0, 0, 1));
	r8.xy = asint(asfloat(r13.yw) * float2(0.666000009, 0.666000009));
	r13.x = asint(_PatternArray.Sample(sampler__PatternArray, asfloat(r8.xyz)));
	r13.yzw = asint(float3(0, 0, 1));
	r11.x = asint(-(asfloat(r11.z)));
	r10.w = asint(asfloat(r10.x) * 0.666000009);
	r11.y = 1059749626;
	r8.xy = asint(asfloat(r10.wy) * asfloat(r11.xy));
	r10.x = asint(_PatternArray.Sample(sampler__PatternArray, asfloat(r8.xyz)));
	r10.yzw = asint(float3(0, 0, 1));
	r11 = asint(asfloat(r12.y) * asfloat(r13));
	r11 = asint(asfloat(r14) * asfloat(r12.x) + asfloat(r11));
	r10 = asint(asfloat(r10) * asfloat(r12.z) + asfloat(r11));
	r1.w = asint(-(asfloat(r10.x)) + asfloat(r10.y));
	r3.w = asint(asfloat(r6.x) * asfloat(r1.w) + asfloat(r10.x));
	r5.w = asint(-(asfloat(r3.w)) + asfloat(r10.z));
	r3.w = asint(asfloat(r6.z) * asfloat(r5.w) + asfloat(r3.w));
	r5.w = asint(-(asfloat(r3.w)) + asfloat(r10.w));
	r3.w = asint(asfloat(r6.w) * asfloat(r5.w) + asfloat(r3.w));
	r5.w = asint(asfloat(r9.y) * -(asfloat(r3.w)) + asfloat(r3.w));
	r6.xyz = asint(-(cb6[1].xyz) + cb6[2].xyz);
	r6.xyz = asint(asfloat(r5.www) * asfloat(r6.xyz) + cb6[1].xyz);
	r5.w = asint(asfloat(r9.z) + cb6[6].w);
	r8.xyz = (float3(0, 1, 2) < asfloat(r5.www)) ? -1 : 0;
	r8.xyz = r8.xyz & int3(1065353216, 1065353216, 1065353216);
	r1.w = asint(asfloat(r8.x) * asfloat(r1.w) + asfloat(r10.x));
	r5.w = asint(-(asfloat(r1.w)) + asfloat(r10.z));
	r1.w = asint(asfloat(r8.y) * asfloat(r5.w) + asfloat(r1.w));
	r5.w = asint(-(asfloat(r1.w)) + asfloat(r10.w));
	r1.w = asint(asfloat(r8.z) * asfloat(r5.w) + asfloat(r1.w));
	r5.w = asint(asfloat(r9.y) * -(asfloat(r1.w)) + asfloat(r1.w));
	r8.xyz = asint(cb6[0].xyz + -(cb6[3].xyz));
	r8.xyz = asint(asfloat(r5.www) * asfloat(r8.xyz) + cb6[3].xyz);
	r5.w = asint(-(asfloat(r2.w)) + r7.z);
	r5.w = asint(asfloat(r9.y) * asfloat(r5.w) + asfloat(r2.w));
	r8.xyz = asint(-(asfloat(r6.xyz)) + asfloat(r8.xyz));
	r6.xyz = asint(asfloat(r5.www) * asfloat(r8.xyz) + asfloat(r6.xyz));
	r5.w = asint(-(asfloat(r3.w)) + 1);
	r5.w = asint(-(asfloat(r3.w)) + asfloat(r5.w));
	r3.w = asint(cb6[7].z * asfloat(r5.w) + asfloat(r3.w));
	r5.w = asint(-(asfloat(r1.w)) + 1);
	r5.w = asint(-(asfloat(r1.w)) + asfloat(r5.w));
	r1.w = asint(cb6[6].x * asfloat(r5.w) + asfloat(r1.w));
	r1.w = asint(-(asfloat(r3.w)) + asfloat(r1.w));
	r1.w = asint(asfloat(r2.w) * asfloat(r1.w) + asfloat(r3.w));
	r8.xy = asint(-(cb6[5].wz) + float2(1, 1));
	r3.w = asint(-(asfloat(r2.w)) + 1);
	r5.w = asint(asfloat(r8.y) * asfloat(r3.w));
	r5.w = asint(asfloat(r2.w) * asfloat(r8.x) + asfloat(r5.w));
	r1.w = asint(saturate(asfloat(r1.w) + asfloat(r5.w)));
	r8.xyz = (float3(0, 1, 2) < cb6[5].yyy) ? -1 : 0;
	r8.xyz = r8.xyz & int3(1065353216, 1065353216, 1065353216);
	r5.w = asint(asfloat(r2.w) * asfloat(r8.x));
	r2.w = asint(-(asfloat(r8.x)) * asfloat(r2.w) + asfloat(r3.w));
	r2.w = asint(asfloat(r8.y) * asfloat(r2.w) + asfloat(r5.w));
	r3.w = asint(-(asfloat(r2.w)) + 1);
	r2.w = asint(asfloat(r8.z) * asfloat(r3.w) + asfloat(r2.w));
	r3.w = r8.w & 1065353216;
	r5.w = (2 < cb6[6].z) ? -1 : 0;
	r5.w = r5.w & 1065353216;
	r6.w = asint(r7.z * asfloat(r9.w));
	r8.xy = asint(-(r7.zw) + float2(1, 1));
	r7.z = -(asfloat(r9.w)) * r7.z + asfloat(r8.x);
	r3.w = asint(asfloat(r3.w) * r7.z + asfloat(r6.w));
	r6.w = asint(-(asfloat(r3.w)) + 1);
	r3.w = asint(asfloat(r5.w) * asfloat(r6.w) + asfloat(r3.w));
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w) + asfloat(r3.w));
	r2.w = asint(r7.y + cb0[9].y);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w));
	r5.xyz = asint(asfloat(r5.xyz) * asfloat(r6.xyz) + -(r4.xyz));
	r4.xyz = asfloat(r1.www) * asfloat(r5.xyz) + r4.xyz;
	r5.xy = asint(i.texcoord.xy * cb0[10].xy + cb0[10].zw);
	r6.x = asint(dot(i.texcoord1.xyz, asfloat(r3.xyz)));
	r6.y = asint(dot(i.texcoord2.xyz, asfloat(r3.xyz)));
	r6.z = asint(dot(i.texcoord3.xyz, asfloat(r3.xyz)));
	r1.w = asint(dot(asfloat(r6.xyz), asfloat(r2.xyz)));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * 1.21000004);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) + 0.300000012);
	r3.x = 1065353216;
	r3.yz = asint(cb6[7].ww);
	r3.xyz = asint(asfloat(r1.www) * asfloat(r3.xyz));
	r9.x = asint(cb6[7].w);
	r9.yz = int2(1052051947, 0);
	r3.xyz = asint(saturate(asfloat(r3.xyz) * asfloat(r9.xyz)));
	r5.x = asint(_Emission.Sample(sampler__Emission, asfloat(r5.xy)));
	r5.yzw = asint(float3(0, 0, 1));
	r5.xyz = asint(asfloat(r5.xyz) * cb0[11].xxx);
	r5.xyz = asint(asfloat(r5.xyz) * cb6[5].xxx + cb6[4].xyz);
	r3.xyz = asint(asfloat(r3.xyz) + asfloat(r5.xyz));
	r1.w = asint(r4.w + -(cb0[11].y));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r1.w = (cb5[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb5[0].y == 1) ? -1 : 0;
		r5.xyz = asint(i.texcoord2.www * cb5[2].xyz);
		r5.xyz = asint(cb5[1].xyz * i.texcoord1.www + asfloat(r5.xyz));
		r5.xyz = asint(cb5[3].xyz * i.texcoord3.www + asfloat(r5.xyz));
		r5.xyz = asint(asfloat(r5.xyz) + cb5[4].xyz);
		r5.xyz = (r1.www != 0) ? r5.xyz : asint(r0.xyz);
		r5.xyz = asint(asfloat(r5.xyz) + -(cb5[6].xyz));
		r5.yzw = asint(asfloat(r5.xyz) * cb5[5].xyz);
		r1.w = asint(asfloat(r5.y) * 0.25 + 0.75);
		r2.w = asint(cb5[0].z * 0.5 + 0.75);
		r5.x = asint(max(asfloat(r1.w), asfloat(r2.w)));
		r5.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r5.xzw)));
		r5.yzw = asint(float3(0, 0, 1));
	} else {
		r5 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r1.w = asint(saturate(dot(asfloat(r5), cb2[46])));
	r2.w = asint(dot(asfloat(r6.xyz), asfloat(r6.xyz)));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r5.xyz = asint(asfloat(r2.www) * asfloat(r6.xyz));
	r2.w = asint(dot(-(asfloat(r2.xyz)), asfloat(r5.xyz)));
	r2.w = asint(asfloat(r2.w) + asfloat(r2.w));
	r6.xyz = asint(asfloat(r5.xyz) * -(asfloat(r2.www)) + -(asfloat(r2.xyz)));
	r8.xzw = asint(asfloat(r1.www) * cb0[2].xyz);
	r1.w = (0 < cb4[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(asfloat(r6.xyz), asfloat(r6.xyz)));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r9.xyz = asint(asfloat(r1.www) * asfloat(r6.xyz));
		r10.xyz = asint(-(r0.xyz) + cb4[0].xyz);
		r10.xyz = asint(asfloat(r10.xyz) / asfloat(r9.xyz));
		r11.xyz = asint(-(r0.xyz) + cb4[1].xyz);
		r11.xyz = asint(asfloat(r11.xyz) / asfloat(r9.xyz));
		r12 = (float3(0, 0, 0) < asfloat(r9.xyz)) ? -1 : 0;
		r10.xyz = (r12.xyz != 0) ? r10.xyz : r11.xyz;
		r1.w = asint(min(asfloat(r10.y), asfloat(r10.x)));
		r1.w = asint(min(asfloat(r10.z), asfloat(r1.w)));
		r10.xyz = asint(r0.xyz + -(cb4[2].xyz));
		r9.xyz = asint(asfloat(r9.xyz) * asfloat(r1.www) + asfloat(r10.xyz));
	} else {
		r9.xyz = r6.xyz;
	}
	r1.w = asint(-(asfloat(r8.y)) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * asfloat(r8.y));
	r1.w = asint(asfloat(r1.w) * 6);
	r9.x = asint(unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, asfloat(r9.xyz), asfloat(r1.w)));
	r9.yzw = asint(float3(0, 0, 1));
	r2.w = asint(asfloat(r9.w) + -1);
	r2.w = asint(cb4[3].w * asfloat(r2.w) + 1);
	r2.w = asint(log2(asfloat(r2.w)));
	r2.w = asint(asfloat(r2.w) * cb4[3].y);
	r2.w = asint(exp2(asfloat(r2.w)));
	r2.w = asint(asfloat(r2.w) * cb4[3].x);
	r10.xyz = asint(asfloat(r9.xyz) * asfloat(r2.www));
	r3.w = (cb4[1].w < 0.999989986) ? -1 : 0;
	if (r3.w != 0) {
		r3.w = (0 < cb4[6].w) ? -1 : 0;
		if (r3.w != 0) {
			r3.w = asint(dot(asfloat(r6.xyz), asfloat(r6.xyz)));
			r3.w = asint(rsqrt(asfloat(r3.w)));
			r11.xyz = asint(asfloat(r3.www) * asfloat(r6.xyz));
			r12 = asint(-(r0.xyz) + cb4[4].xyz);
			r12 = asint(asfloat(r12.xyz) / asfloat(r11.xyz));
			r13.xyz = asint(-(r0.xyz) + cb4[5].xyz);
			r13.xyz = asint(asfloat(r13.xyz) / asfloat(r11.xyz));
			r14.xyz = (float3(0, 0, 0) < asfloat(r11.xyz)) ? -1 : 0;
			r12 = (r14.xyz != 0) ? r12.xyz : r13.xyz;
			r3.w = asint(min(asfloat(r12.y), asfloat(r12.x)));
			r3.w = asint(min(asfloat(r12.z), asfloat(r3.w)));
			r0.xyz = r0.xyz + -(cb4[6].xyz);
			r6.xyz = asint(asfloat(r11.xyz) * asfloat(r3.www) + r0.xyz);
		}
		r6.x = asint(unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, asfloat(r6.xyz), asfloat(r1.w)));
		r6.yzw = asint(float3(0, 0, 1));
		r0.x = asfloat(r6.w) + -1;
		r0.x = cb4[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb4[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb4[7].x;
		r0.xyz = asfloat(r6.xyz) * r0.xxx;
		r6.xyz = asint(asfloat(r2.www) * asfloat(r9.xyz) + -(r0.xyz));
		r10.xyz = asint(cb4[1].www * asfloat(r6.xyz) + r0.xyz);
	}
	r0.xyz = r4.xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991);
	r0.xyz = r7.xxx * r0.xyz + float3(0.0399999991, 0.0399999991, 0.0399999991);
	r1.w = asint(-(r7.x) * 0.959999979 + 0.959999979);
	r4.xyz = asfloat(r1.www) * r4.xyz;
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
	r1.y = asint(asfloat(r1.y) * asfloat(r8.y) + -0.5);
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
	r1.z = asint(asfloat(r8.y) * asfloat(r8.y));
	r1.z = asint(max(asfloat(r1.z), 0.00200000009));
	r2.w = asint(-(asfloat(r1.z)) + 1);
	r3.w = asint(abs(r0.w) * asfloat(r2.w) + asfloat(r1.z));
	r2.w = asint(asfloat(r2.x) * asfloat(r2.w) + asfloat(r1.z));
	r0.w = abs(r0.w) * asfloat(r2.w);
	r0.w = asfloat(r2.x) * asfloat(r3.w) + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r2.w = asint(asfloat(r1.z) * asfloat(r1.z));
	r3.w = asint(asfloat(r2.y) * asfloat(r2.w) + -(asfloat(r2.y)));
	r2.y = asint(asfloat(r3.w) * asfloat(r2.y) + 1);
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
	r1.w = asint(-(asfloat(r1.w)) + r7.w);
	r1.w = asint(saturate(asfloat(r1.w) + 1));
	r2.xyw = asint(asfloat(r1.yyy) * asfloat(r8.xzw));
	r5.xyz = asint(asfloat(r8.xzw) * r0.www);
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r6.xyz = asint(-(r0.xyz) + float3(1, 1, 1));
	r6.xyz = asint(asfloat(r6.xyz) * r0.www + r0.xyz);
	r5.xyz = asint(asfloat(r5.xyz) * asfloat(r6.xyz));
	r2.xyw = asint(r4.xyz * asfloat(r2.xyw) + asfloat(r5.xyz));
	r1.xyz = asint(asfloat(r10.xyz) * asfloat(r1.zzz));
	r4.xyz = -(r0.xyz) + asfloat(r1.www);
	r0.xyz = asfloat(r2.zzz) * r4.xyz + r0.xyz;
	r0.xyz = asfloat(r1.xyz) * r0.xyz + asfloat(r2.xyw);
	o.xyz = asfloat(r3.xyz) + r0.xyz;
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
Texture2D _MetallicRPaintMaskGSmoothnessA;
Texture2D _Normal;
Texture2DArray _PatternArray;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__Diffuse;
SamplerState sampler__LightTexture0;
SamplerState sampler__MetallicRPaintMaskGSmoothnessA;
SamplerState sampler__Normal;
SamplerState sampler__PatternArray;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _UV_VertexPos_Switch;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
float4 _GreenChannelMultiply;
float4 _RedChannelMultiply;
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
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _MetallicRPaintMaskGSmoothnessA_ST;
float4 _TriplanarFalloff;
float4 _PaintMaskOverride;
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

VS_OUT vert(VS_IN i)
{
float4 cb0[17];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(_UV_VertexPos_Switch.x, _UVSwitch.x, _XMultiplier.x, _YMultiplier.x);
cb0[9] = float4(_ZMultiplier.x, _GreenChannelMultiply.x, _RedChannelMultiply.x, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = _texcoord_ST;

float4 cb1[1];
cb1[0] = unity_CameraWorldClipPlanes[0];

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

float4 cb4[8];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;
cb4[7] = _ZBufferParams;


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = 2 * sin(6.28318548 * ((cb1[0].y * cb4[7].y + lerp(lerp(i.texcoord.x, i.texcoord.y, cb0[8].y), i.position.y, cb0[8].x) + 1000 * length(float3(cb2[0].x, cb2[1].x, cb2[2].x))) * cb4[6].y)) - 1;
	float3 t2 = t1 * float3(cb0[9].x, cb0[8].zw);
	float3 t3 = t2.yzx * i.color.x * cb0[9].z + t2.yzx * i.color.y * cb0[9].y + i.position.xyz;
	float4 t4 = t3.x * cb2[0] + t3.y * cb2[1] + t3.z * cb2[2];
	float4 t5 = t4 + cb2[3];
	float4 t6 = i.position.w * cb2[3] + t4;
	float t7 = i.tangent.w * cb2[9].w;
	float3 t8 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t5.x * cb3[17] + t5.y * cb3[18] + t5.z * cb3[19] + t5.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[16].xy + cb0[16].zw;
	o.texcoord1 = float3(normalize(t0.xzy).x, t7 * (normalize(t0.xzy).y * normalize(t8).x - normalize(t0.xzy).z * normalize(t8).y), normalize(t8).z);
	o.texcoord2 = float3(normalize(t0.xzy).z, t7 * (normalize(t0.xzy).x * normalize(t8).y - normalize(t0.xzy).y * normalize(t8).z), normalize(t8).x);
	o.texcoord3 = float3(normalize(t0.xzy).y, t7 * (normalize(t0.xzy).z * normalize(t8).z - normalize(t0.xzy).x * normalize(t8).x), normalize(t8).y);
	o.texcoord4 = i.position.w * cb2[3].xyz + t4.xyz;
	o.texcoord5 = t6.x * cb0[2].xyz + t6.y * cb0[3].xyz + t6.z * cb0[4].xyz + t6.w * cb0[5].xyz;
	o.texcoord6 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[16];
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
cb0[12] = _MetallicRPaintMaskGSmoothnessA_ST;
cb0[13] = float4(_TriplanarFalloff.x, _PaintMaskOverride.x, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, _Cutoff.x, 0.0, 0.0);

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

float4 cb3[8];
cb3[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb3[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb3[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb3[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb3[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb3[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb3[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb3[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

float4 cb4[7];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;

float4 cb5[8];
cb5[0] = _WorldSpaceLightPos0;
cb5[1] = _LightPositionRangeLocal;
cb5[2] = _LightProjectionParams;
cb5[3] = unity_4LightPosX0;
cb5[4] = unity_4LightPosY0;
cb5[5] = unity_4LightPosZ0;
cb5[6] = unity_4LightAtten0;
cb5[7] = unity_LightColor[0];


	float4 o;

	int4 r0;
	int4 r1;
	float4 r2;
	int4 r3;
	float4 r4;
	int4 r5;
	int4 r6;
	float4 r7;
	int4 r8;
	int4 r9;
	int4 r10;
	int4 r11;
	float3 r12;
	int4 r13;
	float4 r14;
	r0.xyz = asint(-(i.texcoord4.xyz) + cb2[0].xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r1.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r2.xyz = -(i.texcoord4.xyz) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asfloat(r1.www) * r2.xyz;
	r3.xy = asint(i.texcoord.xy * cb0[10].xy + cb0[10].zw);
	r3.x = asint(_Normal.Sample(sampler__Normal, asfloat(r3.xy)));
	r3.yzw = asint(float3(0, 0, 1));
	r3.x = asint(asfloat(r3.w) * asfloat(r3.x));
	r3.xy = asint(asfloat(r3.xy) * float2(2, 2) + float2(-1, -1));
	r1.w = asint(dot(asfloat(r3.xy), asfloat(r3.xy)));
	r1.w = asint(min(asfloat(r1.w), 1));
	r1.w = asint(-(asfloat(r1.w)) + 1);
	r3.z = asint(sqrt(asfloat(r1.w)));
	r4.xy = i.texcoord.xy * cb0[11].xy + cb0[11].zw;
	r4.x = _Diffuse.Sample(sampler__Diffuse, r4.xy);
	r4.yzw = float3(0, 0, 1);
	r1.w = (r4.y >= r4.z) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r5.xy = asint(r4.zy);
	r5.zw = int2(-1082130432, 1059760811);
	r6.xy = asint(r4.yz + -(asfloat(r5.xy)));
	r6.zw = int2(1065353216, -1082130432);
	r5 = asint(asfloat(r1.w) * asfloat(r6) + asfloat(r5));
	r1.w = (r4.x >= asfloat(r5.x)) ? -1 : 0;
	r1.w = r1.w & 1065353216;
	r6.xyz = r5.xyw;
	r6.w = asint(r4.x);
	r5.xyw = r6.wyx;
	r5 = asint(-(asfloat(r6)) + asfloat(r5));
	r5 = asint(asfloat(r1.w) * asfloat(r5) + asfloat(r6));
	r1.w = asint(min(asfloat(r5.y), asfloat(r5.w)));
	r1.w = asint(-(asfloat(r1.w)) + asfloat(r5.x));
	r2.w = -(asfloat(r5.y)) + asfloat(r5.w);
	r3.w = asint(asfloat(r1.w) * 6 + 0.000000000100000001);
	r2.w = r2.w / asfloat(r3.w);
	r2.w = r2.w + asfloat(r5.z);
	r3.w = asint(asfloat(r5.x) + 0.000000000100000001);
	r1.w = asint(asfloat(r1.w) / asfloat(r3.w));
	r1.w = asint(asfloat(r1.w) * 0.400000006 + -0.429999977);
	r3.w = asint(asfloat(r5.x) * 0.600000024 + 0.200000003);
	r3.w = asint(asfloat(r3.w) * 1.57999992);
	r5.xyz = asint(abs(r2.www) * float3(0.100000001, 0.100000001, 0.100000001) + float3(2.04500008, 1.71166670, 1.37833333));
	r5.xyz = asint(frac(asfloat(r5.xyz)));
	r5.xyz = asint(asfloat(r5.xyz) * float3(6, 6, 6) + float3(-3, -3, -3));
	r5.xyz = asint(saturate(abs(asfloat(r5.xyz)) + float3(-1, -1, -1)));
	r5.xyz = asint(asfloat(r5.xyz) + float3(-1, -1, -1));
	r5.xyz = asint(asfloat(r1.www) * asfloat(r5.xyz) + float3(1, 1, 1));
	r5.xyz = asint(asfloat(r3.www) * asfloat(r5.xyz));
	r1.w = (3 < cb5[7].x) ? -1 : 0;
	r6.xy = r1.ww & int2(-1065353216, 1065353216);
	r2.w = asfloat(r6.x) + cb5[7].x;
	r6.xzw = (float3(0, 1, 2) < r2.www) ? -1 : 0;
	r6.xzw = r6.xzw & int3(1065353216, 1065353216, 1065353216);
	r7.xy = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
	r7.x = _MetallicRPaintMaskGSmoothnessA.Sample(sampler__MetallicRPaintMaskGSmoothnessA, r7.xy);
	r7.yzw = float3(0, 0, 1);
	r2.w = saturate(r7.z);
	r8 = (float4(3, 0.5, 0, 1) < cb5[6].wzzz) ? -1 : 0;
	r9 = r8.xyxz & int4(1065353216, 1065353216, -1065353216, 1065353216);
	r1.w = (r1.w != 0) ? -1082130432 : -2147483648;
	r1.w = asint(asfloat(r1.w) + asfloat(r9.x));
	r8.z = asint(r2.w * asfloat(r1.w) + asfloat(r6.y));
	r10.xyz = asint(i.texcoord4.yyy * cb3[5].xyz);
	r10.xyz = asint(cb3[4].xyz * i.texcoord4.xxx + asfloat(r10.xyz));
	r10.xyz = asint(cb3[6].xyz * i.texcoord4.zzz + asfloat(r10.xyz));
	r10.xyz = asint(asfloat(r10.xyz) + cb3[7].xyz);
	r11.xyz = asint(i.texcoord2.zzz * cb3[5].xyz);
	r11.xyz = asint(cb3[4].xyz * i.texcoord1.zzz + asfloat(r11.xyz));
	r11.xyz = asint(cb3[6].xyz * i.texcoord3.zzz + asfloat(r11.xyz));
	r12 = log2(abs(asfloat(r11.xyz)));
	r12 = r12.xyz * cb0[13].xxx;
	r12 = exp2(r12.xyz);
	r1.w = asint(r12.y + r12.x);
	r1.w = asint(r12.z + asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) + 0.00000999999975);
	r12 = r12.xyz / asfloat(r1.www);
	r13.xyz = (float3(0, 0, 0) < asfloat(r11.xyz)) ? -1 : 0;
	r11.xyz = (asfloat(r11.xyz) < float3(0, 0, 0)) ? -1 : 0;
	r11.xyz = -(r13.xyz) + r11.xyz;
	r11.xyz = asint((float3)r11.xyz);
	r13.xy = asint(asfloat(r10.zx) * asfloat(r11.xy));
	r13.zw = r10.yz;
	r8.xy = asint(asfloat(r13.xz) * float2(0.666000009, 0.666000009));
	r14.x = _PatternArray.Sample(sampler__PatternArray, asfloat(r8.xyz));
	r14.yzw = float3(0, 0, 1);
	r8.xy = asint(asfloat(r13.yw) * float2(0.666000009, 0.666000009));
	r13.x = asint(_PatternArray.Sample(sampler__PatternArray, asfloat(r8.xyz)));
	r13.yzw = asint(float3(0, 0, 1));
	r11.x = asint(-(asfloat(r11.z)));
	r10.w = asint(asfloat(r10.x) * 0.666000009);
	r11.y = 1059749626;
	r8.xy = asint(asfloat(r10.wy) * asfloat(r11.xy));
	r10.x = asint(_PatternArray.Sample(sampler__PatternArray, asfloat(r8.xyz)));
	r10.yzw = asint(float3(0, 0, 1));
	r11 = asint(r12.y * asfloat(r13));
	r11 = asint(r14 * r12.x + asfloat(r11));
	r10 = asint(asfloat(r10) * r12.z + asfloat(r11));
	r1.w = asint(-(asfloat(r10.x)) + asfloat(r10.y));
	r3.w = asint(asfloat(r6.x) * asfloat(r1.w) + asfloat(r10.x));
	r5.w = asint(-(asfloat(r3.w)) + asfloat(r10.z));
	r3.w = asint(asfloat(r6.z) * asfloat(r5.w) + asfloat(r3.w));
	r5.w = asint(-(asfloat(r3.w)) + asfloat(r10.w));
	r3.w = asint(asfloat(r6.w) * asfloat(r5.w) + asfloat(r3.w));
	r5.w = asint(asfloat(r9.y) * -(asfloat(r3.w)) + asfloat(r3.w));
	r6.xyz = asint(-(cb5[1].xyz) + cb5[2].xyz);
	r6.xyz = asint(asfloat(r5.www) * asfloat(r6.xyz) + cb5[1].xyz);
	r5.w = asint(asfloat(r9.z) + cb5[6].w);
	r8.xyz = (float3(0, 1, 2) < asfloat(r5.www)) ? -1 : 0;
	r8.xyz = r8.xyz & int3(1065353216, 1065353216, 1065353216);
	r1.w = asint(asfloat(r8.x) * asfloat(r1.w) + asfloat(r10.x));
	r5.w = asint(-(asfloat(r1.w)) + asfloat(r10.z));
	r1.w = asint(asfloat(r8.y) * asfloat(r5.w) + asfloat(r1.w));
	r5.w = asint(-(asfloat(r1.w)) + asfloat(r10.w));
	r1.w = asint(asfloat(r8.z) * asfloat(r5.w) + asfloat(r1.w));
	r5.w = asint(asfloat(r9.y) * -(asfloat(r1.w)) + asfloat(r1.w));
	r8.xyz = asint(cb5[0].xyz + -(cb5[3].xyz));
	r8.xyz = asint(asfloat(r5.www) * asfloat(r8.xyz) + cb5[3].xyz);
	r5.w = asint(-(r2.w) + r7.z);
	r5.w = asint(asfloat(r9.y) * asfloat(r5.w) + r2.w);
	r8.xyz = asint(-(asfloat(r6.xyz)) + asfloat(r8.xyz));
	r6.xyz = asint(asfloat(r5.www) * asfloat(r8.xyz) + asfloat(r6.xyz));
	r5.w = asint(asfloat(r3.w) * -2 + 1);
	r3.w = asint(cb5[7].z * asfloat(r5.w) + asfloat(r3.w));
	r5.w = asint(asfloat(r1.w) * -2 + 1);
	r1.w = asint(cb5[6].x * asfloat(r5.w) + asfloat(r1.w));
	r1.w = asint(-(asfloat(r3.w)) + asfloat(r1.w));
	r1.w = asint(r2.w * asfloat(r1.w) + asfloat(r3.w));
	r8.xy = asint(-(cb5[5].wz) + float2(1, 1));
	r3.w = asint(-(r2.w) + 1);
	r5.w = asint(asfloat(r8.y) * asfloat(r3.w));
	r5.w = asint(r2.w * asfloat(r8.x) + asfloat(r5.w));
	r1.w = asint(saturate(asfloat(r1.w) + asfloat(r5.w)));
	r8.xyz = (float3(0, 1, 2) < cb5[5].yyy) ? -1 : 0;
	r8.xyz = r8.xyz & int3(1065353216, 1065353216, 1065353216);
	r5.w = asint(r2.w * asfloat(r8.x));
	r2.w = -(asfloat(r8.x)) * r2.w + asfloat(r3.w);
	r2.w = asfloat(r8.y) * r2.w + asfloat(r5.w);
	r3.w = asint(-(r2.w) + 1);
	r2.w = asfloat(r8.z) * asfloat(r3.w) + r2.w;
	r3.w = r8.w & 1065353216;
	r5.w = (2 < cb5[6].z) ? -1 : 0;
	r5.w = r5.w & 1065353216;
	r6.w = asint(r7.z * asfloat(r9.w));
	r8.xy = asint(-(r7.zw) + float2(1, 1));
	r7.z = -(asfloat(r9.w)) * r7.z + asfloat(r8.x);
	r3.w = asint(asfloat(r3.w) * r7.z + asfloat(r6.w));
	r6.w = asint(-(asfloat(r3.w)) + 1);
	r3.w = asint(asfloat(r5.w) * asfloat(r6.w) + asfloat(r3.w));
	r1.w = asint(asfloat(r1.w) * r2.w + asfloat(r3.w));
	r2.w = r7.y + cb0[13].y;
	r1.w = asint(asfloat(r1.w) * r2.w);
	r5.xyz = asint(asfloat(r5.xyz) * asfloat(r6.xyz) + -(r4.xyz));
	r4.xyz = asfloat(r1.www) * asfloat(r5.xyz) + r4.xyz;
	r1.w = asint(r4.w + -(cb0[15].y));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r5.xyz = asint(i.texcoord4.yyy * cb0[3].xyz);
	r5.xyz = asint(cb0[2].xyz * i.texcoord4.xxx + asfloat(r5.xyz));
	r5.xyz = asint(cb0[4].xyz * i.texcoord4.zzz + asfloat(r5.xyz));
	r5.xyz = asint(asfloat(r5.xyz) + cb0[5].xyz);
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r6.xyz = asint(i.texcoord4.yyy * cb4[2].xyz);
		r6.xyz = asint(cb4[1].xyz * i.texcoord4.xxx + asfloat(r6.xyz));
		r6.xyz = asint(cb4[3].xyz * i.texcoord4.zzz + asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r6.xyz) + cb4[4].xyz);
		r6.xyz = (r1.www != 0) ? r6.xyz : asint(i.texcoord4.xyz);
		r6.xyz = asint(asfloat(r6.xyz) + -(cb4[6].xyz));
		r6.yzw = asint(asfloat(r6.xyz) * cb4[5].xyz);
		r1.w = asint(asfloat(r6.y) * 0.25 + 0.75);
		r2.w = cb4[0].z * 0.5 + 0.75;
		r6.x = asint(max(asfloat(r1.w), r2.w));
		r6.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r6.xzw)));
		r6.yzw = asint(float3(0, 0, 1));
	} else {
		r6 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r1.w = asint(saturate(dot(asfloat(r6), cb2[46])));
	r2.w = dot(asfloat(r5.xyz), asfloat(r5.xyz));
	r5.x = asint(_LightTexture0.Sample(sampler__LightTexture0, r2.ww));
	r5.yzw = asint(float3(0, 0, 1));
	r1.w = asint(asfloat(r1.w) * asfloat(r5.x));
	r5.x = asint(dot(i.texcoord1.xyz, asfloat(r3.xyz)));
	r5.y = asint(dot(i.texcoord2.xyz, asfloat(r3.xyz)));
	r5.z = asint(dot(i.texcoord3.xyz, asfloat(r3.xyz)));
	r2.w = dot(asfloat(r5.xyz), asfloat(r5.xyz));
	r2.w = rsqrt(r2.w);
	r3.xyz = asint(r2.www * asfloat(r5.xyz));
	r5.xyz = asint(asfloat(r1.www) * cb0[6].xyz);
	r6.xyz = asint(r4.xyz + float3(-0.0399999991, -0.0399999991, -0.0399999991));
	r6.xyz = asint(r7.xxx * asfloat(r6.xyz) + float3(0.0399999991, 0.0399999991, 0.0399999991));
	r1.w = asint(-(r7.x) * 0.959999979 + 0.959999979);
	r4.xyz = asfloat(r1.www) * r4.xyz;
	r0.xyz = asint(asfloat(r0.xyz) * asfloat(r0.www) + r2.xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(max(asfloat(r0.w), 0.00100000005));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r0.w = asint(dot(asfloat(r3.xyz), r2.xyz));
	r1.w = asint(saturate(dot(asfloat(r3.xyz), asfloat(r1.xyz))));
	r2.x = saturate(dot(asfloat(r3.xyz), asfloat(r0.xyz)));
	r0.x = asint(saturate(dot(asfloat(r1.xyz), asfloat(r0.xyz))));
	r0.y = asint(asfloat(r0.x) + asfloat(r0.x));
	r0.y = asint(asfloat(r0.x) * asfloat(r0.y));
	r0.y = asint(asfloat(r0.y) * asfloat(r8.y) + -0.5);
	r0.z = asint(-(asfloat(r1.w)) + 1);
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
	r0.z = asint(asfloat(r8.y) * asfloat(r8.y));
	r0.z = asint(max(asfloat(r0.z), 0.00200000009));
	r1.x = asint(-(asfloat(r0.z)) + 1);
	r1.y = asint(abs(asfloat(r0.w)) * asfloat(r1.x) + asfloat(r0.z));
	r1.x = asint(asfloat(r1.w) * asfloat(r1.x) + asfloat(r0.z));
	r0.w = asint(abs(asfloat(r0.w)) * asfloat(r1.x));
	r0.w = asint(asfloat(r1.w) * asfloat(r1.y) + asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) + 0.00000999999975);
	r0.w = asint(0.5 / asfloat(r0.w));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
	r1.x = asint(r2.x * asfloat(r0.z) + -(r2.x));
	r1.x = asint(asfloat(r1.x) * r2.x + 1);
	r0.z = asint(asfloat(r0.z) * 0.318309873);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x) + 0.000000100000001);
	r0.z = asint(asfloat(r0.z) / asfloat(r1.x));
	r0.z = asint(asfloat(r0.z) * asfloat(r0.w));
	r0.z = asint(asfloat(r0.z) * 3.14159274);
	r0.yz = asint(asfloat(r1.ww) * asfloat(r0.yz));
	r0.z = asint(max(asfloat(r0.z), 0));
	r0.w = asint(dot(asfloat(r6.xyz), asfloat(r6.xyz)));
	r0.w = (asfloat(r0.w) != 0) ? -1 : 0;
	r0.w = r0.w & 1065353216;
	r0.z = asint(asfloat(r0.w) * asfloat(r0.z));
	r1.xyz = asint(asfloat(r0.yyy) * asfloat(r5.xyz));
	r0.yzw = asint(asfloat(r5.xyz) * asfloat(r0.zzz));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r1.w = asint(asfloat(r0.x) * asfloat(r0.x));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = asint(asfloat(r0.x) * asfloat(r1.w));
	r2.xyz = -(asfloat(r6.xyz)) + float3(1, 1, 1);
	r2.xyz = r2.xyz * asfloat(r0.xxx) + asfloat(r6.xyz);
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
Texture2D _Emission;
Texture2D _MetallicRPaintMaskGSmoothnessA;
Texture2D _Normal;
Texture2DArray _PatternArray;

SamplerState sampler__Diffuse;
SamplerState sampler__Emission;
SamplerState sampler__MetallicRPaintMaskGSmoothnessA;
SamplerState sampler__Normal;
SamplerState sampler__PatternArray;

float4 _UV_VertexPos_Switch;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
float4 _GreenChannelMultiply;
float4 _RedChannelMultiply;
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
float4 _WindSpeed;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _MetallicRPaintMaskGSmoothnessA_ST;
float4 _TriplanarFalloff;
float4 _PaintMaskOverride;
float4 _Emission_ST;
float4 _EmissionMultiplier;
float4 _Cutoff;
float4 _Side1_Pattern;
float4 _Side2_Base;
float4 _Side2_Pattern;
float4 _Side1_Base;
float4 _BuildingEmission;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[13];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_UV_VertexPos_Switch.x, _UVSwitch.x, _XMultiplier.x, _YMultiplier.x);
cb0[5] = float4(_ZMultiplier.x, _GreenChannelMultiply.x, _RedChannelMultiply.x, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
cb0[12] = _texcoord_ST;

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

float4 cb4[8];
cb4[0] = float4(0.0, 0.0, 0.0, 0.0);
cb4[1] = float4(0.0, 0.0, 0.0, 0.0);
cb4[2] = float4(0.0, 0.0, 0.0, 0.0);
cb4[3] = float4(0.0, 0.0, 0.0, 0.0);
cb4[4] = float4(0.0, 0.0, 0.0, 0.0);
cb4[5] = float4(0.0, 0.0, 0.0, 0.0);
cb4[6] = float4(0.0, _Waves.x, 0.0, 0.0);
cb4[7] = float4(0.0, _WindSpeed.x, 0.0, 0.0);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb2[0].xyz + i.tangent.y * cb2[1].xyz + i.tangent.z * cb2[2].xyz;
	float t1 = 2 * sin(6.28318548 * ((cb1[0].y * cb4[7].y + lerp(lerp(i.texcoord.x, i.texcoord.y, cb0[4].y), i.position.y, cb0[4].x) + 1000 * length(float3(cb2[0].x, cb2[1].x, cb2[2].x))) * cb4[6].y)) - 1;
	float3 t2 = t1 * float3(cb0[5].x, cb0[4].zw);
	float3 t3 = t2.yzx * i.color.x * cb0[5].z + t2.yzx * i.color.y * cb0[5].y + i.position.xyz;
	float t4 = i.tangent.w * cb2[9].w;
	float4 t5 = t3.x * cb2[0] + t3.y * cb2[1];
	float3 t6 = t3.z * cb2[2].xyz + t5.xyz;
	float4 t7 = float4(t6, t3.z * cb2[2].w + t5.w) + cb2[3];
	float3 t8 = float3(dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz), dot(i.normal, cb2[4].xyz));
	o.sv_position = t7.x * cb3[17] + t7.y * cb3[18] + t7.z * cb3[19] + t7.w * cb3[20];
	o.texcoord = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t0.xzy).y * normalize(t8).x - normalize(t0.xzy).z * normalize(t8).y), normalize(t8).z, i.position.w * cb2[3].x + t6.x);
	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t0.xzy).x * normalize(t8).y - normalize(t0.xzy).y * normalize(t8).z), normalize(t8).x, i.position.w * cb2[3].y + t6.y);
	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t0.xzy).z * normalize(t8).z - normalize(t0.xzy).x * normalize(t8).x), normalize(t8).y, i.position.w * cb2[3].z + t6.z);
	o.texcoord5 = 0;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _Normal_ST;
cb0[7] = _Diffuse_ST;
cb0[8] = _MetallicRPaintMaskGSmoothnessA_ST;
cb0[9] = float4(_TriplanarFalloff.x, _PaintMaskOverride.x, 0.0, 0.0);
cb0[10] = _Emission_ST;
cb0[11] = float4(_EmissionMultiplier.x, _Cutoff.x, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _Side1_Pattern;
cb1[1] = _Side2_Base;
cb1[2] = _Side2_Pattern;
cb1[3] = _Side1_Base;
cb1[4] = _BuildingEmission;

float4 cb2[8];
cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
cb2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

float4 cb3[8];
cb3[0] = _Time;
cb3[1] = _SinTime;
cb3[2] = _CosTime;
cb3[3] = unity_DeltaTime;
cb3[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb3[5] = _ProjectionParams;
cb3[6] = _ScreenParams;
cb3[7] = _ZBufferParams;


	PS_OUT o;

	int4 r0;
	int4 r1;
	int4 r2;
	int4 r3;
	int4 r4;
	int3 r5;
	int4 r6;
	int4 r7;
	int3 r8;
	float4 r9;
	r0.xy = asint(i.texcoord.xy * cb0[7].xy + cb0[7].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.w = asint(asfloat(r0.w) + -(cb0[11].y));
	r0.w = (asfloat(r0.w) < 0) ? -1 : 0;
	if (r0.w != 0) discard;
	r1.xyz = asint(i.texcoord2.zzz * cb2[5].xyz);
	r1.xyz = asint(cb2[4].xyz * i.texcoord1.zzz + asfloat(r1.xyz));
	r1.xyz = asint(cb2[6].xyz * i.texcoord3.zzz + asfloat(r1.xyz));
	r2.xyz = asint(log2(abs(asfloat(r1.xyz))));
	r2.xyz = asint(asfloat(r2.xyz) * cb0[9].xxx);
	r2.xyz = asint(exp2(asfloat(r2.xyz)));
	r0.w = asint(asfloat(r2.y) + asfloat(r2.x));
	r0.w = asint(asfloat(r2.z) + asfloat(r0.w));
	r0.w = asint(asfloat(r0.w) + 0.00000999999975);
	r2.xyz = asint(asfloat(r2.xyz) / asfloat(r0.www));
	r3.xyz = (float3(0, 0, 0) < asfloat(r1.xyz)) ? -1 : 0;
	r1.xyz = (asfloat(r1.xyz) < float3(0, 0, 0)) ? -1 : 0;
	r1.xyz = -(r3.xyz) + r1.xyz;
	r1.xyz = asint((float3)r1.xyz);
	r3.xyz = asint(i.texcoord2.www * cb2[5].xyz);
	r3.xyz = asint(cb2[4].xyz * i.texcoord1.www + asfloat(r3.xyz));
	r3.xyz = asint(cb2[6].xyz * i.texcoord3.www + asfloat(r3.xyz));
	r3.xyz = asint(asfloat(r3.xyz) + cb2[7].xyz);
	r4.xy = asint(asfloat(r1.xy) * asfloat(r3.zx));
	r1.x = asint(-(asfloat(r1.z)));
	r4.zw = r3.yz;
	r5.xy = asint(asfloat(r4.yw) * float2(0.666000009, 0.666000009));
	r4.xy = asint(asfloat(r4.xz) * float2(0.666000009, 0.666000009));
	r0.w = (3 < cb3[7].x) ? -1 : 0;
	r1.zw = r0.ww & int2(-1065353216, 1065353216);
	r0.w = (r0.w != 0) ? -1082130432 : -2147483648;
	r6 = (float4(3, 0.5, 0, 1) < cb3[6].wzzz) ? -1 : 0;
	r7 = r6.xyxz & int4(1065353216, 1065353216, -1065353216, 1065353216);
	r2.w = r6.w & 1065353216;
	r0.w = asint(asfloat(r0.w) + asfloat(r7.x));
	r6.xy = asint(i.texcoord.xy * cb0[8].xy + cb0[8].zw);
	r6.x = asint(_MetallicRPaintMaskGSmoothnessA.Sample(sampler__MetallicRPaintMaskGSmoothnessA, asfloat(r6.xy)));
	r6.yzw = asint(float3(0, 0, 1));
	r3.z = asint(saturate(asfloat(r6.z)));
	r4.z = asint(asfloat(r3.z) * asfloat(r0.w) + asfloat(r1.w));
	r0.w = asint(asfloat(r1.z) + cb3[7].x);
	r8 = (float3(0, 1, 2) < asfloat(r0.www)) ? -1 : 0;
	r8 = r8.xyz & int3(1065353216, 1065353216, 1065353216);
	r5.z = r4.z;
	r4.x = asint(_PatternArray.Sample(sampler__PatternArray, asfloat(r4.xyz)));
	r4.yzw = asint(float3(0, 0, 1));
	r9.x = _PatternArray.Sample(sampler__PatternArray, asfloat(r5.xyz));
	r9.yzw = float3(0, 0, 1);
	r9 = asfloat(r2.y) * r9;
	r4 = asint(asfloat(r4) * asfloat(r2.x) + r9);
	r3.w = asint(asfloat(r3.x) * 0.666000009);
	r1.y = 1059749626;
	r5.xy = asint(asfloat(r1.xy) * asfloat(r3.wy));
	r1.x = asint(_PatternArray.Sample(sampler__PatternArray, asfloat(r5.xyz)));
	r1.yzw = asint(float3(0, 0, 1));
	r1 = asint(asfloat(r1) * asfloat(r2.z) + asfloat(r4));
	r0.w = asint(-(asfloat(r1.x)) + asfloat(r1.y));
	r1.y = asint(asfloat(r7.z) + cb3[6].w);
	r2.xyz = (float3(0, 1, 2) < asfloat(r1.yyy)) ? -1 : 0;
	r2.xyz = r2.xyz & int3(1065353216, 1065353216, 1065353216);
	r1.y = asint(asfloat(r2.x) * asfloat(r0.w) + asfloat(r1.x));
	r0.w = asint(asfloat(r8.x) * asfloat(r0.w) + asfloat(r1.x));
	r1.x = asint(-(asfloat(r1.y)) + asfloat(r1.z));
	r1.x = asint(asfloat(r2.y) * asfloat(r1.x) + asfloat(r1.y));
	r1.y = asint(-(asfloat(r1.x)) + asfloat(r1.w));
	r1.x = asint(asfloat(r2.z) * asfloat(r1.y) + asfloat(r1.x));
	r1.y = asint(-(asfloat(r1.x)) + 1);
	r1.y = asint(-(asfloat(r1.x)) + asfloat(r1.y));
	r1.y = asint(cb3[6].x * asfloat(r1.y) + asfloat(r1.x));
	r1.x = asint(asfloat(r7.y) * -(asfloat(r1.x)) + asfloat(r1.x));
	r1.z = asint(-(asfloat(r0.w)) + asfloat(r1.z));
	r0.w = asint(asfloat(r8.y) * asfloat(r1.z) + asfloat(r0.w));
	r1.z = asint(-(asfloat(r0.w)) + asfloat(r1.w));
	r0.w = asint(asfloat(r8.z) * asfloat(r1.z) + asfloat(r0.w));
	r1.z = asint(-(asfloat(r0.w)) + 1);
	r1.z = asint(-(asfloat(r0.w)) + asfloat(r1.z));
	r1.z = asint(cb3[7].z * asfloat(r1.z) + asfloat(r0.w));
	r0.w = asint(asfloat(r7.y) * -(asfloat(r0.w)) + asfloat(r0.w));
	r1.y = asint(-(asfloat(r1.z)) + asfloat(r1.y));
	r1.y = asint(asfloat(r3.z) * asfloat(r1.y) + asfloat(r1.z));
	r1.zw = asint(-(cb3[5].wz) + float2(1, 1));
	r2.x = asint(-(asfloat(r3.z)) + 1);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.x));
	r1.z = asint(asfloat(r3.z) * asfloat(r1.z) + asfloat(r1.w));
	r1.y = asint(saturate(asfloat(r1.z) + asfloat(r1.y)));
	r1.z = asint(-(asfloat(r6.z)) + 1);
	r1.z = asint(-(asfloat(r7.w)) * asfloat(r6.z) + asfloat(r1.z));
	r1.w = asint(asfloat(r6.z) * asfloat(r7.w));
	r1.z = asint(asfloat(r2.w) * asfloat(r1.z) + asfloat(r1.w));
	r1.w = asint(-(asfloat(r1.z)) + 1);
	r2.y = (2 < cb3[6].z) ? -1 : 0;
	r2.y = r2.y & 1065353216;
	r1.z = asint(asfloat(r2.y) * asfloat(r1.w) + asfloat(r1.z));
	r2.yzw = (float3(0, 1, 2) < cb3[5].yyy) ? -1 : 0;
	r2.yzw = r2.yzw & int3(1065353216, 1065353216, 1065353216);
	r1.w = asint(-(asfloat(r2.y)) * asfloat(r3.z) + asfloat(r2.x));
	r2.x = asint(asfloat(r3.z) * asfloat(r2.y));
	r1.w = asint(asfloat(r2.z) * asfloat(r1.w) + asfloat(r2.x));
	r2.x = asint(-(asfloat(r1.w)) + 1);
	r1.w = asint(asfloat(r2.w) * asfloat(r2.x) + asfloat(r1.w));
	r1.y = asint(asfloat(r1.y) * asfloat(r1.w) + asfloat(r1.z));
	r1.z = asint(asfloat(r6.y) + cb0[9].y);
	r1.y = asint(asfloat(r1.z) * asfloat(r1.y));
	r2.zw = int2(-1082130432, 1059760811);
	r4.zw = int2(1065353216, -1082130432);
	r2.xy = r0.zy;
	r4.xy = asint(asfloat(r0.yz) + -(asfloat(r2.xy)));
	r1.z = (asfloat(r2.y) >= asfloat(r0.z)) ? -1 : 0;
	r1.z = r1.z & 1065353216;
	r2 = asint(asfloat(r1.z) * asfloat(r4.xywz) + asfloat(r2.xywz));
	r1.z = (asfloat(r0.x) >= asfloat(r2.x)) ? -1 : 0;
	r1.z = r1.z & 1065353216;
	r4.z = r2.w;
	r2.w = r0.x;
	r4.xyw = r2.wyx;
	r4 = asint(-(asfloat(r2)) + asfloat(r4));
	r2 = asint(asfloat(r1.z) * asfloat(r4) + asfloat(r2));
	r1.z = asint(min(asfloat(r2.y), asfloat(r2.w)));
	r1.z = asint(-(asfloat(r1.z)) + asfloat(r2.x));
	r1.w = asint(asfloat(r1.z) * 6 + 0.000000000100000001);
	r2.y = asint(-(asfloat(r2.y)) + asfloat(r2.w));
	r1.w = asint(asfloat(r2.y) / asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) + asfloat(r2.z));
	r2.yzw = asint(abs(asfloat(r1.www)) * float3(0.100000001, 0.100000001, 0.100000001) + float3(2.04500008, 1.71166670, 1.37833333));
	r2.yzw = asint(frac(asfloat(r2.yzw)));
	r2.yzw = asint(asfloat(r2.yzw) * float3(6, 6, 6) + float3(-3, -3, -3));
	r2.yzw = asint(saturate(abs(asfloat(r2.yzw)) + float3(-1, -1, -1)));
	r2.yzw = asint(asfloat(r2.yzw) + float3(-1, -1, -1));
	r1.w = asint(asfloat(r2.x) + 0.000000000100000001);
	r2.x = asint(asfloat(r2.x) * 0.600000024 + 0.200000003);
	r2.x = asint(asfloat(r2.x) * 1.57999992);
	r1.z = asint(asfloat(r1.z) / asfloat(r1.w));
	r1.z = asint(asfloat(r1.z) * 0.400000006 + -0.429999977);
	r2.yzw = asint(asfloat(r1.zzz) * asfloat(r2.yzw) + float3(1, 1, 1));
	r2.xyz = asint(asfloat(r2.yzw) * asfloat(r2.xxx));
	r1.z = asint(-(asfloat(r3.z)) + asfloat(r6.z));
	r1.z = asint(asfloat(r7.y) * asfloat(r1.z) + asfloat(r3.z));
	r3.xyz = asint(cb3[0].xyz + -(cb3[3].xyz));
	r3.xyz = asint(asfloat(r1.xxx) * asfloat(r3.xyz) + cb3[3].xyz);
	r4.xyz = asint(-(cb3[1].xyz) + cb3[2].xyz);
	r4.xyz = asint(asfloat(r0.www) * asfloat(r4.xyz) + cb3[1].xyz);
	r3.xyz = asint(asfloat(r3.xyz) + -(asfloat(r4.xyz)));
	r1.xzw = asint(asfloat(r1.zzz) * asfloat(r3.xyz) + asfloat(r4.xyz));
	r1.xzw = asint(asfloat(r2.xyz) * asfloat(r1.xzw) + -(asfloat(r0.xyz)));
	r0.xyz = asint(asfloat(r1.yyy) * asfloat(r1.xzw) + asfloat(r0.xyz));
	r0.w = asint(-(asfloat(r6.x)) * 0.959999979 + 0.959999979);
	o.sv_target.xyz = asfloat(r0.www) * asfloat(r0.xyz);
	r0.xyz = asint(asfloat(r0.xyz) + float3(-0.0399999991, -0.0399999991, -0.0399999991));
	o.sv_target1.xyz = asfloat(r6.xxx) * asfloat(r0.xyz) + float3(0.0399999991, 0.0399999991, 0.0399999991);
	o.sv_target1.w = asfloat(r6.w);
	o.sv_target.w = 1;
	r0.xy = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r0.x = asint(_Normal.Sample(sampler__Normal, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.w) * asfloat(r0.x));
	r0.xy = asint(asfloat(r0.xy) * float2(2, 2) + float2(-1, -1));
	r0.w = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.w = asint(min(asfloat(r0.w), 1));
	r0.w = asint(-(asfloat(r0.w)) + 1);
	r0.z = asint(sqrt(asfloat(r0.w)));
	r1.x = asint(dot(i.texcoord1.xyz, asfloat(r0.xyz)));
	r1.y = asint(dot(i.texcoord2.xyz, asfloat(r0.xyz)));
	r1.z = asint(dot(i.texcoord3.xyz, asfloat(r0.xyz)));
	r0.x = asint(dot(asfloat(r1.xyz), asfloat(r1.xyz)));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r0.xyz = asint(asfloat(r0.xxx) * asfloat(r1.xyz));
	o.sv_target2.xyz = asfloat(r0.xyz) * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target2.w = 1;
	r0.x = asint(i.texcoord1.w);
	r0.y = asint(i.texcoord2.w);
	r0.z = asint(i.texcoord3.w);
	r0.xyz = asint(-(asfloat(r0.xyz)) + cb1[4].xyz);
	r0.w = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.w = asint(rsqrt(asfloat(r0.w)));
	r0.xyz = asint(asfloat(r0.www) * asfloat(r0.xyz));
	r0.x = asint(dot(asfloat(r1.xyz), asfloat(r0.xyz)));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.x = asint(log2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * 1.21000004);
	r0.x = asint(exp2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) + 0.300000012);
	r1.x = 1065353216;
	r1.yz = asint(cb3[7].ww);
	r0.xyz = asint(asfloat(r0.xxx) * asfloat(r1.xyz));
	r1.x = asint(cb3[7].w);
	r1.yz = int2(1052051947, 0);
	r0.xyz = asint(saturate(asfloat(r0.xyz) * asfloat(r1.xyz)));
	r1.xy = asint(i.texcoord.xy * cb0[10].xy + cb0[10].zw);
	r1.x = asint(_Emission.Sample(sampler__Emission, asfloat(r1.xy)));
	r1.yzw = asint(float3(0, 0, 1));
	r1.xyz = asint(asfloat(r1.xyz) * cb0[11].xxx);
	r1.xyz = asint(asfloat(r1.xyz) * cb3[5].xxx + cb3[4].xyz);
	r0.xyz = asint(asfloat(r0.xyz) + asfloat(r1.xyz));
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

Texture2D _Diffuse;

SamplerState sampler__Diffuse;

float4 _UV_VertexPos_Switch;
float4 _UVSwitch;
float4 _XMultiplier;
float4 _YMultiplier;
float4 _ZMultiplier;
float4 _GreenChannelMultiply;
float4 _RedChannelMultiply;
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
cb0[4] = float4(_UV_VertexPos_Switch.x, _UVSwitch.x, _XMultiplier.x, _YMultiplier.x);
cb0[5] = float4(_ZMultiplier.x, _GreenChannelMultiply.x, _RedChannelMultiply.x, 0.0);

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

float4 cb6[8];
cb6[0] = float4(0.0, 0.0, 0.0, 0.0);
cb6[1] = float4(0.0, 0.0, 0.0, 0.0);
cb6[2] = float4(0.0, 0.0, 0.0, 0.0);
cb6[3] = float4(0.0, 0.0, 0.0, 0.0);
cb6[4] = float4(0.0, 0.0, 0.0, 0.0);
cb6[5] = float4(0.0, 0.0, 0.0, 0.0);
cb6[6] = float4(0.0, _Waves.x, 0.0, 0.0);
cb6[7] = float4(0.0, _WindSpeed.x, 0.0, 0.0);


	VS_OUT o;

	float3 t0 = i.tangent.x * cb4[0].xyz + i.tangent.y * cb4[1].xyz + i.tangent.z * cb4[2].xyz;
	float t1 = dot(i.normal, cb4[6].xyz);
	float t2 = dot(i.normal, cb4[4].xyz);
	float t3 = dot(i.normal, cb4[5].xyz);
	float t4 = 2 * sin(6.28318548 * ((cb1[0].y * cb6[7].y + lerp(lerp(i.texcoord.x, i.texcoord.y, cb0[4].y), i.position.y, cb0[4].x) + 1000 * length(float3(cb4[0].x, cb4[1].x, cb4[2].x))) * cb6[6].y)) - 1;
	float3 t5 = t4 * float3(cb0[5].x, cb0[4].zw);
	float3 t6 = t5.yzx * i.color.x * cb0[5].z + t5.yzx * i.color.y * cb0[5].y + i.position.xyz;
	float4 t7 = t6.x * cb4[0] + t6.y * cb4[1] + t6.z * cb4[2] + i.position.w * cb4[3];
	float3 t8 = cb2[0].xyz - t7.xyz * cb2[0].w;
	float t9 = dot(normalize(float3(t2, t3, t1)), normalize(t8));
	float t10 = sqrt(1 - t9 * t9) * cb3[5].z;
	float3 t11 = cb3[5].z != 0 ? t7.xyz - t10 * normalize(float3(t2, t3, t1)) : t7.xyz;
	float4 t12 = t11.x * cb5[17] + t11.y * cb5[18] + t11.z * cb5[19];
	float t13 = i.tangent.w * cb4[9].w;
	float4 t14 = t7.w * cb5[20];
	float2 t15 = t12.zw + t14.zw;
	float t16 = t15.x + max(min(cb3[5].x / t15.y, 0), -1);
	float3 t17 = t6.x * cb4[0].xyz + t6.y * cb4[1].xyz + t6.z * cb4[2].xyz;
	o.sv_position = float4(t12.xy + t14.xy, lerp(t16, min(t15.y, t16), cb3[5].y), t15.y);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = float4(normalize(t0.xzy).x, t13 * (normalize(float3(t1, t2, t3)).z * normalize(t0.xzy).y - normalize(float3(t1, t2, t3)).x * normalize(t0.xzy).z), normalize(float3(t1, t2, t3)).y, i.position.w * cb4[3].x + t17.x);
	o.texcoord3 = float4(normalize(t0.xzy).z, t13 * (normalize(float3(t1, t2, t3)).x * normalize(t0.xzy).x - normalize(float3(t1, t2, t3)).y * normalize(t0.xzy).y), normalize(float3(t1, t2, t3)).z, i.position.w * cb4[3].y + t17.y);
	o.texcoord4 = float4(normalize(t0.xzy).y, t13 * (normalize(float3(t1, t2, t3)).y * normalize(t0.xzy).z - normalize(float3(t1, t2, t3)).z * normalize(t0.xzy).x), normalize(float3(t1, t2, t3)).x, i.position.w * cb4[3].z + t17.z);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[12];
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
cb0[11] = float4(0.0, _Cutoff.x, 0.0, 0.0);


	float4 o;

	int4 r0;
	r0.xy = asint(i.texcoord1.xy * cb0[7].xy + cb0[7].zw);
	r0.x = asint(_Diffuse.Sample(sampler__Diffuse, asfloat(r0.xy)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.w) + -(cb0[11].y));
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
