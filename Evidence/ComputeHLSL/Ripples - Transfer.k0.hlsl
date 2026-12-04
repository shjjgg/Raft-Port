float4 _pad_cb0[3];
int From;
int To;
float InvWidth;
float InvHeight;

SamplerState _s0;
SamplerState _s1;
Texture2D<float> _t0;
Texture2D<float> _t1;
RWTexture2D<float> _u0 : register(u0);
RWTexture2D<float> _u1 : register(u1);

[numthreads(8, 1, 1)]
void main(uint3 sv_dispatchthreadid : SV_DispatchThreadID)
{
	float t0 = (float)asint(_pad_cb0[2].x) * _pad_cb0[2].w;
	_u0[float2(sv_dispatchthreadid.x, _pad_cb0[2].y)] = _t0.SampleLevel(_s0, float2((float)sv_dispatchthreadid.x * _pad_cb0[2].z, t0), 0).x;
	_u1[float2(sv_dispatchthreadid.x, _pad_cb0[2].y)] = _t1.SampleLevel(_s1, float2((float)sv_dispatchthreadid.x * _pad_cb0[2].z, t0), 0).x;
}
