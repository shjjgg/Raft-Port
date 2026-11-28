float _pad[12];
float _LightColor0;
float _Normal_ST;
float _Diffuse_ST;
float _ShimmerColor;
float _MetallicRSmoothnessA_ST;
float _Cutoff;

SamplerState _s0;
Texture2D<float> $Globals;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float3 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 texcoord4 : TEXCOORD4;
	float4 color : COLOR;
};

float4 main(PS_IN i) : SV_Target
{
	clip($Globals.Sample(_s0, i.texcoord1.xy * _pad[7].xy + _pad[7].zw).w - _pad[10].x);
	return 0;
}
