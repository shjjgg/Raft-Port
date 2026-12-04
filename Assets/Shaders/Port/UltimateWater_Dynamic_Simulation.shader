// subshader 0 tags: [('RenderType', 'Opaque')]
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Dynamic/Simulation"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    MatrixT2 ("Matrix t-2", 2D) = "black" {}
    MatrixT1 ("Matrix t-1", 2D) = "black" {}
    DepthT1 ("Depth t-1", 2D) = "black" {}
    Depth ("Depth", 2D) = "black" {}
    StaticDepth ("Static Depth", 2D) = "black" {}
    Propagation ("Propagation", Float) = 1
    Damping ("Damping", Float) = 1
    Gain ("Gain", Float) = 0.05
    HeightOffset ("Height offset", Float) = 2
    HeightGain ("Height gain", Float) = 2
}

SubShader
{
    Tags { "RenderType"="Opaque" }
    LOD 0
    Pass
    {
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Dynamic_Simulation.p0.0.Vertex + UltimateWater_Dynamic_Simulation.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.texcoord = i.texcoord;
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t2 = float2(i.texcoord.x, 1 / (_pad_cb0[2].w - 1) + i.texcoord.y);
        	float2 t0 = float4(float2(i.texcoord.x - 1 / (_pad_cb0[2].z - 1), i.texcoord.y), 0, 0);
        	float2 t1 = float2(1 / (_pad_cb0[2].z - 1) + i.texcoord.x, i.texcoord.y);
        	float2 t3 = float2(i.texcoord.x, i.texcoord.y - 1 / (_pad_cb0[2].w - 1));
        	float t4 = _t0.Sample(sampler_t0, t0).x;
        	float t5 = _t0.Sample(sampler_t0, t1).x;
        	float t6 = _t0.Sample(sampler_t0, t2).x;
        	float t7 = _t0.Sample(sampler_t0, t3).x;
        	float t8 = _t1.Sample(sampler_t1, i.texcoord).x;
        	if (t8 != 0 && _pad_cb0[4].y < t8) {
        		float t9 = (_t1.Sample(sampler_t1, t3).x == 0 ? 1.0 : 0) * t7;
        		float t10 = max((_t1.Sample(sampler_t1, t2).x == 0 ? 1.0 : 0) * t6, max((_t1.Sample(sampler_t1, t1).x == 0 ? 1.0 : 0) * t5, (_t1.Sample(sampler_t1, t0).x == 0 ? 1.0 : 0) * t4));
        		return max(t9, t10);
        	}
        	float t11 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t12 = _t2.Sample(sampler_t2, i.texcoord).x;
        	float t13 = lerp(0.5 * (lerp(t11, t5, _pad_cb0[3].x) + lerp(t11, t4, _pad_cb0[3].x) + lerp(t11, t6, _pad_cb0[3].x) + lerp(t11, t7, _pad_cb0[3].x)) - t12, 0, _pad_cb0[3].y);
        	float4 t14 = _t3.Sample(sampler_t3, i.texcoord);
        	float t15 = abs((t14.w - _pad_cb0[4].y) * _pad_cb0[4].x) + abs(_pad_cb0[3].w) + 1;
        	float t16 = t15 * t15;
        	float t17 = clamp((float)sign(sign(t14.y) * 2 + 1) * (length(t14.xyz) * _pad_cb0[3].z) / (t16 * t16 * t15), -5, 5);
        	return t13 + t17;
        }
        
        ENDHLSL
    }
}
}
