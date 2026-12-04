float k0;
float k1;
float k2;
float4 _pad_cb0;

Texture2D<float> _t0;
RWTexture2D<float> _u0 : register(u0);

[numthreads(8, 8, 1)]
void main(uint3 sv_dispatchthreadid : SV_DispatchThreadID)
{
	_u0[sv_dispatchthreadid.xy] = 0;
	int t0 = -1;
	while (t0 <= 1) {
		t0 = t0 + 1;
		float t1 = _u0[sv_dispatchthreadid.xy].x;
		int t2 = sv_dispatchthreadid.y;
		float t3 = float3(k0, k1, k2)[t0];
		_u0[sv_dispatchthreadid.xy] = _t0.Load(int3(t0 + sv_dispatchthreadid.x, t2, 0)).x * t3 + t1;
	}
}
