// subshader 0 tags: []
// subshader 0: 装配 4/4 个 pass
Shader "UltimateWater/Utility/Noise"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Period ("Period", Range(0, 1)) = 8
    _Offset ("Offset", Range(0, 1)) = 0
}

SubShader
{
    LOD 0
    Pass
    {
        Name "Perlin 3D"
        ZWrite On
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_Noise.p0.0.Vertex + UltimateWater_Utility_Noise.p0.1.Fragment
        float4 _pad_cb0[64];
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
        
        VS_OUT vert(float2 texcoord : TEXCOORD)
        {
        	VS_OUT o;
        
        	o.sv_position = float4(2 * texcoord - 1, 0, 1);
        	o.texcoord = texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _pad_cb0[3].z * _pad_cb0[2].y + 100;
        	float t1 = _pad_cb0[3].z * _pad_cb0[2].z - 100;
        	float2 t2 = i.texcoord + _pad_cb0[3].xy;
        	float2 t3 = t2 * _pad_cb0[2].y + 100;
        	float2 t4 = t2 * _pad_cb0[2].z - 100;
        	float2 t5 = floor(t2 * _pad_cb0[2].x);
        	float2 t6 = t2 * _pad_cb0[2].x - t5;
        	float2 t7 = t6 - 1;
        	float t8 = t6.x * (6 * t6.x - 15) + 10;
        	float t9 = t6.x * (t6.x * t6.x);
        	float2 t10 = float2(-t9 * t8 + 1, t8 * t9);
        	float t11 = _pad_cb0[3].z * _pad_cb0[2].x;
        	float t12 = floor(t11);
        	float t13 = t11 - t12;
        	float2 t14 = float2((t6.y * (6 * t6.y - 15) + 10) * (t6.y * (t6.y * t6.y)), (t13 * (6 * t13 - 15) + 10) * (t13 * (t13 * t13)));
        	float3 t15 = floor(float3(t4, t1));
        	float3 t16 = -69 * floor(0.0144927539 * t15) + t15;
        	float4 t17 = float4(t16.xy, step(t16.xy, 67.5) * (t16.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t18 = t17 * t17;
        	float4 t19 = t18.xzxz * t18.yyww;
        	float t20 = step(t16.z, 67.5) * (t16.z + 1);
        	float3 t21 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t20 + float3(635.298706, 682.357483, 668.926514));
        	float4 t22 = frac(t21.xyzx * t19.xxxy) - 0.499989986;
        	float4 t23 = frac(t21.yzxy * t19.yyzz) - 0.499989986;
        	float4 t24 = frac(t21.zxyz * t19.zwww) - 0.499989986;
        	float3 t25 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t16.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t26 = frac(t25.xyzx * t19.xxxy) - 0.499989986;
        	float4 t27 = frac(t25.yzxy * t19.yyzz) - 0.499989986;
        	float4 t28 = frac(t25.zxyz * t19.zwww) - 0.499989986;
        	float2 t29 = t4 - t15.xy;
        	float2 t30 = t29 - 1;
        	float t31 = t29.x * (6 * t29.x - 15) + 10;
        	float t32 = t29.x * (t29.x * t29.x);
        	float2 t33 = float2(-t32 * t31 + 1, t31 * t32);
        	float t34 = t1 - t15.z;
        	float2 t35 = float2((t29.y * (6 * t29.y - 15) + 10) * (t29.y * (t29.y * t29.y)), (t34 * (6 * t34 - 15) + 10) * (t34 * (t34 * t34)));
        	float t36 = t34 - 1;
        	float3 t37 = floor(float3(t3, t0));
        	float3 t38 = -69 * floor(0.0144927539 * t37) + t37;
        	float4 t39 = float4(t38.xy, step(t38.xy, 67.5) * (t38.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t40 = t39 * t39;
        	float4 t41 = t40.xzxz * t40.yyww;
        	float t42 = step(t38.z, 67.5) * (t38.z + 1);
        	float3 t43 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t42 + float3(635.298706, 682.357483, 668.926514));
        	float4 t44 = frac(t43.xyzx * t41.xxxy) - 0.499989986;
        	float4 t45 = frac(t43.yzxy * t41.yyzz) - 0.499989986;
        	float4 t46 = frac(t43.zxyz * t41.zwww) - 0.499989986;
        	float3 t47 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t38.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t48 = frac(t47.xyzx * t41.xxxy) - 0.499989986;
        	float4 t49 = frac(t47.yzxy * t41.yyzz) - 0.499989986;
        	float4 t50 = frac(t47.zxyz * t41.zwww) - 0.499989986;
        	float2 t51 = t3 - t37.xy;
        	float2 t52 = t51 - 1;
        	float t53 = t51.x * (6 * t51.x - 15) + 10;
        	float t54 = t51.x * (t51.x * t51.x);
        	float2 t55 = float2(-t54 * t53 + 1, t53 * t54);
        	float t56 = t0 - t37.z;
        	float2 t57 = float2((t51.y * (6 * t51.y - 15) + 10) * (t51.y * (t51.y * t51.y)), (t56 * (6 * t56 - 15) + 10) * (t56 * (t56 * t56)));
        	float t58 = t56 - 1;
        	float3 t59 = floor(0.0144927539 * float3(t5, t12));
        	float3 t60 = -69 * t59 + float3(t5, t12);
        	float4 t61 = float4(t60.xy, step(t60.xy, 67.5) * (t60.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t62 = t61 * t61;
        	float4 t63 = t62.xzxz * t62.yyww;
        	float t64 = step(t60.z, 67.5) * (t60.z + 1);
        	float3 t65 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t64 + float3(635.298706, 682.357483, 668.926514));
        	float4 t66 = frac(t65.xyzx * t63.xxxy) - 0.499989986;
        	float4 t67 = frac(t65.yzxy * t63.yyzz) - 0.499989986;
        	float4 t68 = frac(t65.zxyz * t63.zwww) - 0.499989986;
        	float3 t69 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t60.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t70 = frac(t69.xyzx * t63.xxxy) - 0.499989986;
        	float4 t71 = frac(t69.yzxy * t63.yyzz) - 0.499989986;
        	float4 t72 = frac(t69.zxyz * t63.zwww) - 0.499989986;
        	float2 t73 = 1 - t35.x;
        	float2 t74 = 1 - t57.x;
        	float2 t75 = 1 - t14.x;
        	return float4(1.15470052 * (lerp(dot(float3(t6, t13), t70.xyz) / length(t70.xyz), dot(float3(t6, t13 - 1), t66.xyz) / length(t66.xyz), t14.y) * (t75.x * t10.x) + lerp((t7.x * t70.w + t71.x * t6.y + t13 * t71.y) / length(float3(t70.w, t71.xy)), (t7.x * t66.w + t67.x * t6.y + (t13 - 1) * t67.y) / length(float3(t66.w, t67.xy)), t14.y) * (t75.y * t10.y) + lerp((t6.x * t71.z + t71.w * t7.y + t13 * t72.x) / length(float3(t71.zw, t72.x)), (t6.x * t67.z + t67.w * (t6.y - 1) + (t13 - 1) * t68.x) / length(float3(t67.zw, t68.x)), t14.y) * (t14.x * t10.x) + lerp(dot(float3(t7, t13), t72.yzw) / length(t72.yzw), dot(float3(t7, t13 - 1), t68.yzw) / length(t68.yzw), t14.y) * (t14.x * t10.y)), 1.15470052 * (lerp(dot(float3(t51, t56), t48.xyz) / length(t48.xyz), dot(float3(t51, t58), t44.xyz) / length(t44.xyz), t57.y) * (t74.x * t55.x) + lerp((t52.x * t48.w + t49.x * t51.y + t56 * t49.y) / length(float3(t48.w, t49.xy)), (t52.x * t44.w + t45.x * t51.y + t58 * t45.y) / length(float3(t44.w, t45.xy)), t57.y) * (t74.y * t55.y) + lerp((t51.x * t49.z + t49.w * t52.y + t56 * t50.x) / length(float3(t49.zw, t50.x)), (t51.x * t45.z + t45.w * (t51.y - 1) + t58 * t46.x) / length(float3(t45.zw, t46.x)), t57.y) * (t57.x * t55.x) + lerp(dot(float3(t52, t56), t50.yzw) / length(t50.yzw), dot(float3(t52, t58), t46.yzw) / length(t46.yzw), t57.y) * (t57.x * t55.y)), 1.15470052 * (lerp(dot(float3(t29, t34), t26.xyz) / length(t26.xyz), dot(float3(t29, t36), t22.xyz) / length(t22.xyz), t35.y) * (t73.x * t33.x) + lerp((t30.x * t26.w + t27.x * t29.y + t34 * t27.y) / length(float3(t26.w, t27.xy)), (t30.x * t22.w + t23.x * t29.y + t36 * t23.y) / length(float3(t22.w, t23.xy)), t35.y) * (t73.y * t33.y) + lerp((t29.x * t27.z + t27.w * t30.y + t34 * t28.x) / length(float3(t27.zw, t28.x)), (t29.x * t23.z + t23.w * (t29.y - 1) + t36 * t24.x) / length(float3(t23.zw, t24.x)), t35.y) * (t35.x * t33.x) + lerp(dot(float3(t30, t34), t28.yzw) / length(t28.yzw), dot(float3(t30, t36), t24.yzw) / length(t24.yzw), t35.y) * (t35.x * t33.y)), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Perlin 3D 01"
        ZWrite On
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_Noise.p0.0.Vertex + UltimateWater_Utility_Noise.p0.2.Fragment
        float4 _pad_cb0[64];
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
        
        VS_OUT vert(float2 texcoord : TEXCOORD)
        {
        	VS_OUT o;
        
        	o.sv_position = float4(2 * texcoord - 1, 0, 1);
        	o.texcoord = texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _pad_cb0[3].z * _pad_cb0[2].y + 100;
        	float t1 = _pad_cb0[3].z * _pad_cb0[2].z - 100;
        	float2 t2 = i.texcoord + _pad_cb0[3].xy;
        	float2 t3 = t2 * _pad_cb0[2].y + 100;
        	float2 t4 = t2 * _pad_cb0[2].z - 100;
        	float2 t5 = floor(t2 * _pad_cb0[2].x);
        	float2 t6 = t2 * _pad_cb0[2].x - t5;
        	float2 t7 = t6 - 1;
        	float t8 = t6.x * (6 * t6.x - 15) + 10;
        	float t9 = t6.x * (t6.x * t6.x);
        	float2 t10 = float2(-t9 * t8 + 1, t8 * t9);
        	float t11 = _pad_cb0[3].z * _pad_cb0[2].x;
        	float t12 = floor(t11);
        	float t13 = t11 - t12;
        	float2 t14 = float2((t6.y * (6 * t6.y - 15) + 10) * (t6.y * (t6.y * t6.y)), (t13 * (6 * t13 - 15) + 10) * (t13 * (t13 * t13)));
        	float3 t15 = floor(float3(t4, t1));
        	float3 t16 = -69 * floor(0.0144927539 * t15) + t15;
        	float4 t17 = float4(t16.xy, step(t16.xy, 67.5) * (t16.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t18 = t17 * t17;
        	float4 t19 = t18.xzxz * t18.yyww;
        	float t20 = step(t16.z, 67.5) * (t16.z + 1);
        	float3 t21 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t20 + float3(635.298706, 682.357483, 668.926514));
        	float4 t22 = frac(t21.xyzx * t19.xxxy) - 0.499989986;
        	float4 t23 = frac(t21.yzxy * t19.yyzz) - 0.499989986;
        	float4 t24 = frac(t21.zxyz * t19.zwww) - 0.499989986;
        	float3 t25 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t16.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t26 = frac(t25.xyzx * t19.xxxy) - 0.499989986;
        	float4 t27 = frac(t25.yzxy * t19.yyzz) - 0.499989986;
        	float4 t28 = frac(t25.zxyz * t19.zwww) - 0.499989986;
        	float2 t29 = t4 - t15.xy;
        	float2 t30 = t29 - 1;
        	float t31 = t29.x * (6 * t29.x - 15) + 10;
        	float t32 = t29.x * (t29.x * t29.x);
        	float2 t33 = float2(-t32 * t31 + 1, t31 * t32);
        	float t34 = t1 - t15.z;
        	float2 t35 = float2((t29.y * (6 * t29.y - 15) + 10) * (t29.y * (t29.y * t29.y)), (t34 * (6 * t34 - 15) + 10) * (t34 * (t34 * t34)));
        	float t36 = t34 - 1;
        	float3 t37 = floor(float3(t3, t0));
        	float3 t38 = -69 * floor(0.0144927539 * t37) + t37;
        	float4 t39 = float4(t38.xy, step(t38.xy, 67.5) * (t38.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t40 = t39 * t39;
        	float4 t41 = t40.xzxz * t40.yyww;
        	float t42 = step(t38.z, 67.5) * (t38.z + 1);
        	float3 t43 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t42 + float3(635.298706, 682.357483, 668.926514));
        	float4 t44 = frac(t43.xyzx * t41.xxxy) - 0.499989986;
        	float4 t45 = frac(t43.yzxy * t41.yyzz) - 0.499989986;
        	float4 t46 = frac(t43.zxyz * t41.zwww) - 0.499989986;
        	float3 t47 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t38.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t48 = frac(t47.xyzx * t41.xxxy) - 0.499989986;
        	float4 t49 = frac(t47.yzxy * t41.yyzz) - 0.499989986;
        	float4 t50 = frac(t47.zxyz * t41.zwww) - 0.499989986;
        	float2 t51 = t3 - t37.xy;
        	float2 t52 = t51 - 1;
        	float t53 = t51.x * (6 * t51.x - 15) + 10;
        	float t54 = t51.x * (t51.x * t51.x);
        	float2 t55 = float2(-t54 * t53 + 1, t53 * t54);
        	float t56 = t0 - t37.z;
        	float2 t57 = float2((t51.y * (6 * t51.y - 15) + 10) * (t51.y * (t51.y * t51.y)), (t56 * (6 * t56 - 15) + 10) * (t56 * (t56 * t56)));
        	float t58 = t56 - 1;
        	float3 t59 = floor(0.0144927539 * float3(t5, t12));
        	float3 t60 = -69 * t59 + float3(t5, t12);
        	float4 t61 = float4(t60.xy, step(t60.xy, 67.5) * (t60.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t62 = t61 * t61;
        	float4 t63 = t62.xzxz * t62.yyww;
        	float t64 = step(t60.z, 67.5) * (t60.z + 1);
        	float3 t65 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t64 + float3(635.298706, 682.357483, 668.926514));
        	float4 t66 = frac(t65.xyzx * t63.xxxy) - 0.499989986;
        	float4 t67 = frac(t65.yzxy * t63.yyzz) - 0.499989986;
        	float4 t68 = frac(t65.zxyz * t63.zwww) - 0.499989986;
        	float3 t69 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t60.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t70 = frac(t69.xyzx * t63.xxxy) - 0.499989986;
        	float4 t71 = frac(t69.yzxy * t63.yyzz) - 0.499989986;
        	float4 t72 = frac(t69.zxyz * t63.zwww) - 0.499989986;
        	float2 t73 = 1 - t35.x;
        	float2 t74 = 1 - t57.x;
        	float2 t75 = 1 - t14.x;
        	return float4(0.577350259 * (lerp(dot(float3(t6, t13), t70.xyz) / length(t70.xyz), dot(float3(t6, t13 - 1), t66.xyz) / length(t66.xyz), t14.y) * (t75.x * t10.x) + lerp((t7.x * t70.w + t71.x * t6.y + t13 * t71.y) / length(float3(t70.w, t71.xy)), (t7.x * t66.w + t67.x * t6.y + (t13 - 1) * t67.y) / length(float3(t66.w, t67.xy)), t14.y) * (t75.y * t10.y) + lerp((t6.x * t71.z + t71.w * t7.y + t13 * t72.x) / length(float3(t71.zw, t72.x)), (t6.x * t67.z + t67.w * (t6.y - 1) + (t13 - 1) * t68.x) / length(float3(t67.zw, t68.x)), t14.y) * (t14.x * t10.x) + lerp(dot(float3(t7, t13), t72.yzw) / length(t72.yzw), dot(float3(t7, t13 - 1), t68.yzw) / length(t68.yzw), t14.y) * (t14.x * t10.y)) + 0.5, 0.577350259 * (lerp(dot(float3(t51, t56), t48.xyz) / length(t48.xyz), dot(float3(t51, t58), t44.xyz) / length(t44.xyz), t57.y) * (t74.x * t55.x) + lerp((t52.x * t48.w + t49.x * t51.y + t56 * t49.y) / length(float3(t48.w, t49.xy)), (t52.x * t44.w + t45.x * t51.y + t58 * t45.y) / length(float3(t44.w, t45.xy)), t57.y) * (t74.y * t55.y) + lerp((t51.x * t49.z + t49.w * t52.y + t56 * t50.x) / length(float3(t49.zw, t50.x)), (t51.x * t45.z + t45.w * (t51.y - 1) + t58 * t46.x) / length(float3(t45.zw, t46.x)), t57.y) * (t57.x * t55.x) + lerp(dot(float3(t52, t56), t50.yzw) / length(t50.yzw), dot(float3(t52, t58), t46.yzw) / length(t46.yzw), t57.y) * (t57.x * t55.y)) + 0.5, 0.577350259 * (lerp(dot(float3(t29, t34), t26.xyz) / length(t26.xyz), dot(float3(t29, t36), t22.xyz) / length(t22.xyz), t35.y) * (t73.x * t33.x) + lerp((t30.x * t26.w + t27.x * t29.y + t34 * t27.y) / length(float3(t26.w, t27.xy)), (t30.x * t22.w + t23.x * t29.y + t36 * t23.y) / length(float3(t22.w, t23.xy)), t35.y) * (t73.y * t33.y) + lerp((t29.x * t27.z + t27.w * t30.y + t34 * t28.x) / length(float3(t27.zw, t28.x)), (t29.x * t23.z + t23.w * (t29.y - 1) + t36 * t24.x) / length(float3(t23.zw, t24.x)), t35.y) * (t35.x * t33.x) + lerp(dot(float3(t30, t34), t28.yzw) / length(t28.yzw), dot(float3(t30, t36), t24.yzw) / length(t24.yzw), t35.y) * (t35.x * t33.y)) + 0.5, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Perlin NM"
        ZWrite On
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_Noise.p0.0.Vertex + UltimateWater_Utility_Noise.p0.3.Fragment
        float4 _pad_cb0[64];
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
        
        VS_OUT vert(float2 texcoord : TEXCOORD)
        {
        	VS_OUT o;
        
        	o.sv_position = float4(2 * texcoord - 1, 0, 1);
        	o.texcoord = texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _pad_cb0[3].z * _pad_cb0[2].y + 100;
        	float2 t1 = i.texcoord + _pad_cb0[3].xy;
        	float2 t2 = t1 * _pad_cb0[2].y + 100;
        	float2 t3 = floor(t1 * _pad_cb0[2].x);
        	float2 t4 = t1 * _pad_cb0[2].x - t3;
        	float2 t5 = t4 - 1;
        	float t6 = t4.x * (6 * t4.x - 15) + 10;
        	float t7 = t4.x * (t4.x * t4.x);
        	float2 t8 = float2(-t7 * t6 + 1, t6 * t7);
        	float t9 = _pad_cb0[3].z * _pad_cb0[2].x;
        	float t10 = floor(t9);
        	float t11 = t9 - t10;
        	float2 t12 = float2((t4.y * (6 * t4.y - 15) + 10) * (t4.y * (t4.y * t4.y)), (t11 * (6 * t11 - 15) + 10) * (t11 * (t11 * t11)));
        	float3 t13 = floor(float3(t2, t0));
        	float3 t14 = -69 * floor(0.0144927539 * t13) + t13;
        	float4 t15 = float4(t14.xy, step(t14.xy, 67.5) * (t14.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t16 = t15 * t15;
        	float4 t17 = t16.xzxz * t16.yyww;
        	float t18 = step(t14.z, 67.5) * (t14.z + 1);
        	float3 t19 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t18 + float3(635.298706, 682.357483, 668.926514));
        	float4 t20 = frac(t19.xyzx * t17.xxxy) - 0.499989986;
        	float4 t21 = frac(t19.yzxy * t17.yyzz) - 0.499989986;
        	float4 t22 = frac(t19.zxyz * t17.zwww) - 0.499989986;
        	float3 t23 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t14.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t24 = frac(t23.xyzx * t17.xxxy) - 0.499989986;
        	float4 t25 = frac(t23.yzxy * t17.yyzz) - 0.499989986;
        	float4 t26 = frac(t23.zxyz * t17.zwww) - 0.499989986;
        	float2 t27 = t2 - t13.xy;
        	float2 t28 = t27 - 1;
        	float t29 = t27.x * (6 * t27.x - 15) + 10;
        	float t30 = t27.x * (t27.x * t27.x);
        	float2 t31 = float2(-t30 * t29 + 1, t29 * t30);
        	float t32 = t0 - t13.z;
        	float2 t33 = float2((t27.y * (6 * t27.y - 15) + 10) * (t27.y * (t27.y * t27.y)), (t32 * (6 * t32 - 15) + 10) * (t32 * (t32 * t32)));
        	float t34 = t32 - 1;
        	float3 t35 = floor(0.0144927539 * float3(t3, t10));
        	float3 t36 = -69 * t35 + float3(t3, t10);
        	float4 t37 = float4(t36.xy, step(t36.xy, 67.5) * (t36.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t38 = t37 * t37;
        	float4 t39 = t38.xzxz * t38.yyww;
        	float t40 = step(t36.z, 67.5) * (t36.z + 1);
        	float3 t41 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t40 + float3(635.298706, 682.357483, 668.926514));
        	float4 t42 = frac(t41.xyzx * t39.xxxy) - 0.499989986;
        	float4 t43 = frac(t41.yzxy * t39.yyzz) - 0.499989986;
        	float4 t44 = frac(t41.zxyz * t39.zwww) - 0.499989986;
        	float3 t45 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t36.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t46 = frac(t45.xyzx * t39.xxxy) - 0.499989986;
        	float4 t47 = frac(t45.yzxy * t39.yyzz) - 0.499989986;
        	float4 t48 = frac(t45.zxyz * t39.zwww) - 0.499989986;
        	float2 t49 = 1 - t33.x;
        	float t50 = 1.15470052 * (lerp(dot(float3(t27, t32), t24.xyz) / length(t24.xyz), dot(float3(t27, t34), t20.xyz) / length(t20.xyz), t33.y) * (t49.x * t31.x) + lerp((t28.x * t24.w + t25.x * t27.y + t32 * t25.y) / length(float3(t24.w, t25.xy)), (t28.x * t20.w + t21.x * t27.y + t34 * t21.y) / length(float3(t20.w, t21.xy)), t33.y) * (t49.y * t31.y) + lerp((t27.x * t25.z + t25.w * t28.y + t32 * t26.x) / length(float3(t25.zw, t26.x)), (t27.x * t21.z + t21.w * (t27.y - 1) + t34 * t22.x) / length(float3(t21.zw, t22.x)), t33.y) * (t33.x * t31.x) + lerp(dot(float3(t28, t32), t26.yzw) / length(t26.yzw), dot(float3(t28, t34), t22.yzw) / length(t22.yzw), t33.y) * (t33.x * t31.y));
        	float2 t51 = 1 - t12.x;
        	float t52 = 1.15470052 * (lerp(dot(float3(t4, t11), t46.xyz) / length(t46.xyz), dot(float3(t4, t11 - 1), t42.xyz) / length(t42.xyz), t12.y) * (t51.x * t8.x) + lerp((t5.x * t46.w + t47.x * t4.y + t11 * t47.y) / length(float3(t46.w, t47.xy)), (t5.x * t42.w + t43.x * t4.y + (t11 - 1) * t43.y) / length(float3(t42.w, t43.xy)), t12.y) * (t51.y * t8.y) + lerp((t4.x * t47.z + t47.w * t5.y + t11 * t48.x) / length(float3(t47.zw, t48.x)), (t4.x * t43.z + t43.w * (t4.y - 1) + (t11 - 1) * t44.x) / length(float3(t43.zw, t44.x)), t12.y) * (t12.x * t8.x) + lerp(dot(float3(t5, t11), t48.yzw) / length(t48.yzw), dot(float3(t5, t11 - 1), t44.yzw) / length(t44.yzw), t12.y) * (t12.x * t8.y));
        	float t53 = length(float3(t52, t50, _pad_cb0[4].x));
        	return float4(0, 0.5 * (t50 / t53) + 0.5, 0, 0.5 * (t52 / t53) + 0.5);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "Perlin Fade 01"
        ZWrite On
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: UltimateWater_Utility_Noise.p0.0.Vertex + UltimateWater_Utility_Noise.p0.4.Fragment
        float4 _pad_cb0[64];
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
        
        VS_OUT vert(float2 texcoord : TEXCOORD)
        {
        	VS_OUT o;
        
        	o.sv_position = float4(2 * texcoord - 1, 0, 1);
        	o.texcoord = texcoord;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _pad_cb0[3].z * _pad_cb0[2].y + 100;
        	float t1 = _pad_cb0[3].z * _pad_cb0[2].z - 100;
        	float2 t2 = i.texcoord + _pad_cb0[3].xy;
        	float2 t3 = t2 * _pad_cb0[2].y + 100;
        	float2 t4 = t2 * _pad_cb0[2].z - 100;
        	float2 t5 = min(abs(i.texcoord - 0.5) + abs(i.texcoord - 0.5), 1);
        	float2 t6 = floor(t2 * _pad_cb0[2].x);
        	float2 t7 = t2 * _pad_cb0[2].x - t6;
        	float2 t8 = t7 - 1;
        	float t9 = t7.x * (6 * t7.x - 15) + 10;
        	float t10 = t7.x * (t7.x * t7.x);
        	float2 t11 = float2(-t10 * t9 + 1, t9 * t10);
        	float t12 = _pad_cb0[3].z * _pad_cb0[2].x;
        	float t13 = floor(t12);
        	float t14 = t12 - t13;
        	float2 t15 = float2((t7.y * (6 * t7.y - 15) + 10) * (t7.y * (t7.y * t7.y)), (t14 * (6 * t14 - 15) + 10) * (t14 * (t14 * t14)));
        	float3 t16 = floor(float3(t4, t1));
        	float3 t17 = -69 * floor(0.0144927539 * t16) + t16;
        	float4 t18 = float4(t17.xy, step(t17.xy, 67.5) * (t17.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t19 = t18 * t18;
        	float4 t20 = t19.xzxz * t19.yyww;
        	float t21 = step(t17.z, 67.5) * (t17.z + 1);
        	float3 t22 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t21 + float3(635.298706, 682.357483, 668.926514));
        	float4 t23 = frac(t22.xyzx * t20.xxxy) - 0.499989986;
        	float4 t24 = frac(t22.yzxy * t20.yyzz) - 0.499989986;
        	float4 t25 = frac(t22.zxyz * t20.zwww) - 0.499989986;
        	float3 t26 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t17.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t27 = frac(t26.xyzx * t20.xxxy) - 0.499989986;
        	float4 t28 = frac(t26.yzxy * t20.yyzz) - 0.499989986;
        	float4 t29 = frac(t26.zxyz * t20.zwww) - 0.499989986;
        	float2 t30 = t4 - t16.xy;
        	float2 t31 = t30 - 1;
        	float t32 = t30.x * (6 * t30.x - 15) + 10;
        	float t33 = t30.x * (t30.x * t30.x);
        	float2 t34 = float2(-t33 * t32 + 1, t32 * t33);
        	float t35 = t1 - t16.z;
        	float2 t36 = float2((t30.y * (6 * t30.y - 15) + 10) * (t30.y * (t30.y * t30.y)), (t35 * (6 * t35 - 15) + 10) * (t35 * (t35 * t35)));
        	float t37 = t35 - 1;
        	float3 t38 = floor(float3(t3, t0));
        	float3 t39 = -69 * floor(0.0144927539 * t38) + t38;
        	float4 t40 = float4(t39.xy, step(t39.xy, 67.5) * (t39.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t41 = t40 * t40;
        	float4 t42 = t41.xzxz * t41.yyww;
        	float t43 = step(t39.z, 67.5) * (t39.z + 1);
        	float3 t44 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t43 + float3(635.298706, 682.357483, 668.926514));
        	float4 t45 = frac(t44.xyzx * t42.xxxy) - 0.499989986;
        	float4 t46 = frac(t44.yzxy * t42.yyzz) - 0.499989986;
        	float4 t47 = frac(t44.zxyz * t42.zwww) - 0.499989986;
        	float3 t48 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t39.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t49 = frac(t48.xyzx * t42.xxxy) - 0.499989986;
        	float4 t50 = frac(t48.yzxy * t42.yyzz) - 0.499989986;
        	float4 t51 = frac(t48.zxyz * t42.zwww) - 0.499989986;
        	float2 t52 = t3 - t38.xy;
        	float2 t53 = t52 - 1;
        	float t54 = t52.x * (6 * t52.x - 15) + 10;
        	float t55 = t52.x * (t52.x * t52.x);
        	float2 t56 = float2(-t55 * t54 + 1, t54 * t55);
        	float t57 = t0 - t38.z;
        	float2 t58 = float2((t52.y * (6 * t52.y - 15) + 10) * (t52.y * (t52.y * t52.y)), (t57 * (6 * t57 - 15) + 10) * (t57 * (t57 * t57)));
        	float t59 = t57 - 1;
        	float3 t60 = floor(0.0144927539 * float3(t6, t13));
        	float3 t61 = -69 * t60 + float3(t6, t13);
        	float4 t62 = float4(t61.xy, step(t61.xy, 67.5) * (t61.xy + 1)) + float4(50, 161, 50, 161);
        	float4 t63 = t62 * t62;
        	float4 t64 = t63.xzxz * t63.yyww;
        	float t65 = step(t61.z, 67.5) * (t61.z + 1);
        	float3 t66 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t65 + float3(635.298706, 682.357483, 668.926514));
        	float4 t67 = frac(t66.xyzx * t64.xxxy) - 0.499989986;
        	float4 t68 = frac(t66.yzxy * t64.yyzz) - 0.499989986;
        	float4 t69 = frac(t66.zxyz * t64.zwww) - 0.499989986;
        	float3 t70 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t61.z + float3(635.298706, 682.357483, 668.926514));
        	float4 t71 = frac(t70.xyzx * t64.xxxy) - 0.499989986;
        	float4 t72 = frac(t70.yzxy * t64.yyzz) - 0.499989986;
        	float4 t73 = frac(t70.zxyz * t64.zwww) - 0.499989986;
        	float2 t74 = -t5 * t5 + 1;
        	float t75 = min(t74.y, t74.x);
        	float2 t76 = 1 - t36.x;
        	float2 t77 = 1 - t58.x;
        	float2 t78 = 1 - t15.x;
        	return float4(t75 * (0.577350259 * (lerp(dot(float3(t7, t14), t71.xyz) / length(t71.xyz), dot(float3(t7, t14 - 1), t67.xyz) / length(t67.xyz), t15.y) * (t78.x * t11.x) + lerp((t8.x * t71.w + t72.x * t7.y + t14 * t72.y) / length(float3(t71.w, t72.xy)), (t8.x * t67.w + t68.x * t7.y + (t14 - 1) * t68.y) / length(float3(t67.w, t68.xy)), t15.y) * (t78.y * t11.y) + lerp((t7.x * t72.z + t72.w * t8.y + t14 * t73.x) / length(float3(t72.zw, t73.x)), (t7.x * t68.z + t68.w * (t7.y - 1) + (t14 - 1) * t69.x) / length(float3(t68.zw, t69.x)), t15.y) * (t15.x * t11.x) + lerp(dot(float3(t8, t14), t73.yzw) / length(t73.yzw), dot(float3(t8, t14 - 1), t69.yzw) / length(t69.yzw), t15.y) * (t15.x * t11.y)) - 0.25), t75 * (0.577350259 * (lerp(dot(float3(t52, t57), t49.xyz) / length(t49.xyz), dot(float3(t52, t59), t45.xyz) / length(t45.xyz), t58.y) * (t77.x * t56.x) + lerp((t53.x * t49.w + t50.x * t52.y + t57 * t50.y) / length(float3(t49.w, t50.xy)), (t53.x * t45.w + t46.x * t52.y + t59 * t46.y) / length(float3(t45.w, t46.xy)), t58.y) * (t77.y * t56.y) + lerp((t52.x * t50.z + t50.w * t53.y + t57 * t51.x) / length(float3(t50.zw, t51.x)), (t52.x * t46.z + t46.w * (t52.y - 1) + t59 * t47.x) / length(float3(t46.zw, t47.x)), t58.y) * (t58.x * t56.x) + lerp(dot(float3(t53, t57), t51.yzw) / length(t51.yzw), dot(float3(t53, t59), t47.yzw) / length(t47.yzw), t58.y) * (t58.x * t56.y)) - 0.25), t75 * (0.577350259 * (lerp(dot(float3(t30, t35), t27.xyz) / length(t27.xyz), dot(float3(t30, t37), t23.xyz) / length(t23.xyz), t36.y) * (t76.x * t34.x) + lerp((t31.x * t27.w + t28.x * t30.y + t35 * t28.y) / length(float3(t27.w, t28.xy)), (t31.x * t23.w + t24.x * t30.y + t37 * t24.y) / length(float3(t23.w, t24.xy)), t36.y) * (t76.y * t34.y) + lerp((t30.x * t28.z + t28.w * t31.y + t35 * t29.x) / length(float3(t28.zw, t29.x)), (t30.x * t24.z + t24.w * (t30.y - 1) + t37 * t25.x) / length(float3(t24.zw, t25.x)), t36.y) * (t36.x * t34.x) + lerp(dot(float3(t31, t35), t29.yzw) / length(t29.yzw), dot(float3(t31, t37), t25.yzw) / length(t25.yzw), t36.y) * (t36.x * t34.y)) - 0.25), 0.25 * t75) + 0.75;
        }
        
        ENDHLSL
    }
}
}
