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
	if (_pad_cb3[2].w > 0) {
		float3 t27 = normalize(t23);
		float t28 = min(t27.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t27.z : (_pad_cb3[1].z - i.texcoord3.w) / t27.z, min(t27.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t27.y : (_pad_cb3[1].y - i.texcoord2.w) / t27.y, t27.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t27.x : (_pad_cb3[1].x - i.texcoord1.w) / t27.x));
		t26 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t27 * t28;
	} else {
		t26 = t23;
	}
	float t29 = 6 * ((-0.699999988 * t25 + 1.70000005) * t25);
	float4 t31 = _t3.SampleLevel(_s0, t26, t29);
	float3 t32 = t31.xyz;
	float t30 = pow(_pad_cb3[3].w * (t31.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
	float3 t33 = t30 * t31.xyz;
	if (_pad_cb3[1].w < 0.999989986) {
		if (_pad_cb3[6].w > 0) {
			float3 t34 = normalize(t23);
			float t35 = min(t34.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t34.z : (_pad_cb3[5].z - i.texcoord3.w) / t34.z, min(t34.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t34.y : (_pad_cb3[5].y - i.texcoord2.w) / t34.y, t34.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t34.x : (_pad_cb3[5].x - i.texcoord1.w) / t34.x));
			t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t34 * t35;
		}
		float4 t36 = _t4.SampleLevel(_s0, t23, t29);
		float t37 = pow(_pad_cb3[7].w * (t36.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
		t33 = lerp(t36.xyz * t37, t30 * t32, _pad_cb3[1].w);
	}
	float t38 = t0.x * t5 + t0.y * t4 + t11 * t3;
	float t39 = 1 - abs(t38);
	float t40 = t39 * t39;
	float t41 = t39 * (t40 * t40);
	float t42 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t11)));
	float t43 = 1 - t42;
	float t44 = t43 * t43;
	float t45 = max(t25 * t25, 0.00200000009);
	float t46 = 1 / (t45 * t45 + 1);
	float3 t47 = t13.x * (t12 - 0.0399999991) + 0.0399999991;
	float3 t48 = t1 * t2 + _WorldSpaceLightPos0.xyz;
	float3 t49 = t48 * rsqrt(max(dot(t48, t48), 0.00100000005));
	float t50 = saturate(dot(float3(t0, t11), t49));
	float t51 = (t50 * (t45 * t45) - t50) * t50 + 1;
	float t52 = max(t42 * (3.14159274 * (0.5 / (t42 * lerp(t45, 1, abs(t38)) + abs(t38) * lerp(t45, 1, t42) + 0.00000999999975) * (0.318309873 * (t45 * t45) / (t51 * t51 + 0.000000100000001)))), 0) * (dot(t47, t47) != 0 ? 1.0 : 0);
	float t53 = saturate(dot(_WorldSpaceLightPos0.xyz, t49));
	float t54 = t53 * (2 * t53) * t25 - 0.5;
	float t55 = t42 * ((t54 * t41 + 1) * (t54 * (t43 * (t44 * t44)) + 1));
	float t56 = 1 - t53;
	float t57 = t56 * t56;
	float t58 = t56 * (t57 * t57);
	float2 t59 = t13 * float2(-0.959999979, 1) + float2(0.959999979, 0);
	float t60 = saturate(1 - t59.x + t59.y);
	return float4(t59.x * t12 * (t55 * t24) + t24 * t52 * lerp(t47, 1, t58) + t33 * t46 * lerp(t47, t60, t41) + t14 * _uCB5_0.z, 1);
}
