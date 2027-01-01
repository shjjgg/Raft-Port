Shader "Shader Forge/ParticleShader"
{
    Properties
{
		_MainTex ("MainTex", 2D) = "white" {}
		_TintColor ("Color", Vector) = (1,1,1,1)
		_Softness ("Softness", Range(0, 1)) = 0
		_LightOpacityPower ("LightOpacityPower", Range(1, 10)) = 1
		_OpacityClamp ("OpacityClamp", Range(0, 0.2)) = 0
		_OpacityMultiply ("OpacityMultiply", Range(1, 10)) = 1
		_Fresnel_Exp ("Fresnel_Exp", Float) = 2
		[MaterialToggle] _Fresnel ("Fresnel", Float) = 0
		[HideInInspector] _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.5
	
    }
    SubShader
    {
        Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
        LOD 200
        Pass
        {
			Tags { "LightMode" = "ForwardBase" }
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend SrcAlpha OneMinusSrcAlpha
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
    float4 a3 : COLOR0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_COLOR0 : COLOR0;
    float4 f_TEXCOORD3 : TEXCOORD3;
};
float4 _LightColor0;
float4 _MainTex_ST;
float4 _TintColor;
float _Softness;
float _LightOpacityPower;
float _OpacityClamp;
float _OpacityMultiply;
float _Fresnel_Exp;
float _Fresnel;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[6];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb1[7];
    cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb1[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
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
    o.f_TEXCOORD1.xyzw = float4((cb1[3].x * v.a0.w + r0.x), (cb1[3].y * v.a0.w + r0.y), (cb1[3].z * v.a0.w + r0.z), (cb1[3].w * v.a0.w + r0.w));
    r0.xyzw = float4((r1.y * cb2[18].x), (r1.y * cb2[18].y), (r1.y * cb2[18].z), (r1.y * cb2[18].w));
    r0.xyzw = float4((cb2[17].x * r1.x + r0.x), (cb2[17].y * r1.x + r0.y), (cb2[17].z * r1.x + r0.z), (cb2[17].w * r1.x + r0.w));
    r0.xyzw = float4((cb2[19].x * r1.z + r0.x), (cb2[19].y * r1.z + r0.y), (cb2[19].z * r1.z + r0.z), (cb2[19].w * r1.z + r0.w));
    r0.xyzw = float4((cb2[20].x * r1.w + r0.x), (cb2[20].y * r1.w + r0.y), (cb2[20].z * r1.w + r0.z), (cb2[20].w * r1.w + r0.w));
    o.f_SV_Position.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    o.f_TEXCOORD0.xy = float2(v.a2.x, v.a2.y);
    r2.x = ((v.a1.x * cb1[4].x) + (v.a1.y * cb1[4].y) + (v.a1.z * cb1[4].z));
    r2.y = ((v.a1.x * cb1[5].x) + (v.a1.y * cb1[5].y) + (v.a1.z * cb1[5].z));
    r2.z = ((v.a1.x * cb1[6].x) + (v.a1.y * cb1[6].y) + (v.a1.z * cb1[6].z));
    r0.z = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.z = rsqrt(r0.z);
    o.f_TEXCOORD2.xyz = float3((r0.z * r2.x), (r0.z * r2.y), (r0.z * r2.z));
    o.f_COLOR0.xyzw = float4(v.a3.x, v.a3.y, v.a3.z, v.a3.w);
    r0.z = (r1.y * cb2[10].z);
    r0.z = (cb2[9].z * r1.x + r0.z);
    r0.z = (cb2[11].z * r1.z + r0.z);
    r0.z = (cb2[12].z * r1.w + r0.z);
    o.f_TEXCOORD3.z = -(r0.z);
    r0.y = (r0.y * cb0[5].x);
    r1.xzw = float3((r0.x * 0.5), (r0.w * 0.5), (r0.y * 0.5));
    o.f_TEXCOORD3.w = r0.w;
    o.f_TEXCOORD3.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 cb0[7];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[3] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    cb0[4] = float4(_TintColor.x, _TintColor.y, _TintColor.z, _TintColor.w);
    cb0[5] = float4(_Softness, _LightOpacityPower, _OpacityClamp, _OpacityMultiply);
    cb0[6] = float4(_Fresnel_Exp, _Fresnel, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    r0.xyz = float3((-(i.f_TEXCOORD1.x) + cb1[4].x), (-(i.f_TEXCOORD1.y) + cb1[4].y), (-(i.f_TEXCOORD1.z) + cb1[4].z));
    r0.w = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.w = rsqrt(r0.w);
    r0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    r0.w = ((i.f_TEXCOORD2.x * i.f_TEXCOORD2.x) + (i.f_TEXCOORD2.y * i.f_TEXCOORD2.y) + (i.f_TEXCOORD2.z * i.f_TEXCOORD2.z));
    r0.w = rsqrt(r0.w);
    r1.xyz = float3((r0.w * i.f_TEXCOORD2.x), (r0.w * i.f_TEXCOORD2.y), (r0.w * i.f_TEXCOORD2.z));
    r0.x = ((r1.x * r0.x) + (r1.y * r0.y) + (r1.z * r0.z));
    r0.x = max(r0.x, 0.0);
    r0.x = (-(r0.x) + 1.0);
    r0.x = log2(r0.x);
    r0.x = (r0.x * cb0[6].x);
    r0.x = exp2(r0.x);
    r0.y = (cb0[2].y + cb0[2].x);
    r0.y = (r0.y + cb0[2].z);
    r0.y = (r0.y * 0.3333333432674408);
    r0.y = log2(r0.y);
    r0.y = (r0.y * cb0[5].y);
    r0.y = exp2(r0.y);
    r0.y = max(r0.y, cb0[5].z);
    r0.y = min(r0.y, 1.0);
    r0.zw = float2((i.f_TEXCOORD3.x / i.f_TEXCOORD3.w), (i.f_TEXCOORD3.y / i.f_TEXCOORD3.w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.z, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (cb1[7].z * r1.x + cb1[7].w);
    r0.z = (1.0 / r0.z);
    r0.z = (r0.z + -(cb1[5].y));
    r0.w = (i.f_TEXCOORD3.z + -(cb1[5].y));
    r0.zw = float2(max(r0.z, 0.0), max(r0.w, 0.0));
    r0.z = (-(r0.w) + r0.z);
    r0.z = saturate((r0.z / cb0[5].x));
    r1.xy = float2((i.f_TEXCOORD0.x * cb0[3].x + cb0[3].z), (i.f_TEXCOORD0.y * cb0[3].y + cb0[3].w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyzw = float4((r1.x * i.f_COLOR0.x), (r1.y * i.f_COLOR0.y), (r1.z * i.f_COLOR0.z), (r1.w * i.f_COLOR0.w));
    r0.w = (r1.w * cb0[4].w);
    o0.xyz = float3((r1.x * cb0[4].x), (r1.y * cb0[4].y), (r1.z * cb0[4].z));
    r0.z = (r0.z * r0.w);
    r0.y = (r0.y * r0.z);
    r0.y = (r0.y * cb0[5].w);
    r0.x = (r0.y * r0.x + -(r0.y));
    o0.w = saturate((cb0[6].y * r0.x + r0.y));
    return o0;
}

            ENDCG
        }
        Pass
        {
			Tags { "LightMode" = "ForwardAdd" }
			Cull Back
			ZWrite Off
			ZTest LEqual
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : TEXCOORD0;
    float4 a3 : COLOR0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_COLOR0 : COLOR0;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
};
float4x4 unity_WorldToLight;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(unity_WorldToLight[0][0], unity_WorldToLight[1][0], unity_WorldToLight[2][0], unity_WorldToLight[3][0]);
    cb0[3] = float4(unity_WorldToLight[0][1], unity_WorldToLight[1][1], unity_WorldToLight[2][1], unity_WorldToLight[3][1]);
    cb0[4] = float4(unity_WorldToLight[0][2], unity_WorldToLight[1][2], unity_WorldToLight[2][2], unity_WorldToLight[3][2]);
    cb0[5] = float4(unity_WorldToLight[0][3], unity_WorldToLight[1][3], unity_WorldToLight[2][3], unity_WorldToLight[3][3]);
    float4 cb1[6];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    float4 cb2[7];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    cb2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
    cb2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
    cb2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
    float4 cb3[21];
    cb3[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb3[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb3[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb3[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb3[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb3[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb3[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb3[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb3[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb3[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb3[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb3[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb3[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    r0.xyzw = float4((v.a0.y * cb2[1].x), (v.a0.y * cb2[1].y), (v.a0.y * cb2[1].z), (v.a0.y * cb2[1].w));
    r0.xyzw = float4((cb2[0].x * v.a0.x + r0.x), (cb2[0].y * v.a0.x + r0.y), (cb2[0].z * v.a0.x + r0.z), (cb2[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb2[2].x * v.a0.z + r0.x), (cb2[2].y * v.a0.z + r0.y), (cb2[2].z * v.a0.z + r0.z), (cb2[2].w * v.a0.z + r0.w));
    r1.xyzw = float4((r0.x + cb2[3].x), (r0.y + cb2[3].y), (r0.z + cb2[3].z), (r0.w + cb2[3].w));
    r0.xyzw = float4((cb2[3].x * v.a0.w + r0.x), (cb2[3].y * v.a0.w + r0.y), (cb2[3].z * v.a0.w + r0.z), (cb2[3].w * v.a0.w + r0.w));
    r2.xyzw = float4((r1.y * cb3[18].x), (r1.y * cb3[18].y), (r1.y * cb3[18].z), (r1.y * cb3[18].w));
    r2.xyzw = float4((cb3[17].x * r1.x + r2.x), (cb3[17].y * r1.x + r2.y), (cb3[17].z * r1.x + r2.z), (cb3[17].w * r1.x + r2.w));
    r2.xyzw = float4((cb3[19].x * r1.z + r2.x), (cb3[19].y * r1.z + r2.y), (cb3[19].z * r1.z + r2.z), (cb3[19].w * r1.z + r2.w));
    r2.xyzw = float4((cb3[20].x * r1.w + r2.x), (cb3[20].y * r1.w + r2.y), (cb3[20].z * r1.w + r2.z), (cb3[20].w * r1.w + r2.w));
    o.f_SV_Position.xyzw = float4(r2.x, r2.y, r2.z, r2.w);
    o.f_TEXCOORD0.xy = float2(v.a2.x, v.a2.y);
    o.f_TEXCOORD1.xyzw = float4(r0.x, r0.y, r0.z, r0.w);
    r3.x = ((v.a1.x * cb2[4].x) + (v.a1.y * cb2[4].y) + (v.a1.z * cb2[4].z));
    r3.y = ((v.a1.x * cb2[5].x) + (v.a1.y * cb2[5].y) + (v.a1.z * cb2[5].z));
    r3.z = ((v.a1.x * cb2[6].x) + (v.a1.y * cb2[6].y) + (v.a1.z * cb2[6].z));
    r2.z = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
    r2.z = rsqrt(r2.z);
    o.f_TEXCOORD2.xyz = float3((r2.z * r3.x), (r2.z * r3.y), (r2.z * r3.z));
    o.f_COLOR0.xyzw = float4(v.a3.x, v.a3.y, v.a3.z, v.a3.w);
    r1.y = (r1.y * cb3[10].z);
    r1.x = (cb3[9].z * r1.x + r1.y);
    r1.x = (cb3[11].z * r1.z + r1.x);
    r1.x = (cb3[12].z * r1.w + r1.x);
    o.f_TEXCOORD3.z = -(r1.x);
    r1.x = (r2.y * cb1[5].x);
    r1.w = (r1.x * 0.5);
    r1.xz = float2((r2.x * 0.5), (r2.w * 0.5));
    o.f_TEXCOORD3.w = r2.w;
    o.f_TEXCOORD3.xy = float2((r1.z + r1.x), (r1.z + r1.w));
    r1.xyz = float3((r0.y * cb0[3].x), (r0.y * cb0[3].y), (r0.y * cb0[3].z));
    r1.xyz = float3((cb0[2].x * r0.x + r1.x), (cb0[2].y * r0.x + r1.y), (cb0[2].z * r0.x + r1.z));
    r0.xyz = float3((cb0[4].x * r0.z + r1.x), (cb0[4].y * r0.z + r1.y), (cb0[4].z * r0.z + r1.z));
    o.f_TEXCOORD4.xyz = float3((cb0[5].x * r0.w + r0.x), (cb0[5].y * r0.w + r0.y), (cb0[5].z * r0.w + r0.z));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
