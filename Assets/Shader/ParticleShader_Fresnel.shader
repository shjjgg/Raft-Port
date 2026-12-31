Shader "ParticleShader_Fresnel"
{
    Properties
{
		_OpacityClamp ("OpacityClamp", Range(0, 0.2)) = 0
		_TransitionDistance ("TransitionDistance", Float) = 75
		_TextureSample0 ("Texture Sample 0", 2D) = "white" {}
		_Falloff ("Falloff", Float) = 0.5
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
        _DitherMaskLOD ("DitherMaskLOD", 2D) = "white" {}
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
float4 _TextureSample0_ST;
float4 _OpacityClamp;
float4 _TransitionDistance;
float4 _Falloff;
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
cb0[4] = _TextureSample0_ST;
cb0[5] = float4(_OpacityClamp.x, _TransitionDistance.x, _Falloff.x, 0.0);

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
	float3 r6;
	float3 r7;
	int3 r8;
	float3 r9;
	int3 r10;
	r0.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xy = asint(i.texcoord.xy * cb0[4].xy + cb0[4].zw);
	r2.x = asint(_TextureSample0.Sample(sampler__TextureSample0, asfloat(r2.xy)));
	r2.yzw = asint(float3(0, 0, 1));
	r1.w = asint(cb0[2].y + cb0[2].x);
	r1.w = asint(asfloat(r1.w) + cb0[2].z);
	r1.w = asint(asfloat(r1.w) * 0.333333343);
	r1.w = asint(max(asfloat(r1.w), cb0[5].x));
	r1.w = asint(min(asfloat(r1.w), 1));
	r3.xyz = i.texcoord2.xyz + -(cb1[4].xyz);
	r3.x = dot(r3.xyz, r3.xyz);
	r3.x = sqrt(r3.x);
	r3.x = r3.x / cb0[5].y;
	r3.x = log2(r3.x);
	r3.x = r3.x * cb0[5].z;
	r3.x = exp2(r3.x);
	r3.x = min(r3.x, 1);
	r3.y = dot(i.texcoord1.xyz, asfloat(r1.xyz));
	r3.y = -(r3.y) + 1;
	r3.y = log2(r3.y);
	r3.y = r3.y * 2.5;
	r3.y = exp2(r3.y);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w));
	r2.w = asint(-(r3.x) + 1);
	r1.w = asint(asfloat(r1.w) * asfloat(r2.w));
	r1.w = asint(r3.y * asfloat(r1.w));
	o.w = saturate(asfloat(r1.w) * i.color.w);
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
		r2.w = asint(cb4[0].z * 0.5 + 0.75);
		r3.x = max(asfloat(r1.w), asfloat(r2.w));
		r3.x = unity_ProbeVolumeSH.Sample(sampler_unity_ProbeVolumeSH, r3.xzw);
		r3.yzw = float3(0, 0, 1);
	} else {
		r3 = float4(1, 1, 1, 1);
	}
	r1.w = asint(saturate(dot(r3, cb2[46])));
	r2.w = asint(dot(-(asfloat(r1.xyz)), i.texcoord1.xyz));
	r2.w = asint(asfloat(r2.w) + asfloat(r2.w));
	r3.xyz = i.texcoord1.xyz * -(asfloat(r2.www)) + -(asfloat(r1.xyz));
	r4 = asfloat(r1.www) * cb0[2].xyz;
	r1.w = (0 < cb3[2].w) ? -1 : 0;
	if (r1.w != 0) {
		r1.w = asint(dot(r3.xyz, r3.xyz));
		r1.w = asint(rsqrt(asfloat(r1.w)));
		r5.xyz = asfloat(r1.www) * r3.xyz;
		r6 = -(i.texcoord2.xyz) + cb3[0].xyz;
		r6 = r6.xyz / r5.xyz;
		r7 = -(i.texcoord2.xyz) + cb3[1].xyz;
		r7 = r7.xyz / r5.xyz;
		r8 = (float3(0, 0, 0) < r5.xyz) ? -1 : 0;
		r6 = (r8.xyz != 0) ? r6.xyz : r7.xyz;
		r1.w = asint(min(r6.y, r6.x));
		r1.w = asint(min(r6.z, asfloat(r1.w)));
		r6 = i.texcoord2.xyz + -(cb3[2].xyz);
		r5.xyz = r5.xyz * asfloat(r1.www) + r6.xyz;
	} else {
		r5.xyz = r3.xyz;
	}
	r5.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r5.xyz, 6);
	r5.yzw = float3(0, 0, 1);
	r1.w = asint(r5.w + -1);
	r1.w = asint(cb3[3].w * asfloat(r1.w) + 1);
	r1.w = asint(log2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb3[3].y);
	r1.w = asint(exp2(asfloat(r1.w)));
	r1.w = asint(asfloat(r1.w) * cb3[3].x);
	r6 = r5.xyz * asfloat(r1.www);
	r2.w = (cb3[1].w < 0.999989986) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = (0 < cb3[6].w) ? -1 : 0;
		if (r2.w != 0) {
			r2.w = asint(dot(r3.xyz, r3.xyz));
			r2.w = asint(rsqrt(asfloat(r2.w)));
			r7 = asfloat(r2.www) * r3.xyz;
			r8 = asint(-(i.texcoord2.xyz) + cb3[4].xyz);
			r8 = asint(asfloat(r8.xyz) / r7.xyz);
			r9 = -(i.texcoord2.xyz) + cb3[5].xyz;
			r9 = r9.xyz / r7.xyz;
			r10 = (float3(0, 0, 0) < r7.xyz) ? -1 : 0;
			r8 = (r10.xyz != 0) ? r8.xyz : asint(r9.xyz);
			r2.w = asint(min(asfloat(r8.y), asfloat(r8.x)));
			r2.w = asint(min(asfloat(r8.z), asfloat(r2.w)));
			r8 = asint(i.texcoord2.xyz + -(cb3[6].xyz));
			r3.xyz = r7.xyz * asfloat(r2.www) + asfloat(r8.xyz);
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
		r5.xyz = asfloat(r1.www) * r5.xyz + -(r3.xyz);
		r6 = cb3[1].www * r5.xyz + r3.xyz;
	}
	r1.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r3.xyz = asfloat(r1.www) * i.texcoord1.xyz;
	r0.xyz = r0.xyz * r0.www + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r3.xyz, asfloat(r1.xyz));
	r1.x = asint(saturate(dot(r3.xyz, cb2[0].xyz)));
	r0.x = saturate(dot(cb2[0].xyz, r0.xyz));
	r0.y = abs(r0.w) + asfloat(r1.x);
	r0.y = r0.y + 0.00000999999975;
	r0.y = 0.5 / r0.y;
	r0.y = r0.y * 0.999999881;
	r0.y = asfloat(r1.x) * r0.y;
	r1.xyz = asint(r4.xyz * r0.yyy);
	r0.x = -(r0.x) + 1;
	r0.y = r0.x * r0.x;
	r0.y = r0.y * r0.y;
	r0.x = r0.x * r0.y;
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r3.xyz = r6.xyz * float3(0.5, 0.5, 0.5);
	r0.y = -(abs(r0.w)) + 1;
	r0.z = r0.y * r0.y;
	r0.z = r0.z * r0.z;
	r0.y = r0.y * r0.z;
	r0.y = r0.y * 0.0000000223517418 + 0.0399999991;
	r0.yzw = r0.yyy * r3.xyz;
	r0.xyz = asfloat(r1.xyz) * r0.xxx + r0.yzw;
	o.xyz = asfloat(r2.xyz) * i.color.xyz + r0.xyz;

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
float4 _OpacityClamp;
float4 _TransitionDistance;
float4 _Falloff;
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
float4 cb0[11];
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
	o.texcoord3 = t5.x * cb0[2].xyz + t5.y * cb0[3].xyz + t5.z * cb0[4].xyz + t5.w * cb0[5].xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _TextureSample0_ST;
