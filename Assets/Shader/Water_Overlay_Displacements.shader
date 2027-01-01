Shader "Water/Overlay/Displacements"
{
    Properties
{
		_SimulationMatrix ("Simulation Matrix", 2D) = "black" {}
		_Amplitude ("Amplitude", Float) = 1
		_Spread ("Spread", Float) = 0.01
		_Multiplier ("Multiplier", Float) = 2
		[MaterialToggle] _Fadeout ("Fadeout", Float) = 0
		_FadePower ("Fade power", Float) = 2
	}
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Back
			ZWrite On
			ZTest LEqual
			Blend One One
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : COLOR0;
    float4 a2 : TEXCOORD0;
    float4 a3 : TEXCOORD1;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
struct fragout {
    float4 s0 : SV_Target0;
    float4 s1 : SV_Target1;
    float4 s2 : SV_Target2;
};
float _Amplitude;
float _Spread;
float _Multiplier;
float _Fadeout;
float _FadePower;
Texture2D _SimulationMatrix;
SamplerState sampler__SimulationMatrix;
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
    o.f_TEXCOORD0.xy = float2(v.a2.x, v.a2.y);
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
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_Amplitude, _Spread, _Multiplier, _Fadeout);
    cb0[4] = float4(_FadePower, 0.0, 0.0, 0.0);
    r0.xy = float2((i.f_TEXCOORD0.x + -0.5), (i.f_TEXCOORD0.y + -0.5));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.x = sqrt(r0.x);
    r0.x = (r0.x + r0.x);
    r0.x = min(r0.x, 1.0);
    r0.x = log2(r0.x);
    r0.x = (r0.x * cb0[4].x);
    r0.x = exp2(r0.x);
    r0.x = (-(r0.x) + 1.0);
    _smp = _SimulationMatrix.Sample(sampler__SimulationMatrix, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (r1.x * cb0[3].x);
    r1.xzw = float3(0.0, 0.0, 0.0);
    r2.xyzw = float4((r0.x * r1.w), (r0.x * r1.y), (r0.x * r1.w), (r0.x * r1.w));
    r0.y = asfloat((((0.0) != (cb0[3].w)) ? 0xFFFFFFFFu : 0u));
    o.s0.xyzw = float4(((asuint(r0.y) != 0u) ? r2.x : r1.x), ((asuint(r0.y) != 0u) ? r2.y : r1.y), ((asuint(r0.y) != 0u) ? r2.z : r1.z), ((asuint(r0.y) != 0u) ? r2.w : r1.w));
    r1.y = -(cb0[3].y);
    r1.xz = float2(0.0, 0.0);
    r2.xyzw = float4((r1.y + i.f_TEXCOORD0.x), (r1.x + i.f_TEXCOORD0.y), (r1.x + i.f_TEXCOORD0.x), (r1.y + i.f_TEXCOORD0.y));
    _smp = _SimulationMatrix.Sample(sampler__SimulationMatrix, float2(r2.x, r2.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _SimulationMatrix.Sample(sampler__SimulationMatrix, float2(r2.z, r2.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.w = cb0[3].y;
    r1.xyzw = float4((r1.w + i.f_TEXCOORD0.x), (r1.z + i.f_TEXCOORD0.y), (r1.z + i.f_TEXCOORD0.x), (r1.w + i.f_TEXCOORD0.y));
    _smp = _SimulationMatrix.Sample(sampler__SimulationMatrix, float2(r1.x, r1.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _SimulationMatrix.Sample(sampler__SimulationMatrix, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.y = (-(r2.x) + r1.x);
    r1.x = (-(r3.x) + r4.x);
    r1.zw = float2(0.0, 0.0);
    r1.xyzw = float4((r1.x * cb0[3].z), (r1.y * cb0[3].z), (r1.z * cb0[3].z), (r1.w * cb0[3].z));
    r2.xyzw = float4((r0.x * r1.x), (r0.x * r1.y), (r0.x * r1.w), (r0.x * r1.w));
    o.s1.xyzw = float4(((asuint(r0.y) != 0u) ? r2.x : r1.x), ((asuint(r0.y) != 0u) ? r2.y : r1.y), ((asuint(r0.y) != 0u) ? r2.z : r1.z), ((asuint(r0.y) != 0u) ? r2.w : r1.w));
    o.s2.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    return o;
}

            ENDCG
        }
    }
    Fallback Off
}
