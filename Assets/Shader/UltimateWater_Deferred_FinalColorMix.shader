Shader "UltimateWater/Deferred/FinalColorMix"
{
    Properties
{
	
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
float4x4 UNITY_MATRIX_VP_INVERSE;
float _EdgeBlendFactorInv;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture0;
Texture2D _CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture1;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
Texture2D _GlobalWaterLookupTex;
SamplerState sampler__GlobalWaterLookupTex;
Texture2D _RefractionTex;
SamplerState sampler__RefractionTex;
Texture2D _WaterColorTex;
SamplerState sampler__WaterColorTex;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyzw = float4(v.a0.x, v.a0.y, v.a0.z, v.a0.w);
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    o.f_TEXCOORD0.zw = float2(0.0, 0.0);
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
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[7];
    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[6] = float4(_EdgeBlendFactorInv, 0.0, 0.0, 0.0);
    _smp = _CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = asfloat((((r1.x) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.y) != 0u) {
        _smp = _CameraGBufferTexture0.SampleLevel(sampler__CameraGBufferTexture0, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _CameraGBufferTexture1.SampleLevel(sampler__CameraGBufferTexture1, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r3.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
        _smp = _CameraGBufferTexture2.SampleLevel(sampler__CameraGBufferTexture2, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = r2.w;
        r5.y = 0.125;
        _smp = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, float2(r5.x, r5.y), 0.0);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.yzw = float3((r4.x * 2.0 + -1.0), (r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0));
        r1.yz = float2((i.f_TEXCOORD0.x * 2.0 + -1.0), (i.f_TEXCOORD0.y * 2.0 + -1.0));
        r6.xyzw = float4((-(r1.z) * cb0[54].x), (-(r1.z) * cb0[54].y), (-(r1.z) * cb0[54].z), (-(r1.z) * cb0[54].w));
        r6.xyzw = float4((cb0[53].x * r1.y + r6.x), (cb0[53].y * r1.y + r6.y), (cb0[53].z * r1.y + r6.z), (cb0[53].w * r1.y + r6.w));
        r6.xyzw = float4((cb0[55].x * r0.x + r6.x), (cb0[55].y * r0.x + r6.y), (cb0[55].z * r0.x + r6.z), (cb0[55].w * r0.x + r6.w));
        r6.xyzw = float4((r6.x + cb0[56].x), (r6.y + cb0[56].y), (r6.z + cb0[56].z), (r6.w + cb0[56].w));
        r1.yzw = float3((r6.x / r6.w), (r6.y / r6.w), (r6.z / r6.w));
        r0.x = (cb1[7].z * r0.x + cb1[7].w);
        r0.x = (1.0 / r0.x);
        r1.x = (cb1[7].z * r1.x + cb1[7].w);
        r1.x = (1.0 / r1.x);
        r1.yzw = float3((-(r1.y) + cb1[4].x), (-(r1.z) + cb1[4].y), (-(r1.w) + cb1[4].z));
        r2.y = ((r1.y * r1.y) + (r1.z * r1.z) + (r1.w * r1.w));
        r2.y = rsqrt(r2.y);
        r1.yzw = float3((r1.y * r2.y), (r1.z * r2.y), (r1.w * r2.y));
        r2.y = asfloat((((r4.w) < (0.5)) ? 0xFFFFFFFFu : 0u));
        r2.z = (r5.w * 0.03999999910593033);
        r4.xy = float2((r0.y * r2.z), (r0.w * r2.z));
        r4.z = 0.0;
        r6.xyz = float3((r4.x + i.f_TEXCOORD0.x), (r4.y + i.f_TEXCOORD0.y), (r4.z + i.f_TEXCOORD0.w));
        _smp = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, float2(r6.x, r6.y), r6.z);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.z = (cb1[7].z * r6.x + cb1[7].w);
        r2.z = (1.0 / r2.z);
        r2.z = (-(r0.x) + r2.z);
        r2.z = saturate((r2.z * 4.0));
        r4.xyz = float3((r4.x * r2.z + i.f_TEXCOORD0.x), (r4.y * r2.z + i.f_TEXCOORD0.y), (r4.z * r2.z + i.f_TEXCOORD0.w));
        _smp = _RefractionTex.SampleLevel(sampler__RefractionTex, float2(r4.x, r4.y), r4.z);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, float2(r4.x, r4.y), r4.z);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.z = (cb1[7].z * r4.x + cb1[7].w);
        r2.z = (1.0 / r2.z);
        r2.z = (-(r0.x) + r2.z);
        r4.xyz = float3((r2.z * -(r5.x)), (r2.z * -(r5.y)), (r2.z * -(r5.z)));
        r4.xyz = float3((r4.x * 1.4426950216293335), (r4.y * 1.4426950216293335), (r4.z * 1.4426950216293335));
        r4.xyz = float3(exp2(r4.x), exp2(r4.y), exp2(r4.z));
        r2.z = asfloat((((r2.z) < (0.0)) ? 0xFFFFFFFFu : 0u));
        r4.xyz = float3(((asuint(r2.z) != 0u) ? 0.0 : r4.x), ((asuint(r2.z) != 0u) ? 0.0 : r4.y), ((asuint(r2.z) != 0u) ? 0.0 : r4.z));
        r4.xyz = float3((r6.x * r4.x), (r6.y * r4.y), (r6.z * r4.z));
        r4.xyz = float3(((asuint(r2.y) != 0u) ? r6.x : r4.x), ((asuint(r2.y) != 0u) ? r6.y : r4.y), ((asuint(r2.y) != 0u) ? r6.z : r4.z));
        _smp = _WaterColorTex.SampleLevel(sampler__WaterColorTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.y = ((r0.y * r1.y) + (r0.z * r1.z) + (r0.w * r1.w));
        r3.x = max(r0.y, 0.0);
        r0.y = (-(r3.x) * r3.x + 1.0);
        r0.z = asfloat((((0.5625002384185791) >= (r0.y)) ? 0xFFFFFFFFu : 0u));
        r0.w = asfloat(~asuint(r0.z));
        r0.y = (-(r0.y) * 1.7777769565582275 + 1.0);
        r0.y = sqrt(r0.y);
        r6.x = ((asuint(r0.z) != 0u) ? r0.y : r3.x);
        r6.yzw = float3(0.020400000736117363, 0.020400000736117363, 0.020400000736117363);
        r3.xyzw = float4(((asuint(r2.y) != 0u) ? r6.x : r3.x), ((asuint(r2.y) != 0u) ? r6.y : r3.y), ((asuint(r2.y) != 0u) ? r6.z : r3.z), ((asuint(r2.y) != 0u) ? r6.w : r3.w));
        r0.y = asfloat((asuint(r0.w) & asuint(r2.y)));
        r6.xyzw = float4((-(r3.x) + 1.0), (-(r3.y) + 1.0), (-(r3.z) + 1.0), (-(r3.w) + 1.0));
        r0.z = (r6.x * r6.x);
        r0.z = (r0.z * r0.z);
        r0.z = (r6.x * r0.z);
        r1.yzw = float3((r0.z * r6.y + r3.y), (r0.z * r6.z + r3.z), (r0.z * r6.w + r3.w));
        r1.yzw = float3((-(r1.y) + 1.0), (-(r1.z) + 1.0), (-(r1.w) + 1.0));
        r0.yzw = float3(((asuint(r0.y) != 0u) ? 0.0 : r1.y), ((asuint(r0.y) != 0u) ? 0.0 : r1.z), ((asuint(r0.y) != 0u) ? 0.0 : r1.w));
        r0.yzw = float3((r0.y * r4.x), (r0.z * r4.y), (r0.w * r4.z));
        r1.y = (cb2[6].x * 0.6000000238418579);
        r0.x = (-(r0.x) + r1.x);
        r0.x = saturate((abs(r0.x) * r1.y));
        _smp = _RefractionTex.SampleLevel(sampler__RefractionTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.yzw = float3((r0.y * r2.x + r5.x), (r0.z * r2.x + r5.y), (r0.w * r2.x + r5.z));
        r0.yzw = float3((-(r1.x) + r0.y), (-(r1.y) + r0.z), (-(r1.z) + r0.w));
        o0.xyz = float3((r0.x * r0.y + r1.x), (r0.x * r0.z + r1.y), (r0.x * r0.w + r1.z));
        o0.w = 1.0;
        return o0;
    } else {
        _smp = _RefractionTex.SampleLevel(sampler__RefractionTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        return o0;
    }
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
float4x4 UNITY_MATRIX_VP_INVERSE;
float _EdgeBlendFactorInv;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture0;
Texture2D _CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture1;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
Texture2D _GlobalWaterLookupTex;
SamplerState sampler__GlobalWaterLookupTex;
Texture2D _RefractionTex;
SamplerState sampler__RefractionTex;
Texture2D _WaterColorTex;
SamplerState sampler__WaterColorTex;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyzw = float4(v.a0.x, v.a0.y, v.a0.z, v.a0.w);
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    o.f_TEXCOORD0.zw = float2(0.0, 0.0);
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
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    float4 cb2[7];
    cb2[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb2[6] = float4(_EdgeBlendFactorInv, 0.0, 0.0, 0.0);
    _smp = _CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = asfloat((((r1.x) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.y) != 0u) {
        _smp = _CameraGBufferTexture0.SampleLevel(sampler__CameraGBufferTexture0, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _CameraGBufferTexture1.SampleLevel(sampler__CameraGBufferTexture1, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r3.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
        _smp = _CameraGBufferTexture2.SampleLevel(sampler__CameraGBufferTexture2, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r5.x = r2.w;
        r5.y = 0.125;
        _smp = _GlobalWaterLookupTex.SampleLevel(sampler__GlobalWaterLookupTex, float2(r5.x, r5.y), 0.0);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.yzw = float3((r4.x * 2.0 + -1.0), (r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0));
        r1.yz = float2((i.f_TEXCOORD0.x * 2.0 + -1.0), (i.f_TEXCOORD0.y * 2.0 + -1.0));
        r6.xyzw = float4((-(r1.z) * cb0[54].x), (-(r1.z) * cb0[54].y), (-(r1.z) * cb0[54].z), (-(r1.z) * cb0[54].w));
        r6.xyzw = float4((cb0[53].x * r1.y + r6.x), (cb0[53].y * r1.y + r6.y), (cb0[53].z * r1.y + r6.z), (cb0[53].w * r1.y + r6.w));
        r6.xyzw = float4((cb0[55].x * r0.x + r6.x), (cb0[55].y * r0.x + r6.y), (cb0[55].z * r0.x + r6.z), (cb0[55].w * r0.x + r6.w));
        r6.xyzw = float4((r6.x + cb0[56].x), (r6.y + cb0[56].y), (r6.z + cb0[56].z), (r6.w + cb0[56].w));
        r1.yzw = float3((r6.x / r6.w), (r6.y / r6.w), (r6.z / r6.w));
        r0.x = (cb1[7].z * r0.x + cb1[7].w);
        r0.x = (1.0 / r0.x);
        r1.x = (cb1[7].z * r1.x + cb1[7].w);
        r1.x = (1.0 / r1.x);
        r1.yzw = float3((-(r1.y) + cb1[4].x), (-(r1.z) + cb1[4].y), (-(r1.w) + cb1[4].z));
        r2.y = ((r1.y * r1.y) + (r1.z * r1.z) + (r1.w * r1.w));
        r2.y = rsqrt(r2.y);
        r1.yzw = float3((r1.y * r2.y), (r1.z * r2.y), (r1.w * r2.y));
        r2.y = asfloat((((r4.w) < (0.5)) ? 0xFFFFFFFFu : 0u));
        r2.z = (r5.w * 0.03999999910593033);
        r4.xy = float2((r0.y * r2.z), (r0.w * r2.z));
        r4.z = 0.0;
        r6.xyz = float3((r4.x + i.f_TEXCOORD0.x), (r4.y + i.f_TEXCOORD0.y), (r4.z + i.f_TEXCOORD0.w));
        _smp = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, float2(r6.x, r6.y), r6.z);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.z = (cb1[7].z * r6.x + cb1[7].w);
        r2.z = (1.0 / r2.z);
        r2.z = (-(r0.x) + r2.z);
        r2.z = saturate((r2.z * 4.0));
        r4.xyz = float3((r4.x * r2.z + i.f_TEXCOORD0.x), (r4.y * r2.z + i.f_TEXCOORD0.y), (r4.z * r2.z + i.f_TEXCOORD0.w));
        _smp = _RefractionTex.SampleLevel(sampler__RefractionTex, float2(r4.x, r4.y), r4.z);
        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _WaterlessDepthTexture.SampleLevel(sampler__WaterlessDepthTexture, float2(r4.x, r4.y), r4.z);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.z = (cb1[7].z * r4.x + cb1[7].w);
        r2.z = (1.0 / r2.z);
        r2.z = (-(r0.x) + r2.z);
        r4.xyz = float3((r2.z * -(r5.x)), (r2.z * -(r5.y)), (r2.z * -(r5.z)));
        r4.xyz = float3((r4.x * 1.4426950216293335), (r4.y * 1.4426950216293335), (r4.z * 1.4426950216293335));
        r4.xyz = float3(exp2(r4.x), exp2(r4.y), exp2(r4.z));
        r2.z = asfloat((((r2.z) < (0.0)) ? 0xFFFFFFFFu : 0u));
        r4.xyz = float3(((asuint(r2.z) != 0u) ? 0.0 : r4.x), ((asuint(r2.z) != 0u) ? 0.0 : r4.y), ((asuint(r2.z) != 0u) ? 0.0 : r4.z));
        r4.xyz = float3((r6.x * r4.x), (r6.y * r4.y), (r6.z * r4.z));
        r4.xyz = float3(((asuint(r2.y) != 0u) ? r6.x : r4.x), ((asuint(r2.y) != 0u) ? r6.y : r4.y), ((asuint(r2.y) != 0u) ? r6.z : r4.z));
        _smp = _WaterColorTex.SampleLevel(sampler__WaterColorTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.y = ((r0.y * r1.y) + (r0.z * r1.z) + (r0.w * r1.w));
        r3.x = max(r0.y, 0.0);
        r0.y = (-(r3.x) * r3.x + 1.0);
        r0.z = asfloat((((0.5625002384185791) >= (r0.y)) ? 0xFFFFFFFFu : 0u));
        r0.w = asfloat(~asuint(r0.z));
        r0.y = (-(r0.y) * 1.7777769565582275 + 1.0);
        r0.y = sqrt(r0.y);
        r6.x = ((asuint(r0.z) != 0u) ? r0.y : r3.x);
        r6.yzw = float3(0.020400000736117363, 0.020400000736117363, 0.020400000736117363);
        r3.xyzw = float4(((asuint(r2.y) != 0u) ? r6.x : r3.x), ((asuint(r2.y) != 0u) ? r6.y : r3.y), ((asuint(r2.y) != 0u) ? r6.z : r3.z), ((asuint(r2.y) != 0u) ? r6.w : r3.w));
        r0.y = asfloat((asuint(r0.w) & asuint(r2.y)));
        r6.xyzw = float4((-(r3.x) + 1.0), (-(r3.y) + 1.0), (-(r3.z) + 1.0), (-(r3.w) + 1.0));
        r0.z = (r6.x * r6.x);
        r0.z = (r0.z * r0.z);
        r0.z = (r6.x * r0.z);
        r1.yzw = float3((r0.z * r6.y + r3.y), (r0.z * r6.z + r3.z), (r0.z * r6.w + r3.w));
        r1.yzw = float3((-(r1.y) + 1.0), (-(r1.z) + 1.0), (-(r1.w) + 1.0));
        r0.yzw = float3(((asuint(r0.y) != 0u) ? 0.0 : r1.y), ((asuint(r0.y) != 0u) ? 0.0 : r1.z), ((asuint(r0.y) != 0u) ? 0.0 : r1.w));
        r0.yzw = float3((r0.y * r4.x), (r0.z * r4.y), (r0.w * r4.z));
        r1.y = (cb2[6].x * 0.6000000238418579);
        r0.x = (-(r0.x) + r1.x);
        r0.x = saturate((abs(r0.x) * r1.y));
        _smp = _RefractionTex.SampleLevel(sampler__RefractionTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.yzw = float3((r0.y * r2.x + r5.x), (r0.z * r2.x + r5.y), (r0.w * r2.x + r5.z));
        r0.yzw = float3((-(r1.x) + r0.y), (-(r1.y) + r0.z), (-(r1.z) + r0.w));
        o0.xyz = float3((r0.x * r0.y + r1.x), (r0.x * r0.z + r1.y), (r0.x * r0.w + r1.z));
        o0.w = 1.0;
        return o0;
    } else {
        _smp = _RefractionTex.SampleLevel(sampler__RefractionTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), i.f_TEXCOORD0.w);
        o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        return o0;
    }
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
