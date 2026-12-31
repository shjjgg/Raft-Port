Shader "CaravanIslandRocks"
{
    Properties
{
		_TopDiffuse ("Top Diffuse", 2D) = "white" {}
		_TopNormal ("Top Normal", 2D) = "bump" {}
		_Top_Smoothness ("Top_Smoothness", 2D) = "white" {}
		_SideDiffuse ("Side Diffuse", 2D) = "white" {}
		_SideNormal ("Side Normal", 2D) = "bump" {}
		_Side_Smoothness ("Side_Smoothness", 2D) = "white" {}
		_SideNormalScale ("Side Normal Scale", Range(0, 1)) = 1
		_MainNormal ("Main Normal", 2D) = "bump" {}
		_TopTile ("TopTile", Range(0, 10)) = 1
		_SideTile ("SideTile", Range(0, 10)) = 1
		_Top_Position ("Top_Position", Range(-2, 2)) = 0
		_Top_Sharpness ("Top_Sharpness", Range(0, 4)) = 0
		_Smoothness_Multiplyer ("Smoothness_Multiplyer", Range(0, 1)) = 0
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

Texture2D _MainNormal;
Texture2D _SideDiffuse;
Texture2D _SideNormal;
Texture2D _Side_Smoothness;
Texture2D _TopDiffuse;
Texture2D _TopNormal;
Texture2D _Top_Smoothness;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__MainNormal;
SamplerState sampler__SideDiffuse;
SamplerState sampler__SideNormal;
SamplerState sampler__Side_Smoothness;
SamplerState sampler__TopDiffuse;
SamplerState sampler__TopNormal;
SamplerState sampler__Top_Smoothness;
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
float4 _SideTile;
float4 _SideNormalScale;
float4 _TopTile;
float4 _Top_Sharpness;
float4 _Top_Position;
float4 _MainNormal_ST;
float4 _Smoothness_Multiplyer;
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
	o.texcoord = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t2.xzy).y * normalize(t4).x - normalize(t2.xzy).z * normalize(t4).y), normalize(t4).z, i.position.w * cb1[3].x + t0.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t2.xzy).x * normalize(t4).y - normalize(t2.xzy).y * normalize(t4).z), normalize(t4).x, i.position.w * cb1[3].y + t0.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t2.xzy).z * normalize(t4).z - normalize(t2.xzy).x * normalize(t4).x), normalize(t4).y, i.position.w * cb1[3].z + t0.z);
	o.texcoord6 = 0;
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
cb0[4] = float4(_SideTile.x, _SideNormalScale.x, _TopTile.x, _Top_Sharpness.x);
cb0[5] = float4(_Top_Position.x, 0.0, 0.0, 0.0);
cb0[6] = _MainNormal_ST;
cb0[7] = float4(_Smoothness_Multiplyer.x, 0.0, 0.0, 0.0);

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
	float4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	int4 r5;
	int4 r6;
	int4 r7;
	float4 r8;
	float4 r9;
	int4 r10;
	float4 r11;
	int4 r12;
	float4 r13;
	float4 r14;
	float4 r15;
	r0.x = i.texcoord1.w;
	r0.y = i.texcoord2.w;
	r0.z = i.texcoord3.w;
	r1.xyz = -(r0.xyz) + cb1[4].xyz;
	r0.w = dot(r1.xyz, r1.xyz);
	r0.w = rsqrt(r0.w);
	r2.xyz = asint(r0.www * r1.xyz);
	r3.x = i.texcoord1.z;
	r3.y = i.texcoord2.z;
	r3.z = i.texcoord3.z;
	r4.xyz = abs(r3.xyz) * abs(r3.xyz);
	r1.w = r4.y + r4.x;
	r1.w = abs(r3.z) * abs(r3.z) + r1.w;
	r1.w = r1.w + 0.00000999999975;
	r4.xyz = r4.xyz / r1.www;
	r5.xyz = (float3(0, 0, 0) < r3.xyz) ? -1 : 0;
	r6.xyz = (r3.xyz < float3(0, 0, 0)) ? -1 : 0;
	r5.xyz = -(r5.xyz) + r6.xyz;
	r5.xyz = asint((float3)r5.xyz);
	r6 = asint(r0.zyxz * cb0[4].x);
	r5.w = 1065353216;
	r6 = asint(asfloat(r5.xwyw) * asfloat(r6));
	r7.x = asint(_SideNormal.Sample(sampler__SideNormal, asfloat(r6.xy)));
	r7.yzw = asint(float3(0, 0, 1));
	r8.x = _SideNormal.Sample(sampler__SideNormal, asfloat(r6.zw)).xzyw;
	r8.yzw = float3(0, 0, 1);
	r9 = r0.xyzy * cb0[4].xxzz;
	r10.xy = asint(asfloat(r5.zw) * float2(-1, 1));
	r9.xy = r9.xy * asfloat(r10.xy);
	r11.x = _SideNormal.Sample(sampler__SideNormal, r9.xy);
	r11.yzw = float3(0, 0, 1);
	r7.z = asint(asfloat(r7.w) * asfloat(r7.x));
	r7.xy = asint(asfloat(r7.yz) * float2(2, 2) + float2(-1, -1));
	r7.xy = asint(asfloat(r7.xy) * cb0[4].yy);
	r7.yz = asint(asfloat(r7.xy) * asfloat(r5.wx) + r3.yz);
	r8.x = r8.w * r8.x;
	r8.xy = r8.xz * float2(2, 2) + float2(-1, -1);
	r8.xy = r8.xy * cb0[4].yy;
	r8.xz = r8.xy * asfloat(r5.yw) + r3.xz;
	r11.x = r11.w * r11.x;
	r10.zw = asint(r11.xy * float2(2, 2) + float2(-1, -1));
	r10.zw = asint(asfloat(r10.zw) * cb0[4].yy);
	r11.xy = asfloat(r10.zw) * asfloat(r10.xy) + r3.xy;
	r7.x = asint(i.texcoord1.z);
	r8.y = i.texcoord2.z;
	r8.xyz = r4.yyy * r8.xyz;
	r7.xyz = asint(asfloat(r7.xyz) * r4.xxx + r8.xyz);
	r11.z = i.texcoord3.z;
	r7.xyz = asint(r11.xyz * r4.zzz + asfloat(r7.xyz));
	r1.w = dot(asfloat(r7.xyz), asfloat(r7.xyz));
	r1.w = rsqrt(r1.w);
	r7.xyz = asint(r1.www * asfloat(r7.xyz));
	r8.x = i.texcoord1.x;
	r8.y = i.texcoord2.x;
	r8.z = i.texcoord3.x;
	r11.x = dot(r8.xyz, asfloat(r7.xyz));
	r12.x = asint(i.texcoord1.y);
	r12.y = asint(i.texcoord2.y);
	r12.z = asint(i.texcoord3.y);
	r11.y = dot(asfloat(r12.xyz), asfloat(r7.xyz));
	r11.z = dot(r3.xyz, asfloat(r7.xyz));
	r7.xy = asint(asfloat(r5.xw) * r9.zw);
	r13.x = _TopNormal.Sample(sampler__TopNormal, asfloat(r7.xy));
	r13.yzw = float3(0, 0, 1);
	r14 = r0.xzxy * cb0[4].z;
	r7.zw = asint(asfloat(r5.yw) * r14.xy);
	r15.x = _TopNormal.Sample(sampler__TopNormal, asfloat(r7.zw)).xzyw;
	r15.yzw = float3(0, 0, 1);
	r9.zw = asfloat(r10.xy) * r14.zw;
	r14.x = _TopNormal.Sample(sampler__TopNormal, r9.zw);
	r14.yzw = float3(0, 0, 1);
	r13.z = r13.w * r13.x;
	r10.zw = asint(r13.yz * float2(2, 2) + float2(-1, -1));
	r13.yz = asfloat(r10.zw) * asfloat(r5.wx) + r3.yz;
	r15.x = r15.w * r15.x;
	r10.zw = asint(r15.xz * float2(2, 2) + float2(-1, -1));
	r15.xz = asfloat(r10.zw) * asfloat(r5.yw) + r3.xz;
	r14.x = r14.w * r14.x;
	r10.zw = asint(r14.xy * float2(2, 2) + float2(-1, -1));
	r14.xy = asfloat(r10.zw) * asfloat(r10.xy) + r3.xy;
	r13.x = i.texcoord1.z;
	r15.y = i.texcoord2.z;
	r15.xyz = r4.yyy * r15.xyz;
	r13.xyz = r13.xyz * r4.xxx + r15.xyz;
	r14.z = i.texcoord3.z;
	r13.xyz = r14.xyz * r4.zzz + r13.xyz;
	r1.w = dot(r13.xyz, r13.xyz);
	r1.w = rsqrt(r1.w);
	r13.xyz = r1.www * r13.xyz;
	r8.x = dot(r8.xyz, r13.xyz);
	r8.y = dot(asfloat(r12.xyz), r13.xyz);
	r8.z = dot(r3.xyz, r13.xyz);
	r1.w = saturate(i.texcoord2.z * cb0[4].w + cb0[5].x);
	r8.xyz = -(r11.xyz) + r8.xyz;
	r8.xyz = r1.www * r8.xyz + r11.xyz;
	r10.zw = asint(i.texcoord.xy * cb0[6].xy + cb0[6].zw);
	r11.x = _MainNormal.Sample(sampler__MainNormal, asfloat(r10.zw));
	r11.yzw = float3(0, 0, 1);
	r11.x = r11.w * r11.x;
	r10.zw = asint(r11.xy * float2(2, 2) + float2(-1, -1));
	r2.w = asint(dot(asfloat(r10.zw), asfloat(r10.zw)));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r2.w = asint(sqrt(asfloat(r2.w)));
	r11.xy = r8.xy + asfloat(r10.zw);
	r11.z = asfloat(r2.w) * r8.z;
	r2.w = asint(dot(r11.xyz, r11.xyz));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r8.xyz = asfloat(r2.www) * r11.xyz;
	r11.x = _SideDiffuse.Sample(sampler__SideDiffuse, asfloat(r6.xy));
	r11.yzw = float3(0, 0, 1);
	r6.x = asint(_SideDiffuse.Sample(sampler__SideDiffuse, asfloat(r6.zw)));
	r6.yzw = asint(float3(0, 0, 1));
	r12.x = asint(_SideDiffuse.Sample(sampler__SideDiffuse, r9.xy));
	r12.yzw = asint(float3(0, 0, 1));
	r6.xyz = asint(r4.yyy * asfloat(r6.xyz));
	r6.xyz = asint(r11.xyz * r4.xxx + asfloat(r6.xyz));
	r6.xyz = asint(asfloat(r12.xyz) * r4.zzz + asfloat(r6.xyz));
	r11.x = _TopDiffuse.Sample(sampler__TopDiffuse, asfloat(r7.xy));
	r11.yzw = float3(0, 0, 1);
	r7.x = asint(_TopDiffuse.Sample(sampler__TopDiffuse, asfloat(r7.zw)));
	r7.yzw = asint(float3(0, 0, 1));
	r9.x = _TopDiffuse.Sample(sampler__TopDiffuse, r9.zw);
	r9.yzw = float3(0, 0, 1);
	r7.xyz = asint(r4.yyy * asfloat(r7.xyz));
	r4.xyw = r11.xyz * r4.xxx + asfloat(r7.xyz);
	r4.xyz = r9.xyz * r4.zzz + r4.xyw;
	r4.xyz = -(asfloat(r6.xyz)) + r4.xyz;
	r4.xyz = r1.www * r4.xyz + asfloat(r6.xyz);
	r2.w = asint(abs(r3.y) + abs(r3.x));
	r2.w = asint(abs(r3.z) + asfloat(r2.w));
	r2.w = asint(asfloat(r2.w) + 0.00000999999975);
	r3.xyz = abs(r3.xyz) / asfloat(r2.www);
	r5 = asint(r0.zyxz * asfloat(r5.xwyw));
	r6.x = asint(_Side_Smoothness.Sample(sampler__Side_Smoothness, asfloat(r5.xy)));
	r6.yzw = asint(float3(0, 0, 1));
	r7.x = asint(_Side_Smoothness.Sample(sampler__Side_Smoothness, asfloat(r5.zw)));
	r7.yzw = asint(float3(0, 0, 1));
	r6.xy = asint(r0.xy * asfloat(r10.xy));
	r9.x = _Side_Smoothness.Sample(sampler__Side_Smoothness, asfloat(r6.xy));
	r9.yzw = float3(0, 0, 1);
	r2.w = asint(r3.y * asfloat(r7.w));
	r2.w = asint(asfloat(r6.w) * r3.x + asfloat(r2.w));
	r2.w = asint(r9.w * r3.z + asfloat(r2.w));
	r7.x = asint(_Top_Smoothness.Sample(sampler__Top_Smoothness, asfloat(r5.xy)));
	r7.yzw = asint(float3(0, 0, 1));
	r5.x = asint(_Top_Smoothness.Sample(sampler__Top_Smoothness, asfloat(r5.zw)));
	r5.yzw = asint(float3(0, 0, 1));
	r6.x = asint(_Top_Smoothness.Sample(sampler__Top_Smoothness, asfloat(r6.xy)));
	r6.yzw = asint(float3(0, 0, 1));
	r3.y = r3.y * asfloat(r5.w);
	r3.x = asfloat(r7.w) * r3.x + r3.y;
	r3.x = asfloat(r6.w) * r3.z + r3.x;
	r3.x = -(asfloat(r2.w)) + r3.x;
	r1.w = r1.w * r3.x + asfloat(r2.w);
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
	r3.x = dot(i.texcoord1.xyz, r8.xyz);
	r3.y = dot(i.texcoord2.xyz, r8.xyz);
	r3.z = dot(i.texcoord3.xyz, r8.xyz);
	r3.w = dot(r3.xyz, r3.xyz);
	r3.w = rsqrt(r3.w);
	r3.xyz = r3.www * r3.xyz;
	r3.w = -(cb0[7].x) * r1.w + 1;
	r4.w = dot(-(asfloat(r2.xyz)), r3.xyz);
	r4.w = r4.w + r4.w;
	r5.xyz = asint(r3.xyz * -(r4.www) + -(asfloat(r2.xyz)));
	r6.xyz = asint(asfloat(r2.www) * cb0[2].xyz);
	r2.w = (0 < cb3[2].w) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
		r2.w = asint(rsqrt(asfloat(r2.w)));
		r7.xyz = asint(asfloat(r2.www) * asfloat(r5.xyz));
		r8.xyz = -(r0.xyz) + cb3[0].xyz;
		r8.xyz = r8.xyz / asfloat(r7.xyz);
		r9.xyz = -(r0.xyz) + cb3[1].xyz;
		r9.xyz = r9.xyz / asfloat(r7.xyz);
		r10.xyz = (float3(0, 0, 0) < asfloat(r7.xyz)) ? -1 : 0;
		r8.xyz = (r10.xyz != 0) ? r8.xyz : r9.xyz;
		r2.w = asint(min(r8.y, r8.x));
		r2.w = asint(min(r8.z, asfloat(r2.w)));
		r8.xyz = r0.xyz + -(cb3[2].xyz);
		r7.xyz = asint(asfloat(r7.xyz) * asfloat(r2.www) + r8.xyz);
	} else {
		r7.xyz = r5.xyz;
	}
	r2.w = asint(-(r3.w) * 0.699999988 + 1.70000005);
	r2.w = asint(asfloat(r2.w) * r3.w);
	r2.w = asint(asfloat(r2.w) * 6);
	r7.x = asint(unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, asfloat(r7.xyz), asfloat(r2.w)));
	r7.yzw = asint(float3(0, 0, 1));
	r4.w = asfloat(r7.w) + -1;
	r4.w = cb3[3].w * r4.w + 1;
	r4.w = log2(r4.w);
	r4.w = r4.w * cb3[3].y;
	r4.w = exp2(r4.w);
	r4.w = r4.w * cb3[3].x;
	r8.xyz = asfloat(r7.xyz) * r4.www;
	r5.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r5.w != 0) {
		r5.w = (0 < cb3[6].w) ? -1 : 0;
		if (r5.w != 0) {
			r5.w = asint(dot(asfloat(r5.xyz), asfloat(r5.xyz)));
			r5.w = asint(rsqrt(asfloat(r5.w)));
			r9.xyz = asfloat(r5.www) * asfloat(r5.xyz);
			r10.xyz = asint(-(r0.xyz) + cb3[4].xyz);
			r10.xyz = asint(asfloat(r10.xyz) / r9.xyz);
			r11.xyz = -(r0.xyz) + cb3[5].xyz;
			r11.xyz = r11.xyz / r9.xyz;
			r12.xyz = (float3(0, 0, 0) < r9.xyz) ? -1 : 0;
			r10.xyz = (r12.xyz != 0) ? r10.xyz : asint(r11.xyz);
			r5.w = asint(min(asfloat(r10.y), asfloat(r10.x)));
			r5.w = asint(min(asfloat(r10.z), asfloat(r5.w)));
			r0.xyz = r0.xyz + -(cb3[6].xyz);
			r5.xyz = asint(r9.xyz * asfloat(r5.www) + r0.xyz);
		}
		r5.x = asint(unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, asfloat(r5.xyz), asfloat(r2.w)));
		r5.yzw = asint(float3(0, 0, 1));
		r0.x = asfloat(r5.w) + -1;
		r0.x = cb3[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb3[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb3[7].x;
		r0.xyz = asfloat(r5.xyz) * r0.xxx;
		r5.xyz = asint(r4.www * asfloat(r7.xyz) + -(r0.xyz));
		r8.xyz = cb3[1].www * asfloat(r5.xyz) + r0.xyz;
	}
	r0.xyz = r4.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r1.xyz = r1.xyz * r0.www + cb2[0].xyz;
	r0.w = dot(r1.xyz, r1.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = r0.www * r1.xyz;
	r0.w = dot(r3.xyz, asfloat(r2.xyz));
	r2.x = asint(saturate(dot(r3.xyz, cb2[0].xyz)));
	r2.y = asint(saturate(dot(r3.xyz, r1.xyz)));
	r1.x = saturate(dot(cb2[0].xyz, r1.xyz));
	r1.y = r1.x * r1.x;
	r1.y = dot(r1.yy, r3.ww);
	r1.y = r1.y + -0.5;
	r1.z = -(asfloat(r2.x)) + 1;
	r2.z = asint(r1.z * r1.z);
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r1.z = r1.z * asfloat(r2.z);
	r1.z = r1.y * r1.z + 1;
	r2.z = asint(-(abs(r0.w)) + 1);
	r2.w = asint(asfloat(r2.z) * asfloat(r2.z));
	r2.w = asint(asfloat(r2.w) * asfloat(r2.w));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.w));
	r1.y = r1.y * asfloat(r2.z) + 1;
	r1.y = r1.y * r1.z;
	r1.y = asfloat(r2.x) * r1.y;
	r1.z = r3.w * r3.w;
	r1.z = max(r1.z, 0.00200000009);
	r2.w = asint(-(r1.z) + 1);
	r3.x = abs(r0.w) * asfloat(r2.w) + r1.z;
	r2.w = asint(asfloat(r2.x) * asfloat(r2.w) + r1.z);
	r0.w = abs(r0.w) * asfloat(r2.w);
	r0.w = asfloat(r2.x) * r3.x + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r2.w = asint(r1.z * r1.z);
	r3.x = asfloat(r2.y) * asfloat(r2.w) + -(asfloat(r2.y));
	r2.y = asint(r3.x * asfloat(r2.y) + 1);
	r2.w = asint(asfloat(r2.w) * 0.318309873);
	r2.y = asint(asfloat(r2.y) * asfloat(r2.y) + 0.000000100000001);
	r2.y = asint(asfloat(r2.w) / asfloat(r2.y));
	r0.w = r0.w * asfloat(r2.y);
	r0.w = r0.w * 3.14159274;
	r0.w = asfloat(r2.x) * r0.w;
	r0.w = max(r0.w, 0);
	r1.z = r1.z * r1.z + 1;
	r1.z = 1 / r1.z;
	r1.w = saturate(cb0[7].x * r1.w + 0.0400000215);
	r2.xyw = asint(r1.yyy * asfloat(r6.xyz));
	r3.xyz = asfloat(r6.xyz) * r0.www;
	r0.w = -(r1.x) + 1;
	r1.x = r0.w * r0.w;
	r1.x = r1.x * r1.x;
	r0.w = r0.w * r1.x;
	r0.w = r0.w * 0.959999979 + 0.0399999991;
	r3.xyz = r0.www * r3.xyz;
	r0.xyz = r0.xyz * asfloat(r2.xyw) + r3.xyz;
	r1.xyz = r8.xyz * r1.zzz;
	r0.w = r1.w + -0.0399999991;
	r0.w = asfloat(r2.z) * r0.w + 0.0399999991;
	o.xyz = r1.xyz * r0.www + r0.xyz;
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

