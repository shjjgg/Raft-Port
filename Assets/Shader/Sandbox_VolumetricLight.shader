Shader "Sandbox/VolumetricLight"
{
    Properties
{
		[HideInInspector]_MainTex ("Texture", 2D) = "white" {}
		[HideInInspector]_ZTest ("ZTest", Float) = 0
		[HideInInspector]_LightColor("_LightColor", Color) = (1,1,1,1)
	
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" }
        LOD 200
        Pass
        {
			Cull Front
			ZWrite Off
			ZTest Always
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4x4 _WorldViewProj;
float4 _LightPos;
float4 _LightColor;
float3 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
int _SampleCount;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _DitherTexture;
SamplerState sampler__DitherTexture;
Texture2D _LightTextureB0;
SamplerState sampler__LightTextureB0;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[19];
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
    cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
    cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
    cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
    cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[4];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    r0.xyzw = float4((v.a0.y * cb0[16].x), (v.a0.y * cb0[16].y), (v.a0.y * cb0[16].z), (v.a0.y * cb0[16].w));
    r0.xyzw = float4((cb0[15].x * v.a0.x + r0.x), (cb0[15].y * v.a0.x + r0.y), (cb0[15].z * v.a0.x + r0.z), (cb0[15].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[17].x * v.a0.z + r0.x), (cb0[17].y * v.a0.z + r0.y), (cb0[17].z * v.a0.z + r0.z), (cb0[17].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb0[18].x * v.a0.w + r0.x), (cb0[18].y * v.a0.w + r0.y), (cb0[18].z * v.a0.w + r0.z), (cb0[18].w * v.a0.w + r0.w));
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r0.y = (r0.y * cb1[5].x);
    r1.xzw = float3((r0.x * 0.5), (r0.w * 0.5), (r0.y * 0.5));
    o.f_TEXCOORD0.zw = float2(r0.z, r0.w);
    o.f_TEXCOORD0.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    r0.xyz = float3((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z));
    r0.xyz = float3((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z));
    r0.xyz = float3((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z));
    o.f_TEXCOORD1.xyz = float3((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 cb0[34];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_LightPos.x, _LightPos.y, _LightPos.z, _LightPos.w);
    cb0[5] = float4(_LightColor.x, _LightColor.y, _LightColor.z, _LightColor.w);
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
    cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
    cb0[28] = float4(_VolumetricLight.x, _VolumetricLight.y, _VolumetricLight.z, _VolumetricLight.w);
    cb0[29] = float4(_MieG.x, _MieG.y, _MieG.z, _MieG.w);
    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[33] = float4(0.0, (float)(_SampleCount), 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    r0.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.yzw = float3((i.f_TEXCOORD1.x + -(cb1[4].x)), (i.f_TEXCOORD1.y + -(cb1[4].y)), (i.f_TEXCOORD1.z + -(cb1[4].z)));
    r1.x = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r1.x = sqrt(r1.x);
    r0.yzw = float3((r0.y / r1.x), (r0.z / r1.x), (r0.w / r1.x));
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r1.y = ((cb0[27].x * r0.y) + (cb0[27].y * r0.z) + (cb0[27].z * r0.w));
    r0.x = (r0.x / r1.y);
    r0.x = min(r0.x, r1.x);
    r1.xy = float2(floor(i.f_SV_Position.x), floor(i.f_SV_Position.y));
    r1.xy = float2((r1.x * 0.125), (r1.y * 0.125));
    r1.zw = float2(asfloat((((r1.x) >= (-(r1.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (-(r1.y))) ? 0xFFFFFFFFu : 0u)));
    r1.xy = float2(frac(abs(r1.x)), frac(abs(r1.y)));
    r1.xy = float2(((asuint(r1.z) != 0u) ? r1.x : -(r1.x)), ((asuint(r1.w) != 0u) ? r1.y : -(r1.y)));
    r1.xy = float2((r1.x + 0.0625), (r1.y + 0.0625));
    _smp = _DitherTexture.Sample(sampler__DitherTexture, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (float)(asint(cb0[33].y));
    r0.x = (r0.x / r1.x);
    r1.xyz = float3((r0.x * r0.y), (r0.x * r0.z), (r0.x * r0.w));
    r1.xyz = float3((r1.x * r1.w + cb1[4].x), (r1.y * r1.w + cb1[4].y), (r1.z * r1.w + cb1[4].z));
    r2.xyz = float3((-(r1.x) + cb1[4].x), (-(r1.y) + cb1[4].y), (-(r1.z) + cb1[4].z));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.w = sqrt(r1.w);
    r1.w = (r1.w * cb0[28].y);
    r1.w = (r1.w * 0.5);
    r2.x = (r0.x * cb0[28].x);
    r2.yzw = float3(r1.x, r1.y, r1.z);
    r3.xyz = float3(0.0, 0.0, 0.0);
    r3.w = r1.w;
    r4.x = 0.0;
    while (true) {
        r4.y = asfloat((((asint(r4.x)) >= (asint(cb0[33].y))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.y) != 0u) break;
        r4.yzw = float3((r2.y + -(cb0[4].x)), (r2.z + -(cb0[4].y)), (r2.w + -(cb0[4].z)));
        r5.x = ((r4.y * r4.y) + (r4.z * r4.z) + (r4.w * r4.w));
        r5.y = (r5.x * cb0[4].w);
        _smp = _LightTextureB0.Sample(sampler__LightTextureB0, float2(r5.y, r5.y));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r3.w = (cb0[28].y * r0.x + r3.w);
        r5.y = (r2.x * r6.x);
        r5.z = (r3.w * -1.4426950216293335);
        r5.z = exp2(r5.z);
        r5.y = (r5.z * r5.y);
        r5.x = rsqrt(r5.x);
        r4.yzw = float3((r4.y * r5.x), (r4.z * r5.x), (r4.w * r5.x));
        r4.y = ((r4.y * -(r0.y)) + (r4.z * -(r0.z)) + (r4.w * -(r0.w)));
        r4.y = (-(cb0[29].z) * r4.y + cb0[29].y);
        r4.y = log2(r4.y);
        r4.y = (r4.y * 1.5);
        r4.y = exp2(r4.y);
        r4.y = (cb0[29].x / r4.y);
        r4.y = (r4.y * cb0[29].w);
        r3.xyz = float3((r5.y * r4.y + r3.x), (r5.y * r4.y + r3.y), (r5.y * r4.y + r3.z));
        r2.yzw = float3((r0.y * r0.x + r2.y), (r0.z * r0.x + r2.z), (r0.w * r0.x + r2.w));
        r4.x = asfloat((asuint(r4.x) + asuint(1.401298464324817e-45)));
    }
    r0.xyz = float3((r3.x * cb0[5].x), (r3.y * cb0[5].y), (r3.z * cb0[5].z));
    o0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    o0.w = 0.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Front
			ZWrite Off
			ZTest Always
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4x4 _WorldViewProj;
float4 _LightPos;
float4 _LightColor;
float4x4 _MyLightMatrix0;
float3 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
int _SampleCount;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _DitherTexture;
SamplerState sampler__DitherTexture;
Texture2D _LightTexture0;
SamplerState sampler__LightTexture0;
Texture2D _LightTextureB0;
SamplerState sampler__LightTextureB0;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[19];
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
    cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
    cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
    cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
    cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[4];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    r0.xyzw = float4((v.a0.y * cb0[16].x), (v.a0.y * cb0[16].y), (v.a0.y * cb0[16].z), (v.a0.y * cb0[16].w));
    r0.xyzw = float4((cb0[15].x * v.a0.x + r0.x), (cb0[15].y * v.a0.x + r0.y), (cb0[15].z * v.a0.x + r0.z), (cb0[15].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[17].x * v.a0.z + r0.x), (cb0[17].y * v.a0.z + r0.y), (cb0[17].z * v.a0.z + r0.z), (cb0[17].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb0[18].x * v.a0.w + r0.x), (cb0[18].y * v.a0.w + r0.y), (cb0[18].z * v.a0.w + r0.z), (cb0[18].w * v.a0.w + r0.w));
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r0.y = (r0.y * cb1[5].x);
    r1.xzw = float3((r0.x * 0.5), (r0.w * 0.5), (r0.y * 0.5));
    o.f_TEXCOORD0.zw = float2(r0.z, r0.w);
    o.f_TEXCOORD0.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    r0.xyz = float3((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z));
    r0.xyz = float3((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z));
    r0.xyz = float3((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z));
    o.f_TEXCOORD1.xyz = float3((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 cb0[34];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_LightPos.x, _LightPos.y, _LightPos.z, _LightPos.w);
    cb0[5] = float4(_LightColor.x, _LightColor.y, _LightColor.z, _LightColor.w);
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
    cb0[19] = float4(_MyLightMatrix0[0][0], _MyLightMatrix0[1][0], _MyLightMatrix0[2][0], _MyLightMatrix0[3][0]);
    cb0[20] = float4(_MyLightMatrix0[0][1], _MyLightMatrix0[1][1], _MyLightMatrix0[2][1], _MyLightMatrix0[3][1]);
    cb0[21] = float4(_MyLightMatrix0[0][2], _MyLightMatrix0[1][2], _MyLightMatrix0[2][2], _MyLightMatrix0[3][2]);
    cb0[22] = float4(_MyLightMatrix0[0][3], _MyLightMatrix0[1][3], _MyLightMatrix0[2][3], _MyLightMatrix0[3][3]);
    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
    cb0[28] = float4(_VolumetricLight.x, _VolumetricLight.y, _VolumetricLight.z, _VolumetricLight.w);
    cb0[29] = float4(_MieG.x, _MieG.y, _MieG.z, _MieG.w);
    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[33] = float4(0.0, (float)(_SampleCount), 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    r0.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.yzw = float3((i.f_TEXCOORD1.x + -(cb1[4].x)), (i.f_TEXCOORD1.y + -(cb1[4].y)), (i.f_TEXCOORD1.z + -(cb1[4].z)));
    r1.x = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r1.x = sqrt(r1.x);
    r0.yzw = float3((r0.y / r1.x), (r0.z / r1.x), (r0.w / r1.x));
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r1.y = ((cb0[27].x * r0.y) + (cb0[27].y * r0.z) + (cb0[27].z * r0.w));
    r0.x = (r0.x / r1.y);
    r0.x = min(r0.x, r1.x);
    r1.xy = float2(floor(i.f_SV_Position.x), floor(i.f_SV_Position.y));
    r1.xy = float2((r1.x * 0.125), (r1.y * 0.125));
    r1.zw = float2(asfloat((((r1.x) >= (-(r1.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (-(r1.y))) ? 0xFFFFFFFFu : 0u)));
    r1.xy = float2(frac(abs(r1.x)), frac(abs(r1.y)));
    r1.xy = float2(((asuint(r1.z) != 0u) ? r1.x : -(r1.x)), ((asuint(r1.w) != 0u) ? r1.y : -(r1.y)));
    r1.xy = float2((r1.x + 0.0625), (r1.y + 0.0625));
    _smp = _DitherTexture.Sample(sampler__DitherTexture, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (float)(asint(cb0[33].y));
    r0.x = (r0.x / r1.x);
    r1.xyz = float3((r0.x * r0.y), (r0.x * r0.z), (r0.x * r0.w));
    r1.xyz = float3((r1.x * r1.w + cb1[4].x), (r1.y * r1.w + cb1[4].y), (r1.z * r1.w + cb1[4].z));
    r2.xyz = float3((-(r1.x) + cb1[4].x), (-(r1.y) + cb1[4].y), (-(r1.z) + cb1[4].z));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.w = sqrt(r1.w);
    r1.w = (r1.w * cb0[28].y);
    r1.w = (r1.w * 0.5);
    r2.x = (r0.x * cb0[28].x);
    r2.yzw = float3(0.0, 0.0, 0.0);
    r3.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    r4.x = 0.0;
    while (true) {
        r4.y = asfloat((((asint(r4.x)) >= (asint(cb0[33].y))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.y) != 0u) break;
        r4.yzw = float3((-(r3.x) + cb0[4].x), (-(r3.y) + cb0[4].y), (-(r3.z) + cb0[4].z));
        r5.xyz = float3((r3.y * cb0[20].x), (r3.y * cb0[20].y), (r3.y * cb0[20].w));
        r5.xyz = float3((cb0[19].x * r3.x + r5.x), (cb0[19].y * r3.x + r5.y), (cb0[19].w * r3.x + r5.z));
        r5.xyz = float3((cb0[21].x * r3.z + r5.x), (cb0[21].y * r3.z + r5.y), (cb0[21].w * r3.z + r5.z));
        r5.xyz = float3((r5.x + cb0[22].x), (r5.y + cb0[22].y), (r5.z + cb0[22].w));
        r5.xy = float2((r5.x / r5.z), (r5.y / r5.z));
        _smp = _LightTexture0.SampleBias(sampler__LightTexture0, float2(r5.x, r5.y), -8.0);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = asfloat((((r5.z) < (0.0)) ? 0xFFFFFFFFu : 0u));
        r5.x = asfloat((asuint(r5.x) & asuint(1.0)));
        r5.x = (r5.x * r6.w);
        r4.y = ((r4.y * r4.y) + (r4.z * r4.z) + (r4.w * r4.w));
        r4.y = (r4.y * cb0[4].w);
        _smp = _LightTextureB0.Sample(sampler__LightTextureB0, float2(r4.y, r4.y));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r4.y = (r5.x * r6.x);
        r3.w = (cb0[28].y * r0.x + r3.w);
        r4.y = (r2.x * r4.y);
        r4.z = (r3.w * -1.4426950216293335);
        r4.z = exp2(r4.z);
        r4.y = (r4.z * r4.y);
        r5.xyz = float3((r3.x + -(cb0[4].x)), (r3.y + -(cb0[4].y)), (r3.z + -(cb0[4].z)));
        r4.z = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
        r4.z = rsqrt(r4.z);
        r5.xyz = float3((r4.z * r5.x), (r4.z * r5.y), (r4.z * r5.z));
        r4.z = ((r5.x * -(r0.y)) + (r5.y * -(r0.z)) + (r5.z * -(r0.w)));
        r4.z = (-(cb0[29].z) * r4.z + cb0[29].y);
        r4.z = log2(r4.z);
        r4.z = (r4.z * 1.5);
        r4.z = exp2(r4.z);
        r4.z = (cb0[29].x / r4.z);
        r4.z = (r4.z * cb0[29].w);
        r2.yzw = float3((r4.y * r4.z + r2.y), (r4.y * r4.z + r2.z), (r4.y * r4.z + r2.w));
        r3.xyz = float3((r0.y * r0.x + r3.x), (r0.z * r0.x + r3.y), (r0.w * r0.x + r3.z));
        r4.x = asfloat((asuint(r4.x) + asuint(1.401298464324817e-45)));
    }
    r0.xyz = float3((r2.y * cb0[5].x), (r2.z * cb0[5].y), (r2.w * cb0[5].z));
    o0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    o0.w = 0.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest [_ZTest]
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4x4 _WorldViewProj;
float4 _LightPos;
float4 _LightColor;
float3 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
int _SampleCount;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _DitherTexture;
SamplerState sampler__DitherTexture;
Texture2D _LightTextureB0;
SamplerState sampler__LightTextureB0;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[19];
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
    cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
    cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
    cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
    cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[4];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    r0.xyzw = float4((v.a0.y * cb0[16].x), (v.a0.y * cb0[16].y), (v.a0.y * cb0[16].z), (v.a0.y * cb0[16].w));
    r0.xyzw = float4((cb0[15].x * v.a0.x + r0.x), (cb0[15].y * v.a0.x + r0.y), (cb0[15].z * v.a0.x + r0.z), (cb0[15].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[17].x * v.a0.z + r0.x), (cb0[17].y * v.a0.z + r0.y), (cb0[17].z * v.a0.z + r0.z), (cb0[17].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb0[18].x * v.a0.w + r0.x), (cb0[18].y * v.a0.w + r0.y), (cb0[18].z * v.a0.w + r0.z), (cb0[18].w * v.a0.w + r0.w));
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r0.y = (r0.y * cb1[5].x);
    r1.xzw = float3((r0.x * 0.5), (r0.w * 0.5), (r0.y * 0.5));
    o.f_TEXCOORD0.zw = float2(r0.z, r0.w);
    o.f_TEXCOORD0.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    r0.xyz = float3((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z));
    r0.xyz = float3((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z));
    r0.xyz = float3((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z));
    o.f_TEXCOORD1.xyz = float3((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 cb0[34];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_LightPos.x, _LightPos.y, _LightPos.z, _LightPos.w);
    cb0[5] = float4(_LightColor.x, _LightColor.y, _LightColor.z, _LightColor.w);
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
    cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
    cb0[28] = float4(_VolumetricLight.x, _VolumetricLight.y, _VolumetricLight.z, _VolumetricLight.w);
    cb0[29] = float4(_MieG.x, _MieG.y, _MieG.z, _MieG.w);
    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[33] = float4(0.0, (float)(_SampleCount), 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    r0.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.yzw = float3((i.f_TEXCOORD1.x + -(cb1[4].x)), (i.f_TEXCOORD1.y + -(cb1[4].y)), (i.f_TEXCOORD1.z + -(cb1[4].z)));
    r1.x = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r1.x = sqrt(r1.x);
    r0.yzw = float3((r0.y / r1.x), (r0.z / r1.x), (r0.w / r1.x));
    r1.xyz = float3((-(cb0[4].x) + cb1[4].x), (-(cb0[4].y) + cb1[4].y), (-(cb0[4].z) + cb1[4].z));
    r1.w = ((r0.y * r1.x) + (r0.z * r1.y) + (r0.w * r1.z));
    r1.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.x = (-(cb0[28].z) * cb0[28].z + r1.x);
    r1.x = (r1.w * r1.w + -(r1.x));
    r1.x = sqrt(r1.x);
    r1.y = (-(r1.x) + -(r1.w));
    r1.x = (r1.x + -(r1.w));
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r1.z = ((cb0[27].x * r0.y) + (cb0[27].y * r0.z) + (cb0[27].z * r0.w));
    r0.x = (r0.x / r1.z);
    r0.x = min(r0.x, r1.x);
    r1.xzw = float3((r0.y * r1.y + cb1[4].x), (r0.z * r1.y + cb1[4].y), (r0.w * r1.y + cb1[4].z));
    r0.x = (-(r1.y) + r0.x);
    r2.xy = float2(floor(i.f_SV_Position.x), floor(i.f_SV_Position.y));
    r2.xy = float2((r2.x * 0.125), (r2.y * 0.125));
    r2.zw = float2(asfloat((((r2.x) >= (-(r2.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((r2.y) >= (-(r2.y))) ? 0xFFFFFFFFu : 0u)));
    r2.xy = float2(frac(abs(r2.x)), frac(abs(r2.y)));
    r2.xy = float2(((asuint(r2.z) != 0u) ? r2.x : -(r2.x)), ((asuint(r2.w) != 0u) ? r2.y : -(r2.y)));
    r2.xy = float2((r2.x + 0.0625), (r2.y + 0.0625));
    _smp = _DitherTexture.Sample(sampler__DitherTexture, float2(r2.x, r2.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (float)(asint(cb0[33].y));
    r0.x = (r0.x / r1.y);
    r2.xyz = float3((r0.x * r0.y), (r0.x * r0.z), (r0.x * r0.w));
    r1.xyz = float3((r2.x * r2.w + r1.x), (r2.y * r2.w + r1.z), (r2.z * r2.w + r1.w));
    r2.xyz = float3((-(r1.x) + cb1[4].x), (-(r1.y) + cb1[4].y), (-(r1.z) + cb1[4].z));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.w = sqrt(r1.w);
    r1.w = (r1.w * cb0[28].y);
    r1.w = (r1.w * 0.5);
    r2.x = (r0.x * cb0[28].x);
    r2.yzw = float3(r1.x, r1.y, r1.z);
    r3.xyz = float3(0.0, 0.0, 0.0);
    r3.w = r1.w;
    r4.x = 0.0;
    while (true) {
        r4.y = asfloat((((asint(r4.x)) >= (asint(cb0[33].y))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.y) != 0u) break;
        r4.yzw = float3((r2.y + -(cb0[4].x)), (r2.z + -(cb0[4].y)), (r2.w + -(cb0[4].z)));
        r5.x = ((r4.y * r4.y) + (r4.z * r4.z) + (r4.w * r4.w));
        r5.y = (r5.x * cb0[4].w);
        _smp = _LightTextureB0.Sample(sampler__LightTextureB0, float2(r5.y, r5.y));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r3.w = (cb0[28].y * r0.x + r3.w);
        r5.y = (r2.x * r6.x);
        r5.z = (r3.w * -1.4426950216293335);
        r5.z = exp2(r5.z);
        r5.y = (r5.z * r5.y);
        r5.x = rsqrt(r5.x);
        r4.yzw = float3((r4.y * r5.x), (r4.z * r5.x), (r4.w * r5.x));
        r4.y = ((r4.y * -(r0.y)) + (r4.z * -(r0.z)) + (r4.w * -(r0.w)));
        r4.y = (-(cb0[29].z) * r4.y + cb0[29].y);
        r4.y = log2(r4.y);
        r4.y = (r4.y * 1.5);
        r4.y = exp2(r4.y);
        r4.y = (cb0[29].x / r4.y);
        r4.y = (r4.y * cb0[29].w);
        r3.xyz = float3((r5.y * r4.y + r3.x), (r5.y * r4.y + r3.y), (r5.y * r4.y + r3.z));
        r2.yzw = float3((r0.y * r0.x + r2.y), (r0.z * r0.x + r2.z), (r0.w * r0.x + r2.w));
        r4.x = asfloat((asuint(r4.x) + asuint(1.401298464324817e-45)));
    }
    r0.xyz = float3((r3.x * cb0[5].x), (r3.y * cb0[5].y), (r3.z * cb0[5].z));
    o0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    o0.w = 0.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Back
			ZWrite Off
			ZTest [_ZTest]
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4x4 _WorldViewProj;
float4 _LightPos;
float4 _LightColor;
float4x4 _MyLightMatrix0;
float3 _CameraForward;
float4 _VolumetricLight;
float4 _MieG;
int _SampleCount;
float _CosAngle;
float4 _ConeAxis;
float4 _ConeApex;
float _PlaneD;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _DitherTexture;
SamplerState sampler__DitherTexture;
Texture2D _LightTexture0;
SamplerState sampler__LightTexture0;
Texture2D _LightTextureB0;
SamplerState sampler__LightTextureB0;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[19];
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
    cb0[15] = float4(_WorldViewProj[0][0], _WorldViewProj[1][0], _WorldViewProj[2][0], _WorldViewProj[3][0]);
    cb0[16] = float4(_WorldViewProj[0][1], _WorldViewProj[1][1], _WorldViewProj[2][1], _WorldViewProj[3][1]);
    cb0[17] = float4(_WorldViewProj[0][2], _WorldViewProj[1][2], _WorldViewProj[2][2], _WorldViewProj[3][2]);
    cb0[18] = float4(_WorldViewProj[0][3], _WorldViewProj[1][3], _WorldViewProj[2][3], _WorldViewProj[3][3]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[4];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    r0.xyzw = float4((v.a0.y * cb0[16].x), (v.a0.y * cb0[16].y), (v.a0.y * cb0[16].z), (v.a0.y * cb0[16].w));
    r0.xyzw = float4((cb0[15].x * v.a0.x + r0.x), (cb0[15].y * v.a0.x + r0.y), (cb0[15].z * v.a0.x + r0.z), (cb0[15].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[17].x * v.a0.z + r0.x), (cb0[17].y * v.a0.z + r0.y), (cb0[17].z * v.a0.z + r0.z), (cb0[17].w * v.a0.z + r0.w));
    r0.xyzw = float4((cb0[18].x * v.a0.w + r0.x), (cb0[18].y * v.a0.w + r0.y), (cb0[18].z * v.a0.w + r0.z), (cb0[18].w * v.a0.w + r0.w));
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r0.y = (r0.y * cb1[5].x);
    r1.xzw = float3((r0.x * 0.5), (r0.w * 0.5), (r0.y * 0.5));
    o.f_TEXCOORD0.zw = float2(r0.z, r0.w);
    o.f_TEXCOORD0.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    r0.xyz = float3((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z));
    r0.xyz = float3((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z));
    r0.xyz = float3((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z));
    o.f_TEXCOORD1.xyz = float3((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 cb0[37];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_LightPos.x, _LightPos.y, _LightPos.z, _LightPos.w);
    cb0[5] = float4(_LightColor.x, _LightColor.y, _LightColor.z, _LightColor.w);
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
    cb0[19] = float4(_MyLightMatrix0[0][0], _MyLightMatrix0[1][0], _MyLightMatrix0[2][0], _MyLightMatrix0[3][0]);
    cb0[20] = float4(_MyLightMatrix0[0][1], _MyLightMatrix0[1][1], _MyLightMatrix0[2][1], _MyLightMatrix0[3][1]);
    cb0[21] = float4(_MyLightMatrix0[0][2], _MyLightMatrix0[1][2], _MyLightMatrix0[2][2], _MyLightMatrix0[3][2]);
    cb0[22] = float4(_MyLightMatrix0[0][3], _MyLightMatrix0[1][3], _MyLightMatrix0[2][3], _MyLightMatrix0[3][3]);
    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[27] = float4(_CameraForward.x, _CameraForward.y, _CameraForward.z, 0.0);
    cb0[28] = float4(_VolumetricLight.x, _VolumetricLight.y, _VolumetricLight.z, _VolumetricLight.w);
    cb0[29] = float4(_MieG.x, _MieG.y, _MieG.z, _MieG.w);
    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[33] = float4(0.0, (float)(_SampleCount), _CosAngle, 0.0);
    cb0[34] = float4(_ConeAxis.x, _ConeAxis.y, _ConeAxis.z, _ConeAxis.w);
    cb0[35] = float4(_ConeApex.x, _ConeApex.y, _ConeApex.z, _ConeApex.w);
    cb0[36] = float4(_PlaneD, 0.0, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    r0.xy = float2((i.f_TEXCOORD0.x / i.f_TEXCOORD0.w), (i.f_TEXCOORD0.y / i.f_TEXCOORD0.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.yzw = float3((i.f_TEXCOORD1.x + -(cb1[4].x)), (i.f_TEXCOORD1.y + -(cb1[4].y)), (i.f_TEXCOORD1.z + -(cb1[4].z)));
    r1.x = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r1.x = sqrt(r1.x);
    r0.yzw = float3((r0.y / r1.x), (r0.z / r1.x), (r0.w / r1.x));
    r1.yzw = float3((r0.y * 0.0010000000474974513 + i.f_TEXCOORD1.x), (r0.z * 0.0010000000474974513 + i.f_TEXCOORD1.y), (r0.w * 0.0010000000474974513 + i.f_TEXCOORD1.z));
    r2.x = ((cb0[34].x * r0.y) + (cb0[34].y * r0.z) + (cb0[34].z * r0.w));
    r2.y = ((cb0[34].x * r1.y) + (cb0[34].y * r1.z) + (cb0[34].z * r1.w));
    r2.y = (r2.y + cb0[36].x);
    r2.y = (-(r2.y) / r2.x);
    r2.z = asfloat((((r2.y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r2.y = ((asuint(r2.z) != 0u) ? 100000.0 : r2.y);
    r1.yzw = float3((r1.y + -(cb0[35].x)), (r1.z + -(cb0[35].y)), (r1.w + -(cb0[35].z)));
    r2.z = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r2.w = ((r1.y * cb0[34].x) + (r1.z * cb0[34].y) + (r1.w * cb0[34].z));
    r3.x = ((r1.y * r0.y) + (r1.z * r0.z) + (r1.w * r0.w));
    r1.y = ((r1.y * r1.y) + (r1.z * r1.z) + (r1.w * r1.w));
    r1.z = (cb0[33].z * cb0[33].z);
    r1.w = (r1.z * r2.z);
    r1.w = (r2.x * r2.x + -(r1.w));
    r2.z = (r1.z * r3.x);
    r2.z = (r2.w * r2.x + -(r2.z));
    r2.z = (r2.z + r2.z);
    r1.y = (r1.z * r1.y);
    r1.y = (r2.w * r2.w + -(r1.y));
    r1.y = (r1.w * r1.y);
    r1.y = (r1.y * 4.0);
    r1.y = (r2.z * r2.z + -(r1.y));
    r1.z = asfloat((((0.0) < (r1.y)) ? 0xFFFFFFFFu : 0u));
    r3.y = sqrt(r1.y);
    r1.y = asfloat((((0.0) < (r1.w)) ? 0xFFFFFFFFu : 0u));
    r3.z = asfloat((((r1.w) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r1.y = asfloat((asuint(-(r1.y)) + asuint(r3.z)));
    r1.y = (float)(asint(r1.y));
    r3.x = -(r3.y);
    r3.xy = float2((r1.y * r3.x + -(r2.z)), (r1.y * r3.y + -(r2.z)));
    r1.y = (r1.w + r1.w);
    r1.yw = float2((r3.x / r1.y), (r3.y / r1.y));
    r2.xz = float2((r2.x * r1.y + r2.w), (r2.x * r1.w + r2.w));
    r2.xz = float2(asfloat((((0.0) < (r2.x)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r2.z)) ? 0xFFFFFFFFu : 0u)));
    r3.xy = float2(asfloat((((0.0) < (r1.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((0.0) < (r1.w)) ? 0xFFFFFFFFu : 0u)));
    r2.xz = float2(asfloat((asuint(r2.x) & asuint(r3.x))), asfloat((asuint(r2.z) & asuint(r3.y))));
    r3.xy = float2(asfloat((asuint(r2.x) & asuint(1.0))), asfloat((asuint(r2.z) & asuint(1.0))));
    r2.xz = float2(((asuint(r2.x) != 0u) ? 0.0 : 10000.0), ((asuint(r2.z) != 0u) ? 0.0 : 10000.0));
    r1.yw = float2((r1.y * r3.x + r2.x), (r1.w * r3.y + r2.z));
    r1.yz = float2(((asuint(r1.z) != 0u) ? r1.y : 10000.0), ((asuint(r1.z) != 0u) ? r1.w : 10000.0));
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r1.w = ((cb0[27].x * r0.y) + (cb0[27].y * r0.z) + (cb0[27].z * r0.w));
    r0.x = (r0.x / r1.w);
    r0.x = (-(r1.x) + r0.x);
    r1.x = min(r1.z, r1.y);
    r1.x = min(r1.x, r2.y);
    r0.x = min(r0.x, r1.x);
    r1.xy = float2(floor(i.f_SV_Position.x), floor(i.f_SV_Position.y));
    r1.xy = float2((r1.x * 0.125), (r1.y * 0.125));
    r1.zw = float2(asfloat((((r1.x) >= (-(r1.x))) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) >= (-(r1.y))) ? 0xFFFFFFFFu : 0u)));
    r1.xy = float2(frac(abs(r1.x)), frac(abs(r1.y)));
    r1.xy = float2(((asuint(r1.z) != 0u) ? r1.x : -(r1.x)), ((asuint(r1.w) != 0u) ? r1.y : -(r1.y)));
    r1.xy = float2((r1.x + 0.0625), (r1.y + 0.0625));
    _smp = _DitherTexture.Sample(sampler__DitherTexture, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (float)(asint(cb0[33].y));
    r0.x = (r0.x / r1.x);
    r1.xyz = float3((r0.x * r0.y), (r0.x * r0.z), (r0.x * r0.w));
    r1.xyz = float3((r1.x * r1.w + i.f_TEXCOORD1.x), (r1.y * r1.w + i.f_TEXCOORD1.y), (r1.z * r1.w + i.f_TEXCOORD1.z));
    r2.xyz = float3((-(r1.x) + cb1[4].x), (-(r1.y) + cb1[4].y), (-(r1.z) + cb1[4].z));
    r1.w = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.w = sqrt(r1.w);
    r1.w = (r1.w * cb0[28].y);
    r1.w = (r1.w * 0.5);
    r2.x = (r0.x * cb0[28].x);
    r2.yzw = float3(0.0, 0.0, 0.0);
    r3.xyzw = float4(r1.x, r1.y, r1.z, r1.w);
    r4.x = 0.0;
    while (true) {
        r4.y = asfloat((((asint(r4.x)) >= (asint(cb0[33].y))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.y) != 0u) break;
        r4.yzw = float3((-(r3.x) + cb0[4].x), (-(r3.y) + cb0[4].y), (-(r3.z) + cb0[4].z));
        r5.xyz = float3((r3.y * cb0[20].x), (r3.y * cb0[20].y), (r3.y * cb0[20].w));
        r5.xyz = float3((cb0[19].x * r3.x + r5.x), (cb0[19].y * r3.x + r5.y), (cb0[19].w * r3.x + r5.z));
        r5.xyz = float3((cb0[21].x * r3.z + r5.x), (cb0[21].y * r3.z + r5.y), (cb0[21].w * r3.z + r5.z));
        r5.xyz = float3((r5.x + cb0[22].x), (r5.y + cb0[22].y), (r5.z + cb0[22].w));
        r5.xy = float2((r5.x / r5.z), (r5.y / r5.z));
        _smp = _LightTexture0.SampleBias(sampler__LightTexture0, float2(r5.x, r5.y), -8.0);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = asfloat((((r5.z) < (0.0)) ? 0xFFFFFFFFu : 0u));
        r5.x = asfloat((asuint(r5.x) & asuint(1.0)));
        r5.x = (r5.x * r6.w);
        r4.y = ((r4.y * r4.y) + (r4.z * r4.z) + (r4.w * r4.w));
        r4.y = (r4.y * cb0[4].w);
        _smp = _LightTextureB0.Sample(sampler__LightTextureB0, float2(r4.y, r4.y));
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r4.y = (r5.x * r6.x);
        r3.w = (cb0[28].y * r0.x + r3.w);
        r4.y = (r2.x * r4.y);
        r4.z = (r3.w * -1.4426950216293335);
        r4.z = exp2(r4.z);
        r4.y = (r4.z * r4.y);
        r5.xyz = float3((r3.x + -(cb0[4].x)), (r3.y + -(cb0[4].y)), (r3.z + -(cb0[4].z)));
        r4.z = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
        r4.z = rsqrt(r4.z);
        r5.xyz = float3((r4.z * r5.x), (r4.z * r5.y), (r4.z * r5.z));
        r4.z = ((r5.x * -(r0.y)) + (r5.y * -(r0.z)) + (r5.z * -(r0.w)));
        r4.z = (-(cb0[29].z) * r4.z + cb0[29].y);
        r4.z = log2(r4.z);
        r4.z = (r4.z * 1.5);
        r4.z = exp2(r4.z);
        r4.z = (cb0[29].x / r4.z);
        r4.z = (r4.z * cb0[29].w);
        r2.yzw = float3((r4.y * r4.z + r2.y), (r4.y * r4.z + r2.z), (r4.y * r4.z + r2.w));
        r3.xyz = float3((r0.y * r0.x + r3.x), (r0.z * r0.x + r3.y), (r0.w * r0.x + r3.z));
        r4.x = asfloat((asuint(r4.x) + asuint(1.401298464324817e-45)));
    }
    r0.xyz = float3((r2.y * cb0[5].x), (r2.z * cb0[5].y), (r2.w * cb0[5].z));
    o0.xyz = float3(max(r0.x, 0.0), max(r0.y, 0.0), max(r0.z, 0.0));
    o0.w = 0.0;
    return o0;
}

            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
    uint a2 : SV_VertexID;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4 _FrustumCorners[4];
float4 _LightDir;
float4 _LightColor;
float4 _VolumetricLight;
float4 _MieG;
float _MaxRayLength;
int _SampleCount;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _DitherTexture;
SamplerState sampler__DitherTexture;
Texture2D _CascadeShadowMapTexture;
SamplerComparisonState sampler__CascadeShadowMapTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 v2 = float4(asfloat(v.a2), 0.0, 0.0, 0.0);
    v2f o = (v2f)0;
    float4 cb0[34];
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
    cb0[11] = float4(_FrustumCorners[0].x, _FrustumCorners[0].y, _FrustumCorners[0].z, _FrustumCorners[0].w);
    cb0[12] = float4(_FrustumCorners[1].x, _FrustumCorners[1].y, _FrustumCorners[1].z, _FrustumCorners[1].w);
    cb0[13] = float4(_FrustumCorners[2].x, _FrustumCorners[2].y, _FrustumCorners[2].z, _FrustumCorners[2].w);
    cb0[14] = float4(_FrustumCorners[3].x, _FrustumCorners[3].y, _FrustumCorners[3].z, _FrustumCorners[3].w);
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
    float4 cb1[4];
    cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb2[21];
    cb2[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb2[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb2[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb2[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb2[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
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
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.x = (v.a1.y * 2.0 + v.a1.x);
    r0.x = asfloat((uint)(r0.x));
    o.f_TEXCOORD1.xyz = float3(cb0[11+(int)(r0.x)].x, cb0[11+(int)(r0.x)].y, cb0[11+(int)(r0.x)].z);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    float4 r9 = 0.0;
    float4 cb0[34];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_LightDir.x, _LightDir.y, _LightDir.z, _LightDir.w);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_LightColor.x, _LightColor.y, _LightColor.z, _LightColor.w);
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
    cb0[28] = float4(_VolumetricLight.x, _VolumetricLight.y, _VolumetricLight.z, _VolumetricLight.w);
    cb0[29] = float4(_MieG.x, _MieG.y, _MieG.z, _MieG.w);
    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[33] = float4(_MaxRayLength, (float)(_SampleCount), 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[25];
    cb2[0] = float4(unity_ShadowSplitSpheres[0].x, unity_ShadowSplitSpheres[0].y, unity_ShadowSplitSpheres[0].z, unity_ShadowSplitSpheres[0].w);
    cb2[1] = float4(unity_ShadowSplitSpheres[1].x, unity_ShadowSplitSpheres[1].y, unity_ShadowSplitSpheres[1].z, unity_ShadowSplitSpheres[1].w);
    cb2[2] = float4(unity_ShadowSplitSpheres[2].x, unity_ShadowSplitSpheres[2].y, unity_ShadowSplitSpheres[2].z, unity_ShadowSplitSpheres[2].w);
    cb2[3] = float4(unity_ShadowSplitSpheres[3].x, unity_ShadowSplitSpheres[3].y, unity_ShadowSplitSpheres[3].z, unity_ShadowSplitSpheres[3].w);
    cb2[4] = float4(unity_ShadowSplitSqRadii.x, unity_ShadowSplitSqRadii.y, unity_ShadowSplitSqRadii.z, unity_ShadowSplitSqRadii.w);
    cb2[5] = float4(unity_LightShadowBias.x, unity_LightShadowBias.y, unity_LightShadowBias.z, unity_LightShadowBias.w);
    cb2[6] = float4(_LightSplitsNear.x, _LightSplitsNear.y, _LightSplitsNear.z, _LightSplitsNear.w);
    cb2[7] = float4(_LightSplitsFar.x, _LightSplitsFar.y, _LightSplitsFar.z, _LightSplitsFar.w);
    cb2[8] = float4(unity_WorldToShadow[0][0][0], unity_WorldToShadow[0][1][0], unity_WorldToShadow[0][2][0], unity_WorldToShadow[0][3][0]);
    cb2[9] = float4(unity_WorldToShadow[0][0][1], unity_WorldToShadow[0][1][1], unity_WorldToShadow[0][2][1], unity_WorldToShadow[0][3][1]);
    cb2[10] = float4(unity_WorldToShadow[0][0][2], unity_WorldToShadow[0][1][2], unity_WorldToShadow[0][2][2], unity_WorldToShadow[0][3][2]);
    cb2[11] = float4(unity_WorldToShadow[0][0][3], unity_WorldToShadow[0][1][3], unity_WorldToShadow[0][2][3], unity_WorldToShadow[0][3][3]);
    cb2[12] = float4(unity_WorldToShadow[1][0][0], unity_WorldToShadow[1][1][0], unity_WorldToShadow[1][2][0], unity_WorldToShadow[1][3][0]);
    cb2[13] = float4(unity_WorldToShadow[1][0][1], unity_WorldToShadow[1][1][1], unity_WorldToShadow[1][2][1], unity_WorldToShadow[1][3][1]);
    cb2[14] = float4(unity_WorldToShadow[1][0][2], unity_WorldToShadow[1][1][2], unity_WorldToShadow[1][2][2], unity_WorldToShadow[1][3][2]);
    cb2[15] = float4(unity_WorldToShadow[1][0][3], unity_WorldToShadow[1][1][3], unity_WorldToShadow[1][2][3], unity_WorldToShadow[1][3][3]);
    cb2[16] = float4(unity_WorldToShadow[2][0][0], unity_WorldToShadow[2][1][0], unity_WorldToShadow[2][2][0], unity_WorldToShadow[2][3][0]);
    cb2[17] = float4(unity_WorldToShadow[2][0][1], unity_WorldToShadow[2][1][1], unity_WorldToShadow[2][2][1], unity_WorldToShadow[2][3][1]);
    cb2[18] = float4(unity_WorldToShadow[2][0][2], unity_WorldToShadow[2][1][2], unity_WorldToShadow[2][2][2], unity_WorldToShadow[2][3][2]);
    cb2[19] = float4(unity_WorldToShadow[2][0][3], unity_WorldToShadow[2][1][3], unity_WorldToShadow[2][2][3], unity_WorldToShadow[2][3][3]);
    cb2[20] = float4(unity_WorldToShadow[3][0][0], unity_WorldToShadow[3][1][0], unity_WorldToShadow[3][2][0], unity_WorldToShadow[3][3][0]);
    cb2[21] = float4(unity_WorldToShadow[3][0][1], unity_WorldToShadow[3][1][1], unity_WorldToShadow[3][2][1], unity_WorldToShadow[3][3][1]);
    cb2[22] = float4(unity_WorldToShadow[3][0][2], unity_WorldToShadow[3][1][2], unity_WorldToShadow[3][2][2], unity_WorldToShadow[3][3][2]);
    cb2[23] = float4(unity_WorldToShadow[3][0][3], unity_WorldToShadow[3][1][3], unity_WorldToShadow[3][2][3], unity_WorldToShadow[3][3][3]);
    cb2[24] = float4(_LightShadowData.x, _LightShadowData.y, _LightShadowData.z, _LightShadowData.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb1[7].x * r0.x + cb1[7].y);
    r0.x = (1.0 / r0.x);
    r0.yzw = float3((i.f_TEXCOORD1.x + -(cb1[4].x)), (i.f_TEXCOORD1.y + -(cb1[4].y)), (i.f_TEXCOORD1.z + -(cb1[4].z)));
    r0.yzw = float3((r0.x * r0.y), (r0.x * r0.z), (r0.x * r0.w));
    r1.x = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r1.x = sqrt(r1.x);
    r0.yzw = float3((r0.y / r1.x), (r0.z / r1.x), (r0.w / r1.x));
    r1.x = min(r1.x, cb0[33].x);
    r1.yz = float2(floor(i.f_SV_Position.x), floor(i.f_SV_Position.y));
    r1.yz = float2((r1.y * 0.125), (r1.z * 0.125));
    r2.xy = float2(asfloat((((r1.y) >= (-(r1.y))) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) >= (-(r1.z))) ? 0xFFFFFFFFu : 0u)));
    r1.yz = float2(frac(abs(r1.y)), frac(abs(r1.z)));
    r1.yz = float2(((asuint(r2.x) != 0u) ? r1.y : -(r1.y)), ((asuint(r2.y) != 0u) ? r1.z : -(r1.z)));
    r1.yz = float2((r1.y + 0.0625), (r1.z + 0.0625));
    _smp = _DitherTexture.Sample(sampler__DitherTexture, float2(r1.y, r1.z));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (float)(asint(cb0[33].y));
    r1.x = (r1.x / r1.y);
    r1.yzw = float3((r0.y * r1.x), (r0.z * r1.x), (r0.w * r1.x));
    r1.yzw = float3((r1.y * r2.w + cb1[4].x), (r1.z * r2.w + cb1[4].y), (r1.w * r2.w + cb1[4].z));
    r2.x = ((cb0[3].x * -(r0.y)) + (cb0[3].y * -(r0.z)) + (cb0[3].z * -(r0.w)));
    r2.y = (-(cb2[24].x) + 1.0);
    r2.z = (r1.x * cb0[28].x);
    r4.xyz = float3(r1.y, r1.z, r1.w);
    r2.w = 0.0;
    r3.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    while (true) {
        r4.w = asfloat((((asint(r3.w)) >= (asint(cb0[33].y))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r4.w) != 0u) break;
        r5.xyz = float3((r4.x + -(cb2[0].x)), (r4.y + -(cb2[0].y)), (r4.z + -(cb2[0].z)));
        r6.xyz = float3((r4.x + -(cb2[1].x)), (r4.y + -(cb2[1].y)), (r4.z + -(cb2[1].z)));
        r7.xyz = float3((r4.x + -(cb2[2].x)), (r4.y + -(cb2[2].y)), (r4.z + -(cb2[2].z)));
        r8.xyz = float3((r4.x + -(cb2[3].x)), (r4.y + -(cb2[3].y)), (r4.z + -(cb2[3].z)));
        r5.x = ((r5.x * r5.x) + (r5.y * r5.y) + (r5.z * r5.z));
        r5.y = ((r6.x * r6.x) + (r6.y * r6.y) + (r6.z * r6.z));
        r5.z = ((r7.x * r7.x) + (r7.y * r7.y) + (r7.z * r7.z));
        r5.w = ((r8.x * r8.x) + (r8.y * r8.y) + (r8.z * r8.z));
        r5.xyzw = float4(asfloat((((r5.x) < (cb2[4].x)) ? 0xFFFFFFFFu : 0u)), asfloat((((r5.y) < (cb2[4].y)) ? 0xFFFFFFFFu : 0u)), asfloat((((r5.z) < (cb2[4].z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r5.w) < (cb2[4].w)) ? 0xFFFFFFFFu : 0u)));
        r6.xyzw = float4(asfloat((asuint(r5.x) & asuint(1.0))), asfloat((asuint(r5.y) & asuint(1.0))), asfloat((asuint(r5.z) & asuint(1.0))), asfloat((asuint(r5.w) & asuint(1.0))));
        r5.xyz = float3(((asuint(r5.x) != 0u) ? -1.0 : -0.0), ((asuint(r5.y) != 0u) ? -1.0 : -0.0), ((asuint(r5.z) != 0u) ? -1.0 : -0.0));
        r5.xyz = float3((r5.x + r6.y), (r5.y + r6.z), (r5.z + r6.w));
        r6.yzw = float3(max(r5.x, 0.0), max(r5.y, 0.0), max(r5.z, 0.0));
        r4.w = ((r6.x * 1.0) + (r6.y * 1.0) + (r6.z * 1.0) + (r6.w * 1.0));
        r5.x = asfloat((((r4.w) < (4.0)) ? 0xFFFFFFFFu : 0u));
        r5.yzw = float3((r4.y * cb2[9].x), (r4.y * cb2[9].y), (r4.y * cb2[9].z));
        r5.yzw = float3((cb2[8].x * r4.x + r5.y), (cb2[8].y * r4.x + r5.z), (cb2[8].z * r4.x + r5.w));
        r5.yzw = float3((cb2[10].x * r4.z + r5.y), (cb2[10].y * r4.z + r5.z), (cb2[10].z * r4.z + r5.w));
        r5.yzw = float3((r5.y + cb2[11].x), (r5.z + cb2[11].y), (r5.w + cb2[11].z));
        r7.xyz = float3((r4.y * cb2[13].x), (r4.y * cb2[13].y), (r4.y * cb2[13].z));
        r7.xyz = float3((cb2[12].x * r4.x + r7.x), (cb2[12].y * r4.x + r7.y), (cb2[12].z * r4.x + r7.z));
        r7.xyz = float3((cb2[14].x * r4.z + r7.x), (cb2[14].y * r4.z + r7.y), (cb2[14].z * r4.z + r7.z));
        r7.xyz = float3((r7.x + cb2[15].x), (r7.y + cb2[15].y), (r7.z + cb2[15].z));
        r8.xyz = float3((r4.y * cb2[17].x), (r4.y * cb2[17].y), (r4.y * cb2[17].z));
        r8.xyz = float3((cb2[16].x * r4.x + r8.x), (cb2[16].y * r4.x + r8.y), (cb2[16].z * r4.x + r8.z));
        r8.xyz = float3((cb2[18].x * r4.z + r8.x), (cb2[18].y * r4.z + r8.y), (cb2[18].z * r4.z + r8.z));
        r8.xyz = float3((r8.x + cb2[19].x), (r8.y + cb2[19].y), (r8.z + cb2[19].z));
        r9.xyz = float3((r4.y * cb2[21].x), (r4.y * cb2[21].y), (r4.y * cb2[21].z));
        r9.xyz = float3((cb2[20].x * r4.x + r9.x), (cb2[20].y * r4.x + r9.y), (cb2[20].z * r4.x + r9.z));
        r9.xyz = float3((cb2[22].x * r4.z + r9.x), (cb2[22].y * r4.z + r9.y), (cb2[22].z * r4.z + r9.z));
        r9.xyz = float3((r9.x + cb2[23].x), (r9.y + cb2[23].y), (r9.z + cb2[23].z));
        r7.xyz = float3((r6.y * r7.x), (r6.y * r7.y), (r6.y * r7.z));
        r5.yzw = float3((r5.y * r6.x + r7.x), (r5.z * r6.x + r7.y), (r5.w * r6.x + r7.z));
        r5.yzw = float3((r8.x * r6.z + r5.y), (r8.y * r6.z + r5.z), (r8.z * r6.z + r5.w));
        r5.yzw = float3((r9.x * r6.w + r5.y), (r9.y * r6.w + r5.z), (r9.z * r6.w + r5.w));
        r4.w = (-(r4.w) + r5.w);
        r4.w = (r4.w + 1.0);
        _smp = _CascadeShadowMapTexture.SampleCmpLevelZero(sampler__CascadeShadowMapTexture, float2(r5.y, r5.z), r4.w);
        r4.w = _smp.x;
        r4.w = ((asuint(r5.x) != 0u) ? r4.w : 1.0);
        r4.w = (r4.w * r2.y + cb2[24].x);
        r2.w = (cb0[28].y * r1.x + r2.w);
        r4.w = (r2.z * r4.w);
        r5.x = (r2.w * -1.4426950216293335);
        r5.x = exp2(r5.x);
        r3.xyz = float3((r4.w * r5.x + r3.x), (r4.w * r5.x + r3.y), (r4.w * r5.x + r3.z));
        r4.xyz = float3((r0.y * r1.x + r4.x), (r0.z * r1.x + r4.y), (r0.w * r1.x + r4.z));
        r3.w = asfloat((asuint(r3.w) + asuint(1.401298464324817e-45)));
    }
    r0.y = (-(cb0[29].z) * r2.x + cb0[29].y);
    r0.y = log2(r0.y);
    r0.y = (r0.y * 1.5);
    r0.y = exp2(r0.y);
    r0.y = (cb0[29].x / r0.y);
    r0.y = (r0.y * cb0[29].w);
    r0.yzw = float3((r0.y * r3.x), (r0.y * r3.y), (r0.y * r3.z));
    r0.yzw = float3((r0.y * cb0[5].x), (r0.z * cb0[5].y), (r0.w * cb0[5].z));
    o0.xyz = float3(max(r0.y, 0.0), max(r0.z, 0.0), max(r0.w, 0.0));
    r0.y = (r2.w * -1.4426950216293335);
    r0.y = exp2(r0.y);
    r0.x = asfloat((((0.9999989867210388) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    r0.z = (-(r0.y) + 1.0);
    r0.z = (cb0[28].w * r0.z + r0.y);
    o0.w = ((asuint(r0.x) != 0u) ? r0.z : r0.y);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
