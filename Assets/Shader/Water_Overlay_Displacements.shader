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
struct VS_IN
{
	float4 position : POSITION;
	float4 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

struct PS_OUT
{
	float4 sv_target : SV_Target;
	float4 sv_target1 : SV_Target1;
	float4 sv_target2 : SV_Target2;
};

Texture2D _SimulationMatrix;

SamplerState sampler__SimulationMatrix;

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
float4 _Amplitude;
float4 _Spread;
float4 _Multiplier;
float4 _Fadeout;
float4 _FadePower;

VS_OUT vert(VS_IN i)
{
float4 cb0[4];
cb0[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
cb0[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
cb0[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
cb0[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

float4 cb1[21];
cb1[0] = glstate_lightmodel_ambient;
cb1[1] = unity_AmbientSky;
cb1[2] = unity_AmbientEquator;
cb1[3] = unity_AmbientGround;
cb1[4] = unity_IndirectSpecColor;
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


	VS_OUT o;

	float4 t0 = i.position.x * cb0[0] + i.position.y * cb0[1] + i.position.z * cb0[2] + cb0[3];
	o.sv_position = t0.x * cb1[17] + t0.y * cb1[18] + t0.z * cb1[19] + t0.w * cb1[20];
	o.texcoord = i.texcoord.xy;

	return o;

}

PS_OUT frag(VS_OUT i)
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
cb0[3] = float4(_Amplitude.x, _Spread.x, _Multiplier.x, _Fadeout.x);
cb0[4] = float4(_FadePower.x, 0.0, 0.0, 0.0);


	PS_OUT o;

	int2 r0;
	float4 r1;
	float4 r2;
	float4 r3;
	float4 r4;
	r0 = asint(i.texcoord.xy + float2(-0.5, -0.5));
	r0.x = asint(dot(asfloat(r0.xy), asfloat(r0.xy)));
	r0.x = asint(sqrt(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) + asfloat(r0.x));
	r0.x = asint(min(asfloat(r0.x), 1));
	r0.x = asint(log2(asfloat(r0.x)));
	r0.x = asint(asfloat(r0.x) * cb0[4].x);
	r0.x = asint(exp2(asfloat(r0.x)));
	r0.x = asint(-(asfloat(r0.x)) + 1);
	r1.x = _SimulationMatrix.Sample(sampler__SimulationMatrix, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	r1.y = r1.x * cb0[3].x;
	r1.xzw = float3(0, 0, 0);
	r2 = asfloat(r0.x) * r1.wyww;
	r0.y = (0 != cb0[3].w) ? -1 : 0;
	o.sv_target = (r0.y != 0) ? r2 : r1;
	r1.y = -(cb0[3].y);
	r1.xz = float2(0, 0);
	r2 = r1.yxxy + i.texcoord.xyxy;
	r3.x = _SimulationMatrix.Sample(sampler__SimulationMatrix, r2.xy);
	r3.yzw = float3(0, 0, 1);
	r2.x = _SimulationMatrix.Sample(sampler__SimulationMatrix, r2.zw);
	r2.yzw = float3(0, 0, 1);
	r1.w = cb0[3].y;
	r1 = r1.wzzw + i.texcoord.xyxy;
	r4.x = _SimulationMatrix.Sample(sampler__SimulationMatrix, r1.xy);
	r4.yzw = float3(0, 0, 1);
	r1.x = _SimulationMatrix.Sample(sampler__SimulationMatrix, r1.zw);
	r1.yzw = float3(0, 0, 1);
	r1.y = -(r2.x) + r1.x;
	r1.x = -(r3.x) + r4.x;
	r1.zw = float2(0, 0);
	r1 = r1 * cb0[3].z;
	r2 = asfloat(r0.x) * r1.xyww;
	o.sv_target1 = (r0.y != 0) ? r2 : r1;
	o.sv_target2 = float4(0, 0, 0, 0);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
