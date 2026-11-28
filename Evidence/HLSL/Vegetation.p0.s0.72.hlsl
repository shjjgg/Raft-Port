float4 _pad_cb0[12];
float _UVSwitch;
float _XMultiplier;
float _YMultiplier;
float _ZMultiplier;
float _GreenChannelMultiply;
float _RedChannelMultiply;

SamplerState _s0;
Texture2D<float> _t0;

float4 main(float3 texcoord1 : TEXCOORD1) : SV_Target
{
	clip(_t0.Sample(_s0, texcoord1.xy * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	return 0;
}
