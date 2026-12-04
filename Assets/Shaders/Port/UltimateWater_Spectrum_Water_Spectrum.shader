// subshader 0 tags: []
// subshader 0: 装配 7/7 个 pass
Shader "UltimateWater/Spectrum/Water Spectrum"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _TileSizeLookup ("_TileSizeLookup", 2D) = "white" {}
    _Gravity ("_Gravity", Float) = 9.81
    _PlaneSizeInv ("_PlaneSizeInv", Float) = 0.01
    _TargetResolution ("_TargetResolution", Range(0, 1)) = 256
    _LoopDuration ("_LoopDuration", Float) = 10
}

SubShader
{
    LOD 0
    Pass
    {
        Name "Spectrum"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.0.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.2.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_TexelSize;
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 2 * (-0.5 * _pad_cb0[3].xy + i.texcoord);
        	o.texcoord1 = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = step(0.5, i.texcoord1.y);
        	float t1 = step(0.5, i.texcoord1.x);
        	float3 t2 = _t0.Sample(sampler_t0, float2(t1, t0)).xyz;
        	float t3 = sqrt(length(6.28318548 * ((frac(i.texcoord + 0.5) - 0.5) * (t2.z * _pad_cb0[2].zw))) * _pad_cb0[2].y) * _pad_cb0[2].x;
        	float t4 = sin(t3);
        	float t5 = cos(t3);
        	float2 t6 = t2.xy - i.texcoord1 + _pad_cb0[3].xy;
        	float2 t7 = _t1.Sample(sampler_t1, i.texcoord1).xy;
        	float2 t8 = floor(2 * t6);
        	float2 t9 = float2(t1 != t8.x ? i.texcoord1.x : t6.x, t0 != t8.y ? i.texcoord1.y : t6.y);
        	float2 t10 = _t1.Sample(sampler_t1, t9).xy;
        	float2 t11 = t7 - t10;
        	float2 t12 = t7 + t10;
        	return float4(t12.x * t5 - t4 * t12.y, t11.x * t4 + t5 * t11.y, 0, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Animate Normal"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.0.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.4.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_TexelSize;
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 2 * (-0.5 * _pad_cb0[3].xy + i.texcoord);
        	o.texcoord1 = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = step(0.5, i.texcoord1);
        	float3 t1 = _t0.Sample(sampler_t0, t0).xyz;
        	float2 t2 = t1.xy - i.texcoord1 + _pad_cb0[3].xy;
        	float2 t3 = t0 != floor(2 * t2) ? i.texcoord1 : t2;
        	float2 t4 = 6.28318548 * ((frac(i.texcoord + 0.5) - 0.5) * (t1.z * _pad_cb0[2].zw));
        	float t5 = sqrt(length(t4) * _pad_cb0[2].y) * _pad_cb0[2].x;
        	float t6 = cos(t5);
        	float t7 = sin(t5);
        	float2 t8 = _t1.Sample(sampler_t1, i.texcoord1).xy;
        	float2 t9 = _t1.Sample(sampler_t1, t3).xy;
        	float2 t10 = t8 + t9;
        	float t11 = t10.x * t6 - t10.y * t7;
        	float2 t12 = t8 - t9;
        	float t13 = t12.x * t7 + t12.y * t6;
        	return t4.xxyy * float4(-t13, t11, -t13, t11);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Spectrumx3"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.0.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.6.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_TexelSize;
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 2 * (-0.5 * _pad_cb0[3].xy + i.texcoord);
        	o.texcoord1 = i.texcoord;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = _t1.Sample(sampler_t1, i.texcoord1).xy;
        	float2 t1 = step(0.5, i.texcoord1);
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyz;
        	float2 t3 = t2.xy - i.texcoord1 + _pad_cb0[3].xy;
        	float2 t4 = t1 != floor(2 * t3) ? i.texcoord1 : t3;
        	float2 t5 = 6.28318548 * ((frac(i.texcoord + 0.5) - 0.5) * (t2.z * _pad_cb0[2].zw));
        	float2 t6 = length(frac(i.texcoord)) < 0.000199999995 ? 0.707107008 : normalize(t5);
        	float t7 = sqrt(length(t5) * _pad_cb0[2].y) * _pad_cb0[2].x;
        	float t8 = cos(t7);
        	float t9 = sin(t7);
        	float2 t10 = _t1.Sample(sampler_t1, t4).xy;
        	float2 t11 = t0 - t10;
        	float t12 = t8 * t11.y;
        	float t13 = t9 * t11.x;
        	float2 t14 = t0 + t10;
        	float t15 = t9 * t14.y;
        	float t16 = t8 * t14.x;
        	o.sv_target = float4(t16 - t15, t13 + t12, 1, 1);
        	o.sv_target1 = t5.xxyy * float4(-(t13 + t12), t16 - t15, -(t13 + t12), t16 - t15);
        	o.sv_target2 = t6.xxyy * float4(t13 + t12, -(t16 - t15), t13 + t12, -(t16 - t15));
        
        	return o;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Directional Spectrum (Simple)"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.0.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.8.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_TexelSize;
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 2 * (-0.5 * _pad_cb0[3].xy + i.texcoord);
        	o.texcoord1 = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _t0.Sample(sampler_t0, i.texcoord1).xyz;
        	float t1 = _t1.Sample(sampler_t1, step(0.5, i.texcoord1)).z;
        	float2 t2 = 6.28318548 * ((frac(i.texcoord + 0.5) - 0.5) * (t1 * _pad_cb0[2].zw));
        	float t3 = dot(_pad_cb0[4].zw, length(frac(i.texcoord)) < 0.000199999995 ? _pad_cb0[4].zw : normalize(t2));
        	float t4 = sqrt(t0.z * (dot((float2)t3, (float2)t3) - 1) + 1);
        	float t5 = t3 < 0 ? t4 * _pad_cb0[5].x : t4;
        	return float4(t5 * t0.xy, 0, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Add Spectrum"
        ZWrite Off
        ZTest Always
        Cull Off
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.10.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.12.Fragment
        float4 _pad_cb0[64];
        float4 _uCB1_17;
        float4 _uCB1_18;
        float4 _uCB1_19;
        float4 _uCB1_20;
        float4 _MainTex_TexelSize;
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[0] * i.position.x + i.position.y * _pad_cb0[1] + _pad_cb0[2] * i.position.z + _pad_cb0[3];
        	o.sv_position = _uCB1_17 * t0.x + t0.y * _uCB1_18 + _uCB1_19 * t0.z + _uCB1_20 * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return _t0.Sample(sampler_t0, i.texcoord) * _pad_cb0[4].x;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Animate Displacements"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.0.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.14.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_TexelSize;
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 2 * (-0.5 * _pad_cb0[3].xy + i.texcoord);
        	o.texcoord1 = i.texcoord;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = _t1.Sample(sampler_t1, i.texcoord1).xy;
        	float2 t1 = step(0.5, i.texcoord1);
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyz;
        	float2 t3 = t2.xy - i.texcoord1 + _pad_cb0[3].xy;
        	float2 t4 = t1 != floor(2 * t3) ? i.texcoord1 : t3;
        	float2 t5 = 6.28318548 * ((frac(i.texcoord + 0.5) - 0.5) * (t2.z * _pad_cb0[2].zw));
        	float2 t6 = length(frac(i.texcoord)) < 0.000199999995 ? 0.707107008 : normalize(t5);
        	float t7 = sqrt(length(t5) * _pad_cb0[2].y) * _pad_cb0[2].x;
        	float t8 = cos(t7);
        	float t9 = sin(t7);
        	float2 t10 = _t1.Sample(sampler_t1, t4).xy;
        	float2 t11 = t0 - t10;
        	float t12 = t8 * t11.y;
        	float t13 = t9 * t11.x;
        	float2 t14 = t0 + t10;
        	float t15 = t9 * t14.y;
        	float t16 = t8 * t14.x;
        	o.sv_target = float4(t16 - t15, t13 + t12, 1, 1);
        	o.sv_target1 = t6.xxyy * float4(t13 + t12, -(t16 - t15), t13 + t12, -(t16 - t15));
        
        	return o;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Directional Spectrum (Complex)"
        ZWrite Off
        ZTest Always
        Cull Off
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Spectrum_Water_Spectrum.p0.0.Vertex + UltimateWater_Spectrum_Water_Spectrum.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_TexelSize;
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 2 * (-0.5 * _pad_cb0[3].xy + i.texcoord);
        	o.texcoord1 = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	if (length(frac(i.texcoord)) < 0.000199999995) return float4(0, 0, 0, 1);
        	float t4 = _t1.Sample(sampler_t1, step(0.5, i.texcoord1)).z;
        	float2 t5 = 6.28318548 * ((frac(i.texcoord + 0.5) - 0.5) * (t4 * _pad_cb0[2].zw));
        	float t0 = dot(t5, t5);
        	float t6 = sqrt(t0);
        	float t1 = t5.x / t6;
        	float t2 = t5.y / t6;
        	float t3 = -2 * t2 * _pad_cb0[5].z - 2 * t1 * _pad_cb0[5].y;
        	float t7 = t3 * t3 - 4 * (dot(_pad_cb0[5].yz, _pad_cb0[5].yz) - _pad_cb0[6].y);
        	if (t7 < 0) return float4(0, 0, 0, 1);
        	float t8 = sqrt(t7) - t3;
        	t3 = -sqrt(t7) - t3;
        	if (t3 > 0 && t8 > 0) return float4(0, 0, 0, 1);
        	float t9 = pow(0.0000454545443 * _pad_cb0[5].w, 0.400000006);
        	float t10 = exp2(-1.44269502 * t9);
        	float t11 = 0.0600000024 * pow(1 / (t10 + exp(t9)) * (exp(t9) - t10), -0.75);
        	float t12 = sqrt(t0) / (t11 * t11 * _pad_cb0[2].y);
        	float t13 = _pad_cb0[4].z * t1 + _pad_cb0[4].w * t2;
        	float t14 = 0.5 * t3;
        	float t15 = 0.5 * t8;
        	float t16 = exp(t12 * t12 * (0 >= t14 * t15 ? 0 : -0.000000999999997 * min(-t14, -t15)));
        	float t17 = length(float2(t1 * t15 - t14 * t1, t2 * t15 - t14 * t2)) / _pad_cb0[6].x;
        	float3 t18 = _t0.Sample(sampler_t0, i.texcoord1).xyz;
        	float t19 = sqrt(t18.z * (dot((float2)t13, (float2)t13) - 1) + 1);
        	float t20 = t13 < 0 ? t19 * _pad_cb0[5].x : t19;
        	return float4(t16 * (t17 * (t20 * t18.xy)) * _pad_cb0[4].xx, 0, 1);
        }
        
        ENDHLSL
    }
}
}
