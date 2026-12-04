// subshader 0 tags: [('CustomType', 'WaterInteraction')]
// subshader 0: 装配 1/1 个 pass
// subshader 1 tags: [('CustomType', 'GlobalWaterInteraction')]
// subshader 1: 装配 1/1 个 pass
// subshader 2 tags: [('CustomType', 'WaterInteractionDynamic')]
// subshader 2: 装配 1/1 个 pass
Shader "UltimateWater/Utility/ShorelineMaskRender"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
    _WaveDampingThreshold ("_WaveDampingThreshold", Float) = 0
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite On
        Cull Off
        Blend DstColor Zero
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_ShorelineMaskRender.p0.0.Vertex + UltimateWater_Utility_ShorelineMaskRender.p0.1.Fragment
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
        	return _t0.Sample(sampler_t0, i.texcoord).x;
        }
        
        ENDHLSL
    }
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
        // 变体来源: UltimateWater_Utility_ShorelineMaskRender.p0.2.Vertex + UltimateWater_Utility_ShorelineMaskRender.p0.3.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _OffsetScale;
        
        
        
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
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = (unity_ObjectToWorld[0].xz * position.x + unity_ObjectToWorld[1].xz * position.y + unity_ObjectToWorld[2].xz * position.z + unity_ObjectToWorld[3].xz * position.w) * _pad_cb0[4].zw + _pad_cb0[4].xy;
        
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
    Pass
    {
        ZWrite On
        Blend DstColor Zero
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_ShorelineMaskRender.p0.4.Vertex + UltimateWater_Utility_ShorelineMaskRender.p0.5.Fragment
        float4 _pad_cb1[64];
        
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float texcoord : TEXCOORD;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float texcoord : TEXCOORD;
        };
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = dot(float4(unity_ObjectToWorld[0].y, unity_ObjectToWorld[1].y, unity_ObjectToWorld[2].y, unity_ObjectToWorld[3].y), position);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return 1 - min(i.texcoord * float4(0.5, 1, 0.100000001, 0.0399999991), 1);
        }
        
        ENDHLSL
    }
}
}
