Shader "UltimateWater/Utilities/Blur (Subsurface Scattering)"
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
};
static const float4 icb[22] = { float4(0.0, 0.0, 0.0, 0.0), float4(0.5333333611488342, 0.0, 0.0, 0.0), float4(0.33252790570259094, 0.41697680950164795, 0.0, 0.0), float4(-0.11867784708738327, 0.5199615955352783, 0.0, 0.0), float4(-0.4805167317390442, 0.23140470683574677, 0.0, 0.0), float4(-0.4805167317390442, -0.23140467703342438, 0.0, 0.0), float4(-0.11867763102054596, -0.5199616551399231, 0.0, 0.0), float4(0.33252784609794617, -0.4169768989086151, 0.0, 0.0), float4(1.0, 0.0, 0.0, 0.0), float4(0.9009688496589661, 0.43388375639915466, 0.0, 0.0), float4(0.6234897971153259, 0.7818315029144287, 0.0, 0.0), float4(0.22252097725868225, 0.9749279022216797, 0.0, 0.0), float4(-0.22252094745635986, 0.9749279022216797, 0.0, 0.0), float4(-0.6234899759292603, 0.7818313837051392, 0.0, 0.0), float4(-0.9009688496589661, 0.43388381600379944, 0.0, 0.0), float4(-1.0, 0.0, 0.0, 0.0), float4(-0.9009688496589661, -0.43388375639915466, 0.0, 0.0), float4(-0.6234896183013916, -0.7818316221237183, 0.0, 0.0), float4(-0.22252054512500763, -0.9749280214309692, 0.0, 0.0), float4(0.22252149879932404, -0.9749277830123901, 0.0, 0.0), float4(0.6234896779060364, -0.7818316221237183, 0.0, 0.0), float4(0.9009688496589661, -0.43388375639915466, 0.0, 0.0) };
float _MaxDistance;
float3 _AbsorptionColorPerPixel;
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
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_MaxDistance, 0.0, 0.0, 0.0);
    cb0[3] = float4(_AbsorptionColorPerPixel.x, _AbsorptionColorPerPixel.y, _AbsorptionColorPerPixel.z, 0.0);
    r0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    while (true) {
        r1.x = asfloat((((asint(r0.w)) >= (asint(3.0828566215145976e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r1.x) != 0u) break;
        r1.xy = float2((cb0[2].x * icb[(int)(r0.w)].x), (cb0[2].x * icb[(int)(r0.w)].y));
        r1.x = ((r1.x * r1.x) + (r1.y * r1.y));
        r1.x = sqrt(r1.x);
        r1.yz = float2((icb[(int)(r0.w)].x * cb0[2].x + i.f_TEXCOORD0.x), (icb[(int)(r0.w)].y * cb0[2].x + i.f_TEXCOORD0.y));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r1.y, r1.z));
        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r1.xyz = float3((r1.x * cb0[3].x), (r1.x * cb0[3].y), (r1.x * cb0[3].z));
        r1.xyz = float3((r1.x * 1.4426950216293335), (r1.y * 1.4426950216293335), (r1.z * 1.4426950216293335));
        r1.xyz = float3(exp2(r1.x), exp2(r1.y), exp2(r1.z));
        r0.xyz = float3((r2.x * r1.x + r0.x), (r2.y * r1.y + r0.y), (r2.z * r1.z + r0.z));
        r0.w = asfloat((asuint(r0.w) + asuint(1.401298464324817e-45)));
    }
    o0.xyz = float3((r0.x * 0.02500000037252903), (r0.y * 0.02500000037252903), (r0.z * 0.02500000037252903));
    o0.w = 1.0;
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
float2 _ScatteringParams;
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
    o.f_TEXCOORD1.xyzw = float4((v.a1.x * 1.0 + 0.0), (v.a1.y * 1.0 + 0.0), (v.a1.x * 2.0 + -1.0), (v.a1.y * 2.0 + -1.0));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_ScatteringParams.x, _ScatteringParams.y, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(0.6000000238418579, 0.6000000238418579));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x * 0.20000000298023224), (r0.y * 0.20000000298023224), (r0.z * 0.20000000298023224));
    _smp = _MainTex.Sample(sampler__MainTex, float2(0.4000000059604645, 0.4000000059604645));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r1.x * 0.20000000298023224 + r0.x), (r1.y * 0.20000000298023224 + r0.y), (r1.z * 0.20000000298023224 + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(0.4000000059604645, 0.6000000238418579));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r1.x * 0.20000000298023224 + r0.x), (r1.y * 0.20000000298023224 + r0.y), (r1.z * 0.20000000298023224 + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(0.6000000238418579, 0.4000000059604645));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r1.x * 0.20000000298023224 + r0.x), (r1.y * 0.20000000298023224 + r0.y), (r1.z * 0.20000000298023224 + r0.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x + -(r1.x)), (r0.y + -(r1.y)), (r0.z + -(r1.z)));
    r0.w = ((i.f_TEXCOORD1.z * i.f_TEXCOORD1.z) + (i.f_TEXCOORD1.w * i.f_TEXCOORD1.w));
    r0.w = min(r0.w, 1.0);
    o0.xyz = float3((r0.w * r0.x + r1.x), (r0.w * r0.y + r1.y), (r0.w * r0.z + r1.z));
    o0.w = cb0[4].x;
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
