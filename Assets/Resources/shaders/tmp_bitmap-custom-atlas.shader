Shader "TextMeshPro/Bitmap Custom Atlas" {

Properties {
	_MainTex		("Font Atlas", 2D) = "white" {}
	_FaceTex		("Font Texture", 2D) = "white" {}
	[HDR]_FaceColor	("Text Color", Color) = (1,1,1,1)

	_VertexOffsetX	("Vertex OffsetX", float) = 0
	_VertexOffsetY	("Vertex OffsetY", float) = 0
	_MaskSoftnessX	("Mask SoftnessX", float) = 0
	_MaskSoftnessY	("Mask SoftnessY", float) = 0

	_ClipRect("Clip Rect", vector) = (-32767, -32767, 32767, 32767)
	_Padding		("Padding", float) = 0

	_StencilComp("Stencil Comparison", Float) = 8
	_Stencil("Stencil ID", Float) = 0
	_StencilOp("Stencil Operation", Float) = 0
	_StencilWriteMask("Stencil Write Mask", Float) = 255
	_StencilReadMask("Stencil Read Mask", Float) = 255

	_CullMode("Cull Mode", Float) = 0
	_ColorMask("Color Mask", Float) = 15
}

SubShader{

	Tags { "Queue" = "Transparent" "IgnoreProjector" = "True" "RenderType" = "Transparent" }

	Stencil
	{
		Ref[_Stencil]
		Comp[_StencilComp]
		Pass[_StencilOp]
		ReadMask[_StencilReadMask]
		WriteMask[_StencilWriteMask]
	}


	Lighting Off
	Cull [_CullMode]
	ZTest [unity_GUIZTestMode]
	ZWrite Off
	Fog { Mode Off }
	Blend SrcAlpha OneMinusSrcAlpha
	ColorMask[_ColorMask]

	Pass {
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
    float4 f_COLOR0 : COLOR0;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
};
float4 _FaceTex_ST;
float4 _FaceColor;
float _VertexOffsetX;
float _VertexOffsetY;
float4 _ClipRect;
float _MaskSoftnessX;
float _MaskSoftnessY;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _FaceTex;
SamplerState sampler__FaceTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[7];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_FaceTex_ST.x, _FaceTex_ST.y, _FaceTex_ST.z, _FaceTex_ST.w);
    cb0[3] = float4(_FaceColor.x, _FaceColor.y, _FaceColor.z, _FaceColor.w);
    cb0[4] = float4(_VertexOffsetX, _VertexOffsetY, 0.0, 0.0);
    cb0[5] = float4(_ClipRect.x, _ClipRect.y, _ClipRect.z, _ClipRect.w);
    cb0[6] = float4(_MaskSoftnessX, _MaskSoftnessY, 0.0, 0.0);
    float4 cb1[7];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    float4 cb2[4];
    cb2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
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
    r0.x = (v.a0.w * 0.5);
    r0.xy = float2((r0.x / cb1[6].x), (r0.x / cb1[6].y));
    r0.zw = float2((v.a0.x + cb0[4].x), (v.a0.y + cb0[4].y));
    r0.xy = float2((r0.x + r0.z), (r0.y + r0.w));
    r1.xyzw = float4((r0.y * cb2[1].x), (r0.y * cb2[1].y), (r0.y * cb2[1].z), (r0.y * cb2[1].w));
    r1.xyzw = float4((cb2[0].x * r0.x + r1.x), (cb2[0].y * r0.x + r1.y), (cb2[0].z * r0.x + r1.z), (cb2[0].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[2].x * v.a0.z + r1.x), (cb2[2].y * v.a0.z + r1.y), (cb2[2].z * v.a0.z + r1.z), (cb2[2].w * v.a0.z + r1.w));
    r1.xyzw = float4((r1.x + cb2[3].x), (r1.y + cb2[3].y), (r1.z + cb2[3].z), (r1.w + cb2[3].w));
    r2.xyzw = float4((r1.y * cb3[18].x), (r1.y * cb3[18].y), (r1.y * cb3[18].z), (r1.y * cb3[18].w));
    r2.xyzw = float4((cb3[17].x * r1.x + r2.x), (cb3[17].y * r1.x + r2.y), (cb3[17].z * r1.x + r2.z), (cb3[17].w * r1.x + r2.w));
    r2.xyzw = float4((cb3[19].x * r1.z + r2.x), (cb3[19].y * r1.z + r2.y), (cb3[19].z * r1.z + r2.z), (cb3[19].w * r1.z + r2.w));
    r1.xyzw = float4((cb3[20].x * r1.w + r2.x), (cb3[20].y * r1.w + r2.y), (cb3[20].z * r1.w + r2.z), (cb3[20].w * r1.w + r2.w));
    r0.zw = float2((r1.x / r1.w), (r1.y / r1.w));
    r1.xy = float2((cb1[6].x * 0.5), (cb1[6].y * 0.5));
    r0.zw = float2((r0.z * r1.x), (r0.w * r1.y));
    r0.zw = float2(round(r0.z), round(r0.w));
    r0.zw = float2((r0.z / r1.x), (r0.w / r1.y));
    o.f_SV_Position.xy = float2((r1.w * r0.z), (r1.w * r0.w));
    o.f_SV_Position.zw = float2(r1.z, r1.w);
    o.f_COLOR0.xyzw = float4((v.a1.x * cb0[3].x), (v.a1.y * cb0[3].y), (v.a1.z * cb0[3].z), (v.a1.w * cb0[3].w));
    r0.z = (v.a3.x * 0.000244140625);
    r0.z = floor(r0.z);
    r0.w = (-(r0.z) * 4096.0 + v.a3.x);
    r0.zw = float2((r0.z * cb0[2].x), (r0.w * cb0[2].y));
    o.f_TEXCOORD1.zw = float2((r0.z * 0.001953125 + cb0[2].z), (r0.w * 0.001953125 + cb0[2].w));
    o.f_TEXCOORD1.xy = float2(v.a2.x, v.a2.y);
    r2.xyzw = float4(max(cb0[5].x, -20000000000.0), max(cb0[5].y, -20000000000.0), max(cb0[5].z, -20000000000.0), max(cb0[5].w, -20000000000.0));
    r2.xyzw = float4(min(r2.x, 20000000000.0), min(r2.y, 20000000000.0), min(r2.z, 20000000000.0), min(r2.w, 20000000000.0));
    r0.xy = float2((r0.x * 2.0 + -(r2.x)), (r0.y * 2.0 + -(r2.y)));
    o.f_TEXCOORD2.xy = float2((-(r2.z) + r0.x), (-(r2.w) + r0.y));
    r0.z = (cb1[6].x * cb3[5].x);
    r0.w = (cb1[6].y * cb3[6].y);
    r0.xy = float2((r1.w / abs(r0.z)), (r1.w / abs(r0.w)));
    r0.xy = float2((cb0[6].x * 0.25 + r0.x), (cb0[6].y * 0.25 + r0.y));
    o.f_TEXCOORD2.zw = float2((0.25 / r0.x), (0.25 / r0.y));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _FaceTex.Sample(sampler__FaceTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyzw = float4((r0.x * r1.x), (r0.y * r1.y), (r0.z * r1.z), (r0.w * r1.w));
    o0.xyzw = float4((r0.x * i.f_COLOR0.x), (r0.y * i.f_COLOR0.y), (r0.z * i.f_COLOR0.z), (r0.w * i.f_COLOR0.w));
    return o0;
}

            ENDCG
	}
}

	CustomEditor "TMPro.EditorUtilities.TMP_BitmapShaderGUI"
}
