Shader "UltimateWater/Deferred/FinalColorMix"
{
    Properties
{
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _CameraGBufferTexture0 ("CameraGBufferTexture0", 2D) = "white" {}
        _CameraGBufferTexture1 ("CameraGBufferTexture1", 2D) = "white" {}
        _CameraGBufferTexture2 ("CameraGBufferTexture2", 2D) = "white" {}
        _GlobalWaterLookupTex ("GlobalWaterLookupTex", 2D) = "white" {}
        _RefractionTex ("RefractionTex", 2D) = "white" {}
        _WaterColorTex ("WaterColorTex", 2D) = "white" {}
        _WaterlessDepthTexture ("WaterlessDepthTexture", 2D) = "white" {}
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _CameraGBufferTexture0;
Texture2D _CameraGBufferTexture1;
Texture2D _CameraGBufferTexture2;
Texture2D _GlobalWaterLookupTex;
Texture2D _RefractionTex;
Texture2D _WaterColorTex;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture2;
SamplerState sampler__GlobalWaterLookupTex;
SamplerState sampler__RefractionTex;
SamplerState sampler__WaterColorTex;
SamplerState sampler__WaterlessDepthTexture;

float4x4 UNITY_MATRIX_VP_INVERSE;
float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _EdgeBlendFactorInv;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = i.position;
	o.texcoord = float4(i.texcoord, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[57];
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
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(UNITY_MATRIX_VP_INVERSE[0][0], UNITY_MATRIX_VP_INVERSE[1][0], UNITY_MATRIX_VP_INVERSE[2][0], UNITY_MATRIX_VP_INVERSE[3][0]);
cb0[54] = float4(UNITY_MATRIX_VP_INVERSE[0][1], UNITY_MATRIX_VP_INVERSE[1][1], UNITY_MATRIX_VP_INVERSE[2][1], UNITY_MATRIX_VP_INVERSE[3][1]);
cb0[55] = float4(UNITY_MATRIX_VP_INVERSE[0][2], UNITY_MATRIX_VP_INVERSE[1][2], UNITY_MATRIX_VP_INVERSE[2][2], UNITY_MATRIX_VP_INVERSE[3][2]);
cb0[56] = float4(UNITY_MATRIX_VP_INVERSE[0][3], UNITY_MATRIX_VP_INVERSE[1][3], UNITY_MATRIX_VP_INVERSE[2][3], UNITY_MATRIX_VP_INVERSE[3][3]);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

float4 cb2[7];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(_EdgeBlendFactorInv.x, 0.0, 0.0, 0.0);


	float4 o;

	int4 r0;
	float4 r1;
	int4 r2;
	int4 r3;
	int4 r4;
	float4 r5;
	int4 r6;
	r0.x = asint(_CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, i.texcoord.xy, i.texcoord.w));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, i.texcoord.xy, i.texcoord.w);
	r1.yzw = float3(0, 0, 1);
	r0.y = (r1.x < asfloat(r0.x)) ? -1 : 0;
	if (r0.y != 0) {
		r2.x = asint(_CameraGBufferTexture0.SampleLevel(sampler__CameraGBufferTexture0, i.texcoord.xy, i.texcoord.w));
		r2.yzw = asint(float3(0, 0, 1));
		r3.y = asint(_CameraGBufferTexture1.SampleLevel(sampler__CameraGBufferTexture1, i.texcoord.xy, i.texcoord.w).wxyz);
		r3.xzw = asint(float3(1, 0, 0));
		r4.x = asint(_CameraGBufferTexture2.SampleLevel(sampler__CameraGBufferTexture2, i.texcoord.xy, i.texcoord.w));
		r4.yzw = asint(float3(0, 0, 1));
		r5.x = asfloat(r2.w);
		r5.y = 0.125;
		r5.x = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, r5.xy, 0);
		r5.yzw = float3(0, 0, 1);
		r0.yzw = asint(asfloat(r4.xyz) * float3(2, 2, 2) + float3(-1, -1, -1));
		r1.yz = i.texcoord.xy * float2(2, 2) + float2(-1, -1);
		r6 = asint(-(r1.z) * cb0[54]);
		r6 = asint(cb0[53] * r1.y + asfloat(r6));
		r6 = asint(cb0[55] * asfloat(r0.x) + asfloat(r6));
		r6 = asint(asfloat(r6) + cb0[56]);
		r1.yzw = asfloat(r6.xyz) / asfloat(r6.www);
		r0.x = asint(cb1[7].z * asfloat(r0.x) + cb1[7].w);
		r0.x = asint(1 / asfloat(r0.x));
		r1.x = cb1[7].z * r1.x + cb1[7].w;
		r1.x = 1 / r1.x;
		r1.yzw = -(r1.yzw) + cb1[4].xyz;
		r2.y = asint(dot(r1.yzw, r1.yzw));
		r2.y = asint(rsqrt(asfloat(r2.y)));
		r1.yzw = r1.yzw * asfloat(r2.yyy);
		r2.y = (asfloat(r4.w) < 0.5) ? -1 : 0;
		r2.z = asint(r5.w * 0.0399999991);
		r4.xy = asint(asfloat(r0.yw) * asfloat(r2.zz));
		r4.z = 0;
		r6.xyz = asint(asfloat(r4.xyz) + i.texcoord.xyw);
		r6.x = asint(_WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, asfloat(r6.xy), asfloat(r6.z)));
		r6.yzw = asint(float3(0, 0, 1));
		r2.z = asint(cb1[7].z * asfloat(r6.x) + cb1[7].w);
		r2.z = asint(1 / asfloat(r2.z));
		r2.z = asint(-(asfloat(r0.x)) + asfloat(r2.z));
		r2.z = asint(saturate(asfloat(r2.z) * 4));
		r4.xyz = asint(asfloat(r4.xyz) * asfloat(r2.zzz) + i.texcoord.xyw);
		r6.x = asint(_RefractionTex.SampleLevel(sampler__RefractionTex, asfloat(r4.xy), asfloat(r4.z)));
		r6.yzw = asint(float3(0, 0, 1));
		r4.x = asint(_WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, asfloat(r4.xy), asfloat(r4.z)));
		r4.yzw = asint(float3(0, 0, 1));
		r2.z = asint(cb1[7].z * asfloat(r4.x) + cb1[7].w);
		r2.z = asint(1 / asfloat(r2.z));
		r2.z = asint(-(asfloat(r0.x)) + asfloat(r2.z));
		r4.xyz = asint(asfloat(r2.zzz) * -(r5.xyz));
		r4.xyz = asint(asfloat(r4.xyz) * float3(1.44269502, 1.44269502, 1.44269502));
		r4.xyz = asint(exp2(asfloat(r4.xyz)));
		r2.z = (asfloat(r2.z) < 0) ? -1 : 0;
		r4.xyz = (r2.zzz != 0) ? int3(0, 0, 0) : r4.xyz;
		r4.xyz = asint(asfloat(r6.xyz) * asfloat(r4.xyz));
		r4.xyz = (r2.yyy != 0) ? r6.xyz : r4.xyz;
		r5.x = _WaterColorTex.SampleLevel(sampler__WaterColorTex, i.texcoord.xy, i.texcoord.w);
		r5.yzw = float3(0, 0, 1);
		r0.y = asint(dot(asfloat(r0.yzw), r1.yzw));
		r3.x = asint(max(asfloat(r0.y), 0));
		r0.y = asint(-(asfloat(r3.x)) * asfloat(r3.x) + 1);
		r0.z = (0.562500238 >= asfloat(r0.y)) ? -1 : 0;
		r0.w = ~r0.z;
		r0.y = asint(-(asfloat(r0.y)) * 1.77777696 + 1);
		r0.y = asint(sqrt(asfloat(r0.y)));
		r6.x = (r0.z != 0) ? r0.y : r3.x;
		r6.yzw = int3(1017585127, 1017585127, 1017585127);
		r3 = (r2.y != 0) ? r6 : r3;
		r0.y = r0.w & r2.y;
		r6 = asint(-(asfloat(r3)) + float4(1, 1, 1, 1));
		r0.z = asint(asfloat(r6.x) * asfloat(r6.x));
		r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
		r0.z = asint(asfloat(r6.x) * asfloat(r0.z));
		r1.yzw = asfloat(r0.zzz) * asfloat(r6.yzw) + asfloat(r3.yzw);
		r1.yzw = -(r1.yzw) + float3(1, 1, 1);
		r0.yzw = (r0.yyy != 0) ? int3(0, 0, 0) : asint(r1.yzw);
		r0.yzw = asint(asfloat(r0.yzw) * asfloat(r4.xyz));
		r1.y = cb2[6].x * 0.600000024;
		r0.x = asint(-(asfloat(r0.x)) + r1.x);
		r0.x = asint(saturate(abs(asfloat(r0.x)) * r1.y));
		r1.x = _RefractionTex.SampleLevel(sampler__RefractionTex, i.texcoord.xy, i.texcoord.w);
		r1.yzw = float3(0, 0, 1);
		r0.yzw = asint(asfloat(r0.yzw) * asfloat(r2.xxx) + r5.xyz);
		r0.yzw = asint(-(r1.xyz) + asfloat(r0.yzw));
		o.xyz = asfloat(r0.xxx) * asfloat(r0.yzw) + r1.xyz;
		o.w = 1;
		return o;
	} else {
		o.x = _RefractionTex.SampleLevel(sampler__RefractionTex, i.texcoord.xy, i.texcoord.w);
		o.yzw = float3(0, 0, 1);
		return o;
	}

	return o;

}
            ENDCG
        }
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _CameraGBufferTexture0;
Texture2D _CameraGBufferTexture1;
Texture2D _CameraGBufferTexture2;
Texture2D _GlobalWaterLookupTex;
Texture2D _RefractionTex;
Texture2D _WaterColorTex;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture2;
SamplerState sampler__GlobalWaterLookupTex;
SamplerState sampler__RefractionTex;
SamplerState sampler__WaterColorTex;
SamplerState sampler__WaterlessDepthTexture;

