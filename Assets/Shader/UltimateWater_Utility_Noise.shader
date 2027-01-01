Shader "UltimateWater/Utility/Noise"
{
    Properties
{
		_Period ("Period", Vector) = (8,8,8,8)
		_Offset ("Offset", Vector) = (0,0,0,0)
	}
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

float4 _Period;
float4 _Offset;

VS_OUT vert(float2 texcoord : TEXCOORD)
{


	VS_OUT o;

	o.sv_position = float4(2 * texcoord - 1, 0, 1);
	o.texcoord = texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _Period;
cb0[3] = _Offset;


	float2 t0 = i.texcoord + cb0[3].xy;
	float3 t1 = floor(float3(t0, cb0[3].z) * cb0[2].x);
	float3 t2 = -69 * floor(0.0144927539 * t1) + t1;
	float4 t3 = float4(t2.xy, step(t2.xy, 67.5) * (t2.xy + 1)) + float4(50, 161, 50, 161);
	float4 t4 = t3 * t3;
	float4 t5 = t4.xzxz * t4.yyww;
	float t6 = step(t2.z, 67.5) * (t2.z + 1);
	float3 t7 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t6 + float3(635.298706, 682.357483, 668.926514));
	float4 t8 = frac(t5 * t7.x) - 0.499989986;
	float4 t9 = frac(t5 * t7.y) - 0.499989986;
	float4 t10 = frac(t5 * t7.z) - 0.499989986;
	float3 t11 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t2.z + float3(635.298706, 682.357483, 668.926514));
	float4 t12 = frac(t5 * t11.x) - 0.499989986;
	float4 t13 = frac(t5 * t11.y) - 0.499989986;
	float4 t14 = frac(t5 * t11.z) - 0.499989986;
	float3 t15 = floor(float3(t0, cb0[3].z) * cb0[2].y + 100);
	float3 t16 = -69 * floor(0.0144927539 * t15) + t15;
	float4 t17 = float4(t16.xy, step(t16.xy, 67.5) * (t16.xy + 1)) + float4(50, 161, 50, 161);
	float4 t18 = t17 * t17;
	float4 t19 = t18.xzxz * t18.yyww;
	float t20 = step(t16.z, 67.5) * (t16.z + 1);
	float3 t21 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t20 + float3(635.298706, 682.357483, 668.926514));
	float4 t22 = frac(t19 * t21.x) - 0.499989986;
	float4 t23 = frac(t19 * t21.y) - 0.499989986;
	float4 t24 = frac(t19 * t21.z) - 0.499989986;
	float3 t25 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t16.z + float3(635.298706, 682.357483, 668.926514));
	float4 t26 = frac(t19 * t25.x) - 0.499989986;
	float4 t27 = frac(t19 * t25.y) - 0.499989986;
	float4 t28 = frac(t19 * t25.z) - 0.499989986;
	float2 t29 = t0 * cb0[2].y + 100 - t15.xy;
	float2 t30 = t29 - 1;
	float t31 = t29.x * (6 * t29.x - 15) + 10;
	float t32 = t29.x * t29.x * t29.x;
	float t33 = 1 - t31 * t32;
	float3 t34 = floor(float3(t0, cb0[3].z) * cb0[2].z - 100);
	float3 t35 = -69 * floor(0.0144927539 * t34) + t34;
	float4 t36 = float4(t35.xy, step(t35.xy, 67.5) * (t35.xy + 1)) + float4(50, 161, 50, 161);
	float4 t37 = t36 * t36;
	float4 t38 = t37.xzxz * t37.yyww;
	float t39 = step(t35.z, 67.5) * (t35.z + 1);
	float3 t40 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t39 + float3(635.298706, 682.357483, 668.926514));
	float4 t41 = frac(t38 * t40.x) - 0.499989986;
	float4 t42 = frac(t38 * t40.y) - 0.499989986;
	float4 t43 = frac(t38 * t40.z) - 0.499989986;
	float3 t44 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t35.z + float3(635.298706, 682.357483, 668.926514));
	float4 t45 = frac(t38 * t44.x) - 0.499989986;
	float4 t46 = frac(t38 * t44.y) - 0.499989986;
	float4 t47 = frac(t38 * t44.z) - 0.499989986;
	float2 t48 = t0 * cb0[2].z - 100 - t34.xy;
	float2 t49 = t48 - 1;
	float t50 = t48.x * (6 * t48.x - 15) + 10;
	float t51 = t48.x * t48.x * t48.x;
	float t52 = 1 - t50 * t51;
	float t53 = cb0[2].x * cb0[3].z - t1.z;
	float2 t54 = t0 * cb0[2].x - t1.xy;
	float2 t55 = t54 - 1;
	float t56 = t54.x * (6 * t54.x - 15) + 10;
	float t57 = t54.x * t54.x * t54.x;
	float3 t58 = float3(t56 * t57, float2(t54.y, t53) * float2(t54.y, t53) * float2(t54.y, t53) * (float2(t54.y, t53) * (6 * float2(t54.y, t53) - 15) + 10));
	float t59 = 1 - t56 * t57;
	float t60 = cb0[2].y * cb0[3].z + 100 - t15.z;
	float3 t61 = float3(t31 * t32, float2(t29.y, t60) * float2(t29.y, t60) * float2(t29.y, t60) * (float2(t29.y, t60) * (6 * float2(t29.y, t60) - 15) + 10));
	float t62 = t60 - 1;
	float t63 = cb0[2].z * cb0[3].z - 100 - t34.z;
	float3 t64 = float3(t50 * t51, float2(t48.y, t63) * float2(t48.y, t63) * float2(t48.y, t63) * (float2(t48.y, t63) * (6 * float2(t48.y, t63) - 15) + 10));
	float t65 = t63 - 1;
	float4 t66 = float4(dot(float3(t48, t63), float3(t45.x, t46.x, t47.x)), float2(t48.y, t49.y) * t46.yz + float2(t49.x, t48.x) * t45.yz + t47.yz * t63, dot(float3(t49, t63), float3(t45.w, t46.w, t47.w)));
	float4 t67 = t66 / float4(length(float3(t45.x, t46.x, t47.x)), length(float3(t45.y, t46.y, t47.y)), length(float3(t45.z, t46.z, t47.z)), length(float3(t45.w, t46.w, t47.w)));
	float4 t68 = lerp(t67, float4(dot(float3(t48, t65), float3(t41.x, t42.x, t43.x)) * rsqrt(dot(float3(t41.x, t42.x, t43.x), float3(t41.x, t42.x, t43.x))), (t41.y * t49.x + t42.y * t48.y + t43.y * t65) * rsqrt(dot(float3(t41.y, t42.y, t43.y), float3(t41.y, t42.y, t43.y))), (t41.z * t48.x + t42.z * t49.y + t43.z * t65) * rsqrt(dot(float3(t41.z, t42.z, t43.z), float3(t41.z, t42.z, t43.z))), dot(float3(t49, t65), float3(t41.w, t42.w, t43.w)) * rsqrt(dot(float3(t41.w, t42.w, t43.w), float3(t41.w, t42.w, t43.w)))), t64.z);
	float4 t69 = float4(dot(float3(t29, t60), float3(t26.x, t27.x, t28.x)), float2(t29.y, t30.y) * t27.yz + float2(t30.x, t29.x) * t26.yz + t28.yz * t60, dot(float3(t30, t60), float3(t26.w, t27.w, t28.w)));
	float4 t70 = t69 / float4(length(float3(t26.x, t27.x, t28.x)), length(float3(t26.y, t27.y, t28.y)), length(float3(t26.z, t27.z, t28.z)), length(float3(t26.w, t27.w, t28.w)));
	float4 t71 = lerp(t70, float4(dot(float3(t29, t62), float3(t22.x, t23.x, t24.x)) * rsqrt(dot(float3(t22.x, t23.x, t24.x), float3(t22.x, t23.x, t24.x))), (t22.y * t30.x + t23.y * t29.y + t24.y * t62) * rsqrt(dot(float3(t22.y, t23.y, t24.y), float3(t22.y, t23.y, t24.y))), (t22.z * t29.x + t23.z * t30.y + t24.z * t62) * rsqrt(dot(float3(t22.z, t23.z, t24.z), float3(t22.z, t23.z, t24.z))), dot(float3(t30, t62), float3(t22.w, t23.w, t24.w)) * rsqrt(dot(float3(t22.w, t23.w, t24.w), float3(t22.w, t23.w, t24.w)))), t61.z);
	float4 t72 = float4(dot(float3(t54, t53), float3(t12.x, t13.x, t14.x)), float2(t54.y, t55.y) * t13.yz + float2(t55.x, t54.x) * t12.yz + t14.yz * t53, dot(float3(t55, t53), float3(t12.w, t13.w, t14.w)));
	float4 t73 = t72 / float4(length(float3(t12.x, t13.x, t14.x)), length(float3(t12.y, t13.y, t14.y)), length(float3(t12.z, t13.z, t14.z)), length(float3(t12.w, t13.w, t14.w)));
	float4 t74 = lerp(t73, float4(dot(float3(t54, t53 - 1), float3(t8.x, t9.x, t10.x)) * rsqrt(dot(float3(t8.x, t9.x, t10.x), float3(t8.x, t9.x, t10.x))), (t8.y * t55.x + t9.y * t54.y + t10.y * (t53 - 1)) * rsqrt(dot(float3(t8.y, t9.y, t10.y), float3(t8.y, t9.y, t10.y))), (t8.z * t54.x + t9.z * t55.y + t10.z * (t53 - 1)) * rsqrt(dot(float3(t8.z, t9.z, t10.z), float3(t8.z, t9.z, t10.z))), dot(float3(t55, t53 - 1), float3(t8.w, t9.w, t10.w)) * rsqrt(dot(float3(t8.w, t9.w, t10.w), float3(t8.w, t9.w, t10.w)))), t58.z);
	return float4(1.15470052 * float3(dot(t74, float4(float2(t59, t58.x) * (1 - t58.y), float2(t59, t58.x) * t58.y)), dot(t71, float4(float2(t33, t61.x) * (1 - t61.y), float2(t33, t61.x) * t61.y)), dot(t68, float4(float2(t52, t64.x) * (1 - t64.y), float2(t52, t64.x) * t64.y))), 1);

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

