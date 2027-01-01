Shader "UltimateWater/IME/Water Drops Normal"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
		_NormalMap ("Overlay", 2D) = "" {}
		_Intensity ("Intensity", Float) = 0.5
	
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
float _Intensity;
Texture2D _UnderwaterMask;
SamplerState sampler__UnderwaterMask;
Texture2D _Mask;
SamplerState sampler__Mask;
Texture2D _SubtractiveMask;
SamplerState sampler__SubtractiveMask;
Texture2D _NormalMap;
SamplerState sampler__NormalMap;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[7];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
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
    r0.x = (cb0[6].y / cb0[6].x);
    r0.x = max(r0.x, 0.8500000238418579);
    o.f_TEXCOORD1.w = (r0.x * v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_Intensity, 0.0, 0.0, 0.0);
    _smp = _UnderwaterMask.Sample(sampler__UnderwaterMask, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (-(r0.x) + 1.0);
    _smp = _Mask.Sample(sampler__Mask, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (r0.x * r1.x);
    _smp = _SubtractiveMask.Sample(sampler__SubtractiveMask, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = asfloat((((900000.0) >= (r1.x)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(r0.y) & asuint(1.0)));
    r0.x = (r0.y * r0.x);
    _smp = _NormalMap.Sample(sampler__NormalMap, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.x = (r1.w * r1.x);
    r0.yz = float2((r1.x * 2.0 + -1.0), (r1.y * 2.0 + -1.0));
    r0.xy = float2((r0.x * r0.y), (r0.x * r0.z));
    r0.xy = float2((r0.x * cb0[2].x + i.f_TEXCOORD1.x), (r0.y * cb0[2].x + i.f_TEXCOORD1.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.x, r0.y));
    o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
