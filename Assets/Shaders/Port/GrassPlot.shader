// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "GrassPlot"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _DiffuseGrass ("DiffuseGrass", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _NormalGrass ("NormalGrass", 2D) = "bump" {}
    _UVRotation ("UVRotation", Float) = 0
    _Dry ("Dry", Color) = (0,0,1,0)
    _Wet_Roughness ("Wet_Roughness", Color) = (0.7,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" "Queue"="Geometry+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: GrassPlot.p0.0.Vertex + GrassPlot.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB5_0;
        float4 unity_WorldTransformParams;
        float4 _WorldSpaceCameraPos;
        float4 _WorldSpaceLightPos0;
        float4 unity_OcclusionMaskSelector;
        float4 unity_SpecCube0_BoxMax;
        float4 unity_SpecCube0_BoxMin;
        float4 unity_SpecCube0_ProbePosition;
        float4 unity_SpecCube0_HDR;
        float4 unity_SpecCube1_BoxMax;
        float4 unity_SpecCube1_BoxMin;
        float4 unity_SpecCube1_ProbePosition;
        float4 unity_SpecCube1_HDR;
        float4 unity_ProbeVolumeParams;
        float4 unity_ProbeVolumeSizeInv;
        float4 unity_ProbeVolumeMin;
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        TextureCube _t3;
        TextureCube _t4;
        Texture3D _t5;
        
        
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = float2(0.5, 0.0174532924) * _uCB5_0.xy;
        	float2 t4 = i.texcoord - 0.5;
        	float2 t5 = float2(t4.x * cos(t3.y) + t4.y * sin(t3.y), t4.x * -sin(t3.y) + t4.y * cos(t3.y)) + 0.5;
        	float3 t6 = _t1.Sample(sampler_t1, t5).yzx;
        	float t7 = step(t6.y, t6.x);
        	float2 t8 = lerp(t6.yx, t6.xy, t7);
        	float t9 = step(t8.x, t6.z);
        	float3 t10 = float3(lerp(t8.x, t6.z, t9), lerp(t8.y, t8.y, t9), lerp(t6.z, t8.x, t9));
        	float t11 = t10.x - min(t10.y, t10.z);
        	float t12 = t11 / (t10.x + 0.000000000100000001);
        	float t13 = (t10.z - t10.y) / (6 * t11 + 0.000000000100000001) + lerp(0.666666687 - t7, t7 - 1, t9);
        	float2 t14 = _t2.Sample(sampler_t2, t5).yw;
        	float t15 = (t14.x * (t3.x - 0.5) + 1) * t10.x;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t16 = t14.x * (1 - _uCB5_0.x) * _pad_cb0[4].x + t14.y;
        	float4 t0;
        	t0.x = 2 * _t0.Sample(sampler_t0, t5).x * _t0.Sample(sampler_t0, t5).w - 1;
        	float3 t17 = t15 * (t12 * (saturate(abs(6 * frac(abs(t13) + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1);
        	t0.y = 2 * _t0.Sample(sampler_t0, t5).y - 1;
        	float t18 = sqrt(1 - min(dot(t0, t0), 1));
        	float t2 = 1 / length(t1);
        	float3 t19 = t1 * t2;
        	float4 t20;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t21 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t22 = max(0.25 * t21.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t23 = t21.yz * _pad_cb4[5].yz;
        		t20 = _t5.Sample(sampler_t5, float3(t22, t23));
        	} else {
        		t20 = 1;
        	}
        	float t25 = dot(i.texcoord1.xyz, float3(t0, t18));
        	float t26 = dot(i.texcoord2.xyz, float3(t0, t18));
        	float t27 = dot(i.texcoord3.xyz, float3(t0, t18));
        	float t28 = saturate(dot(_pad_cb2[46], t20));
        	float3 t24 = normalize(float3(t25, t26, t27));
        	float t29 = 1 - t16;
        	t0.x = reflect(-t19, t24).x;
        	float2 t30 = reflect(-t19, t24).yz;
        	float3 t31 = t28 * _pad_cb0[2].xyz;
        	float4 t32;
        	if (_pad_cb3[2].w > 0) {
        		float3 t33 = normalize(float3(t0.x, t30));
        		float t34 = min(t33.z > 0 ? (unity_SpecCube0_BoxMax.z - i.texcoord3.w) / t33.z : (_pad_cb3[1].z - i.texcoord3.w) / t33.z, min(t33.y > 0 ? (unity_SpecCube0_BoxMax.y - i.texcoord2.w) / t33.y : (_pad_cb3[1].y - i.texcoord2.w) / t33.y, t33.x > 0 ? (unity_SpecCube0_BoxMax.x - i.texcoord1.w) / t33.x : (_pad_cb3[1].x - i.texcoord1.w) / t33.x));
        		t32 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[2].xyz + t33 * t34;
        	} else {
        		t32 = float3(t0.x, t30);
        	}
        	float t35 = 6 * ((-0.699999988 * t29 + 1.70000005) * t29);
        	float4 t37 = _t3.SampleLevel(sampler_t3, t32, t35);
        	float3 t38 = t37.xyz;
        	float t36 = pow(_pad_cb3[3].w * (t37.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t39 = t36 * t37.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t40 = normalize(float3(t0.x, t30));
        			float t41 = min(t40.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t40.z : (_pad_cb3[5].z - i.texcoord3.w) / t40.z, min(t40.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t40.y : (_pad_cb3[5].y - i.texcoord2.w) / t40.y, t40.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t40.x : (_pad_cb3[5].x - i.texcoord1.w) / t40.x));
        			t0.x = i.texcoord1.w - _pad_cb3[6].x + t40.x * t41;
        			t30 = float2(i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].yz + t40.yz * t41;
        		}
        		float4 t42 = _t4.SampleLevel(sampler_t4, float3(t0.x, t30), t35);
        		float t43 = pow(_pad_cb3[7].w * (t42.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t39 = lerp(t42.xyz * t43, t36 * t38, _pad_cb3[1].w);
        	}
        	float t44 = dot(t24, t19);
        	float t45 = 1 - abs(t44);
        	float t46 = t45 * t45;
        	float t47 = t45 * (t46 * t46);
        	float t48 = t47 * (saturate(t16 + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t49 = saturate(dot(_WorldSpaceLightPos0.xyz, t24));
        	float t50 = 1 - t49;
        	float t51 = t50 * t50;
        	float t52 = max(t29 * t29, 0.00200000009);
        	float t53 = 1 / (t52 * t52 + 1);
        	float3 t54 = t1 * t2 + _WorldSpaceLightPos0.xyz;
        	float3 t55 = t54 * rsqrt(max(dot(t54, t54), 0.00100000005));
        	float t56 = saturate(dot(_WorldSpaceLightPos0.xyz, t55));
        	float t57 = t56 * t56;
        	float t58 = dot((float2)t57, (float2)t29) - 0.5;
        	float t59 = t49 * ((t58 * t47 + 1) * (t58 * (t50 * (t51 * t51)) + 1));
        	float t60 = 1 - t56;
        	float t61 = t60 * t60;
        	float t62 = 0.959999979 * (t60 * (t61 * t61)) + 0.0399999991;
        	float t63 = saturate(dot(t24, t55));
        	float t64 = (t63 * (t52 * t52) - t63) * t63 + 1;
        	float t65 = max(t49 * (3.14159274 * (0.5 / (t49 * lerp(t52, 1, abs(t44)) + abs(t44) * lerp(t52, 1, t49) + 0.00000999999975) * (0.318309873 * (t52 * t52) / (t64 * t64 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t17 * (t59 * t31) + t62 * (t31 * t65) + t39 * t53 * t48, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: GrassPlot.p0.24.Vertex + GrassPlot.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 unity_WorldTransformParams;
        float4 _WorldSpaceCameraPos;
        float4 _WorldSpaceLightPos0;
        float4 unity_OcclusionMaskSelector;
        float4 unity_ProbeVolumeParams;
        float4 unity_ProbeVolumeSizeInv;
        float4 unity_ProbeVolumeMin;
        float4 _Dry;
        float4 _UVRotation;
        float4 _pad_cb4;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture3D _t4;
        
        
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t4;
        SamplerState sampler_t3;
        
        
        
        
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float4 t1 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t2 = t1 + _pad_cb1[3];
        	float4 t3 = _pad_cb1[3] * i.position.w + t1;
        	float t4 = i.tangent.w * _pad_cb1[9].w;
        	float3 t5 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _uCB2_17 * t2.x + t2.y * _uCB2_18 + _uCB2_19 * t2.z + _uCB2_20 * t2.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	o.texcoord1 = float3(normalize(t0.xzy).x, t4 * (normalize(t5).x * normalize(t0.xzy).y - normalize(t5).y * normalize(t0.xzy).z), normalize(t5).z);
        	o.texcoord2 = float3(normalize(t0.xzy).z, t4 * (normalize(t5).y * normalize(t0.xzy).x - normalize(t5).z * normalize(t0.xzy).y), normalize(t5).x);
        	o.texcoord3 = float3(normalize(t0.xzy).y, t4 * (normalize(t5).z * normalize(t0.xzy).z - normalize(t5).x * normalize(t0.xzy).x), normalize(t5).y);
        	o.texcoord4 = _pad_cb1[3].xyz * i.position.w + t1.xyz;
        	o.texcoord5 = _pad_cb0[4].xyz * t3.x + t3.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * t3.z + _pad_cb0[7].xyz * t3.w;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t3 = 0.0174532924 * _UVRotation;
        	float2 t4 = i.texcoord - 0.5;
        	float2 t5 = float2(t4.x * cos(t3) + t4.y * sin(t3), t4.x * -sin(t3) + t4.y * cos(t3)) + 0.5;
        	float3 t6 = _t1.Sample(sampler_t1, t5).yzx;
        	float t7 = step(t6.y, t6.x);
        	float2 t8 = lerp(t6.yx, t6.xy, t7);
        	float t9 = step(t8.x, t6.z);
        	float3 t10 = float3(lerp(t8.x, t6.z, t9), lerp(t8.y, t8.y, t9), lerp(t6.z, t8.x, t9));
        	float t11 = t10.x - min(t10.y, t10.z);
        	float t12 = t11 / (t10.x + 0.000000000100000001);
        	float t13 = (t10.z - t10.y) / (6 * t11 + 0.000000000100000001) + lerp(0.666666687 - t7, t7 - 1, t9);
        	float2 t14 = _t2.Sample(sampler_t2, t5).yw;
        	float t15 = (t14.x * (0.5 * _Dry - 0.5) + 1) * t10.x;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float4 t16 = float4(t1 * t0, t14.x * (1 - _Dry) * _pad_cb0[8].x + t14.y);
        	float3 t17 = normalize(_pad_cb1[4].xyz - i.texcoord4);
        	float3 t18 = _pad_cb0[4].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord4.z + _pad_cb0[7].xyz;
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t5).x * _t0.Sample(sampler_t0, t5).w, _t0.Sample(sampler_t0, t5).y) - 1;
        	float t19 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t20 = t15 * (t12 * (saturate(abs(6 * frac(abs(t13) + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1);
        	float4 t21;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t22 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord4.x + i.texcoord4.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord4.z + _pad_cb3[4].xyz : i.texcoord4) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t23 = max(0.25 * t22.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t21 = _t4.Sample(sampler_t4, float3(t23, t22.yz));
        	} else {
        		t21 = 1;
        	}
        	float t24 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t19;
        	float t25 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t19;
        	float t26 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t19;
        	float3 t27 = normalize(float3(t24, t25, t26));
        	float t28 = dot(t27, t17);
        	float t29 = 1 - abs(t28);
        	float t30 = t29 * t29;
        	float t31 = saturate(dot(t27, t16.xyz));
        	float t32 = 1 - t31;
        	float t33 = t32 * t32;
        	float t34 = max((1 - t16.w) * (1 - t16.w), 0.00200000009);
        	float3 t35 = t0 * t1 + t17;
        	float3 t36 = t35 * rsqrt(max(dot(t35, t35), 0.00100000005));
        	float t37 = saturate(dot(t16.xyz, t36));
        	float t38 = t37 * t37;
        	float t39 = dot((float2)t38, (float2)(1 - t16.w)) - 0.5;
        	float t40 = t31 * ((t39 * (t29 * (t30 * t30)) + 1) * (t39 * (t32 * (t33 * t33)) + 1));
        	float t41 = 1 - t37;
        	float t42 = t41 * t41;
        	float t43 = 0.959999979 * (t41 * (t42 * t42)) + 0.0399999991;
        	float t44 = saturate(dot(t27, t36));
        	float t45 = (t44 * (t34 * t34) - t44) * t44 + 1;
        	float t46 = max(t31 * (3.14159274 * (0.318309873 * (t34 * t34) / (t45 * t45 + 0.000000100000001) * (0.5 / (t31 * lerp(t34, 1, abs(t28)) + abs(t28) * lerp(t34, 1, t31) + 0.00000999999975)))), 0);
        	float t47 = _t3.Sample(sampler_t3, dot(t18, t18)).x;
        	float t48 = saturate(dot(_pad_cb2[46], t21)) * t47;
        	float3 t49 = t48 * _pad_cb0[2].xyz;
        	return float4(0.959999979 * t20 * (t40 * t49) + t43 * (t49 * t46), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "DEFERRED"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: GrassPlot.p0.50.Vertex + GrassPlot.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB1_0;
        float4 unity_WorldTransformParams;
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = float2(0.5, 0.0174532924) * _uCB1_0.xy;
        	float2 t1 = i.texcoord - 0.5;
        	float2 t2 = float2(t1.x * cos(t0.y) + t1.y * sin(t0.y), t1.x * -sin(t0.y) + t1.y * cos(t0.y)) + 0.5;
        	float3 t3 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t4 = 2 * float2(t3.x * t3.z, t3.y) - 1;
        	float t5 = sqrt(1 - min(dot(t4, t4), 1));
        	float t6 = i.texcoord1.x * t4.x + i.texcoord1.y * t4.y + i.texcoord1.z * t5;
        	float t7 = i.texcoord2.x * t4.x + i.texcoord2.y * t4.y + i.texcoord2.z * t5;
        	float t8 = i.texcoord3.x * t4.x + i.texcoord3.y * t4.y + i.texcoord3.z * t5;
        	float3 t9 = _t1.Sample(sampler_t1, t2).yzx;
        	float t10 = step(t9.y, t9.x);
        	float2 t11 = lerp(t9.yx, t9.xy, t10);
        	float t12 = step(t11.x, t9.z);
        	float3 t13 = float3(lerp(t11.x, t9.z, t12), lerp(t11.y, t11.y, t12), lerp(t9.z, t11.x, t12));
        	float t14 = t13.x - min(t13.y, t13.z);
        	float t15 = t14 / (t13.x + 0.000000000100000001);
        	float t16 = (t13.z - t13.y) / (6 * t14 + 0.000000000100000001) + lerp(0.666666687 - t10, t10 - 1, t12);
        	float2 t17 = _t2.Sample(sampler_t2, t2).yw;
        	float t18 = t13.x * (t17.x * (t0.x - 0.5) + 1);
        	float3 t19 = normalize(float3(t6, t7, t8));
        	o.sv_target = float4(0.959999979 * ((t15 * (saturate(abs(6 * frac(abs(t16) + float3(1, 0.666666687, 0.333333343)) - 3) - 1) - 1) + 1) * t18), 1);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, t17.x * (1 - _uCB1_0.x) * _pad_cb0[4].x + t17.y);
        	o.sv_target2 = float4(0.5 * t19 + 0.5, 1);
        	o.sv_target3 = 1;
        
        	return o;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "ShadowCaster"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: GrassPlot.p0.66.Vertex + GrassPlot.p0.70.Fragment
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB3_17;
        float4 _uCB3_18;
        float4 _uCB3_19;
        float4 _uCB3_20;
        float4 _WorldSpaceLightPos0;
        float4 unity_LightShadowBias;
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord1 : TEXCOORD1;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord1 : TEXCOORD1;
        };
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb2[0] * i.position.x + i.position.y * _pad_cb2[1] + _pad_cb2[2] * i.position.z + _pad_cb2[3] * i.position.w;
        	float t1 = dot(_pad_cb2[4].xyz, i.normal);
        	float t2 = dot(_pad_cb2[5].xyz, i.normal);
        	float t3 = dot(_pad_cb2[6].xyz, i.normal);
        	float3 t4 = normalize(float3(t1, t2, t3));
        	float3 t5 = -t0.xyz * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	float t6 = dot(t4, normalize(t5));
        	float t7 = sqrt(-t6 * t6 + 1) * _pad_cb1[5].z;
        	float3 t8 = _pad_cb1[5].z != 0 ? -t4 * t7 + t0.xyz : t0.xyz;
        	float4 t9 = _uCB3_17 * t8.x + t8.y * _uCB3_18 + _uCB3_19 * t8.z;
        	float4 t10 = _uCB3_20 * t0.w;
        	float t11 = t10.z + t9.z + max(min(_pad_cb1[5].x / (t10.w + t9.w), 0), -1);
        	o.sv_position = float4(t10.xy + t9.xy, lerp(t11, min(t10.w + t9.w, t11), _pad_cb1[5].y), t10.w + t9.w);
        	o.texcoord1 = _pad_cb2[0].xyz * i.position.x + i.position.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.position.z + _pad_cb2[3].xyz * i.position.w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return 0;
        }
        
        ENDHLSL
    }
}
}
