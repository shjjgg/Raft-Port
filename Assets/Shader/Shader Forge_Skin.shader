Shader "Shader Forge/Skin"
{
    Properties
{
		_MainTex ("Base Color", 2D) = "white" {}
		_Color ("Color", Vector) = (0.5019608,0.5019608,0.5019608,1)
		_Gloss ("Gloss", 2D) = "black" {}
		_BumpMap ("Normal Map", 2D) = "bump" {}
		_Gloss_Multiplyer ("Gloss_Multiplyer", Range(0, 3)) = 1
		_SSS_color ("SSS_color", Vector) = (1,0,0,1)
		_SSS_Mask ("SSS_Mask", 2D) = "white" {}
		_SSS_Amount ("SSS_Amount", Range(0, 1)) = 0
	
        _LightTexture0 ("LightTexture0", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" }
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
	float3 normal : NORMAL;
	float4 tangent : TANGENT;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
};

Texture2D _BumpMap;
Texture2D _Gloss;
Texture2D _MainTex;
Texture2D _SSS_Mask;

SamplerState sampler__BumpMap;
SamplerState sampler__Gloss;
SamplerState sampler__MainTex;
SamplerState sampler__SSS_Mask;
SamplerState sampler_unity_SpecCube0;
SamplerState sampler_unity_SpecCube1;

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
float4 _MainTex_ST;
float4 _BumpMap_ST;
float4 _Gloss_ST;
float4 _Gloss_Multiplyer;
float4 _SSS_color;
float4 _SSS_Mask_ST;
float4 _SSS_Amount;
float4 _LightPositionRangeLocal;
float4 _LightProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_SpecCube0_BoxMax;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(VS_IN i)
{
float4 cb0[7];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb0[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb0[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
cb0[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);

float4 cb1[21];
cb1[0] = glstate_lightmodel_ambient;
cb1[1] = unity_AmbientSky;
cb1[2] = unity_AmbientEquator;
cb1[3] = unity_AmbientGround;
cb1[4] = unity_IndirectSpecColor;
cb1[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
cb1[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
cb1[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
cb1[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
cb1[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
cb1[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
cb1[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
cb1[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
cb1[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
cb1[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
cb1[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
cb1[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
cb1[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
cb1[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
cb1[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
cb1[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);


	VS_OUT o;

	float4 t0 = i.position.x * cb0[0] + i.position.y * cb0[1] + i.position.z * cb0[2];
	float4 t1 = t0 + cb0[3];
	float3 t2 = i.tangent.x * cb0[0].xyz + i.tangent.y * cb0[1].xyz + i.tangent.z * cb0[2].xyz;
	float3 t3 = float3(dot(i.normal, cb0[4].xyz), dot(i.normal, cb0[5].xyz), dot(i.normal, cb0[6].xyz));
	o.sv_position = t1.x * cb1[17] + t1.y * cb1[18] + t1.z * cb1[19] + t1.w * cb1[20];
	o.texcoord = i.texcoord;
	o.texcoord1 = i.position.w * cb0[3] + t0;
	o.texcoord2 = normalize(t3);
	o.texcoord3 = normalize(t2);
	o.texcoord4 = normalize(i.tangent.w * cross(normalize(t3), normalize(t2)));

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[12];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _LightColor0;
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _Color;
cb0[5] = _MainTex_ST;
cb0[6] = _BumpMap_ST;
cb0[7] = _Gloss_ST;
cb0[8] = float4(_Gloss_Multiplyer.x, 0.0, 0.0, 0.0);
cb0[9] = _SSS_color;
cb0[10] = _SSS_Mask_ST;
cb0[11] = float4(_SSS_Amount.x, 0.0, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _WorldSpaceLightPos0;
cb1[1] = _LightPositionRangeLocal;
cb1[2] = _LightProjectionParams;
cb1[3] = unity_4LightPosX0;
cb1[4] = unity_4LightPosY0;

float4 cb2[1];
cb2[0] = glstate_lightmodel_ambient;

float4 cb3[1];
cb3[0] = unity_SpecCube0_BoxMax;

float4 cb4[8];
cb4[0] = _Time;
cb4[1] = _SinTime;
cb4[2] = _CosTime;
cb4[3] = unity_DeltaTime;
cb4[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb4[5] = _ProjectionParams;
cb4[6] = _ScreenParams;
cb4[7] = _ZBufferParams;


	float4 o;

	float4 r0;
	float4 r1;
	int4 r2;
	float4 r3;
	int4 r4;
	float4 r5;
	float4 r6;
	float4 r7;
	int3 r8;
	float3 r9;
	int3 r10;
	r0.x = dot(i.texcoord2.xyz, i.texcoord2.xyz);
	r0.x = rsqrt(r0.x);
	r0.xyz = r0.xxx * i.texcoord2.xyz;
	r1.xyz = -(i.texcoord1.xyz) + cb1[4].xyz;
	r0.w = dot(r1.xyz, r1.xyz);
	r0.w = rsqrt(r0.w);
	r2.xyz = asint(r0.www * r1.xyz);
	r3.xy = i.texcoord.xy * cb0[6].xy + cb0[6].zw;
	r3.x = _BumpMap.Sample(sampler__BumpMap, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r3.x = r3.w * r3.x;
	r3.xy = r3.xy * float2(2, 2) + float2(-1, -1);
	r1.w = dot(r3.xy, r3.xy);
	r1.w = min(r1.w, 1);
	r1.w = -(r1.w) + 1;
	r1.w = sqrt(r1.w);
	r3.yzw = r3.yyy * i.texcoord4.xyz;
	r3.xyz = r3.xxx * i.texcoord3.xyz + r3.yzw;
	r0.xyz = r1.www * r0.xyz + r3.xyz;
	r1.w = dot(r0.xyz, r0.xyz);
	r1.w = rsqrt(r1.w);
	r0.xyz = r0.xyz * r1.www;
	r1.w = dot(-(asfloat(r2.xyz)), r0.xyz);
	r1.w = r1.w + r1.w;
	r3.xyz = r0.xyz * -(r1.www) + -(asfloat(r2.xyz));
	r1.w = dot(cb2[0].xyz, cb2[0].xyz);
	r1.w = rsqrt(r1.w);
	r4.xyz = asint(r1.www * cb2[0].xyz);
	r1.xyz = r1.xyz * r0.www + asfloat(r4.xyz);
	r0.w = dot(r1.xyz, r1.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = r0.www * r1.xyz;
	r5.xy = i.texcoord.xy * cb0[7].xy + cb0[7].zw;
	r5.x = _Gloss.Sample(sampler__Gloss, r5.xy);
	r5.yzw = float3(0, 0, 1);
	r0.w = -(r5.x) * cb0[8].x + 1;
	r1.w = r0.w * r0.w;
	r2.w = (0 < cb4[2].w) ? -1 : 0;
	if (r2.w != 0) {
		r2.w = asint(dot(r3.xyz, r3.xyz));
		r2.w = asint(rsqrt(asfloat(r2.w)));
		r5.yzw = asfloat(r2.www) * r3.xyz;
		r6.xyz = -(i.texcoord1.xyz) + cb4[0].xyz;
		r6.xyz = r6.xyz / r5.yzw;
		r7.xyz = -(i.texcoord1.xyz) + cb4[1].xyz;
		r7.xyz = r7.xyz / r5.yzw;
		r8 = (float3(0, 0, 0) < r5.yzw) ? -1 : 0;
		r6.xyz = (r8.xyz != 0) ? r6.xyz : r7.xyz;
		r2.w = asint(min(r6.y, r6.x));
		r2.w = asint(min(r6.z, asfloat(r2.w)));
		r6.xyz = i.texcoord1.xyz + -(cb4[2].xyz);
		r5.yzw = r5.yzw * asfloat(r2.www) + r6.xyz;
	} else {
		r5.yzw = r3.xyz;
	}
	r2.w = asint(-(r0.w) * 0.699999988 + 1.70000005);
	r2.w = asint(r0.w * asfloat(r2.w));
	r2.w = asint(asfloat(r2.w) * 6);
	r6.x = unity_SpecCube0.SampleLevel(sampler_unity_SpecCube0, r5.yzw, asfloat(r2.w));
	r6.yzw = float3(0, 0, 1);
	r3.w = r6.w + -1;
	r3.w = cb4[3].w * r3.w + 1;
	r3.w = log2(r3.w);
	r3.w = r3.w * cb4[3].y;
	r3.w = exp2(r3.w);
	r3.w = r3.w * cb4[3].x;
	r5.yzw = r6.xyz * r3.www;
	r4.w = (cb4[1].w < 0.999989986) ? -1 : 0;
	if (r4.w != 0) {
		r4.w = (0 < cb4[6].w) ? -1 : 0;
		if (r4.w != 0) {
			r4.w = asint(dot(r3.xyz, r3.xyz));
			r4.w = asint(rsqrt(asfloat(r4.w)));
			r7.xyz = r3.xyz * asfloat(r4.www);
			r8 = asint(-(i.texcoord1.xyz) + cb4[4].xyz);
			r8 = asint(asfloat(r8.xyz) / r7.xyz);
			r9 = -(i.texcoord1.xyz) + cb4[5].xyz;
			r9 = r9.xyz / r7.xyz;
			r10 = (float3(0, 0, 0) < r7.xyz) ? -1 : 0;
			r8 = (r10.xyz != 0) ? r8.xyz : asint(r9.xyz);
			r4.w = asint(min(asfloat(r8.y), asfloat(r8.x)));
			r4.w = asint(min(asfloat(r8.z), asfloat(r4.w)));
			r8 = asint(i.texcoord1.xyz + -(cb4[6].xyz));
			r3.xyz = r7.xyz * asfloat(r4.www) + asfloat(r8.xyz);
		}
		r7.x = unity_SpecCube1.SampleLevel(sampler_unity_SpecCube1, r3.xyz, asfloat(r2.w));
		r7.yzw = float3(0, 0, 1);
		r2.w = asint(r7.w + -1);
		r2.w = asint(cb4[7].w * asfloat(r2.w) + 1);
		r2.w = asint(log2(asfloat(r2.w)));
		r2.w = asint(asfloat(r2.w) * cb4[7].y);
		r2.w = asint(exp2(asfloat(r2.w)));
		r2.w = asint(asfloat(r2.w) * cb4[7].x);
		r3.xyz = r7.xyz * asfloat(r2.www);
		r6.xyz = r3.www * r6.xyz + -(r3.xyz);
		r5.yzw = cb4[1].www * r6.xyz + r3.xyz;
	}
	r2.w = asint(dot(r0.xyz, asfloat(r4.xyz)));
	r3.x = max(asfloat(r2.w), 0);
	r3.y = min(r3.x, 1);
	r3.z = saturate(dot(asfloat(r4.xyz), r1.xyz));
	r4.xy = asint(i.texcoord.xy * cb0[5].xy + cb0[5].zw);
	r4.x = asint(_MainTex.Sample(sampler__MainTex, asfloat(r4.xy)));
	r4.yzw = asint(float3(0, 0, 1));
	r4.xyz = asint(asfloat(r4.xyz) * cb0[4].xyz);
	r4.xyz = asint(asfloat(r4.xyz) * float3(0.959999979, 0.959999979, 0.959999979));
	r2.x = asint(dot(r0.xyz, asfloat(r2.xyz)));
	r0.x = saturate(dot(r0.xyz, r1.xyz));
	r0.y = -(r0.w) * r0.w + 1;
	r0.z = abs(asfloat(r2.x)) * r0.y + r1.w;
	r0.y = r3.y * r0.y + r1.w;
	r0.y = r0.y * abs(asfloat(r2.x));
	r0.y = r3.y * r0.z + r0.y;
	r0.y = r0.y + 0.00000999999975;
	r0.y = 0.5 / r0.y;
	r0.z = r1.w * r1.w;
	r1.x = r0.x * r0.z + -(r0.x);
	r0.x = r1.x * r0.x + 1;
	r0.z = r0.z * 0.318309873;
	r0.x = r0.x * r0.x + 0.000000100000001;
	r0.x = r0.z / r0.x;
	r0.x = r0.x * r0.y;
	r0.x = r3.y * r0.x;
	r0.x = r0.x * 3.14159274;
	r0.x = max(r0.x, 0);
	r0.y = r1.w * r1.w + 1;
	r0.y = 1 / r0.y;
	r1.xyz = r0.xxx * cb0[2].xyz;
	r0.x = -(r3.z) + 1;
	r0.z = r0.x * r0.x;
	r0.z = r0.z * r0.z;
	r0.x = r0.x * r0.z;
	r0.x = r0.x * 0.959999979 + 0.0399999991;
	r0.z = saturate(r5.x * cb0[8].x + 0.0400000215);
	r1.w = -(abs(asfloat(r2.x))) + 1;
	r2.x = asint(r1.w * r1.w);
	r2.x = asint(asfloat(r2.x) * asfloat(r2.x));
	r1.w = r1.w * asfloat(r2.x);
	r0.z = r0.z + -0.0399999991;
	r0.z = r1.w * r0.z + 0.0399999991;
	r2.xyz = asint(r0.zzz * r5.yzw);
	r2.xyz = asint(r0.yyy * asfloat(r2.xyz));
	r0.xyz = r1.xyz * r0.xxx + asfloat(r2.xyz);
	r1.xy = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r5.x = _SSS_Mask.Sample(sampler__SSS_Mask, r1.xy);
	r5.yzw = float3(0, 0, 1);
	r1.x = r5.x * cb0[11].x;
	r1.xyz = r1.xxx * cb0[9].xyz;
	r2.xyz = asint(-(r1.xyz) * float3(0.5, 0.5, 0.5) + float3(1, 1, 1));
	r5.xyz = asfloat(r2.xyz) * asfloat(r2.www);
	r1.xyz = r1.xyz * float3(0.5, 0.5, 0.5) + r5.xyz;
	r1.xyz = max(r1.xyz, float3(0, 0, 0));
	r2.y = asint(r3.z + r3.z);
	r2.y = asint(r3.z * asfloat(r2.y));
	r2.x = asint(-(asfloat(r2.w)) * asfloat(r2.x) + 1);
	r2.z = asint(asfloat(r2.x) * asfloat(r2.x));
	r2.z = asint(asfloat(r2.z) * asfloat(r2.z));
	r2.x = asint(asfloat(r2.x) * asfloat(r2.z));
	r0.w = asfloat(r2.y) * r0.w + -0.5;
	r2.x = asint(r0.w * asfloat(r2.x) + 1);
	r0.w = r0.w * r1.w + 1;
	r0.w = r0.w * asfloat(r2.x);
	r1.xyz = r0.www * r3.xxx + r1.xyz;
	r2.xyz = asint(cb3[0].xyz + cb3[0].xyz);
	r1.xyz = r1.xyz * cb0[2].xyz + asfloat(r2.xyz);
	o.xyz = r1.xyz * asfloat(r4.xyz) + r0.xyz;
	o.w = 1;

	return o;

}
            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ForwardAdd" }
			Cull Back
			ZWrite On
			ZTest LEqual
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float3 normal : NORMAL;
	float4 tangent : TANGENT;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float4 texcoord1 : TEXCOORD1;
	float3 texcoord2 : TEXCOORD2;
	float3 texcoord3 : TEXCOORD3;
	float3 texcoord4 : TEXCOORD4;
	float3 texcoord5 : TEXCOORD5;
};

Texture2D _BumpMap;
Texture2D _Gloss;
Texture2D _LightTexture0;
Texture2D _MainTex;
Texture2D _SSS_Mask;

SamplerState sampler__BumpMap;
SamplerState sampler__Gloss;
SamplerState sampler__LightTexture0;
SamplerState sampler__MainTex;
SamplerState sampler__SSS_Mask;

float4x4 unity_WorldToLight;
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
float4 _MainTex_ST;
float4 _BumpMap_ST;
float4 _Gloss_ST;
float4 _Gloss_Multiplyer;
float4 _SSS_color;
float4 _SSS_Mask_ST;
float4 _SSS_Amount;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;

VS_OUT vert(VS_IN i)
{
float4 cb0[6];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);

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

	float3 t0 = i.tangent.x * cb1[0].xyz + i.tangent.y * cb1[1].xyz + i.tangent.z * cb1[2].xyz;
	float4 t1 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2];
	float4 t2 = t1 + cb1[3];
	float3 t3 = float3(dot(i.normal, cb1[4].xyz), dot(i.normal, cb1[5].xyz), dot(i.normal, cb1[6].xyz));
	o.sv_position = t2.x * cb2[17] + t2.y * cb2[18] + t2.z * cb2[19] + t2.w * cb2[20];
	o.texcoord = i.texcoord;
	o.texcoord1 = i.position.w * cb1[3] + t1;
	o.texcoord2 = normalize(t3);
	o.texcoord3 = normalize(t0);
	o.texcoord4 = normalize(i.tangent.w * cross(normalize(t3), normalize(t0)));
	o.texcoord5 = (i.position.w * cb1[3].x + t1.x) * cb0[2].xyz + (i.position.w * cb1[3].y + t1.y) * cb0[3].xyz + (i.position.w * cb1[3].z + t1.z) * cb0[4].xyz + (i.position.w * cb1[3].w + t1.w) * cb0[5].xyz;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _LightColor0;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = _Color;
cb0[9] = _MainTex_ST;
cb0[10] = _BumpMap_ST;
cb0[11] = _Gloss_ST;
cb0[12] = float4(_Gloss_Multiplyer.x, 0.0, 0.0, 0.0);
cb0[13] = _SSS_color;
cb0[14] = _SSS_Mask_ST;
cb0[15] = float4(_SSS_Amount.x, 0.0, 0.0, 0.0);

float4 cb1[5];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);

float4 cb2[1];
cb2[0] = _WorldSpaceLightPos0;


	float4 o;

	float4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float3 r4;
	r0.x = dot(i.texcoord2.xyz, i.texcoord2.xyz);
	r0.x = rsqrt(r0.x);
	r0.xyz = r0.xxx * i.texcoord2.xyz;
	r1.xy = i.texcoord.xy * cb0[10].xy + cb0[10].zw;
	r1.x = _BumpMap.Sample(sampler__BumpMap, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.x = r1.w * r1.x;
	r1.xy = r1.xy * float2(2, 2) + float2(-1, -1);
	r2.xyz = r1.yyy * i.texcoord4.xyz;
	r2.xyz = r1.xxx * i.texcoord3.xyz + r2.xyz;
	r0.w = dot(r1.xy, r1.xy);
	r0.w = min(r0.w, 1);
	r0.w = -(r0.w) + 1;
	r0.w = sqrt(r0.w);
	r0.xyz = r0.www * r0.xyz + r2.xyz;
	r0.w = dot(r0.xyz, r0.xyz);
	r0.w = rsqrt(r0.w);
	r0.xyz = r0.www * r0.xyz;
	r1.xyz = cb2[0].www * -(i.texcoord1.xyz) + cb2[0].xyz;
	r0.w = dot(r1.xyz, r1.xyz);
	r0.w = rsqrt(r0.w);
	r1.xyz = r0.www * r1.xyz;
	r2.xyz = -(i.texcoord1.xyz) + cb1[4].xyz;
	r0.w = dot(r2.xyz, r2.xyz);
	r0.w = rsqrt(r0.w);
	r3.xyz = r2.xyz * r0.www + r1.xyz;
	r2.xyz = r0.www * r2.xyz;
	r0.w = dot(r0.xyz, r2.xyz);
	r1.w = dot(r3.xyz, r3.xyz);
	r1.w = rsqrt(r1.w);
	r2.xyz = r1.www * r3.xyz;
	r1.w = saturate(dot(r0.xyz, r2.xyz));
	r0.x = dot(r0.xyz, r1.xyz);
	r0.y = saturate(dot(r1.xyz, r2.xyz));
	r1.xy = i.texcoord.xy * cb0[11].xy + cb0[11].zw;
	r2.x = _Gloss.Sample(sampler__Gloss, r1.xy);
	r2.yzw = float3(0, 0, 1);
	r0.z = -(r2.x) * cb0[12].x + 1;
	r1.x = r0.z * r0.z;
	r1.y = r1.x * r1.x;
	r1.z = r1.w * r1.y + -(r1.w);
	r1.z = r1.z * r1.w + 1;
	r1.z = r1.z * r1.z + 0.000000100000001;
	r1.y = r1.y * 0.318309873;
	r1.y = r1.y / r1.z;
	r1.z = -(r0.z) * r0.z + 1;
	r1.w = abs(r0.w) * r1.z + r1.x;
	r2.x = max(r0.x, 0);
	r2.y = min(r2.x, 1);
	r1.x = r2.y * r1.z + r1.x;
	r1.x = abs(r0.w) * r1.x;
	r0.w = -(abs(r0.w)) + 1;
	r1.x = r2.y * r1.w + r1.x;
	r1.x = r1.x + 0.00000999999975;
	r1.x = 0.5 / r1.x;
	r1.x = r1.y * r1.x;
	r1.x = r2.y * r1.x;
	r1.x = r1.x * 3.14159274;
	r1.x = max(r1.x, 0);
	r1.y = dot(i.texcoord5.xyz, i.texcoord5.xyz);
	r3.x = _LightTexture0.Sample(sampler__LightTexture0, r1.yy);
	r3.yzw = float3(0, 0, 1);
	r1.yzw = r3.xxx * cb0[6].xyz;
	r2.yzw = r1.xxx * r1.yzw;
	r1.x = -(r0.y) + 1;
	r3.x = r1.x * r1.x;
	r3.x = r3.x * r3.x;
	r1.x = r1.x * r3.x;
	r1.x = r1.x * 0.959999979 + 0.0399999991;
	r2.yzw = r1.xxx * r2.yzw;
	r1.x = r0.y + r0.y;
	r0.y = r0.y * r1.x;
	r0.y = r0.y * r0.z + -0.5;
	r0.z = r0.w * r0.w;
	r0.z = r0.z * r0.z;
	r0.z = r0.w * r0.z;
	r0.z = r0.y * r0.z + 1;
	r3.xy = i.texcoord.xy * cb0[14].xy + cb0[14].zw;
	r3.x = _SSS_Mask.Sample(sampler__SSS_Mask, r3.xy);
	r3.yzw = float3(0, 0, 1);
	r0.w = r3.x * cb0[15].x;
	r3.xyz = r0.www * cb0[13].xyz;
	r4 = -(r3.xyz) * float3(0.5, 0.5, 0.5) + float3(1, 1, 1);
	r0.w = -(r0.x) * r4.x + 1;
	r4 = r0.xxx * r4.xyz;
	r3.xyz = r3.xyz * float3(0.5, 0.5, 0.5) + r4.xyz;
	r3.xyz = max(r3.xyz, float3(0, 0, 0));
	r0.x = r0.w * r0.w;
	r0.x = r0.x * r0.x;
	r0.x = r0.w * r0.x;
	r0.x = r0.y * r0.x + 1;
	r0.x = r0.z * r0.x;
	r0.xyz = r0.xxx * r2.xxx + r3.xyz;
	r0.xyz = r1.yzw * r0.xyz;
	r1.xy = i.texcoord.xy * cb0[9].xy + cb0[9].zw;
	r1.x = _MainTex.Sample(sampler__MainTex, r1.xy);
	r1.yzw = float3(0, 0, 1);
	r1.xyz = r1.xyz * cb0[8].xyz;
	r1.xyz = r1.xyz * float3(0.959999979, 0.959999979, 0.959999979);
	o.xyz = r0.xyz * r1.xyz + r2.yzw;
	o.w = 0;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
