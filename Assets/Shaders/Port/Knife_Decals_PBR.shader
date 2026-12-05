// subshader 0 tags: [('PreviewType', 'Plane')]
// subshader 0: 装配 4/4 个 pass
Shader "Knife/Decals/PBR"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Color ("Color", Float) = 1
    _Tint ("Tint", Float) = 1
    _UV ("UV", Range(0, 1)) = 1
    _MainTex ("Diffuse", 2D) = "white" {}
    _BumpMap ("Normals", 2D) = "bump" {}
    _NormalScale ("Normal Scale", Float) = 1
    _SpecularMap ("Specular", 2D) = "black" {}
    _EmissionColor ("Emission Color", Float) = 1
    _EmissionMap ("Emission", 2D) = "black" {}
    _Smoothness ("Smoothness", Color) = (1,0,1,0)
    _BlendNormals ("Blend normals", Color) = (1,0,1,0)
    _TerrainDecal ("Terrain Decal", Float) = 0
    _NormalBlendOrClip ("Clip by Normals", Float) = 0
    _NormalEdgeBlending ("Normal Edge Blending", Float) = 0
    _NormalsMask ("Normal Mask", Float) = 0
    _ClipNormals ("Clip normals", Color) = (0.1,0,1,0)
    _TerrainClipHeight ("Terrain height clip", Color) = (0.001,-0.01,0.01,0)
    _TerrainClipHeightPower ("Terrain height clip power", Color) = (1,0,15,0)
    _NoExclusionMask ("Ignore Exclusion Mask", Float) = 0
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Knife_Decals_PBR.p0.0.Vertex + Knife_Decals_PBR.p0.512.Fragment
        float4 _pad_cb0[64];
        float4 _uCB1_0;
        float4 _uCB1_1;
        float4 _uCB1_2;
        float4 _uCB1_3;
        float4 _uCB1_5;
        float4 _uCB1_7;
        float4 _uCB2_10;
        float4 _uCB2_11;
        float4 _uCB2_12;
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _uCB2_21;
        float4 _uCB2_9;
        float4 _uCB3_39;
        float4 _uCB3_40;
        float4 _uCB3_41;
        float4 _uCB3_42;
        float4 _uCB3_43;
        float4 _uCB3_44;
        float4 _uCB3_45;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        float4 _uCB4_7;
        float4 _uCB5_0;
        float4 _uCB5_1;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(float3 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = _uCB1_0 * position.x + position.y * _uCB1_1 + _uCB1_2 * position.z + _uCB1_3;
        	float4 t1 = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z;
        	float t2 = 0.5 * (_uCB2_20.w * t0.w + t1.w);
        	float3 t3 = _uCB2_9.xyz * _uCB1_3.x + _uCB1_3.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_3.z + _uCB2_12.xyz * _uCB1_3.w;
        	float3 t4 = (_uCB2_9.xyz * _uCB1_0.x + _uCB1_0.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_0.z + _uCB2_12.xyz * _uCB1_0.w) * position.x + (_uCB2_9.xyz * _uCB1_1.x + _uCB1_1.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_1.z + _uCB2_12.xyz * _uCB1_1.w) * position.y + (_uCB2_9.xyz * _uCB1_2.x + _uCB1_2.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_2.z + _uCB2_12.xyz * _uCB1_2.w) * position.z;
        	o.sv_position = _uCB2_20 * t0.w + t1;
        	o.texcoord = position.xz + 0.5;
        	o.texcoord1 = float4(t2 + 0.5 * (_uCB2_20.x * t0.w + t1.x), t2 + 0.5 * (_uCB2_20.y * t0.w + t1.y) * _pad_cb0[5].x, _uCB2_20.zw * t0.w + t1.zw);
        	o.texcoord2 = float3(-(t4.xy + t3.xy), t4.z + t3.z);
        	o.texcoord3 = normalize(_uCB1_1.xyz);
        	o.texcoord4 = normalize(_uCB1_0.xyz);
        	o.texcoord5 = normalize(_uCB1_2.xyz);
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = i.texcoord1.xy / i.texcoord1.w;
        	float t1 = 1 / (_uCB1_7.x * _t0.Sample(sampler_t0, t0).x + _uCB1_7.y);
        	float3 t2 = t1 * (_uCB1_5.z / i.texcoord2.z * i.texcoord2);
        	float3 t3 = _uCB2_18.xyz * t2.x + t2.y * _uCB2_19.xyz + _uCB2_20.xyz * t2.z + _uCB2_21.xyz;
        	float2 t4 = (_uCB4_4.xz * t3.x + t3.y * _uCB4_5.xz + _uCB4_6.xz * t3.z + _uCB4_7.xz + 0.5) * _pad_cb0[2].xy;
        	float3 t5 = 2 * _t1.Sample(sampler_t1, t0).xyz - 1;
        	if (any(float3(0.5, 1, 0.5) - abs(_uCB4_4.xyz * t3.x + t3.y * _uCB4_5.xyz + _uCB4_6.xyz * t3.z + _uCB4_7.xyz) < 0)) {
        		discard;
        	}
        	float2 t6 = t4 * (_pad_cb0[5].xy * _uCB5_1.xy) + _pad_cb0[2].zw + _uCB5_1.zw + _pad_cb0[5].zw;
        	float4 t7 = _t2.Sample(sampler_t2, t6);
        	float3 t8 = _t3.Sample(sampler_t3, t6).xyw;
        	float2 t9 = (2 * float2(t8.x * t8.z, t8.y) - 1) * _pad_cb0[7].x;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float3 t11 = t9.x * i.texcoord4 + t9.y * i.texcoord5 + t10 * i.texcoord3 + (1 - _pad_cb0[7].z) * t5;
        	float3 t12 = 0.5 * normalize(t11);
        	float t13 = (t12.x + 0.5) * (t12.x + 0.5) - (t12.y + 0.5) * (t12.y + 0.5);
        	float4 t14 = (t12.yzzx + 0.5) * (t12.xyzz + 0.5);
        	float4 t15 = t7 * _pad_cb0[3] * _pad_cb0[4];
        	float t16 = smoothstep(0, 1, 1 / _pad_cb0[7].w * dot(t5, i.texcoord3)) * t15.w;
        	float3 t17 = _t4.Sample(sampler_t4, t6).xyz * _pad_cb0[6].xyz;
        	o.sv_target = float4(t15.xyz, t16) * _uCB5_0;
        	o.sv_target1 = float4(t12 + 0.5, t16 * _uCB5_0.w * _pad_cb0[7].z);
        	o.sv_target2 = float4(t17.x * (t16 * _uCB5_0.w) + exp2(-t15.x * _uCB5_0.x * (_uCB3_45.x * t13 + dot(_uCB3_42, t14) + dot(_uCB3_39, float4(t12 + 0.5, 1)))), t17.y * (t16 * _uCB5_0.w) + exp2(-t15.y * _uCB5_0.y * (_uCB3_45.y * t13 + dot(_uCB3_43, t14) + dot(_uCB3_40, float4(t12 + 0.5, 1)))), t17.z * (t16 * _uCB5_0.w) + exp2(-t15.z * _uCB5_0.z * (_uCB3_45.z * t13 + dot(_uCB3_44, t14) + dot(_uCB3_41, float4(t12 + 0.5, 1)))), t16 * _uCB5_0.w);
        
        	return o;
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Knife_Decals_PBR.p0.1024.Vertex + Knife_Decals_PBR.p0.1028.Fragment
        float4 _pad_cb0[64];
        float4 _uCB0_8;
        float4 _uCB1_0;
        float4 _uCB1_1;
        float4 _uCB1_2;
        float4 _uCB1_3;
        float4 _uCB1_5;
        float4 _uCB1_7;
        float4 _uCB2_10;
        float4 _uCB2_11;
        float4 _uCB2_12;
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _uCB2_21;
        float4 _uCB2_9;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB3_7;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float3 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float3 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        
        VS_OUT vert(float3 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = _uCB1_0 * position.x + position.y * _uCB1_1 + _uCB1_2 * position.z + _uCB1_3;
        	float4 t1 = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z;
        	float t2 = 0.5 * (_uCB2_20.w * t0.w + t1.w);
        	float3 t3 = _uCB2_9.xyz * _uCB1_3.x + _uCB1_3.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_3.z + _uCB2_12.xyz * _uCB1_3.w;
        	float3 t4 = (_uCB2_9.xyz * _uCB1_0.x + _uCB1_0.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_0.z + _uCB2_12.xyz * _uCB1_0.w) * position.x + (_uCB2_9.xyz * _uCB1_1.x + _uCB1_1.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_1.z + _uCB2_12.xyz * _uCB1_1.w) * position.y + (_uCB2_9.xyz * _uCB1_2.x + _uCB1_2.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_2.z + _uCB2_12.xyz * _uCB1_2.w) * position.z;
        	o.sv_position = _uCB2_20 * t0.w + t1;
        	o.texcoord = position.xz + 0.5;
        	o.texcoord1 = float4(t2 + 0.5 * (_uCB2_20.x * t0.w + t1.x), t2 + 0.5 * (_uCB2_20.y * t0.w + t1.y) * _pad_cb0[5].x, _uCB2_20.zw * t0.w + t1.zw);
        	o.texcoord2 = float3(-(t4.xy + t3.xy), t4.z + t3.z);
        	o.texcoord3 = normalize(_uCB1_1.xyz);
        	o.texcoord4 = normalize(_uCB1_0.xyz);
        	o.texcoord5 = normalize(_uCB1_2.xyz);
        	o.texcoord6 = float3(length(_uCB1_0.xyz), length(_uCB1_1.xyz), length(_uCB1_2.xyz));
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_TARGET
        {
        	float2 t0 = i.texcoord1.xy / i.texcoord1.w;
        	float t1 = _t0.Sample(sampler_t0, t0).x;
        	float3 t2 = 1 / (_uCB1_7.x * t1 + _uCB1_7.y) * (_uCB1_5.z / i.texcoord2.z * i.texcoord2);
        	float3 t3 = _uCB2_18.xyz * t2.x + t2.y * _uCB2_19.xyz + _uCB2_20.xyz * t2.z + _uCB2_21.xyz;
        	float2 t4 = _uCB3_4.xz * t3.x + t3.y * _uCB3_5.xz + _uCB3_6.xz * t3.z + _uCB3_7.xz;
        	if (0.5 - abs(t4.y) < 0 || 1 - abs(_uCB3_4.y * t3.x + t3.y * _uCB3_5.y + _uCB3_6.y * t3.z + _uCB3_7.y) < 0 || 0.5 - abs(t4.x) < 0) {
        		discard;
        	}
        	t4.x = (t4.x + 0.5) * _pad_cb0[4].x * _pad_cb0[7].x + _pad_cb0[4].z + _pad_cb0[7].z;
        	float t5 = (t4.y + 0.5) * _pad_cb0[4].y * _pad_cb0[7].y + _pad_cb0[4].w + _pad_cb0[7].w;
        	clip(dot(2 * _t1.Sample(sampler_t1, t0).xyz - 1, i.texcoord3) - 0.100000001);
        	float t7 = 0.000199999995 / t1 / dot(i.texcoord6.xz, i.texcoord6.xz);
        	float t6 = _t2.Sample(sampler_t2, float2(t4.x, t5)).w;
        	float t8 = t6 * _pad_cb0[5].w * _pad_cb0[6].w;
        	float4 t9;
        	if (_pad_cb0[5].w > 0) {
        		float t10 = _t2.Sample(sampler_t2, clamp(float2(t4.x + t7, t5), 0, _pad_cb0[4].xy + _pad_cb0[4].zw)).w;
        		t9 = float4(t10 * _pad_cb0[5].w * _pad_cb0[6].w, 0, 0, 0);
        	} else {
        		float t11 = _t2.Sample(sampler_t2, clamp(float2(t4.x + t7, t5), 0, _pad_cb0[4].xy + _pad_cb0[4].zw)).w;
        		t9 = 1 - t11;
        	}
        	float t12 = -t7;
        	float4 t13;
        	float4 t14;
        	if (_pad_cb0[5].w > 0) {
        		float2 t15 = _pad_cb0[4].xy + _pad_cb0[4].zw;
        		float t16 = _t2.Sample(sampler_t2, clamp(float2(t4.x + t12, t5), 0, t15)).w;
        		float t17 = _t2.Sample(sampler_t2, clamp(float2(t4.x, t5 + t7), 0, t15)).w;
        		float t18 = _t2.Sample(sampler_t2, clamp(float2(t4.x, t5 - t7), 0, t15)).w;
        		t13 = float4(float2(t17, t18) * _pad_cb0[5].w * _pad_cb0[6].w, 0, 0);
        		t14 = float4(t16 * _pad_cb0[5].w * _pad_cb0[6].w, 0, 0, 0);
        	} else {
        		float2 t20 = _pad_cb0[4].xy + _pad_cb0[4].zw;
        		float2 t19 = clamp(float2(t4.x, t5 + t12), 0, t20);
        		float t21 = _t2.Sample(sampler_t2, t19).w;
        		t14 = 1 - _t2.Sample(sampler_t2, clamp(float2(t4.x + t12, t5), 0, t20)).w;
        		t4.x = clamp(t4.x, 0, t20.x);
        		t5 = clamp(t5 + t7, 0, t20.y);
        		t13 = 1 - float2(_t2.Sample(sampler_t2, float2(t4.x, t5)).w, t21);
        	}
        	float t22 = t13.y < 0.200000003 || t13.x < 0.200000003 || t14 < 0.200000003 || t9 < 0.200000003 ? 1.0 : 0;
        	return float4(0, float2(1.36470592, 1.87450981) * _uCB0_8.yy, dot((float2)t22, (float2)(1 / (rsqrt(t8)))) * _uCB0_8.y * (t6 * _uCB0_8.y));
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Knife_Decals_PBR.p0.1032.Vertex + Knife_Decals_PBR.p0.1160.Fragment
        float4 _pad_cb0[64];
        float4 _uCB1_0;
        float4 _uCB1_1;
        float4 _uCB1_2;
        float4 _uCB1_3;
        float4 _uCB1_5;
        float4 _uCB1_7;
        float4 _uCB2_10;
        float4 _uCB2_11;
        float4 _uCB2_12;
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _uCB2_21;
        float4 _uCB2_9;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB3_7;
        float4 _uCB4_0;
        float4 _uCB4_1;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float3 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = _uCB1_0 * position.x + position.y * _uCB1_1 + _uCB1_2 * position.z + _uCB1_3;
        	float4 t1 = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z;
        	float t2 = 0.5 * (_uCB2_20.w * t0.w + t1.w);
        	float3 t3 = _uCB2_9.xyz * _uCB1_3.x + _uCB1_3.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_3.z + _uCB2_12.xyz * _uCB1_3.w;
        	float3 t4 = (_uCB2_9.xyz * _uCB1_0.x + _uCB1_0.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_0.z + _uCB2_12.xyz * _uCB1_0.w) * position.x + (_uCB2_9.xyz * _uCB1_1.x + _uCB1_1.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_1.z + _uCB2_12.xyz * _uCB1_1.w) * position.y + (_uCB2_9.xyz * _uCB1_2.x + _uCB1_2.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_2.z + _uCB2_12.xyz * _uCB1_2.w) * position.z;
        	o.sv_position = _uCB2_20 * t0.w + t1;
        	o.texcoord = position.xz + 0.5;
        	o.texcoord1 = float4(t2 + 0.5 * (_uCB2_20.x * t0.w + t1.x), t2 + 0.5 * (_uCB2_20.y * t0.w + t1.y) * _pad_cb0[5].x, _uCB2_20.zw * t0.w + t1.zw);
        	o.texcoord2 = float3(-(t4.xy + t3.xy), t4.z + t3.z);
        	o.texcoord3 = normalize(_uCB1_1.xyz);
        	o.texcoord4 = normalize(_uCB1_0.xyz);
        	o.texcoord5 = normalize(_uCB1_2.xyz);
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = i.texcoord1.xy / i.texcoord1.w;
        	float t1 = 1 / (_uCB1_7.x * _t0.Sample(sampler_t0, t0).x + _uCB1_7.y);
        	float3 t2 = _uCB1_5.z / i.texcoord2.z * i.texcoord2 * t1;
        	float3 t3 = _uCB2_18.xyz * t2.x + t2.y * _uCB2_19.xyz + _uCB2_20.xyz * t2.z + _uCB2_21.xyz;
        	float3 t4 = float3((_uCB3_4.xz * t3.x + t3.y * _uCB3_5.xz + _uCB3_6.xz * t3.z + _uCB3_7.xz + 0.5) * _pad_cb0[2].xy, dot(2 * _t1.Sample(sampler_t1, t0).xyz - 1, i.texcoord3));
        	if (any(float3(0.5, 1, 0.5) - abs(_uCB3_4.xyz * t3.x + t3.y * _uCB3_5.xyz + _uCB3_6.xyz * t3.z + _uCB3_7.xyz) < 0)) {
        		discard;
        	}
        	float2 t5 = t4.xy * (_pad_cb0[5].xy * _uCB4_1.xy) + _pad_cb0[2].zw + _uCB4_1.zw + _pad_cb0[5].zw;
        	float t6 = smoothstep(0, 1, 1 / _pad_cb0[6].x * t4.z) * (_t2.Sample(sampler_t2, t5).w * _pad_cb0[3].w * _pad_cb0[4].w) * _uCB4_0.w;
        	o.sv_target = float4(_t3.Sample(sampler_t3, t5).xyz, t6 * _pad_cb0[6].y);
        	o.sv_target1 = float4(t6 * _pad_cb0[6].y * _pad_cb0[6].z * _t3.Sample(sampler_t3, t5).w, 0, 0, t6 * _pad_cb0[6].y);
        
        	return o;
        }
        
        ENDHLSL
    }
    Pass
    {
// rtSeparateBlend=true：本 pass 各 RT 状态不同，仅使用 rtBlend0
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Knife_Decals_PBR.p0.0.Vertex + Knife_Decals_PBR.p0.1288.Fragment
        float4 _pad_cb0[64];
        float4 _uCB1_0;
        float4 _uCB1_1;
        float4 _uCB1_2;
        float4 _uCB1_3;
        float4 _uCB1_5;
        float4 _uCB1_7;
        float4 _uCB2_10;
        float4 _uCB2_11;
        float4 _uCB2_12;
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _uCB2_21;
        float4 _uCB2_9;
        float4 _uCB3_39;
        float4 _uCB3_40;
        float4 _uCB3_41;
        float4 _uCB3_42;
        float4 _uCB3_43;
        float4 _uCB3_44;
        float4 _uCB3_45;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        float4 _uCB4_7;
        float4 _uCB5_0;
        float4 _uCB5_1;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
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
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t5;
        SamplerState sampler_t4;
        
        VS_OUT vert(float3 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = _uCB1_0 * position.x + position.y * _uCB1_1 + _uCB1_2 * position.z + _uCB1_3;
        	float4 t1 = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z;
        	float t2 = 0.5 * (_uCB2_20.w * t0.w + t1.w);
        	float3 t3 = _uCB2_9.xyz * _uCB1_3.x + _uCB1_3.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_3.z + _uCB2_12.xyz * _uCB1_3.w;
        	float3 t4 = (_uCB2_9.xyz * _uCB1_0.x + _uCB1_0.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_0.z + _uCB2_12.xyz * _uCB1_0.w) * position.x + (_uCB2_9.xyz * _uCB1_1.x + _uCB1_1.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_1.z + _uCB2_12.xyz * _uCB1_1.w) * position.y + (_uCB2_9.xyz * _uCB1_2.x + _uCB1_2.y * _uCB2_10.xyz + _uCB2_11.xyz * _uCB1_2.z + _uCB2_12.xyz * _uCB1_2.w) * position.z;
        	o.sv_position = _uCB2_20 * t0.w + t1;
        	o.texcoord = position.xz + 0.5;
        	o.texcoord1 = float4(t2 + 0.5 * (_uCB2_20.x * t0.w + t1.x), t2 + 0.5 * (_uCB2_20.y * t0.w + t1.y) * _pad_cb0[5].x, _uCB2_20.zw * t0.w + t1.zw);
        	o.texcoord2 = float3(-(t4.xy + t3.xy), t4.z + t3.z);
        	o.texcoord3 = normalize(_uCB1_1.xyz);
        	o.texcoord4 = normalize(_uCB1_0.xyz);
        	o.texcoord5 = normalize(_uCB1_2.xyz);
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = i.texcoord1.xy / i.texcoord1.w;
        	float t1 = 1 / (_uCB1_7.x * _t0.Sample(sampler_t0, t0).x + _uCB1_7.y);
        	float3 t2 = t1 * (_uCB1_5.z / i.texcoord2.z * i.texcoord2);
        	float3 t3 = _uCB2_18.xyz * t2.x + t2.y * _uCB2_19.xyz + _uCB2_20.xyz * t2.z + _uCB2_21.xyz;
        	float2 t4 = (_uCB4_4.xz * t3.x + t3.y * _uCB4_5.xz + _uCB4_6.xz * t3.z + _uCB4_7.xz + 0.5) * _pad_cb0[2].xy;
        	if (any(float3(0.5, 1, 0.5) - abs(_uCB4_4.xyz * t3.x + t3.y * _uCB4_5.xyz + _uCB4_6.xyz * t3.z + _uCB4_7.xyz) < 0)) {
        		discard;
        	}
        	float3 t5 = 2 * _t1.Sample(sampler_t1, t0).xyz - 1;
        	float2 t6 = t4 * (_pad_cb0[5].xy * _uCB5_1.xy) + _pad_cb0[2].zw + _uCB5_1.zw + _pad_cb0[5].zw;
        	float4 t7 = _t2.Sample(sampler_t2, t6);
        	float3 t8 = _t3.Sample(sampler_t3, t6).xyw;
        	float2 t9 = (2 * float2(t8.x * t8.z, t8.y) - 1) * _pad_cb0[7].x;
        	float t10 = sqrt(1 - min(dot(t9, t9), 1));
        	float3 t11 = t9.x * i.texcoord4 + t9.y * i.texcoord5 + t10 * i.texcoord3 + (1 - _pad_cb0[7].z) * t5;
        	float3 t12 = 0.5 * normalize(t11);
        	float t13 = (t12.x + 0.5) * (t12.x + 0.5) - (t12.y + 0.5) * (t12.y + 0.5);
        	float4 t14 = (t12.yzzx + 0.5) * (t12.xyzz + 0.5);
        	float4 t15 = t7 * _pad_cb0[3] * _pad_cb0[4];
        	float t16 = smoothstep(0, 1, 1 / _pad_cb0[7].w * dot(t5, i.texcoord3)) * t15.w;
        	float3 t17 = _t6.Sample(sampler_t6, t6).xyz * _pad_cb0[6].xyz;
        	o.sv_target = float4(t15.xyz, t16) * _uCB5_0;
        	o.sv_target1 = float4(t12 + 0.5, t16 * _uCB5_0.w * _pad_cb0[7].z);
        	o.sv_target2 = float4(t17.x * (t16 * _uCB5_0.w) + exp2(-t15.x * _uCB5_0.x * (_uCB3_45.x * t13 + dot(_uCB3_42, t14) + dot(_uCB3_39, float4(t12 + 0.5, 1)))), t17.y * (t16 * _uCB5_0.w) + exp2(-t15.y * _uCB5_0.y * (_uCB3_45.y * t13 + dot(_uCB3_43, t14) + dot(_uCB3_40, float4(t12 + 0.5, 1)))), t17.z * (t16 * _uCB5_0.w) + exp2(-t15.z * _uCB5_0.z * (_uCB3_45.z * t13 + dot(_uCB3_44, t14) + dot(_uCB3_41, float4(t12 + 0.5, 1)))), t16 * _uCB5_0.w);
        	o.sv_target3 = float4(0, 0, 0, t16 * _uCB5_0.w * _pad_cb0[7].z * (t16 * _uCB5_0.w * _pad_cb0[7].z * _pad_cb0[7].y * _t5.Sample(sampler_t5, t6).w) + _t4.Sample(sampler_t4, t0).w * (-_pad_cb0[7].z * (t16 * _uCB5_0.w) + 1));
        
        	return o;
        }
        
        ENDHLSL
    }
}
}
