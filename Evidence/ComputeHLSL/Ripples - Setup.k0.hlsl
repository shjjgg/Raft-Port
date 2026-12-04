float4 _pad_cb0[516];
float4 _pad_cb1[516];
float4 Position;
float Force;
int _Scale;

RWTexture2D<float> _u0 : register(u0);

[numthreads(1, 1, 1)]
void main()
{
	int2 t0 = int2(-_pad_cb0[3].y, asint(_pad_cb0[3].y) * asint(_pad_cb0[3].y));
	for (int t1 = t0.x; _pad_cb0[3].y >= t1; t1 = t1 + 1) {
		int t2 = (uint)((float)t1 + _pad_cb0[2].x);
		for (int t3 = t0.x; _pad_cb0[3].y >= t3; t3 = t3 + 1) {
			if (t0.y >= dot(float2(t1, t3), float2(t1, t3))) {
				int t4 = (uint)((float)t3 + _pad_cb0[2].y);
				_u0[int2(t2, (uint)((float)t3 + _pad_cb0[2].y))] = 0.00999999978 * _pad_cb0[3].x + _u0[int2(t2, t4)].x;
			}
		}
	}
}
