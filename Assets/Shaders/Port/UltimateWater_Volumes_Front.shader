// subshader 0 tags: [('CustomType', 'WaterVolume')]
// subshader 0: 装配 2/2 个 pass
Shader "UltimateWater/Volumes/Front"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _WaterId ("_WaterId", Range(0, 1)) = 2
    _WaterStencilId ("_WaterStencilId", Float) = 0
    _WaterStencilIdInv ("_WaterStencilIdInv", Float) = 0
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite On
        ZTest Less
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Volumes_Front.p0.0.Vertex + UltimateWater_Volumes_Front.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        };
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float4 t1 = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z;
        	o.sv_position = _pad_cb1[20] * t0.w + t1;
        	o.texcoord = _pad_cb1[20].zw * t0.w + t1.zw;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return float4(_pad_cb0[2].x, 0, i.texcoord.x / i.texcoord.y, 0);
        }
        
        ENDHLSL
    }
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Front
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Volumes_Front.p0.2.Vertex + UltimateWater_Volumes_Front.p0.3.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        
        
        
        float4 vert(float4 position : POSITION) : SV_Position
        {
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	return _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        }
        
        
        float4 frag(float4 sv_position : SV_Position) : SV_Target
        {
        	return float4(_pad_cb0[2].x, 0, 1, 0);
        }
        
        ENDHLSL
    }
}
}
