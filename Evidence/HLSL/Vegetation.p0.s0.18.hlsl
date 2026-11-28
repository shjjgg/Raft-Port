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
SamplerState _s5;
Texture2D<float> _t0;
Texture2D<float> _t1;
Texture2D<float> _t2;
Texture2D<float> _t3;
TextureCube<float> _t4;
TextureCube<float> _t5;
Texture3D<float> _t6;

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
	float2 t0 = 2 * float2(_t0.Sample(_s3, t10).x * _t0.Sample(_s3, t10).w, _t0.Sample(_s3, t10).y) - 1;
	float t11 = sqrt(1 - min(dot(t0, t0), 1));
	float3 t12 = _t1.Sample(_s4, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
	float2 t13 = _t2.Sample(_s5, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
	float t2 = 1 / length(t1);
	float t5 = t1.x * t2;
	float t4 = t1.y * t2;
	float t3 = t1.z * t2;
	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
	float t7 = t6 * (t6 * t6);
	float3 t14 = t7 * (t8 * (t9 * _pad_cb0[8].xyz)) * i.color.z;
	clip(_t1.Sample(_s4, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
	float t15 = saturate(lerp(t1.x * _uCB4_9.z + t1.y * _uCB4_10.z + t1.z * _uCB4_11.z, length(float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB3_25.xyz), _uCB3_25.w) * _uCB3_24.z + _uCB3_24.w);
	float4 t16;
	if (_uCB6_0.x == 1) {
		float3 t17 = (_uCB6_0.y == 1 ? _uCB6_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB6_2.xyz + _uCB6_3.xyz * i.texcoord3.w + _uCB6_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB6_6.xyz;
		float t18 = max(0.25 * t17.x * _uCB6_5.x + 0.75, 0.5 * _uCB6_0.z + 0.75);
		float2 t19 = t17.yz * _uCB6_5.yz;
		t16 = _t6.Sample(_s1, float3(t18, t19));
	} else {
		t16 = 1;
	}
	float t21 = dot(i.texcoord1.xyz, float3(t0, t11));
	float t22 = dot(i.texcoord2.xyz, float3(t0, t11));
	float t23 = dot(i.texcoord3.xyz, float3(t0, t11));
	t0 = normalize(float3(t21, t22, t23)).xy;
	t11 = normalize(float3(t21, t22, t23)).z;
	float3 t25 = reflect(-float3(t5, t4, t3), float3(t0, t11));
	float2 t20 = i.texcoord7.xy / i.texcoord7.w;
	float t24 = lerp(_t3.Sample(_s2, t20).x, saturate(dot(_pad_cb2[46], t16)), t15);
	float3 t26 = t24 * _pad_cb0[2].xyz;
	float t27 = 1 - t13.y;
	float3 t28;
	if (_uCB5_2.w > 0) {
		float3 t29 = normalize(t25);
		float t30 = min(t29.z > 0 ? (_uCB5_0.z - i.texcoord3.w) / t29.z : (_uCB5_1.z - i.texcoord3.w) / t29.z, min(t29.y > 0 ? (_uCB5_0.y - i.texcoord2.w) / t29.y : (_uCB5_1.y - i.texcoord2.w) / t29.y, t29.x > 0 ? (_uCB5_0.x - i.texcoord1.w) / t29.x : (_uCB5_1.x - i.texcoord1.w) / t29.x));
		t28 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_2.xyz + t29 * t30;
	} else {
		t28 = t25;
	}
	float t31 = 6 * ((-0.699999988 * t27 + 1.70000005) * t27);
	float4 t33 = _t4.SampleLevel(_s0, t28, t31);
	float3 t34 = t33.xyz;
	float t32 = pow(_uCB5_3.w * (t33.w - 1) + 1, _uCB5_3.y) * _uCB5_3.x;
	float3 t35 = t32 * t33.xyz;
	if (_uCB5_1.w < 0.999989986) {
		if (_uCB5_6.w > 0) {
			float3 t36 = normalize(t25);
			float t37 = min(t36.z > 0 ? (_uCB5_4.z - i.texcoord3.w) / t36.z : (_uCB5_5.z - i.texcoord3.w) / t36.z, min(t36.y > 0 ? (_uCB5_4.y - i.texcoord2.w) / t36.y : (_uCB5_5.y - i.texcoord2.w) / t36.y, t36.x > 0 ? (_uCB5_4.x - i.texcoord1.w) / t36.x : (_uCB5_5.x - i.texcoord1.w) / t36.x));
			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _uCB5_6.xyz + t36 * t37;
		}
		float4 t38 = _t5.SampleLevel(_s0, t25, t31);
		float t39 = pow(_uCB5_7.w * (t38.w - 1) + 1, _uCB5_7.y) * _uCB5_7.x;
		t35 = lerp(t38.xyz * t39, t32 * t34, _uCB5_1.w);
	}
	float t40 = t0.x * t5 + t0.y * t4 + t11 * t3;
	float t41 = 1 - abs(t40);
	float t42 = t41 * t41;
	float t43 = t41 * (t42 * t42);
	float t44 = saturate(dot(_WorldSpaceLightPos0.xyz, float3(t0, t11)));
	float t45 = 1 - t44;
	float t46 = t45 * t45;
	float t47 = max(t27 * t27, 0.00200000009);
	float t48 = 1 / (t47 * t47 + 1);
	float3 t49 = t13.x * (t12 - 0.0399999991) + 0.0399999991;
	float3 t50 = t1 * t2 + _WorldSpaceLightPos0.xyz;
	float3 t51 = t50 * rsqrt(max(dot(t50, t50), 0.00100000005));
	float t52 = saturate(dot(float3(t0, t11), t51));
	float t53 = (t52 * (t47 * t47) - t52) * t52 + 1;
	float t54 = max(t44 * (3.14159274 * (0.5 / (t44 * lerp(t47, 1, abs(t40)) + abs(t40) * lerp(t47, 1, t44) + 0.00000999999975) * (0.318309873 * (t47 * t47) / (t53 * t53 + 0.000000100000001)))), 0) * (dot(t49, t49) != 0 ? 1.0 : 0);
	float t55 = saturate(dot(_WorldSpaceLightPos0.xyz, t51));
	float t56 = t55 * (2 * t55) * t27 - 0.5;
	float t57 = t44 * ((t56 * t43 + 1) * (t56 * (t45 * (t46 * t46)) + 1));
	float t58 = 1 - t55;
	float t59 = t58 * t58;
	float t60 = t58 * (t59 * t59);
	float2 t61 = t13 * float2(-0.959999979, 1) + float2(0.959999979, 0);
	float t62 = saturate(1 - t61.x + t61.y);
	return float4(t61.x * t12 * (t57 * t26) + t26 * t54 * lerp(t49, 1, t60) + t35 * t48 * lerp(t49, t62, t43) + t14 * _uCB7_0.z, 1);
}