float4 _Period;
float4 _Offset;

VS_OUT vert(float2 texcoord : TEXCOORD)
{


	VS_OUT o;

	o.sv_position = float4(2 * texcoord - 1, 0, 1);
	o.texcoord = texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _Period;
cb0[3] = _Offset;


	float2 t0 = i.texcoord + cb0[3].xy;
	float3 t1 = floor(float3(t0, cb0[3].z) * cb0[2].x);
	float3 t2 = -69 * floor(0.0144927539 * t1) + t1;
	float4 t3 = float4(t2.xy, step(t2.xy, 67.5) * (t2.xy + 1)) + float4(50, 161, 50, 161);
	float4 t4 = t3 * t3;
	float4 t5 = t4.xzxz * t4.yyww;
	float t6 = step(t2.z, 67.5) * (t2.z + 1);
	float3 t7 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t6 + float3(635.298706, 682.357483, 668.926514));
	float4 t8 = frac(t5 * t7.x) - 0.499989986;
	float4 t9 = frac(t5 * t7.y) - 0.499989986;
	float4 t10 = frac(t5 * t7.z) - 0.499989986;
	float3 t11 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t2.z + float3(635.298706, 682.357483, 668.926514));
	float4 t12 = frac(t5 * t11.x) - 0.499989986;
	float4 t13 = frac(t5 * t11.y) - 0.499989986;
	float4 t14 = frac(t5 * t11.z) - 0.499989986;
	float3 t15 = floor(float3(t0, cb0[3].z) * cb0[2].y + 100);
	float3 t16 = -69 * floor(0.0144927539 * t15) + t15;
	float4 t17 = float4(t16.xy, step(t16.xy, 67.5) * (t16.xy + 1)) + float4(50, 161, 50, 161);
	float4 t18 = t17 * t17;
	float4 t19 = t18.xzxz * t18.yyww;
	float t20 = step(t16.z, 67.5) * (t16.z + 1);
	float3 t21 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t20 + float3(635.298706, 682.357483, 668.926514));
	float4 t22 = frac(t19 * t21.x) - 0.499989986;
	float4 t23 = frac(t19 * t21.y) - 0.499989986;
	float4 t24 = frac(t19 * t21.z) - 0.499989986;
	float3 t25 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t16.z + float3(635.298706, 682.357483, 668.926514));
	float4 t26 = frac(t19 * t25.x) - 0.499989986;
	float4 t27 = frac(t19 * t25.y) - 0.499989986;
	float4 t28 = frac(t19 * t25.z) - 0.499989986;
	float2 t29 = t0 * cb0[2].y + 100 - t15.xy;
	float2 t30 = t29 - 1;
	float t31 = t29.x * (6 * t29.x - 15) + 10;
	float t32 = t29.x * t29.x * t29.x;
	float t33 = 1 - t31 * t32;
	float3 t34 = floor(float3(t0, cb0[3].z) * cb0[2].z - 100);
	float3 t35 = -69 * floor(0.0144927539 * t34) + t34;
	float4 t36 = float4(t35.xy, step(t35.xy, 67.5) * (t35.xy + 1)) + float4(50, 161, 50, 161);
	float4 t37 = t36 * t36;
	float4 t38 = t37.xzxz * t37.yyww;
	float t39 = step(t35.z, 67.5) * (t35.z + 1);
	float3 t40 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t39 + float3(635.298706, 682.357483, 668.926514));
	float4 t41 = frac(t38 * t40.x) - 0.499989986;
	float4 t42 = frac(t38 * t40.y) - 0.499989986;
	float4 t43 = frac(t38 * t40.z) - 0.499989986;
	float3 t44 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t35.z + float3(635.298706, 682.357483, 668.926514));
	float4 t45 = frac(t38 * t44.x) - 0.499989986;
	float4 t46 = frac(t38 * t44.y) - 0.499989986;
	float4 t47 = frac(t38 * t44.z) - 0.499989986;
	float2 t48 = t0 * cb0[2].z - 100 - t34.xy;
	float2 t49 = t48 - 1;
	float t50 = t48.x * (6 * t48.x - 15) + 10;
	float t51 = t48.x * t48.x * t48.x;
	float t52 = 1 - t50 * t51;
	float t53 = cb0[2].x * cb0[3].z - t1.z;
	float2 t54 = t0 * cb0[2].x - t1.xy;
	float2 t55 = t54 - 1;
	float t56 = t54.x * (6 * t54.x - 15) + 10;
	float t57 = t54.x * t54.x * t54.x;
	float3 t58 = float3(t56 * t57, float2(t54.y, t53) * float2(t54.y, t53) * float2(t54.y, t53) * (float2(t54.y, t53) * (6 * float2(t54.y, t53) - 15) + 10));
	float t59 = 1 - t56 * t57;
	float t60 = cb0[2].y * cb0[3].z + 100 - t15.z;
	float3 t61 = float3(t31 * t32, float2(t29.y, t60) * float2(t29.y, t60) * float2(t29.y, t60) * (float2(t29.y, t60) * (6 * float2(t29.y, t60) - 15) + 10));
	float t62 = t60 - 1;
	float t63 = cb0[2].z * cb0[3].z - 100 - t34.z;
	float3 t64 = float3(t50 * t51, float2(t48.y, t63) * float2(t48.y, t63) * float2(t48.y, t63) * (float2(t48.y, t63) * (6 * float2(t48.y, t63) - 15) + 10));
	float t65 = t63 - 1;
	float4 t66 = float4(dot(float3(t48, t63), float3(t45.x, t46.x, t47.x)), float2(t48.y, t49.y) * t46.yz + float2(t49.x, t48.x) * t45.yz + t47.yz * t63, dot(float3(t49, t63), float3(t45.w, t46.w, t47.w)));
	float4 t67 = t66 / float4(length(float3(t45.x, t46.x, t47.x)), length(float3(t45.y, t46.y, t47.y)), length(float3(t45.z, t46.z, t47.z)), length(float3(t45.w, t46.w, t47.w)));
	float4 t68 = lerp(t67, float4(dot(float3(t48, t65), float3(t41.x, t42.x, t43.x)) * rsqrt(dot(float3(t41.x, t42.x, t43.x), float3(t41.x, t42.x, t43.x))), (t41.y * t49.x + t42.y * t48.y + t43.y * t65) * rsqrt(dot(float3(t41.y, t42.y, t43.y), float3(t41.y, t42.y, t43.y))), (t41.z * t48.x + t42.z * t49.y + t43.z * t65) * rsqrt(dot(float3(t41.z, t42.z, t43.z), float3(t41.z, t42.z, t43.z))), dot(float3(t49, t65), float3(t41.w, t42.w, t43.w)) * rsqrt(dot(float3(t41.w, t42.w, t43.w), float3(t41.w, t42.w, t43.w)))), t64.z);
	float4 t69 = float4(dot(float3(t29, t60), float3(t26.x, t27.x, t28.x)), float2(t29.y, t30.y) * t27.yz + float2(t30.x, t29.x) * t26.yz + t28.yz * t60, dot(float3(t30, t60), float3(t26.w, t27.w, t28.w)));
	float4 t70 = t69 / float4(length(float3(t26.x, t27.x, t28.x)), length(float3(t26.y, t27.y, t28.y)), length(float3(t26.z, t27.z, t28.z)), length(float3(t26.w, t27.w, t28.w)));
	float4 t71 = lerp(t70, float4(dot(float3(t29, t62), float3(t22.x, t23.x, t24.x)) * rsqrt(dot(float3(t22.x, t23.x, t24.x), float3(t22.x, t23.x, t24.x))), (t22.y * t30.x + t23.y * t29.y + t24.y * t62) * rsqrt(dot(float3(t22.y, t23.y, t24.y), float3(t22.y, t23.y, t24.y))), (t22.z * t29.x + t23.z * t30.y + t24.z * t62) * rsqrt(dot(float3(t22.z, t23.z, t24.z), float3(t22.z, t23.z, t24.z))), dot(float3(t30, t62), float3(t22.w, t23.w, t24.w)) * rsqrt(dot(float3(t22.w, t23.w, t24.w), float3(t22.w, t23.w, t24.w)))), t61.z);
	float4 t72 = float4(dot(float3(t54, t53), float3(t12.x, t13.x, t14.x)), float2(t54.y, t55.y) * t13.yz + float2(t55.x, t54.x) * t12.yz + t14.yz * t53, dot(float3(t55, t53), float3(t12.w, t13.w, t14.w)));
	float4 t73 = t72 / float4(length(float3(t12.x, t13.x, t14.x)), length(float3(t12.y, t13.y, t14.y)), length(float3(t12.z, t13.z, t14.z)), length(float3(t12.w, t13.w, t14.w)));
	float4 t74 = lerp(t73, float4(dot(float3(t54, t53 - 1), float3(t8.x, t9.x, t10.x)) * rsqrt(dot(float3(t8.x, t9.x, t10.x), float3(t8.x, t9.x, t10.x))), (t8.y * t55.x + t9.y * t54.y + t10.y * (t53 - 1)) * rsqrt(dot(float3(t8.y, t9.y, t10.y), float3(t8.y, t9.y, t10.y))), (t8.z * t54.x + t9.z * t55.y + t10.z * (t53 - 1)) * rsqrt(dot(float3(t8.z, t9.z, t10.z), float3(t8.z, t9.z, t10.z))), dot(float3(t55, t53 - 1), float3(t8.w, t9.w, t10.w)) * rsqrt(dot(float3(t8.w, t9.w, t10.w), float3(t8.w, t9.w, t10.w)))), t58.z);
	return float4(0.577350259 * float3(dot(t74, float4(float2(t59, t58.x) * (1 - t58.y), float2(t59, t58.x) * t58.y)), dot(t71, float4(float2(t33, t61.x) * (1 - t61.y), float2(t33, t61.x) * t61.y)), dot(t68, float4(float2(t52, t64.x) * (1 - t64.y), float2(t52, t64.x) * t64.y))) + 0.5, 1);

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

