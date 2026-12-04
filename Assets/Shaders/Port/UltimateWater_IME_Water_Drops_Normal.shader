// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/IME/Water Drops Normal"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _NormalMap ("Overlay", 2D) = "white" {}
    _Intensity ("Intensity", Float) = 0.5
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
        // 变体来源: UltimateWater_IME_Water_Drops_Normal.p0.0.Vertex + UltimateWater_IME_Water_Drops_Normal.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _ScreenParams;
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x, max(_pad_cb0[6].y / _pad_cb0[6].x, 0.850000024) * i.texcoord.y);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _t0.Sample(sampler_t0, i.texcoord1).xyw;
        	float t1 = _t1.Sample(sampler_t1, i.texcoord).x;
        	float t2 = _t2.Sample(sampler_t2, i.texcoord).x;
        	float t3 = _t3.Sample(sampler_t3, i.texcoord).x;
        	float t4 = step(t3, 900000) * ((1 - t2) * t1);
        	return _t4.Sample(sampler_t4, t4 * (2 * float2(t0.x * t0.z, t0.y) - 1) * _pad_cb0[2].x + i.texcoord);
        }
        
        ENDHLSL
    }
}
}
