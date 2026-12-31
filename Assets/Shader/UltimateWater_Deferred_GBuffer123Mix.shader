Shader "UltimateWater/Deferred/GBuffer123Mix"
{
    Properties
{
		_MainTex ("Texture", 2D) = "white" {}
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _CameraGBufferTextureOriginal1 ("CameraGBufferTextureOriginal1", 2D) = "white" {}
        _CameraGBufferTextureOriginal2 ("CameraGBufferTextureOriginal2", 2D) = "white" {}
        _CameraGBufferTextureOriginal3 ("CameraGBufferTextureOriginal3", 2D) = "white" {}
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
			Blend OneMinusSrcAlpha SrcAlpha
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

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
};

Texture2D _CameraDepthTexture;
Texture2D _CameraGBufferTextureOriginal1;
Texture2D _CameraGBufferTextureOriginal2;
Texture2D _CameraGBufferTextureOriginal3;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__CameraGBufferTextureOriginal1;
SamplerState sampler__CameraGBufferTextureOriginal2;
SamplerState sampler__CameraGBufferTextureOriginal3;
SamplerState sampler__WaterlessDepthTexture;

float4 _Time;
float4 _SinTime;
float4 _CosTime;
float4 unity_DeltaTime;
float4 _WorldSpaceCameraPos;
float4 _ProjectionParams;
float4 _ScreenParams;
float4 _ZBufferParams;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.x, -i.position.y, i.position.zw);
	o.texcoord = float4(i.texcoord, 0, 0);

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[8];
cb0[0] = _Time;
cb0[1] = _SinTime;
cb0[2] = _CosTime;
cb0[3] = unity_DeltaTime;
cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
cb0[5] = _ProjectionParams;
cb0[6] = _ScreenParams;
cb0[7] = _ZBufferParams;


	PS_OUT o;

	float4 r0;
	float4 r1;
	r0.x = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, i.texcoord.xy, i.texcoord.w);
	r0.yzw = float3(0, 0, 1);
	r0.x = cb0[7].z * r0.x + cb0[7].w;
	r0.x = 1 / r0.x;
	r1.x = _CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, i.texcoord.xy, i.texcoord.w);
	r1.yzw = float3(0, 0, 1);
	r0.y = cb0[7].z * r1.x + cb0[7].w;
	r0.y = 1 / r0.y;
	r0.x = -(r0.y) + r0.x;
	r0.x = saturate(r0.x * 5);
	o.sv_target.w = r0.x;
	r1.x = _CameraGBufferTextureOriginal1.SampleLevel(sampler__CameraGBufferTextureOriginal1, i.texcoord.xy, i.texcoord.w);
	r1.yzw = float3(0, 0, 1);
	o.sv_target.xyz = r1.xyz;
	o.sv_target1.w = r0.x;
	o.sv_target2.w = r0.x;
	r0.x = _CameraGBufferTextureOriginal2.SampleLevel(sampler__CameraGBufferTextureOriginal2, i.texcoord.xy, i.texcoord.w);
	r0.yzw = float3(0, 0, 1);
	o.sv_target1.xyz = r0.xyz;
	r0.x = _CameraGBufferTextureOriginal3.SampleLevel(sampler__CameraGBufferTextureOriginal3, i.texcoord.xy, i.texcoord.w);
	r0.yzw = float3(0, 0, 1);
	o.sv_target2.xyz = r0.xyz;

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
