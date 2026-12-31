Shader "Explosion"
{
    Properties
{
		_TopTexture0 ("Top Texture 0", 2D) = "white" {}
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Emission ("Emission", Float) = 1
		_Color1 ("Color 1", Vector) = (1,0.1778999,0,0)
		_Color2 ("Color 2", Vector) = (1,0.1778999,0,0)
		_GaussianTiling ("GaussianTiling", Float) = 1
		_OffsetMultiply ("OffsetMultiply", Float) = 0
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "IsEmissive" = "true" "QUEUE" = "Transparent+0" "RenderType" = "TransparentCutout" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
			ZWrite On
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 color : COLOR;
	float4 texcoord6 : TEXCOORD6;
};

Texture2D _TopTexture0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__TopTexture0;
SamplerState sampler_unity_ProbeVolumeSH;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

float4 _OffsetMultiply;
float4 _GaussianTiling;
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
float4 _Color1;
float4 _Color2;
float4 _Emission;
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
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_OffsetMultiply.x, _GaussianTiling.x, 0.0, 0.0);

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

	float4 r0;
	float3 r1;
	float4 r2;
	int4 r3;
	int3 r4;
	r0 = i.position.y * cb1[1].zyxz;
	r0 = cb1[0].zyxz * i.position.x + r0;
	r0 = cb1[2].zyxz * i.position.z + r0;
	r0 = cb1[3].zyxz * i.position.w + r0;
	r1.x = i.color.x * 10;
	r1.x = r1.x * cb0[4].y;
	r2 = r0 * r1.x;
	r0.xy = r0.zy * r1.xx;
	r1.y = dot(i.normal.xyz, cb1[4].xyz);
	r1.z = dot(i.normal.xyz, cb1[5].xyz);
	r1.x = dot(i.normal.xyz, cb1[6].xyz);
	r0.z = dot(r1.xyz, r1.xyz);
	r0.z = rsqrt(r0.z);
	r1 = r0.zzz * r1.xyz;
	r3.xyz = (float3(0, 0, 0) < r1.yzx) ? -1 : 0;
	r4 = (r1.yzx < float3(0, 0, 0)) ? -1 : 0;
	r3.xyz = -(r3.xyz) + r4.xyz;
	r3.xyz = asint((float3)r3.xyz);
	r3.w = 1065353216;
	r2 = r2 * asfloat(r3.xwyw);
	r0.zw = asfloat(r3.zw) * float2(-1, 1);
	r0.xy = r0.zw * r0.xy;
	r0.x = _TopTexture0.SampleLevel(sampler__TopTexture0, r0.xy, 0);
	r0.yzw = float3(0, 0, 1);
	r3.x = asint(_TopTexture0.SampleLevel(sampler__TopTexture0, r2.zw, 0));
	r3.yzw = asint(float3(0, 0, 1));
	r2.x = _TopTexture0.SampleLevel(sampler__TopTexture0, r2.xy, 0);
	r2.yzw = float3(0, 0, 1);
	r0.y = abs(r1.z) + abs(r1.y);
	r0.y = abs(r1.x) + r0.y;
	r0.y = r0.y + 0.00000999999975;
	r0.yzw = abs(r1.yzx) / r0.yyy;
	r0.z = r0.z * asfloat(r3.x);
	r0.y = r2.x * r0.y + r0.z;
	r0.x = r0.x * r0.w + r0.y;
	r0.yzw = i.normal.xyz * cb0[4].xxx;
	r0.xyz = r0.yzw * r0.xxx + i.position.xyz;
	r2 = r0.y * cb1[1];
	r2 = cb1[0] * r0.x + r2;
	r0 = cb1[2] * r0.z + r2;
	r2 = r0 + cb1[3];
	r0.xyz = cb1[3].xyz * i.position.www + r0.xyz;
	r3 = asint(r2.y * cb2[18]);
	r3 = asint(cb2[17] * r2.x + asfloat(r3));
	r3 = asint(cb2[19] * r2.z + asfloat(r3));
	o.sv_position = cb2[20] * r2.w + asfloat(r3);
	o.texcoord.w = r0.x;
	r2.xyz = i.tangent.yyy * cb1[1].yzx;
	r2.xyz = cb1[0].yzx * i.tangent.xxx + r2.xyz;
	r2.xyz = cb1[2].yzx * i.tangent.zzz + r2.xyz;
	r0.x = dot(r2.xyz, r2.xyz);
	r0.x = rsqrt(r0.x);
	r2.xyz = r0.xxx * r2.xyz;
	r3.xyz = asint(r1.xyz * r2.xyz);
	r3.xyz = asint(r1.zxy * r2.yzx + -(asfloat(r3.xyz)));
	r0.x = i.tangent.w * cb1[9].w;
	r3.xyz = asint(r0.xxx * asfloat(r3.xyz));
	o.texcoord.y = asfloat(r3.x);
	o.texcoord.z = r1.y;
	o.texcoord.x = r2.z;
	o.texcoord1.w = r0.y;
	o.texcoord2.w = r0.z;
	o.texcoord1.x = r2.x;
	o.texcoord2.x = r2.y;
	o.texcoord1.z = r1.z;
	o.texcoord2.z = r1.x;
	o.texcoord1.y = asfloat(r3.y);
	o.texcoord2.y = asfloat(r3.z);
	o.color = i.color;
	o.texcoord6 = float4(0, 0, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, _GaussianTiling.x, 0.0, 0.0);
