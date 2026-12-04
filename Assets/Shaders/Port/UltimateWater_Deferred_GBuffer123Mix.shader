// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Deferred/GBuffer123Mix"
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
        Blend OneMinusSrcAlpha SrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Deferred_GBuffer123Mix.p0.0.Vertex + UltimateWater_Deferred_GBuffer123Mix.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _ZBufferParams;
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
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	o.sv_position = float4(i.position.x, -i.position.y, i.position.zw);
        	o.texcoord = float4(i.texcoord, 0, 0);
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float t0 = _t0.SampleLevel(sampler_t0, i.texcoord.xy, i.texcoord.w).x;
        	float t1 = _t1.SampleLevel(sampler_t1, i.texcoord.xy, i.texcoord.w).x;
        	float t2 = 5 * (1 / (_pad_cb0[7].z * t1 + _pad_cb0[7].w) - 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w));
        	o.sv_target = float4(_t2.SampleLevel(sampler_t2, i.texcoord.xy, i.texcoord.w).xyz, saturate(t2));
        	o.sv_target1 = float4(_t3.SampleLevel(sampler_t3, i.texcoord.xy, i.texcoord.w).xyz, saturate(t2));
        	o.sv_target2 = float4(_t4.SampleLevel(sampler_t4, i.texcoord.xy, i.texcoord.w).xyz, saturate(t2));
        
        	return o;
        }
        
        ENDHLSL
    }
}
}
