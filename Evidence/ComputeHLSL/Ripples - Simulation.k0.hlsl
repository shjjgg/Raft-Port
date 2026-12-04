float4 _pad_cb0[5];
float Propagation;
float Damping;
float Gain;
float HeightOffset;
float HeightGain;
float2 SizeInv;
int2 Size;

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
RWTexture2D<float> _u0 : register(u0);
RWTexture2D<float> _u1 : register(u1);

[numthreads(8, 8, 1)]
void main(uint3 sv_dispatchthreadid : SV_DispatchThreadID)
{
	if (sv_dispatchthreadid.y == _pad_cb0[4].y || sv_dispatchthreadid.x == _pad_cb0[4].x || any(sv_dispatchthreadid.xy == 0)) return;
	float2 t0 = (float2)sv_dispatchthreadid.xy * _pad_cb0[3].zw;
	float t1 = _t2.SampleLevel(_s2, t0, 0).x;
	if (t1 != 0 && t1 > 0) return;
	float4 t3 = _t1.SampleLevel(_s0, t0, 0);
	int t2 = sv_dispatchthreadid.y + 1;
	float2 t4 = float2(_t0.SampleLevel(_s1, t0, 0).w, lerp(0.5 * (lerp(_u0[sv_dispatchthreadid.xy].x, _u0[sv_dispatchthreadid.xy + int2(1, 0)].x, _pad_cb0[2].x) + lerp(_u0[sv_dispatchthreadid.xy].x, _u0[sv_dispatchthreadid.xy + int2(-1, 0)].x, _pad_cb0[2].x) + lerp(_u0[sv_dispatchthreadid.xy].x, _u0[int2(sv_dispatchthreadid.x, t2)].x, _pad_cb0[2].x) + lerp(_u0[sv_dispatchthreadid.xy].x, _u0[sv_dispatchthreadid.xy + int2(0, -1)].x, _pad_cb0[2].x)) - _u1[sv_dispatchthreadid.xy].x, 0, _pad_cb0[2].y));
	_u1[sv_dispatchthreadid.xy] = t4.y;
	if (abs(t4.x) > 0.00100000005 && abs(t3.w) > 0.00100000005) {
		float t5 = abs(t3.w) * _pad_cb0[3].x + _pad_cb0[2].w;
		float t6 = 0.100000001 * _pad_cb0[2].z / (t5 * (t5 * t5 * (t5 * t5)));
		_u1[sv_dispatchthreadid.xy] = t6 * length(t3.xyz) + t4.y;
	}
}
