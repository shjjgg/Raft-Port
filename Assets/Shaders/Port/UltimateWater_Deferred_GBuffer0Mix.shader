// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Deferred/GBuffer0Mix"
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
        // 变体来源: UltimateWater_Deferred_GBuffer0Mix.p0.0.Vertex + UltimateWater_Deferred_GBuffer0Mix.p0.1.Fragment
        float4 _pad_cb1[64];
        
        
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
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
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
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = float4(i.texcoord, 0, 0);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.SampleLevel(sampler_t0, i.texcoord.xy, i.texcoord.w).x;
        	float t1 = _t1.SampleLevel(sampler_t1, i.texcoord.xy, i.texcoord.w).x;
        	if (t1 < t0) {
        		float2 t2 = float2(_t2.SampleLevel(sampler_t2, i.texcoord.xy, i.texcoord.w).w, 0.875);
        		float2 t3 = _t3.SampleLevel(sampler_t3, t2, 0).xy;
        		return float4(_t2.SampleLevel(sampler_t2, i.texcoord.xy, i.texcoord.w).y * t3.x / t3.y, _t2.SampleLevel(sampler_t2, i.texcoord.xy, i.texcoord.w).yz, 1);
        	} else {
        		return _t4.SampleLevel(sampler_t4, i.texcoord.xy, i.texcoord.w);
        	}
        }
        
        ENDHLSL
    }
}
}
