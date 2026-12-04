// subshader 0 tags: []
// subshader 0: 装配 7/7 个 pass
Shader "UltimateWater/Utilities/FFT Utilities"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _ColorMask ("_ColorMask", Float) = 1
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
        // 变体来源: UltimateWater_Utilities_FFT_Utilities.p0.0.Vertex + UltimateWater_Utilities_FFT_Utilities.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float _MainTex_Texel_Size;
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord1 = float2(i.texcoord.x + _pad_cb0[2].x, i.texcoord.y);
        	o.texcoord2 = float2(i.texcoord.x, i.texcoord.y + _pad_cb0[2].x);
        	o.texcoord3 = float2(i.texcoord.x - _pad_cb0[2].x, i.texcoord.y);
        	o.texcoord4 = float2(i.texcoord.x, i.texcoord.y - _pad_cb0[2].x);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord1).y;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord2).y;
        	float t2 = _t0.Sample(sampler_t0, i.texcoord3).y;
        	float t3 = _t0.Sample(sampler_t0, i.texcoord4).y;
        	float t4 = _t1.Sample(sampler_t1, i.texcoord1).y;
        	float t5 = _t1.Sample(sampler_t1, i.texcoord2).y;
        	float t6 = _t1.Sample(sampler_t1, i.texcoord3).y;
        	float t7 = _t1.Sample(sampler_t1, i.texcoord4).y;
        	return float4(t2 - t0, t3 - t1, t6 - t4, t7 - t5) * _pad_cb0[4].xxyy;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "CopyDisplacements"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utilities_FFT_Utilities.p0.2.Vertex + UltimateWater_Utilities_FFT_Utilities.p0.3.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _Offset;
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = float4(0.5 * i.texcoord + _pad_cb0[3].xy, 0, 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = _t1.Sample(sampler_t1, i.texcoord.xy).xy;
        	return float4(t0.x * _pad_cb0[5].z, _t0.Sample(sampler_t0, i.texcoord.xy).x, t0.y * _pad_cb0[5].z, 0);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "CopyRB"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utilities_FFT_Utilities.p0.2.Vertex + UltimateWater_Utilities_FFT_Utilities.p0.3.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _Offset;
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = float4(0.5 * i.texcoord + _pad_cb0[3].xy, 0, 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = _t1.Sample(sampler_t1, i.texcoord.xy).xy;
        	return float4(t0.x * _pad_cb0[5].z, _t0.Sample(sampler_t0, i.texcoord.xy).x, t0.y * _pad_cb0[5].z, 0);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "CopyRG"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utilities_FFT_Utilities.p0.4.Vertex + UltimateWater_Utilities_FFT_Utilities.p0.5.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _Offset;
        
        
        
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
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = 0.5 * i.texcoord + _pad_cb0[3].xy;
        	o.texcoord1 = 0.5 * i.texcoord + _pad_cb0[3].zw;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return float4(_t0.Sample(sampler_t0, i.texcoord).xy, _t0.Sample(sampler_t0, i.texcoord1).xy);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "CopyRBAJacobian"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utilities_FFT_Utilities.p0.6.Vertex + UltimateWater_Utilities_FFT_Utilities.p0.7.Fragment
        float4 _pad_cb0[64];
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _Offset;
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	o.sv_position = i.position;
        	o.texcoord = 0.5 * float2(i.texcoord.x, 1 - i.texcoord.y) + _pad_cb0[3].xy;
        	o.texcoord1 = 0.5 * float2(i.texcoord1.x, 1 - i.texcoord1.y) + _pad_cb0[3].xy;
        	o.texcoord2 = 0.5 * float2(i.texcoord1.z, 1 - i.texcoord1.w) + _pad_cb0[3].xy;
        	o.texcoord3 = 0.5 * float2(i.texcoord2.x, 1 - i.texcoord2.y) + _pad_cb0[3].xy;
        	o.texcoord4 = 0.5 * float2(i.texcoord2.z, 1 - i.texcoord2.w) + _pad_cb0[3].xy;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = _t1.Sample(sampler_t1, i.texcoord).xy;
        	float2 t1 = _t1.Sample(sampler_t1, i.texcoord1).xy;
        	float t2 = _t1.Sample(sampler_t1, i.texcoord2).y;
        	float2 t3 = _t1.Sample(sampler_t1, i.texcoord3).xy;
        	float t4 = _t1.Sample(sampler_t1, i.texcoord4).y;
        	float2 t5 = t1 - t3;
        	float t6 = t5.y * _uCB0_4.z;
        	return float4(t0.x * _uCB0_5.z, _t0.Sample(sampler_t0, i.texcoord).x, t0.y * _uCB0_5.z, -((t5.x * _uCB0_4.z + 1) * ((t2 - t4) * _uCB0_4.z + 1) - t6 * t6));
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "DisplaceHeightmap"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utilities_FFT_Utilities.p0.8.Vertex + UltimateWater_Utilities_FFT_Utilities.p0.9.Fragment
        float4 _pad_cb0[64];
        float4 _Offset;
        Texture2D _t0;
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float texcoord : TEXCOORD;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float2 t0 = 0.75 * position.xz + 0.5;
        	float2 t1 = _t0.SampleLevel(sampler_t0, t0, 0).xz;
        	o.sv_position = float4(t1.x * _pad_cb0[5].w + 1.5 * position.x, -(t1.y * _pad_cb0[5].w + 1.5 * position.z), 0.5, 1);
        	o.texcoord = _t0.SampleLevel(sampler_t0, t0, 0).y;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return i.texcoord;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Blend"
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utilities_FFT_Utilities.p0.10.Vertex + UltimateWater_Utilities_FFT_Utilities.p0.11.Fragment
        float4 _pad_cb0[64];
        float4 _uCB0_6;
        float4 _uCB1_17;
        float4 _uCB1_18;
        float4 _uCB1_19;
        float4 _uCB1_20;
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb0[0] * i.position.x + i.position.y * _pad_cb0[1] + _pad_cb0[2] * i.position.z + _pad_cb0[3];
        	o.sv_position = _uCB1_17 * t0.x + t0.y * _uCB1_18 + _uCB1_19 * t0.z + _uCB1_20 * t0.w;
        	o.texcoord = float4(i.texcoord, 0, 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0 = _t0.Sample(sampler_t0, i.texcoord.xy);
        	float4 t1 = _t1.Sample(sampler_t1, i.texcoord.xy);
        	return lerp(t0, t1, _uCB0_6.x);
        }
        
        ENDHLSL
    }
}
}
