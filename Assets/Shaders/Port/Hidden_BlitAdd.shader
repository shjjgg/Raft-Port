// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "Hidden/BlitAdd"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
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
        // 变体来源: Hidden_BlitAdd.p0.0.Vertex + Hidden_BlitAdd.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _MainTex_ST;
        
        
        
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
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = i.texcoord * _pad_cb0[2].xy + _pad_cb0[2].zw;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _pad_cb0[3].y < 0 ? 1 - i.texcoord.y : i.texcoord.y;
        	float4 t1 = _t0.Sample(sampler_t0, i.texcoord);
        	float4 t2 = _t1.Sample(sampler_t1, float2(i.texcoord.x, t0));
        	return float4(t2.xyz * t1.w + t1.xyz, t2.w * t1.w);
        }
        
        ENDHLSL
    }
}
}
