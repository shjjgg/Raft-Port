Shader "UltimateWater/Foam/Local"
{
    Properties
{
		_MainTex ("", 2D) = "" {}
		_FoamParameters ("", Vector) = (0,0,0,0)
	
        _DisplacementDeltaMap ("DisplacementDeltaMap", 2D) = "white" {}
        _DisplacementDeltaMap1 ("DisplacementDeltaMap1", 2D) = "white" {}
        _DisplacementDeltaMap2 ("DisplacementDeltaMap2", 2D) = "white" {}
        _DisplacementDeltaMap3 ("DisplacementDeltaMap3", 2D) = "white" {}
        _FoamMapPrevious ("FoamMapPrevious", 2D) = "white" {}
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
			ColorMask A
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float4 texcoord : TEXCOORD;
	float2 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
};

Texture2D _DisplacementDeltaMap;
Texture2D _DisplacementDeltaMap1;
Texture2D _DisplacementDeltaMap2;
Texture2D _DisplacementDeltaMap3;
Texture2D _FoamMapPrevious;

SamplerState sampler__DisplacementDeltaMap;
SamplerState sampler__DisplacementDeltaMap1;
SamplerState sampler__DisplacementDeltaMap2;
SamplerState sampler__DisplacementDeltaMap3;
SamplerState sampler__FoamMapPrevious;

float4 _WaterOffsetDelta;
float4 _SurfaceOffset;
float4x4 _WaterProjectorPreviousVP;
float4 _CosTime;
float4 unity_DeltaTime;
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
float4 _FoamParameters;
float4 _WaterTileSizeInv;

VS_OUT vert(float4 position : POSITION)
{
float4 cb0[16];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
cb0[10] = float4(_WaterOffsetDelta.x, _WaterOffsetDelta.y, 0.0, 0.0);
cb0[11] = float4(_SurfaceOffset.x, _SurfaceOffset.y, _SurfaceOffset.z, 0.0);
cb0[12] = float4(_WaterProjectorPreviousVP[0][0], _WaterProjectorPreviousVP[1][0], _WaterProjectorPreviousVP[2][0], _WaterProjectorPreviousVP[3][0]);
cb0[13] = float4(_WaterProjectorPreviousVP[0][1], _WaterProjectorPreviousVP[1][1], _WaterProjectorPreviousVP[2][1], _WaterProjectorPreviousVP[3][1]);
cb0[14] = float4(_WaterProjectorPreviousVP[0][2], _WaterProjectorPreviousVP[1][2], _WaterProjectorPreviousVP[2][2], _WaterProjectorPreviousVP[3][2]);
cb0[15] = float4(_WaterProjectorPreviousVP[0][3], _WaterProjectorPreviousVP[1][3], _WaterProjectorPreviousVP[2][3], _WaterProjectorPreviousVP[3][3]);

float4 cb1[6];
cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
cb1[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
cb1[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);

float4 cb2[4];
cb2[0] = _Time;
cb2[1] = _SinTime;
cb2[2] = _CosTime;
cb2[3] = unity_DeltaTime;

float4 cb3[21];
cb3[0] = glstate_lightmodel_ambient;
cb3[1] = unity_AmbientSky;
cb3[2] = unity_AmbientEquator;
cb3[3] = unity_AmbientGround;
cb3[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = position.x * cb2[0] + position.y * cb2[1] + position.z * cb2[2];
	float4 t1 = t0 + cb2[3];
	float4 t2 = position.w * cb2[3] + t0;
	float2 t3 = t2.xz + cb0[10].xy;
	float4 t4 = t3.x * cb0[12] + t2.y * cb0[13] + t3.y * cb0[14];
	float t5 = 0.5 * (t2.w * cb0[15].w + t4.w);
	float4 t6 = t1.x * cb3[17] + t1.y * cb3[18] + t1.z * cb3[19];
	float t7 = 0.5 * (t1.w * cb3[20].w + t6.w);
	float2 t8 = t2.w * cb0[15].xy + t4.xy;
	o.sv_position = t1.w * cb3[20] + t6;
	o.texcoord = float4(0.5 * (t1.w * cb3[20].x + t6.x) + t7, 0.5 * (t1.w * cb3[20].y + t6.y) * cb1[5].x + t7, t1.w * cb3[20].zw + t6.zw);
	o.texcoord1 = t2.xz + cb0[11].xz;
	o.texcoord2 = float4(0.5 * t8.x + t5, 0.5 * t8.y * cb1[5].x + t5, t2.w * cb0[15].zw + t4.zw);

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[10];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
cb0[6] = _FoamParameters;
cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
cb0[9] = _WaterTileSizeInv;


	float4 o;

	int4 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	r0.xy = (i.texcoord2.xy >= float2(0, 0)) ? -1 : 0;
	r0.zw = (i.texcoord2.ww >= i.texcoord2.xy) ? -1 : 0;
	r0.x = r0.z & r0.x;
	r0.x = r0.y & r0.x;
	r0.x = r0.w & r0.x;
	if (r0.x != 0) {
		r0.xy = asint(i.texcoord2.xy / i.texcoord2.ww);
		r0.x = asint(_FoamMapPrevious.Sample(sampler__FoamMapPrevious, asfloat(r0.xy)));
		r0.yzw = asint(float3(0, 0, 1));
	} else {
		r0.x = 0;
	}
	r0.x = asint(min(asfloat(r0.x), 0.999000013));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.x = asint(1 / asfloat(r0.x));
	r0.x = asint(log2(asfloat(r0.x)));
	r1 = i.texcoord1.xyxy * cb0[9].xxyy;
	r2.x = _DisplacementDeltaMap.Sample(sampler__DisplacementDeltaMap, r1.xy);
	r2.yzw = float3(0, 0, 1);
	r1.x = _DisplacementDeltaMap1.Sample(sampler__DisplacementDeltaMap1, r1.zw);
	r1.yzw = float3(0, 0, 1);
	r1 = r1 + r2;
	r2 = i.texcoord1.xyxy * cb0[9].zzww;
	r3.x = _DisplacementDeltaMap2.Sample(sampler__DisplacementDeltaMap2, r2.xy);
	r3.yzw = float3(0, 0, 1);
	r1 = r1 + r3;
	r2.x = _DisplacementDeltaMap3.Sample(sampler__DisplacementDeltaMap3, r2.zw);
	r2.yzw = float3(0, 0, 1);
	r1 = r1 + r2;
	r0.y = asint(r1.z * r1.x);
	r0.y = asint(r1.y * r1.y + -(asfloat(r0.y)));
	r0.y = asint(asfloat(r0.y) + 0.939999998);
	r0.y = asint(max(asfloat(r0.y), 0));
	r0.y = asint(r1.w * 0.5 + asfloat(r0.y));
	r0.xy = asint(asfloat(r0.xy) * cb0[6].wx);
	r0.x = asint(asfloat(r0.x) * 13.8629436 + asfloat(r0.y));
	r0.x = asint(asfloat(r0.x) * -0.0721347556);
	r0.x = asint(exp2(asfloat(r0.x)));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r0.yz = asint(i.texcoord.xy / i.texcoord.ww);
	r0.yz = asint(asfloat(r0.yz) * float2(2, 2) + float2(-1, -1));
	r0.yz = asint(asfloat(r0.yz) * asfloat(r0.yz));
	r0.yz = asint(asfloat(r0.yz) * asfloat(r0.yz));
	r0.yz = asint(-(asfloat(r0.yz)) * asfloat(r0.yz) + float2(1, 1));
	r0.y = asint(min(asfloat(r0.z), asfloat(r0.y)));
	r0.x = asint(asfloat(r0.y) * asfloat(r0.x));
	o.x = max(asfloat(r0.x), 0);
	o.yzw = float3(0, 0, 0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