cb0[5] = _Color1;
cb0[6] = _Color2;
cb0[7] = float4(_Emission.x, _Cutoff.x, 0.0, 0.0);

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
	int4 r3;
	float3 r4;
	int4 r5;
	int4 r6;
	float4 r7;
	int4 r8;
	float3 r9;
	float3 r10;
	int3 r11;
	float3 r12;
	int3 r13;
	r0.x = i.texcoord.w;
	r0.y = i.texcoord1.w;
	r0.z = i.texcoord2.w;
	r1.xyz = asint(-(r0.xyz) + cb1[4].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = rsqrt(r0.w);
	r2.xyz = r0.www * asfloat(r1.xyz);
	r1.w = asint(i.color.x * 10);
	r1.w = asint(asfloat(r1.w) * cb0[4].y);
	r3.x = asint(i.texcoord.z);
	r3.y = asint(i.texcoord1.z);
	r3.z = asint(i.texcoord2.z);
	r2.w = abs(asfloat(r3.y)) + abs(asfloat(r3.x));
	r2.w = abs(asfloat(r3.z)) + r2.w;
	r2.w = r2.w + 0.00000999999975;
	r4 = abs(asfloat(r3.xyz)) / r2.www;
	r5.xyz = (float3(0, 0, 0) < asfloat(r3.xyz)) ? -1 : 0;
	r6.xyz = (asfloat(r3.xyz) < float3(0, 0, 0)) ? -1 : 0;
	r5.xyz = -(r5.xyz) + r6.xyz;
	r5.xyz = asint((float3)r5.xyz);
	r6 = asint(r0.zyxz * asfloat(r1.w));
	r5.w = 1065353216;
	r6 = asint(asfloat(r5.xwyw) * asfloat(r6));
	r7.x = _TopTexture0.Sample(sampler__TopTexture0, asfloat(r6.xy));
	r7.yzw = float3(0, 0, 1);
	r6.x = asint(_TopTexture0.Sample(sampler__TopTexture0, asfloat(r6.zw)));
	r6.yzw = asint(float3(0, 0, 1));
	r5.xy = asint(r0.xy * asfloat(r1.ww));
	r5.zw = asint(asfloat(r5.zw) * float2(-1, 1));
	r5.xy = asint(asfloat(r5.zw) * asfloat(r5.xy));
	r5.x = asint(_TopTexture0.Sample(sampler__TopTexture0, asfloat(r5.xy)));
	r5.yzw = asint(float3(0, 0, 1));
	r1.w = asint(r4.y * asfloat(r6.x));
	r1.w = asint(r7.x * r4.x + asfloat(r1.w));
	r1.w = asint(asfloat(r5.x) * r4.z + asfloat(r1.w));
	r2.w = asfloat(r1.w) * 6.28999996 + -(i.color.w);
	r4 = -(cb0[5].xyz) + cb0[6].xyz;
	r4 = r2.www * r4.xyz + cb0[5].xyz;
	r2.w = r2.w * cb0[7].x;
	r5.xyz = asint(r2.www * r4.xyz);
	r3.w = asint(-(i.color.w) + 1);
	r1.w = asint(asfloat(r3.w) * 0.400000006 + asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) + 0.200000003);
	r1.w = asint(asfloat(r1.w) + -(cb0[7].y));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r1.w = (cb4[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb4[0].y == 1) ? -1 : 0;
		r6.xyz = asint(i.texcoord1.www * cb4[2].xyz);
		r6.xyz = asint(cb4[1].xyz * i.texcoord.www + asfloat(r6.xyz));
		r6.xyz = asint(cb4[3].xyz * i.texcoord2.www + asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r6.xyz) + cb4[4].xyz);
		r6.xyz = (r1.www != 0) ? r6.xyz : asint(r0.xyz);
		r6.xyz = asint(asfloat(r6.xyz) + -(cb4[6].xyz));
		r6.yzw = asint(asfloat(r6.xyz) * cb4[5].xyz);
		r1.w = asint(asfloat(r6.y) * 0.25 + 0.75);
		r3.w = asint(cb4[0].z * 0.5 + 0.75);
		r6.x = asint(max(asfloat(r1.w), asfloat(r3.w)));
		r6.x = asint(unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, asfloat(r6.xzw)));
		r6.yzw = asint(float3(0, 0, 1));
	} else {
		r6 = int4(1065353216, 1065353216, 1065353216, 1065353216);
	}
	r1.w = asint(saturate(dot(asfloat(r6), cb2[46])));
	r3.w = asint(dot(asfloat(r3.xyz), asfloat(r3.xyz)));
	r3.w = asint(rsqrt(asfloat(r3.w)));
	r3.xyz = asint(asfloat(r3.www) * asfloat(r3.xyz));
	r3.w = asint(dot(-(r2.xyz), asfloat(r3.xyz)));
	r3.w = asint(asfloat(r3.w) + asfloat(r3.w));
	r6.xyz = asint(asfloat(r3.xyz) * -(asfloat(r3.www)) + -(r2.xyz));
	r7.xyz = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(asfloat(r6.xyz), asfloat(r6.xyz)));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r8.xyz = asint(asfloat(r1.www) * asfloat(r6.xyz));
		r9 = -(r0.xyz) + cb3[0].xyz;
		r9 = r9.xyz / asfloat(r8.xyz);
		r10 = -(r0.xyz) + cb3[1].xyz;
		r10 = r10.xyz / asfloat(r8.xyz);
		r11 = (float3(0, 0, 0) < asfloat(r8.xyz)) ? -1 : 0;
		r9 = (r11.xyz != 0) ? r9.xyz : r10.xyz;
		r1.w = asint(min(r9.y, r9.x));
		r1.w = asint(min(r9.z, asfloat(r1.w)));
		r9 = r0.xyz + -(cb3[2].xyz);
		r8.xyz = asint(asfloat(r8.xyz) * asfloat(r1.www) + r9.xyz);
	} else {
		r8.xyz = r6.xyz;
	}
	r8.x = asint(unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, asfloat(r8.xyz), 6));
	r8.yzw = asint(float3(0, 0, 1));
	r1.w = asint(asfloat(r8.w) + -1);
	r1.w = asint(cb3[3].w * asfloat(r1.w) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb3[3].y);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb3[3].x);
	r9 = asfloat(r8.xyz) * asfloat(r1.www);
	r3.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r3.w != 0) {
		r3.w = (0 < cb3[6].w) ? -1 : 0;
		if (r3.w != 0) {
			r3.w = asint(dot(asfloat(r6.xyz), asfloat(r6.xyz)));
			r3.w = asint(rsqrt(asfloat(r3.w)));
			r10 = asfloat(r3.www) * asfloat(r6.xyz);
			r11 = asint(-(r0.xyz) + cb3[4].xyz);
			r11 = asint(asfloat(r11.xyz) / r10.xyz);
			r12 = -(r0.xyz) + cb3[5].xyz;
			r12 = r12.xyz / r10.xyz;
			r13 = (float3(0, 0, 0) < r10.xyz) ? -1 : 0;
			r11 = (r13.xyz != 0) ? r11.xyz : asint(r12.xyz);
			r3.w = asint(min(asfloat(r11.y), asfloat(r11.x)));
			r3.w = asint(min(asfloat(r11.z), asfloat(r3.w)));
			r0.xyz = r0.xyz + -(cb3[6].xyz);
			r6.xyz = asint(r10.xyz * asfloat(r3.www) + r0.xyz);
		}
		r6.x = asint(unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, asfloat(r6.xyz), 6));
		r6.yzw = asint(float3(0, 0, 1));
		r0.x = asfloat(r6.w) + -1;
		r0.x = cb3[7].w * r0.x + 1;
		r0.x = log2(r0.x);
		r0.x = r0.x * cb3[7].y;
		r0.x = exp2(r0.x);
		r0.x = r0.x * cb3[7].x;
		r0.xyz = asfloat(r6.xyz) * r0.xxx;
		r6.xyz = asint(asfloat(r1.www) * asfloat(r8.xyz) + -(r0.xyz));
		r9 = cb3[1].www * asfloat(r6.xyz) + r0.xyz;
	}
	r0.xyz = asfloat(r5.xyz) * float3(0.959999979, 0.959999979, 0.959999979);
	r1.xyz = asint(asfloat(r1.xyz) * r0.www + cb2[0].xyz);
	r0.w = dot(asfloat(r1.xyz), asfloat(r1.xyz));
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * asfloat(r1.xyz));
	r0.w = dot(asfloat(r3.xyz), r2.xyz);
	r1.w = asint(saturate(dot(asfloat(r3.xyz), cb2[0].xyz)));
	r1.x = asint(saturate(dot(cb2[0].xyz, asfloat(r1.xyz))));
	r1.y = asint(dot(asfloat(r1.xx), asfloat(r1.xx)));
	r1.y = asint(asfloat(r1.y) + -0.5);
	r1.z = asint(-(asfloat(r1.w)) + 1);
	r2.x = asfloat(r1.z) * asfloat(r1.z);
	r2.x = r2.x * r2.x;
	r1.z = asint(asfloat(r1.z) * r2.x);
	r1.z = asint(asfloat(r1.y) * asfloat(r1.z) + 1);
	r2.x = -(abs(r0.w)) + 1;
	r2.y = r2.x * r2.x;
	r2.y = r2.y * r2.y;
	r2.x = r2.x * r2.y;
	r1.y = asint(asfloat(r1.y) * r2.x + 1);
	r1.y = asint(asfloat(r1.y) * asfloat(r1.z));
	r1.y = asint(asfloat(r1.w) * asfloat(r1.y));
	r0.w = abs(r0.w) + asfloat(r1.w);
	r0.w = r0.w + 0.00000999999975;
	r0.w = 0.5 / r0.w;
	r0.w = r0.w * 0.999999881;
	r0.w = asfloat(r1.w) * r0.w;
	r1.yzw = asint(asfloat(r1.yyy) * r7.xyz);
	r3.xyz = asint(r7.xyz * r0.www);
	r0.w = -(asfloat(r1.x)) + 1;
	r1.x = asint(r0.w * r0.w);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.w = r0.w * asfloat(r1.x);
	r0.w = r0.w * 0.959999979 + 0.0399999991;
	r3.xyz = asint(r0.www * asfloat(r3.xyz));
	r0.xyz = r0.xyz * asfloat(r1.yzw) + asfloat(r3.xyz);
	r1.xyz = asint(r9.xyz * float3(0.5, 0.5, 0.5));
	r0.w = r2.x * 0.0000000223517418 + 0.0399999991;
	r0.xyz = asfloat(r1.xyz) * r0.www + r0.xyz;
	o.xyz = r4.xyz * r2.www + r0.xyz;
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
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float3 texcoord : TEXCOORD;
	float3 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float3 texcoord4 : TEXCOORD4;
};

