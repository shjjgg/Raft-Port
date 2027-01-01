Shader "Azure[Sky]/BuiltIn/Particles/Alpha Blended"
{
    Properties
{
		_TintColor ("Tint Color", Vector) = (0.5,0.5,0.5,0.5)
		_MainTex ("Particle Texture", 2D) = "white" {}
		_InvFade ("Soft Particles Factor", Range(0.01, 3)) = 1
	}
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
			ColorMask GBA
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : COLOR0;
    float4 a2 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_COLOR0 : COLOR0;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD3 : TEXCOORD3;
};
float4 _TintColor;
float4 _MainTex_ST;
float3 _Azure_Br;
float3 _Azure_Bm;
float _Azure_Kr;
float _Azure_Km;
float _Azure_Scattering;
float _Azure_NightIntensity;
float _Azure_Exposure;
float4 _Azure_RayleighColor;
float4 _Azure_MieColor;
float3 _Azure_MieG;
float _Azure_Pi316;
float _Azure_Pi14;
float _Azure_Pi;
float4 _Azure_MoonBrightColor;
float _Azure_MoonBrightRange;
float _Azure_MoonEmission;
float4 _Azure_MoonColor;
float3 _Azure_SunDirection;
float3 _Azure_MoonDirection;
float _Azure_LightSpeed;
float _Azure_MieDepth;
float _Azure_FogScale;
int _Azure_SunsetColorMode;
float _Azure_FogDistance;
float _Azure_FogBlend;
float _Azure_FogDensity;
float _Azure_HeightFogBlend;
float _Azure_HeightFogDistance;
float _Azure_HeightFogStart;
float _Azure_HeightFogEnd;
float _Azure_HeightFogDensity;
float4x4 _Azure_UpMatrix;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[23];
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
    cb0[21] = float4(_TintColor.x, _TintColor.y, _TintColor.z, _TintColor.w);
    cb0[22] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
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
    r1.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    o.f_TEXCOORD3.xyz = float3((cb1[3].x * v.a0.w + r0.x), (cb1[3].y * v.a0.w + r0.y), (cb1[3].z * v.a0.w + r0.z));
    r0.xyzw = float4((r1.y * cb2[18].x), (r1.y * cb2[18].y), (r1.y * cb2[18].z), (r1.y * cb2[18].w));
    r0.xyzw = float4((cb2[17].x * r1.x + r0.x), (cb2[17].y * r1.x + r0.y), (cb2[17].z * r1.x + r0.z), (cb2[17].w * r1.x + r0.w));
    r0.xyzw = float4((cb2[19].x * r1.z + r0.x), (cb2[19].y * r1.z + r0.y), (cb2[19].z * r1.z + r0.z), (cb2[19].w * r1.z + r0.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r1.w + r0.x), (cb2[20].y * r1.w + r0.y), (cb2[20].z * r1.w + r0.z), (cb2[20].w * r1.w + r0.w));
    o.f_COLOR0.xyzw = float4((v.a1.x * cb0[21].x), (v.a1.y * cb0[21].y), (v.a1.z * cb0[21].z), (v.a1.w * cb0[21].w));
    o.f_TEXCOORD0.xy = float2((v.a2.x * cb0[22].x + cb0[22].z), (v.a2.y * cb0[22].y + cb0[22].w));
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
    float4 cb0[20];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_Azure_Br.x, _Azure_Br.y, _Azure_Br.z, 0.0);
    cb0[3] = float4(_Azure_Bm.x, _Azure_Bm.y, _Azure_Bm.z, _Azure_Kr);
    cb0[4] = float4(_Azure_Km, _Azure_Scattering, _Azure_NightIntensity, _Azure_Exposure);
    cb0[5] = float4(_Azure_RayleighColor.x, _Azure_RayleighColor.y, _Azure_RayleighColor.z, _Azure_RayleighColor.w);
    cb0[6] = float4(_Azure_MieColor.x, _Azure_MieColor.y, _Azure_MieColor.z, _Azure_MieColor.w);
    cb0[7] = float4(_Azure_MieG.x, _Azure_MieG.y, _Azure_MieG.z, _Azure_Pi316);
    cb0[8] = float4(_Azure_Pi14, _Azure_Pi, 0.0, 0.0);
    cb0[9] = float4(_Azure_MoonBrightColor.x, _Azure_MoonBrightColor.y, _Azure_MoonBrightColor.z, _Azure_MoonBrightColor.w);
    cb0[10] = float4(_Azure_MoonBrightRange, _Azure_MoonEmission, 0.0, 0.0);
    cb0[11] = float4(_Azure_MoonColor.x, _Azure_MoonColor.y, _Azure_MoonColor.z, _Azure_MoonColor.w);
    cb0[12] = float4(_Azure_SunDirection.x, _Azure_SunDirection.y, _Azure_SunDirection.z, 0.0);
    cb0[13] = float4(_Azure_MoonDirection.x, _Azure_MoonDirection.y, _Azure_MoonDirection.z, _Azure_LightSpeed);
    cb0[14] = float4(_Azure_MieDepth, _Azure_FogScale, (float)(_Azure_SunsetColorMode), _Azure_FogDistance);
    cb0[15] = float4(_Azure_FogBlend, _Azure_FogDensity, _Azure_HeightFogBlend, _Azure_HeightFogDistance);
    cb0[16] = float4(_Azure_HeightFogStart, _Azure_HeightFogEnd, _Azure_HeightFogDensity, 0.0);
    cb0[17] = float4(_Azure_UpMatrix[0][0], _Azure_UpMatrix[1][0], _Azure_UpMatrix[2][0], _Azure_UpMatrix[3][0]);
    cb0[18] = float4(_Azure_UpMatrix[0][1], _Azure_UpMatrix[1][1], _Azure_UpMatrix[2][1], _Azure_UpMatrix[3][1]);
    cb0[19] = float4(_Azure_UpMatrix[0][2], _Azure_UpMatrix[1][2], _Azure_UpMatrix[2][2], _Azure_UpMatrix[3][2]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    r0.xyzw = float4((i.f_COLOR0.x + i.f_COLOR0.x), (i.f_COLOR0.y + i.f_COLOR0.y), (i.f_COLOR0.z + i.f_COLOR0.z), (i.f_COLOR0.w + i.f_COLOR0.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyzw = float4((r0.x * r1.x), (r0.y * r1.y), (r0.z * r1.z), (r0.w * r1.w));
    r2.w = saturate(r2.w);
    r3.xyz = float3((-(i.f_TEXCOORD3.x) + cb1[4].x), (-(i.f_TEXCOORD3.y) + cb1[4].y), (-(i.f_TEXCOORD3.z) + cb1[4].z));
    r0.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r1.w = rsqrt(r0.w);
    r3.xyz = float3((r1.w * r3.x), (r1.w * r3.y), (r1.w * r3.z));
    r1.w = ((-(r3.x) * cb0[12].x) + (-(r3.y) * cb0[12].y) + (-(r3.z) * cb0[12].z));
    r0.w = sqrt(r0.w);
    r3.w = (r0.w * cb1[5].w);
    r3.w = (r3.w * 4.0 + -1.0);
    r3.w = saturate((cb0[14].x * r3.w + 1.0));
    if (asuint(cb0[14].z) == 0u) {
        r4.x = ((-(r3.x) * -(r3.x)) + (-(r3.y) * -(r3.y)) + (-(r3.z) * -(r3.z)));
        r4.x = sqrt(r4.x);
        r4.x = saturate(((-1.0 * r4.x) + (1.0 * r4.x) + (-1.0 * r4.x)));
        r4.y = (-(r4.x) + 1.0);
        r4.y = sqrt(r4.y);
        r4.z = (r4.x * -0.018729299306869507 + 0.07426100224256516);
        r4.z = (r4.z * r4.x + -0.2121143937110901);
        r4.x = (r4.z * r4.x + 1.5707287788391113);
        r4.x = (r4.y * r4.x);
        r4.x = (r4.x * cb0[14].y);
        {
            float _s1, _c1; sincos(r4.x, _s1, _c1);
            r4.y = _c1;
        }
        r4.x = (r4.x * 180.0);
        r4.x = (r4.x / cb0[8].y);
        r4.x = (-(r4.x) + 93.88500213623047);
        r4.x = log2(r4.x);
        r4.x = (r4.x * -1.253000020980835);
        r4.x = exp2(r4.x);
        r4.x = (r4.x * 0.15000000596046448 + r4.y);
        r4.y = (cb0[3].w / r4.x);
        r4.x = (cb0[4].x / r4.x);
        r4.xzw = float3((r4.x * cb0[3].x), (r4.x * cb0[3].y), (r4.x * cb0[3].z));
        r4.xyz = float3((cb0[2].x * r4.y + r4.x), (cb0[2].y * r4.y + r4.z), (cb0[2].z * r4.y + r4.w));
        r4.xyz = float3((r4.x * -1.4426950216293335), (r4.y * -1.4426950216293335), (r4.z * -1.4426950216293335));
        r4.xyz = float3(exp2(r4.x), exp2(r4.y), exp2(r4.z));
        r4.w = max(cb0[12].y, 0.0);
        r4.w = min(r4.w, 0.5);
        r5.xyz = float3((-(r4.x) + 1.0), (-(r4.y) + 1.0), (-(r4.z) + 1.0));
        r6.xyz = float3((-(r4.x) + r5.x), (-(r4.y) + r5.y), (-(r4.z) + r5.z));
        r4.xyz = float3((r4.w * r6.x + r4.x), (r4.w * r6.y + r4.y), (r4.w * r6.z + r4.z));
        r4.w = (r1.w * r1.w);
        r4.w = (r4.w * 0.5 + 2.0);
        r5.w = (-(cb0[7].z) * r1.w + cb0[7].y);
        r5.w = log2(r5.w);
        r5.w = (r5.w * 1.5);
        r5.w = exp2(r5.w);
        r5.w = (cb0[7].x / r5.w);
        r6.x = (cb0[12].y * 500.0);
        r6.x = saturate((r6.x / abs(cb0[13].w)));
        r6.yzw = float3((cb0[2].x * cb0[7].w), (cb0[2].y * cb0[7].w), (cb0[2].z * cb0[7].w));
        r6.yzw = float3((r4.w * r6.y), (r4.w * r6.z), (r4.w * r6.w));
        r6.yzw = float3((r6.y * cb0[5].x), (r6.z * cb0[5].y), (r6.w * cb0[5].z));
        r7.xyz = float3((cb0[3].x * cb0[8].x), (cb0[3].y * cb0[8].x), (cb0[3].z * cb0[8].x));
        r7.xyz = float3((r5.w * r7.x), (r5.w * r7.y), (r5.w * r7.z));
        r7.xyz = float3((r7.x * cb0[6].x), (r7.y * cb0[6].y), (r7.z * cb0[6].z));
        r7.xyz = float3((r4.x * r7.x), (r4.y * r7.y), (r4.z * r7.z));
        r7.xyz = float3((r6.x * r7.x), (r6.x * r7.y), (r6.x * r7.z));
        r7.xyz = float3((r3.w * r7.x), (r3.w * r7.y), (r3.w * r7.z));
        r4.xyz = float3((r6.y * r4.x + r7.x), (r6.z * r4.y + r7.y), (r6.w * r4.z + r7.z));
        r7.xyz = float3((cb0[2].x + cb0[3].x), (cb0[2].y + cb0[3].y), (cb0[2].z + cb0[3].z));
        r4.xyz = float3((r4.x / r7.x), (r4.y / r7.y), (r4.z / r7.z));
        r4.xyz = float3((r4.x * cb0[4].y), (r4.y * cb0[4].y), (r4.z * cb0[4].y));
        r4.xyz = float3((r5.x * r4.x), (r5.y * r4.y), (r5.z * r4.z));
        r4.xyz = float3((r6.x * r4.x), (r6.x * r4.y), (r6.x * r4.z));
        r6.xyz = float3((r6.y / r7.x), (r6.z / r7.y), (r6.w / r7.z));
        r6.xyz = float3((r6.x * cb0[4].z), (r6.y * cb0[4].z), (r6.z * cb0[4].z));
        r5.xyz = float3((r5.x * r6.x), (r5.y * r6.y), (r5.z * r6.z));
    } else {
        r4.w = abs(r3.y);
        r5.w = (-(r4.w) + 1.0);
        r5.w = sqrt(r5.w);
        r6.x = (r4.w * -0.018729299306869507 + 0.07426100224256516);
        r6.x = (r6.x * r4.w + -0.2121143937110901);
        r4.w = (r6.x * r4.w + 1.5707287788391113);
        r4.w = (r5.w * r4.w);
        {
            float _s3, _c3; sincos(r4.w, _s3, _c3);
            r5.w = _c3;
        }
        r4.w = (r4.w * 180.0);
        r4.w = (r4.w / cb0[8].y);
        r4.w = (-(r4.w) + 93.88500213623047);
        r4.w = log2(r4.w);
        r4.w = (r4.w * -1.253000020980835);
        r4.w = exp2(r4.w);
        r4.w = (r4.w * 0.15000000596046448 + r5.w);
        r5.w = (cb0[3].w / r4.w);
        r4.w = (cb0[4].x / r4.w);
        r6.xyz = float3((r4.w * cb0[3].x), (r4.w * cb0[3].y), (r4.w * cb0[3].z));
        r6.xyz = float3((cb0[2].x * r5.w + r6.x), (cb0[2].y * r5.w + r6.y), (cb0[2].z * r5.w + r6.z));
        r6.xyz = float3((r6.x * -1.4426950216293335), (r6.y * -1.4426950216293335), (r6.z * -1.4426950216293335));
        r6.xyz = float3(exp2(r6.x), exp2(r6.y), exp2(r6.z));
        r4.w = (r1.w * r1.w);
        r4.w = (r4.w * 0.5 + 2.0);
        r1.w = (-(cb0[7].z) * r1.w + cb0[7].y);
        r1.w = log2(r1.w);
        r1.w = (r1.w * 1.5);
        r1.w = exp2(r1.w);
        r1.w = (cb0[7].x / r1.w);
        r5.w = (cb0[12].y * 500.0);
        r5.w = saturate((r5.w / abs(cb0[13].w)));
        r7.xyz = float3((cb0[2].x * cb0[7].w), (cb0[2].y * cb0[7].w), (cb0[2].z * cb0[7].w));
        r7.xyz = float3((r4.w * r7.x), (r4.w * r7.y), (r4.w * r7.z));
        r7.xyz = float3((r7.x * cb0[5].x), (r7.y * cb0[5].y), (r7.z * cb0[5].z));
        r8.xyz = float3((cb0[3].x * cb0[8].x), (cb0[3].y * cb0[8].x), (cb0[3].z * cb0[8].x));
        r8.xyz = float3((r1.w * r8.x), (r1.w * r8.y), (r1.w * r8.z));
        r8.xyz = float3((r8.x * cb0[6].x), (r8.y * cb0[6].y), (r8.z * cb0[6].z));
        r8.xyz = float3((r5.w * r8.x), (r5.w * r8.y), (r5.w * r8.z));
        r8.xyz = float3((r8.x * r3.w + r7.x), (r8.y * r3.w + r7.y), (r8.z * r3.w + r7.z));
        r9.xyz = float3((cb0[2].x + cb0[3].x), (cb0[2].y + cb0[3].y), (cb0[2].z + cb0[3].z));
        r8.xyz = float3((r8.x / r9.x), (r8.y / r9.y), (r8.z / r9.z));
        r8.xyz = float3((r8.x * cb0[4].y), (r8.y * cb0[4].y), (r8.z * cb0[4].y));
        r6.xyz = float3((-(r6.x) + 1.0), (-(r6.y) + 1.0), (-(r6.z) + 1.0));
        r8.xyz = float3((r6.x * r8.x), (r6.y * r8.y), (r6.z * r8.z));
        r4.xyz = float3((r5.w * r8.x), (r5.w * r8.y), (r5.w * r8.z));
        r7.xyz = float3((r7.x / r9.x), (r7.y / r9.y), (r7.z / r9.z));
        r7.xyz = float3((r7.x * cb0[4].z), (r7.y * cb0[4].z), (r7.z * cb0[4].z));
        r5.xyz = float3((r6.x * r7.x), (r6.y * r7.y), (r6.z * r7.z));
    }
    r1.w = (cb0[13].y * 500.0);
    r1.w = saturate((r1.w / abs(cb0[13].w)));
    r3.x = ((-(r3.x) * -(cb0[13].x)) + (-(r3.y) * -(cb0[13].y)) + (-(r3.z) * -(cb0[13].z)));
    r3.x = (r3.x + 1.0);
    r3.y = (r3.x * cb0[10].x + 1.0);
    r3.y = (1.0 / r3.y);
    r3.x = (r3.x * 200.0 + cb0[10].y);
    r3.x = (1.0 / r3.x);
    r6.xyz = float3((r3.x * cb0[11].x), (r3.x * cb0[11].y), (r3.x * cb0[11].z));
    r3.xyz = float3((r3.y * cb0[9].x + r6.x), (r3.y * cb0[9].y + r6.y), (r3.y * cb0[9].z + r6.z));
    r3.xyz = float3((r1.w * r3.x), (r1.w * r3.y), (r1.w * r3.z));
    r4.xyz = float3((r4.x + r5.x), (r4.y + r5.y), (r4.z + r5.z));
    r3.xyz = float3((r3.x * r3.w + r4.x), (r3.y * r3.w + r4.y), (r3.z * r3.w + r4.z));
    r3.xyz = float3((r3.x * -(cb0[4].w)), (r3.y * -(cb0[4].w)), (r3.z * -(cb0[4].w)));
    r3.xyz = float3((r3.x * 1.4426950216293335), (r3.y * 1.4426950216293335), (r3.z * 1.4426950216293335));
    r3.xyz = float3(exp2(r3.x), exp2(r3.y), exp2(r3.z));
    r3.xyz = float3((-(r3.x) + 1.0), (-(r3.y) + 1.0), (-(r3.z) + 1.0));
    r3.xyz = float3(max(r3.x, 0.0), max(r3.y, 0.0), max(r3.z, 0.0));
    r3.xyz = float3(log2(r3.x), log2(r3.y), log2(r3.z));
    r3.xyz = float3((r3.x * 2.200000047683716), (r3.y * 2.200000047683716), (r3.z * 2.200000047683716));
    r3.xyz = float3(exp2(r3.x), exp2(r3.y), exp2(r3.z));
    r1.w = (r0.w / cb0[14].w);
    r4.xy = float2((cb0[15].x + 1.25), (cb0[15].z + 1.25));
    r1.w = (r1.w + cb0[15].x);
    r4.xy = float2((1.0 / r4.x), (1.0 / r4.y));
    r1.w = saturate((r1.w * r4.x));
    r3.w = (r1.w * -2.0 + 3.0);
    r1.w = (r1.w * r1.w);
    r1.w = (r1.w * r3.w);
    r0.w = (r0.w / cb0[15].w);
    r0.w = (r0.w + cb0[15].z);
    r0.w = saturate((r4.y * r0.w));
    r3.w = (r0.w * -2.0 + 3.0);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * r3.w);
    r3.w = (i.f_TEXCOORD3.y * cb0[18].y);
    r3.w = (cb0[17].y * i.f_TEXCOORD3.x + r3.w);
    r3.w = (cb0[19].y * i.f_TEXCOORD3.z + r3.w);
    r3.w = (r3.w + -(cb0[16].x));
    r4.x = (cb0[16].x + cb0[16].y);
    r3.w = saturate((r3.w / r4.x));
    r3.w = (-(r3.w) + 1.0);
    r3.w = (r3.w * r3.w);
    r0.w = (r0.w * r3.w);
    r0.w = (r0.w * cb0[16].z);
    r0.w = saturate((r1.w * cb0[15].y + r0.w));
    r1.w = (-(r0.w) + 2.0);
    r3.w = (-(r2.w) + 1.0);
    r1.w = (r1.w * r3.w + r2.w);
    r0.w = (r0.w * r1.w);
    r0.xyz = float3((-(r0.x) * r1.x + r3.x), (-(r0.y) * r1.y + r3.y), (-(r0.z) * r1.z + r3.z));
    o0.xyz = float3((r0.w * r0.x + r2.x), (r0.w * r0.y + r2.y), (r0.w * r0.z + r2.z));
    o0.w = r2.w;
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
