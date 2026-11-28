float4 _pad_cb0[13];
float _UV_VertexPos_Switch;
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

SamplerState _s0;
Texture2D<float> _t0;

float4 main(float2 texcoord1 : TEXCOORD1) : SV_Target
{
	clip(_t0.Sample(_s0, texcoord1 * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[11].y);
	return 0;
}