Texture2D _TopTexture0;
Texture2D _LightTexture0;
Texture3D unity_ProbeVolumeSH;

SamplerState sampler__TopTexture0;
SamplerState sampler__LightTexture0;
SamplerState sampler_unity_ProbeVolumeSH;

float4x4 unity_WorldToLight;
float4 _OffsetMultiply;
float4 _GaussianTiling;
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
float4 _Color1;
float4 _Color2;
float4 _Emission;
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
float4 cb0[9];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[5] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[6] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[7] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[8] = float4(_OffsetMultiply.x, _GaussianTiling.x, 0.0, 0.0);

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

	float4 r0;
	float4 r1;
	float4 r2;
	int4 r3;
	int3 r4;
	r0 = i.position.y * cb1[1].zyxz;
	r0 = cb1[0].zyxz * i.position.x + r0;
	r0 = cb1[2].zyxz * i.position.z + r0;
	r0 = cb1[3].zyxz * i.position.w + r0;
	r1.x = i.color.x * 10;
	r1.x = r1.x * cb0[8].y;
	r2 = r0 * r1.x;
	r0.xy = r0.zy * r1.xx;
	r1.y = dot(i.normal.xyz, cb1[4].xyz);
	r1.z = dot(i.normal.xyz, cb1[5].xyz);
	r1.x = dot(i.normal.xyz, cb1[6].xyz);
	r0.z = dot(r1.xyz, r1.xyz);
	r0.z = rsqrt(r0.z);
	r1.xyz = r0.zzz * r1.xyz;
	r3.xyz = (float3(0, 0, 0) < r1.yzx) ? -1 : 0;
	r4 = (r1.yzx < float3(0, 0, 0)) ? -1 : 0;
	r3.xyz = -(r3.xyz) + r4.xyz;
	r3.xyz = asint((float3)r3.xyz);
	r3.w = 1065353216;
	r2 = r2 * asfloat(r3.xwyw);
	r0.zw = asfloat(r3.zw) * float2(-1, 1);
	r0.xy = r0.zw * r0.xy;
	r0.x = _TopTexture0.SampleLevel(sampler__TopTexture0, r0.xy, 0);
	r0.yzw = float3(0, 0, 1);
	r3.x = asint(_TopTexture0.SampleLevel(sampler__TopTexture0, r2.zw, 0));
	r3.yzw = asint(float3(0, 0, 1));
	r2.x = _TopTexture0.SampleLevel(sampler__TopTexture0, r2.xy, 0);
	r2.yzw = float3(0, 0, 1);
	r0.y = abs(r1.z) + abs(r1.y);
	r0.y = abs(r1.x) + r0.y;
	r0.y = r0.y + 0.00000999999975;
	r0.yzw = abs(r1.yzx) / r0.yyy;
	r0.z = r0.z * asfloat(r3.x);
	r0.y = r2.x * r0.y + r0.z;
	r0.x = r0.x * r0.w + r0.y;
	r0.yzw = i.normal.xyz * cb0[8].xxx;
	r0.xyz = r0.yzw * r0.xxx + i.position.xyz;
	r2 = r0.y * cb1[1];
	r2 = cb1[0] * r0.x + r2;
	r0 = cb1[2] * r0.z + r2;
	r2 = r0 + cb1[3];
	r3 = asint(r2.y * cb2[18]);
	r3 = asint(cb2[17] * r2.x + asfloat(r3));
	r3 = asint(cb2[19] * r2.z + asfloat(r3));
	o.sv_position = cb2[20] * r2.w + asfloat(r3);
	r2.xyz = i.tangent.yyy * cb1[1].yzx;
	r2.xyz = cb1[0].yzx * i.tangent.xxx + r2.xyz;
	r2.xyz = cb1[2].yzx * i.tangent.zzz + r2.xyz;
	r1.w = dot(r2.xyz, r2.xyz);
	r1.w = rsqrt(r1.w);
	r2.xyz = r1.www * r2.xyz;
	r3.xyz = asint(r1.xyz * r2.xyz);
	r3.xyz = asint(r1.zxy * r2.yzx + -(asfloat(r3.xyz)));
	r1.w = i.tangent.w * cb1[9].w;
	r3.xyz = asint(r1.www * asfloat(r3.xyz));
	o.texcoord.y = asfloat(r3.x);
	o.texcoord.z = r1.y;
	o.texcoord.x = r2.z;
	o.texcoord1.x = r2.x;
	o.texcoord2.x = r2.y;
	o.texcoord1.z = r1.z;
	o.texcoord2.z = r1.x;
	o.texcoord1.y = asfloat(r3.y);
	o.texcoord2.y = asfloat(r3.z);
	o.texcoord3 = cb1[3].xyz * i.position.www + r0.xyz;
	r0 = cb1[3] * i.position.w + r0;
	o.color = i.color;
	r1.xyz = r0.yyy * cb0[5].xyz;
	r1.xyz = cb0[4].xyz * r0.xxx + r1.xyz;
	r0.xyz = cb0[6].xyz * r0.zzz + r1.xyz;
	o.texcoord4 = cb0[7].xyz * r0.www + r0.xyz;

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
cb0[8] = float4(0.0, _GaussianTiling.x, 0.0, 0.0);
cb0[9] = _Color1;
cb0[10] = _Color2;
cb0[11] = float4(_Emission.x, _Cutoff.x, 0.0, 0.0);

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
	float3 r3;
	float3 r4;
	int4 r5;
	int4 r6;
	float4 r7;
	r0.xyz = -(i.texcoord3.xyz) + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xyz = -(i.texcoord3.xyz) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asfloat(r1.www) * r2.xyz;
	r1.w = asint(i.color.x * 10);
	r1.w = asint(asfloat(r1.w) * cb0[8].y);
	r3.x = i.texcoord.z;
	r3.y = i.texcoord1.z;
	r3.z = i.texcoord2.z;
	r2.w = abs(r3.y) + abs(r3.x);
	r2.w = abs(r3.z) + r2.w;
	r2.w = r2.w + 0.00000999999975;
	r4 = abs(r3.xyz) / r2.www;
	r5.xyz = (float3(0, 0, 0) < r3.xyz) ? -1 : 0;
	r6.xyz = (r3.xyz < float3(0, 0, 0)) ? -1 : 0;
	r5.xyz = -(r5.xyz) + r6.xyz;
	r5.xyz = asint((float3)r5.xyz);
	r6 = asint(asfloat(r1.w) * i.texcoord3.zyxz);
	r5.w = 1065353216;
	r6 = asint(asfloat(r5.xwyw) * asfloat(r6));
	r7.x = _TopTexture0.Sample(sampler__TopTexture0, asfloat(r6.xy));
	r7.yzw = float3(0, 0, 1);
	r6.x = asint(_TopTexture0.Sample(sampler__TopTexture0, asfloat(r6.zw)));
	r6.yzw = asint(float3(0, 0, 1));
	r5.xy = asint(asfloat(r1.ww) * i.texcoord3.xy);
	r5.zw = asint(asfloat(r5.zw) * float2(-1, 1));
	r5.xy = asint(asfloat(r5.zw) * asfloat(r5.xy));
	r5.x = asint(_TopTexture0.Sample(sampler__TopTexture0, asfloat(r5.xy)));
	r5.yzw = asint(float3(0, 0, 1));
	r1.w = asint(r4.y * asfloat(r6.x));
	r1.w = asint(r7.x * r4.x + asfloat(r1.w));
	r1.w = asint(asfloat(r5.x) * r4.z + asfloat(r1.w));
	r2.w = asfloat(r1.w) * 6.28999996 + -(i.color.w);
	r4 = -(cb0[9].xyz) + cb0[10].xyz;
	r4 = r2.www * r4.xyz + cb0[9].xyz;
	r2.w = r2.w * cb0[11].x;
	r4 = r2.www * r4.xyz;
	r2.w = -(i.color.w) + 1;
	r1.w = asint(r2.w * 0.400000006 + asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) + 0.200000003);
	r1.w = asint(asfloat(r1.w) + -(cb0[11].y));
	r1.w = (asfloat(r1.w) < 0) ? -1 : 0;
	if (r1.w != 0) discard;
	r5.xyz = asint(i.texcoord3.yyy * cb0[5].xyz);
	r5.xyz = asint(cb0[4].xyz * i.texcoord3.xxx + asfloat(r5.xyz));
	r5.xyz = asint(cb0[6].xyz * i.texcoord3.zzz + asfloat(r5.xyz));
	r5.xyz = asint(asfloat(r5.xyz) + cb0[7].xyz);
	r1.w = (cb3[0].x == 1) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = (cb3[0].y == 1) ? -1 : 0;
		r6.xyz = asint(i.texcoord3.yyy * cb3[2].xyz);
		r6.xyz = asint(cb3[1].xyz * i.texcoord3.xxx + asfloat(r6.xyz));
		r6.xyz = asint(cb3[3].xyz * i.texcoord3.zzz + asfloat(r6.xyz));
		r6.xyz = asint(asfloat(r6.xyz) + cb3[4].xyz);
		r6.xyz = (r1.www != 0) ? r6.xyz : asint(i.texcoord3.xyz);
		r6.xyz = asint(asfloat(r6.xyz) + -(cb3[6].xyz));
		r6.yzw = asint(asfloat(r6.xyz) * cb3[5].xyz);
		r1.w = asint(asfloat(r6.y) * 0.25 + 0.75);
		r2.w = cb3[0].z * 0.5 + 0.75;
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
	r2.w = dot(r3.xyz, r3.xyz);
	r2.w = rsqrt(r2.w);
	r3 = r2.www * r3.xyz;
	r5.xyz = asint(asfloat(r1.www) * cb0[2].xyz);
	r4 = r4.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	r0.xyz = r0.xyz * r0.www + r2.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r3.xyz, r2.xyz);
	r1.w = asint(saturate(dot(r3.xyz, asfloat(r1.xyz))));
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
	r1.xyz = asint(r0.yyy * asfloat(r5.xyz));
	r0.yzw = asfloat(r5.xyz) * r0.zzz;
	r0.x = -(r0.x) + 1;
	r1.w = asint(r0.x * r0.x);
	r1.w = asint(asfloat(r1.w) * asfloat(r1.w));
	r0.x = r0.x * asfloat(r1.w);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.xyz = r0.xxx * r0.yzw;
	o.xyz = r4.xyz * asfloat(r1.xyz) + r0.xyz;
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
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float4 tangent : TANGENT;
	float3 normal : NORMAL;
	float4 color : COLOR;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 color : COLOR;
	float4 texcoord4 : TEXCOORD4;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
	float4 sv_target3 : SV_Target3;
};

