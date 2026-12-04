// subshader 0 tags: []
// subshader 0: 装配 4/4 个 pass
// subshader 1 tags: []
// subshader 1: 装配 4/4 个 pass
Shader "UltimateWater/Underwater/Base IME"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.0.Vertex + UltimateWater_Underwater_Base_IME.p0.1.Fragment
        float4 _pad_cb2[64];
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x, _MainTex_TexelSize.y < 0 ? 1 - i.texcoord.y : i.texcoord.y);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = _t0.Sample(sampler_t0, i.texcoord).xy;
        	return float4(t0.x - t0.y, 0, 0, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.0.Vertex + UltimateWater_Underwater_Base_IME.p0.5.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        
        
        
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x, _MainTex_TexelSize.y < 0 ? 1 - i.texcoord.y : i.texcoord.y);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t8 = _t2.Sample(sampler_t2, i.texcoord1).x;
        	float4 t9 = float4(_t0.Sample(sampler_t0, i.texcoord1).x, _t1.Sample(sampler_t1, i.texcoord).xyz);
        	float t1 = 2 * i.texcoord1.x - 1;
        	float t0 = 2 * i.texcoord1.y - 1;
        	float4 t4 = _pad_cb0[3] * t1 + t0 * _pad_cb0[4] + _pad_cb0[6];
        	float3 t5 = t4.xyz / t4.w;
        	float3 t7 = normalize(t5 - _pad_cb1[4].xyz);
        	float t2 = 1 / (_pad_cb1[7].z * t8 + _pad_cb1[7].w);
        	float t10 = 3 * t7.x;
        	float t3 = -3 * t7.y;
        	float t6 = 0.00166666671 * (_pad_cb0[18].y - t5.y + 0.5 * t2 * t3);
        	float t11 = 3 * t7.z;
        	float3 t12 = _t3.Sample(sampler_t3, t6).xyz;
        	float3 t13 = float3(t5.x + _pad_cb0[18].x, t5.y, t5.z + _pad_cb0[18].z);
        	float3 t14 = 0;
        	float t15 = 0;
        	float t16 = 0.75;
        	for (int t17 = 0; t17 < 10; t17 = t17 + 1) {
        		float2 t18 = (-float2(t10, t11) * t16 + t13.xz) * _pad_cb0[12].z + _pad_cb0[12].xy;
        		float t19 = -t3 * t16 + t13.y - _t4.Sample(sampler_t4, t18).y;
        		float t20 = min(t19 * _pad_cb2[12].z, 0) - (t16 + t15);
        		float t21 = -0.00166666671 * t19;
        		float4 t22 = _t3.Sample(sampler_t3, t21);
        		float3 t23 = _t5.SampleLevel(sampler_t5, t18, 3).xyz;
        		t14 = t14 + 1.5 * t16 * (t23 * t22.w) * exp(t20 * t22.xyz);
        		t13 = t13 - float3(t10, t3, t11) * t16;
        		t15 = t15 + t16;
        		t16 = 1.5 * t16;
        	}
        	float t24 = 2 * (1 / (length(t14 * _pad_cb0[1].xyz) + 1)) - 1;
        	float t25 = 0.0500000007 * (t24 * t24 * frac(123456 * cos(dot(float2(t1, t0), float2(23.1406918, 2.66514421))))) + 1;
        	return float4(lerp(t9.yzw, _pad_cb0[1].xyz * t14, saturate(t25 * (t2 >= 0.980000019 * _pad_cb1[5].z ? t9.x : t9.x * (1 - exp(t2 * -t12))))), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.0.Vertex + UltimateWater_Underwater_Base_IME.p0.9.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x, _MainTex_TexelSize.y < 0 ? 1 - i.texcoord.y : i.texcoord.y);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float2 t1 = _t1.Sample(sampler_t1, i.texcoord).xy;
        	return _t2.Sample(sampler_t2, t0 * (t1 - 0.75) * _pad_cb0[0].z + i.texcoord);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.10.Vertex + UltimateWater_Underwater_Base_IME.p0.11.Fragment
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        };
        SamplerState sampler_t0;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	o.sv_position = i.position;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = -2 * _MainTex_TexelSize + i.texcoord;
        	o.texcoord2 = 2 * _MainTex_TexelSize + i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float t2 = _t0.Sample(sampler_t0, i.texcoord2).x;
        	bool3 t3 = float3(510 * t0 >= -510 * t0, 510 * t1 >= -510 * t1, 510 * t2 >= -510 * t2);
        	float3 t4 = (t3 ? 2.0 : -2.0) * frac(255 * float3(t0, t1, t2) * (t3 ? 0.5 : -0.5));
        	return t4.x + t4.y + t4.z < 1.5 ? 0.0 : 1.0;
        }
        
        ENDHLSL
    }
}
SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.0.Vertex + UltimateWater_Underwater_Base_IME.p0.1.Fragment
        float4 _pad_cb2[64];
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x, _MainTex_TexelSize.y < 0 ? 1 - i.texcoord.y : i.texcoord.y);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = _t0.Sample(sampler_t0, i.texcoord).xy;
        	return float4(t0.x - t0.y, 0, 0, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.0.Vertex + UltimateWater_Underwater_Base_IME.p0.5.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        
        
        
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x, _MainTex_TexelSize.y < 0 ? 1 - i.texcoord.y : i.texcoord.y);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t8 = _t2.Sample(sampler_t2, i.texcoord1).x;
        	float4 t9 = float4(_t0.Sample(sampler_t0, i.texcoord1).x, _t1.Sample(sampler_t1, i.texcoord).xyz);
        	float t1 = 2 * i.texcoord1.x - 1;
        	float t0 = 2 * i.texcoord1.y - 1;
        	float4 t4 = _pad_cb0[3] * t1 + t0 * _pad_cb0[4] + _pad_cb0[6];
        	float3 t5 = t4.xyz / t4.w;
        	float3 t7 = normalize(t5 - _pad_cb1[4].xyz);
        	float t2 = 1 / (_pad_cb1[7].z * t8 + _pad_cb1[7].w);
        	float t10 = 3 * t7.x;
        	float t3 = -3 * t7.y;
        	float t6 = 0.00166666671 * (_pad_cb0[18].y - t5.y + 0.5 * t2 * t3);
        	float t11 = 3 * t7.z;
        	float3 t12 = _t3.Sample(sampler_t3, t6).xyz;
        	float3 t13 = float3(t5.x + _pad_cb0[18].x, t5.y, t5.z + _pad_cb0[18].z);
        	float3 t14 = 0;
        	float t15 = 0;
        	float t16 = 0.75;
        	for (int t17 = 0; t17 < 10; t17 = t17 + 1) {
        		float2 t18 = (-float2(t10, t11) * t16 + t13.xz) * _pad_cb0[12].z + _pad_cb0[12].xy;
        		float t19 = -t3 * t16 + t13.y - _t4.Sample(sampler_t4, t18).y;
        		float t20 = min(t19 * _pad_cb2[12].z, 0) - (t16 + t15);
        		float t21 = -0.00166666671 * t19;
        		float4 t22 = _t3.Sample(sampler_t3, t21);
        		float3 t23 = _t5.SampleLevel(sampler_t5, t18, 3).xyz;
        		t14 = t14 + 1.5 * t16 * (t23 * t22.w) * exp(t20 * t22.xyz);
        		t13 = t13 - float3(t10, t3, t11) * t16;
        		t15 = t15 + t16;
        		t16 = 1.5 * t16;
        	}
        	float t24 = 2 * (1 / (length(t14 * _pad_cb0[1].xyz) + 1)) - 1;
        	float t25 = 0.0500000007 * (t24 * t24 * frac(123456 * cos(dot(float2(t1, t0), float2(23.1406918, 2.66514421))))) + 1;
        	return float4(lerp(t9.yzw, _pad_cb0[1].xyz * t14, saturate(t25 * (t2 >= 0.980000019 * _pad_cb1[5].z ? t9.x : t9.x * (1 - exp(t2 * -t12))))), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.0.Vertex + UltimateWater_Underwater_Base_IME.p0.9.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x, _MainTex_TexelSize.y < 0 ? 1 - i.texcoord.y : i.texcoord.y);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float2 t1 = _t1.Sample(sampler_t1, i.texcoord).xy;
        	return _t2.Sample(sampler_t2, t0 * (t1 - 0.75) * _pad_cb0[0].z + i.texcoord);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Base_IME.p0.10.Vertex + UltimateWater_Underwater_Base_IME.p0.11.Fragment
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        };
        SamplerState sampler_t0;
        float4 _MainTex_TexelSize;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	o.sv_position = i.position;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = -2 * _MainTex_TexelSize + i.texcoord;
        	o.texcoord2 = 2 * _MainTex_TexelSize + i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float t2 = _t0.Sample(sampler_t0, i.texcoord2).x;
        	bool3 t3 = float3(510 * t0 >= -510 * t0, 510 * t1 >= -510 * t1, 510 * t2 >= -510 * t2);
        	float3 t4 = (t3 ? 2.0 : -2.0) * frac(255 * float3(t0, t1, t2) * (t3 ? 0.5 : -0.5));
        	return t4.x + t4.y + t4.z < 1.5 ? 0.0 : 1.0;
        }
        
        ENDHLSL
    }
}
}
