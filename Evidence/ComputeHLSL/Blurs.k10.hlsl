float4 _AbsorptionColorPerPixel;
float4 _pad_cb0[2];
float _DensityWeight;
int _FilterSize;

Texture2D<float> _t0;
RWTexture2D<float> _u0 : register(u0);

groupshared float4 g0[256];
groupshared float4 g1[256];

[numthreads(1, 256, 1)]
void main(uint3 sv_dispatchthreadid : SV_DispatchThreadID)
{
	g0[sv_dispatchthreadid.y] = _t0.Load(int3(sv_dispatchthreadid.xy, 0));
	g1[sv_dispatchthreadid.y] = exp((float)sv_dispatchthreadid.y * _AbsorptionColorPerPixel);
	GroupMemoryBarrierWithGroupSync();
	int t0 = sv_dispatchthreadid.y + asint(_pad_cb0[1].y);
	int2 t1 = int2(min((uint)t0, 256), sv_dispatchthreadid.y - asint(_pad_cb0[1].y));
	float4 t2 = 0;
	for (int t3 = t1.y; t3 < t1.x; t3 = t3 + 2) {
		float4 t4 = g1[abs((int)(t3 - sv_dispatchthreadid.y))];
		t2 = t2 + g0[t3] * t4;
	}
	t0 = t0 - 256;
	int t5 = 0;
	while (t5 < t0) {
		float4 t6 = g1[abs((int)(t5 - sv_dispatchthreadid.y))];
		t2 = t2 + g0[t5] * t6;
		t5 = t5 + 2;
	}
	int t7 = t1.y + 256;
	for (int t8 = 255; t8 >= t7; t8 = t8 - 2) {
		float4 t9 = g1[abs((int)(t8 - sv_dispatchthreadid.y))];
		t2 = t2 + g0[t8] * t9;
	}
	_u0[sv_dispatchthreadid.xy] = 0.100000001 * (t2.x / exp2(-14.4269505 * _pad_cb0[1].x));
}
