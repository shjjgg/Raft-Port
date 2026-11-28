float4 _pad_cb0[12];
float4 _LightColor0;
float4 _Normal_ST;
float4 _Diffuse_ST;
float4 _ShimmerColor;
float4 _MetallicRSmoothnessA_ST;
float _Cutoff;

cbuffer UnityPerCamera : register(b1)
{
	float4 _Time : packoffset(c0);
	float4 _pad_cb1[9] : packoffset(c0);
	float3 _WorldSpaceCameraPos : packoffset(c4);
	float4 _ProjectionParams : packoffset(c5);
};

cbuffer UnityLighting : register(b2)
{
	float4 _WorldSpaceLightPos0 : packoffset(c0);
	float4 _pad_cb2[48] : packoffset(c0);
	float4 unity_OcclusionMaskSelector : packoffset(c46);
};

cbuffer UnityReflectionProbes : register(b3)
{
	float4 unity_SpecCube0_BoxMax : packoffset(c0);
	float4 _pad_cb3[8] : packoffset(c0);
	float4 unity_SpecCube0_BoxMin : packoffset(c1);
	float4 unity_SpecCube0_ProbePosition : packoffset(c2);
	float4 unity_SpecCube0_HDR : packoffset(c3);
	float4 unity_SpecCube1_BoxMax : packoffset(c4);
	float4 unity_SpecCube1_BoxMin : packoffset(c5);
	float4 unity_SpecCube1_ProbePosition : packoffset(c6);
	float4 unity_SpecCube1_HDR : packoffset(c7);
};

cbuffer UnityProbeVolume : register(b4)
{
	float4 unity_ProbeVolumeParams : packoffset(c0);
	float4 _pad_cb4[7] : packoffset(c0);
	row_major float4x4 unity_ProbeVolumeWorldToObject : packoffset(c1);
	float3 unity_ProbeVolumeSizeInv : packoffset(c5);
	float3 unity_ProbeVolumeMin : packoffset(c6);
};

SamplerState _s0;
SamplerState _s1;
SamplerState _s2;
SamplerState _s3;
SamplerState _s4;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
TextureCube<float> _t3;
TextureCube<float> _t4;
Texture3D<float> _t5;

struct PS_IN
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
	float texcoord4 : TEXCOORD4;
	float4 texcoord1 : TEXCOORD1;
	float4 texcoord2 : TEXCOORD2;
	float4 texcoord3 : TEXCOORD3;
	float4 color : COLOR;
	float3 texcoord5 : TEXCOORD5;
	float4 texcoord7 : TEXCOORD7;
	float4 texcoord8 : TEXCOORD8;
};