float4 _Period;
float4 _Offset;
float4 _Param;

VS_OUT vert(float2 texcoord : TEXCOORD)
{


	VS_OUT o;

	o.sv_position = float4(2 * texcoord - 1, 0, 1);
	o.texcoord = texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[5];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _Period;
cb0[3] = _Offset;
cb0[4] = float4(_Param.x, 0.0, 0.0, 0.0);


	float2 t0 = i.texcoord + cb0[3].xy;
	float3 t1 = floor(float3(t0, cb0[3].z) * cb0[2].x);
	float3 t2 = -69 * floor(0.0144927539 * t1) + t1;
	float4 t3 = float4(t2.xy, step(t2.xy, 67.5) * (t2.xy + 1)) + float4(50, 161, 50, 161);
	float4 t4 = t3 * t3;
	float4 t5 = t4.xzxz * t4.yyww;
	float t6 = step(t2.z, 67.5) * (t2.z + 1);
	float3 t7 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t6 + float3(635.298706, 682.357483, 668.926514));
	float4 t8 = frac(t5 * t7.x) - 0.499989986;
	float4 t9 = frac(t5 * t7.y) - 0.499989986;
	float4 t10 = frac(t5 * t7.z) - 0.499989986;
	float3 t11 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t2.z + float3(635.298706, 682.357483, 668.926514));
	float4 t12 = frac(t5 * t11.x) - 0.499989986;
	float4 t13 = frac(t5 * t11.y) - 0.499989986;
	float4 t14 = frac(t5 * t11.z) - 0.499989986;
	float3 t15 = floor(float3(t0, cb0[3].z) * cb0[2].y + 100);
	float3 t16 = -69 * floor(0.0144927539 * t15) + t15;
	float4 t17 = float4(t16.xy, step(t16.xy, 67.5) * (t16.xy + 1)) + float4(50, 161, 50, 161);
	float4 t18 = t17 * t17;
	float4 t19 = t18.xzxz * t18.yyww;
	float t20 = step(t16.z, 67.5) * (t16.z + 1);
	float3 t21 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t20 + float3(635.298706, 682.357483, 668.926514));
	float4 t22 = frac(t19 * t21.x) - 0.499989986;
	float4 t23 = frac(t19 * t21.y) - 0.499989986;
	float4 t24 = frac(t19 * t21.z) - 0.499989986;
	float3 t25 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t16.z + float3(635.298706, 682.357483, 668.926514));
	float4 t26 = frac(t19 * t25.x) - 0.499989986;
	float4 t27 = frac(t19 * t25.y) - 0.499989986;
	float4 t28 = frac(t19 * t25.z) - 0.499989986;
	float2 t29 = t0 * cb0[2].y + 100 - t15.xy;
	float2 t30 = t29 - 1;
	float t31 = t29.x * (6 * t29.x - 15) + 10;
	float t32 = t29.x * t29.x * t29.x;
	float t33 = 1 - t31 * t32;
	float t34 = cb0[2].x * cb0[3].z - t1.z;
	float2 t35 = t0 * cb0[2].x - t1.xy;
	float2 t36 = t35 - 1;
	float t37 = t35.x * (6 * t35.x - 15) + 10;
	float t38 = t35.x * t35.x * t35.x;
	float3 t39 = float3(t37 * t38, float2(t35.y, t34) * float2(t35.y, t34) * float2(t35.y, t34) * (float2(t35.y, t34) * (6 * float2(t35.y, t34) - 15) + 10));
	float t40 = 1 - t37 * t38;
	float t41 = cb0[2].y * cb0[3].z + 100 - t15.z;
	float3 t42 = float3(t31 * t32, float2(t29.y, t41) * float2(t29.y, t41) * float2(t29.y, t41) * (float2(t29.y, t41) * (6 * float2(t29.y, t41) - 15) + 10));
	float t43 = t41 - 1;
	float4 t44 = float4(dot(float3(t29, t41), float3(t26.x, t27.x, t28.x)), float2(t29.y, t30.y) * t27.yz + float2(t30.x, t29.x) * t26.yz + t28.yz * t41, dot(float3(t30, t41), float3(t26.w, t27.w, t28.w)));
	float4 t45 = t44 / float4(length(float3(t26.x, t27.x, t28.x)), length(float3(t26.y, t27.y, t28.y)), length(float3(t26.z, t27.z, t28.z)), length(float3(t26.w, t27.w, t28.w)));
	float4 t46 = lerp(t45, float4(dot(float3(t29, t43), float3(t22.x, t23.x, t24.x)) * rsqrt(dot(float3(t22.x, t23.x, t24.x), float3(t22.x, t23.x, t24.x))), (t22.y * t30.x + t23.y * t29.y + t24.y * t43) * rsqrt(dot(float3(t22.y, t23.y, t24.y), float3(t22.y, t23.y, t24.y))), (t22.z * t29.x + t23.z * t30.y + t24.z * t43) * rsqrt(dot(float3(t22.z, t23.z, t24.z), float3(t22.z, t23.z, t24.z))), dot(float3(t30, t43), float3(t22.w, t23.w, t24.w)) * rsqrt(dot(float3(t22.w, t23.w, t24.w), float3(t22.w, t23.w, t24.w)))), t42.z);
	float4 t47 = float4(dot(float3(t35, t34), float3(t12.x, t13.x, t14.x)), float2(t35.y, t36.y) * t13.yz + float2(t36.x, t35.x) * t12.yz + t14.yz * t34, dot(float3(t36, t34), float3(t12.w, t13.w, t14.w)));
	float4 t48 = t47 / float4(length(float3(t12.x, t13.x, t14.x)), length(float3(t12.y, t13.y, t14.y)), length(float3(t12.z, t13.z, t14.z)), length(float3(t12.w, t13.w, t14.w)));
	float4 t49 = lerp(t48, float4(dot(float3(t35, t34 - 1), float3(t8.x, t9.x, t10.x)) * rsqrt(dot(float3(t8.x, t9.x, t10.x), float3(t8.x, t9.x, t10.x))), (t8.y * t36.x + t9.y * t35.y + t10.y * (t34 - 1)) * rsqrt(dot(float3(t8.y, t9.y, t10.y), float3(t8.y, t9.y, t10.y))), (t8.z * t35.x + t9.z * t36.y + t10.z * (t34 - 1)) * rsqrt(dot(float3(t8.z, t9.z, t10.z), float3(t8.z, t9.z, t10.z))), dot(float3(t36, t34 - 1), float3(t8.w, t9.w, t10.w)) * rsqrt(dot(float3(t8.w, t9.w, t10.w), float3(t8.w, t9.w, t10.w)))), t39.z);
	float2 t50 = 1.15470052 * float2(dot(t49, float4(float2(t40, t39.x) * (1 - t39.y), float2(t40, t39.x) * t39.y)), dot(t46, float4(float2(t33, t42.x) * (1 - t42.y), float2(t33, t42.x) * t42.y)));
	return float4(0, 0.5 * (t50.y * rsqrt(dot(float3(t50, cb0[4].x), float3(t50, cb0[4].x)))) + 0.5, 0, 0.5 * (t50.x * rsqrt(dot(float3(t50, cb0[4].x), float3(t50, cb0[4].x)))) + 0.5);

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite On
			ZTest LEqual
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

