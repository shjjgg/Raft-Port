// subshader 0 tags: [('RenderType', 'Opaque')]
// subshader 0 pass 3 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 4 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 3/5 个 pass
Shader "Raft/Port/Sandbox_VolumetricLight"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
    _ZTest ("ZTest", Float) = 0
    _LightColor ("_LightColor", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" }
    LOD 100
    Pass
    {
// zTest=0 未在映射表内，保留默认 LEqual
        ZWrite Off
        Cull Front
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Sandbox_VolumetricLight.p0.0.Vertex + Sandbox_VolumetricLight.p0.32.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        row_major float4x4 _WorldViewProj;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[15] * position.x + position.y * _pad_cb0[16] + _pad_cb0[17] * position.z;
        	float t1 = 0.5 * (_pad_cb0[18].w * position.w + t0.w);
        	o.sv_position = _pad_cb0[18] * position.w + t0;
        	o.texcoord = float4(t1 + 0.5 * (_pad_cb0[18].x * position.w + t0.x), t1 + 0.5 * (_pad_cb0[18].y * position.w + t0.y) * _pad_cb1[5].x, _pad_cb0[18].zw * position.w + t0.zw);
        	o.texcoord1 = mul(position, (float4x3)unity_ObjectToWorld);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return 0;
        }
        
        ENDHLSL
    }
    Pass
    {
// zTest=0 未在映射表内，保留默认 LEqual
        ZWrite Off
        Cull Front
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Sandbox_VolumetricLight.p0.64.Vertex + Sandbox_VolumetricLight.p0.76.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_19;
        float4 _uCB0_20;
        float4 _uCB0_21;
        float4 _uCB0_22;
        float4 _uCB0_27;
        float4 _uCB0_28;
        float4 _uCB0_29;
        float4 _uCB0_33;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB1_4;
        float4 _uCB1_7;
        row_major float4x4 _WorldViewProj;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct PS_IN
        {
        	noperspective float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[15] * position.x + position.y * _pad_cb0[16] + _pad_cb0[17] * position.z;
        	float t1 = 0.5 * (_pad_cb0[18].w * position.w + t0.w);
        	o.sv_position = _pad_cb0[18] * position.w + t0;
        	o.texcoord = float4(t1 + 0.5 * (_pad_cb0[18].x * position.w + t0.x), t1 + 0.5 * (_pad_cb0[18].y * position.w + t0.y) * _pad_cb1[5].x, _pad_cb0[18].zw * position.w + t0.zw);
        	o.texcoord1 = mul(position, (float4x3)unity_ObjectToWorld);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t2 = 0.125 * floor(i.sv_position.xy);
        	float3 t3 = i.texcoord1 - _uCB1_4.xyz;
        	float t4 = _t0.Sample(sampler_t0, i.texcoord.xy / i.texcoord.w).x;
        	float t5 = _t1.Sample(sampler_t1, 0.0625 + (t2 >= -t2 ? frac(abs(t2)) : -frac(abs(t2)))).w;
        	float3 t0 = normalize(t3);
        	float t1 = min(1 / (_uCB1_7.z * t4 + _uCB1_7.w) / dot(_uCB0_27.xyz, t0), length(t3)) / (float)asint(_uCB0_33.y);
        	float3 t6 = t1 * t0 * t5 + _uCB1_4.xyz;
        	float t7 = t1 * _uCB0_28.x;
        	float4 t8 = float4(t6, 0.5 * length(_uCB1_4.xyz - t6) * _uCB0_28.y);
        	float3 t9 = 0;
        	[loop]
        	for (int t10 = 0; t10 < _uCB0_33.y; t10 = t10 + 1) {
        		float t11 = dot(_uCB0_4.xyz - t8.xyz, _uCB0_4.xyz - t8.xyz) * _uCB0_4.w;
        		float3 t12 = normalize(t8.xyz - _uCB0_4.xyz);
        		float t13 = _uCB0_29.x / pow(-_uCB0_29.z * dot(t12, -t0) + _uCB0_29.y, 1.5) * _uCB0_29.w;
        		float3 t14 = _uCB0_19.xyw * t8.x + t8.y * _uCB0_20.xyw + _uCB0_21.xyw * t8.z;
        		float t15 = t14.z + _uCB0_22.w;
        		float t16 = _t2.SampleBias(sampler_t2, (t14.xy + _uCB0_22.xy) / t15, -8).w;
        		float t17 = exp2(-1.44269502 * t8.w) * (t7 * ((t15 < 0 ? 1.0 : 0) * t16 * _t3.Sample(sampler_t3, t11).x));
        		t8 = t8 + float4(t0, _uCB0_28.y) * t1;
        		t9 = t9 + t17 * t13;
        	}
        	return float4(max(t9 * _uCB0_5.xyz, 0), 0);
        }
        
        ENDHLSL
    }
    Pass
    {
// zTest=0 未在映射表内，保留默认 LEqual
        ZWrite Off
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Sandbox_VolumetricLight.p0.120.Vertex + Sandbox_VolumetricLight.p0.152.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_28;
        float4 _uCB1_7;
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z + _pad_cb1[3];
        	o.sv_position = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z + _uCB2_20 * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = _pad_cb0[(uint)(2 * i.texcoord.y + i.texcoord.x) + 11].xyz;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	return float4(0, 0, 0, 1 / (_uCB1_7.x * t0 + _uCB1_7.y) > 0.999998987 ? _uCB0_28.w : 0);
        }
        
        ENDHLSL
    }
}
}
