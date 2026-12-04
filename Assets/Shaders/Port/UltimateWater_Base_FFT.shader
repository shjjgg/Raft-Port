// subshader 0 tags: []
// subshader 0 pass 1 (vFFT1) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 (hFFT2) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (vFFT2) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 4 (vFFT1r) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 5 (vFFT2r) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 1/6 个 pass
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
        float4 _pad_cb0[64];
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
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, float2(i.texcoord.x, _pad_cb0[2].x)).y;
        	float3 t1 = _t0.Sample(sampler_t0, float2(i.texcoord.x, _pad_cb0[2].x)).xzw;
        	float2 t2 = _t1.Sample(sampler_t1, float2(t0, i.texcoord.y)).yx;
        	float2 t3 = _t1.Sample(sampler_t1, float2(t1.x, i.texcoord.y)).xy;
        	return float4(t1.y * t2.y + t3.x - t1.z * t2.x, t1.z * t2.y + t3.y + t1.y * t2.x, 0, 1);
        }
        
        ENDHLSL
    }
}
}
