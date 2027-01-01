Shader "UltimateWater/Deferred/GBuffer123Mix"
{
    Properties
{
		_MainTex ("Texture", 2D) = "white" {}
	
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
    float4 s2 : SV_Target2;
};
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _CameraGBufferTextureOriginal1;
SamplerState sampler__CameraGBufferTextureOriginal1;
Texture2D _CameraGBufferTextureOriginal2;
SamplerState sampler__CameraGBufferTextureOriginal2;
Texture2D _CameraGBufferTextureOriginal3;
SamplerState sampler__CameraGBufferTextureOriginal3;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyzw = float4((v.a0.x * 1.0), (v.a0.y * -1.0), (v.a0.z * 1.0), (v.a0.w * 1.0));
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    o.f_TEXCOORD0.zw = float2(0.0, 0.0);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 cb0[8];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[7].z * r0.x + cb0[7].w);
    r0.x = (1.0 / r0.x);
    _smp = _CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r1.x + cb0[7].w);
    r0.y = (1.0 / r0.y);
    r0.x = (-(r0.y) + r0.x);
    r0.x = saturate((r0.x * 5.0));
    o.s0.w = r0.x;
    _smp = _CameraGBufferTextureOriginal1.SampleLevel(sampler__CameraGBufferTextureOriginal1, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o.s0.xyz = float3(r1.x, r1.y, r1.z);
    o.s1.w = r0.x;
    o.s2.w = r0.x;
    _smp = _CameraGBufferTextureOriginal2.SampleLevel(sampler__CameraGBufferTextureOriginal2, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o.s1.xyz = float3(r0.x, r0.y, r0.z);
    _smp = _CameraGBufferTextureOriginal3.SampleLevel(sampler__CameraGBufferTextureOriginal3, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o.s2.xyz = float3(r0.x, r0.y, r0.z);
    return o;
}

            ENDCG
        }
    }
    Fallback Off
}
