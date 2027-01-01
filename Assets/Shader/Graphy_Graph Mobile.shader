Shader "Graphy/Graph Mobile"
{
    Properties
{
		[PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
		_Color ("Tint", Vector) = (1,1,1,1)
		[MaterialToggle] PixelSnap ("Pixel snap", Float) = 0
		_GoodColor ("Good Color", Vector) = (1,1,1,1)
		_CautionColor ("Caution Color", Vector) = (1,1,1,1)
		_CriticalColor ("Critical Color", Vector) = (1,1,1,1)
		_GoodThreshold ("Good Threshold", Float) = 0.5
		_CautionThreshold ("Caution Threshold", Float) = 0.25
	}
    SubShader
    {
        Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
			Blend One OneMinusSrcAlpha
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
};
float4 _Color;
float4 _GoodColor;
float4 _CautionColor;
float4 _CriticalColor;
float _GoodThreshold;
float _CautionThreshold;
float Average;
float GraphValues[128];
float GraphValues_Length;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[3];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_Color.x, _Color.y, _Color.z, _Color.w);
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
    o.f_COLOR0.xyzw = float4((v.a1.x * cb0[2].x), (v.a1.y * cb0[2].y), (v.a1.z * cb0[2].z), (v.a1.w * cb0[2].w));
    o.f_TEXCOORD0.xy = float2(v.a2.x, v.a2.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[136];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_GoodColor.x, _GoodColor.y, _GoodColor.z, _GoodColor.w);
    cb0[5] = float4(_CautionColor.x, _CautionColor.y, _CautionColor.z, _CautionColor.w);
    cb0[6] = float4(_CriticalColor.x, _CriticalColor.y, _CriticalColor.z, _CriticalColor.w);
    cb0[7] = float4(_GoodThreshold, _CautionThreshold, Average, 0.0);
    cb0[8] = float4(GraphValues[0], 0.0, 0.0, 0.0);
    cb0[9] = float4(GraphValues[1], 0.0, 0.0, 0.0);
    cb0[10] = float4(GraphValues[2], 0.0, 0.0, 0.0);
    cb0[11] = float4(GraphValues[3], 0.0, 0.0, 0.0);
    cb0[12] = float4(GraphValues[4], 0.0, 0.0, 0.0);
    cb0[13] = float4(GraphValues[5], 0.0, 0.0, 0.0);
    cb0[14] = float4(GraphValues[6], 0.0, 0.0, 0.0);
    cb0[15] = float4(GraphValues[7], 0.0, 0.0, 0.0);
    cb0[16] = float4(GraphValues[8], 0.0, 0.0, 0.0);
    cb0[17] = float4(GraphValues[9], 0.0, 0.0, 0.0);
    cb0[18] = float4(GraphValues[10], 0.0, 0.0, 0.0);
    cb0[19] = float4(GraphValues[11], 0.0, 0.0, 0.0);
    cb0[20] = float4(GraphValues[12], 0.0, 0.0, 0.0);
    cb0[21] = float4(GraphValues[13], 0.0, 0.0, 0.0);
    cb0[22] = float4(GraphValues[14], 0.0, 0.0, 0.0);
    cb0[23] = float4(GraphValues[15], 0.0, 0.0, 0.0);
    cb0[24] = float4(GraphValues[16], 0.0, 0.0, 0.0);
    cb0[25] = float4(GraphValues[17], 0.0, 0.0, 0.0);
    cb0[26] = float4(GraphValues[18], 0.0, 0.0, 0.0);
    cb0[27] = float4(GraphValues[19], 0.0, 0.0, 0.0);
    cb0[28] = float4(GraphValues[20], 0.0, 0.0, 0.0);
    cb0[29] = float4(GraphValues[21], 0.0, 0.0, 0.0);
    cb0[30] = float4(GraphValues[22], 0.0, 0.0, 0.0);
    cb0[31] = float4(GraphValues[23], 0.0, 0.0, 0.0);
    cb0[32] = float4(GraphValues[24], 0.0, 0.0, 0.0);
    cb0[33] = float4(GraphValues[25], 0.0, 0.0, 0.0);
    cb0[34] = float4(GraphValues[26], 0.0, 0.0, 0.0);
    cb0[35] = float4(GraphValues[27], 0.0, 0.0, 0.0);
    cb0[36] = float4(GraphValues[28], 0.0, 0.0, 0.0);
    cb0[37] = float4(GraphValues[29], 0.0, 0.0, 0.0);
    cb0[38] = float4(GraphValues[30], 0.0, 0.0, 0.0);
    cb0[39] = float4(GraphValues[31], 0.0, 0.0, 0.0);
    cb0[40] = float4(GraphValues[32], 0.0, 0.0, 0.0);
    cb0[41] = float4(GraphValues[33], 0.0, 0.0, 0.0);
    cb0[42] = float4(GraphValues[34], 0.0, 0.0, 0.0);
    cb0[43] = float4(GraphValues[35], 0.0, 0.0, 0.0);
    cb0[44] = float4(GraphValues[36], 0.0, 0.0, 0.0);
    cb0[45] = float4(GraphValues[37], 0.0, 0.0, 0.0);
    cb0[46] = float4(GraphValues[38], 0.0, 0.0, 0.0);
    cb0[47] = float4(GraphValues[39], 0.0, 0.0, 0.0);
    cb0[48] = float4(GraphValues[40], 0.0, 0.0, 0.0);
    cb0[49] = float4(GraphValues[41], 0.0, 0.0, 0.0);
    cb0[50] = float4(GraphValues[42], 0.0, 0.0, 0.0);
    cb0[51] = float4(GraphValues[43], 0.0, 0.0, 0.0);
    cb0[52] = float4(GraphValues[44], 0.0, 0.0, 0.0);
    cb0[53] = float4(GraphValues[45], 0.0, 0.0, 0.0);
    cb0[54] = float4(GraphValues[46], 0.0, 0.0, 0.0);
    cb0[55] = float4(GraphValues[47], 0.0, 0.0, 0.0);
    cb0[56] = float4(GraphValues[48], 0.0, 0.0, 0.0);
    cb0[57] = float4(GraphValues[49], 0.0, 0.0, 0.0);
    cb0[58] = float4(GraphValues[50], 0.0, 0.0, 0.0);
    cb0[59] = float4(GraphValues[51], 0.0, 0.0, 0.0);
    cb0[60] = float4(GraphValues[52], 0.0, 0.0, 0.0);
    cb0[61] = float4(GraphValues[53], 0.0, 0.0, 0.0);
    cb0[62] = float4(GraphValues[54], 0.0, 0.0, 0.0);
    cb0[63] = float4(GraphValues[55], 0.0, 0.0, 0.0);
    cb0[64] = float4(GraphValues[56], 0.0, 0.0, 0.0);
    cb0[65] = float4(GraphValues[57], 0.0, 0.0, 0.0);
    cb0[66] = float4(GraphValues[58], 0.0, 0.0, 0.0);
    cb0[67] = float4(GraphValues[59], 0.0, 0.0, 0.0);
    cb0[68] = float4(GraphValues[60], 0.0, 0.0, 0.0);
    cb0[69] = float4(GraphValues[61], 0.0, 0.0, 0.0);
    cb0[70] = float4(GraphValues[62], 0.0, 0.0, 0.0);
    cb0[71] = float4(GraphValues[63], 0.0, 0.0, 0.0);
    cb0[72] = float4(GraphValues[64], 0.0, 0.0, 0.0);
    cb0[73] = float4(GraphValues[65], 0.0, 0.0, 0.0);
    cb0[74] = float4(GraphValues[66], 0.0, 0.0, 0.0);
    cb0[75] = float4(GraphValues[67], 0.0, 0.0, 0.0);
    cb0[76] = float4(GraphValues[68], 0.0, 0.0, 0.0);
    cb0[77] = float4(GraphValues[69], 0.0, 0.0, 0.0);
    cb0[78] = float4(GraphValues[70], 0.0, 0.0, 0.0);
    cb0[79] = float4(GraphValues[71], 0.0, 0.0, 0.0);
    cb0[80] = float4(GraphValues[72], 0.0, 0.0, 0.0);
    cb0[81] = float4(GraphValues[73], 0.0, 0.0, 0.0);
    cb0[82] = float4(GraphValues[74], 0.0, 0.0, 0.0);
    cb0[83] = float4(GraphValues[75], 0.0, 0.0, 0.0);
    cb0[84] = float4(GraphValues[76], 0.0, 0.0, 0.0);
    cb0[85] = float4(GraphValues[77], 0.0, 0.0, 0.0);
    cb0[86] = float4(GraphValues[78], 0.0, 0.0, 0.0);
    cb0[87] = float4(GraphValues[79], 0.0, 0.0, 0.0);
    cb0[88] = float4(GraphValues[80], 0.0, 0.0, 0.0);
    cb0[89] = float4(GraphValues[81], 0.0, 0.0, 0.0);
    cb0[90] = float4(GraphValues[82], 0.0, 0.0, 0.0);
    cb0[91] = float4(GraphValues[83], 0.0, 0.0, 0.0);
    cb0[92] = float4(GraphValues[84], 0.0, 0.0, 0.0);
    cb0[93] = float4(GraphValues[85], 0.0, 0.0, 0.0);
    cb0[94] = float4(GraphValues[86], 0.0, 0.0, 0.0);
    cb0[95] = float4(GraphValues[87], 0.0, 0.0, 0.0);
    cb0[96] = float4(GraphValues[88], 0.0, 0.0, 0.0);
    cb0[97] = float4(GraphValues[89], 0.0, 0.0, 0.0);
    cb0[98] = float4(GraphValues[90], 0.0, 0.0, 0.0);
    cb0[99] = float4(GraphValues[91], 0.0, 0.0, 0.0);
    cb0[100] = float4(GraphValues[92], 0.0, 0.0, 0.0);
    cb0[101] = float4(GraphValues[93], 0.0, 0.0, 0.0);
    cb0[102] = float4(GraphValues[94], 0.0, 0.0, 0.0);
    cb0[103] = float4(GraphValues[95], 0.0, 0.0, 0.0);
    cb0[104] = float4(GraphValues[96], 0.0, 0.0, 0.0);
    cb0[105] = float4(GraphValues[97], 0.0, 0.0, 0.0);
    cb0[106] = float4(GraphValues[98], 0.0, 0.0, 0.0);
    cb0[107] = float4(GraphValues[99], 0.0, 0.0, 0.0);
    cb0[108] = float4(GraphValues[100], 0.0, 0.0, 0.0);
    cb0[109] = float4(GraphValues[101], 0.0, 0.0, 0.0);
    cb0[110] = float4(GraphValues[102], 0.0, 0.0, 0.0);
    cb0[111] = float4(GraphValues[103], 0.0, 0.0, 0.0);
    cb0[112] = float4(GraphValues[104], 0.0, 0.0, 0.0);
    cb0[113] = float4(GraphValues[105], 0.0, 0.0, 0.0);
    cb0[114] = float4(GraphValues[106], 0.0, 0.0, 0.0);
    cb0[115] = float4(GraphValues[107], 0.0, 0.0, 0.0);
    cb0[116] = float4(GraphValues[108], 0.0, 0.0, 0.0);
    cb0[117] = float4(GraphValues[109], 0.0, 0.0, 0.0);
    cb0[118] = float4(GraphValues[110], 0.0, 0.0, 0.0);
    cb0[119] = float4(GraphValues[111], 0.0, 0.0, 0.0);
    cb0[120] = float4(GraphValues[112], 0.0, 0.0, 0.0);
    cb0[121] = float4(GraphValues[113], 0.0, 0.0, 0.0);
    cb0[122] = float4(GraphValues[114], 0.0, 0.0, 0.0);
    cb0[123] = float4(GraphValues[115], 0.0, 0.0, 0.0);
    cb0[124] = float4(GraphValues[116], 0.0, 0.0, 0.0);
    cb0[125] = float4(GraphValues[117], 0.0, 0.0, 0.0);
    cb0[126] = float4(GraphValues[118], 0.0, 0.0, 0.0);
    cb0[127] = float4(GraphValues[119], 0.0, 0.0, 0.0);
    cb0[128] = float4(GraphValues[120], 0.0, 0.0, 0.0);
    cb0[129] = float4(GraphValues[121], 0.0, 0.0, 0.0);
    cb0[130] = float4(GraphValues[122], 0.0, 0.0, 0.0);
    cb0[131] = float4(GraphValues[123], 0.0, 0.0, 0.0);
    cb0[132] = float4(GraphValues[124], 0.0, 0.0, 0.0);
    cb0[133] = float4(GraphValues[125], 0.0, 0.0, 0.0);
    cb0[134] = float4(GraphValues[126], 0.0, 0.0, 0.0);
    cb0[135] = float4(GraphValues[127], GraphValues_Length, 0.0, 0.0);
    r0.xyzw = float4((i.f_COLOR0.x * cb0[4].x), (i.f_COLOR0.y * cb0[4].y), (i.f_COLOR0.z * cb0[4].z), (i.f_COLOR0.w * cb0[4].w));
    r1.xyzw = float4((i.f_COLOR0.x * cb0[5].x), (i.f_COLOR0.y * cb0[5].y), (i.f_COLOR0.z * cb0[5].z), (i.f_COLOR0.w * cb0[5].w));
    r2.xyzw = float4((i.f_COLOR0.x * cb0[6].x), (i.f_COLOR0.y * cb0[6].y), (i.f_COLOR0.z * cb0[6].z), (i.f_COLOR0.w * cb0[6].w));
    r3.x = (i.f_TEXCOORD0.x * cb0[135].y);
    r3.x = floor(r3.x);
    r3.x = asfloat((uint)(r3.x));
    r3.yz = float2(asfloat((((cb0[7].x) < (cb0[8+(int)(r3.x)].x)) ? 0xFFFFFFFFu : 0u)), asfloat((((cb0[7].y) < (cb0[8+(int)(r3.x)].x)) ? 0xFFFFFFFFu : 0u)));
    r1.xyzw = float4(((asuint(r3.z) != 0u) ? r1.x : r2.x), ((asuint(r3.z) != 0u) ? r1.y : r2.y), ((asuint(r3.z) != 0u) ? r1.z : r2.z), ((asuint(r3.z) != 0u) ? r1.w : r2.w));
    r0.xyzw = float4(((asuint(r3.y) != 0u) ? r0.x : r1.x), ((asuint(r3.y) != 0u) ? r0.y : r1.y), ((asuint(r3.y) != 0u) ? r0.z : r1.z), ((asuint(r3.y) != 0u) ? r0.w : r1.w));
    r1.x = (i.f_TEXCOORD0.y * 0.30000001192092896);
    r1.x = (r1.x / cb0[8+(int)(r3.x)].x);
    r1.x = (r0.w * r1.x);
    r1.y = (-(i.f_TEXCOORD0.y) + cb0[8+(int)(r3.x)].x);
    r1.z = asfloat((((cb0[8+(int)(r3.x)].x) < (i.f_TEXCOORD0.y)) ? 0xFFFFFFFFu : 0u));
    r1.w = (cb0[135].y + -1.0);
    r1.w = (1.0 / r1.w);
    r1.w = (r1.w * 4.0);
    r1.y = asfloat((((r1.w) < (r1.y)) ? 0xFFFFFFFFu : 0u));
    r1.x = ((asuint(r1.y) != 0u) ? r1.x : r0.w);
    r0.w = ((asuint(r1.z) != 0u) ? 0.0 : r1.x);
    r1.xyz = float3((cb0[7].z + -0.019999999552965164), (cb0[7].y + -0.019999999552965164), (cb0[7].x + -0.019999999552965164));
    r1.xyz = float3(asfloat((((r1.x) < (i.f_TEXCOORD0.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.y) < (i.f_TEXCOORD0.y)) ? 0xFFFFFFFFu : 0u)), asfloat((((r1.z) < (i.f_TEXCOORD0.y)) ? 0xFFFFFFFFu : 0u)));
    r2.xyz = float3(asfloat((((i.f_TEXCOORD0.y) < (cb0[7].z)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD0.y) < (cb0[7].y)) ? 0xFFFFFFFFu : 0u)), asfloat((((i.f_TEXCOORD0.y) < (cb0[7].x)) ? 0xFFFFFFFFu : 0u)));
    r1.xyz = float3(asfloat((asuint(r1.x) & asuint(r2.x))), asfloat((asuint(r1.y) & asuint(r2.y))), asfloat((asuint(r1.z) & asuint(r2.z))));
    r0.xyzw = float4(((asuint(r1.x) != 0u) ? 1.0 : r0.x), ((asuint(r1.x) != 0u) ? 1.0 : r0.y), ((asuint(r1.x) != 0u) ? 1.0 : r0.z), ((asuint(r1.x) != 0u) ? 1.0 : r0.w));
    r0.xyzw = float4(((asuint(r1.y) != 0u) ? cb0[5].x : r0.x), ((asuint(r1.y) != 0u) ? cb0[5].y : r0.y), ((asuint(r1.y) != 0u) ? cb0[5].z : r0.z), ((asuint(r1.y) != 0u) ? cb0[5].w : r0.w));
    r0.xyzw = float4(((asuint(r1.z) != 0u) ? cb0[4].x : r0.x), ((asuint(r1.z) != 0u) ? cb0[4].y : r0.y), ((asuint(r1.z) != 0u) ? cb0[4].z : r0.z), ((asuint(r1.z) != 0u) ? cb0[4].w : r0.w));
    r1.xy = float2((-(i.f_TEXCOORD0.x) + 0.029999999329447746), (-(i.f_TEXCOORD0.x) + 1.0));
    r1.y = (r1.y * 33.333335876464844);
    r1.x = (-(r1.x) * 33.333335876464844 + 1.0);
    r1.xy = float2((r0.w * r1.x), (r0.w * r1.y));
    r1.z = asfloat((((0.9700000286102295) < (i.f_TEXCOORD0.x)) ? 0xFFFFFFFFu : 0u));
    r1.y = ((asuint(r1.z) != 0u) ? r1.y : r0.w);
    r1.z = asfloat((((i.f_TEXCOORD0.x) < (0.029999999329447746)) ? 0xFFFFFFFFu : 0u));
    r0.w = ((asuint(r1.z) != 0u) ? r1.x : r1.y);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyzw = float4((r0.x * r1.x), (r0.y * r1.y), (r0.z * r1.z), (r0.w * r1.w));
    o0.xyz = float3((r0.w * r0.x), (r0.w * r0.y), (r0.w * r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
