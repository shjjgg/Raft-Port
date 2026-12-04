// subshader 0 tags: []
// subshader 0: 装配 2/2 个 pass
Shader "Hidden/UltimateWater-Internal-DeferredShading"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _LightTexture0 ("_LightTexture0", 2D) = "white" {}
    _LightTextureB0 ("_LightTextureB0", 2D) = "white" {}
    _ShadowMapTexture ("_ShadowMapTexture", 2D) = "white" {}
    _SrcBlend ("_SrcBlend", Float) = 1
    _DstBlend ("_DstBlend", Float) = 1
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        Blend Zero Zero
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Hidden_UltimateWater-Internal-DeferredShading.p0.0.Vertex + Hidden_UltimateWater-Internal-DeferredShading.p0.26.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _ProjectionParams;
        float4 _AbsorptionColor;
        
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float4 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	float4 t1 = _pad_cb3[17] * t0.x + t0.y * _pad_cb3[18] + _pad_cb3[19] * t0.z;
        	float t2 = 0.5 * (_pad_cb3[20].w * t0.w + t1.w);
        	float3 t3 = _pad_cb3[9].xyz * t0.x + t0.y * _pad_cb3[10].xyz + _pad_cb3[11].xyz * t0.z;
        	float2 t4 = _pad_cb3[12].xy * t0.w + t3.xy;
        	o.sv_position = _pad_cb3[20] * t0.w + t1;
        	o.texcoord = float4(t2 + 0.5 * (_pad_cb3[20].x * t0.w + t1.x), t2 + 0.5 * (_pad_cb3[20].y * t0.w + t1.y) * _pad_cb1[5].x, _pad_cb3[20].zw * t0.w + t1.zw);
        	o.texcoord1 = float3(_pad_cb0[2].x * (i.normal.xy - t4) - t4, lerp(_pad_cb3[12].z * t0.w + t3.z, i.normal.z, _pad_cb0[2].x));
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = i.texcoord.xy / i.texcoord.w;
        	float t1 = _t0.Sample(sampler_t0, t0).x;
        	float2 t2 = 1 / (_pad_cb1[7].xz * t1 + _pad_cb1[7].yw);
        	float3 t3 = _pad_cb1[5].z / i.texcoord1.z * i.texcoord1 * t2.x;
        	float3 t4 = _pad_cb2[18].xyz * t3.x + t3.y * _pad_cb2[19].xyz + _pad_cb2[20].xyz * t3.z + _pad_cb2[21].xyz;
        	float3 t5 = t4 - _pad_cb1[4].xyz;
        	float3 t6 = normalize(t5);
        	float3 t7 = t4 - _pad_cb0[4].xyz;
        	float t8 = length(t7);
        	float3 t9 = -t7 / t8 - t6;
        	float3 t10 = normalize(t9);
        	float3 t11 = t7 / t8;
        	float t12 = dot(-t11, t6);
        	float t13 = t12 < 0 ? -0.25 * t12 : t12;
        	float t14 = max(dot(-t11, t10), 0);
        	float t15 = 1 - t14;
        	float t16 = t15 * t15;
        	float t17 = t15 * (t16 * t16);
        	float t18 = t14 * t14;
        	float t19 = dot(t7, t7) * _pad_cb0[4].w;
        	float t20 = _t1.Sample(sampler_t1, t19).x;
        	float3 t21 = t20 * _pad_cb0[5].xyz;
        	float4 t22 = _t2.Sample(sampler_t2, t0);
        	float4 t23 = _t3.Sample(sampler_t3, t0);
        	float4 t24 = _t4.Sample(sampler_t4, t0);
        	float3 t25 = 2 * t24.xyz - 1;
        	float3 t26 = normalize(t25);
        	float t27 = max(dot(t26, -t6), 0);
        	float t28 = -t27 * t27 + 1;
        	bool t29 = t28 > 0.562500238 && t24.w < 0.5;
        	float t30 = 1 - t27;
        	float t31 = t30 * t30;
        	float t32 = dot(t26, -t11);
        	float t33 = (0.860000014 * (t13 * (t13 * t13)) + 0.140000001) * (0.524999976 * abs(t32) + 1.22500002);
        	float t34 = max(t32, 0) + _pad_cb0[62].z;
        	float t35 = t34 * _pad_cb0[62].w;
        	float t36 = -t34 * _pad_cb0[62].w + 1;
        	float t37 = t36 * t36;
        	float4 t38 = _t5.SampleLevel(sampler_t5, float2(t22.w, 0.125), 0);
        	float t39 = 0.0399999991 * t38.w;
        	float t40 = _t5.SampleLevel(sampler_t5, float2(t22.w, 0.375), 0).w;
        	float3 t41 = _t5.SampleLevel(sampler_t5, float2(t22.w, 0.875), 0).xyw;
        	float t42 = t22.y * t41.x / t41.y;
        	float t43 = saturate(t23.w * t41.z - (1 - max(t23.z, max(t23.x, t23.y))) + 1);
        	float t44 = -t23.w * t41.z + 1;
        	float t45 = t44 * t44;
        	float t46 = max(2 / max(t45 * t45, 0.0000999999975) - 2, 0.0000999999975);
        	float t47 = -0.797884583 * t44 + 1;
        	float t48 = 0.797884583 * t44;
        	float t49 = t24.w < 0.5 ? 0 : max(t35 * (0.0795774683 * (0.159154937 * (t46 + 2) * pow(max(dot(t26, t10), 0), t46) * (0.25 * (1 / ((t35 * t47 + t48) * (t27 * t47 + t48) + 0.00000999999975))))), 0);
        	float t50 = dot((float2)t18, (float2)t44) - 0.5;
        	float t51 = t35 * ((t50 * (t30 * (t31 * t31)) + 1) * (t50 * (t36 * (t37 * t37)) + 1));
        	float t52 = _t6.SampleLevel(sampler_t6, t26.xz * t39 + t0, 0).x;
        	float t53 = saturate(4 * (1 / (_pad_cb1[7].z * t52 + _pad_cb1[7].w) - t2.y));
        	float t54 = _t6.Sample(sampler_t6, t26.xz * t39 * t53 + t0).x;
        	float t55 = 1 / (_pad_cb1[7].z * t54 + _pad_cb1[7].w) - t2.y;
        	float4 t56 = t24.w < 0.5 ? float4(0.562500238 >= t28 ? sqrt(-1.77777696 * t28 + 1) : t27, 0.0204000007, 0.0204000007, 0.0204000007) : float4(t27, t23.xyz);
        	float t57 = 1 - t56.x;
        	float t58 = t57 * t57;
        	float t59 = t57 * (t58 * t58);
        	float3 t60 = 1 - min(exp(t55 * -_pad_cb3[1].xyz), 1);
        	float3 t61 = t40 * (t21 * (t33 * exp2(-2.88539004 * t38.xyz)) * float3(t42, t22.yz)) * (t29 ? 0 : 1 - lerp(t56.yzw, t43, t59));
        	float3 t62 = lerp(t51 * (t21 * float3(t42, t22.yz)), t61 * t60, t22.x);
        	float3 t63 = t21 * t49 * lerp(t23.xyz, 1, t17) + t62;
        	return exp2(float4(-t63, -1));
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
        // 变体来源: Hidden_UltimateWater-Internal-DeferredShading.p0.52.Vertex + Hidden_UltimateWater-Internal-DeferredShading.p0.53.Fragment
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
        	return -log2(_t0.Sample(sampler_t0, i.texcoord));
        }
        
        ENDHLSL
    }
}
}
