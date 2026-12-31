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
struct VS_IN
{
	float4 position : POSITION;
	float4 color : COLOR;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 color : COLOR;
	float2 texcoord : TEXCOORD;
};

Texture2D _MainTex;

SamplerState sampler__MainTex;

float4 _Color;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)
float4 glstate_lightmodel_ambient;
#endif
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4 unity_AmbientSky;
#endif
float4 unity_AmbientEquator;
float4 unity_AmbientGround;
float4 unity_IndirectSpecColor;
#if !defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)
float4x4 glstate_matrix_projection;
#endif
float4x4 unity_MatrixV;
float4x4 unity_MatrixInvV;
float4 _GoodColor;
float4 _CautionColor;
float4 _CriticalColor;
float4 _GoodThreshold;
float4 _CautionThreshold;
float4 Average;
float4 GraphValues[128];
float4 GraphValues_Length;

VS_OUT vert(VS_IN i)
{
float4 cb0[3];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _Color;

float4 cb1[4];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb2[21];
cb2[0] = glstate_lightmodel_ambient;
cb2[1] = unity_AmbientSky;
cb2[2] = unity_AmbientEquator;
cb2[3] = unity_AmbientGround;
cb2[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = i.position.x * cb1[0] + i.position.y * cb1[1] + i.position.z * cb1[2] + cb1[3];
	o.sv_position = t0.x * cb2[17] + t0.y * cb2[18] + t0.z * cb2[19] + t0.w * cb2[20];
	o.color = i.color * cb0[2];
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[136];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = _GoodColor;
cb0[5] = _CautionColor;
cb0[6] = _CriticalColor;
cb0[7] = float4(_GoodThreshold.x, _CautionThreshold.x, Average.x, 0.0);
cb0[8] = float4(GraphValues[0].x, GraphValues[0].y, GraphValues[0].z, GraphValues[0].w);
cb0[9] = float4(GraphValues[1].x, GraphValues[1].y, GraphValues[1].z, GraphValues[1].w);
cb0[10] = float4(GraphValues[2].x, GraphValues[2].y, GraphValues[2].z, GraphValues[2].w);
cb0[11] = float4(GraphValues[3].x, GraphValues[3].y, GraphValues[3].z, GraphValues[3].w);
cb0[12] = float4(GraphValues[4].x, GraphValues[4].y, GraphValues[4].z, GraphValues[4].w);
cb0[13] = float4(GraphValues[5].x, GraphValues[5].y, GraphValues[5].z, GraphValues[5].w);
cb0[14] = float4(GraphValues[6].x, GraphValues[6].y, GraphValues[6].z, GraphValues[6].w);
cb0[15] = float4(GraphValues[7].x, GraphValues[7].y, GraphValues[7].z, GraphValues[7].w);
cb0[16] = float4(GraphValues[8].x, GraphValues[8].y, GraphValues[8].z, GraphValues[8].w);
cb0[17] = float4(GraphValues[9].x, GraphValues[9].y, GraphValues[9].z, GraphValues[9].w);
cb0[18] = float4(GraphValues[10].x, GraphValues[10].y, GraphValues[10].z, GraphValues[10].w);
cb0[19] = float4(GraphValues[11].x, GraphValues[11].y, GraphValues[11].z, GraphValues[11].w);
cb0[20] = float4(GraphValues[12].x, GraphValues[12].y, GraphValues[12].z, GraphValues[12].w);
cb0[21] = float4(GraphValues[13].x, GraphValues[13].y, GraphValues[13].z, GraphValues[13].w);
cb0[22] = float4(GraphValues[14].x, GraphValues[14].y, GraphValues[14].z, GraphValues[14].w);
cb0[23] = float4(GraphValues[15].x, GraphValues[15].y, GraphValues[15].z, GraphValues[15].w);
cb0[24] = float4(GraphValues[16].x, GraphValues[16].y, GraphValues[16].z, GraphValues[16].w);
cb0[25] = float4(GraphValues[17].x, GraphValues[17].y, GraphValues[17].z, GraphValues[17].w);
cb0[26] = float4(GraphValues[18].x, GraphValues[18].y, GraphValues[18].z, GraphValues[18].w);
cb0[27] = float4(GraphValues[19].x, GraphValues[19].y, GraphValues[19].z, GraphValues[19].w);
cb0[28] = float4(GraphValues[20].x, GraphValues[20].y, GraphValues[20].z, GraphValues[20].w);
cb0[29] = float4(GraphValues[21].x, GraphValues[21].y, GraphValues[21].z, GraphValues[21].w);
cb0[30] = float4(GraphValues[22].x, GraphValues[22].y, GraphValues[22].z, GraphValues[22].w);
cb0[31] = float4(GraphValues[23].x, GraphValues[23].y, GraphValues[23].z, GraphValues[23].w);
cb0[32] = float4(GraphValues[24].x, GraphValues[24].y, GraphValues[24].z, GraphValues[24].w);
cb0[33] = float4(GraphValues[25].x, GraphValues[25].y, GraphValues[25].z, GraphValues[25].w);
cb0[34] = float4(GraphValues[26].x, GraphValues[26].y, GraphValues[26].z, GraphValues[26].w);
cb0[35] = float4(GraphValues[27].x, GraphValues[27].y, GraphValues[27].z, GraphValues[27].w);
cb0[36] = float4(GraphValues[28].x, GraphValues[28].y, GraphValues[28].z, GraphValues[28].w);
cb0[37] = float4(GraphValues[29].x, GraphValues[29].y, GraphValues[29].z, GraphValues[29].w);
cb0[38] = float4(GraphValues[30].x, GraphValues[30].y, GraphValues[30].z, GraphValues[30].w);
cb0[39] = float4(GraphValues[31].x, GraphValues[31].y, GraphValues[31].z, GraphValues[31].w);
cb0[40] = float4(GraphValues[32].x, GraphValues[32].y, GraphValues[32].z, GraphValues[32].w);
cb0[41] = float4(GraphValues[33].x, GraphValues[33].y, GraphValues[33].z, GraphValues[33].w);
cb0[42] = float4(GraphValues[34].x, GraphValues[34].y, GraphValues[34].z, GraphValues[34].w);
cb0[43] = float4(GraphValues[35].x, GraphValues[35].y, GraphValues[35].z, GraphValues[35].w);
cb0[44] = float4(GraphValues[36].x, GraphValues[36].y, GraphValues[36].z, GraphValues[36].w);
cb0[45] = float4(GraphValues[37].x, GraphValues[37].y, GraphValues[37].z, GraphValues[37].w);
cb0[46] = float4(GraphValues[38].x, GraphValues[38].y, GraphValues[38].z, GraphValues[38].w);
cb0[47] = float4(GraphValues[39].x, GraphValues[39].y, GraphValues[39].z, GraphValues[39].w);
cb0[48] = float4(GraphValues[40].x, GraphValues[40].y, GraphValues[40].z, GraphValues[40].w);
cb0[49] = float4(GraphValues[41].x, GraphValues[41].y, GraphValues[41].z, GraphValues[41].w);
cb0[50] = float4(GraphValues[42].x, GraphValues[42].y, GraphValues[42].z, GraphValues[42].w);
cb0[51] = float4(GraphValues[43].x, GraphValues[43].y, GraphValues[43].z, GraphValues[43].w);
cb0[52] = float4(GraphValues[44].x, GraphValues[44].y, GraphValues[44].z, GraphValues[44].w);
cb0[53] = float4(GraphValues[45].x, GraphValues[45].y, GraphValues[45].z, GraphValues[45].w);
cb0[54] = float4(GraphValues[46].x, GraphValues[46].y, GraphValues[46].z, GraphValues[46].w);
cb0[55] = float4(GraphValues[47].x, GraphValues[47].y, GraphValues[47].z, GraphValues[47].w);
cb0[56] = float4(GraphValues[48].x, GraphValues[48].y, GraphValues[48].z, GraphValues[48].w);
cb0[57] = float4(GraphValues[49].x, GraphValues[49].y, GraphValues[49].z, GraphValues[49].w);
cb0[58] = float4(GraphValues[50].x, GraphValues[50].y, GraphValues[50].z, GraphValues[50].w);
cb0[59] = float4(GraphValues[51].x, GraphValues[51].y, GraphValues[51].z, GraphValues[51].w);
cb0[60] = float4(GraphValues[52].x, GraphValues[52].y, GraphValues[52].z, GraphValues[52].w);
cb0[61] = float4(GraphValues[53].x, GraphValues[53].y, GraphValues[53].z, GraphValues[53].w);
cb0[62] = float4(GraphValues[54].x, GraphValues[54].y, GraphValues[54].z, GraphValues[54].w);
cb0[63] = float4(GraphValues[55].x, GraphValues[55].y, GraphValues[55].z, GraphValues[55].w);
cb0[64] = float4(GraphValues[56].x, GraphValues[56].y, GraphValues[56].z, GraphValues[56].w);
cb0[65] = float4(GraphValues[57].x, GraphValues[57].y, GraphValues[57].z, GraphValues[57].w);
cb0[66] = float4(GraphValues[58].x, GraphValues[58].y, GraphValues[58].z, GraphValues[58].w);
cb0[67] = float4(GraphValues[59].x, GraphValues[59].y, GraphValues[59].z, GraphValues[59].w);
cb0[68] = float4(GraphValues[60].x, GraphValues[60].y, GraphValues[60].z, GraphValues[60].w);
cb0[69] = float4(GraphValues[61].x, GraphValues[61].y, GraphValues[61].z, GraphValues[61].w);
cb0[70] = float4(GraphValues[62].x, GraphValues[62].y, GraphValues[62].z, GraphValues[62].w);
cb0[71] = float4(GraphValues[63].x, GraphValues[63].y, GraphValues[63].z, GraphValues[63].w);
cb0[72] = float4(GraphValues[64].x, GraphValues[64].y, GraphValues[64].z, GraphValues[64].w);
cb0[73] = float4(GraphValues[65].x, GraphValues[65].y, GraphValues[65].z, GraphValues[65].w);
cb0[74] = float4(GraphValues[66].x, GraphValues[66].y, GraphValues[66].z, GraphValues[66].w);
cb0[75] = float4(GraphValues[67].x, GraphValues[67].y, GraphValues[67].z, GraphValues[67].w);
cb0[76] = float4(GraphValues[68].x, GraphValues[68].y, GraphValues[68].z, GraphValues[68].w);
cb0[77] = float4(GraphValues[69].x, GraphValues[69].y, GraphValues[69].z, GraphValues[69].w);
cb0[78] = float4(GraphValues[70].x, GraphValues[70].y, GraphValues[70].z, GraphValues[70].w);
cb0[79] = float4(GraphValues[71].x, GraphValues[71].y, GraphValues[71].z, GraphValues[71].w);
cb0[80] = float4(GraphValues[72].x, GraphValues[72].y, GraphValues[72].z, GraphValues[72].w);
cb0[81] = float4(GraphValues[73].x, GraphValues[73].y, GraphValues[73].z, GraphValues[73].w);
cb0[82] = float4(GraphValues[74].x, GraphValues[74].y, GraphValues[74].z, GraphValues[74].w);
cb0[83] = float4(GraphValues[75].x, GraphValues[75].y, GraphValues[75].z, GraphValues[75].w);
cb0[84] = float4(GraphValues[76].x, GraphValues[76].y, GraphValues[76].z, GraphValues[76].w);
cb0[85] = float4(GraphValues[77].x, GraphValues[77].y, GraphValues[77].z, GraphValues[77].w);
cb0[86] = float4(GraphValues[78].x, GraphValues[78].y, GraphValues[78].z, GraphValues[78].w);
cb0[87] = float4(GraphValues[79].x, GraphValues[79].y, GraphValues[79].z, GraphValues[79].w);
cb0[88] = float4(GraphValues[80].x, GraphValues[80].y, GraphValues[80].z, GraphValues[80].w);
cb0[89] = float4(GraphValues[81].x, GraphValues[81].y, GraphValues[81].z, GraphValues[81].w);
cb0[90] = float4(GraphValues[82].x, GraphValues[82].y, GraphValues[82].z, GraphValues[82].w);
cb0[91] = float4(GraphValues[83].x, GraphValues[83].y, GraphValues[83].z, GraphValues[83].w);
cb0[92] = float4(GraphValues[84].x, GraphValues[84].y, GraphValues[84].z, GraphValues[84].w);
cb0[93] = float4(GraphValues[85].x, GraphValues[85].y, GraphValues[85].z, GraphValues[85].w);
cb0[94] = float4(GraphValues[86].x, GraphValues[86].y, GraphValues[86].z, GraphValues[86].w);
cb0[95] = float4(GraphValues[87].x, GraphValues[87].y, GraphValues[87].z, GraphValues[87].w);
cb0[96] = float4(GraphValues[88].x, GraphValues[88].y, GraphValues[88].z, GraphValues[88].w);
cb0[97] = float4(GraphValues[89].x, GraphValues[89].y, GraphValues[89].z, GraphValues[89].w);
cb0[98] = float4(GraphValues[90].x, GraphValues[90].y, GraphValues[90].z, GraphValues[90].w);
cb0[99] = float4(GraphValues[91].x, GraphValues[91].y, GraphValues[91].z, GraphValues[91].w);
cb0[100] = float4(GraphValues[92].x, GraphValues[92].y, GraphValues[92].z, GraphValues[92].w);
cb0[101] = float4(GraphValues[93].x, GraphValues[93].y, GraphValues[93].z, GraphValues[93].w);
cb0[102] = float4(GraphValues[94].x, GraphValues[94].y, GraphValues[94].z, GraphValues[94].w);
cb0[103] = float4(GraphValues[95].x, GraphValues[95].y, GraphValues[95].z, GraphValues[95].w);
cb0[104] = float4(GraphValues[96].x, GraphValues[96].y, GraphValues[96].z, GraphValues[96].w);
cb0[105] = float4(GraphValues[97].x, GraphValues[97].y, GraphValues[97].z, GraphValues[97].w);
cb0[106] = float4(GraphValues[98].x, GraphValues[98].y, GraphValues[98].z, GraphValues[98].w);
cb0[107] = float4(GraphValues[99].x, GraphValues[99].y, GraphValues[99].z, GraphValues[99].w);
cb0[108] = float4(GraphValues[100].x, GraphValues[100].y, GraphValues[100].z, GraphValues[100].w);
cb0[109] = float4(GraphValues[101].x, GraphValues[101].y, GraphValues[101].z, GraphValues[101].w);
cb0[110] = float4(GraphValues[102].x, GraphValues[102].y, GraphValues[102].z, GraphValues[102].w);
cb0[111] = float4(GraphValues[103].x, GraphValues[103].y, GraphValues[103].z, GraphValues[103].w);
cb0[112] = float4(GraphValues[104].x, GraphValues[104].y, GraphValues[104].z, GraphValues[104].w);
cb0[113] = float4(GraphValues[105].x, GraphValues[105].y, GraphValues[105].z, GraphValues[105].w);
cb0[114] = float4(GraphValues[106].x, GraphValues[106].y, GraphValues[106].z, GraphValues[106].w);
cb0[115] = float4(GraphValues[107].x, GraphValues[107].y, GraphValues[107].z, GraphValues[107].w);
cb0[116] = float4(GraphValues[108].x, GraphValues[108].y, GraphValues[108].z, GraphValues[108].w);
cb0[117] = float4(GraphValues[109].x, GraphValues[109].y, GraphValues[109].z, GraphValues[109].w);
cb0[118] = float4(GraphValues[110].x, GraphValues[110].y, GraphValues[110].z, GraphValues[110].w);
cb0[119] = float4(GraphValues[111].x, GraphValues[111].y, GraphValues[111].z, GraphValues[111].w);
cb0[120] = float4(GraphValues[112].x, GraphValues[112].y, GraphValues[112].z, GraphValues[112].w);
cb0[121] = float4(GraphValues[113].x, GraphValues[113].y, GraphValues[113].z, GraphValues[113].w);
cb0[122] = float4(GraphValues[114].x, GraphValues[114].y, GraphValues[114].z, GraphValues[114].w);
cb0[123] = float4(GraphValues[115].x, GraphValues[115].y, GraphValues[115].z, GraphValues[115].w);
cb0[124] = float4(GraphValues[116].x, GraphValues[116].y, GraphValues[116].z, GraphValues[116].w);
cb0[125] = float4(GraphValues[117].x, GraphValues[117].y, GraphValues[117].z, GraphValues[117].w);
cb0[126] = float4(GraphValues[118].x, GraphValues[118].y, GraphValues[118].z, GraphValues[118].w);
cb0[127] = float4(GraphValues[119].x, GraphValues[119].y, GraphValues[119].z, GraphValues[119].w);
cb0[128] = float4(GraphValues[120].x, GraphValues[120].y, GraphValues[120].z, GraphValues[120].w);
cb0[129] = float4(GraphValues[121].x, GraphValues[121].y, GraphValues[121].z, GraphValues[121].w);
cb0[130] = float4(GraphValues[122].x, GraphValues[122].y, GraphValues[122].z, GraphValues[122].w);
cb0[131] = float4(GraphValues[123].x, GraphValues[123].y, GraphValues[123].z, GraphValues[123].w);
cb0[132] = float4(GraphValues[124].x, GraphValues[124].y, GraphValues[124].z, GraphValues[124].w);
cb0[133] = float4(GraphValues[125].x, GraphValues[125].y, GraphValues[125].z, GraphValues[125].w);
cb0[134] = float4(GraphValues[126].x, GraphValues[126].y, GraphValues[126].z, GraphValues[126].w);
cb0[135] = float4(GraphValues[127].x, GraphValues_Length.x, GraphValues[127].z, GraphValues[127].w);


	float4 o;

	int4 r0;
	int4 r1;
	int4 r2;
	int3 r3;
	r0 = asint(i.color * cb0[4]);
	r1 = asint(i.color * cb0[5]);
	r2 = asint(i.color * cb0[6]);
	r3.x = asint(i.texcoord.x * cb0[135].y);
	r3.x = asint(floor(asfloat(r3.x)));
	r3.x = (uint)asfloat(r3.x);
	r3.yz = (cb0[7].xy < cb0[r3.x].xx) ? -1 : 0;
	r1 = (r3.z != 0) ? r1 : r2;
	r0 = (r3.y != 0) ? r0 : r1;
	r1.x = asint(i.texcoord.y * 0.300000012);
	r1.x = asint(asfloat(r1.x) / cb0[r3.x].x);
	r1.x = asint(asfloat(r0.w) * asfloat(r1.x));
	r1.y = asint(-(i.texcoord.y) + cb0[r3.x].x);
	r1.z = (cb0[r3.x].x < i.texcoord.y) ? -1 : 0;
	r1.w = asint(cb0[135].y + -1);
	r1.w = asint(1 / asfloat(r1.w));
	r1.w = asint(asfloat(r1.w) * 4);
	r1.y = (asfloat(r1.w) < asfloat(r1.y)) ? -1 : 0;
	r1.x = (r1.y != 0) ? r1.x : r0.w;
	r0.w = (r1.z != 0) ? 0 : r1.x;
	r1.xyz = asint(cb0[7].zyx + float3(-0.0199999996, -0.0199999996, -0.0199999996));
	r1.xyz = (asfloat(r1.xyz) < i.texcoord.yyy) ? -1 : 0;
	r2.xyz = (i.texcoord.yyy < cb0[7].zyx) ? -1 : 0;
	r1.xyz = r1.xyz & r2.xyz;
	r0 = (r1.x != 0) ? int4(1065353216, 1065353216, 1065353216, 1065353216) : r0;
	r0 = (r1.y != 0) ? asint(cb0[5]) : r0;
	r0 = (r1.z != 0) ? asint(cb0[4]) : r0;
	r1.xy = asint(-(i.texcoord.xx) + float2(0.0299999993, 1));
	r1.y = asint(asfloat(r1.y) * 33.3333359);
	r1.x = asint(-(asfloat(r1.x)) * 33.3333359 + 1);
	r1.xy = asint(asfloat(r0.ww) * asfloat(r1.xy));
	r1.z = (0.970000029 < i.texcoord.x) ? -1 : 0;
	r1.y = (r1.z != 0) ? r1.y : r0.w;
	r1.z = (i.texcoord.x < 0.0299999993) ? -1 : 0;
	r0.w = (r1.z != 0) ? r1.x : r1.y;
	r1.x = asint(_MainTex.Sample(sampler__MainTex, i.texcoord.xy));
	r1.yzw = asint(float3(0, 0, 1));
	r0 = asint(asfloat(r0) * asfloat(r1));
	o.xyz = asfloat(r0.www) * asfloat(r0.xyz);
	o.w = asfloat(r0.w);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
