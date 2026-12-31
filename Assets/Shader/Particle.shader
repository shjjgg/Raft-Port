Shader "Particle"
{
    Properties
{
		_TextureSample0 ("Texture Sample 0", 2D) = "white" {}
		_Color ("Color", Vector) = (1,1,1,0)
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent+0" "RenderType" = "Transparent" }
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
float4 _TextureSample0_ST;
float4 _Color;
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
cb0[4] = _TextureSample0_ST;
cb0[5] = _Color;

float4 cb1[47];
cb1[0] = float4(0.0, 0.0, 0.0, 0.0);
cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
cb1[4] = float4(0.0, 0.0, 0.0, 0.0);
cb1[5] = float4(0.0, 0.0, 0.0, 0.0);
cb1[6] = float4(0.0, 0.0, 0.0, 0.0);
cb1[7] = float4(0.0, 0.0, 0.0, 0.0);
cb1[8] = float4(0.0, 0.0, 0.0, 0.0);
cb1[9] = float4(0.0, 0.0, 0.0, 0.0);
cb1[10] = float4(0.0, 0.0, 0.0, 0.0);
cb1[11] = float4(0.0, 0.0, 0.0, 0.0);
cb1[12] = float4(0.0, 0.0, 0.0, 0.0);
cb1[13] = float4(0.0, 0.0, 0.0, 0.0);
cb1[14] = float4(0.0, 0.0, 0.0, 0.0);
cb1[15] = float4(0.0, 0.0, 0.0, 0.0);
cb1[16] = float4(0.0, 0.0, 0.0, 0.0);
cb1[17] = float4(0.0, 0.0, 0.0, 0.0);
cb1[18] = float4(0.0, 0.0, 0.0, 0.0);
cb1[19] = float4(0.0, 0.0, 0.0, 0.0);
cb1[20] = float4(0.0, 0.0, 0.0, 0.0);
cb1[21] = float4(0.0, 0.0, 0.0, 0.0);
cb1[22] = float4(0.0, 0.0, 0.0, 0.0);
cb1[23] = float4(0.0, 0.0, 0.0, 0.0);
cb1[24] = float4(0.0, 0.0, 0.0, 0.0);
cb1[25] = float4(0.0, 0.0, 0.0, 0.0);
cb1[26] = float4(0.0, 0.0, 0.0, 0.0);
cb1[27] = float4(0.0, 0.0, 0.0, 0.0);
cb1[28] = float4(0.0, 0.0, 0.0, 0.0);
cb1[29] = float4(0.0, 0.0, 0.0, 0.0);
cb1[30] = float4(0.0, 0.0, 0.0, 0.0);
cb1[31] = float4(0.0, 0.0, 0.0, 0.0);
cb1[32] = float4(0.0, 0.0, 0.0, 0.0);
cb1[33] = float4(0.0, 0.0, 0.0, 0.0);
cb1[34] = float4(0.0, 0.0, 0.0, 0.0);
cb1[35] = float4(0.0, 0.0, 0.0, 0.0);
cb1[36] = float4(0.0, 0.0, 0.0, 0.0);
cb1[37] = float4(0.0, 0.0, 0.0, 0.0);
cb1[38] = float4(0.0, 0.0, 0.0, 0.0);
cb1[39] = float4(0.0, 0.0, 0.0, 0.0);
cb1[40] = float4(0.0, 0.0, 0.0, 0.0);
cb1[41] = float4(0.0, 0.0, 0.0, 0.0);
cb1[42] = float4(0.0, 0.0, 0.0, 0.0);
cb1[43] = float4(0.0, 0.0, 0.0, 0.0);
cb1[44] = float4(0.0, 0.0, 0.0, 0.0);
cb1[45] = float4(0.0, 0.0, 0.0, 0.0);
cb1[46] = float4(0.0, 0.0, 0.0, 0.0);

float4 cb2[7];
cb2[0] = _WorldSpaceLightPos0;
cb2[1] = _LightPositionRangeLocal;
cb2[2] = _LightProjectionParams;
cb2[3] = unity_4LightPosX0;
cb2[4] = unity_4LightPosY0;
cb2[5] = unity_4LightPosZ0;
cb2[6] = unity_4LightAtten0;


	float4 o;

	int4 r0;
	float4 r1;
	r0.x = (cb2[0].x == 1) ? -1 : 0;
	if (r0.x != 0) {
		r0.x = (cb2[0].y == 1) ? -1 : 0;
		r0.yzw = asint(i.texcoord2.yyy * cb2[2].xyz);
		r0.yzw = asint(cb2[1].xyz * i.texcoord2.xxx + asfloat(r0.yzw));
		r0.yzw = asint(cb2[3].xyz * i.texcoord2.zzz + asfloat(r0.yzw));
		r0.yzw = asint(asfloat(r0.yzw) + cb2[4].xyz);
		r0.xyz = (r0.xxx != 0) ? r0.yzw : asint(i.texcoord2.xyz);
		r0.xyz = asint(asfloat(r0.xyz) + -(cb2[6].xyz));
		r0.yzw = asint(asfloat(r0.xyz) * cb2[5].xyz);
		r0.y = asint(asfloat(r0.y) * 0.25 + 0.75);
		r1.x = cb2[0].z * 0.5 + 0.75;
		r0.x = asint(max(asfloat(r0.y), r1.x));
		r0.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r0.xzw)));
		r0.yzw = asint(float3(0, 0, 1));
	} else {
		r0 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r0.x = asint(saturate(dot(asfloat(r0), cb1[46])));
	r0.y = (cb0[2].w == 0) ? -1 : 0;
	r0.zw = asint(i.texcoord.xy * cb0[4].xy + cb0[4].zw);
	r1.x = _TextureSample0.Sample(sampler__TextureSample0, asfloat(r0.zw));
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz * cb0[5].xyz;
	r1.xyz = r1.xyz * i.color.xyz;
	o.xyz = r1.xyz * cb0[2].xyz;
	r0.x = asint(saturate(asfloat(r0.x) * cb0[2].w));
	r0.x = (r0.y != 0) ? 0 : r0.x;
	r0.x = asint(asfloat(r0.x) * r1.w);
	r0.x = asint(asfloat(r0.x) * i.color.w);
	o.w = asfloat(r0.x) * cb0[5].w;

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
float4 _TextureSample0_ST;
float4 _Color;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;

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
cb0[8] = _TextureSample0_ST;
cb0[9] = _Color;

float4 cb1[47];
cb1[0] = float4(0.0, 0.0, 0.0, 0.0);
cb1[1] = float4(0.0, 0.0, 0.0, 0.0);
cb1[2] = float4(0.0, 0.0, 0.0, 0.0);
cb1[3] = float4(0.0, 0.0, 0.0, 0.0);
cb1[4] = float4(0.0, 0.0, 0.0, 0.0);
cb1[5] = float4(0.0, 0.0, 0.0, 0.0);
cb1[6] = float4(0.0, 0.0, 0.0, 0.0);
cb1[7] = float4(0.0, 0.0, 0.0, 0.0);
cb1[8] = float4(0.0, 0.0, 0.0, 0.0);
cb1[9] = float4(0.0, 0.0, 0.0, 0.0);
cb1[10] = float4(0.0, 0.0, 0.0, 0.0);
cb1[11] = float4(0.0, 0.0, 0.0, 0.0);
cb1[12] = float4(0.0, 0.0, 0.0, 0.0);
cb1[13] = float4(0.0, 0.0, 0.0, 0.0);
cb1[14] = float4(0.0, 0.0, 0.0, 0.0);
cb1[15] = float4(0.0, 0.0, 0.0, 0.0);
cb1[16] = float4(0.0, 0.0, 0.0, 0.0);
cb1[17] = float4(0.0, 0.0, 0.0, 0.0);
cb1[18] = float4(0.0, 0.0, 0.0, 0.0);
cb1[19] = float4(0.0, 0.0, 0.0, 0.0);
cb1[20] = float4(0.0, 0.0, 0.0, 0.0);
cb1[21] = float4(0.0, 0.0, 0.0, 0.0);
cb1[22] = float4(0.0, 0.0, 0.0, 0.0);
cb1[23] = float4(0.0, 0.0, 0.0, 0.0);
cb1[24] = float4(0.0, 0.0, 0.0, 0.0);
cb1[25] = float4(0.0, 0.0, 0.0, 0.0);
cb1[26] = float4(0.0, 0.0, 0.0, 0.0);
cb1[27] = float4(0.0, 0.0, 0.0, 0.0);
cb1[28] = float4(0.0, 0.0, 0.0, 0.0);
cb1[29] = float4(0.0, 0.0, 0.0, 0.0);
cb1[30] = float4(0.0, 0.0, 0.0, 0.0);
cb1[31] = float4(0.0, 0.0, 0.0, 0.0);
cb1[32] = float4(0.0, 0.0, 0.0, 0.0);
cb1[33] = float4(0.0, 0.0, 0.0, 0.0);
cb1[34] = float4(0.0, 0.0, 0.0, 0.0);
cb1[35] = float4(0.0, 0.0, 0.0, 0.0);
cb1[36] = float4(0.0, 0.0, 0.0, 0.0);
cb1[37] = float4(0.0, 0.0, 0.0, 0.0);
cb1[38] = float4(0.0, 0.0, 0.0, 0.0);
cb1[39] = float4(0.0, 0.0, 0.0, 0.0);
cb1[40] = float4(0.0, 0.0, 0.0, 0.0);
cb1[41] = float4(0.0, 0.0, 0.0, 0.0);
cb1[42] = float4(0.0, 0.0, 0.0, 0.0);
cb1[43] = float4(0.0, 0.0, 0.0, 0.0);
cb1[44] = float4(0.0, 0.0, 0.0, 0.0);
cb1[45] = float4(0.0, 0.0, 0.0, 0.0);
cb1[46] = float4(0.0, 0.0, 0.0, 0.0);

float4 cb2[7];
cb2[0] = _WorldSpaceLightPos0;
cb2[1] = _LightPositionRangeLocal;
cb2[2] = _LightProjectionParams;
cb2[3] = unity_4LightPosX0;
cb2[4] = unity_4LightPosY0;
cb2[5] = unity_4LightPosZ0;
cb2[6] = unity_4LightAtten0;


	float4 o;

	int4 r0;
	float4 r1;
	r0.xyz = asint(i.texcoord2.yyy * cb0[5].xyz);
	r0.xyz = asint(cb0[4].xyz * i.texcoord2.xxx + asfloat(r0.xyz));
	r0.xyz = asint(cb0[6].xyz * i.texcoord2.zzz + asfloat(r0.xyz));
	r0.xyz = asint(asfloat(r0.xyz) + cb0[7].xyz);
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
		r0.w = asint(r1.y * 0.25 + 0.75);
		r1.y = cb2[0].z * 0.5 + 0.75;
		r1.x = max(asfloat(r0.w), r1.y);
		r1.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r1.xzw);
		r1.yzw = float3(0, 0, 1);
	} else {
		r1 = float4(1, 1, 1, 1);
	}
	r0.w = asint(saturate(dot(r1, cb1[46])));
	r0.x = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r1.x = _LightTexture0.Sample(sampler__LightTexture0, asfloat(r0.xx));
	r1.yzw = float3(0, 0, 1);
	r0.x = asint(asfloat(r0.w) * r1.x);
	r0.xyz = asint(asfloat(r0.xxx) * cb0[2].xyz);
	r1.xyz = cb0[2].xyz + float3(0.000000999999997, 0.000000999999997, 0.000000999999997);
	r0.xyz = asint(asfloat(r0.xyz) / r1.xyz);
	r0.x = asint(max(asfloat(r0.y), asfloat(r0.x)));
	r0.x = asint(max(asfloat(r0.z), asfloat(r0.x)));
	r0.yz = asint(i.texcoord.xy * cb0[8].xy + cb0[8].zw);
	r1.x = _TextureSample0.Sample(sampler__TextureSample0, asfloat(r0.yz));
	r1.yzw = float3(0, 0, 1);
	r0.yzw = asint(r1.xyz * cb0[9].xyz);
	r0.yzw = asint(asfloat(r0.yzw) * i.color.xyz);
	o.xyz = asfloat(r0.yzw) * cb0[2].xyz;
	r0.x = asint(saturate(asfloat(r0.x) * cb0[2].w));
	r0.x = asint(asfloat(r0.x) * r1.w);
	r0.x = asint(asfloat(r0.x) * i.color.w);
	o.w = asfloat(r0.x) * cb0[9].w;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
