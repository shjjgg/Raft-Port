// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "UltimateWater/Foam/Local"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "white" {}
    _FoamParameters ("_FoamParameters", Range(0, 1)) = 0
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
        // 变体来源: UltimateWater_Foam_Local.p0.0.Vertex + UltimateWater_Foam_Local.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float2 _WaterOffsetDelta;
        float3 _SurfaceOffset;
        row_major float4x4 _WaterProjectorPreviousVP;
        
        
        
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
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
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        SamplerState sampler_t1;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float4 t1 = mul(position, unity_ObjectToWorld);
        	float2 t2 = t1.xz + _pad_cb0[10].xy;
        	float4 t3 = _pad_cb0[12] * t2.x + t1.y * _pad_cb0[13] + _pad_cb0[14] * t2.y;
        	float t4 = 0.5 * (_pad_cb0[15].w * t1.w + t3.w);
        	float4 t5 = _pad_cb3[17] * t0.x + t0.y * _pad_cb3[18] + _pad_cb3[19] * t0.z;
        	float t6 = 0.5 * (_pad_cb3[20].w * t0.w + t5.w);
        	float2 t7 = _pad_cb0[15].xy * t1.w + t3.xy;
        	o.sv_position = _pad_cb3[20] * t0.w + t5;
        	o.texcoord = float4(t6 + 0.5 * (_pad_cb3[20].x * t0.w + t5.x), t6 + 0.5 * (_pad_cb3[20].y * t0.w + t5.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t0.w + t5.zw);
        	o.texcoord1 = t1.xz + _pad_cb0[11].xz;
        	o.texcoord2 = float4(t4 + 0.5 * t7.x, t4 + 0.5 * _pad_cb1[5].x * t7.y, _pad_cb0[15].zw * t1.w + t3.zw);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0;
        	bool2 t1 = i.texcoord2.xy >= 0;
        	bool2 t2 = i.texcoord2.w >= i.texcoord2.xy;
        	if (t2.y && t1.y && t2.x && t1.x) {
        		t0 = _t0.Sample(sampler_t0, i.texcoord2.xy / i.texcoord2.w).x;
        	} else {
        		t0 = 0;
        	}
        	float2 t3 = 2 * (i.texcoord.xy / i.texcoord.w) - 1;
        	float2 t4 = t3 * t3 * (t3 * t3);
        	float2 t5 = i.texcoord1 * _pad_cb0[9].w;
        	float2 t6 = i.texcoord1 * _pad_cb0[9].z;
        	float2 t7 = i.texcoord1 * _pad_cb0[9].x;
        	float2 t8 = i.texcoord1 * _pad_cb0[9].y;
        	float4 t9 = _t2.Sample(sampler_t2, t8) + _t1.Sample(sampler_t1, t7) + _t3.Sample(sampler_t3, t6);
        	float t10 = t9.y + _t4.Sample(sampler_t4, t5).y;
        	float2 t11 = -t4 * t4 + 1;
        	return float4(max(min(t11.y, t11.x) * (1 - exp2(-0.0721347556 * (13.8629436 * (log2(1 / (1 - min(t0, 0.999000013))) * _pad_cb0[6].w) + (0.5 * (t9.w + _t4.Sample(sampler_t4, t5).w) + max(t10 * t10 - (t9.z + _t4.Sample(sampler_t4, t5).z) * (t9.x + _t4.Sample(sampler_t4, t5).x) + 0.939999998, 0)) * _pad_cb0[6].x))), 0), 0, 0, 0);
        }
        
        ENDHLSL
    }
}
}
