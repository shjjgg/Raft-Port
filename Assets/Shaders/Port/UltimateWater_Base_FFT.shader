// subshader 0 tags: []
// subshader 0: 装配 6/6 个 pass
Shader "UltimateWater/Base/FFT"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _ButterflyTex ("_ButterflyTex", 2D) = "white" {}
}

SubShader
{
    LOD 0
    Pass
    {
        Name "hFFT1"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Base_FFT.p0.0.Vertex + UltimateWater_Base_FFT.p0.1.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, float2(i.texcoord.x)).y;
        	float3 t1 = _t0.Sample(sampler_t0, float2(i.texcoord.x)).xzw;
        	float2 t2 = _t1.Sample(sampler_t1, float2(t0.xy)).yx;
        	float2 t3 = _t1.Sample(sampler_t1, float2(t1.x.xy)).xy;
        	return float4(t1.y * t2.y + t3.x - t1.z * t2.x,t1.z * t2.y + t3.y + t1.y * t2.x.x);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "vFFT1"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Base_FFT.p0.0.Vertex + UltimateWater_Base_FFT.p0.2.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, float2(i.texcoord.y)).y;
        	float3 t1 = _t0.Sample(sampler_t0, float2(i.texcoord.y)).xzw;
        	float2 t2 = _t1.Sample(sampler_t1, float2(i.texcoord.x)).yx;
        	float2 t3 = _t1.Sample(sampler_t1, float2(i.texcoord.x)).xy;
        	return float4(t1.y * t2.y + t3.x - t1.z * t2.x,t1.z * t2.y + t3.y + t1.y * t2.x.x);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "hFFT2"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Base_FFT.p0.0.Vertex + UltimateWater_Base_FFT.p0.3.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0 = _t0.Sample(sampler_t0, float2(i.texcoord.x)).yxzw;
        	float4 t1 = _t1.Sample(sampler_t1, float2(t0.x.xy));
        	float4 t2 = _t1.Sample(sampler_t1, float2(t0.y.xy));
        	return t0.zwzw * t1.xxzz + t2 + float4(-t0.w) * t1.yyww;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "vFFT2"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Base_FFT.p0.0.Vertex + UltimateWater_Base_FFT.p0.4.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0 = _t0.Sample(sampler_t0, float2(i.texcoord.y));
        	float4 t1 = _t1.Sample(sampler_t1, float2(i.texcoord.x));
        	float4 t2 = _t1.Sample(sampler_t1, float2(i.texcoord.x));
        	return t0.zwzw * t2.xxzz + t1 + float4(-t0.w) * t2.yyww;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "vFFT1r"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Base_FFT.p0.0.Vertex + UltimateWater_Base_FFT.p0.2.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, float2(i.texcoord.y)).y;
        	float3 t1 = _t0.Sample(sampler_t0, float2(i.texcoord.y)).xzw;
        	float2 t2 = _t1.Sample(sampler_t1, float2(i.texcoord.x)).yx;
        	float2 t3 = _t1.Sample(sampler_t1, float2(i.texcoord.x)).xy;
        	return float4(t1.y * t2.y + t3.x - t1.z * t2.x,t1.z * t2.y + t3.y + t1.y * t2.x.x);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "vFFT2r"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Base_FFT.p0.0.Vertex + UltimateWater_Base_FFT.p0.5.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0 = _t0.Sample(sampler_t0, float2(i.texcoord.y));
        	float2 t1 = _t1.Sample(sampler_t1, float2(i.texcoord.x)).xz;
        	float4 t2 = _t1.Sample(sampler_t1, float2(i.texcoord.x));
        	return t0.z * t2.xzzz + t1.xyyy - t0.w * t2.ywww;
        }
        
        ENDHLSL
    }
}
}
