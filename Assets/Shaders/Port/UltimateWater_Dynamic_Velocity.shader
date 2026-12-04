// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Dynamic/Velocity"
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
        // 变体来源: UltimateWater_Dynamic_Velocity.p0.0.Vertex + UltimateWater_Dynamic_Velocity.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        row_major float4x4 _PreviousWorld;
        row_major float4x4 _CurrentWorld;
        float _Data;
        
        
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float4 t1 = _pad_cb0[6] * position.x + position.y * _pad_cb0[7] + _pad_cb0[8] * position.z;
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = _pad_cb0[9] * position.w + t1;
        	o.texcoord1 = (_pad_cb0[9].xyz * position.w + t1.xyz - (_pad_cb0[2].xyz * position.x + position.y * _pad_cb0[3].xyz + _pad_cb0[4].xyz * position.z + _pad_cb0[5].xyz * position.w)) * _pad_cb0[10].x;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	if (0.0199999996 + _pad_cb0[10].y < i.texcoord.y) {
        		discard;
        	}
        	return float4(i.texcoord1, i.texcoord.y);
        }
        
        ENDHLSL
    }
}
}
