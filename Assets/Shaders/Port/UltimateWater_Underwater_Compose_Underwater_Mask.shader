// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Underwater/Compose Underwater Mask"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        Blend SrcAlpha SrcColor
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Underwater_Compose_Underwater_Mask.p0.0.Vertex + UltimateWater_Underwater_Compose_Underwater_Mask.p0.1.Fragment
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = _t0.Sample(sampler_t0, i.texcoord).zw;
        	return float4(t0.x > 900000 ? t0.y : 1, t0.x > 900000 ? t0.y : 1, t0.x > 900000 ? t0.y : 1, t0.x < 900000 && t0.x > 700000);
        }
        
        ENDHLSL
    }
}
}
