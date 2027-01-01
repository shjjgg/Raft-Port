Shader "Azure[Sky]/Fog Scattering"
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
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
static const float4 icb[4] = { float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0) };
float4x4 _FrustumCorners;
float4 _MainTex_TexelSize;
float4x4 _Azure_UpMatrix;
int _Azure_SunsetColorMode;
float _Azure_Pi316;
float _Azure_Pi14;
float _Azure_Scattering;
float _Azure_Pi;
float _Azure_Exposure;
float _Azure_NightIntensity;
float _Azure_LightSpeed;
float _Azure_MoonBrightRange;
float _Azure_MoonEmission;
float _Azure_FogBlend;
float _Azure_FogDensity;
float _Azure_FogDistance;
float _Azure_FogScale;
float _Azure_HeightFogBlend;
float _Azure_HeightFogDensity;
float _Azure_HeightFogDistance;
float _Azure_HeightFogStart;
float _Azure_HeightFogEnd;
float _Azure_MieDepth;
float _Azure_Kr;
float _Azure_Km;
float3 _Azure_SunDirection;
float3 _Azure_MoonDirection;
float3 _Azure_Br;
float3 _Azure_Bm;
float3 _Azure_MieG;
float4 _Azure_RayleighColor;
float4 _Azure_MieColor;
float4 _Azure_MoonColor;
float4 _Azure_MoonBrightColor;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[41];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_FrustumCorners[0][0], _FrustumCorners[1][0], _FrustumCorners[2][0], _FrustumCorners[3][0]);
    cb0[3] = float4(_FrustumCorners[0][1], _FrustumCorners[1][1], _FrustumCorners[2][1], _FrustumCorners[3][1]);
    cb0[4] = float4(_FrustumCorners[0][2], _FrustumCorners[1][2], _FrustumCorners[2][2], _FrustumCorners[3][2]);
    cb0[5] = float4(_FrustumCorners[0][3], _FrustumCorners[1][3], _FrustumCorners[2][3], _FrustumCorners[3][3]);
    cb0[6] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    cb0[38] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
    cb0[39] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
    cb0[40] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);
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
    r0.xyzw = float4((cb1[2].x * 0.10000000149011612 + r0.x), (cb1[2].y * 0.10000000149011612 + r0.y), (cb1[2].z * 0.10000000149011612 + r0.z), (cb1[2].w * 0.10000000149011612 + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    r0.x = asfloat((((cb0[6].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    r0.x = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD2.y = r0.x;
    r0.x = (r0.x * 2.0 + v.a1.x);
    o.f_TEXCOORD2.xzw = float3(v.a1.x, v.a1.x, v.a1.y);
    r0.y = asfloat((int)(r0.x));
    o.f_TEXCOORD1.w = trunc(r0.x);
    r0.x = ((cb0[3].x * icb[(int)(r0.y)].x) + (cb0[3].y * icb[(int)(r0.y)].y) + (cb0[3].z * icb[(int)(r0.y)].z) + (cb0[3].w * icb[(int)(r0.y)].w));
    r0.xzw = float3((r0.x * cb0[39].x), (r0.x * cb0[39].y), (r0.x * cb0[39].z));
    r1.x = ((cb0[2].x * icb[(int)(r0.y)].x) + (cb0[2].y * icb[(int)(r0.y)].y) + (cb0[2].z * icb[(int)(r0.y)].z) + (cb0[2].w * icb[(int)(r0.y)].w));
    r0.y = ((cb0[4].x * icb[(int)(r0.y)].x) + (cb0[4].y * icb[(int)(r0.y)].y) + (cb0[4].z * icb[(int)(r0.y)].z) + (cb0[4].w * icb[(int)(r0.y)].w));
    r0.xzw = float3((cb0[38].x * r1.x + r0.x), (cb0[38].y * r1.x + r0.z), (cb0[38].z * r1.x + r0.w));
    o.f_TEXCOORD1.xyz = float3((cb0[40].x * r0.y + r0.x), (cb0[40].y * r0.y + r0.z), (cb0[40].z * r0.y + r0.w));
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
    float4 cb0[41];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4((float)(_Azure_SunsetColorMode), _Azure_Pi316, _Azure_Pi14, _Azure_Scattering);
    cb0[8] = float4(_Azure_Pi, _Azure_Exposure, _Azure_NightIntensity, _Azure_LightSpeed);
    cb0[9] = float4(_Azure_MoonBrightRange, _Azure_MoonEmission, _Azure_FogBlend, _Azure_FogDensity);
    cb0[10] = float4(_Azure_FogDistance, _Azure_FogScale, _Azure_HeightFogBlend, _Azure_HeightFogDensity);
    cb0[11] = float4(_Azure_HeightFogDistance, _Azure_HeightFogStart, _Azure_HeightFogEnd, _Azure_MieDepth);
    cb0[12] = float4(_Azure_Kr, _Azure_Km, 0.0, 0.0);
    cb0[13] = float4(_Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z, 0.0);
    cb0[14] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, 0.0);
    cb0[15] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
    cb0[16] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, 0.0);
    cb0[17] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, 0.0);
    cb0[18] = float4(_Azure_RayleighColor.x, _Azure_RayleighColor.y, _Azure_RayleighColor.z, _Azure_RayleighColor.w);
    cb0[19] = float4(_Azure_MieColor.x, _Azure_MieColor.y, _Azure_MieColor.z, _Azure_MieColor.w);
    cb0[20] = float4(_Azure_MoonColor.x, _Azure_MoonColor.y, _Azure_MoonColor.z, _Azure_MoonColor.w);
    cb0[21] = float4(_Azure_MoonBrightColor.x, _Azure_MoonBrightColor.y, _Azure_MoonBrightColor.z, _Azure_MoonBrightColor.w);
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
    cb0[38] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
    cb0[39] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
    cb0[40] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD2.x, i.f_TEXCOORD2.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD2.z, i.f_TEXCOORD2.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb1[7].x * r1.x + cb1[7].y);
    r0.w = (1.0 / r0.w);
    r1.x = asfloat((((r0.w) == (1.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.x) != 0u) {
        o0.xyz = float3(r0.x, r0.y, r0.z);
        o0.w = 1.0;
        return o0;
    }
    r1.xyz = float3((r0.w * i.f_TEXCOORD1.x), (r0.w * i.f_TEXCOORD1.y), (r0.w * i.f_TEXCOORD1.z));
    r1.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r1.w = rsqrt(r1.w);
    r1.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r1.w = ((r1.x * cb0[13].x) + (r1.y * cb0[13].y) + (r1.z * cb0[13].z));
    r2.x = (r0.w * 4.0 + -1.0);
    r2.x = saturate((cb0[11].w * r2.x + 1.0));
    if (asuint(cb0[7].x) == 0u) {
        r2.y = saturate(((-1.0 * r0.w) + (1.0 * r0.w) + (-1.0 * r0.w)));
        r2.z = (-(r2.y) + 1.0);
        r2.z = sqrt(r2.z);
        r2.w = (r2.y * -0.018729299306869507 + 0.07426100224256516);
        r2.w = (r2.w * r2.y + -0.2121143937110901);
        r2.y = (r2.w * r2.y + 1.5707287788391113);
        r2.y = (r2.z * r2.y);
        r2.y = (r2.y * cb0[10].y);
        {
            float _s2, _c2; sincos(r2.y, _s2, _c2);
            r2.z = _c2;
        }
        r2.y = (r2.y * 180.0);
        r2.y = (r2.y / cb0[8].x);
        r2.y = (-(r2.y) + 93.88500213623047);
        r2.y = log2(r2.y);
        r2.y = (r2.y * -1.253000020980835);
        r2.y = exp2(r2.y);
        r2.y = (r2.y * 0.15000000596046448 + r2.z);
        r2.yz = float2((cb0[12].x / r2.y), (cb0[12].y / r2.y));
        r3.xyz = float3((r2.z * cb0[16].x), (r2.z * cb0[16].y), (r2.z * cb0[16].z));
        r2.yzw = float3((cb0[15].x * r2.y + r3.x), (cb0[15].y * r2.y + r3.y), (cb0[15].z * r2.y + r3.z));
        r2.yzw = float3((r2.y * -1.4426950216293335), (r2.z * -1.4426950216293335), (r2.w * -1.4426950216293335));
        r2.yzw = float3(exp2(r2.y), exp2(r2.z), exp2(r2.w));
        r3.x = max(cb0[13].y, 0.0);
        r3.x = min(r3.x, 0.5);
        r3.yzw = float3((-(r2.y) + 1.0), (-(r2.z) + 1.0), (-(r2.w) + 1.0));
        r4.xyz = float3((-(r2.y) + r3.y), (-(r2.z) + r3.z), (-(r2.w) + r3.w));
        r2.yzw = float3((r3.x * r4.x + r2.y), (r3.x * r4.y + r2.z), (r3.x * r4.z + r2.w));
        r3.x = (r1.w * r1.w);
        r3.x = (r3.x * 0.5 + 2.0);
        r4.x = (-(cb0[17].z) * r1.w + cb0[17].y);
        r4.x = log2(r4.x);
        r4.x = (r4.x * 1.5);
        r4.x = exp2(r4.x);
        r4.x = (cb0[17].x / r4.x);
        r4.y = (cb0[13].y * 500.0);
        r4.y = saturate((r4.y / abs(cb0[8].w)));
        r5.xyz = float3((cb0[7].y * cb0[15].x), (cb0[7].y * cb0[15].y), (cb0[7].y * cb0[15].z));
        r5.xyz = float3((r3.x * r5.x), (r3.x * r5.y), (r3.x * r5.z));
        r5.xyz = float3((r5.x * cb0[18].x), (r5.y * cb0[18].y), (r5.z * cb0[18].z));
        r6.xyz = float3((cb0[7].z * cb0[16].x), (cb0[7].z * cb0[16].y), (cb0[7].z * cb0[16].z));
        r4.xzw = float3((r4.x * r6.x), (r4.x * r6.y), (r4.x * r6.z));
        r4.xzw = float3((r4.x * cb0[19].x), (r4.z * cb0[19].y), (r4.w * cb0[19].z));
        r4.xzw = float3((r2.y * r4.x), (r2.z * r4.z), (r2.w * r4.w));
        r4.xzw = float3((r4.y * r4.x), (r4.y * r4.z), (r4.y * r4.w));
        r4.xzw = float3((r2.x * r4.x), (r2.x * r4.z), (r2.x * r4.w));
        r2.yzw = float3((r5.x * r2.y + r4.x), (r5.y * r2.z + r4.z), (r5.z * r2.w + r4.w));
        r4.xzw = float3((cb0[15].x + cb0[16].x), (cb0[15].y + cb0[16].y), (cb0[15].z + cb0[16].z));
        r2.yzw = float3((r2.y / r4.x), (r2.z / r4.z), (r2.w / r4.w));
        r2.yzw = float3((r2.y * cb0[7].w), (r2.z * cb0[7].w), (r2.w * cb0[7].w));
        r2.yzw = float3((r3.y * r2.y), (r3.z * r2.z), (r3.w * r2.w));
        r2.yzw = float3((r4.y * r2.y), (r4.y * r2.z), (r4.y * r2.w));
        r4.xyz = float3((r5.x / r4.x), (r5.y / r4.z), (r5.z / r4.w));
        r4.xyz = float3((r4.x * cb0[8].z), (r4.y * cb0[8].z), (r4.z * cb0[8].z));
        r3.xyz = float3((r3.y * r4.x), (r3.z * r4.y), (r3.w * r4.z));
    } else {
        r3.w = (-abs(r1.y) + 1.0);
        r3.w = sqrt(r3.w);
        r4.x = (abs(r1.y) * -0.018729299306869507 + 0.07426100224256516);
        r4.x = (r4.x * abs(r1.y) + -0.2121143937110901);
        r4.x = (r4.x * abs(r1.y) + 1.5707287788391113);
        r3.w = (r3.w * r4.x);
        {
            float _s0, _c0; sincos(r3.w, _s0, _c0);
            r4.x = _c0;
        }
        r3.w = (r3.w * 180.0);
        r3.w = (r3.w / cb0[8].x);
        r3.w = (-(r3.w) + 93.88500213623047);
        r3.w = log2(r3.w);
        r3.w = (r3.w * -1.253000020980835);
        r3.w = exp2(r3.w);
        r3.w = (r3.w * 0.15000000596046448 + r4.x);
        r4.xy = float2((cb0[12].x / r3.w), (cb0[12].y / r3.w));
        r4.yzw = float3((r4.y * cb0[16].x), (r4.y * cb0[16].y), (r4.y * cb0[16].z));
        r4.xyz = float3((cb0[15].x * r4.x + r4.y), (cb0[15].y * r4.x + r4.z), (cb0[15].z * r4.x + r4.w));
        r4.xyz = float3((r4.x * -1.4426950216293335), (r4.y * -1.4426950216293335), (r4.z * -1.4426950216293335));
        r4.xyz = float3(exp2(r4.x), exp2(r4.y), exp2(r4.z));
        r3.w = (r1.w * r1.w);
        r3.w = (r3.w * 0.5 + 2.0);
        r1.w = (-(cb0[17].z) * r1.w + cb0[17].y);
        r1.w = log2(r1.w);
        r1.w = (r1.w * 1.5);
        r1.w = exp2(r1.w);
        r1.w = (cb0[17].x / r1.w);
        r4.w = (cb0[13].y * 500.0);
        r4.w = saturate((r4.w / abs(cb0[8].w)));
        r5.xyz = float3((cb0[7].y * cb0[15].x), (cb0[7].y * cb0[15].y), (cb0[7].y * cb0[15].z));
        r5.xyz = float3((r3.w * r5.x), (r3.w * r5.y), (r3.w * r5.z));
        r5.xyz = float3((r5.x * cb0[18].x), (r5.y * cb0[18].y), (r5.z * cb0[18].z));
        r6.xyz = float3((cb0[7].z * cb0[16].x), (cb0[7].z * cb0[16].y), (cb0[7].z * cb0[16].z));
        r6.xyz = float3((r1.w * r6.x), (r1.w * r6.y), (r1.w * r6.z));
        r6.xyz = float3((r6.x * cb0[19].x), (r6.y * cb0[19].y), (r6.z * cb0[19].z));
        r6.xyz = float3((r4.w * r6.x), (r4.w * r6.y), (r4.w * r6.z));
        r6.xyz = float3((r6.x * r2.x + r5.x), (r6.y * r2.x + r5.y), (r6.z * r2.x + r5.z));
        r7.xyz = float3((cb0[15].x + cb0[16].x), (cb0[15].y + cb0[16].y), (cb0[15].z + cb0[16].z));
        r6.xyz = float3((r6.x / r7.x), (r6.y / r7.y), (r6.z / r7.z));
        r6.xyz = float3((r6.x * cb0[7].w), (r6.y * cb0[7].w), (r6.z * cb0[7].w));
        r4.xyz = float3((-(r4.x) + 1.0), (-(r4.y) + 1.0), (-(r4.z) + 1.0));
        r6.xyz = float3((r4.x * r6.x), (r4.y * r6.y), (r4.z * r6.z));
        r2.yzw = float3((r4.w * r6.x), (r4.w * r6.y), (r4.w * r6.z));
        r5.xyz = float3((r5.x / r7.x), (r5.y / r7.y), (r5.z / r7.z));
        r5.xyz = float3((r5.x * cb0[8].z), (r5.y * cb0[8].z), (r5.z * cb0[8].z));
        r3.xyz = float3((r4.x * r5.x), (r4.y * r5.y), (r4.z * r5.z));
    }
    r1.w = (cb0[14].y * 500.0);
    r1.w = saturate((r1.w / abs(cb0[8].w)));
    r1.x = ((r1.x * -(cb0[14].x)) + (r1.y * -(cb0[14].y)) + (r1.z * -(cb0[14].z)));
    r1.x = (r1.x + 1.0);
    r1.y = (r1.x * cb0[9].x + 1.0);
    r1.y = (1.0 / r1.y);
    r1.x = (r1.x * 200.0 + cb0[9].y);
    r1.x = (1.0 / r1.x);
    r4.xyz = float3((r1.x * cb0[20].x), (r1.x * cb0[20].y), (r1.x * cb0[20].z));
    r1.xyz = float3((r1.y * cb0[21].x + r4.x), (r1.y * cb0[21].y + r4.y), (r1.y * cb0[21].z + r4.z));
    r1.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r2.yzw = float3((r2.y + r3.x), (r2.z + r3.y), (r2.w + r3.z));
    r1.xyz = float3((r1.x * r2.x + r2.y), (r1.y * r2.x + r2.z), (r1.z * r2.x + r2.w));
    r1.xyz = float3((r1.x * -(cb0[8].y)), (r1.y * -(cb0[8].y)), (r1.z * -(cb0[8].y)));
    r1.xyz = float3((r1.x * 1.4426950216293335), (r1.y * 1.4426950216293335), (r1.z * 1.4426950216293335));
    r1.xyz = float3(exp2(r1.x), exp2(r1.y), exp2(r1.z));
    r1.xyz = float3((-(r1.x) + 1.0), (-(r1.y) + 1.0), (-(r1.z) + 1.0));
    r1.xyz = float3(max(r1.x, 0.0), max(r1.y, 0.0), max(r1.z, 0.0));
    r1.xyz = float3(log2(r1.x), log2(r1.y), log2(r1.z));
    r1.xyz = float3((r1.x * 2.200000047683716), (r1.y * 2.200000047683716), (r1.z * 2.200000047683716));
    r1.xyz = float3(exp2(r1.x), exp2(r1.y), exp2(r1.z));
    r1.w = (r0.w * cb1[5].z);
    r2.x = (r1.w / cb0[10].x);
    r2.y = (cb0[9].z + 1.25);
    r2.x = (r2.x + cb0[9].z);
    r2.y = (1.0 / r2.y);
    r2.x = saturate((r2.y * r2.x));
    r2.y = (r2.x * -2.0 + 3.0);
    r2.x = (r2.x * r2.x);
    r2.x = (r2.x * r2.y);
    r1.w = (r1.w / cb0[11].x);
    r2.y = (cb0[10].z + 1.25);
    r1.w = (r1.w + cb0[10].z);
    r2.y = (1.0 / r2.y);
    r1.w = saturate((r1.w * r2.y));
    r2.y = (r1.w * -2.0 + 3.0);
    r1.w = (r1.w * r1.w);
    r1.w = (r1.w * r2.y);
    r2.y = (cb0[39].y * cb1[4].y);
    r2.y = (cb0[38].y * cb1[4].x + r2.y);
    r2.y = (cb0[40].y * cb1[4].z + r2.y);
    r0.w = (r0.w * i.f_TEXCOORD1.y + r2.y);
    r0.w = (r0.w + -(cb0[11].y));
    r2.y = (cb0[11].y + cb0[11].z);
    r0.w = saturate((r0.w / r2.y));
    r0.w = (-(r0.w) + 1.0);
    r0.w = (r0.w * r0.w);
    r0.w = (r1.w * r0.w);
    r0.w = (r0.w * cb0[10].w);
    r0.w = saturate((r2.x * cb0[9].w + r0.w));
    r1.xyz = float3((-(r0.x) + r1.x), (-(r0.y) + r1.y), (-(r0.z) + r1.z));
    o0.xyz = float3((r0.w * r1.x + r0.x), (r0.w * r1.y + r0.y), (r0.w * r1.z + r0.z));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