float4 _Period;
float4 _Offset;

VS_OUT vert(float2 texcoord : TEXCOORD)
{


	VS_OUT o;

	o.sv_position = float4(2 * texcoord - 1, 0, 1);
	o.texcoord = texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{
float4 cb0[4];
cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
cb0[2] = _Period;
cb0[3] = _Offset;


	float2 t0 = i.texcoord + cb0[3].xy;
	float3 t1 = floor(float3(t0, cb0[3].z) * cb0[2].x);
	float3 t2 = -69 * floor(0.0144927539 * t1) + t1;
	float4 t3 = float4(t2.xy, step(t2.xy, 67.5) * (t2.xy + 1)) + float4(50, 161, 50, 161);
	float4 t4 = t3 * t3;
	float4 t5 = t4.xzxz * t4.yyww;
	float t6 = step(t2.z, 67.5) * (t2.z + 1);
	float3 t7 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t6 + float3(635.298706, 682.357483, 668.926514));
	float4 t8 = frac(t5 * t7.x) - 0.499989986;
	float4 t9 = frac(t5 * t7.y) - 0.499989986;
	float4 t10 = frac(t5 * t7.z) - 0.499989986;
	float3 t11 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t2.z + float3(635.298706, 682.357483, 668.926514));
	float4 t12 = frac(t5 * t11.x) - 0.499989986;
	float4 t13 = frac(t5 * t11.y) - 0.499989986;
	float4 t14 = frac(t5 * t11.z) - 0.499989986;
	float3 t15 = floor(float3(t0, cb0[3].z) * cb0[2].y + 100);
	float3 t16 = -69 * floor(0.0144927539 * t15) + t15;
	float4 t17 = float4(t16.xy, step(t16.xy, 67.5) * (t16.xy + 1)) + float4(50, 161, 50, 161);
	float4 t18 = t17 * t17;
	float4 t19 = t18.xzxz * t18.yyww;
	float t20 = step(t16.z, 67.5) * (t16.z + 1);
	float3 t21 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t20 + float3(635.298706, 682.357483, 668.926514));
	float4 t22 = frac(t19 * t21.x) - 0.499989986;
	float4 t23 = frac(t19 * t21.y) - 0.499989986;
	float4 t24 = frac(t19 * t21.z) - 0.499989986;
	float3 t25 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t16.z + float3(635.298706, 682.357483, 668.926514));
	float4 t26 = frac(t19 * t25.x) - 0.499989986;
	float4 t27 = frac(t19 * t25.y) - 0.499989986;
	float4 t28 = frac(t19 * t25.z) - 0.499989986;
	float2 t29 = t0 * cb0[2].y + 100 - t15.xy;
	float2 t30 = t29 - 1;
	float t31 = t29.x * (6 * t29.x - 15) + 10;
	float t32 = t29.x * t29.x * t29.x;
	float t33 = 1 - t31 * t32;
	float3 t34 = floor(float3(t0, cb0[3].z) * cb0[2].z - 100);
	float3 t35 = -69 * floor(0.0144927539 * t34) + t34;
	float4 t36 = float4(t35.xy, step(t35.xy, 67.5) * (t35.xy + 1)) + float4(50, 161, 50, 161);
	float4 t37 = t36 * t36;
	float4 t38 = t37.xzxz * t37.yyww;
	float t39 = step(t35.z, 67.5) * (t35.z + 1);
	float3 t40 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t39 + float3(635.298706, 682.357483, 668.926514));
	float4 t41 = frac(t38 * t40.x) - 0.499989986;
	float4 t42 = frac(t38 * t40.y) - 0.499989986;
	float4 t43 = frac(t38 * t40.z) - 0.499989986;
	float3 t44 = 1 / (float3(48.5003891, 65.2941208, 63.9346008) * t35.z + float3(635.298706, 682.357483, 668.926514));
	float4 t45 = frac(t38 * t44.x) - 0.499989986;
	float4 t46 = frac(t38 * t44.y) - 0.499989986;
	float4 t47 = frac(t38 * t44.z) - 0.499989986;
	float2 t48 = t0 * cb0[2].z - 100 - t34.xy;
	float2 t49 = t48 - 1;
	float t50 = t48.x * (6 * t48.x - 15) + 10;
	float t51 = t48.x * t48.x * t48.x;
	float t52 = 1 - t50 * t51;
	float t53 = cb0[2].x * cb0[3].z - t1.z;
	float2 t54 = t0 * cb0[2].x - t1.xy;
	float2 t55 = t54 - 1;
	float t56 = t54.x * (6 * t54.x - 15) + 10;
	float t57 = t54.x * t54.x * t54.x;
	float3 t58 = float3(t56 * t57, float2(t54.y, t53) * float2(t54.y, t53) * float2(t54.y, t53) * (float2(t54.y, t53) * (6 * float2(t54.y, t53) - 15) + 10));
	float t59 = 1 - t56 * t57;
	float t60 = cb0[2].y * cb0[3].z + 100 - t15.z;
	float3 t61 = float3(t31 * t32, float2(t29.y, t60) * float2(t29.y, t60) * float2(t29.y, t60) * (float2(t29.y, t60) * (6 * float2(t29.y, t60) - 15) + 10));
	float t62 = t60 - 1;
	float t63 = cb0[2].z * cb0[3].z - 100 - t34.z;
	float3 t64 = float3(t50 * t51, float2(t48.y, t63) * float2(t48.y, t63) * float2(t48.y, t63) * (float2(t48.y, t63) * (6 * float2(t48.y, t63) - 15) + 10));
	float t65 = t63 - 1;
	float2 t66 = i.texcoord - 0.5;
	float t67 = abs(t66.x);
	float t68 = abs(t66.y);
	float t69 = min(1 - min(2 * t67, 1) * min(2 * t67, 1), 1 - min(2 * t68, 1) * min(2 * t68, 1));
	float4 t70 = float4(dot(float3(t48, t63), float3(t45.x, t46.x, t47.x)), float2(t48.y, t49.y) * t46.yz + float2(t49.x, t48.x) * t45.yz + t47.yz * t63, dot(float3(t49, t63), float3(t45.w, t46.w, t47.w)));
	float4 t71 = t70 / float4(length(float3(t45.x, t46.x, t47.x)), length(float3(t45.y, t46.y, t47.y)), length(float3(t45.z, t46.z, t47.z)), length(float3(t45.w, t46.w, t47.w)));
	float4 t72 = lerp(t71, float4(dot(float3(t48, t65), float3(t41.x, t42.x, t43.x)) * rsqrt(dot(float3(t41.x, t42.x, t43.x), float3(t41.x, t42.x, t43.x))), (t41.y * t49.x + t42.y * t48.y + t43.y * t65) * rsqrt(dot(float3(t41.y, t42.y, t43.y), float3(t41.y, t42.y, t43.y))), (t41.z * t48.x + t42.z * t49.y + t43.z * t65) * rsqrt(dot(float3(t41.z, t42.z, t43.z), float3(t41.z, t42.z, t43.z))), dot(float3(t49, t65), float3(t41.w, t42.w, t43.w)) * rsqrt(dot(float3(t41.w, t42.w, t43.w), float3(t41.w, t42.w, t43.w)))), t64.z);
	float4 t73 = float4(dot(float3(t29, t60), float3(t26.x, t27.x, t28.x)), float2(t29.y, t30.y) * t27.yz + float2(t30.x, t29.x) * t26.yz + t28.yz * t60, dot(float3(t30, t60), float3(t26.w, t27.w, t28.w)));
	float4 t74 = t73 / float4(length(float3(t26.x, t27.x, t28.x)), length(float3(t26.y, t27.y, t28.y)), length(float3(t26.z, t27.z, t28.z)), length(float3(t26.w, t27.w, t28.w)));
	float4 t75 = lerp(t74, float4(dot(float3(t29, t62), float3(t22.x, t23.x, t24.x)) * rsqrt(dot(float3(t22.x, t23.x, t24.x), float3(t22.x, t23.x, t24.x))), (t22.y * t30.x + t23.y * t29.y + t24.y * t62) * rsqrt(dot(float3(t22.y, t23.y, t24.y), float3(t22.y, t23.y, t24.y))), (t22.z * t29.x + t23.z * t30.y + t24.z * t62) * rsqrt(dot(float3(t22.z, t23.z, t24.z), float3(t22.z, t23.z, t24.z))), dot(float3(t30, t62), float3(t22.w, t23.w, t24.w)) * rsqrt(dot(float3(t22.w, t23.w, t24.w), float3(t22.w, t23.w, t24.w)))), t61.z);
	float4 t76 = float4(dot(float3(t54, t53), float3(t12.x, t13.x, t14.x)), float2(t54.y, t55.y) * t13.yz + float2(t55.x, t54.x) * t12.yz + t14.yz * t53, dot(float3(t55, t53), float3(t12.w, t13.w, t14.w)));
	float4 t77 = t76 / float4(length(float3(t12.x, t13.x, t14.x)), length(float3(t12.y, t13.y, t14.y)), length(float3(t12.z, t13.z, t14.z)), length(float3(t12.w, t13.w, t14.w)));
	float4 t78 = lerp(t77, float4(dot(float3(t54, t53 - 1), float3(t8.x, t9.x, t10.x)) * rsqrt(dot(float3(t8.x, t9.x, t10.x), float3(t8.x, t9.x, t10.x))), (t8.y * t55.x + t9.y * t54.y + t10.y * (t53 - 1)) * rsqrt(dot(float3(t8.y, t9.y, t10.y), float3(t8.y, t9.y, t10.y))), (t8.z * t54.x + t9.z * t55.y + t10.z * (t53 - 1)) * rsqrt(dot(float3(t8.z, t9.z, t10.z), float3(t8.z, t9.z, t10.z))), dot(float3(t55, t53 - 1), float3(t8.w, t9.w, t10.w)) * rsqrt(dot(float3(t8.w, t9.w, t10.w), float3(t8.w, t9.w, t10.w)))), t58.z);
	return float4(t69 * (0.577350259 * float3(dot(t78, float4(float2(t59, t58.x) * (1 - t58.y), float2(t59, t58.x) * t58.y)), dot(t75, float4(float2(t33, t61.x) * (1 - t61.y), float2(t33, t61.x) * t61.y)), dot(t72, float4(float2(t52, t64.x) * (1 - t64.y), float2(t52, t64.x) * t64.y))) - 0.25), 0.25 * t69) + 0.75;

}
            ENDCG
        }
    }
    Fallback Off
}