Texture2D _TopTexture0;

SamplerState sampler__TopTexture0;

float4 _OffsetMultiply;
float4 _GaussianTiling;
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
float4 _Color1;
float4 _Color2;
float4 _Emission;
float4 _Cutoff;

VS_OUT vert(VS_IN i)
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(_OffsetMultiply.x, _GaussianTiling.x, 0.0, 0.0);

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

	float4 r0;
	float3 r1;
	float4 r2;
	int4 r3;
	int3 r4;
	r0 = i.position.y * cb1[1].zyxz;
	r0 = cb1[0].zyxz * i.position.x + r0;
	r0 = cb1[2].zyxz * i.position.z + r0;
	r0 = cb1[3].zyxz * i.position.w + r0;
	r1.x = i.color.x * 10;
	r1.x = r1.x * cb0[4].y;
	r2 = r0 * r1.x;
	r0.xy = r0.zy * r1.xx;
	r1.y = dot(i.normal.xyz, cb1[4].xyz);
	r1.z = dot(i.normal.xyz, cb1[5].xyz);
	r1.x = dot(i.normal.xyz, cb1[6].xyz);
	r0.z = dot(r1.xyz, r1.xyz);
	r0.z = rsqrt(r0.z);
	r1 = r0.zzz * r1.xyz;
	r3.xyz = (float3(0, 0, 0) < r1.yzx) ? -1 : 0;
	r4 = (r1.yzx < float3(0, 0, 0)) ? -1 : 0;
	r3.xyz = -(r3.xyz) + r4.xyz;
	r3.xyz = asint((float3)r3.xyz);
	r3.w = 1065353216;
	r2 = r2 * asfloat(r3.xwyw);
	r0.zw = asfloat(r3.zw) * float2(-1, 1);
	r0.xy = r0.zw * r0.xy;
	r0.x = _TopTexture0.SampleLevel(sampler__TopTexture0, r0.xy, 0);
	r0.yzw = float3(0, 0, 1);
	r3.x = asint(_TopTexture0.SampleLevel(sampler__TopTexture0, r2.zw, 0));
	r3.yzw = asint(float3(0, 0, 1));
	r2.x = _TopTexture0.SampleLevel(sampler__TopTexture0, r2.xy, 0);
	r2.yzw = float3(0, 0, 1);
	r0.y = abs(r1.z) + abs(r1.y);
	r0.y = abs(r1.x) + r0.y;
	r0.y = r0.y + 0.00000999999975;
	r0.yzw = abs(r1.yzx) / r0.yyy;
	r0.z = r0.z * asfloat(r3.x);
	r0.y = r2.x * r0.y + r0.z;
	r0.x = r0.x * r0.w + r0.y;
	r0.yzw = i.normal.xyz * cb0[4].xxx;
	r0.xyz = r0.yzw * r0.xxx + i.position.xyz;
	r2 = r0.y * cb1[1];
	r2 = cb1[0] * r0.x + r2;
	r0 = cb1[2] * r0.z + r2;
	r2 = r0 + cb1[3];
	r0.xyz = cb1[3].xyz * i.position.www + r0.xyz;
	r3 = asint(r2.y * cb2[18]);
	r3 = asint(cb2[17] * r2.x + asfloat(r3));
	r3 = asint(cb2[19] * r2.z + asfloat(r3));
	o.sv_position = cb2[20] * r2.w + asfloat(r3);
	o.texcoord.w = r0.x;
	r2.xyz = i.tangent.yyy * cb1[1].yzx;
	r2.xyz = cb1[0].yzx * i.tangent.xxx + r2.xyz;
	r2.xyz = cb1[2].yzx * i.tangent.zzz + r2.xyz;
	r0.x = dot(r2.xyz, r2.xyz);
	r0.x = rsqrt(r0.x);
	r2.xyz = r0.xxx * r2.xyz;
	r3.xyz = asint(r1.xyz * r2.xyz);
	r3.xyz = asint(r1.zxy * r2.yzx + -(asfloat(r3.xyz)));
	r0.x = i.tangent.w * cb1[9].w;
	r3.xyz = asint(r0.xxx * asfloat(r3.xyz));
	o.texcoord.y = asfloat(r3.x);
	o.texcoord.z = r1.y;
	o.texcoord.x = r2.z;
	o.texcoord1.w = r0.y;
	o.texcoord2.w = r0.z;
	o.texcoord1.x = r2.x;
	o.texcoord2.x = r2.y;
	o.texcoord1.z = r1.z;
	o.texcoord2.z = r1.x;
	o.texcoord1.y = asfloat(r3.y);
	o.texcoord2.y = asfloat(r3.z);
	o.color = i.color;
	o.texcoord4 = float4(0, 0, 0, 0);

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[8];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, _GaussianTiling.x, 0.0, 0.0);
cb0[5] = _Color1;
cb0[6] = _Color2;
cb0[7] = float4(_Emission.x, _Cutoff.x, 0.0, 0.0);


	PS_OUT o;

	int4 r0;
	int4 r1;
	float4 r2;
	float3 r3;
	int4 r4;
	r0.z = asint(i.texcoord.w);
	r1.x = asint(i.color.x * 10);
	r1.x = asint(asfloat(r1.x) * cb0[4].y);
	r0.xw = asint(i.texcoord2.ww);
	r0.zw = asint(asfloat(r0.zw) * asfloat(r1.xx));
	r2.w = 1;
	r3.x = i.texcoord.z;
	r3.y = i.texcoord1.z;
	r3.z = i.texcoord2.z;
	r1.yzw = (float3(0, 0, 0) < r3.xyz) ? -1 : 0;
	r4.xyz = (r3.xyz < float3(0, 0, 0)) ? -1 : 0;
	r1.yzw = -(r1.yzw) + r4.xyz;
	r2.xyz = (float3)r1.yzw;
	r0.zw = asint(asfloat(r0.zw) * r2.yw);
	r4.x = asint(_TopTexture0.Sample(sampler__TopTexture0, asfloat(r0.zw)));
	r4.yzw = asint(float3(0, 0, 1));
	r0.z = asint(abs(r3.y) + abs(r3.x));
	r0.z = asint(abs(r3.z) + asfloat(r0.z));
	r0.z = asint(asfloat(r0.z) + 0.00000999999975);
	r1.yzw = asint(abs(r3.xyz) / asfloat(r0.zzz));
	r0.z = asint(asfloat(r1.z) * asfloat(r4.x));
	r0.y = asint(i.texcoord1.w);
	r0.xy = asint(asfloat(r0.xy) * asfloat(r1.xx));
	r0.xy = asint(r2.xw * asfloat(r0.xy));
	r2.xy = r2.zw * float2(-1, 1);
	r4.x = asint(_TopTexture0.Sample(sampler__TopTexture0, asfloat(r0.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r4.x) * asfloat(r1.y) + asfloat(r0.z));
	r4.x = asint(i.texcoord.w);
	r4.y = asint(i.texcoord1.w);
	r0.yz = asint(asfloat(r1.xx) * asfloat(r4.xy));
	r0.yz = asint(r2.xy * asfloat(r0.yz));
	r2.x = _TopTexture0.Sample(sampler__TopTexture0, asfloat(r0.yz));
	r2.yzw = float3(0, 0, 1);
	r0.x = asint(r2.x * asfloat(r1.w) + asfloat(r0.x));
	r0.y = asint(-(i.color.w) + 1);
	r0.y = asint(asfloat(r0.y) * 0.400000006 + asfloat(r0.x));
	r0.x = asint(asfloat(r0.x) * 6.28999996 + -(i.color.w));
	r0.y = asint(asfloat(r0.y) + 0.200000003);
	r0.y = asint(asfloat(r0.y) + -(cb0[7].y));
	r0.y = (asfloat(r0.y) < 0) ? -1 : 0;
	if (r0.y != 0) discard;
	r0.yzw = asint(-(cb0[5].xyz) + cb0[6].xyz);
	r0.yzw = asint(asfloat(r0.xxx) * asfloat(r0.yzw) + cb0[5].xyz);
	r0.x = asint(asfloat(r0.x) * cb0[7].x);
	r0.xyz = asint(asfloat(r0.xxx) * asfloat(r0.yzw));
	o.sv_target.xyz = asfloat(r0.xyz) * float3(0.959999979, 0.959999979, 0.959999979);
	o.sv_target3.xyz = exp2(-(asfloat(r0.xyz)));
	o.sv_target.w = 1;
	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, 0);
	r0.x = asint(dot(r3.xyz, r3.xyz));
	r0.x = asint(rsqrt(asfloat(r0.x)));
	r0.xyz = asint(asfloat(r0.xxx) * r3.xyz);
	o.sv_target2.xyz = asfloat(r0.xyz) * float3(0.5, 0.5, 0.5) + float3(0.5, 0.5, 0.5);
	o.sv_target2.w = 1;
	o.sv_target3.w = 1;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