Texture2D _LightTexture0;
Texture2D _MainNormal;
Texture2D _SideDiffuse;
Texture2D _SideNormal;
Texture2D _Side_Smoothness;
Texture2D _TopDiffuse;
Texture2D _TopNormal;
Texture2D _Top_Smoothness;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__LightTexture0;
SamplerState sampler__MainNormal;
SamplerState sampler__SideDiffuse;
SamplerState sampler__SideNormal;
SamplerState sampler__Side_Smoothness;
SamplerState sampler__TopDiffuse;
SamplerState sampler__TopNormal;
SamplerState sampler__Top_Smoothness;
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
float4 _SideTile;
float4 _SideNormalScale;
float4 _TopTile;
float4 _Top_Sharpness;
float4 _Top_Position;
float4 _MainNormal_ST;
float4 _Smoothness_Multiplyer;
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
float4 cb0[13];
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
cb0[12] = _texcoord_ST;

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
	o.texcoord = i.texcoord.xy * cb0[12].xy + cb0[12].zw;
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
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(_SideTile.x, _SideNormalScale.x, _TopTile.x, _Top_Sharpness.x);
cb0[9] = float4(_Top_Position.x, 0.0, 0.0, 0.0);
cb0[10] = _MainNormal_ST;
cb0[11] = float4(_Smoothness_Multiplyer.x, 0.0, 0.0, 0.0);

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
	float4 r1;
	int4 r2;
	float4 r3;
	float4 r4;
	int4 r5;
	int4 r6;
	float4 r7;
	float4 r8;
	float4 r9;
	float4 r10;
	float4 r11;
	float4 r12;
	float4 r13;
	float4 r14;
	float4 r15;
	r0.xyz = -(i.texcoord4.xyz) + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = r0.www * r0.xyz;
	r2.xyz = asint(-(i.texcoord4.xyz) + cb1[4].xyz);
	r1.w = dot(asfloat(r2.xyz), asfloat(r2.xyz));
	r1.w = rsqrt(r1.w);
	r2.xyz = asint(r1.www * asfloat(r2.xyz));
	r3.x = i.texcoord1.z;
	r3.y = i.texcoord2.z;
	r3.z = i.texcoord3.z;
	r4.xyz = abs(r3.xyz) * abs(r3.xyz);
	r1.w = r4.y + r4.x;
	r1.w = abs(r3.z) * abs(r3.z) + r1.w;
	r1.w = r1.w + 0.00000999999975;
	r4.xyz = r4.xyz / r1.www;
	r5.xyz = (float3(0, 0, 0) < r3.xyz) ? -1 : 0;
	r6.xyz = (r3.xyz < float3(0, 0, 0)) ? -1 : 0;
	r5.xyz = -(r5.xyz) + r6.xyz;
	r5.xyz = asint((float3)r5.xyz);
	r6 = asint(i.texcoord4.zyxz * cb0[8].x);
	r5.w = 1065353216;
	r6 = asint(asfloat(r5.xwyw) * asfloat(r6));
	r7.x = _SideNormal.Sample(sampler__SideNormal, asfloat(r6.xy));
	r7.yzw = float3(0, 0, 1);
	r8.x = _SideNormal.Sample(sampler__SideNormal, asfloat(r6.zw)).xzyw;
	r8.yzw = float3(0, 0, 1);
	r9 = i.texcoord4.xyzy * cb0[8].xxzz;
	r10.xy = asfloat(r5.zw) * float2(-1, 1);
	r9.xy = r9.xy * r10.xy;
	r11.x = _SideNormal.Sample(sampler__SideNormal, r9.xy);
	r11.yzw = float3(0, 0, 1);
	r7.z = r7.w * r7.x;
	r7.xy = r7.yz * float2(2, 2) + float2(-1, -1);
	r7.xy = r7.xy * cb0[8].yy;
	r7.yz = r7.xy * asfloat(r5.wx) + r3.yz;
	r8.x = r8.w * r8.x;
	r8.xy = r8.xz * float2(2, 2) + float2(-1, -1);
	r8.xy = r8.xy * cb0[8].yy;
	r8.xz = r8.xy * asfloat(r5.yw) + r3.xz;
	r11.x = r11.w * r11.x;
	r10.zw = r11.xy * float2(2, 2) + float2(-1, -1);
	r10.zw = r10.zw * cb0[8].yy;
	r11.xy = r10.zw * r10.xy + r3.xy;
	r7.x = i.texcoord1.z;
	r8.y = i.texcoord2.z;
	r8.xyz = r4.yyy * r8.xyz;
	r7.xyz = r7.xyz * r4.xxx + r8.xyz;
	r11.z = i.texcoord3.z;
	r7.xyz = r11.xyz * r4.zzz + r7.xyz;
	r1.w = dot(r7.xyz, r7.xyz);
	r1.w = rsqrt(r1.w);
	r7.xyz = r1.www * r7.xyz;
	r8.x = i.texcoord1.x;
	r8.y = i.texcoord2.x;
	r8.z = i.texcoord3.x;
	r11.x = dot(r8.xyz, r7.xyz);
	r12.x = i.texcoord1.y;
	r12.y = i.texcoord2.y;
	r12.z = i.texcoord3.y;
	r11.y = dot(r12.xyz, r7.xyz);
	r11.z = dot(r3.xyz, r7.xyz);
	r7.xy = asfloat(r5.xw) * r9.zw;
	r13.x = _TopNormal.Sample(sampler__TopNormal, r7.xy);
	r13.yzw = float3(0, 0, 1);
	r14 = i.texcoord4.xzxy * cb0[8].z;
	r7.zw = asfloat(r5.yw) * r14.xy;
	r15.x = _TopNormal.Sample(sampler__TopNormal, r7.zw).xzyw;
	r15.yzw = float3(0, 0, 1);
	r9.zw = r10.xy * r14.zw;
	r14.x = _TopNormal.Sample(sampler__TopNormal, r9.zw);
	r14.yzw = float3(0, 0, 1);
	r13.z = r13.w * r13.x;
	r10.zw = r13.yz * float2(2, 2) + float2(-1, -1);
	r13.yz = r10.zw * asfloat(r5.wx) + r3.yz;
	r15.x = r15.w * r15.x;
	r10.zw = r15.xz * float2(2, 2) + float2(-1, -1);
	r15.xz = r10.zw * asfloat(r5.yw) + r3.xz;
	r14.x = r14.w * r14.x;
	r10.zw = r14.xy * float2(2, 2) + float2(-1, -1);
	r14.xy = r10.zw * r10.xy + r3.xy;
	r13.x = i.texcoord1.z;
	r15.y = i.texcoord2.z;
	r15.xyz = r4.yyy * r15.xyz;
	r13.xyz = r13.xyz * r4.xxx + r15.xyz;
	r14.z = i.texcoord3.z;
	r13.xyz = r14.xyz * r4.zzz + r13.xyz;
	r1.w = dot(r13.xyz, r13.xyz);
	r1.w = rsqrt(r1.w);
	r13.xyz = r1.www * r13.xyz;
	r8.x = dot(r8.xyz, r13.xyz);
	r8.y = dot(r12.xyz, r13.xyz);
	r8.z = dot(r3.xyz, r13.xyz);
	r1.w = saturate(i.texcoord2.z * cb0[8].w + cb0[9].x);
	r8.xyz = -(r11.xyz) + r8.xyz;
	r8.xyz = r1.www * r8.xyz + r11.xyz;
	r10.zw = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r11.x = _MainNormal.Sample(sampler__MainNormal, r10.zw);
	r11.yzw = float3(0, 0, 1);
	r11.x = r11.w * r11.x;
	r10.zw = r11.xy * float2(2, 2) + float2(-1, -1);
	r2.w = asint(dot(r10.zw, r10.zw));
	r2.w = asint(min(asfloat(r2.w), 1));
	r2.w = asint(-(asfloat(r2.w)) + 1);
	r2.w = asint(sqrt(asfloat(r2.w)));
	r11.xy = r8.xy + r10.zw;
	r11.z = asfloat(r2.w) * r8.z;
	r2.w = asint(dot(r11.xyz, r11.xyz));
	r2.w = asint(rsqrt(asfloat(r2.w)));
	r8.xyz = asfloat(r2.www) * r11.xyz;
	r11.x = _SideDiffuse.Sample(sampler__SideDiffuse, asfloat(r6.xy));
	r11.yzw = float3(0, 0, 1);
	r6.x = asint(_SideDiffuse.Sample(sampler__SideDiffuse, asfloat(r6.zw)));
	r6.yzw = asint(float3(0, 0, 1));
	r12.x = _SideDiffuse.Sample(sampler__SideDiffuse, r9.xy);
	r12.yzw = float3(0, 0, 1);
	r6.xyz = asint(r4.yyy * asfloat(r6.xyz));
	r6.xyz = asint(r11.xyz * r4.xxx + asfloat(r6.xyz));
	r6.xyz = asint(r12.xyz * r4.zzz + asfloat(r6.xyz));
	r11.x = _TopDiffuse.Sample(sampler__TopDiffuse, r7.xy);
	r11.yzw = float3(0, 0, 1);
	r7.x = _TopDiffuse.Sample(sampler__TopDiffuse, r7.zw);
	r7.yzw = float3(0, 0, 1);
	r9.x = _TopDiffuse.Sample(sampler__TopDiffuse, r9.zw);
	r9.yzw = float3(0, 0, 1);
	r7.xyz = r4.yyy * r7.xyz;
	r4.xyw = r11.xyz * r4.xxx + r7.xyz;
	r4.xyz = r9.xyz * r4.zzz + r4.xyw;
	r4.xyz = -(asfloat(r6.xyz)) + r4.xyz;
	r4.xyz = r1.www * r4.xyz + asfloat(r6.xyz);
	r2.w = asint(abs(r3.y) + abs(r3.x));
	r2.w = asint(abs(r3.z) + asfloat(r2.w));
	r2.w = asint(asfloat(r2.w) + 0.00000999999975);
	r3.xyz = abs(r3.xyz) / asfloat(r2.www);
	r5 = asint(asfloat(r5.xwyw) * i.texcoord4.zyxz);
	r6.x = asint(_Side_Smoothness.Sample(sampler__Side_Smoothness, asfloat(r5.xy)));
	r6.yzw = asint(float3(0, 0, 1));
	r7.x = _Side_Smoothness.Sample(sampler__Side_Smoothness, asfloat(r5.zw));
	r7.yzw = float3(0, 0, 1);
	r6.xy = asint(r10.xy * i.texcoord4.xy);
	r9.x = _Side_Smoothness.Sample(sampler__Side_Smoothness, asfloat(r6.xy));
	r9.yzw = float3(0, 0, 1);
	r2.w = asint(r3.y * r7.w);
	r2.w = asint(asfloat(r6.w) * r3.x + asfloat(r2.w));
	r2.w = asint(r9.w * r3.z + asfloat(r2.w));
	r7.x = _Top_Smoothness.Sample(sampler__Top_Smoothness, asfloat(r5.xy));
	r7.yzw = float3(0, 0, 1);
	r5.x = asint(_Top_Smoothness.Sample(sampler__Top_Smoothness, asfloat(r5.zw)));
	r5.yzw = asint(float3(0, 0, 1));
	r6.x = asint(_Top_Smoothness.Sample(sampler__Top_Smoothness, asfloat(r6.xy)));
	r6.yzw = asint(float3(0, 0, 1));
	r3.y = r3.y * asfloat(r5.w);
	r3.x = r7.w * r3.x + r3.y;
	r3.x = asfloat(r6.w) * r3.z + r3.x;
	r3.x = -(asfloat(r2.w)) + r3.x;
	r1.w = r1.w * r3.x + asfloat(r2.w);
	r3.xyz = i.texcoord4.yyy * cb0[3].xyz;
	r3.xyz = cb0[2].xyz * i.texcoord4.xxx + r3.xyz;
	r3.xyz = cb0[4].xyz * i.texcoord4.zzz + r3.xyz;
	r3.xyz = r3.xyz + cb0[5].xyz;
	r2.w = (cb3[0].x == 1) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = (cb3[0].y == 1) ? -1 : 0;
		r5.xyz = asint(i.texcoord4.yyy * cb3[2].xyz);
		r5.xyz = asint(cb3[1].xyz * i.texcoord4.xxx + asfloat(r5.xyz));
		r5.xyz = asint(cb3[3].xyz * i.texcoord4.zzz + asfloat(r5.xyz));
		r5.xyz = asint(asfloat(r5.xyz) + cb3[4].xyz);
		r5.xyz = (r2.www != 0) ? r5.xyz : asint(i.texcoord4.xyz);
		r5.xyz = asint(asfloat(r5.xyz) + -(cb3[6].xyz));
		r5.yzw = asint(asfloat(r5.xyz) * cb3[5].xyz);
		r2.w = asint(asfloat(r5.y) * 0.25 + 0.75);
		r3.w = cb3[0].z * 0.5 + 0.75;
		r5.x = asint(max(asfloat(r2.w), r3.w));
		r5.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r5.xzw)));
		r5.yzw = asint(float3(0, 0, 1));
	} else {
		r5 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r2.w = asint(saturate(dot(asfloat(r5), cb2[46])));
	r3.x = dot(r3.xyz, r3.xyz);
	r3.x = _LightTexture0.Sample(sampler__LightTexture0, r3.xx);
	r3.yzw = float3(0, 0, 1);
	r2.w = asint(asfloat(r2.w) * r3.x);
	r3.x = dot(i.texcoord1.xyz, r8.xyz);
	r3.y = dot(i.texcoord2.xyz, r8.xyz);
	r3.z = dot(i.texcoord3.xyz, r8.xyz);
	r3.w = dot(r3.xyz, r3.xyz);
	r3.w = rsqrt(r3.w);
	r3.xyz = r3.www * r3.xyz;
	r5.xyz = asint(asfloat(r2.www) * cb0[6].xyz);
	r4.xyz = r4.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r1.w = -(cb0[11].x) * r1.w + 1;
	r0.xyz = r0.xyz * r0.www + asfloat(r2.xyz);
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r3.xyz, asfloat(r2.xyz));
	r2.x = asint(saturate(dot(r3.xyz, r1.xyz)));
	r2.y = asint(saturate(dot(r3.xyz, r0.xyz)));
	r0.x = saturate(dot(r1.xyz, r0.xyz));
	r0.y = r0.x * r0.x;
	r0.y = dot(r0.yy, r1.ww);
	r0.y = r0.y + -0.5;
	r0.z = -(asfloat(r2.x)) + 1;
	r1.x = r0.z * r0.z;
	r1.x = r1.x * r1.x;
	r0.z = r0.z * r1.x;
	r0.z = r0.y * r0.z + 1;
	r1.x = -(abs(r0.w)) + 1;
	r1.y = r1.x * r1.x;
	r1.y = r1.y * r1.y;
	r1.x = r1.x * r1.y;
	r0.y = r0.y * r1.x + 1;
	r0.y = r0.y * r0.z;
	r0.z = r1.w * r1.w;
	r0.z = max(r0.z, 0.00200000009);
	r1.x = -(r0.z) + 1;
	r1.y = abs(r0.w) * r1.x + r0.z;
	r1.x = asfloat(r2.x) * r1.x + r0.z;
	r0.w = abs(r0.w) * r1.x;
	r0.w = asfloat(r2.x) * r1.y + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r0.z = r0.z * r0.z;
	r1.x = asfloat(r2.y) * r0.z + -(asfloat(r2.y));
	r1.x = r1.x * asfloat(r2.y) + 1;
	r0.z = r0.z * 0.318309873;
	r1.x = r1.x * r1.x + 0.000000100000001;
	r0.z = r0.z / r1.x;
	r0.z = r0.z * r0.w;
	r0.z = r0.z * 3.14159274;
	r0.yz = asfloat(r2.xx) * r0.yz;
	r0.z = max(r0.z, 0);
	r1.xyz = r0.yyy * asfloat(r5.xyz);
	r0.yzw = asfloat(r5.xyz) * r0.zzz;
	r0.x = -(r0.x) + 1;
	r1.w = r0.x * r0.x;
	r1.w = r1.w * r1.w;
	r0.x = r0.x * r1.w;
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	o.xyz = r4.xyz * r1.xyz + r0.xyz;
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

