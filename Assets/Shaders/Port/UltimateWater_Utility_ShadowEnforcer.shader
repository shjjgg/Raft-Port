// subshader 0 tags: [('RenderType', 'Opaque')]
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Utility/ShadowEnforcer"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
}

SubShader
{
    Tags { "RenderType"="Opaque" }
    LOD 100
    Pass
    {
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_ShadowEnforcer.p0.0.Vertex + UltimateWater_Utility_ShadowEnforcer.p0.1.Fragment
        float4 _pad_cb1[64];
        
        
        
        float4 vert(float4 position : POSITION) : SV_Position
        {
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	return _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        }
        
        float4 frag(float4 sv_position : SV_Position) : SV_Target
        {
        	return 0;
        }
        
        ENDHLSL
    }
}
}
