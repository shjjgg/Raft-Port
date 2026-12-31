Shader "TextureOffset"
{
    Properties
{
		_TextureSample0 ("Texture Sample 0", 2D) = "white" {}
		_Offset ("Offset", Float) = 1
		_Smoothness ("Smoothness", Range(0, 1)) = 0
		_V_PanSpeed ("V_PanSpeed", Float) = 0
		_U_PanSpeed ("U_PanSpeed", Float) = 0
		_EmissionIntensity ("EmissionIntensity", Float) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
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
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float4 color : COLOR;
	float4 texcoord6 : TEXCOORD6;
};

Texture2D _TextureSample0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__TextureSample0;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _texcoord_ST;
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
float4 _U_PanSpeed;
float4 _Offset;
float4 _V_PanSpeed;
float4 _EmissionIntensity;
float4 _Smoothness;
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
float4 cb0[7];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _texcoord_ST;

float4 cb1[7];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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
	float t2 = dot(i.normal, cb1[4].xyz);
	float t3 = dot(i.normal, cb1[5].xyz);
	float t4 = dot(i.normal, cb1[6].xyz);
	o.sv_position = t1.x * cb2[17] + t1.y * cb2[18] + t1.z * cb2[19] + t1.w * cb2[20];
	o.texcoord = i.texcoord.xy * cb0[6].xy + cb0[6].zw;
	o.texcoord1 = normalize(float3(t2, t3, t4));
	o.texcoord2 = i.position.w * cb1[3].xyz + t0.xyz;
	o.color = i.color;
	o.texcoord6 = 0;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_U_PanSpeed.x, _Offset.x, _V_PanSpeed.x, _EmissionIntensity.x);
