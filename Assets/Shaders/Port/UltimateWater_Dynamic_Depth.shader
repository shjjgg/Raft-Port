// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Dynamic/Depth"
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
        ZWrite On
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Dynamic_Depth.p0.0.Vertex + UltimateWater_Dynamic_Depth.p0.1.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        };
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = mul(position, unity_ObjectToWorld);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return i.texcoord.y;
        }
        
        ENDHLSL
    }
}
}
