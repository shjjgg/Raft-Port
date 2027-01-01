Shader "UltimateWater/Foam/Global"
{
    Properties
{
		_MainTex ("Texture", 2D) = "black" {}
		_FoamParameters ("Foam Parameters", Vector) = (0, 0, 0, 0)
	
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
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
};
float2 _MainTex_TexelSize;
float4 _SampleDir1;
float4 _FoamParameters;
float4 _FoamIntensity;
Texture2D _DisplacementMap0;
SamplerState sampler__DisplacementMap0;
Texture2D _DisplacementMap1;
SamplerState sampler__DisplacementMap1;
Texture2D _DisplacementMap2;
SamplerState sampler__DisplacementMap2;
Texture2D _DisplacementMap3;
SamplerState sampler__DisplacementMap3;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, 0.0, 0.0);
    cb0[5] = float4(_SampleDir1.x, _SampleDir1.y, _SampleDir1.z, _SampleDir1.w);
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
    o.f_TEXCOORD1.xy = float2((-(cb0[5].z) * 1.9999999949504854e-06 + v.a1.x), (-(cb0[5].w) * 1.9999999949504854e-06 + v.a1.y));
    r0.y = cb0[4].x;
    r0.xz = float2(0.0, 0.0);
    o.f_TEXCOORD1.zw = float2((r0.y + v.a1.x), (r0.x + v.a1.y));
    r0.w = -(cb0[4].x);
    o.f_TEXCOORD3.xyzw = float4((r0.x + v.a1.x), (r0.y + v.a1.y), (r0.w + v.a1.x), (r0.z + v.a1.y));
    o.f_TEXCOORD4.xy = float2((r0.z + v.a1.x), (r0.w + v.a1.y));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_FoamParameters.x, _FoamParameters.y, _FoamParameters.z, _FoamParameters.w);
    cb0[7] = float4(_FoamIntensity.x, _FoamIntensity.y, _FoamIntensity.z, _FoamIntensity.w);
    _smp = _DisplacementMap0.Sample(sampler__DisplacementMap0, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap0.Sample(sampler__DisplacementMap0, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xz = float2((-(r0.x) + r1.x), (-(r0.z) + r1.z));
    _smp = _DisplacementMap0.Sample(sampler__DisplacementMap0, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap0.Sample(sampler__DisplacementMap0, float2(i.f_TEXCOORD4.x, i.f_TEXCOORD4.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (-(r1.z) + r2.z);
    r0.xyz = float3((r0.x * cb0[7].x), (r0.y * cb0[7].x), (r0.z * cb0[7].x));
    r0.z = (r0.z * -0.699999988079071);
    r0.xy = float2((r0.x * -0.699999988079071 + 1.0), (r0.y * -0.699999988079071 + 1.0));
    r0.z = (r0.z * r0.z);
    r0.x = (r0.x * r0.y + -(r0.z));
    r0.x = (-(r0.x) + 0.9399999976158142);
    r0.x = max(r0.x, 0.0);
    _smp = _DisplacementMap1.Sample(sampler__DisplacementMap1, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap1.Sample(sampler__DisplacementMap1, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xz = float2((-(r1.x) + r2.x), (-(r1.z) + r2.z));
    _smp = _DisplacementMap1.Sample(sampler__DisplacementMap1, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap1.Sample(sampler__DisplacementMap1, float2(i.f_TEXCOORD4.x, i.f_TEXCOORD4.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (-(r2.z) + r3.z);
    r1.xyz = float3((r1.x * cb0[7].y), (r1.y * cb0[7].y), (r1.z * cb0[7].y));
    r1.z = (r1.z * -0.699999988079071);
    r1.xy = float2((r1.x * -0.699999988079071 + 1.0), (r1.y * -0.699999988079071 + 1.0));
    r1.z = (r1.z * r1.z);
    r1.x = (r1.x * r1.y + -(r1.z));
    r1.x = (-(r1.x) + 0.9399999976158142);
    r0.y = max(r1.x, 0.0);
    _smp = _DisplacementMap2.Sample(sampler__DisplacementMap2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap2.Sample(sampler__DisplacementMap2, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xz = float2((-(r1.x) + r2.x), (-(r1.z) + r2.z));
    _smp = _DisplacementMap2.Sample(sampler__DisplacementMap2, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap2.Sample(sampler__DisplacementMap2, float2(i.f_TEXCOORD4.x, i.f_TEXCOORD4.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (-(r2.z) + r3.z);
    r1.xyz = float3((r1.x * cb0[7].z), (r1.y * cb0[7].z), (r1.z * cb0[7].z));
    r1.z = (r1.z * -0.699999988079071);
    r1.xy = float2((r1.x * -0.699999988079071 + 1.0), (r1.y * -0.699999988079071 + 1.0));
    r1.z = (r1.z * r1.z);
    r1.x = (r1.x * r1.y + -(r1.z));
    r1.x = (-(r1.x) + 0.9399999976158142);
    r0.z = max(r1.x, 0.0);
    _smp = _DisplacementMap3.Sample(sampler__DisplacementMap3, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap3.Sample(sampler__DisplacementMap3, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xz = float2((-(r1.x) + r2.x), (-(r1.z) + r2.z));
    _smp = _DisplacementMap3.Sample(sampler__DisplacementMap3, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _DisplacementMap3.Sample(sampler__DisplacementMap3, float2(i.f_TEXCOORD4.x, i.f_TEXCOORD4.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (-(r2.z) + r3.z);
    r1.xyz = float3((r1.x * cb0[7].w), (r1.y * cb0[7].w), (r1.z * cb0[7].w));
    r1.z = (r1.z * -0.699999988079071);
    r1.xy = float2((r1.x * -0.699999988079071 + 1.0), (r1.y * -0.699999988079071 + 1.0));
    r1.z = (r1.z * r1.z);
    r1.x = (r1.x * r1.y + -(r1.z));
    r1.x = (-(r1.x) + 0.9399999976158142);
    r0.w = max(r1.x, 0.0);
    r1.x = (cb0[6].x * 6.0);
    r0.xyzw = float4((r0.x * r1.x), (r0.y * r1.x), (r0.z * r1.x), (r0.w * r1.x));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyzw = float4((r1.x * cb0[6].w + r0.x), (r1.y * cb0[6].w + r0.y), (r1.z * cb0[6].w + r0.z), (r1.w * cb0[6].w + r0.w));
    return o0;
}

            ENDCG
        }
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
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
};
float _WaterTileSizeInvSRT;
float4 _FoamParameters;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[10];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(_WaterTileSizeInvSRT, 0.0, 0.0, 0.0);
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
    r0.xy = float2((cb0[9].x * 0.0), (cb0[9].x * 0.20000000298023224));
    r1.y = (cb0[9].x * -0.20000000298023224 + 0.07500000298023224);
    r1.x = 0.003000000026077032;
    r0.xy = float2((r1.x * 0.07500000298023224 + r0.x), (r1.y * 0.003000000026077032 + r0.y));
    o.f_TEXCOORD1.xy = float2((r0.y + v.a1.x), (r0.x + v.a1.y));
    o.f_TEXCOORD1.zw = float2((-(r0.y) + v.a1.x), (-(r0.x) + v.a1.y));
    o.f_TEXCOORD3.xy = float2((r0.x + v.a1.x), (r0.y + v.a1.y));
    o.f_TEXCOORD3.zw = float2((-(r0.x) + v.a1.x), (-(r0.y) + v.a1.y));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 cb0[7];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_FoamParameters.x, _FoamParameters.y, _FoamParameters.z, _FoamParameters.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xy = float2((r0.x + -(r1.x)), (r0.z + -(r1.z)));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (r1.z + -(r2.z));
    r0.xyz = float3((r0.x * cb0[6].y), (r0.y * cb0[6].y), (r0.z * cb0[6].y));
    r0.w = abs(r0.y);
    r1.xyz = float3((r0.x + 1.0), (r0.w + 0.0), (r0.z + 1.0));
    o0.xyz = float3((r0.x + 0.25), (r0.w + 0.0), (r0.z + 0.25));
    r0.x = (r1.z * r1.x);
    r0.x = (r1.y * r1.y + -(r0.x));
    r0.x = (r0.x + 0.9399999976158142);
    o0.w = max(r0.x, 0.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