float4 main(PS_IN i) : SV_Target
{
	float t8 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
	float2 t10 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
	float2 t0 = 2 * float2(_t0.Sample(_s2, t10).x * _t0.Sample(_s2, t10).w, _t0.Sample(_s2, t10).y) - 1;
	float t11 = sqrt(1 - min(dot(t0, t0), 1));
	float3 t12 = _t1.Sample(_s3, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	float2 t13 = _t2.Sample(_s4, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
	float t2 = 1 / length(t1);
	float t5 = t1.x * t2;
	float t4 = t1.y * t2;
	float t3 = t1.z * t2;
	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
	float t7 = t6 * (t6 * t6);
	float3 t14 = t7 * (t8 * (t9 * _pad_cb0[8].xyz)) * i.color.z;
	clip(_t1.Sample(_s3, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	float4 t15;
	if (unity_ProbeVolumeParams.x == 1) {
		float3 t16 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
		float t17 = max(0.25 * t16.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
		float2 t18 = t16.yz * _pad_cb4[5].yz;
		t15 = _t5.Sample(_s1, float3(t17, t18));
	} else {
		t15 = 1;
	}
	float t19 = dot(i.texcoord1.xyz, float3(t0, t11));
	float t20 = dot(i.texcoord2.xyz, float3(t0, t11));
	float t21 = dot(i.texcoord3.xyz, float3(t0, t11));
	float t22 = saturate(dot(_pad_cb2[46], t15));
	t0 = normalize(float3(t19, t20, t21)).xy;
	t11 = normalize(float3(t19, t20, t21)).z;
	float3 t23 = reflect(-float3(t5, t4, t3), float3(t0, t11));
	float3 t24 = t22 * _pad_cb0[2].xyz;
	float t25 = 1 - t13.y;
	float3 t26;
	if (unity_ProbeVolumeParams.x == 1) {
		float3 t27 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
		float t28 = clamp(0.25 * t27.x * _pad_cb4[5].x, 0.5 * unity_ProbeVolumeParams.z, -0.5 * unity_ProbeVolumeParams.z + 0.25);
		float2 t29 = t28 + float2(0.25, 0.5);
		float2 t30 = t27.yz * _pad_cb4[5].yz;
		float4 t31 = _t5.Sample(_s1, float3(t29.x, t30));
		float4 t32 = _t5.Sample(_s1, float3(t29.y, t30));
		float4 t33 = _t5.Sample(_s1, float3(t28, t30));
		t26 = float3(dot(t33, float4(t0, t11, 1)), dot(t31, float4(t0, t11, 1)), dot(t32, float4(t0, t11, 1)));
	} else {
		t26 = float3(dot(_pad_cb2[39], float4(t0, t11, 1)), dot(_pad_cb2[40], float4(t0, t11, 1)), dot(_pad_cb2[41], float4(t0, t11, 1)));
	}
	float3 t34 = max(t26 + i.texcoord5, 0);
	float3 t35;
	if (_pad_cb3[2].w > 0) {
		float3 t36 = normalize(t23);
		float t37 = min(t36.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t36.z : (_pad_cb3[1].z - i.texcoord3.w) / t36.z, min(t36.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t36.y : (_pad_cb3[1].y - i.texcoord2.w) / t36.y, t36.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t36.x : (_pad_cb3[1].x - i.texcoord1.w) / t36.x));
		t35 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t36 * t37;
	} else {
		t35 = t23;
	}
	float t38 = 6 * ((-0.699999988 * t25 + 1.70000005) * t25);
	float4 t40 = _t3.SampleLevel(_s0, t35, t38);
	float3 t41 = t40.xyz;
	float t39 = pow(_pad_cb3[3].w * (t40.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
	float3 t42 = t39 * t40.xyz;
	if (_pad_cb3[1].w < 0.999989986) {
		if (_pad_cb3[6].w > 0) {
			float3 t43 = normalize(t23);
			float t44 = min(t43.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t43.z : (_pad_cb3[5].z - i.texcoord3.w) / t43.z, min(t43.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t43.y : (_pad_cb3[5].y - i.texcoord2.w) / t43.y, t43.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t43.x : (_pad_cb3[5].x - i.texcoord1.w) / t43.x));
			t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t43 * t44;
		}
		float4 t45 = _t4.SampleLevel(_s0, t23, t38);
		float t46 = pow(_pad_cb3[7].w * (t45.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
		t42 = lerp(t45.xyz * t46, t39 * t41, _pad_cb3[1].w);
	}
	float t47 = t0.x * t5 + t0.y * t4 + t11 * t3;
	float t48 = 1 - abs(t47);
	float t49 = t48 * t48;
	float t50 = t48 * (t49 * t49);
	float t51 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t11)));
	float t52 = 1 - t51;
	float t53 = t52 * t52;
	float t54 = max(t25 * t25, 0.00200000009);
	float t55 = 1 / (t54 * t54 + 1);
	float3 t56 = t13.x * (t12 - 0.0399999991) + 0.0399999991;
	float3 t57 = t1 * t2 + _WorldSpaceLightPos0.xyz;
	float3 t58 = t57 * rsqrt(max(dot(t57, t57), 0.00100000005));
	float t59 = saturate(dot(float3(t0, t11), t58));
	float t60 = (t59 * (t54 * t54) - t59) * t59 + 1;
	float t61 = max(t51 * (3.14159274 * (0.5 / (t51 * lerp(t54, 1, abs(t47)) + abs(t47) * lerp(t54, 1, t51) + 0.00000999999975) * (0.318309873 * (t54 * t54) / (t60 * t60 + 0.000000100000001)))), 0) * (dot(t56, t56) != 0 ? 1.0 : 0);
	float t62 = saturate(dot(_WorldSpaceLightPos0.xyz, t58));
	float t63 = t62 * t62;
	float t64 = dot((float2)t63, (float2)t25) - 0.5;
	float t65 = t51 * ((t64 * t50 + 1) * (t64 * (t52 * (t53 * t53)) + 1));
	float t66 = 1 - t62;
	float t67 = t66 * t66;
	float t68 = t66 * (t67 * t67);
	float2 t69 = t13 * float2(-0.959999979, 1) + float2(0.959999979, 0);
	float t70 = saturate(1 - t69.x + t69.y);
	return float4(t69.x * t12 * (t24 * t65 + t34) + t24 * t61 * lerp(t56, 1, t68) + t42 * t55 * lerp(t56, t70, t50) + t14 * _uCB5_0.z, 1);
}
