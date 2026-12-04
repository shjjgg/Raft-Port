Texture2D<float> _t0;
Texture2D<float> _t1;
RWTexture2D<float> _u0 : register(u0);

groupshared float g0[2][4096];

[numthreads(1024, 1, 1)]
void main(uint3 sv_dispatchthreadid : SV_DispatchThreadID)
{
	int t0 = sv_dispatchthreadid.x * 16;
	g0[0][t0 / 4] = _t0.Load(int3(sv_dispatchthreadid.yx, 0)).x;
	g0[0][t0 / 4 + 1] = _t0.Load(int3(sv_dispatchthreadid.yx, 0)).y;
	g0[0][t0 / 4 + 2] = _t0.Load(int3(sv_dispatchthreadid.yx, 0)).z;
	g0[0][t0 / 4 + 3] = _t0.Load(int3(sv_dispatchthreadid.yx, 0)).w;
	int2 t1 = int2(0, 1);
	for (uint t2 = 0; t2 < 8; t2 = t2 + 1) {
		GroupMemoryBarrierWithGroupSync();
		uint2 t3 = (uint2)(_t1.Load(uint3(sv_dispatchthreadid.x, t2, 0)).xy);
		float3 t4 = float3(g0[t1.x][((4 & 15) | ((t3.y << 4) & -16)) / 4], g0[t1.x][((12 & 15) | ((t3.y << 4) & -16)) / 4], g0[t1.x][((8 & 15) | ((t3.y << 4) & -16)) / 4]);
		float t5 = g0[t1.x][((12 & 15) | ((t3.x << 4) & -16)) / 4];
		uint t6 = (uint)(_t1.Load(uint3(sv_dispatchthreadid.x, t2, 0)).x);
		float t7 = -_t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).w;
		float t8 = g0[t1.x][((4 & 15) | ((t6 << 4) & -16)) / 4];
		float t9 = g0[t1.x][((8 & 15) | ((t6 << 4) & -16)) / 4];
		int2 t10 = t3 * 16;
		float t11 = g0[t1.x][t10.y / 4];
		g0[t1.y][t0 / 4] = _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).z * t11 + g0[t1.x][t10.x / 4] + t7 * t4.x;
		g0[t1.y][t0 / 4 + 1] = _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).w * t11 + t8 + _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).z * t4.x;
		g0[t1.y][t0 / 4 + 2] = _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).z * t4.z + t9 + t7 * t4.y;
		g0[t1.y][t0 / 4 + 3] = _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).w * t4.z + t5 + _t1.Load(int3(sv_dispatchthreadid.x, t2, 0)).z * t4.y;
		t1.x = t1.y;
		t1.y = t1.x;
	}
	GroupMemoryBarrierWithGroupSync();
	uint2 t12 = (uint2)(_t1.Load(uint3(sv_dispatchthreadid.x, 8, 0)).xy);
	float t13 = g0[0][((8 & 15) | ((t12.x << 4) & -16)) / 4];
	int2 t14 = t12 * 16;
	float2 t15 = float2(g0[0][t14.y / 4], g0[0][t14.y / 4 + 1]);
	float t16 = g0[0][t14.x / 4];
	_u0[sv_dispatchthreadid.yx] = _t1.Load(int3(sv_dispatchthreadid.x, 8, 0)).z * t15.x + t16 - _t1.Load(int3(sv_dispatchthreadid.x, 8, 0)).w * t15.y;
}
