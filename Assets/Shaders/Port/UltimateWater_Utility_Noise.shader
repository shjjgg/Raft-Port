// subshader 0 tags: []
// subshader 0 pass 1 (Perlin 3D 01) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 2 (Perlin NM) 缺 VS/PS 反编译产物，跳过
// subshader 0 pass 3 (Perlin Fade 01) 缺 VS/PS 反编译产物，跳过
// subshader 0: 装配 1/4 个 pass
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
}
}