cb0[5] = float4(_Smoothness.x, 0.0, 0.0, 0.0);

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
	float4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float3 r6;
	float4 r7;
	int3 r8;
	float3 r9;
	int3 r10;
	r0.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.x = cb0[4].x * cb1[0].y;
	r2.z = cb1[0].y * cb0[4].z + cb0[4].y;
	r2.xy = r2.xz + i.texcoord.xy;
	r2.x = _TextureSample0.Sample(sampler__TextureSample0, r2.xy);
	r2.yzw = float3(0, 0, 1);
	o.w = r2.w * i.color.x;
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r3.xyz = i.texcoord2.yyy * cb4[2].xyz;
		r3.xyz = cb4[1].xyz * i.texcoord2.xxx + r3.xyz;
		r3.xyz = cb4[3].xyz * i.texcoord2.zzz + r3.xyz;
		r3.xyz = r3.xyz + cb4[4].xyz;
		r3.xyz = (r1.www != 0) ? r3.xyz : i.texcoord2.xyz;
		r3.xyz = r3.xyz + -(cb4[6].xyz);
		r3.yzw = r3.xyz * cb4[5].xyz;
		r1.w = asint(r3.y * 0.25 + 0.75);
		r2.w = cb4[0].z * 0.5 + 0.75;
		r3.x = max(asfloat(r1.w), r2.w);
		r3.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r3.xzw);
		r3.yzw = float3(0, 0, 1);
	} else {
		r3 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r3, cb2[46])));
	r2.w = -(cb0[5].x) + 1;
	r3.x = dot(-(asfloat(r1.xyz)), i.texcoord1.xyz);
	r3.x = r3.x + r3.x;
	r3.xyz = i.texcoord1.xyz * -(r3.xxx) + -(asfloat(r1.xyz));
	r4.xyz = asint(asfloat(r1.www) * cb0[2].xyz);
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r3.xyz, r3.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r5.xyz = asfloat(r1.www) * r3.xyz;
		r6 = -(i.texcoord2.xyz) + cb3[0].xyz;
		r6 = r6.xyz / r5.xyz;
		r7.xyz = -(i.texcoord2.xyz) + cb3[1].xyz;
		r7.xyz = r7.xyz / r5.xyz;
		r8 = (float3(0, 0, 0) < r5.xyz) ? -1 : 0;
		r6 = (r8.xyz != 0) ? r6.xyz : r7.xyz;
		r1.w = asint(min(r6.y, r6.x));
		r1.w = asint(min(r6.z, asfloat(r1.w)));
		r6 = i.texcoord2.xyz + -(cb3[2].xyz);
		r5.xyz = r5.xyz * asfloat(r1.www) + r6.xyz;
	} else {
		r5.xyz = r3.xyz;
	}
	r1.w = asint(-(r2.w) * 0.699999988 + 1.70000005);
	r1.w = asint(asfloat(r1.w) * r2.w);
	r1.w = asint(asfloat(r1.w) * 6);
	r5.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r5.xyz, asfloat(r1.w));
	r5.yzw = float3(0, 0, 1);
	r3.w = r5.w + -1;
	r3.w = cb3[3].w * r3.w + 1;
	r3.w = log2(r3.w);
	r3.w = r3.w * cb3[3].y;
	r3.w = exp2(r3.w);
	r3.w = r3.w * cb3[3].x;
	r6 = r5.xyz * r3.www;
	r4.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r4.w != 0) {
		r4.w = (0 < cb3[6].w) ? -1 : 0;
		if (r4.w != 0) {
			r4.w = asint(dot(r3.xyz, r3.xyz));
			r4.w = asint(rsqrt(asfloat(r4.w)));
			r7.xyz = r3.xyz * asfloat(r4.www);
			r8 = asint(-(i.texcoord2.xyz) + cb3[4].xyz);
			r8 = asint(asfloat(r8.xyz) / r7.xyz);
			r9 = -(i.texcoord2.xyz) + cb3[5].xyz;
			r9 = r9.xyz / r7.xyz;
			r10 = (float3(0, 0, 0) < r7.xyz) ? -1 : 0;
			r8 = (r10.xyz != 0) ? r8.xyz : asint(r9.xyz);
			r4.w = asint(min(asfloat(r8.y), asfloat(r8.x)));
			r4.w = asint(min(asfloat(r8.z), asfloat(r4.w)));
			r8 = asint(i.texcoord2.xyz + -(cb3[6].xyz));
			r3.xyz = r7.xyz * asfloat(r4.www) + asfloat(r8.xyz);
		}
		r7.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r3.xyz, asfloat(r1.w));
		r7.yzw = float3(0, 0, 1);
		r1.w = asint(r7.w + -1);
		r1.w = asint(cb3[7].w * asfloat(r1.w) + 1);
		r1.w = asint(log2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * cb3[7].y);
		r1.w = asint(exp2(asfloat(r1.w)));
		r1.w = asint(asfloat(r1.w) * cb3[7].x);
		r3.xyz = r7.xyz * asfloat(r1.www);
		r5.xyz = r3.www * r5.xyz + -(r3.xyz);
		r6 = cb3[1].www * r5.xyz + r3.xyz;
	}
	r1.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r3.xyz = asfloat(r1.www) * i.texcoord1.xyz;
	r5.xyz = r2.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r0.xyz = r0.xyz * r0.www + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r3.xyz, asfloat(r1.xyz));
	r1.x = asint(saturate(dot(r3.xyz, cb2[0].xyz)));
	r1.y = asint(saturate(dot(r3.xyz, r0.xyz)));
	r0.x = saturate(dot(cb2[0].xyz, r0.xyz));
	r0.y = r0.x * r0.x;
	r0.y = dot(r0.yy, r2.ww);
	r0.y = r0.y + -0.5;
	r0.z = -(asfloat(r1.x)) + 1;
	r1.z = asint(r0.z * r0.z);
	r1.z = asint(asfloat(r1.z) * asfloat(r1.z));
	r0.z = r0.z * asfloat(r1.z);
	r0.z = r0.y * r0.z + 1;
	r1.z = asint(-(abs(r0.w)) + 1);
	r1.w = asint(asfloat(r1.z) * asfloat(r1.z));
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r1.z = asint(asfloat(r1.z) * asfloat(r1.w));
	r0.y = r0.y * asfloat(r1.z) + 1;
	r0.y = r0.y * r0.z;
	r0.z = r2.w * r2.w;
	r0.z = max(r0.z, 0.00200000009);
	r1.w = asint(-(r0.z) + 1);
	r2.w = abs(r0.w) * asfloat(r1.w) + r0.z;
	r1.w = asint(asfloat(r1.x) * asfloat(r1.w) + r0.z);
	r0.w = abs(r0.w) * asfloat(r1.w);
	r0.w = asfloat(r1.x) * r2.w + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r1.w = asint(r0.z * r0.z);
	r2.w = asfloat(r1.y) * asfloat(r1.w) + -(asfloat(r1.y));
	r1.y = asint(r2.w * asfloat(r1.y) + 1);
	r1.w = asint(asfloat(r1.w) * 0.318309873);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.y) + 0.000000100000001);
	r1.y = asint(asfloat(r1.w) / asfloat(r1.y));
	r0.w = r0.w * asfloat(r1.y);
	r0.w = r0.w * 3.14159274;
	r0.yw = asfloat(r1.xx) * r0.yw;
	r0.w = max(r0.w, 0);
	r0.z = r0.z * r0.z + 1;
	r0.z = 1 / r0.z;
	r1.x = asint(saturate(cb0[5].x + 0.0400000215));
	r3.xyz = r0.yyy * asfloat(r4.xyz);
	r4.xyz = asint(asfloat(r4.xyz) * r0.www);
	r0.x = -(r0.x) + 1;
	r0.y = r0.x * r0.x;
	r0.y = r0.y * r0.y;
	r0.x = r0.x * r0.y;
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyw = r0.xxx * asfloat(r4.xyz);
	r0.xyw = r5.xyz * r3.xyz + r0.xyw;
	r3.xyz = r6.xyz * r0.zzz;
	r0.z = asfloat(r1.x) + -0.0399999991;
	r0.z = asfloat(r1.z) * r0.z + 0.0399999991;
	r0.xyz = r3.xyz * r0.zzz + r0.xyw;
	o.xyz = r2.xyz * cb0[4].www + r0.xyz;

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
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float4 color : COLOR;
	float3 texcoord3 : TEXCOORD3;
};

