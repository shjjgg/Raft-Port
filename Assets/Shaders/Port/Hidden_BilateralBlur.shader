// subshader 0 tags: []
// subshader 0: 装配 13/13 个 pass
Shader "Hidden/BilateralBlur"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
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
        // 变体来源: Hidden_BilateralBlur.p0.0.Vertex + Hidden_BilateralBlur.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ZBufferParams;
        
        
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
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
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
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t0.Sample(sampler_t0, i.texcoord, int2(-1, 0)).x;
        	float t3 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t2 + _pad_cb0[7].w));
        	float t4 = exp2(-1.44269502 * (t3 * t3));
        	float t5 = 0.0835472643 * t4;
        	float t6 = _t0.Sample(sampler_t0, i.texcoord, int2(-2, 0)).x;
        	float t7 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t6 + _pad_cb0[7].w));
        	float t8 = exp2(-1.44269502 * (t7 * t7));
        	float t9 = 0.0779864416 * t8;
        	float t10 = _t0.Sample(sampler_t0, i.texcoord, int2(-3, 0)).x;
        	float t11 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t10 + _pad_cb0[7].w));
        	float t12 = exp2(-1.44269502 * (t11 * t11));
        	float t13 = 0.0695286617 * t12;
        	float t14 = _t0.Sample(sampler_t0, i.texcoord, int2(-4, 0)).x;
        	float t15 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t14 + _pad_cb0[7].w));
        	float t16 = exp2(-1.44269502 * (t15 * t15));
        	float t17 = 0.0592061132 * t16;
        	float t18 = _t0.Sample(sampler_t0, i.texcoord, int2(-5, 0)).x;
        	float t19 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t18 + _pad_cb0[7].w));
        	float t20 = exp2(-1.44269502 * (t19 * t19));
        	float t21 = 0.0481534190 * t20;
        	float t22 = _t0.Sample(sampler_t0, i.texcoord, int2(-6, 0)).x;
        	float t23 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t22 + _pad_cb0[7].w));
        	float t24 = exp2(-1.44269502 * (t23 * t23));
        	float t25 = 0.0374063700 * t24;
        	float t26 = _t0.Sample(sampler_t0, i.texcoord, int2(-7, 0)).x;
        	float t27 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t26 + _pad_cb0[7].w));
        	float t28 = exp2(-1.44269502 * (t27 * t27));
        	float t29 = 0.0277537704 * t28;
        	float t30 = _t0.Sample(sampler_t0, i.texcoord, int2(1, 0)).x;
        	float t31 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t30 + _pad_cb0[7].w));
        	float t32 = exp2(-1.44269502 * (t31 * t31));
        	float t33 = 0.0835472643 * t32;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord, int2(2, 0)).x;
        	float t35 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t34 + _pad_cb0[7].w));
        	float t36 = exp2(-1.44269502 * (t35 * t35));
        	float t37 = 0.0779864416 * t36;
        	float t38 = _t0.Sample(sampler_t0, i.texcoord, int2(3, 0)).x;
        	float t39 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t38 + _pad_cb0[7].w));
        	float t40 = exp2(-1.44269502 * (t39 * t39));
        	float t41 = 0.0695286617 * t40;
        	float t42 = _t0.Sample(sampler_t0, i.texcoord, int2(4, 0)).x;
        	float t43 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t42 + _pad_cb0[7].w));
        	float t44 = exp2(-1.44269502 * (t43 * t43));
        	float t45 = 0.0592061132 * t44;
        	float t46 = _t0.Sample(sampler_t0, i.texcoord, int2(5, 0)).x;
        	float t47 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t46 + _pad_cb0[7].w));
        	float t48 = exp2(-1.44269502 * (t47 * t47));
        	float t49 = 0.0481534190 * t48;
        	float t50 = _t0.Sample(sampler_t0, i.texcoord, int2(6, 0)).x;
        	float t51 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t50 + _pad_cb0[7].w));
        	float t52 = exp2(-1.44269502 * (t51 * t51));
        	float t53 = 0.0374063700 * t52;
        	float t54 = _t0.Sample(sampler_t0, i.texcoord, int2(7, 0)).x;
        	float t55 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t54 + _pad_cb0[7].w));
        	float t56 = exp2(-1.44269502 * (t55 * t55));
        	float t57 = 0.0277537704 * t56;
        	float t58 = 0.0277537704 * t28 + 0.0854876339 + 0.0374063700 * t24 + 0.0481534190 * t20 + 0.0592061132 * t16 + 0.0695286617 * t12 + 0.0779864416 * t8 + 0.0835472643 * t4 + 0.0835472643 * t32 + 0.0779864416 * t36 + 0.0695286617 * t40 + 0.0592061132 * t44 + 0.0481534190 * t48 + 0.0374063700 * t52 + 0.0277537704 * t56;
        	float3 t59 = _t1.Sample(sampler_t1, i.texcoord).xyz;
        	float3 t60 = _t1.Sample(sampler_t1, i.texcoord, int2(-1, 0)).xyz;
        	float3 t61 = _t1.Sample(sampler_t1, i.texcoord, int2(-2, 0)).xyz;
        	float3 t62 = _t1.Sample(sampler_t1, i.texcoord, int2(-3, 0)).xyz;
        	float3 t63 = _t1.Sample(sampler_t1, i.texcoord, int2(-4, 0)).xyz;
        	float3 t64 = _t1.Sample(sampler_t1, i.texcoord, int2(-5, 0)).xyz;
        	float3 t65 = _t1.Sample(sampler_t1, i.texcoord, int2(-6, 0)).xyz;
        	float3 t66 = _t1.Sample(sampler_t1, i.texcoord, int2(-7, 0)).xyz;
        	float3 t67 = _t1.Sample(sampler_t1, i.texcoord, int2(1, 0)).xyz;
        	float3 t68 = _t1.Sample(sampler_t1, i.texcoord, int2(2, 0)).xyz;
        	float3 t69 = _t1.Sample(sampler_t1, i.texcoord, int2(3, 0)).xyz;
        	float3 t70 = _t1.Sample(sampler_t1, i.texcoord, int2(4, 0)).xyz;
        	float3 t71 = _t1.Sample(sampler_t1, i.texcoord, int2(5, 0)).xyz;
        	float3 t72 = _t1.Sample(sampler_t1, i.texcoord, int2(6, 0)).xyz;
        	float3 t73 = _t1.Sample(sampler_t1, i.texcoord, int2(7, 0)).xyz;
        	return float4((0.0854876339 * t59 + t66 * t29 + t25 * t65 + t21 * t64 + t17 * t63 + t13 * t62 + t9 * t61 + t5 * t60 + t33 * t67 + t37 * t68 + t41 * t69 + t45 * t70 + t49 * t71 + t53 * t72 + t57 * t73) / t58, _t1.Sample(sampler_t1, i.texcoord).w);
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
        // 变体来源: Hidden_BilateralBlur.p0.0.Vertex + Hidden_BilateralBlur.p0.2.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ZBufferParams;
        
        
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
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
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
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -1)).x;
        	float t3 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t2 + _pad_cb0[7].w));
        	float t4 = exp2(-1.44269502 * (t3 * t3));
        	float t5 = 0.0835472643 * t4;
        	float t6 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -2)).x;
        	float t7 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t6 + _pad_cb0[7].w));
        	float t8 = exp2(-1.44269502 * (t7 * t7));
        	float t9 = 0.0779864416 * t8;
        	float t10 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -3)).x;
        	float t11 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t10 + _pad_cb0[7].w));
        	float t12 = exp2(-1.44269502 * (t11 * t11));
        	float t13 = 0.0695286617 * t12;
        	float t14 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -4)).x;
        	float t15 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t14 + _pad_cb0[7].w));
        	float t16 = exp2(-1.44269502 * (t15 * t15));
        	float t17 = 0.0592061132 * t16;
        	float t18 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -5)).x;
        	float t19 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t18 + _pad_cb0[7].w));
        	float t20 = exp2(-1.44269502 * (t19 * t19));
        	float t21 = 0.0481534190 * t20;
        	float t22 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -6)).x;
        	float t23 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t22 + _pad_cb0[7].w));
        	float t24 = exp2(-1.44269502 * (t23 * t23));
        	float t25 = 0.0374063700 * t24;
        	float t26 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -7)).x;
        	float t27 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t26 + _pad_cb0[7].w));
        	float t28 = exp2(-1.44269502 * (t27 * t27));
        	float t29 = 0.0277537704 * t28;
        	float t30 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 1)).x;
        	float t31 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t30 + _pad_cb0[7].w));
        	float t32 = exp2(-1.44269502 * (t31 * t31));
        	float t33 = 0.0835472643 * t32;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 2)).x;
        	float t35 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t34 + _pad_cb0[7].w));
        	float t36 = exp2(-1.44269502 * (t35 * t35));
        	float t37 = 0.0779864416 * t36;
        	float t38 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 3)).x;
        	float t39 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t38 + _pad_cb0[7].w));
        	float t40 = exp2(-1.44269502 * (t39 * t39));
        	float t41 = 0.0695286617 * t40;
        	float t42 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 4)).x;
        	float t43 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t42 + _pad_cb0[7].w));
        	float t44 = exp2(-1.44269502 * (t43 * t43));
        	float t45 = 0.0592061132 * t44;
        	float t46 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 5)).x;
        	float t47 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t46 + _pad_cb0[7].w));
        	float t48 = exp2(-1.44269502 * (t47 * t47));
        	float t49 = 0.0481534190 * t48;
        	float t50 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 6)).x;
        	float t51 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t50 + _pad_cb0[7].w));
        	float t52 = exp2(-1.44269502 * (t51 * t51));
        	float t53 = 0.0374063700 * t52;
        	float t54 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 7)).x;
        	float t55 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t54 + _pad_cb0[7].w));
        	float t56 = exp2(-1.44269502 * (t55 * t55));
        	float t57 = 0.0277537704 * t56;
        	float t58 = 0.0277537704 * t28 + 0.0854876339 + 0.0374063700 * t24 + 0.0481534190 * t20 + 0.0592061132 * t16 + 0.0695286617 * t12 + 0.0779864416 * t8 + 0.0835472643 * t4 + 0.0835472643 * t32 + 0.0779864416 * t36 + 0.0695286617 * t40 + 0.0592061132 * t44 + 0.0481534190 * t48 + 0.0374063700 * t52 + 0.0277537704 * t56;
        	float3 t59 = _t1.Sample(sampler_t1, i.texcoord).xyz;
        	float3 t60 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -1)).xyz;
        	float3 t61 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -2)).xyz;
        	float3 t62 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -3)).xyz;
        	float3 t63 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -4)).xyz;
        	float3 t64 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -5)).xyz;
        	float3 t65 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -6)).xyz;
        	float3 t66 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -7)).xyz;
        	float3 t67 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 1)).xyz;
        	float3 t68 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 2)).xyz;
        	float3 t69 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 3)).xyz;
        	float3 t70 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 4)).xyz;
        	float3 t71 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 5)).xyz;
        	float3 t72 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 6)).xyz;
        	float3 t73 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 7)).xyz;
        	return float4((0.0854876339 * t59 + t66 * t29 + t25 * t65 + t21 * t64 + t17 * t63 + t13 * t62 + t9 * t61 + t5 * t60 + t33 * t67 + t37 * t68 + t41 * t69 + t45 * t70 + t49 * t71 + t53 * t72 + t57 * t73) / t58, _t1.Sample(sampler_t1, i.texcoord).w);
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
        // 变体来源: Hidden_BilateralBlur.p0.0.Vertex + Hidden_BilateralBlur.p0.3.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ZBufferParams;
        
        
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
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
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
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t0.Sample(sampler_t0, i.texcoord, int2(-1, 0)).x;
        	float t3 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t2 + _pad_cb0[7].w));
        	float t4 = exp2(-1.44269502 * (t3 * t3));
        	float t5 = 0.114416353 * t4;
        	float t6 = _t0.Sample(sampler_t0, i.texcoord, int2(-2, 0)).x;
        	float t7 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t6 + _pad_cb0[7].w));
        	float t8 = exp2(-1.44269502 * (t7 * t7));
        	float t9 = 0.0999673903 * t8;
        	float t10 = _t0.Sample(sampler_t0, i.texcoord, int2(-3, 0)).x;
        	float t11 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t10 + _pad_cb0[7].w));
        	float t12 = exp2(-1.44269502 * (t11 * t11));
        	float t13 = 0.0798255801 * t12;
        	float t14 = _t0.Sample(sampler_t0, i.texcoord, int2(-4, 0)).x;
        	float t15 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t14 + _pad_cb0[7].w));
        	float t16 = exp2(-1.44269502 * (t15 * t15));
        	float t17 = 0.0582558140 * t16;
        	float t18 = _t0.Sample(sampler_t0, i.texcoord, int2(-5, 0)).x;
        	float t19 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t18 + _pad_cb0[7].w));
        	float t20 = exp2(-1.44269502 * (t19 * t19));
        	float t21 = 0.0388552807 * t20;
        	float t22 = _t0.Sample(sampler_t0, i.texcoord, int2(1, 0)).x;
        	float t23 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t22 + _pad_cb0[7].w));
        	float t24 = exp2(-1.44269502 * (t23 * t23));
        	float t25 = 0.114416353 * t24;
        	float t26 = _t0.Sample(sampler_t0, i.texcoord, int2(2, 0)).x;
        	float t27 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t26 + _pad_cb0[7].w));
        	float t28 = exp2(-1.44269502 * (t27 * t27));
        	float t29 = 0.0999673903 * t28;
        	float t30 = _t0.Sample(sampler_t0, i.texcoord, int2(3, 0)).x;
        	float t31 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t30 + _pad_cb0[7].w));
        	float t32 = exp2(-1.44269502 * (t31 * t31));
        	float t33 = 0.0798255801 * t32;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord, int2(4, 0)).x;
        	float t35 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t34 + _pad_cb0[7].w));
        	float t36 = exp2(-1.44269502 * (t35 * t35));
        	float t37 = 0.0582558140 * t36;
        	float t38 = _t0.Sample(sampler_t0, i.texcoord, int2(5, 0)).x;
        	float t39 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t38 + _pad_cb0[7].w));
        	float t40 = exp2(-1.44269502 * (t39 * t39));
        	float t41 = 0.0388552807 * t40;
        	float t42 = 0.0388552807 * t20 + 0.119682692 + 0.0582558140 * t16 + 0.0798255801 * t12 + 0.0999673903 * t8 + 0.114416353 * t4 + 0.114416353 * t24 + 0.0999673903 * t28 + 0.0798255801 * t32 + 0.0582558140 * t36 + 0.0388552807 * t40;
        	float3 t43 = _t1.Sample(sampler_t1, i.texcoord).xyz;
        	float3 t44 = _t1.Sample(sampler_t1, i.texcoord, int2(-1, 0)).xyz;
        	float3 t45 = _t1.Sample(sampler_t1, i.texcoord, int2(-2, 0)).xyz;
        	float3 t46 = _t1.Sample(sampler_t1, i.texcoord, int2(-3, 0)).xyz;
        	float3 t47 = _t1.Sample(sampler_t1, i.texcoord, int2(-4, 0)).xyz;
        	float3 t48 = _t1.Sample(sampler_t1, i.texcoord, int2(-5, 0)).xyz;
        	float3 t49 = _t1.Sample(sampler_t1, i.texcoord, int2(1, 0)).xyz;
        	float3 t50 = _t1.Sample(sampler_t1, i.texcoord, int2(2, 0)).xyz;
        	float3 t51 = _t1.Sample(sampler_t1, i.texcoord, int2(3, 0)).xyz;
        	float3 t52 = _t1.Sample(sampler_t1, i.texcoord, int2(4, 0)).xyz;
        	float3 t53 = _t1.Sample(sampler_t1, i.texcoord, int2(5, 0)).xyz;
        	return float4((0.119682692 * t43 + t48 * t21 + t17 * t47 + t13 * t46 + t9 * t45 + t5 * t44 + t25 * t49 + t29 * t50 + t33 * t51 + t37 * t52 + t41 * t53) / t42, _t1.Sample(sampler_t1, i.texcoord).w);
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
        // 变体来源: Hidden_BilateralBlur.p0.0.Vertex + Hidden_BilateralBlur.p0.4.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ZBufferParams;
        
        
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
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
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
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -1)).x;
        	float t3 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t2 + _pad_cb0[7].w));
        	float t4 = exp2(-1.44269502 * (t3 * t3));
        	float t5 = 0.114416353 * t4;
        	float t6 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -2)).x;
        	float t7 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t6 + _pad_cb0[7].w));
        	float t8 = exp2(-1.44269502 * (t7 * t7));
        	float t9 = 0.0999673903 * t8;
        	float t10 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -3)).x;
        	float t11 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t10 + _pad_cb0[7].w));
        	float t12 = exp2(-1.44269502 * (t11 * t11));
        	float t13 = 0.0798255801 * t12;
        	float t14 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -4)).x;
        	float t15 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t14 + _pad_cb0[7].w));
        	float t16 = exp2(-1.44269502 * (t15 * t15));
        	float t17 = 0.0582558140 * t16;
        	float t18 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -5)).x;
        	float t19 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t18 + _pad_cb0[7].w));
        	float t20 = exp2(-1.44269502 * (t19 * t19));
        	float t21 = 0.0388552807 * t20;
        	float t22 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 1)).x;
        	float t23 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t22 + _pad_cb0[7].w));
        	float t24 = exp2(-1.44269502 * (t23 * t23));
        	float t25 = 0.114416353 * t24;
        	float t26 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 2)).x;
        	float t27 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t26 + _pad_cb0[7].w));
        	float t28 = exp2(-1.44269502 * (t27 * t27));
        	float t29 = 0.0999673903 * t28;
        	float t30 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 3)).x;
        	float t31 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t30 + _pad_cb0[7].w));
        	float t32 = exp2(-1.44269502 * (t31 * t31));
        	float t33 = 0.0798255801 * t32;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 4)).x;
        	float t35 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t34 + _pad_cb0[7].w));
        	float t36 = exp2(-1.44269502 * (t35 * t35));
        	float t37 = 0.0582558140 * t36;
        	float t38 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 5)).x;
        	float t39 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t38 + _pad_cb0[7].w));
        	float t40 = exp2(-1.44269502 * (t39 * t39));
        	float t41 = 0.0388552807 * t40;
        	float t42 = 0.0388552807 * t20 + 0.119682692 + 0.0582558140 * t16 + 0.0798255801 * t12 + 0.0999673903 * t8 + 0.114416353 * t4 + 0.114416353 * t24 + 0.0999673903 * t28 + 0.0798255801 * t32 + 0.0582558140 * t36 + 0.0388552807 * t40;
        	float3 t43 = _t1.Sample(sampler_t1, i.texcoord).xyz;
        	float3 t44 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -1)).xyz;
        	float3 t45 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -2)).xyz;
        	float3 t46 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -3)).xyz;
        	float3 t47 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -4)).xyz;
        	float3 t48 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -5)).xyz;
        	float3 t49 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 1)).xyz;
        	float3 t50 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 2)).xyz;
        	float3 t51 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 3)).xyz;
        	float3 t52 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 4)).xyz;
        	float3 t53 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 5)).xyz;
        	return float4((0.119682692 * t43 + t48 * t21 + t17 * t47 + t13 * t46 + t9 * t45 + t5 * t44 + t25 * t49 + t29 * t50 + t33 * t51 + t37 * t52 + t41 * t53) / t42, _t1.Sample(sampler_t1, i.texcoord).w);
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
        // 变体来源: Hidden_BilateralBlur.p0.5.Vertex + Hidden_BilateralBlur.p0.6.Fragment
        float4 _pad_cb1[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	noperspective float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z + _pad_cb1[3];
        	float2 t1 = -0.5 * unity_ObjectToWorld[2].xy;
        	o.texcoord = t1 + i.texcoord;
        	o.texcoord1 = float2(t1.x + i.texcoord.x, t1.y + i.texcoord.y + unity_ObjectToWorld[2].y);
        	o.texcoord2 = float2(t1.x + i.texcoord.x + unity_ObjectToWorld[2].x, t1.y + i.texcoord.y);
        	o.texcoord3 = t1 + i.texcoord + unity_ObjectToWorld[2].xy;
        	o.sv_position = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z + _uCB2_20 * t0.w;
        
        	return o;
        }
        
        
        float frag(PS_IN i) : SV_Target
        {
        	float2 t0 = 2 * i.sv_position.xy;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t2 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float t3 = _t0.Sample(sampler_t0, i.texcoord2).x;
        	float t4 = _t0.Sample(sampler_t0, i.texcoord3).x;
        	int2 t5 = (int2)(frac((t0 >= -t0 ? 0.5 : -0.5) * i.sv_position.xy) * (2 * i.sv_position.xy >= -t0 ? 2.0 : -2.0));
        	return t5.x + t5.y == 1 ? min(min(t3, t4), min(t1, t2)) : max(max(t1, t2), max(t3, t4));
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
        // 变体来源: Hidden_BilateralBlur.p0.7.Vertex + Hidden_BilateralBlur.p0.8.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _ZBufferParams;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z + _pad_cb1[3];
        	float2 t1 = -0.5 * unity_ObjectToWorld[3].xy;
        	o.texcoord = i.texcoord;
        	o.texcoord1 = t1 + i.texcoord;
        	o.texcoord2 = float2(t1.x + i.texcoord.x, t1.y + i.texcoord.y + unity_ObjectToWorld[3].y);
        	o.texcoord3 = float2(t1.x + i.texcoord.x + unity_ObjectToWorld[3].x, t1.y + i.texcoord.y);
        	o.texcoord4 = t1 + i.texcoord + unity_ObjectToWorld[3].xy;
        	o.sv_position = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z + _uCB2_20 * t0.w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t1.Sample(sampler_t1, i.texcoord1).x;
        	float t3 = _t1.Sample(sampler_t1, i.texcoord2).x;
        	float t4 = _t1.Sample(sampler_t1, i.texcoord3).x;
        	float t5 = _t1.Sample(sampler_t1, i.texcoord4).x;
        	float4 t6 = 1 / (_pad_cb0[7].z * float4(t3, t2, t4, t5) + _pad_cb0[7].w) - t1;
        	float4 t7;
        	if (abs(t6.y) + abs(t6.z) + abs(t6.x) + abs(t6.w) < 1.5) {
        		t7 = _t2.Sample(sampler_t2, i.texcoord);
        	} else {
        		float t8 = abs(t6.z) < abs(t6.y) ? abs(t6.z) : abs(t6.y);
        		float3 t9 = abs(t6.x) < t8 ? float3(abs(t6.x), i.texcoord2) : float3(t8, abs(t6.z) < abs(t6.y) ? i.texcoord3 : i.texcoord1);
        		t7 = _t2.Sample(sampler_t2, abs(t6.w) < t9.x ? i.texcoord4 : t9.yz);
        	}
        	return t7;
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
        // 变体来源: Hidden_BilateralBlur.p0.9.Vertex + Hidden_BilateralBlur.p0.6.Fragment
        float4 _pad_cb1[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	noperspective float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z + _pad_cb1[3];
        	float2 t1 = -0.5 * unity_ObjectToWorld[3].xy;
        	o.texcoord = t1 + i.texcoord;
        	o.texcoord1 = float2(t1.x + i.texcoord.x, t1.y + i.texcoord.y + unity_ObjectToWorld[3].y);
        	o.texcoord2 = float2(t1.x + i.texcoord.x + unity_ObjectToWorld[3].x, t1.y + i.texcoord.y);
        	o.texcoord3 = t1 + i.texcoord + unity_ObjectToWorld[3].xy;
        	o.sv_position = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z + _uCB2_20 * t0.w;
        
        	return o;
        }
        
        
        float frag(PS_IN i) : SV_Target
        {
        	float2 t0 = 2 * i.sv_position.xy;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t2 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float t3 = _t0.Sample(sampler_t0, i.texcoord2).x;
        	float t4 = _t0.Sample(sampler_t0, i.texcoord3).x;
        	int2 t5 = (int2)(frac((t0 >= -t0 ? 0.5 : -0.5) * i.sv_position.xy) * (2 * i.sv_position.xy >= -t0 ? 2.0 : -2.0));
        	return t5.x + t5.y == 1 ? min(min(t3, t4), min(t1, t2)) : max(max(t1, t2), max(t3, t4));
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
        // 变体来源: Hidden_BilateralBlur.p0.10.Vertex + Hidden_BilateralBlur.p0.8.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _ZBufferParams;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float2 texcoord4 : TEXCOORD4;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z + _pad_cb1[3];
        	o.texcoord = i.texcoord;
        	o.texcoord1 = -0.5 * _pad_cb0[4].xy + i.texcoord;
        	o.texcoord2 = float2(-0.5 * _pad_cb0[4].x + i.texcoord.x, -0.5 * _pad_cb0[4].y + i.texcoord.y + _pad_cb0[4].y);
        	o.texcoord3 = float2(-0.5 * _pad_cb0[4].x + i.texcoord.x + _pad_cb0[4].x, -0.5 * _pad_cb0[4].y + i.texcoord.y);
        	o.texcoord4 = -0.5 * _pad_cb0[4].xy + i.texcoord + _pad_cb0[4].xy;
        	o.sv_position = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z + _uCB2_20 * t0.w;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t1.Sample(sampler_t1, i.texcoord1).x;
        	float t3 = _t1.Sample(sampler_t1, i.texcoord2).x;
        	float t4 = _t1.Sample(sampler_t1, i.texcoord3).x;
        	float t5 = _t1.Sample(sampler_t1, i.texcoord4).x;
        	float4 t6 = 1 / (_pad_cb0[7].z * float4(t3, t2, t4, t5) + _pad_cb0[7].w) - t1;
        	float4 t7;
        	if (abs(t6.y) + abs(t6.z) + abs(t6.x) + abs(t6.w) < 1.5) {
        		t7 = _t2.Sample(sampler_t2, i.texcoord);
        	} else {
        		float t8 = abs(t6.z) < abs(t6.y) ? abs(t6.z) : abs(t6.y);
        		float3 t9 = abs(t6.x) < t8 ? float3(abs(t6.x), i.texcoord2) : float3(t8, abs(t6.z) < abs(t6.y) ? i.texcoord3 : i.texcoord1);
        		t7 = _t2.Sample(sampler_t2, abs(t6.w) < t9.x ? i.texcoord4 : t9.yz);
        	}
        	return t7;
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
        // 变体来源: Hidden_BilateralBlur.p0.0.Vertex + Hidden_BilateralBlur.p0.11.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ZBufferParams;
        
        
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
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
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
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t0.Sample(sampler_t0, i.texcoord, int2(-1, 0)).x;
        	float t3 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t2 + _pad_cb0[7].w));
        	float t4 = exp2(-1.44269502 * (t3 * t3));
        	float t5 = 0.0966670290 * t4;
        	float t6 = _t0.Sample(sampler_t0, i.texcoord, int2(-2, 0)).x;
        	float t7 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t6 + _pad_cb0[7].w));
        	float t8 = exp2(-1.44269502 * (t7 * t7));
        	float t9 = 0.0880163312 * t8;
        	float t10 = _t0.Sample(sampler_t0, i.texcoord, int2(-3, 0)).x;
        	float t11 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t10 + _pad_cb0[7].w));
        	float t12 = exp2(-1.44269502 * (t11 * t11));
        	float t13 = 0.0752843618 * t12;
        	float t14 = _t0.Sample(sampler_t0, i.texcoord, int2(-4, 0)).x;
        	float t15 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t14 + _pad_cb0[7].w));
        	float t16 = exp2(-1.44269502 * (t15 * t15));
        	float t17 = 0.0604926832 * t16;
        	float t18 = _t0.Sample(sampler_t0, i.texcoord, int2(-5, 0)).x;
        	float t19 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t18 + _pad_cb0[7].w));
        	float t20 = exp2(-1.44269502 * (t19 * t19));
        	float t21 = 0.0456622727 * t20;
        	float t22 = _t0.Sample(sampler_t0, i.texcoord, int2(-6, 0)).x;
        	float t23 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t22 + _pad_cb0[7].w));
        	float t24 = exp2(-1.44269502 * (t23 * t23));
        	float t25 = 0.0323794000 * t24;
        	float t26 = _t0.Sample(sampler_t0, i.texcoord, int2(1, 0)).x;
        	float t27 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t26 + _pad_cb0[7].w));
        	float t28 = exp2(-1.44269502 * (t27 * t27));
        	float t29 = 0.0966670290 * t28;
        	float t30 = _t0.Sample(sampler_t0, i.texcoord, int2(2, 0)).x;
        	float t31 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t30 + _pad_cb0[7].w));
        	float t32 = exp2(-1.44269502 * (t31 * t31));
        	float t33 = 0.0880163312 * t32;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord, int2(3, 0)).x;
        	float t35 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t34 + _pad_cb0[7].w));
        	float t36 = exp2(-1.44269502 * (t35 * t35));
        	float t37 = 0.0752843618 * t36;
        	float t38 = _t0.Sample(sampler_t0, i.texcoord, int2(4, 0)).x;
        	float t39 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t38 + _pad_cb0[7].w));
        	float t40 = exp2(-1.44269502 * (t39 * t39));
        	float t41 = 0.0604926832 * t40;
        	float t42 = _t0.Sample(sampler_t0, i.texcoord, int2(5, 0)).x;
        	float t43 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t42 + _pad_cb0[7].w));
        	float t44 = exp2(-1.44269502 * (t43 * t43));
        	float t45 = 0.0456622727 * t44;
        	float t46 = _t0.Sample(sampler_t0, i.texcoord, int2(6, 0)).x;
        	float t47 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t46 + _pad_cb0[7].w));
        	float t48 = exp2(-1.44269502 * (t47 * t47));
        	float t49 = 0.0323794000 * t48;
        	float t50 = 0.0323794000 * t24 + 0.0997355729 + 0.0456622727 * t20 + 0.0604926832 * t16 + 0.0752843618 * t12 + 0.0880163312 * t8 + 0.0966670290 * t4 + 0.0966670290 * t28 + 0.0880163312 * t32 + 0.0752843618 * t36 + 0.0604926832 * t40 + 0.0456622727 * t44 + 0.0323794000 * t48;
        	float3 t51 = _t1.Sample(sampler_t1, i.texcoord).xyz;
        	float3 t52 = _t1.Sample(sampler_t1, i.texcoord, int2(-1, 0)).xyz;
        	float3 t53 = _t1.Sample(sampler_t1, i.texcoord, int2(-2, 0)).xyz;
        	float3 t54 = _t1.Sample(sampler_t1, i.texcoord, int2(-3, 0)).xyz;
        	float3 t55 = _t1.Sample(sampler_t1, i.texcoord, int2(-4, 0)).xyz;
        	float3 t56 = _t1.Sample(sampler_t1, i.texcoord, int2(-5, 0)).xyz;
        	float3 t57 = _t1.Sample(sampler_t1, i.texcoord, int2(-6, 0)).xyz;
        	float3 t58 = _t1.Sample(sampler_t1, i.texcoord, int2(1, 0)).xyz;
        	float3 t59 = _t1.Sample(sampler_t1, i.texcoord, int2(2, 0)).xyz;
        	float3 t60 = _t1.Sample(sampler_t1, i.texcoord, int2(3, 0)).xyz;
        	float3 t61 = _t1.Sample(sampler_t1, i.texcoord, int2(4, 0)).xyz;
        	float3 t62 = _t1.Sample(sampler_t1, i.texcoord, int2(5, 0)).xyz;
        	float3 t63 = _t1.Sample(sampler_t1, i.texcoord, int2(6, 0)).xyz;
        	return float4((0.0997355729 * t51 + t57 * t25 + t21 * t56 + t17 * t55 + t13 * t54 + t9 * t53 + t5 * t52 + t29 * t58 + t33 * t59 + t37 * t60 + t41 * t61 + t45 * t62 + t49 * t63) / t50, _t1.Sample(sampler_t1, i.texcoord).w);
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
        // 变体来源: Hidden_BilateralBlur.p0.0.Vertex + Hidden_BilateralBlur.p0.12.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _ZBufferParams;
        
        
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
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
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
        	float t0 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t1 = 1 / (_pad_cb0[7].z * t0 + _pad_cb0[7].w);
        	float t2 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -1)).x;
        	float t3 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t2 + _pad_cb0[7].w));
        	float t4 = exp2(-1.44269502 * (t3 * t3));
        	float t5 = 0.0966670290 * t4;
        	float t6 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -2)).x;
        	float t7 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t6 + _pad_cb0[7].w));
        	float t8 = exp2(-1.44269502 * (t7 * t7));
        	float t9 = 0.0880163312 * t8;
        	float t10 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -3)).x;
        	float t11 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t10 + _pad_cb0[7].w));
        	float t12 = exp2(-1.44269502 * (t11 * t11));
        	float t13 = 0.0752843618 * t12;
        	float t14 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -4)).x;
        	float t15 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t14 + _pad_cb0[7].w));
        	float t16 = exp2(-1.44269502 * (t15 * t15));
        	float t17 = 0.0604926832 * t16;
        	float t18 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -5)).x;
        	float t19 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t18 + _pad_cb0[7].w));
        	float t20 = exp2(-1.44269502 * (t19 * t19));
        	float t21 = 0.0456622727 * t20;
        	float t22 = _t0.Sample(sampler_t0, i.texcoord, int2(0, -6)).x;
        	float t23 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t22 + _pad_cb0[7].w));
        	float t24 = exp2(-1.44269502 * (t23 * t23));
        	float t25 = 0.0323794000 * t24;
        	float t26 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 1)).x;
        	float t27 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t26 + _pad_cb0[7].w));
        	float t28 = exp2(-1.44269502 * (t27 * t27));
        	float t29 = 0.0966670290 * t28;
        	float t30 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 2)).x;
        	float t31 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t30 + _pad_cb0[7].w));
        	float t32 = exp2(-1.44269502 * (t31 * t31));
        	float t33 = 0.0880163312 * t32;
        	float t34 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 3)).x;
        	float t35 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t34 + _pad_cb0[7].w));
        	float t36 = exp2(-1.44269502 * (t35 * t35));
        	float t37 = 0.0752843618 * t36;
        	float t38 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 4)).x;
        	float t39 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t38 + _pad_cb0[7].w));
        	float t40 = exp2(-1.44269502 * (t39 * t39));
        	float t41 = 0.0604926832 * t40;
        	float t42 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 5)).x;
        	float t43 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t42 + _pad_cb0[7].w));
        	float t44 = exp2(-1.44269502 * (t43 * t43));
        	float t45 = 0.0456622727 * t44;
        	float t46 = _t0.Sample(sampler_t0, i.texcoord, int2(0, 6)).x;
        	float t47 = 0.5 * abs(t1 - 1 / (_pad_cb0[7].z * t46 + _pad_cb0[7].w));
        	float t48 = exp2(-1.44269502 * (t47 * t47));
        	float t49 = 0.0323794000 * t48;
        	float t50 = 0.0323794000 * t24 + 0.0997355729 + 0.0456622727 * t20 + 0.0604926832 * t16 + 0.0752843618 * t12 + 0.0880163312 * t8 + 0.0966670290 * t4 + 0.0966670290 * t28 + 0.0880163312 * t32 + 0.0752843618 * t36 + 0.0604926832 * t40 + 0.0456622727 * t44 + 0.0323794000 * t48;
        	float3 t51 = _t1.Sample(sampler_t1, i.texcoord).xyz;
        	float3 t52 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -1)).xyz;
        	float3 t53 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -2)).xyz;
        	float3 t54 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -3)).xyz;
        	float3 t55 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -4)).xyz;
        	float3 t56 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -5)).xyz;
        	float3 t57 = _t1.Sample(sampler_t1, i.texcoord, int2(0, -6)).xyz;
        	float3 t58 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 1)).xyz;
        	float3 t59 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 2)).xyz;
        	float3 t60 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 3)).xyz;
        	float3 t61 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 4)).xyz;
        	float3 t62 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 5)).xyz;
        	float3 t63 = _t1.Sample(sampler_t1, i.texcoord, int2(0, 6)).xyz;
        	return float4((0.0997355729 * t51 + t57 * t25 + t21 * t56 + t17 * t55 + t13 * t54 + t9 * t53 + t5 * t52 + t29 * t58 + t33 * t59 + t37 * t60 + t41 * t61 + t45 * t62 + t49 * t63) / t50, _t1.Sample(sampler_t1, i.texcoord).w);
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
        // 变体来源: Hidden_BilateralBlur.p0.5.Vertex + Hidden_BilateralBlur.p0.6.Fragment
        float4 _pad_cb1[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	noperspective float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z + _pad_cb1[3];
        	float2 t1 = -0.5 * unity_ObjectToWorld[2].xy;
        	o.texcoord = t1 + i.texcoord;
        	o.texcoord1 = float2(t1.x + i.texcoord.x, t1.y + i.texcoord.y + unity_ObjectToWorld[2].y);
        	o.texcoord2 = float2(t1.x + i.texcoord.x + unity_ObjectToWorld[2].x, t1.y + i.texcoord.y);
        	o.texcoord3 = t1 + i.texcoord + unity_ObjectToWorld[2].xy;
        	o.sv_position = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z + _uCB2_20 * t0.w;
        
        	return o;
        }
        
        
        float frag(PS_IN i) : SV_Target
        {
        	float2 t0 = 2 * i.sv_position.xy;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t2 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float t3 = _t0.Sample(sampler_t0, i.texcoord2).x;
        	float t4 = _t0.Sample(sampler_t0, i.texcoord3).x;
        	int2 t5 = (int2)(frac((t0 >= -t0 ? 0.5 : -0.5) * i.sv_position.xy) * (2 * i.sv_position.xy >= -t0 ? 2.0 : -2.0));
        	return t5.x + t5.y == 1 ? min(min(t3, t4), min(t1, t2)) : max(max(t1, t2), max(t3, t4));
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
        // 变体来源: Hidden_BilateralBlur.p0.9.Vertex + Hidden_BilateralBlur.p0.6.Fragment
        float4 _pad_cb1[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float2 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	float4 sv_position : SV_Position;
        };
        Texture2D _t0;
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float2 texcoord1 : TEXCOORD1;
        	float2 texcoord2 : TEXCOORD2;
        	float2 texcoord3 : TEXCOORD3;
        	noperspective float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z + _pad_cb1[3];
        	float2 t1 = -0.5 * unity_ObjectToWorld[3].xy;
        	o.texcoord = t1 + i.texcoord;
        	o.texcoord1 = float2(t1.x + i.texcoord.x, t1.y + i.texcoord.y + unity_ObjectToWorld[3].y);
        	o.texcoord2 = float2(t1.x + i.texcoord.x + unity_ObjectToWorld[3].x, t1.y + i.texcoord.y);
        	o.texcoord3 = t1 + i.texcoord + unity_ObjectToWorld[3].xy;
        	o.sv_position = _uCB2_17 * t0.x + t0.y * _uCB2_18 + _uCB2_19 * t0.z + _uCB2_20 * t0.w;
        
        	return o;
        }
        
        
        float frag(PS_IN i) : SV_Target
        {
        	float2 t0 = 2 * i.sv_position.xy;
        	float t1 = _t0.Sample(sampler_t0, i.texcoord).x;
        	float t2 = _t0.Sample(sampler_t0, i.texcoord1).x;
        	float t3 = _t0.Sample(sampler_t0, i.texcoord2).x;
        	float t4 = _t0.Sample(sampler_t0, i.texcoord3).x;
        	int2 t5 = (int2)(frac((t0 >= -t0 ? 0.5 : -0.5) * i.sv_position.xy) * (2 * i.sv_position.xy >= -t0 ? 2.0 : -2.0));
        	return t5.x + t5.y == 1 ? min(min(t3, t4), min(t1, t2)) : max(max(t1, t2), max(t3, t4));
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
        // 变体来源: Hidden_BilateralBlur.p0.0.Vertex + Hidden_BilateralBlur.p0.13.Fragment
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
        
        struct PS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float4 sv_position : SV_Position;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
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
        	float t0 = _pad_cb0[5].y < 0 ? 1 - i.texcoord.y : i.texcoord.y;
        	float4 t1 = _t0.Sample(sampler_t0, float2(i.texcoord.x, t0));
        	float4 t2 = _t1.Sample(sampler_t1, i.texcoord);
        	return float4(t1.xyz * t2.w + t2.xyz, t1.w * t2.w);
        }
        
        ENDHLSL
    }
}
}
