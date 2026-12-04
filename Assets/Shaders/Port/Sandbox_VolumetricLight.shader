// subshader 0 tags: [('RenderType', 'Opaque')]
// subshader 0: 装配 5/5 个 pass
Shader "Sandbox/VolumetricLight"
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
        float4 _ProjectionParams;
        row_major float4x4 _WorldViewProj;
        
        
        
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
        // 变体来源: Sandbox_VolumetricLight.p0.0.Vertex + Sandbox_VolumetricLight.p0.32.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ProjectionParams;
        row_major float4x4 _WorldViewProj;
        
        
        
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
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Sandbox_VolumetricLight.p0.0.Vertex + Sandbox_VolumetricLight.p0.32.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ProjectionParams;
        row_major float4x4 _WorldViewProj;
        
        
        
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
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Sandbox_VolumetricLight.p0.0.Vertex + Sandbox_VolumetricLight.p0.32.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ProjectionParams;
        row_major float4x4 _WorldViewProj;
        
        
        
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
        Cull Off
        Blend One One, One Zero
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
