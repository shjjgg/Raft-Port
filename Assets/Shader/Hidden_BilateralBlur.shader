Shader "Hidden/BilateralBlur"
{
    Properties
{
        _MainTex("Texture", any) = "" {}
	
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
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
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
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
    float4 cb0[8];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-5, 0));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-6, 0));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-7, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-7, 0));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb0[7].z * r4.x + cb0[7].w);
    r0.w = (1.0 / r0.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (cb0[7].z * r4.x + cb0[7].w);
    r1.w = (1.0 / r1.w);
    r0.w = (-(r0.w) + r1.w);
    r0.w = (abs(r0.w) * 0.5);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * -1.4426950216293335);
    r0.w = exp2(r0.w);
    r3.w = (r0.w * 0.027753770351409912);
    r0.w = (r0.w * 0.027753770351409912 + 0.08548763394355774);
    r3.xyz = float3((r3.x * r3.w), (r3.y * r3.w), (r3.z * r3.w));
    r2.xyz = float3((r2.x * 0.08548763394355774 + r3.x), (r2.y * 0.08548763394355774 + r3.y), (r2.z * 0.08548763394355774 + r3.z));
    o0.w = r2.w;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-6, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.w = (cb0[7].z * r3.x + cb0[7].w);
    r2.w = (1.0 / r2.w);
    r2.w = (r1.w + -(r2.w));
    r2.w = (abs(r2.w) * 0.5);
    r2.w = (r2.w * r2.w);
    r2.w = (r2.w * -1.4426950216293335);
    r2.w = exp2(r2.w);
    r3.x = (r2.w * 0.03740637004375458);
    r0.w = (r2.w * 0.03740637004375458 + r0.w);
    r1.xyz = float3((r3.x * r1.x + r2.x), (r3.x * r1.y + r2.y), (r3.x * r1.z + r2.z));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-5, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = (cb0[7].z * r2.x + cb0[7].w);
    r2.x = (1.0 / r2.x);
    r2.x = (r1.w + -(r2.x));
    r2.x = (abs(r2.x) * 0.5);
    r2.x = (r2.x * r2.x);
    r2.x = (r2.x * -1.4426950216293335);
    r2.x = exp2(r2.x);
    r2.y = (r2.x * 0.04815341904759407);
    r0.w = (r2.x * 0.04815341904759407 + r0.w);
    r0.xyz = float3((r2.y * r0.x + r1.x), (r2.y * r0.y + r1.y), (r2.y * r0.z + r1.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-4, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-4, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.05920611321926117);
    r0.w = (r1.x * 0.05920611321926117 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-3, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-3, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.06952866166830063);
    r0.w = (r1.x * 0.06952866166830063 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-2, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-2, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07798644155263901);
    r0.w = (r1.x * 0.07798644155263901 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-1, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-1, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.08354726433753967);
    r0.w = (r1.x * 0.08354726433753967 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(1, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(1, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.08354726433753967);
    r0.w = (r1.x * 0.08354726433753967 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(2, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(2, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07798644155263901);
    r0.w = (r1.x * 0.07798644155263901 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(3, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(3, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.06952866166830063);
    r0.w = (r1.x * 0.06952866166830063 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(4, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(4, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.05920611321926117);
    r0.w = (r1.x * 0.05920611321926117 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(5, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(5, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.04815341904759407);
    r0.w = (r1.x * 0.04815341904759407 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(6, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(6, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.03740637004375458);
    r0.w = (r1.x * 0.03740637004375458 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(7, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(7, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.027753770351409912);
    r0.w = (r1.x * 0.027753770351409912 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    o0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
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
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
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
    float4 cb0[8];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -5));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -6));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -7));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -7));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb0[7].z * r4.x + cb0[7].w);
    r0.w = (1.0 / r0.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (cb0[7].z * r4.x + cb0[7].w);
    r1.w = (1.0 / r1.w);
    r0.w = (-(r0.w) + r1.w);
    r0.w = (abs(r0.w) * 0.5);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * -1.4426950216293335);
    r0.w = exp2(r0.w);
    r3.w = (r0.w * 0.027753770351409912);
    r0.w = (r0.w * 0.027753770351409912 + 0.08548763394355774);
    r3.xyz = float3((r3.x * r3.w), (r3.y * r3.w), (r3.z * r3.w));
    r2.xyz = float3((r2.x * 0.08548763394355774 + r3.x), (r2.y * 0.08548763394355774 + r3.y), (r2.z * 0.08548763394355774 + r3.z));
    o0.w = r2.w;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -6));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.w = (cb0[7].z * r3.x + cb0[7].w);
    r2.w = (1.0 / r2.w);
    r2.w = (r1.w + -(r2.w));
    r2.w = (abs(r2.w) * 0.5);
    r2.w = (r2.w * r2.w);
    r2.w = (r2.w * -1.4426950216293335);
    r2.w = exp2(r2.w);
    r3.x = (r2.w * 0.03740637004375458);
    r0.w = (r2.w * 0.03740637004375458 + r0.w);
    r1.xyz = float3((r3.x * r1.x + r2.x), (r3.x * r1.y + r2.y), (r3.x * r1.z + r2.z));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -5));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = (cb0[7].z * r2.x + cb0[7].w);
    r2.x = (1.0 / r2.x);
    r2.x = (r1.w + -(r2.x));
    r2.x = (abs(r2.x) * 0.5);
    r2.x = (r2.x * r2.x);
    r2.x = (r2.x * -1.4426950216293335);
    r2.x = exp2(r2.x);
    r2.y = (r2.x * 0.04815341904759407);
    r0.w = (r2.x * 0.04815341904759407 + r0.w);
    r0.xyz = float3((r2.y * r0.x + r1.x), (r2.y * r0.y + r1.y), (r2.y * r0.z + r1.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -4));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -4));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.05920611321926117);
    r0.w = (r1.x * 0.05920611321926117 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -3));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -3));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.06952866166830063);
    r0.w = (r1.x * 0.06952866166830063 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -2));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -2));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07798644155263901);
    r0.w = (r1.x * 0.07798644155263901 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -1));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -1));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.08354726433753967);
    r0.w = (r1.x * 0.08354726433753967 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 1));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 1));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.08354726433753967);
    r0.w = (r1.x * 0.08354726433753967 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 2));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 2));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07798644155263901);
    r0.w = (r1.x * 0.07798644155263901 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 3));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 3));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.06952866166830063);
    r0.w = (r1.x * 0.06952866166830063 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 4));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 4));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.05920611321926117);
    r0.w = (r1.x * 0.05920611321926117 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 5));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 5));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.04815341904759407);
    r0.w = (r1.x * 0.04815341904759407 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 6));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 6));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.03740637004375458);
    r0.w = (r1.x * 0.03740637004375458 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 7));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 7));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.027753770351409912);
    r0.w = (r1.x * 0.027753770351409912 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    o0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _HalfResDepthBuffer;
SamplerState sampler__HalfResDepthBuffer;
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
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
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
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-4, 0));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-5, 0));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-5, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb0[7].z * r2.x + cb0[7].w);
    r0.w = (1.0 / r0.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (cb0[7].z * r2.x + cb0[7].w);
    r1.w = (1.0 / r1.w);
    r0.w = (-(r0.w) + r1.w);
    r0.w = (abs(r0.w) * 0.5);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * -1.4426950216293335);
    r0.w = exp2(r0.w);
    r2.x = (r0.w * 0.038855280727148056);
    r0.w = (r0.w * 0.038855280727148056 + 0.1196826919913292);
    r1.xyz = float3((r1.x * r2.x), (r1.y * r2.x), (r1.z * r2.x));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r2.x * 0.1196826919913292 + r1.x), (r2.y * 0.1196826919913292 + r1.y), (r2.z * 0.1196826919913292 + r1.z));
    o0.w = r2.w;
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-4, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = (cb0[7].z * r2.x + cb0[7].w);
    r2.x = (1.0 / r2.x);
    r2.x = (r1.w + -(r2.x));
    r2.x = (abs(r2.x) * 0.5);
    r2.x = (r2.x * r2.x);
    r2.x = (r2.x * -1.4426950216293335);
    r2.x = exp2(r2.x);
    r2.y = (r2.x * 0.058255814015865326);
    r0.w = (r2.x * 0.058255814015865326 + r0.w);
    r0.xyz = float3((r2.y * r0.x + r1.x), (r2.y * r0.y + r1.y), (r2.y * r0.z + r1.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-3, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-3, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07982558012008667);
    r0.w = (r1.x * 0.07982558012008667 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-2, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-2, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09996739029884338);
    r0.w = (r1.x * 0.09996739029884338 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-1, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-1, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.11441635340452194);
    r0.w = (r1.x * 0.11441635340452194 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(1, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(1, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.11441635340452194);
    r0.w = (r1.x * 0.11441635340452194 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(2, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(2, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09996739029884338);
    r0.w = (r1.x * 0.09996739029884338 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(3, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(3, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07982558012008667);
    r0.w = (r1.x * 0.07982558012008667 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(4, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(4, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.058255814015865326);
    r0.w = (r1.x * 0.058255814015865326 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(5, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(5, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.038855280727148056);
    r0.w = (r1.x * 0.038855280727148056 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    o0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _HalfResDepthBuffer;
SamplerState sampler__HalfResDepthBuffer;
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
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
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
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -4));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -5));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -5));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb0[7].z * r2.x + cb0[7].w);
    r0.w = (1.0 / r0.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (cb0[7].z * r2.x + cb0[7].w);
    r1.w = (1.0 / r1.w);
    r0.w = (-(r0.w) + r1.w);
    r0.w = (abs(r0.w) * 0.5);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * -1.4426950216293335);
    r0.w = exp2(r0.w);
    r2.x = (r0.w * 0.038855280727148056);
    r0.w = (r0.w * 0.038855280727148056 + 0.1196826919913292);
    r1.xyz = float3((r1.x * r2.x), (r1.y * r2.x), (r1.z * r2.x));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r2.x * 0.1196826919913292 + r1.x), (r2.y * 0.1196826919913292 + r1.y), (r2.z * 0.1196826919913292 + r1.z));
    o0.w = r2.w;
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -4));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = (cb0[7].z * r2.x + cb0[7].w);
    r2.x = (1.0 / r2.x);
    r2.x = (r1.w + -(r2.x));
    r2.x = (abs(r2.x) * 0.5);
    r2.x = (r2.x * r2.x);
    r2.x = (r2.x * -1.4426950216293335);
    r2.x = exp2(r2.x);
    r2.y = (r2.x * 0.058255814015865326);
    r0.w = (r2.x * 0.058255814015865326 + r0.w);
    r0.xyz = float3((r2.y * r0.x + r1.x), (r2.y * r0.y + r1.y), (r2.y * r0.z + r1.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -3));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -3));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07982558012008667);
    r0.w = (r1.x * 0.07982558012008667 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -2));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -2));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09996739029884338);
    r0.w = (r1.x * 0.09996739029884338 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -1));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -1));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.11441635340452194);
    r0.w = (r1.x * 0.11441635340452194 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 1));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 1));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.11441635340452194);
    r0.w = (r1.x * 0.11441635340452194 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 2));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 2));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09996739029884338);
    r0.w = (r1.x * 0.09996739029884338 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 3));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 3));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07982558012008667);
    r0.w = (r1.x * 0.07982558012008667 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 4));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 4));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.058255814015865326);
    r0.w = (r1.x * 0.058255814015865326 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 5));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 5));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.038855280727148056);
    r0.w = (r1.x * 0.038855280727148056 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    o0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_SV_Position : SV_Position;
};
float4 _CameraDepthTexture_TexelSize;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_CameraDepthTexture_TexelSize.x, _CameraDepthTexture_TexelSize.y, _CameraDepthTexture_TexelSize.z, _CameraDepthTexture_TexelSize.w);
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
    r0.xz = float2(cb0[2].x, cb0[2].y);
    r1.xy = float2((-(cb0[2].x) * 0.5 + v.a1.x), (-(cb0[2].y) * 0.5 + v.a1.y));
    r1.w = (r0.z + r1.y);
    o.f_TEXCOORD1.xyzw = float4(r1.x, r1.y, r1.x, r1.w);
    r0.y = 0.0;
    o.f_TEXCOORD3.xy = float2((r0.x + r1.x), (r0.y + r1.y));
    o.f_TEXCOORD3.zw = float2((r1.x + cb0[2].x), (r1.y + cb0[2].y));
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    r0.xyzw = float4((i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y), (i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y));
    r0.xyzw = float4(asfloat((((r0.x) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.w) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)));
    r0.xyzw = float4(((asuint(r0.x) != 0u) ? 2.0 : -2.0), ((asuint(r0.y) != 0u) ? 2.0 : -2.0), ((asuint(r0.z) != 0u) ? 0.5 : -0.5), ((asuint(r0.w) != 0u) ? 0.5 : -0.5));
    r0.zw = float2((r0.z * i.f_SV_Position.x), (r0.w * i.f_SV_Position.y));
    r0.zw = float2(frac(r0.z), frac(r0.w));
    r0.xy = float2((r0.z * r0.x), (r0.w * r0.y));
    r0.xy = float2(asfloat((int)(r0.x)), asfloat((int)(r0.y)));
    r0.x = asfloat((asuint(r0.y) + asuint(r0.x)));
    r0.x = asfloat((((asint(r0.x)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = min(r1.x, r2.x);
    r0.z = max(r1.x, r2.x);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = min(r1.x, r2.x);
    r1.x = max(r1.x, r2.x);
    r0.z = max(r0.z, r1.x);
    r0.y = min(r0.w, r0.y);
    o0.x = ((asuint(r0.x) != 0u) ? r0.y : r0.z);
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_SV_Position : SV_Position;
};
float4 _HalfResDepthBuffer_TexelSize;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _HalfResDepthBuffer;
SamplerState sampler__HalfResDepthBuffer;
Texture2D _HalfResColor;
SamplerState sampler__HalfResColor;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_HalfResDepthBuffer_TexelSize.x, _HalfResDepthBuffer_TexelSize.y, _HalfResDepthBuffer_TexelSize.z, _HalfResDepthBuffer_TexelSize.w);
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
    o.f_TEXCOORD1.xy = float2(v.a1.x, v.a1.y);
    r0.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.zw = float2(r0.x, r0.y);
    r0.z = cb0[3].x;
    r0.w = 0.0;
    o.f_TEXCOORD3.zw = float2((r0.z + r0.x), (r0.w + r0.y));
    r1.x = 0.0;
    r1.y = cb0[3].y;
    o.f_TEXCOORD3.xy = float2((r0.x + r1.x), (r0.y + r1.y));
    o.f_TEXCOORD4.xy = float2((r0.x + cb0[3].x), (r0.y + cb0[3].y));
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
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
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[7].z * r0.x + cb0[7].w);
    r0.x = (1.0 / r0.x);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r1.x + cb0[7].w);
    r1.x = (1.0 / r0.y);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r2.x + cb0[7].w);
    r1.y = (1.0 / r0.y);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r2.x + cb0[7].w);
    r1.z = (1.0 / r0.y);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD4.x, i.f_TEXCOORD4.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r2.x + cb0[7].w);
    r1.w = (1.0 / r0.y);
    r0.xyzw = float4((-(r0.x) + r1.z), (-(r0.x) + r1.x), (-(r0.x) + r1.y), (-(r0.x) + r1.w));
    r1.x = ((abs(r0.y) * 1.0) + (abs(r0.z) * 1.0) + (abs(r0.x) * 1.0) + (abs(r0.w) * 1.0));
    r1.x = asfloat((((r1.x) < (1.5)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.x) != 0u) {
        _smp = _HalfResColor.Sample(sampler__HalfResColor, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
        o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    }
    if (asuint(r1.x) == 0u) {
        r1.x = asfloat((((abs(r0.z)) < (abs(r0.y))) ? 0xFFFFFFFFu : 0u));
        r2.x = abs(r0.z);
        r2.yz = float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w);
        r3.x = abs(r0.y);
        r3.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w);
        r1.xyz = float3(((asuint(r1.x) != 0u) ? r2.x : r3.x), ((asuint(r1.x) != 0u) ? r2.y : r3.y), ((asuint(r1.x) != 0u) ? r2.z : r3.z));
        r1.w = asfloat((((abs(r0.x)) < (r1.x)) ? 0xFFFFFFFFu : 0u));
        r0.x = abs(r0.x);
        r0.yz = float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y);
        r0.xyz = float3(((asuint(r1.w) != 0u) ? r0.x : r1.x), ((asuint(r1.w) != 0u) ? r0.y : r1.y), ((asuint(r1.w) != 0u) ? r0.z : r1.z));
        r0.x = asfloat((((abs(r0.w)) < (r0.x)) ? 0xFFFFFFFFu : 0u));
        r0.xy = float2(((asuint(r0.x) != 0u) ? i.f_TEXCOORD4.x : r0.y), ((asuint(r0.x) != 0u) ? i.f_TEXCOORD4.y : r0.z));
        _smp = _HalfResColor.Sample(sampler__HalfResColor, float2(r0.x, r0.y));
        o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    }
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_SV_Position : SV_Position;
};
float4 _HalfResDepthBuffer_TexelSize;
Texture2D _HalfResDepthBuffer;
SamplerState sampler__HalfResDepthBuffer;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_HalfResDepthBuffer_TexelSize.x, _HalfResDepthBuffer_TexelSize.y, _HalfResDepthBuffer_TexelSize.z, _HalfResDepthBuffer_TexelSize.w);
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
    r0.xz = float2(cb0[3].x, cb0[3].y);
    r1.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    r1.w = (r0.z + r1.y);
    o.f_TEXCOORD1.xyzw = float4(r1.x, r1.y, r1.x, r1.w);
    r0.y = 0.0;
    o.f_TEXCOORD3.xy = float2((r0.x + r1.x), (r0.y + r1.y));
    o.f_TEXCOORD3.zw = float2((r1.x + cb0[3].x), (r1.y + cb0[3].y));
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    r0.xyzw = float4((i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y), (i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y));
    r0.xyzw = float4(asfloat((((r0.x) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.w) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)));
    r0.xyzw = float4(((asuint(r0.x) != 0u) ? 2.0 : -2.0), ((asuint(r0.y) != 0u) ? 2.0 : -2.0), ((asuint(r0.z) != 0u) ? 0.5 : -0.5), ((asuint(r0.w) != 0u) ? 0.5 : -0.5));
    r0.zw = float2((r0.z * i.f_SV_Position.x), (r0.w * i.f_SV_Position.y));
    r0.zw = float2(frac(r0.z), frac(r0.w));
    r0.xy = float2((r0.z * r0.x), (r0.w * r0.y));
    r0.xy = float2(asfloat((int)(r0.x)), asfloat((int)(r0.y)));
    r0.x = asfloat((asuint(r0.y) + asuint(r0.x)));
    r0.x = asfloat((((asint(r0.x)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = min(r1.x, r2.x);
    r0.z = max(r1.x, r2.x);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = min(r1.x, r2.x);
    r1.x = max(r1.x, r2.x);
    r0.z = max(r0.z, r1.x);
    r0.y = min(r0.w, r0.y);
    o0.x = ((asuint(r0.x) != 0u) ? r0.y : r0.z);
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD4 : TEXCOORD4;
    float4 f_SV_Position : SV_Position;
};
float4 _QuarterResDepthBuffer_TexelSize;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _QuarterResDepthBuffer;
SamplerState sampler__QuarterResDepthBuffer;
Texture2D _QuarterResColor;
SamplerState sampler__QuarterResColor;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_QuarterResDepthBuffer_TexelSize.x, _QuarterResDepthBuffer_TexelSize.y, _QuarterResDepthBuffer_TexelSize.z, _QuarterResDepthBuffer_TexelSize.w);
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
    o.f_TEXCOORD1.xy = float2(v.a1.x, v.a1.y);
    r0.xy = float2((-(cb0[4].x) * 0.5 + v.a1.x), (-(cb0[4].y) * 0.5 + v.a1.y));
    o.f_TEXCOORD1.zw = float2(r0.x, r0.y);
    r0.z = cb0[4].x;
    r0.w = 0.0;
    o.f_TEXCOORD3.zw = float2((r0.z + r0.x), (r0.w + r0.y));
    r1.x = 0.0;
    r1.y = cb0[4].y;
    o.f_TEXCOORD3.xy = float2((r0.x + r1.x), (r0.y + r1.y));
    o.f_TEXCOORD4.xy = float2((r0.x + cb0[4].x), (r0.y + cb0[4].y));
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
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
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[7].z * r0.x + cb0[7].w);
    r0.x = (1.0 / r0.x);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r1.x + cb0[7].w);
    r1.x = (1.0 / r0.y);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r2.x + cb0[7].w);
    r1.y = (1.0 / r0.y);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r2.x + cb0[7].w);
    r1.z = (1.0 / r0.y);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD4.x, i.f_TEXCOORD4.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb0[7].z * r2.x + cb0[7].w);
    r1.w = (1.0 / r0.y);
    r0.xyzw = float4((-(r0.x) + r1.z), (-(r0.x) + r1.x), (-(r0.x) + r1.y), (-(r0.x) + r1.w));
    r1.x = ((abs(r0.y) * 1.0) + (abs(r0.z) * 1.0) + (abs(r0.x) * 1.0) + (abs(r0.w) * 1.0));
    r1.x = asfloat((((r1.x) < (1.5)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.x) != 0u) {
        _smp = _QuarterResColor.Sample(sampler__QuarterResColor, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
        o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    }
    if (asuint(r1.x) == 0u) {
        r1.x = asfloat((((abs(r0.z)) < (abs(r0.y))) ? 0xFFFFFFFFu : 0u));
        r2.x = abs(r0.z);
        r2.yz = float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w);
        r3.x = abs(r0.y);
        r3.yz = float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w);
        r1.xyz = float3(((asuint(r1.x) != 0u) ? r2.x : r3.x), ((asuint(r1.x) != 0u) ? r2.y : r3.y), ((asuint(r1.x) != 0u) ? r2.z : r3.z));
        r1.w = asfloat((((abs(r0.x)) < (r1.x)) ? 0xFFFFFFFFu : 0u));
        r0.x = abs(r0.x);
        r0.yz = float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y);
        r0.xyz = float3(((asuint(r1.w) != 0u) ? r0.x : r1.x), ((asuint(r1.w) != 0u) ? r0.y : r1.y), ((asuint(r1.w) != 0u) ? r0.z : r1.z));
        r0.x = asfloat((((abs(r0.w)) < (r0.x)) ? 0xFFFFFFFFu : 0u));
        r0.xy = float2(((asuint(r0.x) != 0u) ? i.f_TEXCOORD4.x : r0.y), ((asuint(r0.x) != 0u) ? i.f_TEXCOORD4.y : r0.z));
        _smp = _QuarterResColor.Sample(sampler__QuarterResColor, float2(r0.x, r0.y));
        o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    }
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _QuarterResDepthBuffer;
SamplerState sampler__QuarterResDepthBuffer;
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
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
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
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-5, 0));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-6, 0));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-6, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb0[7].z * r2.x + cb0[7].w);
    r0.w = (1.0 / r0.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (cb0[7].z * r2.x + cb0[7].w);
    r1.w = (1.0 / r1.w);
    r0.w = (-(r0.w) + r1.w);
    r0.w = (abs(r0.w) * 0.5);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * -1.4426950216293335);
    r0.w = exp2(r0.w);
    r2.x = (r0.w * 0.032379399985075);
    r0.w = (r0.w * 0.032379399985075 + 0.0997355729341507);
    r1.xyz = float3((r1.x * r2.x), (r1.y * r2.x), (r1.z * r2.x));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r2.x * 0.0997355729341507 + r1.x), (r2.y * 0.0997355729341507 + r1.y), (r2.z * 0.0997355729341507 + r1.z));
    o0.w = r2.w;
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-5, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = (cb0[7].z * r2.x + cb0[7].w);
    r2.x = (1.0 / r2.x);
    r2.x = (r1.w + -(r2.x));
    r2.x = (abs(r2.x) * 0.5);
    r2.x = (r2.x * r2.x);
    r2.x = (r2.x * -1.4426950216293335);
    r2.x = exp2(r2.x);
    r2.y = (r2.x * 0.04566227272152901);
    r0.w = (r2.x * 0.04566227272152901 + r0.w);
    r0.xyz = float3((r2.y * r0.x + r1.x), (r2.y * r0.y + r1.y), (r2.y * r0.z + r1.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-4, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-4, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.060492683202028275);
    r0.w = (r1.x * 0.060492683202028275 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-3, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-3, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07528436183929443);
    r0.w = (r1.x * 0.07528436183929443 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-2, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-2, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.0880163311958313);
    r0.w = (r1.x * 0.0880163311958313 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-1, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(-1, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09666702896356583);
    r0.w = (r1.x * 0.09666702896356583 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(1, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(1, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09666702896356583);
    r0.w = (r1.x * 0.09666702896356583 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(2, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(2, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.0880163311958313);
    r0.w = (r1.x * 0.0880163311958313 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(3, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(3, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07528436183929443);
    r0.w = (r1.x * 0.07528436183929443 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(4, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(4, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.060492683202028275);
    r0.w = (r1.x * 0.060492683202028275 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(5, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(5, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.04566227272152901);
    r0.w = (r1.x * 0.04566227272152901 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(6, 0));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(6, 0));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.032379399985075);
    r0.w = (r1.x * 0.032379399985075 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    o0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _QuarterResDepthBuffer;
SamplerState sampler__QuarterResDepthBuffer;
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
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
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
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -5));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -6));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -6));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (cb0[7].z * r2.x + cb0[7].w);
    r0.w = (1.0 / r0.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = (cb0[7].z * r2.x + cb0[7].w);
    r1.w = (1.0 / r1.w);
    r0.w = (-(r0.w) + r1.w);
    r0.w = (abs(r0.w) * 0.5);
    r0.w = (r0.w * r0.w);
    r0.w = (r0.w * -1.4426950216293335);
    r0.w = exp2(r0.w);
    r2.x = (r0.w * 0.032379399985075);
    r0.w = (r0.w * 0.032379399985075 + 0.0997355729341507);
    r1.xyz = float3((r1.x * r2.x), (r1.y * r2.x), (r1.z * r2.x));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r2.x * 0.0997355729341507 + r1.x), (r2.y * 0.0997355729341507 + r1.y), (r2.z * 0.0997355729341507 + r1.z));
    o0.w = r2.w;
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -5));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = (cb0[7].z * r2.x + cb0[7].w);
    r2.x = (1.0 / r2.x);
    r2.x = (r1.w + -(r2.x));
    r2.x = (abs(r2.x) * 0.5);
    r2.x = (r2.x * r2.x);
    r2.x = (r2.x * -1.4426950216293335);
    r2.x = exp2(r2.x);
    r2.y = (r2.x * 0.04566227272152901);
    r0.w = (r2.x * 0.04566227272152901 + r0.w);
    r0.xyz = float3((r2.y * r0.x + r1.x), (r2.y * r0.y + r1.y), (r2.y * r0.z + r1.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -4));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -4));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.060492683202028275);
    r0.w = (r1.x * 0.060492683202028275 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -3));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -3));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07528436183929443);
    r0.w = (r1.x * 0.07528436183929443 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -2));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -2));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.0880163311958313);
    r0.w = (r1.x * 0.0880163311958313 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -1));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, -1));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09666702896356583);
    r0.w = (r1.x * 0.09666702896356583 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 1));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 1));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.09666702896356583);
    r0.w = (r1.x * 0.09666702896356583 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 2));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 2));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.0880163311958313);
    r0.w = (r1.x * 0.0880163311958313 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 3));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 3));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.07528436183929443);
    r0.w = (r1.x * 0.07528436183929443 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 4));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 4));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.060492683202028275);
    r0.w = (r1.x * 0.060492683202028275 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 5));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 5));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.04566227272152901);
    r0.w = (r1.x * 0.04566227272152901 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 6));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _QuarterResDepthBuffer.Sample(sampler__QuarterResDepthBuffer, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y), int2(0, 6));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (cb0[7].z * r3.x + cb0[7].w);
    r1.x = (1.0 / r1.x);
    r1.x = (-(r1.x) + r1.w);
    r1.x = (abs(r1.x) * 0.5);
    r1.x = (r1.x * r1.x);
    r1.x = (r1.x * -1.4426950216293335);
    r1.x = exp2(r1.x);
    r1.y = (r1.x * 0.032379399985075);
    r0.w = (r1.x * 0.032379399985075 + r0.w);
    r0.xyz = float3((r1.y * r2.x + r0.x), (r1.y * r2.y + r0.y), (r1.y * r2.z + r0.z));
    o0.xyz = float3((r0.x / r0.w), (r0.y / r0.w), (r0.z / r0.w));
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_SV_Position : SV_Position;
};
float4 _CameraDepthTexture_TexelSize;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_CameraDepthTexture_TexelSize.x, _CameraDepthTexture_TexelSize.y, _CameraDepthTexture_TexelSize.z, _CameraDepthTexture_TexelSize.w);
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
    r0.xz = float2(cb0[2].x, cb0[2].y);
    r1.xy = float2((-(cb0[2].x) * 0.5 + v.a1.x), (-(cb0[2].y) * 0.5 + v.a1.y));
    r1.w = (r0.z + r1.y);
    o.f_TEXCOORD1.xyzw = float4(r1.x, r1.y, r1.x, r1.w);
    r0.y = 0.0;
    o.f_TEXCOORD3.xy = float2((r0.x + r1.x), (r0.y + r1.y));
    o.f_TEXCOORD3.zw = float2((r1.x + cb0[2].x), (r1.y + cb0[2].y));
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    r0.xyzw = float4((i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y), (i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y));
    r0.xyzw = float4(asfloat((((r0.x) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.w) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)));
    r0.xyzw = float4(((asuint(r0.x) != 0u) ? 2.0 : -2.0), ((asuint(r0.y) != 0u) ? 2.0 : -2.0), ((asuint(r0.z) != 0u) ? 0.5 : -0.5), ((asuint(r0.w) != 0u) ? 0.5 : -0.5));
    r0.zw = float2((r0.z * i.f_SV_Position.x), (r0.w * i.f_SV_Position.y));
    r0.zw = float2(frac(r0.z), frac(r0.w));
    r0.xy = float2((r0.z * r0.x), (r0.w * r0.y));
    r0.xy = float2(asfloat((int)(r0.x)), asfloat((int)(r0.y)));
    r0.x = asfloat((asuint(r0.y) + asuint(r0.x)));
    r0.x = asfloat((((asint(r0.x)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = min(r1.x, r2.x);
    r0.z = max(r1.x, r2.x);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = min(r1.x, r2.x);
    r1.x = max(r1.x, r2.x);
    r0.z = max(r0.z, r1.x);
    r0.y = min(r0.w, r0.y);
    o0.x = ((asuint(r0.x) != 0u) ? r0.y : r0.z);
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_SV_Position : SV_Position;
};
float4 _HalfResDepthBuffer_TexelSize;
Texture2D _HalfResDepthBuffer;
SamplerState sampler__HalfResDepthBuffer;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_HalfResDepthBuffer_TexelSize.x, _HalfResDepthBuffer_TexelSize.y, _HalfResDepthBuffer_TexelSize.z, _HalfResDepthBuffer_TexelSize.w);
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
    r0.xz = float2(cb0[3].x, cb0[3].y);
    r1.xy = float2((-(cb0[3].x) * 0.5 + v.a1.x), (-(cb0[3].y) * 0.5 + v.a1.y));
    r1.w = (r0.z + r1.y);
    o.f_TEXCOORD1.xyzw = float4(r1.x, r1.y, r1.x, r1.w);
    r0.y = 0.0;
    o.f_TEXCOORD3.xy = float2((r0.x + r1.x), (r0.y + r1.y));
    o.f_TEXCOORD3.zw = float2((r1.x + cb0[3].x), (r1.y + cb0[3].y));
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    r0.xyzw = float4((i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y), (i.f_SV_Position.x + i.f_SV_Position.x), (i.f_SV_Position.y + i.f_SV_Position.y));
    r0.xyzw = float4(asfloat((((r0.x) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.y) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.z) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u)), asfloat((((r0.w) >= (-(r0.w))) ? 0xFFFFFFFFu : 0u)));
    r0.xyzw = float4(((asuint(r0.x) != 0u) ? 2.0 : -2.0), ((asuint(r0.y) != 0u) ? 2.0 : -2.0), ((asuint(r0.z) != 0u) ? 0.5 : -0.5), ((asuint(r0.w) != 0u) ? 0.5 : -0.5));
    r0.zw = float2((r0.z * i.f_SV_Position.x), (r0.w * i.f_SV_Position.y));
    r0.zw = float2(frac(r0.z), frac(r0.w));
    r0.xy = float2((r0.z * r0.x), (r0.w * r0.y));
    r0.xy = float2(asfloat((int)(r0.x)), asfloat((int)(r0.y)));
    r0.x = asfloat((asuint(r0.y) + asuint(r0.x)));
    r0.x = asfloat((((asint(r0.x)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = min(r1.x, r2.x);
    r0.z = max(r1.x, r2.x);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD3.x, i.f_TEXCOORD3.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResDepthBuffer.Sample(sampler__HalfResDepthBuffer, float2(i.f_TEXCOORD3.z, i.f_TEXCOORD3.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = min(r1.x, r2.x);
    r1.x = max(r1.x, r2.x);
    r0.z = max(r0.z, r1.x);
    r0.y = min(r0.w, r0.y);
    o0.x = ((asuint(r0.x) != 0u) ? r0.y : r0.z);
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
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_SV_Position : SV_Position;
};
float4 _Source_TexelSize;
Texture2D _Source;
SamplerState sampler__Source;
Texture2D _HalfResColor;
SamplerState sampler__HalfResColor;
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
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    r0.xyzw = float4((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z), (v.a0.y * cb0[1].w));
    r0.xyzw = float4((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z), (cb0[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z), (cb0[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb0[3].x), (r0.y + cb0[3].y), (r0.z + cb0[3].z), (r0.w + cb0[3].w));
    r1.xyzw = float4((r0.y * cb1[18].x), (r0.y * cb1[18].y), (r0.y * cb1[18].z), (r0.y * cb1[18].w));
    r1.xyzw = float4((cb1[17].x * r0.x + r1.x), (cb1[17].y * r0.x + r1.y), (cb1[17].z * r0.x + r1.z), (cb1[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb1[19].x * r0.z + r1.x), (cb1[19].y * r0.z + r1.y), (cb1[19].z * r0.z + r1.z), (cb1[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb1[20].x * r0.w + r1.x), (cb1[20].y * r0.w + r1.y), (cb1[20].z * r0.w + r1.z), (cb1[20].w * r0.w + r1.w));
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
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_Source_TexelSize.x, _Source_TexelSize.y, _Source_TexelSize.z, _Source_TexelSize.w);
    r0.x = asfloat((((cb0[5].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(i.f_TEXCOORD0.y) + 1.0);
    r0.y = ((asuint(r0.x) != 0u) ? r0.y : i.f_TEXCOORD0.y);
    r0.x = i.f_TEXCOORD0.x;
    _smp = _Source.Sample(sampler__Source, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HalfResColor.Sample(sampler__HalfResColor, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r0.w * r1.w);
    o0.xyz = float3((r0.x * r1.w + r1.x), (r0.y * r1.w + r1.y), (r0.z * r1.w + r1.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