Texture2D _MainNormal;
Texture2D _SideDiffuse;
Texture2D _SideNormal;
Texture2D _Side_Smoothness;
Texture2D _TopDiffuse;
Texture2D _TopNormal;
Texture2D _Top_Smoothness;

SamplerState sampler__MainNormal;
SamplerState sampler__SideDiffuse;
SamplerState sampler__SideNormal;
SamplerState sampler__Side_Smoothness;
SamplerState sampler__TopDiffuse;
SamplerState sampler__TopNormal;
SamplerState sampler__Top_Smoothness;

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
float4 _SideTile;
float4 _SideNormalScale;
float4 _TopTile;
float4 _Top_Sharpness;
float4 _Top_Position;
float4 _MainNormal_ST;
float4 _Smoothness_Multiplyer;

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
	o.texcoord = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t2.xzy).y * normalize(t4).x - normalize(t2.xzy).z * normalize(t4).y), normalize(t4).z, i.position.w * cb1[3].x + t0.x);
	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t2.xzy).x * normalize(t4).y - normalize(t2.xzy).y * normalize(t4).z), normalize(t4).x, i.position.w * cb1[3].y + t0.y);
	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t2.xzy).z * normalize(t4).z - normalize(t2.xzy).x * normalize(t4).x), normalize(t4).y, i.position.w * cb1[3].z + t0.z);
	o.texcoord5 = 0;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_SideTile.x, _SideNormalScale.x, _TopTile.x, _Top_Sharpness.x);
