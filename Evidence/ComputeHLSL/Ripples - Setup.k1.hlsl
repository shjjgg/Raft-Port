float4 _pad_cb0[516];
float4 _pad_cb1[516];
float4 Position;
float Force;
int _Scale;
float4 data[512];

RWTexture2D<float> _u0 : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 sv_dispatchthreadid : SV_DispatchThreadID)
{
	if (any(_pad_cb0[sv_dispatchthreadid.x + 4].xy < 0)) return;
	int2 t0;
	t0.x = (uint)(_pad_cb0[sv_dispatchthreadid.x + 4].x);
	uint2 t1 = (uint)(_pad_cb0[sv_dispatchthreadid.x + 4].y);
	t0.y = (uint)(_pad_cb0[sv_dispatchthreadid.x + 4].y);
	float t2 = _u0[t0].x;
	_u0[int2(t0.x, t1.x)] = 0.00999999978 * _pad_cb0[sv_dispatchthreadid.x + 4].z + t2;
}
