Shader "UltimateWater/Deferred/GBuffer0Mix"
{
    Properties
{
		_MainTex ("Texture", 2D) = "white" {}
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _CameraGBufferTexture0 ("CameraGBufferTexture0", 2D) = "white" {}
        _CameraGBufferTextureOriginal0 ("CameraGBufferTextureOriginal0", 2D) = "white" {}
        _GlobalWaterLookupTex ("GlobalWaterLookupTex", 2D) = "white" {}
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
Texture2D _CameraGBufferTextureOriginal0;
Texture2D _GlobalWaterLookupTex;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTextureOriginal0;
SamplerState sampler__GlobalWaterLookupTex;
SamplerState sampler__WaterlessDepthTexture;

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
float4 cb0[4];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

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

	float4 t0 = i.position.x * cb0[0] + i.position.y * cb0[1] + i.position.z * cb0[2] + cb0[3];
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];
	o.texcoord = float4(i.texcoord, 0, 0);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	int4 r0;
	float4 r1;
	r0.x = asint(_CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, i.texcoord.xy, i.texcoord.w));
	r0.yzw = asint(float3(0, 0, 1));
	r1.x = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, i.texcoord.xy, i.texcoord.w);
	r1.yzw = float3(0, 0, 1);
	r0.x = (r1.x < asfloat(r0.x)) ? -1 : 0;
	if (r0.x != 0) {
		r0.y = asint(_CameraGBufferTexture0.SampleLevel(sampler__CameraGBufferTexture0, i.texcoord.xy, i.texcoord.w).wxyz);
		r0.xzw = asint(float3(1, 0, 0));
		r0.y = 1063256064;
		r1.x = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, asfloat(r0.xy), 0);
		r1.yzw = float3(0, 0, 1);
		r0.x = asint(asfloat(r0.z) * r1.x);
		o.x = asfloat(r0.x) / r1.y;
		o.yz = asfloat(r0.zw);
		o.w = 1;
		return o;
	} else {
		o.x = _CameraGBufferTextureOriginal0.SampleLevel(sampler__CameraGBufferTextureOriginal0, i.texcoord.xy, i.texcoord.w);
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
