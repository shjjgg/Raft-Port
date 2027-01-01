Shader "TextMeshPro/Distance Field" {

Properties {
	_FaceTex			("Face Texture", 2D) = "white" {}
	_FaceUVSpeedX		("Face UV Speed X", Range(-5, 5)) = 0.0
	_FaceUVSpeedY		("Face UV Speed Y", Range(-5, 5)) = 0.0
	[HDR]_FaceColor		("Face Color", Color) = (1,1,1,1)
	_FaceDilate			("Face Dilate", Range(-1,1)) = 0

	[HDR]_OutlineColor	("Outline Color", Color) = (0,0,0,1)
	_OutlineTex			("Outline Texture", 2D) = "white" {}
	_OutlineUVSpeedX	("Outline UV Speed X", Range(-5, 5)) = 0.0
	_OutlineUVSpeedY	("Outline UV Speed Y", Range(-5, 5)) = 0.0
	_OutlineWidth		("Outline Thickness", Range(0, 1)) = 0
	_OutlineSoftness	("Outline Softness", Range(0,1)) = 0

	_Bevel				("Bevel", Range(0,1)) = 0.5
	_BevelOffset		("Bevel Offset", Range(-0.5,0.5)) = 0
	_BevelWidth			("Bevel Width", Range(-.5,0.5)) = 0
	_BevelClamp			("Bevel Clamp", Range(0,1)) = 0
	_BevelRoundness		("Bevel Roundness", Range(0,1)) = 0

	_LightAngle			("Light Angle", Range(0.0, 6.2831853)) = 3.1416
	[HDR]_SpecularColor	("Specular", Color) = (1,1,1,1)
	_SpecularPower		("Specular", Range(0,4)) = 2.0
	_Reflectivity		("Reflectivity", Range(5.0,15.0)) = 10
	_Diffuse			("Diffuse", Range(0,1)) = 0.5
	_Ambient			("Ambient", Range(1,0)) = 0.5

	_BumpMap 			("Normal map", 2D) = "bump" {}
	_BumpOutline		("Bump Outline", Range(0,1)) = 0
	_BumpFace			("Bump Face", Range(0,1)) = 0

	_ReflectFaceColor	("Reflection Color", Color) = (0,0,0,1)
	_ReflectOutlineColor("Reflection Color", Color) = (0,0,0,1)
	_Cube 				("Reflection Cubemap", Cube) = "black" { /* TexGen CubeReflect */ }
	_EnvMatrixRotation	("Texture Rotation", vector) = (0, 0, 0, 0)


	[HDR]_UnderlayColor	("Border Color", Color) = (0,0,0, 0.5)
	_UnderlayOffsetX	("Border OffsetX", Range(-1,1)) = 0
	_UnderlayOffsetY	("Border OffsetY", Range(-1,1)) = 0
	_UnderlayDilate		("Border Dilate", Range(-1,1)) = 0
	_UnderlaySoftness	("Border Softness", Range(0,1)) = 0

	[HDR]_GlowColor			("Color", Color) = (0, 1, 0, 0.5)
	_GlowOffset			("Offset", Range(-1,1)) = 0
	_GlowInner			("Inner", Range(0,1)) = 0.05
	_GlowOuter			("Outer", Range(0,1)) = 0.05
	_GlowPower			("Falloff", Range(1, 0)) = 0.75

	_WeightNormal		("Weight Normal", float) = 0
	_WeightBold			("Weight Bold", float) = 0.5

	_ShaderFlags		("Flags", float) = 0
	_ScaleRatioA		("Scale RatioA", float) = 1
	_ScaleRatioB		("Scale RatioB", float) = 1
	_ScaleRatioC		("Scale RatioC", float) = 1

	_MainTex			("Font Atlas", 2D) = "white" {}
	_TextureWidth		("Texture Width", float) = 512
	_TextureHeight		("Texture Height", float) = 512
	_GradientScale		("Gradient Scale", float) = 5.0
	_ScaleX				("Scale X", float) = 1.0
	_ScaleY				("Scale Y", float) = 1.0
	_PerspectiveFilter	("Perspective Correction", Range(0, 1)) = 0.875
	_Sharpness			("Sharpness", Range(-1,1)) = 0

	_VertexOffsetX		("Vertex OffsetX", float) = 0
	_VertexOffsetY		("Vertex OffsetY", float) = 0

	_MaskCoord			("Mask Coordinates", vector) = (0, 0, 32767, 32767)
	_ClipRect			("Clip Rect", vector) = (-32767, -32767, 32767, 32767)
	_MaskSoftnessX		("Mask SoftnessX", float) = 0
	_MaskSoftnessY		("Mask SoftnessY", float) = 0

	_StencilComp		("Stencil Comparison", Float) = 8
	_Stencil			("Stencil ID", Float) = 0
	_StencilOp			("Stencil Operation", Float) = 0
	_StencilWriteMask	("Stencil Write Mask", Float) = 255
	_StencilReadMask	("Stencil Read Mask", Float) = 255

	_CullMode			("Cull Mode", Float) = 0
	_ColorMask			("Color Mask", Float) = 15
}

SubShader {

	Tags
	{
		"Queue"="Transparent"
		"IgnoreProjector"="True"
		"RenderType"="Transparent"
	}

	Stencil
	{
		Ref [_Stencil]
		Comp [_StencilComp]
		Pass [_StencilOp]
		ReadMask [_StencilReadMask]
		WriteMask [_StencilWriteMask]
	}

	Cull [_CullMode]
	ZWrite Off
	Lighting Off
	Fog { Mode Off }
	ZTest [unity_GUIZTestMode]
	Blend One OneMinusSrcAlpha
	ColorMask [_ColorMask]

	Pass {
		CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : NORMAL0;
    float4 a2 : COLOR0;
    float4 a3 : TEXCOORD0;
    float4 a4 : TEXCOORD1;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_COLOR0 : COLOR0;
    float4 f_TEXCOORD0 : TEXCOORD0;
    float4 f_TEXCOORD1 : TEXCOORD1;
    float4 f_TEXCOORD2 : TEXCOORD2;
    float4 f_TEXCOORD3 : TEXCOORD3;
    float4 f_TEXCOORD5 : TEXCOORD5;
};
float _FaceDilate;
float _OutlineSoftness;
float _OutlineWidth;
float4x4 _EnvMatrix;
float _WeightNormal;
float _WeightBold;
float _ScaleRatioA;
float _VertexOffsetX;
float _VertexOffsetY;
float4 _ClipRect;
float _MaskSoftnessX;
float _MaskSoftnessY;
float _GradientScale;
float _ScaleX;
float _ScaleY;
float _PerspectiveFilter;
float4 _FaceTex_ST;
float4 _OutlineTex_ST;
float _FaceUVSpeedX;
float _FaceUVSpeedY;
float4 _FaceColor;
float _OutlineUVSpeedX;
float _OutlineUVSpeedY;
float4 _OutlineColor;
Texture2D _MainTex;
SamplerState sampler__MainTex;
Texture2D _OutlineTex;
SamplerState sampler__OutlineTex;
Texture2D _FaceTex;
SamplerState sampler__FaceTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[31];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_FaceDilate, _OutlineSoftness, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_OutlineWidth, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_EnvMatrix[0][0], _EnvMatrix[1][0], _EnvMatrix[2][0], _EnvMatrix[3][0]);
    cb0[12] = float4(_EnvMatrix[0][1], _EnvMatrix[1][1], _EnvMatrix[2][1], _EnvMatrix[3][1]);
    cb0[13] = float4(_EnvMatrix[0][2], _EnvMatrix[1][2], _EnvMatrix[2][2], _EnvMatrix[3][2]);
    cb0[14] = float4(_EnvMatrix[0][3], _EnvMatrix[1][3], _EnvMatrix[2][3], _EnvMatrix[3][3]);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, _WeightNormal, _WeightBold, _ScaleRatioA);
    cb0[23] = float4(0.0, 0.0, _VertexOffsetX, _VertexOffsetY);
    cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[26] = float4(_ClipRect.x, _ClipRect.y, _ClipRect.z, _ClipRect.w);
    cb0[27] = float4(_MaskSoftnessX, _MaskSoftnessY, 0.0, 0.0);
    cb0[28] = float4(_GradientScale, _ScaleX, _ScaleY, _PerspectiveFilter);
    cb0[29] = float4(_FaceTex_ST.x, _FaceTex_ST.y, _FaceTex_ST.z, _FaceTex_ST.w);
    cb0[30] = float4(_OutlineTex_ST.x, _OutlineTex_ST.y, _OutlineTex_ST.z, _OutlineTex_ST.w);
    float4 cb1[7];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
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
    r0.xy = float2((v.a0.x + cb0[23].z), (v.a0.y + cb0[23].w));
    r1.xyzw = float4((r0.y * cb2[1].x), (r0.y * cb2[1].y), (r0.y * cb2[1].z), (r0.y * cb2[1].w));
    r1.xyzw = float4((cb2[0].x * r0.x + r1.x), (cb2[0].y * r0.x + r1.y), (cb2[0].z * r0.x + r1.z), (cb2[0].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[2].x * v.a0.z + r1.x), (cb2[2].y * v.a0.z + r1.y), (cb2[2].z * v.a0.z + r1.z), (cb2[2].w * v.a0.z + r1.w));
    r2.xyzw = float4((r1.x + cb2[3].x), (r1.y + cb2[3].y), (r1.z + cb2[3].z), (r1.w + cb2[3].w));
    r1.xyz = float3((cb2[3].x * v.a0.w + r1.x), (cb2[3].y * v.a0.w + r1.y), (cb2[3].z * v.a0.w + r1.z));
    r1.xyz = float3((-(r1.x) + cb1[4].x), (-(r1.y) + cb1[4].y), (-(r1.z) + cb1[4].z));
    r3.xyzw = float4((r2.y * cb3[18].x), (r2.y * cb3[18].y), (r2.y * cb3[18].z), (r2.y * cb3[18].w));
    r3.xyzw = float4((cb3[17].x * r2.x + r3.x), (cb3[17].y * r2.x + r3.y), (cb3[17].z * r2.x + r3.z), (cb3[17].w * r2.x + r3.w));
    r3.xyzw = float4((cb3[19].x * r2.z + r3.x), (cb3[19].y * r2.z + r3.y), (cb3[19].z * r2.z + r3.z), (cb3[19].w * r2.z + r3.w));
    r2.xyzw = float4((cb3[20].x * r2.w + r3.x), (cb3[20].y * r2.w + r3.y), (cb3[20].z * r2.w + r3.z), (cb3[20].w * r2.w + r3.w));
    o.f_SV_Position.xyzw = float4(r2.x, r2.y, r2.z, r2.w);
    o.f_COLOR0.xyzw = float4(v.a2.x, v.a2.y, v.a2.z, v.a2.w);
    o.f_TEXCOORD0.xy = float2(v.a3.x, v.a3.y);
    r2.x = ((v.a1.x * cb2[4].x) + (v.a1.y * cb2[4].y) + (v.a1.z * cb2[4].z));
    r2.y = ((v.a1.x * cb2[5].x) + (v.a1.y * cb2[5].y) + (v.a1.z * cb2[5].z));
    r2.z = ((v.a1.x * cb2[6].x) + (v.a1.y * cb2[6].y) + (v.a1.z * cb2[6].z));
    r0.z = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r0.z = rsqrt(r0.z);
    r2.xyz = float3((r0.z * r2.x), (r0.z * r2.y), (r0.z * r2.z));
    r0.z = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.z = rsqrt(r0.z);
    r3.xyz = float3((r0.z * r1.x), (r0.z * r1.y), (r0.z * r1.z));
    r0.z = ((r2.x * r3.x) + (r2.y * r3.y) + (r2.z * r3.z));
    r2.xy = float2((cb1[6].y * cb3[6].x), (cb1[6].y * cb3[6].y));
    r2.xy = float2((cb3[5].x * cb1[6].x + r2.x), (cb3[5].y * cb1[6].x + r2.y));
    r2.xy = float2((abs(r2.x) * cb0[28].y), (abs(r2.y) * cb0[28].z));
    r2.xy = float2((r2.w / r2.x), (r2.w / r2.y));
    r0.w = ((r2.x * r2.x) + (r2.y * r2.y));
    r2.xy = float2((cb0[27].x * 0.25 + r2.x), (cb0[27].y * 0.25 + r2.y));
    o.f_TEXCOORD2.zw = float2((0.25 / r2.x), (0.25 / r2.y));
    r0.w = rsqrt(r0.w);
    r1.w = (abs(v.a4.y) * cb0[28].x);
    r0.w = (r0.w * r1.w);
    r1.w = (r0.w * 1.5);
    r2.x = (-(cb0[28].w) + 1.0);
    r2.x = (abs(r1.w) * r2.x);
    r0.w = (r0.w * 1.5 + -(r2.x));
    r0.z = (abs(r0.z) * r0.w + r2.x);
    r0.w = asfloat((((cb3[8].w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r2.y = ((asuint(r0.w) != 0u) ? r0.z : r1.w);
    r0.z = asfloat((((0.0) >= (v.a4.y)) ? 0xFFFFFFFFu : 0u));
    r0.z = asfloat((asuint(r0.z) & asuint(1.0)));
    r0.w = (-(cb0[22].y) + cb0[22].z);
    r0.z = (r0.z * r0.w + cb0[22].y);
    r0.z = (r0.z * 0.25 + cb0[4].x);
    r0.z = (r0.z * cb0[22].w);
    r2.w = (r0.z * 0.5);
    o.f_TEXCOORD1.yw = float2(r2.y, r2.w);
    r0.w = (0.5 / r2.y);
    r1.w = (-(cb0[6].x) * cb0[22].w + 1.0);
    r1.w = (-(cb0[4].y) * cb0[22].w + r1.w);
    r1.w = (r1.w * 0.5 + -(r0.w));
    o.f_TEXCOORD1.x = (-(r0.z) * 0.5 + r1.w);
    r0.z = (-(r0.z) * 0.5 + 0.5);
    o.f_TEXCOORD1.z = (r0.w + r0.z);
    r2.xyzw = float4(max(cb0[26].x, -20000000000.0), max(cb0[26].y, -20000000000.0), max(cb0[26].z, -20000000000.0), max(cb0[26].w, -20000000000.0));
    r2.xyzw = float4(min(r2.x, 20000000000.0), min(r2.y, 20000000000.0), min(r2.z, 20000000000.0), min(r2.w, 20000000000.0));
    r0.xy = float2((r0.x * 2.0 + -(r2.x)), (r0.y * 2.0 + -(r2.y)));
    o.f_TEXCOORD2.xy = float2((-(r2.z) + r0.x), (-(r2.w) + r0.y));
    r0.xyz = float3((r1.y * cb0[12].x), (r1.y * cb0[12].y), (r1.y * cb0[12].z));
    r0.xyz = float3((cb0[11].x * r1.x + r0.x), (cb0[11].y * r1.x + r0.y), (cb0[11].z * r1.x + r0.z));
    o.f_TEXCOORD3.xyz = float3((cb0[13].x * r1.z + r0.x), (cb0[13].y * r1.z + r0.y), (cb0[13].z * r1.z + r0.z));
    r0.x = (v.a4.x * 0.000244140625);
    r0.z = floor(r0.x);
    r0.w = (-(r0.z) * 4096.0 + v.a4.x);
    r0.xy = float2((r0.z * 0.001953125), (r0.w * 0.001953125));
    o.f_TEXCOORD5.xy = float2((r0.x * cb0[29].x + cb0[29].z), (r0.y * cb0[29].y + cb0[29].w));
    o.f_TEXCOORD5.zw = float2((r0.x * cb0[30].x + cb0[30].z), (r0.y * cb0[30].y + cb0[30].w));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[23];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(_FaceUVSpeedX, _FaceUVSpeedY, 0.0, 0.0);
    cb0[3] = float4(_FaceColor.x, _FaceColor.y, _FaceColor.z, _FaceColor.w);
    cb0[4] = float4(0.0, _OutlineSoftness, _OutlineUVSpeedX, _OutlineUVSpeedY);
    cb0[5] = float4(_OutlineColor.x, _OutlineColor.y, _OutlineColor.z, _OutlineColor.w);
    cb0[6] = float4(_OutlineWidth, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, _ScaleRatioA);
    float4 cb1[1];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (r0.w + -(i.f_TEXCOORD1.x));
    r0.y = (-(r0.w) + i.f_TEXCOORD1.z);
    r0.x = asfloat((((r0.x) < (0.0)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.x) != 0u) discard;
    r0.x = (cb0[6].x * cb0[22].w);
    r0.x = (r0.x * i.f_TEXCOORD1.y);
    r0.z = min(r0.x, 1.0);
    r0.x = (r0.x * 0.5);
    r0.z = sqrt(r0.z);
    r0.w = saturate((r0.y * i.f_TEXCOORD1.y + r0.x));
    r0.x = (r0.y * i.f_TEXCOORD1.y + -(r0.x));
    r0.y = (r0.z * r0.w);
    r0.zw = float2((cb0[4].z * cb1[0].y + i.f_TEXCOORD5.z), (cb0[4].w * cb1[0].y + i.f_TEXCOORD5.w));
    _smp = _OutlineTex.Sample(sampler__OutlineTex, float2(r0.z, r0.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyzw = float4((r1.x * cb0[5].x), (r1.y * cb0[5].y), (r1.z * cb0[5].z), (r1.w * cb0[5].w));
    r1.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
    r2.xyz = float3((i.f_COLOR0.x * cb0[3].x), (i.f_COLOR0.y * cb0[3].y), (i.f_COLOR0.z * cb0[3].z));
    r0.zw = float2((cb0[2].x * cb1[0].y + i.f_TEXCOORD5.x), (cb0[2].y * cb1[0].y + i.f_TEXCOORD5.y));
    _smp = _FaceTex.Sample(sampler__FaceTex, float2(r0.z, r0.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyz = float3((r2.x * r3.x), (r2.y * r3.y), (r2.z * r3.z));
    r3.w = (r3.w * cb0[3].w);
    r3.xyz = float3((r2.x * r3.w), (r2.y * r3.w), (r2.z * r3.w));
    r1.xyzw = float4((r1.x + -(r3.x)), (r1.y + -(r3.y)), (r1.z + -(r3.z)), (r1.w + -(r3.w)));
    r1.xyzw = float4((r0.y * r1.x + r3.x), (r0.y * r1.y + r3.y), (r0.y * r1.z + r3.z), (r0.y * r1.w + r3.w));
    r0.y = (cb0[4].y * cb0[22].w);
    r0.z = (r0.y * i.f_TEXCOORD1.y);
    r0.y = (r0.y * i.f_TEXCOORD1.y + 1.0);
    r0.x = (r0.z * 0.5 + r0.x);
    r0.x = saturate((r0.x / r0.y));
    r0.x = (-(r0.x) + 1.0);
    r0.xyzw = float4((r0.x * r1.x), (r0.x * r1.y), (r0.x * r1.z), (r0.x * r1.w));
    o0.xyzw = float4((r0.x * i.f_COLOR0.w), (r0.y * i.f_COLOR0.w), (r0.z * i.f_COLOR0.w), (r0.w * i.f_COLOR0.w));
    return o0;
}

            ENDCG
	}
}

Fallback "TextMeshPro/Mobile/Distance Field"
CustomEditor "TMPro.EditorUtilities.TMP_SDFShaderGUI"
}
