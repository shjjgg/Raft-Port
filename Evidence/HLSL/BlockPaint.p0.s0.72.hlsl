float _pad[13];
float _UV_VertexPos_Switch;
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

SamplerState _s0;
Texture2D<float> $Globals;

float4 main(float2 texcoord1 : TEXCOORD1) : SV_Target
{
	clip($Globals.Sample(_s0, texcoord1 * _pad[7].xy + _pad[7].zw).w - _pad[11].y);
	return 0;
}
