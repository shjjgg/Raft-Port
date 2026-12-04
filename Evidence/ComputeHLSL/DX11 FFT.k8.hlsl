Texture2D<float> _t0;
Texture2D<float> _t1;
RWTexture2D<float> _u0 : register(u0);

groupshared float g0[2][2048];

[numthreads(1024, 1, 1)]
void main(uint3 sv_dispatchthreadid : SV_DispatchThreadID)
{
	int t0 = sv_dispatchthreadid.x * 8;
	g0[0][t0 / 4] = _t0.Load(int3(sv_dispatchthreadid.xy, 0)).x;
	g0[0][t0 / 4 + 1] = _t0.Load(int3(sv_dispatchthreadid.xy, 0)).y;
	int2 t1 = int2(0, 1);
	for (uint t2 = 0; t2 < 8; t2 = t2 + 1) {
		GroupMemoryBarrierWithGroupSync();
		uint2 t3 = (uint2)(_t1.Load(uint3(sv_dispatchthreadid.x, t2, 0)).xy);
		int2 t4 = (4 & 7) | ((t3 << 3) & -8);
		float t5 = g0[t1.x][t4.x / 4];
		float t6 = g0[t1.x][t4.y / 4];
		int2 t7 = t3 * 8;
		float t8 = g0[t1.x][t7.y / 4];
		g0[t1.y][t0 / 4] = _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).z * t8 + g0[t1.x][t7.x / 4] - _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).w * t6;
		g0[t1.y][t0 / 4 + 1] = _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).w * t8 + t5 + _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).z * t6;
		t1.x = t1.y;
		t1.y = t1.x;
	}
	GroupMemoryBarrierWithGroupSync();
	int2 t9 = (uint2)(_t1.Load(int3(sv_dispatchthreadid.x, 8, 0)).xy) * 8;
	float2 t10 = float2(g0[0][t9.y / 4], g0[0][t9.y / 4 + 1]);
	float t11 = _t1.Load(int3(sv_dispatchthreadid.x, 8, 0)).z * t10.x + g0[0][t9.x / 4];
	_u0[sv_dispatchthreadid.xy] = -_t1.Load(int3(sv_dispatchthreadid.x, 8, 0)).w * t10.y + t11;
}
