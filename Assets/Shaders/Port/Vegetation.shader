// subshader 0 tags: [('DisableBatching', 'true'), ('IsEmissive', 'true'), ('QUEUE', 'Geometry+0'), ('RenderType', 'TransparentCutout')]
// subshader 0: 装配 4/4 个 pass
Shader "Vegetation"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _GreenChannelMultiply ("GreenChannelMultiply", Color) = (0,0,0.5,0)
    _RedChannelMultiply ("RedChannelMultiply", Color) = (0,0,0.5,0)
    _WindSpeed ("WindSpeed", Color) = (0,0,1,0)
    _Waves ("Waves", Color) = (4.77488,0,10,0)
    _YMultiplier ("Y Multiplier", Color) = (0.5,0,1,0)
    _XMultiplier ("X Multiplier", Color) = (0.5,0,1,0)
    _ZMultiplier ("Z Multiplier", Color) = (0.5,0,1,0)
    _UVSwitch ("UVSwitch", Float) = 0
    _ShimmerColor ("ShimmerColor", Float) = 0
    _Shimmer ("Shimmer", Color) = (1,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="TransparentCutout" "Queue"="Geometry+0" }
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
        // 变体来源: Vegetation.p0.0.Vertex + Vegetation.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB4_0;
        float4 _uCB5_0;
        float4 unity_ProbeVolumeParams;
        float4 unity_ProbeVolumeSizeInv;
        float4 unity_ProbeVolumeMin;
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float _GreenChannelMultiply;
        float _RedChannelMultiply;
        float4 _texcoord_ST;
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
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
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_0.y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB4_0.x)) - 1;
        	float3 t2 = t1 * _pad_cb0[4].yzw;
        	float3 t3 = (t2 * i.color.y * _pad_cb0[5].x + t2 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
        	float t4 = i.tangent.w * _pad_cb2[9].w;
        	float4 t5 = _pad_cb2[0] * t3.x + t3.y * _pad_cb2[1];
        	float3 t6 = _pad_cb2[2].xyz * t3.z + t5.xyz;
        	float4 t7 = float4(t6, _pad_cb2[2].w * t3.z + t5.w) + _pad_cb2[3];
        	float3 t8 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t7.x + t7.y * _pad_cb3[18] + _pad_cb3[19] * t7.z + _pad_cb3[20] * t7.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
        	o.texcoord4 = -(_pad_cb3[9].z * t7.x + t7.y * _pad_cb3[10].z + _pad_cb3[11].z * t7.z + _pad_cb3[12].z * t7.w);
        	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t8).y * normalize(t0.xzy).z), normalize(t8).z, _pad_cb2[3].x * i.position.w + t6.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t8).z * normalize(t0.xzy).y), normalize(t8).x, _pad_cb2[3].y * i.position.w + t6.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t8).x * normalize(t0.xzy).x), normalize(t8).y, _pad_cb2[3].z * i.position.w + t6.z);
        	o.color = i.color;
        	o.texcoord7 = 0;
        	o.texcoord8 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t8 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float2 t10 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t1 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t10).x * _t0.Sample(sampler_t0, t10).w, _t0.Sample(sampler_t0, t10).y) - 1;
        	float t11 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t12 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	float2 t13 = _t2.Sample(sampler_t2, i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw).xw;
        	float t2 = 1 / length(t1);
        	float t5 = t1.x * t2;
        	float t4 = t1.y * t2;
        	float t3 = t1.z * t2;
        	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
        	float t7 = t6 * (t6 * t6);
        	float3 t14 = t7 * (t8 * (t9 * _pad_cb0[8].xyz)) * i.color.z;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	float4 t15;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t16 = (unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord1.w + i.texcoord2.w * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord3.w + _pad_cb4[4].xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _pad_cb4[6].xyz;
        		float t17 = max(0.25 * t16.x * _pad_cb4[5].x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		float2 t18 = t16.yz * _pad_cb4[5].yz;
        		t15 = _t5.Sample(sampler_t5, float3(t17, t18));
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
        	float4 t31 = _t3.SampleLevel(sampler_t3, t26, t29);
        	float3 t32 = t31.xyz;
        	float t30 = pow(_pad_cb3[3].w * (t31.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t33 = t30 * t31.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t34 = normalize(t23);
        			float t35 = min(t34.z > 0 ? (_pad_cb3[4].z - i.texcoord3.w) / t34.z : (_pad_cb3[5].z - i.texcoord3.w) / t34.z, min(t34.y > 0 ? (_pad_cb3[4].y - i.texcoord2.w) / t34.y : (_pad_cb3[5].y - i.texcoord2.w) / t34.y, t34.x > 0 ? (_pad_cb3[4].x - i.texcoord1.w) / t34.x : (_pad_cb3[5].x - i.texcoord1.w) / t34.x));
        			t23 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb3[6].xyz + t34 * t35;
        		}
        		float4 t36 = _t4.SampleLevel(sampler_t4, t23, t29);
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
        // 变体来源: Vegetation.p0.20.Vertex + Vegetation.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_13;
        float4 _uCB0_14;
        float4 _uCB0_2;
        float4 _uCB0_3;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        float4 _uCB0_9;
        float4 _uCB2_46;
        float4 _uCB3_0;
        float4 _uCB3_1;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        float4 _uCB5_0;
        float4 _uCB6_0[64];
        float4 _pad_cb3;
        float4 unity_ProbeVolumeParams;
        float4 unity_ProbeVolumeSizeInv;
        float4 unity_ProbeVolumeMin;
        
        
        
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        TextureCube _t3;
        TextureCube _t4;
        Texture3D _t5;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	nointerpolation uint sv_instanceid : SV_InstanceID;
        };
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float texcoord5 : TEXCOORD5;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float4 _WindSpeed;
        float4 _Waves;
        float _Waves;
        float _WindSpeed;
        
        float4 vert(VS_IN i) : SV_Position
        {
        	float t8 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float t9 = saturate(-0.125 * (i.texcoord4 - _pad_cb0[5].y - 6) + 1);
        	float2 t10 = i.texcoord * _uCB0_6.xy + _uCB0_6.zw;
        	int t11 = i.sv_instanceid + asint(_uCB5_0.x);
        	float3 t1 = _pad_cb0[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float2 t0 = 2 * float2(_t0.Sample(sampler_t0, t10).x * _t0.Sample(sampler_t0, t10).w, _t0.Sample(sampler_t0, t10).y) - 1;
        	float t12 = sqrt(1 - min(dot(t0, t0), 1));
        	float3 t13 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_7.xy + _uCB0_7.zw).xyz;
        	float2 t14 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_9.xy + _uCB0_9.zw).xw;
        	float t2 = 1 / length(t1);
        	float t5 = t1.x * t2;
        	float t4 = t1.y * t2;
        	float t3 = t1.z * t2;
        	float t6 = 1 - (i.texcoord1.z * t5 + i.texcoord2.z * t4 + i.texcoord3.z * t3);
        	float t7 = t6 * t6 * t6;
        	float3 t15 = t7 * (t8 * (t9 * _uCB0_8.xyz)) * i.color.z;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_7.xy + _uCB0_7.zw).w - _uCB0_10.x);
        	float4 t16;
        	if (_Waves == 1) {
        		float3 t17 = (_WindSpeed == 1 ? _uCB4_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord3.w + _uCB4_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB4_6.xyz;
        		float t18 = max(0.25 * t17.x * _uCB4_5.x + 0.75, 0.5 * _pad_cb3.z + 0.75);
        		float2 t19 = t17.yz * _uCB4_5.yz;
        		t16 = _t5.Sample(sampler_t5, float3(t18, t19));
        	} else {
        		t16 = 1;
        	}
        	float t20 = dot(i.texcoord1.xyz, float3(t0, t12));
        	float t21 = dot(i.texcoord2.xyz, float3(t0, t12));
        	float t22 = dot(i.texcoord3.xyz, float3(t0, t12));
        	float t23 = saturate(dot(_uCB2_46, t16));
        	t0 = normalize(float3(t20, t21, t22)).xy;
        	t12 = normalize(float3(t20, t21, t22)).z;
        	float t24 = 1 - t14.y;
        	float3 t25 = reflect(-float3(t5, t4, t3), float3(t0, t12));
        	float3 t26 = t23 * _uCB0_2.xyz;
        	float3 t27;
        	if (_pad_cb2[2].w > 0) {
        		float3 t28 = normalize(t25);
        		float t29 = min(t28.z > 0 ? (_pad_cb2[0].z - i.texcoord3.w) / t28.z : (_pad_cb2[1].z - i.texcoord3.w) / t28.z, min(t28.y > 0 ? (_pad_cb2[0].y - i.texcoord2.w) / t28.y : (_pad_cb2[1].y - i.texcoord2.w) / t28.y, t28.x > 0 ? (_pad_cb2[0].x - i.texcoord1.w) / t28.x : (_pad_cb2[1].x - i.texcoord1.w) / t28.x));
        		t27 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[2].xyz + t28 * t29;
        	} else {
        		t27 = t25;
        	}
        	float t30 = 6 * ((-0.699999988 * t24 + 1.70000005) * t24);
        	float4 t32 = _t3.SampleLevel(sampler_t3, t27, t30);
        	float3 t33 = t32.xyz;
        	float t31 = pow(_pad_cb2[3].w * (t32.w - 1) + 1, _pad_cb2[3].y) * _pad_cb2[3].x;
        	float3 t34 = t31 * t32.xyz;
        	if (_pad_cb2[1].w < 0.999989986) {
        		if (_pad_cb2[6].w > 0) {
        			float3 t35 = normalize(t25);
        			float t36 = min(t35.z > 0 ? (_pad_cb2[4].z - i.texcoord3.w) / t35.z : (_pad_cb2[5].z - i.texcoord3.w) / t35.z, min(t35.y > 0 ? (_pad_cb2[4].y - i.texcoord2.w) / t35.y : (_pad_cb2[5].y - i.texcoord2.w) / t35.y, t35.x > 0 ? (_pad_cb2[4].x - i.texcoord1.w) / t35.x : (_pad_cb2[5].x - i.texcoord1.w) / t35.x));
        			t25 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb2[6].xyz + t35 * t36;
        		}
        		float4 t37 = _t4.SampleLevel(sampler_t4, t25, t30);
        		float t38 = pow(_pad_cb2[7].w * (t37.w - 1) + 1, _pad_cb2[7].y) * _pad_cb2[7].x;
        		t34 = lerp(t37.xyz * t38, t31 * t33, _pad_cb2[1].w);
        	}
        	float t39 = t0.x * t5 + t0.y * t4 + t12 * t3;
        	float t40 = 1 - abs(t39);
        	float t41 = t40 * t40;
        	float t42 = t40 * (t41 * t41);
        	float t43 = saturate(dot(unity_ObjectToWorld[0].xyz, float3(t0, t12)));
        	float t44 = 1 - t43;
        	float t45 = t44 * t44;
        	float t46 = max(t24 * t24, 0.00200000009);
        	float t47 = 1 / (t46 * t46 + 1);
        	float3 t48 = t14.x * (t13 - 0.0399999991) + 0.0399999991;
        	float3 t49 = t1 * t2 + unity_ObjectToWorld[0].xyz;
        	float3 t50 = t49 * rsqrt(max(dot(t49, t49), 0.00100000005));
        	float t51 = saturate(dot(float3(t0, t12), t50));
        	float t52 = (t51 * (t46 * t46) - t51) * t51 + 1;
        	float t53 = max(t43 * (3.14159274 * (0.5 / (t43 * lerp(t46, 1, abs(t39)) + abs(t39) * lerp(t46, 1, t43) + 0.00000999999975) * (0.318309873 * (t46 * t46) / (t52 * t52 + 0.000000100000001)))), 0) * (dot(t48, t48) != 0 ? 1.0 : 0);
        	float t54 = saturate(dot(unity_ObjectToWorld[0].xyz, t50));
        	float t55 = t54 * (2 * t54) * t24 - 0.5;
        	float t56 = t43 * ((t55 * t42 + 1) * (t55 * (t44 * (t45 * t45)) + 1));
        	float t57 = 1 - t54;
        	float t58 = t57 * t57;
        	float t59 = t57 * (t58 * t58);
        	float2 t60 = t14 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t61 = saturate(1 - t60.x + t60.y);
        	return float4(t60.x * t13 * (t56 * t26) + t26 * t53 * lerp(t48, 1, t59) + t34 * t47 * lerp(t48, t61, t42) + t15 * _uCB6_0[t11].z, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t3 = i.texcoord * _uCB0_10.xy + _uCB0_10.zw;
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t4 = t0 * t1;
        	float3 t5 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float2 t2 = 2 * float2(_t0.Sample(sampler_t0, t3).x * _t0.Sample(sampler_t0, t3).w, _t0.Sample(sampler_t0, t3).y) - 1;
        	float t6 = sqrt(1 - min(dot(t2, t2), 1));
        	float3 t7 = _t1.Sample(sampler_t1, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).xyz;
        	float2 t8 = _t2.Sample(sampler_t2, i.texcoord * _uCB0_13.xy + _uCB0_13.zw).xw;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _uCB0_11.xy + _uCB0_11.zw).w - _uCB0_14.x);
        	float3 t9 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t10;
        	if (_uCB3_0.x == 1) {
        		float3 t11 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord4.z + _uCB3_4.xyz : i.texcoord4) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t12 = max(0.25 * t11.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t10 = _t4.Sample(sampler_t4, float3(t12, t11.yz));
        	} else {
        		t10 = 1;
        	}
        	float t13 = dot(i.texcoord1.xy, t2) + i.texcoord1.z * t6;
        	float t14 = dot(i.texcoord2.xy, t2) + i.texcoord2.z * t6;
        	float t15 = dot(i.texcoord3.xy, t2) + i.texcoord3.z * t6;
        	float3 t16 = normalize(float3(t13, t14, t15));
        	float t17 = dot(t16, t5);
        	float t18 = 1 - abs(t17);
        	float t19 = t18 * t18;
        	float t20 = saturate(dot(t16, t4));
        	float t21 = 1 - t20;
        	float t22 = t21 * t21;
        	float t23 = max((1 - t8.y) * (1 - t8.y), 0.00200000009);
        	float3 t24 = t8.x * (t7 - 0.0399999991) + 0.0399999991;
        	float3 t25 = t0 * t1 + t5;
        	float3 t26 = t25 * rsqrt(max(dot(t25, t25), 0.00100000005));
        	float t27 = saturate(dot(t16, t26));
        	float t28 = (t27 * (t23 * t23) - t27) * t27 + 1;
        	float t29 = (dot(t24, t24) != 0 ? 1.0 : 0) * max(t20 * (3.14159274 * (0.318309873 * (t23 * t23) / (t28 * t28 + 0.000000100000001) * (0.5 / (t20 * lerp(t23, 1, abs(t17)) + abs(t17) * lerp(t23, 1, t20) + 0.00000999999975)))), 0);
        	float t30 = saturate(dot(t4, t26));
        	float t31 = t30 * t30;
        	float t32 = dot((float2)t31, (float2)(1 - t8.y)) - 0.5;
        	float t33 = t20 * ((t32 * (t18 * (t19 * t19)) + 1) * (t32 * (t21 * (t22 * t22)) + 1));
        	float t34 = 1 - t30;
        	float t35 = t34 * t34;
        	float t36 = t34 * (t35 * t35);
        	float t37 = _t3.Sample(sampler_t3, dot(t9, t9)).x;
        	float t38 = saturate(dot(_pad_cb1[46], t10)) * t37;
        	float3 t39 = t38 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t8.x + 0.959999979) * t7 * (t33 * t39) + t39 * t29 * lerp(t24, 1, t36), 1);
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
        // 变体来源: Vegetation.p0.50.Vertex + Vegetation.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB2_0;
        float4 _uCB4_0;
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float _GreenChannelMultiply;
        float _RedChannelMultiply;
        float4 _texcoord_ST;
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_0.y + lerp(i.texcoord.x, i.texcoord.y, _pad_cb0[4].x)) * _uCB4_0.x)) - 1;
        	float3 t2 = t1 * _pad_cb0[4].yzw;
        	float3 t3 = (t2 * i.color.y * _pad_cb0[5].x + t2 * i.color.x * _pad_cb0[5].y) + i.position.xyz;
        	float t4 = i.tangent.w * _pad_cb2[9].w;
        	float4 t5 = _pad_cb2[0] * t3.x + t3.y * _pad_cb2[1];
        	float3 t6 = _pad_cb2[2].xyz * t3.z + t5.xyz;
        	float4 t7 = float4(t6, _pad_cb2[2].w * t3.z + t5.w) + _pad_cb2[3];
        	float3 t8 = float3(dot(_pad_cb2[5].xyz, i.normal), dot(_pad_cb2[6].xyz, i.normal), dot(_pad_cb2[4].xyz, i.normal));
        	o.sv_position = _pad_cb3[17] * t7.x + t7.y * _pad_cb3[18] + _pad_cb3[19] * t7.z + _pad_cb3[20] * t7.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[11].xy + _pad_cb0[11].zw;
        	o.texcoord4 = -(_pad_cb3[9].z * t7.x + t7.y * _pad_cb3[10].z + _pad_cb3[11].z * t7.z + _pad_cb3[12].z * t7.w);
        	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t8).y * normalize(t0.xzy).z), normalize(t8).z, _pad_cb2[3].x * i.position.w + t6.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t8).z * normalize(t0.xzy).y), normalize(t8).x, _pad_cb2[3].y * i.position.w + t6.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t8).x * normalize(t0.xzy).x), normalize(t8).y, _pad_cb2[3].z * i.position.w + t6.z);
        	o.color = i.color;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
        	float t5 = t4 * t4 * t4;
        	float2 t6 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t8 = _t0.Sample(sampler_t0, t7).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float t11 = i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10;
        	float t12 = i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10;
        	float t13 = i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10;
        	float t14 = _t2.Sample(sampler_t2, t6).x;
        	float t15 = -0.959999979 * t14 + 0.959999979;
        	float3 t16 = normalize(float3(t11, t12, t13));
        	o.sv_target = float4(t15 * t0, 1);
        	o.sv_target1 = float4(t14 * (t0 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t6).w);
        	o.sv_target2 = float4(0.5 * t16 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t5 * (t1 * _pad_cb0[8].xyz * t2) * i.color.z * _uCB2_0.z), 1);
        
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
        // 变体来源: Vegetation.p0.62.Vertex + Vegetation.p0.70.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float _GreenChannelMultiply;
        float _RedChannelMultiply;
        
        
        
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	nointerpolation uint sv_instanceid : SV_InstanceID;
        };
        
        struct VS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        	float4 color : COLOR;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).xyz;
        	clip(_t1.Sample(sampler_t1, i.texcoord * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	float t1 = saturate(-0.125 * (i.texcoord4 - _pad_cb1[5].y - 6) + 1);
        	float t2 = 0.300000012 * (sin(2 * _Time.y) + 1) + 0.200000003;
        	float3 t3 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float t4 = 1 - (i.texcoord1.z * normalize(t3).x + i.texcoord2.z * normalize(t3).y + i.texcoord3.z * normalize(t3).z);
        	float t5 = t4 * t4 * t4;
        	float2 t6 = i.texcoord * _pad_cb0[9].xy + _pad_cb0[9].zw;
        	float2 t7 = i.texcoord * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t8 = _t0.Sample(sampler_t0, t7).xyw;
        	float2 t9 = 2 * float2(t8.x * t8.z, t8.y) - 1;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float t11 = i.texcoord1.x * t9.x + i.texcoord1.y * t9.y + i.texcoord1.z * t10;
        	float t12 = i.texcoord2.x * t9.x + i.texcoord2.y * t9.y + i.texcoord2.z * t10;
        	float t13 = i.texcoord3.x * t9.x + i.texcoord3.y * t9.y + i.texcoord3.z * t10;
        	float t14 = _t2.Sample(sampler_t2, t6).x;
        	float t15 = -0.959999979 * t14 + 0.959999979;
        	float3 t16 = normalize(float3(t11, t12, t13));
        	o.sv_target = float4(t15 * t0, 1);
        	o.sv_target1 = float4(t14 * (t0 - 0.0399999991) + 0.0399999991, _t2.Sample(sampler_t2, t6).w);
        	o.sv_target2 = float4(0.5 * t16 + 0.5, 1);
        	o.sv_target3 = float4(exp2(-t5 * (t1 * _pad_cb0[8].xyz * t2) * i.color.z * _pad_cb3[i.sv_instanceid + asint(_WorldSpaceLightPos0.x)].z), 1);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	clip(_t0.Sample(sampler_t0, i.texcoord1.xy * _pad_cb0[7].xy + _pad_cb0[7].zw).w - _pad_cb0[10].x);
        	return 0;
        }
        
        ENDHLSL
    }
}
}
