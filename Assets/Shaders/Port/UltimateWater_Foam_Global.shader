// subshader 0 tags: []
// subshader 0: 装配 2/2 个 pass
Shader "UltimateWater/Foam/Global"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("_MainTex", 2D) = "black" {}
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
        // 变体来源: UltimateWater_Foam_Global.p0.0.Vertex + UltimateWater_Foam_Global.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float2 _MainTex_TexelSize;
        float4 _SampleDir1;
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = -0.00000199999999 * _pad_cb0[5].zw + i.texcoord;
        	o.texcoord1 = float2(i.texcoord.x + _pad_cb0[4].x, i.texcoord.y);
        	o.texcoord2 = float2(i.texcoord.x, i.texcoord.y + _pad_cb0[4].x);
        	o.texcoord3 = float2(i.texcoord.x - _pad_cb0[4].x, i.texcoord.y);
        	o.texcoord4 = float2(i.texcoord.x, i.texcoord.y - _pad_cb0[4].x);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0 = _t0.Sample(sampler_t0, i.texcoord);
        	float2 t1 = _t1.Sample(sampler_t1, i.texcoord1).xz;
        	float t2 = _t1.Sample(sampler_t1, i.texcoord2).z;
        	float2 t3 = _t1.Sample(sampler_t1, i.texcoord3).xz;
        	float t4 = _t1.Sample(sampler_t1, i.texcoord4).z;
        	float2 t5 = _t2.Sample(sampler_t2, i.texcoord1).xz;
        	float t6 = _t2.Sample(sampler_t2, i.texcoord2).z;
        	float2 t7 = _t2.Sample(sampler_t2, i.texcoord3).xz;
        	float t8 = _t2.Sample(sampler_t2, i.texcoord4).z;
        	float2 t9 = _t3.Sample(sampler_t3, i.texcoord1).xz;
        	float t10 = _t3.Sample(sampler_t3, i.texcoord2).z;
        	float2 t11 = _t3.Sample(sampler_t3, i.texcoord3).xz;
        	float t12 = _t3.Sample(sampler_t3, i.texcoord4).z;
        	float2 t13 = _t4.Sample(sampler_t4, i.texcoord1).xz;
        	float t14 = _t4.Sample(sampler_t4, i.texcoord2).z;
        	float2 t15 = _t4.Sample(sampler_t4, i.texcoord3).xz;
        	float t16 = _t4.Sample(sampler_t4, i.texcoord4).z;
        	float2 t17 = t15 - t13;
        	float t18 = -0.699999988 * (t17.y * _pad_cb0[7].w);
        	float2 t19 = t11 - t9;
        	float t20 = -0.699999988 * (t19.y * _pad_cb0[7].z);
        	float2 t21 = t7 - t5;
        	float t22 = -0.699999988 * (t21.y * _pad_cb0[7].y);
        	float2 t23 = t3 - t1;
        	float t24 = -0.699999988 * (t23.y * _pad_cb0[7].x);
        	return float4(dot(float2(t0.x, max(0.939999998 - ((-0.699999988 * (t23.x * _pad_cb0[7].x) + 1) * (-0.699999988 * ((t4 - t2) * _pad_cb0[7].x) + 1) - t24 * t24), 0)), _pad_cb0[6].wx * float2(1, 6)), dot(float2(t0.y, max(0.939999998 - ((-0.699999988 * (t21.x * _pad_cb0[7].y) + 1) * (-0.699999988 * ((t8 - t6) * _pad_cb0[7].y) + 1) - t22 * t22), 0)), _pad_cb0[6].wx * float2(1, 6)), dot(float2(t0.z, max(0.939999998 - ((-0.699999988 * (t19.x * _pad_cb0[7].z) + 1) * (-0.699999988 * ((t12 - t10) * _pad_cb0[7].z) + 1) - t20 * t20), 0)), _pad_cb0[6].wx * float2(1, 6)), dot(float2(t0.w, max(0.939999998 - ((-0.699999988 * (t17.x * _pad_cb0[7].w) + 1) * (-0.699999988 * ((t16 - t14) * _pad_cb0[7].w) + 1) - t18 * t18), 0)), _pad_cb0[6].wx * float2(1, 6)));
        }
        
        ENDHLSL
    }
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
        // 变体来源: UltimateWater_Foam_Global.p0.2.Vertex + UltimateWater_Foam_Global.p0.3.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float _WaterTileSizeInvSRT;
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	float t1 = dot(float2(0.00300000003, 0.200000003), _pad_cb0[9].xx * float2(-0.200000003, 1) + float2(0.0750000030, 0));
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord = float2(t1, 0.000225000011) + i.texcoord;
        	o.texcoord1 = i.texcoord - float2(t1, 0.000225000011);
        	o.texcoord2 = float2(0.000225000011, t1) + i.texcoord;
        	o.texcoord3 = i.texcoord - float2(0.000225000011, t1);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = _t0.Sample(sampler_t0, i.texcoord).xz;
        	float2 t1 = _t0.Sample(sampler_t0, i.texcoord1).xz;
        	float2 t2 = (t0 - t1) * _pad_cb0[6].y;
        	float t3 = _t0.Sample(sampler_t0, i.texcoord2).z;
        	float t4 = _t0.Sample(sampler_t0, i.texcoord3).z;
        	float2 t5 = float2(t2.x, (t3 - t4) * _pad_cb0[6].y);
        	float2 t6 = t5 + 1;
        	return float4(t5.x + 0.25, abs(t2.y), t5.y + 0.25, max(abs(t2.y) * abs(t2.y) - t6.y * t6.x + 0.939999998, 0));
        }
        
        ENDHLSL
    }
}
}
