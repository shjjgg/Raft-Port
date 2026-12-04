// subshader 0 tags: []
// subshader 0 pass 1 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 4 () 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 5 () 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 1/6 个 pass
// subshader 1 tags: []
// subshader 1 pass 0 () 缺 VS/PS 反编译产物，跳过
// subshader 1 pass 1 () 缺 VS/PS 反编译产物，跳过
// subshader 1 pass 2 () 缺 VS/PS 反编译产物，跳过
// subshader 1: 装配 0/3 个 pass
Shader "UltimateWater/Depth/Depth Copy"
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
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Depth_Depth_Copy.p0.0.Vertex + UltimateWater_Depth_Depth_Copy.p0.1.Fragment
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
        
        	o.sv_position = float4(i.position.xyz, 1);
        	o.texcoord = i.texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return _t0.Sample(sampler_t0, i.texcoord);
        }
        
        ENDHLSL
    }
}
SubShader
{
    LOD 0
}
}