float4x4 UNITY_MATRIX_VP_INVERSE;
float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;
float4 _EdgeBlendFactorInv;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = i.position;
	o.texcoord = float4(i.texcoord, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[57];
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
cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
cb0[34] = float4(0.0, 0.0, 0.0, 0.0);
cb0[35] = float4(0.0, 0.0, 0.0, 0.0);
cb0[36] = float4(0.0, 0.0, 0.0, 0.0);
cb0[37] = float4(0.0, 0.0, 0.0, 0.0);
cb0[38] = float4(0.0, 0.0, 0.0, 0.0);
cb0[39] = float4(0.0, 0.0, 0.0, 0.0);
cb0[40] = float4(0.0, 0.0, 0.0, 0.0);
cb0[41] = float4(0.0, 0.0, 0.0, 0.0);
cb0[42] = float4(0.0, 0.0, 0.0, 0.0);
cb0[43] = float4(0.0, 0.0, 0.0, 0.0);
cb0[44] = float4(0.0, 0.0, 0.0, 0.0);
cb0[45] = float4(0.0, 0.0, 0.0, 0.0);
cb0[46] = float4(0.0, 0.0, 0.0, 0.0);
cb0[47] = float4(0.0, 0.0, 0.0, 0.0);
cb0[48] = float4(0.0, 0.0, 0.0, 0.0);
cb0[49] = float4(0.0, 0.0, 0.0, 0.0);
cb0[50] = float4(0.0, 0.0, 0.0, 0.0);
cb0[51] = float4(0.0, 0.0, 0.0, 0.0);
cb0[52] = float4(0.0, 0.0, 0.0, 0.0);
cb0[53] = float4(UNITY_MATRIX_VP_INVERSE[0][0], UNITY_MATRIX_VP_INVERSE[1][0], UNITY_MATRIX_VP_INVERSE[2][0], UNITY_MATRIX_VP_INVERSE[3][0]);
cb0[54] = float4(UNITY_MATRIX_VP_INVERSE[0][1], UNITY_MATRIX_VP_INVERSE[1][1], UNITY_MATRIX_VP_INVERSE[2][1], UNITY_MATRIX_VP_INVERSE[3][1]);
cb0[55] = float4(UNITY_MATRIX_VP_INVERSE[0][2], UNITY_MATRIX_VP_INVERSE[1][2], UNITY_MATRIX_VP_INVERSE[2][2], UNITY_MATRIX_VP_INVERSE[3][2]);
cb0[56] = float4(UNITY_MATRIX_VP_INVERSE[0][3], UNITY_MATRIX_VP_INVERSE[1][3], UNITY_MATRIX_VP_INVERSE[2][3], UNITY_MATRIX_VP_INVERSE[3][3]);

float4 cb1[8];
cb1[0] = _Time;
cb1[1] = _SinTime;
cb1[2] = _CosTime;
cb1[3] = unity_DeltaTime;
cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb1[5] = _ProjectionParams;
cb1[6] = _ScreenParams;
cb1[7] = _ZBufferParams;

float4 cb2[7];
cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
cb2[6] = float4(_EdgeBlendFactorInv.x, 0.0, 0.0, 0.0);


	float4 o;

	int4 r0;
	float4 r1;
	int4 r2;
	int4 r3;
	int4 r4;
	float4 r5;
	int4 r6;
	r0.x = asint(_CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, i.texcoord.xy, i.texcoord.w));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, i.texcoord.xy, i.texcoord.w);
	r1.yzw = float3(0, 0, 1);
	r0.y = (r1.x < asfloat(r0.x)) ? -1 : 0;
	if (r0.y != 0) {
		r2.x = asint(_CameraGBufferTexture0.SampleLevel(sampler__CameraGBufferTexture0, i.texcoord.xy, i.texcoord.w));
		r2.yzw = asint(float3(0, 0, 1));
		r3.y = asint(_CameraGBufferTexture1.SampleLevel(sampler__CameraGBufferTexture1, i.texcoord.xy, i.texcoord.w).wxyz);
		r3.xzw = asint(float3(1, 0, 0));
		r4.x = asint(_CameraGBufferTexture2.SampleLevel(sampler__CameraGBufferTexture2, i.texcoord.xy, i.texcoord.w));
		r4.yzw = asint(float3(0, 0, 1));
		r5.x = asfloat(r2.w);
		r5.y = 0.125;
		r5.x = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, r5.xy, 0);
		r5.yzw = float3(0, 0, 1);
		r0.yzw = asint(asfloat(r4.xyz) * float3(2, 2, 2) + float3(-1, -1, -1));
		r1.yz = i.texcoord.xy * float2(2, 2) + float2(-1, -1);
		r6 = asint(-(r1.z) * cb0[54]);
		r6 = asint(cb0[53] * r1.y + asfloat(r6));
		r6 = asint(cb0[55] * asfloat(r0.x) + asfloat(r6));
		r6 = asint(asfloat(r6) + cb0[56]);
		r1.yzw = asfloat(r6.xyz) / asfloat(r6.www);
		r0.x = asint(cb1[7].z * asfloat(r0.x) + cb1[7].w);
		r0.x = asint(1 / asfloat(r0.x));
		r1.x = cb1[7].z * r1.x + cb1[7].w;
		r1.x = 1 / r1.x;
		r1.yzw = -(r1.yzw) + cb1[4].xyz;
		r2.y = asint(dot(r1.yzw, r1.yzw));
		r2.y = asint(rsqrt(asfloat(r2.y)));
		r1.yzw = r1.yzw * asfloat(r2.yyy);
		r2.y = (asfloat(r4.w) < 0.5) ? -1 : 0;
		r2.z = asint(r5.w * 0.0399999991);
		r4.xy = asint(asfloat(r0.yw) * asfloat(r2.zz));
		r4.z = 0;
		r6.xyz = asint(asfloat(r4.xyz) + i.texcoord.xyw);
		r6.x = asint(_WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, asfloat(r6.xy), asfloat(r6.z)));
		r6.yzw = asint(float3(0, 0, 1));
		r2.z = asint(cb1[7].z * asfloat(r6.x) + cb1[7].w);
		r2.z = asint(1 / asfloat(r2.z));
		r2.z = asint(-(asfloat(r0.x)) + asfloat(r2.z));
		r2.z = asint(saturate(asfloat(r2.z) * 4));
		r4.xyz = asint(asfloat(r4.xyz) * asfloat(r2.zzz) + i.texcoord.xyw);
		r6.x = asint(_RefractionTex.SampleLevel(sampler__RefractionTex, asfloat(r4.xy), asfloat(r4.z)));
		r6.yzw = asint(float3(0, 0, 1));
		r4.x = asint(_WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, asfloat(r4.xy), asfloat(r4.z)));
		r4.yzw = asint(float3(0, 0, 1));
		r2.z = asint(cb1[7].z * asfloat(r4.x) + cb1[7].w);
		r2.z = asint(1 / asfloat(r2.z));
		r2.z = asint(-(asfloat(r0.x)) + asfloat(r2.z));
		r4.xyz = asint(asfloat(r2.zzz) * -(r5.xyz));
		r4.xyz = asint(asfloat(r4.xyz) * float3(1.44269502, 1.44269502, 1.44269502));
		r4.xyz = asint(exp2(asfloat(r4.xyz)));
		r2.z = (asfloat(r2.z) < 0) ? -1 : 0;
		r4.xyz = (r2.zzz != 0) ? int3(0, 0, 0) : r4.xyz;
		r4.xyz = asint(asfloat(r6.xyz) * asfloat(r4.xyz));
		r4.xyz = (r2.yyy != 0) ? r6.xyz : r4.xyz;
		r5.x = _WaterColorTex.SampleLevel(sampler__WaterColorTex, i.texcoord.xy, i.texcoord.w);
		r5.yzw = float3(0, 0, 1);
		r0.y = asint(dot(asfloat(r0.yzw), r1.yzw));
		r3.x = asint(max(asfloat(r0.y), 0));
		r0.y = asint(-(asfloat(r3.x)) * asfloat(r3.x) + 1);
		r0.z = (0.562500238 >= asfloat(r0.y)) ? -1 : 0;
		r0.w = ~r0.z;
		r0.y = asint(-(asfloat(r0.y)) * 1.77777696 + 1);
		r0.y = asint(sqrt(asfloat(r0.y)));
		r6.x = (r0.z != 0) ? r0.y : r3.x;
		r6.yzw = int3(1017585127, 1017585127, 1017585127);
		r3 = (r2.y != 0) ? r6 : r3;
		r0.y = r0.w & r2.y;
		r6 = asint(-(asfloat(r3)) + float4(1, 1, 1, 1));
		r0.z = asint(asfloat(r6.x) * asfloat(r6.x));
		r0.z = asint(asfloat(r0.z) * asfloat(r0.z));
		r0.z = asint(asfloat(r6.x) * asfloat(r0.z));
		r1.yzw = asfloat(r0.zzz) * asfloat(r6.yzw) + asfloat(r3.yzw);
		r1.yzw = -(r1.yzw) + float3(1, 1, 1);
		r0.yzw = (r0.yyy != 0) ? int3(0, 0, 0) : asint(r1.yzw);
		r0.yzw = asint(asfloat(r0.yzw) * asfloat(r4.xyz));
		r1.y = cb2[6].x * 0.600000024;
		r0.x = asint(-(asfloat(r0.x)) + r1.x);
		r0.x = asint(saturate(abs(asfloat(r0.x)) * r1.y));
		r1.x = _RefractionTex.SampleLevel(sampler__RefractionTex, i.texcoord.xy, i.texcoord.w);
		r1.yzw = float3(0, 0, 1);
		r0.yzw = asint(asfloat(r0.yzw) * asfloat(r2.xxx) + r5.xyz);
		r0.yzw = asint(-(r1.xyz) + asfloat(r0.yzw));
		o.xyz = asfloat(r0.xxx) * asfloat(r0.yzw) + r1.xyz;
		o.w = 1;
		return o;
	} else {
		o.x = _RefractionTex.SampleLevel(sampler__RefractionTex, i.texcoord.xy, i.texcoord.w);
		o.yzw = float3(0, 0, 1);
		return o;
	}

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