Texture2D _LightTexture0;
Texture2D _TextureSample0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__LightTexture0;
SamplerState sampler__TextureSample0;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _texcoord_ST;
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
float4 _U_PanSpeed;
float4 _Offset;
float4 _V_PanSpeed;
float4 _Smoothness;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[11];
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
cb0[10] = _texcoord_ST;

float4 cb1[7];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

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

	float t0 = dot(i.normal, cb1[4].xyz);
	float t1 = dot(i.normal, cb1[5].xyz);
	float t2 = dot(i.normal, cb1[6].xyz);
	float4 t3 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2];
	float4 t4 = t3 + cb1[3];
	float4 t5 = i.position.w * cb1[3] + t3;
	o.sv_position = t4.x * cb2[17] + t4.y * cb2[18] + t4.z * cb2[19] + t4.w * cb2[20];
	o.texcoord = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	o.texcoord1 = normalize(float3(t0, t1, t2));
	o.texcoord2 = i.position.w * cb1[3].xyz + t3.xyz;
	o.color = i.color;
	o.texcoord3 = t5.x * cb0[4].xyz + t5.y * cb0[5].xyz + t5.z * cb0[6].xyz + t5.w * cb0[7].xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(_U_PanSpeed.x, _Offset.x, _V_PanSpeed.x, 0.0);
cb0[9] = float4(_Smoothness.x, 0.0, 0.0, 0.0);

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
	r3.x = cb0[8].x * cb1[0].y;
	r3.z = cb1[0].y * cb0[8].z + cb0[8].y;
	r3.xy = r3.xz + i.texcoord.xy;
	r3.x = _TextureSample0.Sample(sampler__TextureSample0, r3.xy);
	r3.yzw = float3(0, 0, 1);
	o.w = r3.w * i.color.x;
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
	r1.w = asint(-(cb0[9].x) + 1);
	r0.xyz = r0.xyz * r0.www + r2.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r5.xyz, r2.xyz);
	r2.x = saturate(dot(r5.xyz, asfloat(r1.xyz)));
	r2.y = saturate(dot(r5.xyz, r0.xyz));
	r0.x = saturate(dot(asfloat(r1.xyz), r0.xyz));
	r0.y = r0.x * r0.x;
	r0.y = dot(r0.yy, asfloat(r1.ww));
	r0.y = r0.y + -0.5;
	r0.z = -(r2.x) + 1;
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
	r1.x = asint(r2.x * asfloat(r1.x) + r0.z);
	r0.w = abs(r0.w) * asfloat(r1.x);
	r0.w = r2.x * asfloat(r1.y) + r0.w;
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r0.z = r0.z * r0.z;
	r1.x = asint(r2.y * r0.z + -(r2.y));
	r1.x = asint(asfloat(r1.x) * r2.y + 1);
	r0.z = r0.z * 0.318309873;
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x) + 0.000000100000001);
	r0.z = r0.z / asfloat(r1.x);
	r0.z = r0.z * r0.w;
	r0.z = r0.z * 3.14159274;
	r0.yz = r2.xx * r0.yz;
	r0.z = max(r0.z, 0);
	r1.xyz = asint(r0.yyy * r4.xyz);
	r0.yzw = r4.xyz * r0.zzz;
	r0.x = -(r0.x) + 1;
	r1.w = asint(r0.x * r0.x);
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = r0.x * asfloat(r1.w);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	o.xyz = r3.xyz * asfloat(r1.xyz) + r0.xyz;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