cb0[9] = float4(_OpacityClamp.x, _TransitionDistance.x, _Falloff.x, 0.0);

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
	r0.xyz = -(i.texcoord2.xyz) + cb2[0].xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = asint(r0.www * r0.xyz);
	r2.xyz = -(i.texcoord2.xyz) + cb1[4].xyz;
	r1.w = asint(dot(r2.xyz, r2.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r2.xyz = asfloat(r1.www) * r2.xyz;
	r3.xy = i.texcoord.xy * cb0[8].xy + cb0[8].zw;
	r3.x = _TextureSample0.Sample(sampler__TextureSample0, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r1.w = asint(cb0[6].y + cb0[6].x);
	r1.w = asint(asfloat(r1.w) + cb0[6].z);
	r1.w = asint(asfloat(r1.w) * 0.333333343);
	r1.w = asint(max(asfloat(r1.w), cb0[9].x));
	r1.w = asint(min(asfloat(r1.w), 1));
	r3.xyz = i.texcoord2.xyz + -(cb1[4].xyz);
	r2.w = dot(r3.xyz, r3.xyz);
	r2.w = sqrt(r2.w);
	r2.w = r2.w / cb0[9].y;
	r2.w = log2(r2.w);
	r2.w = r2.w * cb0[9].z;
	r2.w = exp2(r2.w);
	r2.w = min(r2.w, 1);
	r3.x = dot(i.texcoord1.xyz, r2.xyz);
	r3.x = -(r3.x) + 1;
	r3.x = log2(r3.x);
	r3.x = r3.x * 2.5;
	r3.x = exp2(r3.x);
	r1.w = asint(asfloat(r1.w) * r3.w);
	r2.w = -(r2.w) + 1;
	r1.w = asint(asfloat(r1.w) * r2.w);
	r1.w = asint(r3.x * asfloat(r1.w));
	o.w = saturate(asfloat(r1.w) * i.color.w);
	r3.xyz = i.texcoord2.yyy * cb0[3].xyz;
	r3.xyz = cb0[2].xyz * i.texcoord2.xxx + r3.xyz;
	r3.xyz = cb0[4].xyz * i.texcoord2.zzz + r3.xyz;
	r3.xyz = r3.xyz + cb0[5].xyz;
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
	r3.xyz = asfloat(r1.www) * cb0[6].xyz;
	r1.w = asint(dot(i.texcoord1.xyz, i.texcoord1.xyz));
	r1.w = asint(rsqrt(asfloat(r1.w)));
	r4.xyz = asfloat(r1.www) * i.texcoord1.xyz;
	r0.xyz = r0.xyz * r0.www + r2.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = max(r0.w, 0.00100000005);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r0.w = dot(r4.xyz, r2.xyz);
	r1.w = asint(saturate(dot(r4.xyz, asfloat(r1.xyz))));
	r0.x = saturate(dot(asfloat(r1.xyz), r0.xyz));
	r0.y = abs(r0.w) + asfloat(r1.w);
	r0.y = r0.y + 0.00000999999975;
	r0.y = 0.5 / r0.y;
	r0.y = r0.y * 0.999999881;
	r0.y = asfloat(r1.w) * r0.y;
	r0.yzw = r3.xyz * r0.yyy;
	r0.x = -(r0.x) + 1;
	r1.x = asint(r0.x * r0.x);
	r1.x = asint(asfloat(r1.x) * asfloat(r1.x));
	r0.x = r0.x * asfloat(r1.x);
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	o.xyz = r0.xxx * r0.yzw;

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
	float2 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
};

struct PS_IN
{
	noperspective float4 sv_position : SV_Position;
	float2 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
};

Texture3D _DitherMaskLOD;
Texture2D _TextureSample0;

SamplerState sampler__DitherMaskLOD;
SamplerState sampler__TextureSample0;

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
#if defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)
float4 unity_ShadowSplitSpheres[4];
#endif
float4 unity_ShadowSplitSqRadii;
float4 unity_LightShadowBias;
float4 _LightSplitsNear;
float4 _LightSplitsFar;
float4x4 unity_WorldToShadow[4];
float4 _LightColor0;
float4 _TextureSample0_ST;
float4 _OpacityClamp;
float4 _TransitionDistance;
float4 _Falloff;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;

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

float4 cb2[7];
cb2[0] = _WorldSpaceLightPos0;
cb2[1] = _LightPositionRangeLocal;
cb2[2] = _LightProjectionParams;
cb2[3] = unity_4LightPosX0;
cb2[4] = unity_4LightPosY0;
cb2[5] = unity_4LightPosZ0;
cb2[6] = unity_4LightAtten0;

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
	float4 t2 = t0.w * cb3[20];
	float3 t3 = float3(dot(i.normal, cb2[4].xyz), dot(i.normal, cb2[5].xyz), dot(i.normal, cb2[6].xyz));
	float t4 = dot(normalize(t3), normalize(t1));
	float t5 = sqrt(1 - t4 * t4) * cb1[5].z;
	float3 t6 = cb1[5].z != 0 ? t0.xyz - t5 * normalize(t3) : t0.xyz;
	float4 t7 = t6.x * cb3[17] + t6.y * cb3[18] + t6.z * cb3[19];
	float2 t8 = t2.zw + t7.zw;
	float t9 = t8.x + max(min(cb1[5].x / t8.y, 0), -1);
	o.sv_position = float4(t2.xy + t7.xy, lerp(t9, min(t8.y, t9), cb1[5].y), t8.y);
	o.texcoord1 = i.texcoord.xy;
	o.texcoord2 = i.position.x * cb2[0].xyz + i.position.y * cb2[1].xyz + i.position.z * cb2[2].xyz + i.position.w * cb2[3].xyz;
	o.texcoord3 = normalize(t3);
	o.color = i.color;

	return o;

}

float4 frag(PS_IN i) : SV_Target
{
float4 cb0[6];
cb0[0] = _LightColor0;
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _TextureSample0_ST;
cb0[5] = float4(_OpacityClamp.x, _TransitionDistance.x, _Falloff.x, 0.0);

float4 cb1[5];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);


	float4 o;

	int4 r0;
	float4 r1;
	r0.xyz = asint(i.texcoord2.xyz + -(cb1[4].xyz));
	r0.x = asint(dot(asfloat(r0.xyz), asfloat(r0.xyz)));
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) / cb0[5].y);
	r0.x = asint(log2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * cb0[5].z);
	r0.x = asint(exp2(asfloat(r0.x)));
	r0.x = asint(min(asfloat(r0.x), 1));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.y = asint(cb0[0].y + cb0[0].x);
	r0.y = asint(asfloat(r0.y) + cb0[0].z);
	r0.y = asint(asfloat(r0.y) * 0.333333343);
	r0.y = asint(max(asfloat(r0.y), cb0[5].x));
	r0.y = asint(min(asfloat(r0.y), 1));
	r0.zw = asint(i.texcoord1.xy * cb0[4].xy + cb0[4].zw);
	r1.x = _TextureSample0.Sample(sampler__TextureSample0, asfloat(r0.zw));
	r1.yzw = float3(0, 0, 1);
	r0.y = asint(asfloat(r0.y) * r1.w);
	r0.x = asint(asfloat(r0.x) * asfloat(r0.y));
	r0.yzw = asint(-(i.texcoord2.xyz) + cb1[4].xyz);
	r1.x = dot(asfloat(r0.yzw), asfloat(r0.yzw));
	r1.x = rsqrt(r1.x);
	r0.yzw = asint(asfloat(r0.yzw) * r1.xxx);
	r0.y = asint(dot(i.texcoord3.xyz, asfloat(r0.yzw)));
	r0.y = asint(-(asfloat(r0.y)) + 1);
	r0.y = asint(log2(asfloat(r0.y)));
	r0.y = asint(asfloat(r0.y) * 2.5);
	r0.y = asint(exp2(asfloat(r0.y)));
	r0.x = asint(asfloat(r0.y) * asfloat(r0.x));
	r0.x = asint(saturate(asfloat(r0.x) * i.color.w));
	r0.z = asint(asfloat(r0.x) * 0.9375);
	r0.xy = asint(i.sv_position.xy * float2(0.25, 0.25));
	r0.x = asint(_DitherMaskLOD.Sample(sampler__DitherMaskLOD, asfloat(r0.xyz)));
	r0.yzw = asint(float3(0, 0, 1));
	r0.x = asint(asfloat(r0.w) + -0.00999999978);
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
