Shader "ParticleShader"
{
    Properties
{
		_TintColor ("Tint Color", Vector) = (0.5,0.5,0.5,0.5)
		_MainTex ("Particle Texture", 2D) = "white" {}
		_InvFade ("Soft Particles Factor", Range(0.01, 3)) = 1
		_OpacityClamp ("OpacityClamp", Range(0, 1)) = 0
		_TransitionDistance ("TransitionDistance", Float) = 75
		_Falloff ("Falloff", Float) = 0.5
		_AlphaMultiplier ("AlphaMultiplier", Float) = 1
		_EmissionAmount ("EmissionAmount", Range(0, 5)) = 0
		[Toggle(_EMISSIONBYR_ON)] _EmissionByR ("EmissionByR", Float) = 0
		_UseGlobalLight ("UseGlobalLight", Range(0, 1)) = 1
		_MultiplyByLightColor ("MultiplyByLightColor", Range(0, 1)) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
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
float4 _LightColor0;
float4 _TintColor;
float4 _MainTex_ST;
float _OpacityClamp;
float _AlphaMultiplier;
float _TransitionDistance;
float _Falloff;
float LightMultiply;
float _UseGlobalLight;
float _MultiplyByLightColor;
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
    o.f_COLOR0.xyzw = float4(v.a1.x, v.a1.y, v.a1.z, v.a1.w);
    o.f_TEXCOORD0.xyzw = float4(v.a2.x, v.a2.y, v.a2.z, v.a2.w);
    r0.xyz = float3((v.a0.y * cb0[1].x), (v.a0.y * cb0[1].y), (v.a0.y * cb0[1].z));
    r0.xyz = float3((cb0[0].x * v.a0.x + r0.x), (cb0[0].y * v.a0.x + r0.y), (cb0[0].z * v.a0.x + r0.z));
    r0.xyz = float3((cb0[2].x * v.a0.z + r0.x), (cb0[2].y * v.a0.z + r0.y), (cb0[2].z * v.a0.z + r0.z));
    o.f_TEXCOORD3.xyz = float3((cb0[3].x * v.a0.w + r0.x), (cb0[3].y * v.a0.w + r0.y), (cb0[3].z * v.a0.w + r0.z));
    o.f_TEXCOORD3.w = 0.0;
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 cb0[9];
    cb0[0] = float4(_LightColor0.x, _LightColor0.y, _LightColor0.z, _LightColor0.w);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_TintColor.x, _TintColor.y, _TintColor.z, _TintColor.w);
    cb0[5] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    cb0[6] = float4(0.0, _OpacityClamp, _AlphaMultiplier, _TransitionDistance);
    cb0[7] = float4(_Falloff, LightMultiply, _UseGlobalLight, 0.0);
    cb0[8] = float4(_MultiplyByLightColor, 0.0, 0.0, 0.0);
    float4 cb1[5];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    r0.xyz = float3((i.f_TEXCOORD3.x + -(cb1[4].x)), (i.f_TEXCOORD3.y + -(cb1[4].y)), (i.f_TEXCOORD3.z + -(cb1[4].z)));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.x = sqrt(r0.x);
    r0.x = (r0.x / cb0[6].w);
    r0.x = log2(r0.x);
    r0.x = (r0.x * cb0[7].x);
    r0.x = exp2(r0.x);
    r0.x = min(r0.x, 1.0);
    r0.x = (-(r0.x) + 1.0);
    r0.y = (cb0[0].y + cb0[0].x);
    r0.y = (r0.y + cb0[0].z);
    r0.y = (r0.y * 0.3333333432674408);
    r0.y = max(r0.y, cb0[6].y);
    r0.y = min(r0.y, 1.0);
    r0.y = saturate((r0.y * cb0[6].z));
    r0.zw = float2((i.f_TEXCOORD0.x * cb0[5].x + cb0[5].z), (i.f_TEXCOORD0.y * cb0[5].y + cb0[5].w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (r0.y * r1.w);
    r0.x = saturate((r0.x * r0.y));
    r0.y = (cb0[7].y + -1.0);
    r0.y = (cb0[7].z * r0.y + 1.0);
    r1.w = (r0.y * r0.x);
    r0.xyzw = float4((r1.x * i.f_COLOR0.x), (r1.y * i.f_COLOR0.y), (r1.z * i.f_COLOR0.z), (r1.w * i.f_COLOR0.w));
    r0.xyzw = float4((r0.x * cb0[4].x), (r0.y * cb0[4].y), (r0.z * cb0[4].z), (r0.w * cb0[4].w));
    r1.xyzw = float4((cb0[0].x * r0.x + -(r0.x)), (cb0[0].y * r0.y + -(r0.y)), (cb0[0].z * r0.z + -(r0.z)), (cb0[0].w * r0.w + -(r0.w)));
    o0.xyzw = float4((cb0[8].x * r1.x + r0.x), (cb0[8].x * r1.y + r0.y), (cb0[8].x * r1.z + r0.z), (cb0[8].x * r1.w + r0.w));
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
