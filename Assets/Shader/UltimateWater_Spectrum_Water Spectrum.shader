Shader "UltimateWater/Spectrum/Water Spectrum"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
		_TileSizeLookup ("", 2D) = "" {}
		_Gravity ("", Float) = 9.81
		_PlaneSizeInv ("", Float) = 0.01
		_TargetResolution ("", Vector) = (256,256,256,256)
		_LoopDuration ("", Float) = 10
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
};
float4 _MainTex_TexelSize;
float _RenderTime;
float _Gravity;
float2 _TargetResolution;
Texture2D _TileSizeLookup;
SamplerState sampler__TileSizeLookup;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.xy = float2((r0.x + r0.x), (r0.y + r0.y));
    o.f_TEXCOORD1.zw = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_RenderTime, _Gravity, _TargetResolution.x, _TargetResolution.y);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xy = float2((i.f_TEXCOORD1.x + 0.5), (i.f_TEXCOORD1.y + 0.5));
    r0.xy = float2(frac(r0.x), frac(r0.y));
    r0.xy = float2((r0.x + -0.5), (r0.y + -0.5));
    r0.zw = float2(asfloat((((i.f_TEXCOORD1.z) >= (0.5)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD1.w) >= (0.5)) ? 0xFFFFFFFFu : 0u)));
    r0.zw = float2(asfloat((asuint(r0.z) & asuint(1.0))), asfloat((asuint(r0.w) & asuint(1.0))));
    _smp = _TileSizeLookup.Sample(sampler__TileSizeLookup, float2(r0.z, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.zw = float2((r1.z * cb0[2].z), (r1.z * cb0[2].w));
    r1.xy = float2((r1.x + -(i.f_TEXCOORD1.z)), (r1.y + -(i.f_TEXCOORD1.w)));
    r1.xy = float2((r1.x + cb0[3].x), (r1.y + cb0[3].y));
    r0.xy = float2((r0.x * r1.z), (r0.y * r1.w));
    r0.xy = float2((r0.x * 6.2831854820251465), (r0.y * 6.2831854820251465));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.x = sqrt(r0.x);
    r0.x = (r0.x * cb0[2].y);
    r0.x = sqrt(r0.x);
    r0.x = (r0.x * cb0[2].x);
    {
        float _s0, _c0; sincos(r0.x, _s0, _c0);
        r0.x = _s0;
        r2.x = _c0;
    }
    r1.zw = float2((r1.x + r1.x), (r1.y + r1.y));
    r1.zw = float2(floor(r1.z), floor(r1.w));
    r0.yz = float2(asfloat((((r0.z) != (r1.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.w) != (r1.w)) ? 0xFFFFFFFFu : 0u)));
    r0.yz = float2(((asuint(r0.y) != 0u) ? i.f_TEXCOORD1.z : r1.x), ((asuint(r0.z) != 0u) ? i.f_TEXCOORD1.w : r1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.y, r0.z));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.yz = float2((r1.x + r3.x), (r1.y + r3.y));
    r1.xy = float2((-(r1.x) + r3.x), (-(r1.y) + r3.y));
    r0.z = (r0.x * r0.z);
    o0.x = (r0.y * r2.x + -(r0.z));
    r0.y = (r2.x * r1.y);
    o0.y = (r1.x * r0.x + r0.y);
    o0.zw = float2(0.0, 1.0);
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
};
float4 _MainTex_TexelSize;
float _RenderTime;
float _Gravity;
float2 _TargetResolution;
Texture2D _TileSizeLookup;
SamplerState sampler__TileSizeLookup;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.xy = float2((r0.x + r0.x), (r0.y + r0.y));
    o.f_TEXCOORD1.zw = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_RenderTime, _Gravity, _TargetResolution.x, _TargetResolution.y);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xy = float2(asfloat((((i.f_TEXCOORD1.z) >= (0.5)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD1.w) >= (0.5)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(asfloat((asuint(r0.x) & asuint(1.0))), asfloat((asuint(r0.y) & asuint(1.0))));
    _smp = _TileSizeLookup.Sample(sampler__TileSizeLookup, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((r1.x + -(i.f_TEXCOORD1.z)), (r1.y + -(i.f_TEXCOORD1.w)));
    r1.xy = float2((r1.z * cb0[2].z), (r1.z * cb0[2].w));
    r0.zw = float2((r0.z + cb0[3].x), (r0.w + cb0[3].y));
    r1.zw = float2((r0.z + r0.z), (r0.w + r0.w));
    r1.zw = float2(floor(r1.z), floor(r1.w));
    r0.xy = float2(asfloat((((r0.x) != (r1.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) != (r1.w)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(((asuint(r0.x) != 0u) ? i.f_TEXCOORD1.z : r0.z), ((asuint(r0.y) != 0u) ? i.f_TEXCOORD1.w : r0.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((-(r0.x) + r2.x), (-(r0.y) + r2.y));
    r0.xy = float2((r0.x + r2.x), (r0.y + r2.y));
    r1.zw = float2((i.f_TEXCOORD1.x + 0.5), (i.f_TEXCOORD1.y + 0.5));
    r1.zw = float2(frac(r1.z), frac(r1.w));
    r1.zw = float2((r1.z + -0.5), (r1.w + -0.5));
    r1.xy = float2((r1.z * r1.x), (r1.w * r1.y));
    r1.xy = float2((r1.x * 6.2831854820251465), (r1.y * 6.2831854820251465));
    r1.z = ((r1.x * r1.x) + (r1.y * r1.y));
    r1.z = sqrt(r1.z);
    r1.z = (r1.z * cb0[2].y);
    r1.z = sqrt(r1.z);
    r1.z = (r1.z * cb0[2].x);
    {
        float _s0, _c0; sincos(r1.z, _s0, _c0);
        r2.x = _s0;
        r3.x = _c0;
    }
    r0.w = (r0.w * r3.x);
    r0.z = (r0.z * r2.x + r0.w);
    o0.xz = float2((r1.x * -(r0.z)), (r1.y * -(r0.z)));
    r0.y = (r0.y * r2.x);
    r0.x = (r0.x * r3.x + -(r0.y));
    o0.yw = float2((r1.x * r0.x), (r1.y * r0.x));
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
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
    float4 s2 : SV_Target2;
};
float4 _MainTex_TexelSize;
float _RenderTime;
float _Gravity;
float2 _TargetResolution;
Texture2D _TileSizeLookup;
SamplerState sampler__TileSizeLookup;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.xy = float2((r0.x + r0.x), (r0.y + r0.y));
    o.f_TEXCOORD1.zw = float2(v.a1.x, v.a1.y);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_RenderTime, _Gravity, _TargetResolution.x, _TargetResolution.y);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xy = float2(asfloat((((i.f_TEXCOORD1.z) >= (0.5)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD1.w) >= (0.5)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(asfloat((asuint(r0.x) & asuint(1.0))), asfloat((asuint(r0.y) & asuint(1.0))));
    _smp = _TileSizeLookup.Sample(sampler__TileSizeLookup, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((r1.x + -(i.f_TEXCOORD1.z)), (r1.y + -(i.f_TEXCOORD1.w)));
    r1.xy = float2((r1.z * cb0[2].z), (r1.z * cb0[2].w));
    r0.zw = float2((r0.z + cb0[3].x), (r0.w + cb0[3].y));
    r1.zw = float2((r0.z + r0.z), (r0.w + r0.w));
    r1.zw = float2(floor(r1.z), floor(r1.w));
    r0.xy = float2(asfloat((((r0.x) != (r1.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) != (r1.w)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(((asuint(r0.x) != 0u) ? i.f_TEXCOORD1.z : r0.z), ((asuint(r0.y) != 0u) ? i.f_TEXCOORD1.w : r0.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((r0.x + r2.x), (r0.y + r2.y));
    r0.xy = float2((-(r0.x) + r2.x), (-(r0.y) + r2.y));
    r1.zw = float2((i.f_TEXCOORD1.x + 0.5), (i.f_TEXCOORD1.y + 0.5));
    r1.zw = float2(frac(r1.z), frac(r1.w));
    r1.zw = float2((r1.z + -0.5), (r1.w + -0.5));
    r1.xy = float2((r1.z * r1.x), (r1.w * r1.y));
    r1.xy = float2((r1.x * 6.2831854820251465), (r1.y * 6.2831854820251465));
    r1.z = ((r1.x * r1.x) + (r1.y * r1.y));
    r1.w = sqrt(r1.z);
    r1.z = rsqrt(r1.z);
    r2.xy = float2((r1.z * r1.x), (r1.z * r1.y));
    r1.z = (r1.w * cb0[2].y);
    r1.z = sqrt(r1.z);
    r1.z = (r1.z * cb0[2].x);
    {
        float _s0, _c0; sincos(r1.z, _s0, _c0);
        r3.x = _s0;
        r4.x = _c0;
    }
    r0.w = (r0.w * r3.x);
    r5.x = (r0.z * r4.x + -(r0.w));
    r0.y = (r0.y * r4.x);
    r5.y = (r0.x * r3.x + r0.y);
    o.s0.xy = float2(r5.x, r5.y);
    o.s0.zw = float2(1.0, 1.0);
    o.s1.xz = float2((r1.x * -(r5.y)), (r1.y * -(r5.y)));
    o.s1.yw = float2((r1.x * r5.x), (r1.y * r5.x));
    r0.xy = float2(frac(i.f_TEXCOORD1.x), frac(i.f_TEXCOORD1.y));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.x = sqrt(r0.x);
    r0.x = asfloat((((r0.x) < (0.00019999999494757503)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.x) != 0u) ? 0.7071070075035095 : r2.x), ((asuint(r0.x) != 0u) ? 0.7071070075035095 : r2.y));
    o.s2.xz = float2((r0.x * r5.y), (r0.y * r5.y));
    o.s2.yw = float2((r0.x * -(r5.x)), (r0.y * -(r5.x)));
    return o;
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
};
float4 _MainTex_TexelSize;
float2 _TargetResolution;
float2 _WindDirection;
float _Directionality;
Texture2D _TileSizeLookup;
SamplerState sampler__TileSizeLookup;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.xy = float2((r0.x + r0.x), (r0.y + r0.y));
    o.f_TEXCOORD1.zw = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, _TargetResolution.x, _TargetResolution.y);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, _WindDirection.x, _WindDirection.y);
    cb0[5] = float4(_Directionality, 0.0, 0.0, 0.0);
    r0.xy = float2(asfloat((((i.f_TEXCOORD1.z) >= (0.5)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD1.w) >= (0.5)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(asfloat((asuint(r0.x) & asuint(1.0))), asfloat((asuint(r0.y) & asuint(1.0))));
    _smp = _TileSizeLookup.Sample(sampler__TileSizeLookup, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xy = float2((r0.z * cb0[2].z), (r0.z * cb0[2].w));
    r0.zw = float2((i.f_TEXCOORD1.x + 0.5), (i.f_TEXCOORD1.y + 0.5));
    r0.zw = float2(frac(r0.z), frac(r0.w));
    r0.zw = float2((r0.z + -0.5), (r0.w + -0.5));
    r0.xy = float2((r0.z * r0.x), (r0.w * r0.y));
    r0.xy = float2((r0.x * 6.2831854820251465), (r0.y * 6.2831854820251465));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.z = rsqrt(r0.z);
    r0.xy = float2((r0.z * r0.x), (r0.z * r0.y));
    r0.zw = float2(frac(i.f_TEXCOORD1.x), frac(i.f_TEXCOORD1.y));
    r0.z = ((r0.z * r0.z) + (r0.w * r0.w));
    r0.z = sqrt(r0.z);
    r0.z = asfloat((((r0.z) < (0.00019999999494757503)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.z) != 0u) ? cb0[4].z : r0.x), ((asuint(r0.z) != 0u) ? cb0[4].w : r0.y));
    r0.x = ((cb0[4].z * r0.x) + (cb0[4].w * r0.y));
    r0.y = asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.x = ((r0.x * r0.x) + (r0.x * r0.x));
    r0.x = (r0.x + -1.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (r1.z * r0.x + 1.0);
    r0.x = sqrt(r0.x);
    r0.z = (r0.x * cb0[5].x);
    r0.x = ((asuint(r0.y) != 0u) ? r0.z : r0.x);
    o0.xy = float2((r0.x * r1.x), (r0.x * r1.y));
    o0.zw = float2(0.0, 1.0);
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
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
float _Weight;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb1[21];
    cb1[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb1[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb1[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb1[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb1[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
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
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_Weight, 0.0, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyzw = float4((r0.x * cb0[4].x), (r0.y * cb0[4].x), (r0.z * cb0[4].x), (r0.w * cb0[4].x));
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
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
};
float4 _MainTex_TexelSize;
float _RenderTime;
float _Gravity;
float2 _TargetResolution;
Texture2D _TileSizeLookup;
SamplerState sampler__TileSizeLookup;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.xy = float2((r0.x + r0.x), (r0.y + r0.y));
    o.f_TEXCOORD1.zw = float2(v.a1.x, v.a1.y);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_RenderTime, _Gravity, _TargetResolution.x, _TargetResolution.y);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    r0.xy = float2(asfloat((((i.f_TEXCOORD1.z) >= (0.5)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD1.w) >= (0.5)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(asfloat((asuint(r0.x) & asuint(1.0))), asfloat((asuint(r0.y) & asuint(1.0))));
    _smp = _TileSizeLookup.Sample(sampler__TileSizeLookup, float2(r0.x, r0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((r1.x + -(i.f_TEXCOORD1.z)), (r1.y + -(i.f_TEXCOORD1.w)));
    r1.xy = float2((r1.z * cb0[2].z), (r1.z * cb0[2].w));
    r0.zw = float2((r0.z + cb0[3].x), (r0.w + cb0[3].y));
    r1.zw = float2((r0.z + r0.z), (r0.w + r0.w));
    r1.zw = float2(floor(r1.z), floor(r1.w));
    r0.xy = float2(asfloat((((r0.x) != (r1.z)) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) != (r1.w)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(((asuint(r0.x) != 0u) ? i.f_TEXCOORD1.z : r0.z), ((asuint(r0.y) != 0u) ? i.f_TEXCOORD1.w : r0.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.zw = float2((r0.x + r2.x), (r0.y + r2.y));
    r0.xy = float2((-(r0.x) + r2.x), (-(r0.y) + r2.y));
    r1.zw = float2((i.f_TEXCOORD1.x + 0.5), (i.f_TEXCOORD1.y + 0.5));
    r1.zw = float2(frac(r1.z), frac(r1.w));
    r1.zw = float2((r1.z + -0.5), (r1.w + -0.5));
    r1.xy = float2((r1.z * r1.x), (r1.w * r1.y));
    r1.xy = float2((r1.x * 6.2831854820251465), (r1.y * 6.2831854820251465));
    r1.z = ((r1.x * r1.x) + (r1.y * r1.y));
    r1.w = sqrt(r1.z);
    r1.z = rsqrt(r1.z);
    r1.xy = float2((r1.z * r1.x), (r1.z * r1.y));
    r1.z = (r1.w * cb0[2].y);
    r1.z = sqrt(r1.z);
    r1.z = (r1.z * cb0[2].x);
    {
        float _s0, _c0; sincos(r1.z, _s0, _c0);
        r2.x = _s0;
        r3.x = _c0;
    }
    r0.w = (r0.w * r2.x);
    r4.x = (r0.z * r3.x + -(r0.w));
    r0.y = (r0.y * r3.x);
    r4.y = (r0.x * r2.x + r0.y);
    o.s0.xy = float2(r4.x, r4.y);
    o.s0.zw = float2(1.0, 1.0);
    r0.xy = float2(frac(i.f_TEXCOORD1.x), frac(i.f_TEXCOORD1.y));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.x = sqrt(r0.x);
    r0.x = asfloat((((r0.x) < (0.00019999999494757503)) ? 0xFFFFFFFFu : 0u));
    r0.xy = float2(((asuint(r0.x) != 0u) ? 0.7071070075035095 : r1.x), ((asuint(r0.x) != 0u) ? 0.7071070075035095 : r1.y));
    o.s1.xz = float2((r0.x * r4.y), (r0.y * r4.y));
    o.s1.yw = float2((r0.x * -(r4.x)), (r0.y * -(r4.x)));
    return o;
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
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4 _MainTex_TexelSize;
float _Gravity;
float2 _TargetResolution;
float _Weight;
float2 _WindDirection;
float _Directionality;
float3 _WeatherSystemOffset;
float2 _WeatherSystemRadius;
Texture2D _TileSizeLookup;
SamplerState sampler__TileSizeLookup;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.xy = float2((r0.x + r0.x), (r0.y + r0.y));
    o.f_TEXCOORD1.zw = float2(v.a1.x, v.a1.y);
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
    cb0[2] = float4(0.0, _Gravity, _TargetResolution.x, _TargetResolution.y);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_Weight, 0.0, _WindDirection.x, _WindDirection.y);
    cb0[5] = float4(_Directionality, _WeatherSystemOffset.x, _WeatherSystemOffset.y, _WeatherSystemOffset.z);
    cb0[6] = float4(_WeatherSystemRadius.x, _WeatherSystemRadius.y, 0.0, 0.0);
    r0.xy = float2(frac(i.f_TEXCOORD1.x), frac(i.f_TEXCOORD1.y));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.x = sqrt(r0.x);
    r0.x = asfloat((((r0.x) < (0.00019999999494757503)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.x) != 0u) {
        o0.xyzw = float4(0.0, 0.0, 0.0, 1.0);
        return o0;
    }
    r0.xy = float2(asfloat((((i.f_TEXCOORD1.z) >= (0.5)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD1.w) >= (0.5)) ? 0xFFFFFFFFu : 0u)));
    r0.xy = float2(asfloat((asuint(r0.x) & asuint(1.0))), asfloat((asuint(r0.y) & asuint(1.0))));
    _smp = _TileSizeLookup.Sample(sampler__TileSizeLookup, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xy = float2((i.f_TEXCOORD1.x + 0.5), (i.f_TEXCOORD1.y + 0.5));
    r0.xy = float2(frac(r0.x), frac(r0.y));
    r0.xy = float2((r0.x + -0.5), (r0.y + -0.5));
    r0.zw = float2((r0.z * cb0[2].z), (r0.z * cb0[2].w));
    r0.xy = float2((r0.x * r0.z), (r0.y * r0.w));
    r0.xy = float2((r0.x * 6.2831854820251465), (r0.y * 6.2831854820251465));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.w = rsqrt(r0.z);
    r0.xy = float2((r0.w * r0.x), (r0.w * r0.y));
    r1.xy = float2((r0.x * cb0[5].y), (r0.y * cb0[5].z));
    r1.xy = float2((r1.x * -2.0), (r1.y * -2.0));
    r0.w = (r1.y + r1.x);
    r1.x = ((cb0[5].y * cb0[5].y) + (cb0[5].z * cb0[5].z));
    r1.x = (r1.x + -(cb0[6].y));
    r1.x = (r1.x * 4.0);
    r1.x = (r0.w * r0.w + -(r1.x));
    r1.y = asfloat((((r1.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.y) != 0u) {
        o0.xyzw = float4(0.0, 0.0, 0.0, 1.0);
        return o0;
    }
    r1.x = sqrt(r1.x);
    r1.y = (-(r0.w) + r1.x);
    r0.w = (-(r0.w) + -(r1.x));
    r1.x = asfloat((((0.0) < (r1.y)) ? 0xFFFFFFFFu : 0u));
    r1.z = asfloat((((0.0) < (r0.w)) ? 0xFFFFFFFFu : 0u));
    r1.x = asfloat((asuint(r1.z) & asuint(r1.x)));
    if (asuint(r1.x) != 0u) {
        o0.xyzw = float4(0.0, 0.0, 0.0, 1.0);
        return o0;
    }
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = ((cb0[4].z * r0.x) + (cb0[4].w * r0.y));
    r1.z = ((r1.x * r1.x) + (r1.x * r1.x));
    r1.z = (r1.z + -1.0);
    r1.z = (r2.z * r1.z + 1.0);
    r1.z = sqrt(r1.z);
    r1.x = asfloat((((r1.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r1.w = (r1.z * cb0[5].x);
    r1.x = ((asuint(r1.x) != 0u) ? r1.w : r1.z);
    r1.z = (cb0[5].w * 4.545454430626705e-05);
    r1.z = log2(r1.z);
    r1.z = (r1.z * 0.4000000059604645);
    r1.z = exp2(r1.z);
    r1.z = (r1.z * 1.4426950216293335);
    r1.w = exp2(r1.z);
    r1.z = exp2(-(r1.z));
    r2.z = (-(r1.z) + r1.w);
    r1.z = (r1.z + r1.w);
    r1.z = (1.0 / r1.z);
    r1.z = (r1.z * r2.z);
    r1.z = log2(r1.z);
    r1.z = (r1.z * -0.75);
    r1.z = exp2(r1.z);
    r1.z = (r1.z * 0.06000000238418579);
    r1.z = (r1.z * r1.z);
    r1.z = (r1.z * cb0[2].y);
    r0.z = sqrt(r0.z);
    r1.y = (r1.y * 0.5);
    r0.w = (r0.w * 0.5);
    r2.zw = float2((r0.w * r0.x), (r0.w * r0.y));
    r0.xy = float2((r0.x * r1.y + -(r2.z)), (r0.y * r1.y + -(r2.w)));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.x = sqrt(r0.x);
    r0.x = (r0.x / cb0[6].x);
    r0.y = min(-(r0.w), -(r1.y));
    r0.w = (r0.w * r1.y);
    r0.w = asfloat((((0.0) >= (r0.w)) ? 0xFFFFFFFFu : 0u));
    r0.y = (r0.y * -9.999999974752427e-07);
    r0.y = ((asuint(r0.w) != 0u) ? -0.0 : r0.y);
    r0.z = (r0.z / r1.z);
    r0.z = (r0.z * r0.z);
    r0.y = (r0.z * r0.y);
    r0.y = (r0.y * 1.4426950216293335);
    r0.y = exp2(r0.y);
    r0.zw = float2((r1.x * r2.x), (r1.x * r2.y));
    r0.xz = float2((r0.x * r0.z), (r0.x * r0.w));
    r0.xy = float2((r0.y * r0.x), (r0.y * r0.z));
    o0.xy = float2((r0.x * cb0[4].x), (r0.y * cb0[4].x));
    o0.zw = float2(0.0, 1.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
