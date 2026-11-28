float4 _pad_cb0[12];
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _ShimmerColor;
float4 _MetallicRSmoothnessA_ST;
float _Cutoff;

SamplerState _s0;
Texture2D<float> _t0;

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
	clip(_t0.Sample(_s0, i.texcoord1.xy * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	return 0;
}