cb0[5] = float4(_Top_Position.x, 0.0, 0.0, 0.0);
cb0[6] = _MainNormal_ST;
cb0[7] = float4(_Smoothness_Multiplyer.x, 0.0, 0.0, 0.0);


	PS_OUT o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	int4 r4;
	int4 r5;
	float4 r6;
	float4 r7;
	float4 r8;
	float4 r9;
	float4 r10;
	o.sv_target.w = 1;
	r0.z = i.texcoord1.w;
	r0.xw = i.texcoord3.ww;
	r1 = r0.zwzw * cb0[4].xxzz;
	r2.w = 1;
	r3.x = i.texcoord1.z;
	r3.y = i.texcoord2.z;
	r3.z = i.texcoord3.z;
	r4.xyz = (float3(0, 0, 0) < r3.xyz) ? -1 : 0;
	r5.xyz = (r3.xyz < float3(0, 0, 0)) ? -1 : 0;
	r4.xyz = -(r4.xyz) + r5.xyz;
	r2.xyz = (float3)r4.xyz;
	r1 = r1 * r2.ywyw;
	r4.x = asint(_TopDiffuse.Sample(sampler__TopDiffuse, r1.zw));
	r4.yzw = asint(float3(0, 0, 1));
	r5.xyz = asint(abs(r3.xyz) * abs(r3.xyz));
	r3.w = asfloat(r5.y) + asfloat(r5.x);
	r3.w = abs(r3.z) * abs(r3.z) + r3.w;
	r3.w = r3.w + 0.00000999999975;
	r5.xyz = asint(asfloat(r5.xyz) / r3.www);
	r4.xyz = asint(asfloat(r4.xyz) * asfloat(r5.yyy));
	r0.y = i.texcoord2.w;
	r6 = r0.xyxy * cb0[4].xxzz;
	r0 = r0 * r2.xwyw;
	r6 = r2.xwxw * r6;
	r7.x = _TopDiffuse.Sample(sampler__TopDiffuse, r6.zw);
	r7.yzw = float3(0, 0, 1);
	r4.xyz = asint(r7.xyz * asfloat(r5.xxx) + asfloat(r4.xyz));
	r7.x = i.texcoord1.w;
	r7.y = i.texcoord2.w;
	r8 = r7.xyxy * cb0[4].xxzz;
	r7.zw = r2.zw * float2(-1, 1);
	r8 = r7.zwzw * r8;
	r9.x = _TopDiffuse.Sample(sampler__TopDiffuse, r8.zw);
	r9.yzw = float3(0, 0, 1);
	r4.xyz = asint(r9.xyz * asfloat(r5.zzz) + asfloat(r4.xyz));
	r9.x = _SideDiffuse.Sample(sampler__SideDiffuse, r1.xy);
	r9.yzw = float3(0, 0, 1);
	r9.xyz = asfloat(r5.yyy) * r9.xyz;
	r10.x = _SideDiffuse.Sample(sampler__SideDiffuse, r6.xy);
	r10.yzw = float3(0, 0, 1);
	r9.xyz = r10.xyz * asfloat(r5.xxx) + r9.xyz;
	r10.x = _SideDiffuse.Sample(sampler__SideDiffuse, r8.xy);
	r10.yzw = float3(0, 0, 1);
	r9.xyz = r10.xyz * asfloat(r5.zzz) + r9.xyz;
	r4.xyz = asint(asfloat(r4.xyz) + -(r9.xyz));
	r2.z = saturate(i.texcoord2.z * cb0[4].w + cb0[5].x);
	r4.xyz = asint(r2.zzz * asfloat(r4.xyz) + r9.xyz);
	o.sv_target.xyz = asfloat(r4.xyz) * float3(0.959999979, 0.959999979, 0.959999979);
	r3.w = abs(r3.y) + abs(r3.x);
	r3.w = abs(r3.z) + r3.w;
	r3.w = r3.w + 0.00000999999975;
	r4.xyz = asint(abs(r3.xyz) / r3.www);
	r9.x = _Top_Smoothness.Sample(sampler__Top_Smoothness, r0.zw);
	r9.yzw = float3(0, 0, 1);
	r3.w = asfloat(r4.y) * r9.w;
	r9.x = _Top_Smoothness.Sample(sampler__Top_Smoothness, r0.xy);
	r9.yzw = float3(0, 0, 1);
	r3.w = r9.w * asfloat(r4.x) + r3.w;
	r7.xy = r7.zw * r7.xy;
	r9.x = _Top_Smoothness.Sample(sampler__Top_Smoothness, r7.xy);
	r9.yzw = float3(0, 0, 1);
	r10.x = _Side_Smoothness.Sample(sampler__Side_Smoothness, r7.xy);
	r10.yzw = float3(0, 0, 1);
	r3.w = r9.w * asfloat(r4.z) + r3.w;
	r9.x = _Side_Smoothness.Sample(sampler__Side_Smoothness, r0.zw);
	r9.yzw = float3(0, 0, 1);
	r0.x = _Side_Smoothness.Sample(sampler__Side_Smoothness, r0.xy);
	r0.yzw = float3(0, 0, 1);
	r0.x = asfloat(r4.y) * r9.w;
	r0.x = r0.w * asfloat(r4.x) + r0.x;
	r0.x = r10.w * asfloat(r4.z) + r0.x;
	r0.y = -(r0.x) + r3.w;
	r0.x = r2.z * r0.y + r0.x;
	o.sv_target1.w = r0.x * cb0[7].x;
	o.sv_target1.xyz = float3(0.0399999991, 0.0399999991, 0.0399999991);
	r0.x = i.texcoord1.z;
	r4.y = asint(i.texcoord2.z);
	r9.x = _TopNormal.Sample(sampler__TopNormal, r1.zw).xzyw;
	r9.yzw = float3(0, 0, 1);
	r1.x = _SideNormal.Sample(sampler__SideNormal, r1.xy).xzyw;
	r1.yzw = float3(0, 0, 1);
	r9.x = r9.w * r9.x;
	r7.xy = r9.xz * float2(2, 2) + float2(-1, -1);
	r4.xz = asint(r7.xy * r2.yw + r3.xz);
	r4.xyz = asint(asfloat(r5.yyy) * asfloat(r4.xyz));
	r9.x = _TopNormal.Sample(sampler__TopNormal, r6.zw);
	r9.yzw = float3(0, 0, 1);
	r6.x = _SideNormal.Sample(sampler__SideNormal, r6.xy);
	r6.yzw = float3(0, 0, 1);
	r9.z = r9.w * r9.x;
	r7.xy = r9.yz * float2(2, 2) + float2(-1, -1);
	r0.yz = r7.xy * r2.wx + r3.yz;
	r0.xyz = r0.xyz * asfloat(r5.xxx) + asfloat(r4.xyz);
	r4.z = asint(i.texcoord3.z);
	r9.x = _TopNormal.Sample(sampler__TopNormal, r8.zw);
	r9.yzw = float3(0, 0, 1);
	r8.x = _SideNormal.Sample(sampler__SideNormal, r8.xy);
	r8.yzw = float3(0, 0, 1);
	r9.x = r9.w * r9.x;
	r7.xy = r9.xy * float2(2, 2) + float2(-1, -1);
	r4.xy = asint(r7.xy * r7.zw + r3.xy);
	r0.xyz = asfloat(r4.xyz) * asfloat(r5.zzz) + r0.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r4.z = asint(dot(r3.xyz, r0.xyz));
	r1.x = r1.w * r1.x;
	r1.xy = r1.xz * float2(2, 2) + float2(-1, -1);
	r1.xy = r1.xy * cb0[4].yy;
	r1.xz = r1.xy * r2.yw + r3.xz;
	r1.y = i.texcoord2.z;
	r1.xyz = asfloat(r5.yyy) * r1.xyz;
	r6.z = r6.w * r6.x;
	r5.yw = asint(r6.yz * float2(2, 2) + float2(-1, -1));
	r5.yw = asint(asfloat(r5.yw) * cb0[4].yy);
	r6.yz = asfloat(r5.yw) * r2.wx + r3.yz;
	r6.x = i.texcoord1.z;
	r1.xyz = r6.xyz * asfloat(r5.xxx) + r1.xyz;
	r8.x = r8.w * r8.x;
	r2.xy = r8.xy * float2(2, 2) + float2(-1, -1);
	r2.xy = r2.xy * cb0[4].yy;
	r6.xy = r2.xy * r7.zw + r3.xy;
	r6.z = i.texcoord3.z;
	r1.xyz = r6.xyz * asfloat(r5.zzz) + r1.xyz;
	r0.w = dot(r1.xyz, r1.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = r0.www * r1.xyz;
	r3.z = dot(r3.xyz, r1.xyz);
	r5.x = asint(i.texcoord1.x);
	r5.y = asint(i.texcoord2.x);
	r5.z = asint(i.texcoord3.x);
	r4.x = asint(dot(asfloat(r5.xyz), r0.xyz));
	r3.x = dot(asfloat(r5.xyz), r1.xyz);
	r5.x = asint(i.texcoord1.y);
	r5.y = asint(i.texcoord2.y);
	r5.z = asint(i.texcoord3.y);
	r4.y = asint(dot(asfloat(r5.xyz), r0.xyz));
	r3.y = dot(asfloat(r5.xyz), r1.xyz);
	r0.xyz = -(r3.xyz) + asfloat(r4.xyz);
	r0.xyz = r2.zzz * r0.xyz + r3.xyz;
	r1.xy = i.texcoord.xy * cb0[6].xy + cb0[6].zw;
	r1.x = _MainNormal.Sample(sampler__MainNormal, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.x = r1.w * r1.x;
	r1.xy = r1.xy * float2(2, 2) + float2(-1, -1);
	r2.xy = r0.xy + r1.xy;
	r0.x = dot(r1.xy, r1.xy);
	r0.x = min(r0.x, 1);
	r0.x = -(r0.x) + 1;
	r0.x = sqrt(r0.x);
	r2.z = r0.x * r0.z;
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
