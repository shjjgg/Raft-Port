// subshader 0 tags: [('IGNOREPROJECTOR', 'False'), ('QUEUE', 'Geometry+100'), ('RenderType', 'Opaque'), ('SplatCount', '8'), ('TerrainCompatible', 'true')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/MicroSplat_Terrain"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Control0 ("Control0", 2D) = "red" {}
    _Control1 ("Control1", 2D) = "black" {}
    _Diffuse ("Diffuse Array", 2D) = "white" {}
    _NormalSAO ("Normal Array", 2D) = "bump" {}
    _PerTexProps ("Per Texture Properties", 2D) = "black" {}
    _TerrainHolesTexture ("Holes Map (RGB)", 2D) = "white" {}
    _PerPixelNormal ("Per Pixel Normal", 2D) = "bump" {}
    _Contrast ("Blend Contrast", Color) = (0.4,0.01,0.99,0)
    _UVScale ("UV Scales", Range(0, 1)) = 45
    _MainTex ("Unity Bug", 2D) = "white" {}
    _TerrainHeightmapTexture ("_TerrainHeightmapTexture", 2D) = "black" {}
    _TerrainNormalmapTexture ("_TerrainNormalmapTexture", 2D) = "bump" {}
    _AlphaData ("Alpha Params", Range(0, 1)) = 0
    _TriplanarContrast ("Triplanar Contrast", Color) = (4,1,8,0)
    _TriplanarUVScale ("Triplanar UV Scale", Range(0, 1)) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" "Queue"="Geometry+100" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: MicroSplat_Terrain.p0.0.Vertex + MicroSplat_Terrain.p0.32.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        cbuffer UnityPerDraw : register(b0)
        {
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texccoord3 : TEXCCOORD3;
        	float4 texcoord8 : TEXCOORD8;
        	float4 texcoord11 : TEXCOORD11;
        };
        TextureCube _t0;
        TextureCube _t1;
        Texture3D _t2;
        Texture2DArray<float> _t3;
        Texture2DArray<float> _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityLighting : register(b2)
        {
        	float4 unity_OcclusionMaskSelector : packoffset(c46);
        };
        
        cbuffer UnityReflectionProbes : register(b3)
        {
        };
        
        cbuffer UnityProbeVolume : register(b4)
        {
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texccoord3 : TEXCCOORD3;
        	float4 texcoord8 : TEXCOORD8;
        	float4 texcoord11 : TEXCOORD11;
        };
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t7;
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz, 1), unity_ObjectToWorld);
        	float3 t1 = mul(i.normal, (float3x3)unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = mul(i.position, (float4x3)unity_ObjectToWorld);
        	o.texcoord1 = normalize(t1);
        	o.texcoord2 = float4(normalize(t1).y, -normalize(t1).x, 0, -1);
        	o.texccoord3 = i.texcoord;
        	o.texcoord8 = 0;
        	o.texcoord11 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = (i.texccoord3.xy * (_pad_cb0[8].zw - 1) + 0.5) * _pad_cb0[8].xy;
        	float4 t1 = _t5.Sample(sampler_t5, t0).wxyz;
        	bool t2 = t1.y >= 0;
        	float3 t3 = t2 ? float3(t1.y, 0, 0) : float3(0, t2 ? float2(t1.y, 0) : float2(0, t2 ? t1.y : 0));
        	bool3 t4 = t1.z >= t3;
        	float t5 = t2 ? 0 : t2 ? t1.y : 0;
        	bool t6 = t1.z >= t5;
        	float4 t7 = _t6.Sample(sampler_t6, t0).wxyz;
        	float4 t8 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z), t1.z >= t3.z, t4.z ? 0 : t6 ? 1 : t2 ? 0.0 : 0.0);
        	float4 t9 = t4.x ? float4(t1.z, 1, t3.xy) : float4(t3.x, t2 ? 0.0 : 0.0, t4.y ? float2(t1.z, t3.y) : float2(t3.y, t8.y));
        	bool3 t10 = t1.w >= t9.xzw;
        	float4 t11 = float4(t4.y ? t3.z : t8.x, t1.z >= t3.y, t4.y ? 0 : t8.zw);
        	float3 t12 = t4.x ? float3(t3.z, 0, 0) : t11.xzy;
        	bool t13 = t1.w >= t12.x;
        	float4 t14 = t10.z ? float4(t9.w, t1.w, 2, t12.y) : float4(t13 ? t1.w : t12.x, t9.w, t12.y, t13 ? 2 : t4.x ? 0 : t11.w);
        	float4 t15 = t10.x ? float4(t1.w, 2, t9.xz) : float4(t9.xy, t10.y ? float2(t1.w, t9.z) : float2(t9.z, t14.y));
        	bool3 t16 = t1.x >= t15.xzw;
        	float4 t17 = t10.y ? float4(t9.w, 2, t12.zy) : float4(t14.x, t12.z, t14.zw);
        	float3 t18 = t10.x ? float3(t9.w, t12.z, t9.y) : t17.xzy;
        	bool t19 = t1.x >= t18.x;
        	float4 t20 = t16.z ? float4(t15.w, t1.x, 3, t18.y) : float4(t19 ? t1.x : t18.x, t15.w, t18.y, t19 ? 3 : t10.x ? t12.y : t17.w);
        	float4 t21 = t16.x ? float4(t1.x, 3, t15.xz) : float4(t15.xy, t16.y ? float2(t1.x, t15.z) : float2(t15.z, t20.y));
        	bool3 t22 = t7.y >= t21.xzw;
        	float4 t23 = t16.y ? float4(t15.w, 3, t18.zy) : float4(t20.x, t18.z, t20.zw);
        	float3 t24 = t16.x ? float3(t15.w, t18.z, t15.y) : t23.xzy;
        	bool t25 = t7.y >= t24.x;
        	float4 t26 = t22.z ? float4(t21.w, t7.y, 4, t24.y) : float4(t25 ? t7.y : t24.x, t21.w, t24.y, t25 ? 4 : t16.x ? t18.y : t23.w);
        	float4 t27 = t22.x ? float4(t7.y, 4, t21.xz) : float4(t21.xy, t22.y ? float2(t7.y, t21.z) : float2(t21.z, t26.y));
        	bool3 t28 = t7.z >= t27.xzw;
        	float4 t29 = t22.y ? float4(t21.w, 4, t24.zy) : float4(t26.x, t24.z, t26.zw);
        	float3 t30 = t22.x ? float3(t21.w, t24.z, t21.y) : t29.xzy;
        	bool t31 = t7.z >= t30.x;
        	float4 t32 = t28.z ? float4(t27.w, t7.z, 5, t30.y) : float4(t31 ? t7.z : t30.x, t27.w, t30.y, t31 ? 5 : t22.x ? t24.y : t29.w);
        	float4 t37 = t28.x ? float4(t7.z, 5, t27.xz) : float4(t27.xy, t28.y ? float2(t7.z, t27.z) : float2(t27.z, t32.y));
        	bool3 t38 = t7.w >= t37.xzw;
        	float4 t39 = t28.y ? float4(t27.w, 5, t30.zy) : float4(t32.x, t30.z, t32.zw);
        	float3 t40 = t28.x ? float3(t27.w, t30.z, t27.y) : t39.xzy;
        	bool t41 = t7.w >= t40.x;
        	float4 t42 = t38.z ? float4(t37.w, t7.w, 6, t40.y) : float4(t41 ? t7.w : t40.x, t37.w, t40.y, t41 ? 6 : t28.x ? t30.y : t39.w);
        	float4 t43 = t38.x ? float4(t7.w, 6, t37.xz) : float4(t37.xy, t38.y ? float2(t7.w, t37.z) : float2(t37.z, t42.y));
        	bool3 t44 = t7.x >= t43.xzw;
        	float t45 = t44.x ? t7.x : t43.x;
        	bool t46 = 0 >= t45;
        	float2 t47 = t46 ? float2(1, 0) : float2(t45, t44.x ? t43.x : t44.y ? t7.x : t43.z);
        	float4 t48 = t38.y ? float4(t37.w, 6, t40.zy) : float4(t42.x, t40.z, t42.zw);
        	float3 t49 = t38.x ? float3(t37.wy, t40.z) : t48.xyz;
        	bool t50 = t7.x >= t49.x;
        	float4 t51 = t44.z ? float4(t7.x, t43.w, 7, t49.z) : float4(t43.w, t50 ? t7.x : t49.x, t49.z, t50 ? 7 : t38.x ? t40.y : t48.w);
        	float2 t52 = float2(1, 0);
        	float4 t53 = t44.x ? float4(7, t43.y, t49.yz) : float4(t43.y, t44.y ? float3(7, t49.yz) : float3(t49.y, t51.zw));
        	int t54 = (int)round(_pad_cb0[11].x);
        	float2 t33 = t46 ? 0 : t44.x ? t43.zw : t44.y ? t43.zw : t51.xy;
        	float3 t34 = _pad_cb1[4].xyz - i.texcoord;
        	float t36 = 1 / length(float4(t47, t33));
        	float3 t55 = cross(i.texcoord2.xyz, i.texcoord1) * i.texcoord2.w;
        	float t35 = 1 / length(t34);
        	float3 t56 = t34 * t35;
        	float2 t57 = i.texccoord3.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float4 t58 = float4(t47, t33) * t36;
        	if (t54 == (int)t53.x) {
        		discard;
        	} else {
        		float3 t59 = 1 / max(t58.x + t58.zyy + t33.yyx * t36, 0.00100000005);
        		bool3 t60 = t54 == (int3)t53.yzw && t58.yzw > 0;
        		t58 = t60.x ? float4(t59.x * t58.x, 0, t59.x * t58.zw) : t60.y ? float4(t59.y * t58.xy, 0, t59.y * t58.w) : t60.z ? float4(t59.z * t58.xyz, 0) : t58;
        	}
        	float3 t69 = normalize(i.texcoord1.xzy);
        	float4 t82 = 0.100000001 * _pad_cb0[12].xyxy;
        	float3 t83 = pow(abs(t69), abs(_pad_cb0[11].z));
        	float t84 = 1 / max(t83.z + t83.x + t83.y, 0.00100000005);
        	float2 t62;
        	t62.x = t69.x < 0 ? -1.0 : 1.0;
        	float t61 = t69.z < 0 ? -1.0 : 1.0;
        	t62.y = t69.y < 0 ? 1.0 : -1.0;
        	float t85 = t69.y < 0 ? -1.0 : 1.0;
        	float3 t86 = t83.xzy * t84;
        	float t63 = t61 * (_pad_cb0[12].z - t82.z * i.texcoord.x);
        	float t79 = ddy(t63);
        	float t81 = ddx(t63);
        	float t64 = t82.w * i.texcoord.z + _pad_cb0[12].w;
        	float t78 = ddy(t64);
        	float t80 = ddx(t64);
        	float t65 = t62.x * (i.texcoord.z * t82.x + _pad_cb0[12].z);
        	float t75 = ddy(t65);
        	float t77 = ddx(t65);
        	float t67 = t62.y * (i.texcoord.x * t82.z + _pad_cb0[12].z);
        	float t71 = ddy(t67);
        	float t73 = ddx(t67);
        	float4 t87 = float4(dot((float4)t81, t58), dot((float4)t80, t58), dot((float4)t79, t58), dot((float4)t78, t58));
        	float t66 = i.texcoord.y * t82.y + _pad_cb0[12].w;
        	float t74 = ddy(t66);
        	float t76 = ddx(t66);
        	float t68 = i.texcoord.y * t82.w + _pad_cb0[12].w;
        	float t70 = ddy(t68);
        	float t72 = ddx(t68);
        	float4 t88 = float4(dot((float4)t77, t58), dot((float4)t76, t58), dot((float4)t75, t58), dot((float4)t74, t58));
        	float4 t89 = float4(dot((float4)t73, t58), dot((float4)t72, t58), dot((float4)t71, t58), dot((float4)t70, t58));
        	float4 t90;
        	if (t86.x > 0.00100000005) {
        		t90 = _t3.SampleGrad(sampler_t3, float3(t65, t66, t53.x), t88.xyx, t88.zwz);
        	} else {
        		t90 = 0;
        	}
        	float4 t91;
        	if (t86.y > 0.00100000005) {
        		t91 = _t3.SampleGrad(sampler_t3, float3(t63, t64, t53.x), t87.xyx, t87.zwz);
        	} else {
        		t91 = 0;
        	}
        	float4 t92;
        	if (t86.z > 0.00100000005) {
        		t92 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t53.x), t89.xyx, t89.zwz);
        	} else {
        		t92 = 0;
        	}
        	t90 = float4(dot(float3(t90.x, t86.y, t92.x), float3(t86.x, t91.x, t86.z)), dot(float3(t90.y, t86.y, t92.y), float3(t86.x, t91.y, t86.z)), dot(float3(t90.z, t86.y, t92.z), float3(t86.x, t91.z, t86.z)), dot(float3(t90.w, t86.y, t92.w), float3(t86.x, t91.w, t86.z)));
        	float4 t93;
        	if (t58.y > 0) {
        		if (t86.x > 0.00100000005) {
        			t93 = _t3.SampleGrad(sampler_t3, float3(t65, t66, t53.y), t88.xyx, t88.zwz);
        		} else {
        			t93 = 0;
        		}
        		float4 t94;
        		if (t86.y > 0.00100000005) {
        			t94 = _t3.SampleGrad(sampler_t3, float3(t63, t64, t53.y), t87.xyx, t87.zwz);
        		} else {
        			t94 = 0;
        		}
        		float4 t95;
        		if (t86.z > 0.00100000005) {
        			t95 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t53.y), t89.xyx, t89.zwz);
        		} else {
        			t95 = 0;
        		}
        		t93 = float4(dot(float3(t93.x, t86.y, t95.x), float3(t86.x, t94.x, t86.z)), dot(float3(t93.y, t86.y, t95.y), float3(t86.x, t94.y, t86.z)), dot(float3(t93.z, t86.y, t95.z), float3(t86.x, t94.z, t86.z)), dot(float3(t93.w, t86.y, t95.w), float3(t86.x, t94.w, t86.z)));
        	} else {
        		t93 = 0;
        	}
        	float4 t96;
        	if (t58.z > 0) {
        		if (t86.x > 0.00100000005) {
        			t96 = _t3.SampleGrad(sampler_t3, float3(t65, t66, t53.z), t88.xyx, t88.zwz);
        		} else {
        			t96 = 0;
        		}
        		float4 t97;
        		if (t86.y > 0.00100000005) {
        			t97 = _t3.SampleGrad(sampler_t3, float3(t63, t64, t53.z), t87.xyx, t87.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t86.z > 0.00100000005) {
        			t98 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t53.z), t89.xyx, t89.zwz);
        		} else {
        			t98 = 0;
        		}
        		t96 = float4(dot(float3(t96.x, t86.y, t98.x), float3(t86.x, t97.x, t86.z)), dot(float3(t96.y, t86.y, t98.y), float3(t86.x, t97.y, t86.z)), dot(float3(t96.z, t86.y, t98.z), float3(t86.x, t97.z, t86.z)), dot(float3(t96.w, t86.y, t98.w), float3(t86.x, t97.w, t86.z)));
        	} else {
        		t96 = 0;
        	}
        	float4 t99;
        	if (t58.w > 0) {
        		if (t86.x > 0.00100000005) {
        			t99 = _t3.SampleGrad(sampler_t3, float3(t65, t66, t53.w), t88.xyx, t88.zwz);
        		} else {
        			t99 = 0;
        		}
        		float4 t100;
        		if (t86.y > 0.00100000005) {
        			t100 = _t3.SampleGrad(sampler_t3, float3(t63, t64, t53.w), t87.xyx, t87.zwz);
        		} else {
        			t100 = 0;
        		}
        		float4 t101;
        		if (t86.z > 0.00100000005) {
        			t101 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t53.w), t89.xyx, t89.zwz);
        		} else {
        			t101 = 0;
        		}
        		t99 = float4(dot(float3(t99.x, t86.y, t101.x), float3(t86.x, t100.x, t86.z)), dot(float3(t99.y, t86.y, t101.y), float3(t86.x, t100.y, t86.z)), dot(float3(t99.z, t86.y, t101.z), float3(t86.x, t100.z, t86.z)), dot(float3(t99.w, t86.y, t101.w), float3(t86.x, t100.w, t86.z)));
        	} else {
        		t99 = 0;
        	}
        	float t102 = max(max(t99.w, 0.00100000005) * t58.w, max(max(max(t96.w, 0.00100000005) * t58.z, max(t93.w, 0.00100000005) * t58.y), max(t90.w, 0.00100000005) * t58.x));
        	float t103 = max(t102 * _pad_cb0[7].x, 0.0000999999975);
        	float t104 = 1 / t103;
        	float t105 = t102 - t103;
        	float4 t106 = saturate(t104 * (max(float4(t90.w, t93.w, t96.w, t99.w), 0.00100000005) * t58 - t105));
        	float t107 = 1 / max(t106.y + t106.x + t106.z + t106.w, 0.00100000005);
        	t58 = t106 * t107;
        	float4 t108;
        	if (t86.x > 0.00100000005) {
        		t108 = _t4.SampleGrad(sampler_t4, float3(t65, t66, t53.x), t88.xyx, t88.zwz).wyxz;
        	} else {
        		t108 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t109;
        	if (t86.y > 0.00100000005) {
        		t109 = _t4.SampleGrad(sampler_t4, float3(t63, t64, t53.x), t87.xyx, t87.zwz).wyxz;
        	} else {
        		t109 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t110;
        	if (t86.z > 0.00100000005) {
        		t110 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t53.x), t89.xyx, t89.zwz).wyxz;
        	} else {
        		t110 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t120 = 2 * t108.xy - 1;
        	float t121 = t62.x * t120.x;
        	float2 t123 = 2 * t110.xy - 1;
        	float t124 = t62.y * t123.x;
        	float2 t126 = 2 * t109.xy - 1;
        	float t119 = i.texcoord1.z;
        	float t118 = i.texcoord1.y;
        	float t117 = abs(i.texcoord1.x) + 1;
        	float t122 = t119 * -t121 + t118 * -t120.y + t117;
        	float t116 = i.texcoord1.x;
        	float t115 = i.texcoord1.z;
        	float t114 = abs(i.texcoord1.y) + 1;
        	float t127 = t116 * (t61 * t126.x) + t115 * -t126.y + t114;
        	float t113 = i.texcoord1.x;
        	float t112 = i.texcoord1.y;
        	float t111 = abs(i.texcoord1.z) + 1;
        	float t125 = t113 * -t124 + t112 * -t123.y + t111;
        	float3 t128 = float3(t62.x * (t122 * t117 / t117 - 1) * t86.x + t86.y * (t127 * t116 / t114 - t61 * t126.x) + (t125 * t113 / t111 - t124) * t86.z, (t122 * t118 / t117 - t120.y) * t86.x + t86.y * (t61 * (t127 * t114 / t114 - 1)) + (t125 * t112 / t111 - t123.y) * t86.z, (t122 * t119 / t117 - t121) * t86.x + t86.y * (t127 * t115 / t114 - t126.y) + t85 * (t125 * t111 / t111 - 1) * t86.z);
        	float4 t129 = float4(i.texcoord2.x * t128.x + i.texcoord2.y * t128.y + i.texcoord2.z * t128.z, -t55.x * t128.x - t55.y * t128.y - t55.z * t128.z, dot(float3(t108.z, t86.y, t110.z), float3(t86.x, t109.z, t86.z)), dot(float3(t108.w, t86.y, t110.w), float3(t86.x, t109.w, t86.z)));
        	float4 t130;
        	if (t58.y > 0) {
        		float4 t131;
        		if (t86.x > 0.00100000005) {
        			t131 = _t4.SampleGrad(sampler_t4, float3(t65, t66, t53.y), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t131 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t132;
        		if (t86.y > 0.00100000005) {
        			t132 = _t4.SampleGrad(sampler_t4, float3(t63, t64, t53.y), t87.xyx, t87.zwz).wyxz;
        		} else {
        			t132 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t133;
        		if (t86.z > 0.00100000005) {
        			t133 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t53.y), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t133 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t134 = 2 * t131.xy - 1;
        		float t135 = t62.x * t134.x;
        		float t136 = t119 * -t135 + t118 * -t134.y + t117;
        		float2 t137 = 2 * t133.xy - 1;
        		float t138 = t62.y * t137.x;
        		float t139 = t113 * -t138 + t112 * -t137.y + t111;
        		float2 t140 = 2 * t132.xy - 1;
        		float t141 = t116 * (t61 * t140.x) + t115 * -t140.y + t114;
        		float3 t142 = float3(t62.x * (t136 * t117 / t117 - 1) * t86.x + t86.y * (t141 * t116 / t114 - t61 * t140.x) + (t139 * t113 / t111 - t138) * t86.z, (t136 * t118 / t117 - t134.y) * t86.x + t86.y * (t61 * (t141 * t114 / t114 - 1)) + (t139 * t112 / t111 - t137.y) * t86.z, (t136 * t119 / t117 - t135) * t86.x + t86.y * (t141 * t115 / t114 - t140.y) + t85 * (t139 * t111 / t111 - 1) * t86.z);
        		t130 = float4(i.texcoord2.x * t142.x + i.texcoord2.y * t142.y + i.texcoord2.z * t142.z, -t55.x * t142.x - t55.y * t142.y - t55.z * t142.z, dot(float3(t131.z, t86.y, t133.z), float3(t86.x, t132.z, t86.z)), dot(float3(t131.w, t86.y, t133.w), float3(t86.x, t132.w, t86.z)));
        	} else {
        		t130 = float4(0, 0, 0, 1);
        	}
        	float4 t143;
        	if (t58.z > 0) {
        		float4 t144;
        		if (t86.x > 0.00100000005) {
        			t144 = _t4.SampleGrad(sampler_t4, float3(t65, t66, t53.z), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t144 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t145;
        		if (t86.y > 0.00100000005) {
        			t145 = _t4.SampleGrad(sampler_t4, float3(t63, t64, t53.z), t87.xyx, t87.zwz).wyxz;
        		} else {
        			t145 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t146;
        		if (t86.z > 0.00100000005) {
        			t146 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t53.z), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t146 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t147 = 2 * t144.xy - 1;
        		float t148 = t62.x * t147.x;
        		float t149 = t119 * -t148 + t118 * -t147.y + t117;
        		float2 t150 = 2 * t146.xy - 1;
        		float t151 = t62.y * t150.x;
        		float t152 = t113 * -t151 + t112 * -t150.y + t111;
        		float2 t153 = 2 * t145.xy - 1;
        		float t154 = t116 * (t61 * t153.x) + t115 * -t153.y + t114;
        		float3 t155 = float3(t62.x * (t149 * t117 / t117 - 1) * t86.x + t86.y * (t154 * t116 / t114 - t61 * t153.x) + (t152 * t113 / t111 - t151) * t86.z, (t149 * t118 / t117 - t147.y) * t86.x + t86.y * (t61 * (t154 * t114 / t114 - 1)) + (t152 * t112 / t111 - t150.y) * t86.z, (t149 * t119 / t117 - t148) * t86.x + t86.y * (t154 * t115 / t114 - t153.y) + t85 * (t152 * t111 / t111 - 1) * t86.z);
        		t143 = float4(i.texcoord2.x * t155.x + i.texcoord2.y * t155.y + i.texcoord2.z * t155.z, -t55.x * t155.x - t55.y * t155.y - t55.z * t155.z, dot(float3(t144.z, t86.y, t146.z), float3(t86.x, t145.z, t86.z)), dot(float3(t144.w, t86.y, t146.w), float3(t86.x, t145.w, t86.z)));
        	} else {
        		t143 = float4(0, 0, 0, 1);
        	}
        	float4 t156;
        	if (t58.w > 0) {
        		float4 t157;
        		if (t86.x > 0.00100000005) {
        			t157 = _t4.SampleGrad(sampler_t4, float3(t65, t66, t53.w), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t157 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t158;
        		if (t86.y > 0.00100000005) {
        			t158 = _t4.SampleGrad(sampler_t4, float3(t63, t64, t53.w), t87.xyx, t87.zwz).wyxz;
        		} else {
        			t158 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t159;
        		if (t86.z > 0.00100000005) {
        			t159 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t53.w), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t159 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t160 = 2 * t157.xy - 1;
        		float t161 = t62.x * t160.x;
        		float t162 = t119 * -t161 + t118 * -t160.y + t117;
        		float2 t163 = 2 * t159.xy - 1;
        		float t164 = t62.y * t163.x;
        		float t165 = t113 * -t164 + t112 * -t163.y + t111;
        		float2 t166 = 2 * t158.xy - 1;
        		float t167 = t116 * (t61 * t166.x) + t115 * -t166.y + t114;
        		float3 t168 = float3(t62.x * (t162 * t117 / t117 - 1) * t86.x + t86.y * (t167 * t116 / t114 - t61 * t166.x) + (t165 * t113 / t111 - t164) * t86.z, (t162 * t118 / t117 - t160.y) * t86.x + t86.y * (t61 * (t167 * t114 / t114 - 1)) + (t165 * t112 / t111 - t163.y) * t86.z, (t162 * t119 / t117 - t161) * t86.x + t86.y * (t167 * t115 / t114 - t166.y) + t85 * (t165 * t111 / t111 - 1) * t86.z);
        		t156 = float4(i.texcoord2.x * t168.x + i.texcoord2.y * t168.y + i.texcoord2.z * t168.z, -t55.x * t168.x - t55.y * t168.y - t55.z * t168.z, dot(float3(t157.z, t86.y, t159.z), float3(t86.x, t158.z, t86.z)), dot(float3(t157.w, t86.y, t159.w), float3(t86.x, t158.w, t86.z)));
        	} else {
        		t156 = float4(0, 0, 0, 1);
        	}
        	float2 t169 = float2(dot(float4(t129.x, t58.y, t143.x, t156.x), float4(t58.x, t130.x, t58.zw)), dot(float4(t129.y, t58.y, t143.y, t156.y), float4(t58.x, t130.y, t58.zw)));
        	float t170 = _t3.SampleLevel(sampler_t3, float3(t57, t53.x), 11).x;
        	float t171 = _t4.SampleLevel(sampler_t4, float3(t57, t53.x), 11).x;
        	float t172 = saturate(t170 + 2) * saturate(t171 + 2);
        	float3 t173 = _t7.SampleLevel(sampler_t7, float2(t53.w, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t174 = _t7.SampleLevel(sampler_t7, float2(t53.x, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t175 = _t7.SampleLevel(sampler_t7, float2(t53.y, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t176 = _t7.SampleLevel(sampler_t7, float2(t53.z, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t177 = t172 * (t174 * t90.xyz * t58.x + t58.y * (t175 * t93.xyz) + t176 * t96.xyz * t58.z + t173 * t99.xyz * t58.w);
        	float3 t178 = t172 * float3(t169, sqrt(1 - min(dot(t169, t169), 1)));
        	float2 t179 = float2(dot(float4(t129.z, t58.y, t143.z, t156.z), float4(t58.x, t130.z, t58.zw)), dot(float4(t129.w, t58.y, t143.w, t156.w), float4(t58.x, t130.w, t58.zw)));
        	float4 t180;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t181 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord.x + i.texcoord.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord.z + _pad_cb4[4].xyz : i.texcoord) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t182 = max(0.25 * t181.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t180 = _t2.Sample(sampler_t2, float3(t182, t181.yz));
        	} else {
        		t180 = 1;
        	}
        	float t183 = saturate(dot(_pad_cb2[46], t180));
        	float t184 = t178.x * i.texcoord2.z - t55.z * t178.y + t178.z * i.texcoord1.z;
        	float t185 = t178.x * i.texcoord2.y - t55.y * t178.y + t178.z * i.texcoord1.y;
        	float t186 = t178.x * i.texcoord2.x - t55.x * t178.y + t178.z * i.texcoord1.x;
        	t55.x = normalize(float3(t186, t185, t184)).x;
        	t55.y = normalize(float3(t186, t185, t184)).y;
        	t55.z = normalize(float3(t186, t185, t184)).z;
        	float3 t187 = reflect(-t56, t55);
        	t180.xyz = t183 * _pad_cb0[2].xyz;
        	float t188 = 1 - t179.x;
        	float3 t189;
        	if (_pad_cb3[2].w > 0) {
        		float3 t190 = normalize(t187);
        		float3 t191 = t190 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord) / t190 : (_pad_cb3[1].xyz - i.texcoord) / t190;
        		float t192 = min(t191.z, min(t191.y, t191.x));
        		t189 = i.texcoord - _pad_cb3[2].xyz + t190 * t192;
        	} else {
        		t189 = t187;
        	}
        	float t193 = 6 * ((-0.699999988 * t188 + 1.70000005) * t188);
        	float4 t195 = _t0.SampleLevel(sampler_t0, t189, t193);
        	float3 t196 = t195.xyz;
        	float t194 = pow(_pad_cb3[3].w * (t195.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t197 = t194 * t195.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t198 = normalize(t187);
        			float3 t199 = t198 > 0 ? (_pad_cb3[4].xyz - i.texcoord) / t198 : (_pad_cb3[5].xyz - i.texcoord) / t198;
        			float t200 = min(t199.z, min(t199.y, t199.x));
        			t187 = i.texcoord - _pad_cb3[6].xyz + t198 * t200;
        		}
        		float4 t201 = _t1.SampleLevel(sampler_t1, t187, t193);
        		float t202 = pow(_pad_cb3[7].w * (t201.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t197 = lerp(t201.xyz * t202, t194 * t196, _pad_cb3[1].w);
        	}
        	float t203 = dot(t55, t56);
        	float t204 = 1 - abs(t203);
        	float t205 = t204 * t204;
        	float t206 = t204 * (t205 * t205);
        	float t207 = t206 * (saturate(t179.x + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t208 = saturate(dot(_WorldSpaceLightPos0.xyz, t55));
        	float t209 = 1 - t208;
        	float t210 = t209 * t209;
        	float t211 = max(t188 * t188, 0.00200000009);
        	float t212 = 1 / (t211 * t211 + 1);
        	float3 t213 = t34 * t35 + _WorldSpaceLightPos0.xyz;
        	float3 t214 = t213 * rsqrt(max(dot(t213, t213), 0.00100000005));
        	float t215 = saturate(dot(_WorldSpaceLightPos0.xyz, t214));
        	float t216 = t215 * (2 * t215) * t188 - 0.5;
        	float t217 = t208 * ((t216 * t206 + 1) * (t216 * (t209 * (t210 * t210)) + 1));
        	float t218 = 1 - t215;
        	float t219 = t218 * t218;
        	float t220 = 0.959999979 * (t218 * (t219 * t219)) + 0.0399999991;
        	float t221 = saturate(dot(t55, t214));
        	float t222 = (t221 * (t211 * t211) - t221) * t221 + 1;
        	float t223 = max(t208 * (3.14159274 * (0.318309873 * (t211 * t211) / (t222 * t222 + 0.000000100000001) * (0.5 / (t208 * lerp(t211, 1, abs(t203)) + abs(t203) * lerp(t211, 1, t208) + 0.00000999999975)))), 0);
        	return float4(0.959999979 * t177 * (t217 * t180.xyz) + t220 * (t180.xyz * t223) + t179.y * t197 * t212 * t207, 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend One One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: MicroSplat_Terrain.p0.40.Vertex + MicroSplat_Terrain.p0.100.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_16;
        float4 _uCB2_0;
        float4 _uCB2_46;
        float4 _uCB3_0;
        float4 _uCB3_1;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        float4 _uCB3_7;
        float4 _uCB4_0;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        cbuffer UnityPerDraw : register(b0)
        {
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        TextureCube _t0;
        TextureCube _t1;
        Texture3D _t2;
        Texture2D _t3;
        Texture2DArray<float> _t4;
        Texture2DArray<float> _t5;
        Texture2D _t6;
        Texture2D _t7;
        Texture2D _t8;
        
        struct VS_IN
        {
        	float3 texcoord : TEXCOORD;
        	float4 texccoord3 : TEXCCOORD3;
        };
        Texture2DArray<float> _t2;
        Texture2DArray<float> _t3;
        
        cbuffer UnityPerCamera : register(b1)
        {
        };
        
        cbuffer UnityLighting : register(b2)
        {
        	float4 unity_OcclusionMaskSelector : packoffset(c46);
        };
        
        cbuffer UnityProbeVolume : register(b3)
        {
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texccoord3 : TEXCCOORD3;
        	float3 texcoord8 : TEXCOORD8;
        	float4 texcoord9 : TEXCOORD9;
        };
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t7;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t8;
        SamplerState sampler_t2;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        float4 vert(VS_IN i) : SV_Position
        {
        	float2 t0 = (i.texccoord3.xy * (_pad_cb0[8].zw - 1) + 0.5) * _pad_cb0[8].xy;
        	float3 t1 = _t3.Sample(sampler_t3, (i.texccoord3.xy / _uCB0_16.zw + 0.5) * _uCB0_16.xy).xyz;
        	float3 t2 = 2 * t1 - 1;
        	float4 t3 = _t6.Sample(sampler_t6, t0).wxyz;
        	bool t4 = t3.y >= 0;
        	float3 t5 = t4 ? float3(t3.y, 0, 0) : float3(0, t4 ? float2(t3.y, 0) : float2(0, t4 ? t3.y : 0));
        	bool3 t6 = t3.z >= t5;
        	float t7 = t4 ? 0 : t4 ? t3.y : 0;
        	bool t8 = t3.z >= t7;
        	float4 t9 = _t7.Sample(sampler_t7, t0).wxyz;
        	float4 t10 = float4(t6.z ? float2(t5.z, t3.z) : float2(t8 ? t3.z : t7, t5.z), t3.z >= t5.z, t6.z ? 0 : t8 ? 1 : t4 ? 0.0 : 0.0);
        	float4 t11 = t6.x ? float4(t3.z, 1, t5.xy) : float4(t5.x, t4 ? 0.0 : 0.0, t6.y ? float2(t3.z, t5.y) : float2(t5.y, t10.y));
        	bool3 t12 = t3.w >= t11.xzw;
        	float4 t13 = float4(t6.y ? t5.z : t10.x, t3.z >= t5.y, t6.y ? 0 : t10.zw);
        	float3 t14 = t6.x ? float3(t5.z, 0, 0) : t13.xzy;
        	bool t15 = t3.w >= t14.x;
        	float4 t16 = t12.z ? float4(t11.w, t3.w, 2, t14.y) : float4(t15 ? t3.w : t14.x, t11.w, t14.y, t15 ? 2 : t6.x ? 0 : t13.w);
        	float4 t17 = t12.x ? float4(t3.w, 2, t11.xz) : float4(t11.xy, t12.y ? float2(t3.w, t11.z) : float2(t11.z, t16.y));
        	bool3 t18 = t3.x >= t17.xzw;
        	float4 t19 = t12.y ? float4(t11.w, 2, t14.zy) : float4(t16.x, t14.z, t16.zw);
        	float3 t20 = t12.x ? float3(t11.w, t14.z, t11.y) : t19.xzy;
        	bool t21 = t3.x >= t20.x;
        	float4 t22 = t18.z ? float4(t17.w, t3.x, 3, t20.y) : float4(t21 ? t3.x : t20.x, t17.w, t20.y, t21 ? 3 : t12.x ? t14.y : t19.w);
        	float4 t23 = t18.x ? float4(t3.x, 3, t17.xz) : float4(t17.xy, t18.y ? float2(t3.x, t17.z) : float2(t17.z, t22.y));
        	bool3 t24 = t9.y >= t23.xzw;
        	float4 t25 = t18.y ? float4(t17.w, 3, t20.zy) : float4(t22.x, t20.z, t22.zw);
        	float3 t26 = t18.x ? float3(t17.w, t20.z, t17.y) : t25.xzy;
        	bool t27 = t9.y >= t26.x;
        	float4 t28 = t24.z ? float4(t23.w, t9.y, 4, t26.y) : float4(t27 ? t9.y : t26.x, t23.w, t26.y, t27 ? 4 : t18.x ? t20.y : t25.w);
        	float4 t29 = t24.x ? float4(t9.y, 4, t23.xz) : float4(t23.xy, t24.y ? float2(t9.y, t23.z) : float2(t23.z, t28.y));
        	bool3 t30 = t9.z >= t29.xzw;
        	float4 t31 = t24.y ? float4(t23.w, 4, t26.zy) : float4(t28.x, t26.z, t28.zw);
        	float3 t32 = t24.x ? float3(t23.w, t26.z, t23.y) : t31.xzy;
        	bool t33 = t9.z >= t32.x;
        	float4 t42 = t30.z ? float4(t29.w, t9.z, 5, t32.y) : float4(t33 ? t9.z : t32.x, t29.w, t32.y, t33 ? 5 : t24.x ? t26.y : t31.w);
        	float4 t43 = t30.x ? float4(t9.z, 5, t29.xz) : float4(t29.xy, t30.y ? float2(t9.z, t29.z) : float2(t29.z, t42.y));
        	bool3 t44 = t9.w >= t43.xzw;
        	float4 t45 = t30.y ? float4(t29.w, 5, t32.zy) : float4(t42.x, t32.z, t42.zw);
        	float3 t46 = t30.x ? float3(t29.w, t32.z, t29.y) : t45.xzy;
        	bool t47 = t9.w >= t46.x;
        	float4 t48 = t44.z ? float4(t43.w, t9.w, 6, t46.y) : float4(t47 ? t9.w : t46.x, t43.w, t46.y, t47 ? 6 : t30.x ? t32.y : t45.w);
        	float4 t49 = t44.x ? float4(t9.w, 6, t43.xz) : float4(t43.xy, t44.y ? float2(t9.w, t43.z) : float2(t43.z, t48.y));
        	bool3 t50 = t9.x >= t49.xzw;
        	float t51 = t50.x ? t9.x : t49.x;
        	bool t52 = 0 >= t51;
        	float2 t53 = t52 ? float2(1, 0) : float2(t51, t50.x ? t49.x : t50.y ? t9.x : t49.z);
        	float4 t54 = t44.y ? float4(t43.w, 6, t46.zy) : float4(t48.x, t46.z, t48.zw);
        	float3 t55 = t44.x ? float3(t43.wy, t46.z) : t54.xyz;
        	bool t56 = t9.x >= t55.x;
        	float4 t57 = t50.z ? float4(t9.x, t49.w, 7, t55.z) : float4(t49.w, t56 ? t9.x : t55.x, t55.z, t56 ? 7 : t44.x ? t46.y : t54.w);
        	float2 t58 = float2(1, 0);
        	float3 t34 = _pad_cb1[4].xyz - i.texcoord;
        	float t39 = 1 / length(t34);
        	float t36 = normalize(t2).x;
        	float2 t59 = float2(-t36, 0);
        	float t35 = normalize(t2).y;
        	float t37 = normalize(t2).z;
        	float3 t38 = float3(t35, t59.x, 0) / length(float2(t35, t59.x));
        	float3 t60 = normalize(cross(float3(t36, t35, t37), t38));
        	int t61 = (int)round(_uCB0_11.x);
        	float4 t62 = t50.x ? float4(7, t49.y, t55.yz) : float4(t49.y, t50.y ? float3(7, t55.yz) : float3(t55.y, t57.zw));
        	float2 t63 = i.texccoord3.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float2 t40 = t52 ? 0 : t50.x ? t49.zw : t50.y ? t49.zw : t57.xy;
        	float3 t64 = t34 * t39;
        	float t41 = 1 / length(float4(t53, t40));
        	float4 t65 = float4(t53, t40) * t41;
        	if (t61 == (int)t62.x) {
        		discard;
        	} else {
        		float3 t66 = 1 / max(t65.x + t65.zyy + t40.yyx * t41, 0.00100000005);
        		bool3 t67 = t61 == (int3)t62.yzw && t65.yzw > 0;
        		t65 = t67.x ? float4(t66.x * t65.x, 0, t66.x * t65.zw) : t67.y ? float4(t66.y * t65.xy, 0, t66.y * t65.w) : t67.z ? float4(t66.z * t65.xyz, 0) : t65;
        	}
        	float4 t88 = 0.100000001 * _uCB0_12.xyxy;
        	float3 t89 = pow(abs(float3(t36, t35, t37)), abs(_uCB0_11.z));
        	float t90 = 1 / max(t89.y + t89.x + t89.z, 0.00100000005);
        	float3 t91 = t89 * t90;
        	float2 t69;
        	t69.x = t36 < 0 ? -1.0 : 1.0;
        	float t68 = t35 < 0 ? -1.0 : 1.0;
        	t69.y = t37 < 0 ? 1.0 : -1.0;
        	float t92 = t37 < 0 ? -1.0 : 1.0;
        	float t70 = t68 * (_uCB0_12.z - t88.z * i.texcoord.x);
        	float t85 = ddy(t70);
        	float t87 = ddx(t70);
        	float t71 = t88.w * i.texcoord.z + _uCB0_12.w;
        	float t84 = ddy(t71);
        	float t86 = ddx(t71);
        	float t72 = t69.x * (i.texcoord.z * t88.x + _uCB0_12.z);
        	float t81 = ddy(t72);
        	float t83 = ddx(t72);
        	float t74 = t69.y * (i.texcoord.x * t88.z + _uCB0_12.z);
        	float t77 = ddy(t74);
        	float t79 = ddx(t74);
        	float4 t93 = float4(dot((float4)t87, t65), dot((float4)t86, t65), dot((float4)t85, t65), dot((float4)t84, t65));
        	float t73 = i.texcoord.y * t88.y + _uCB0_12.w;
        	float t80 = ddy(t73);
        	float t82 = ddx(t73);
        	float t75 = i.texcoord.y * t88.w + _uCB0_12.w;
        	float t76 = ddy(t75);
        	float t78 = ddx(t75);
        	float4 t94 = float4(dot((float4)t83, t65), dot((float4)t82, t65), dot((float4)t81, t65), dot((float4)t80, t65));
        	float4 t95 = float4(dot((float4)t79, t65), dot((float4)t78, t65), dot((float4)t77, t65), dot((float4)t76, t65));
        	float4 t96;
        	if (t91.x > 0.00100000005) {
        		t96 = _t4.SampleGrad(sampler_t4, float3(t72, t73, t62.x), t94.xyx, t94.zwz);
        	} else {
        		t96 = 0;
        	}
        	float4 t97;
        	if (t91.y > 0.00100000005) {
        		t97 = _t4.SampleGrad(sampler_t4, float3(t70, t71, t62.x), t93.xyx, t93.zwz);
        	} else {
        		t97 = 0;
        	}
        	float4 t98;
        	if (t91.z > 0.00100000005) {
        		t98 = _t4.SampleGrad(sampler_t4, float3(t74, t75, t62.x), t95.xyx, t95.zwz);
        	} else {
        		t98 = 0;
        	}
        	t96 = float4(dot(float3(t96.x, t91.y, t98.x), float3(t91.x, t97.x, t91.z)), dot(float3(t96.y, t91.y, t98.y), float3(t91.x, t97.y, t91.z)), dot(float3(t96.z, t91.y, t98.z), float3(t91.x, t97.z, t91.z)), dot(float3(t96.w, t91.y, t98.w), float3(t91.x, t97.w, t91.z)));
        	float4 t99;
        	if (t65.y > 0) {
        		if (t91.x > 0.00100000005) {
        			t99 = _t4.SampleGrad(sampler_t4, float3(t72, t73, t62.y), t94.xyx, t94.zwz);
        		} else {
        			t99 = 0;
        		}
        		float4 t100;
        		if (t91.y > 0.00100000005) {
        			t100 = _t4.SampleGrad(sampler_t4, float3(t70, t71, t62.y), t93.xyx, t93.zwz);
        		} else {
        			t100 = 0;
        		}
        		float4 t101;
        		if (t91.z > 0.00100000005) {
        			t101 = _t4.SampleGrad(sampler_t4, float3(t74, t75, t62.y), t95.xyx, t95.zwz);
        		} else {
        			t101 = 0;
        		}
        		t99 = float4(dot(float3(t99.x, t91.y, t101.x), float3(t91.x, t100.x, t91.z)), dot(float3(t99.y, t91.y, t101.y), float3(t91.x, t100.y, t91.z)), dot(float3(t99.z, t91.y, t101.z), float3(t91.x, t100.z, t91.z)), dot(float3(t99.w, t91.y, t101.w), float3(t91.x, t100.w, t91.z)));
        	} else {
        		t99 = 0;
        	}
        	float4 t102;
        	if (t65.z > 0) {
        		if (t91.x > 0.00100000005) {
        			t102 = _t4.SampleGrad(sampler_t4, float3(t72, t73, t62.z), t94.xyx, t94.zwz);
        		} else {
        			t102 = 0;
        		}
        		float4 t103;
        		if (t91.y > 0.00100000005) {
        			t103 = _t4.SampleGrad(sampler_t4, float3(t70, t71, t62.z), t93.xyx, t93.zwz);
        		} else {
        			t103 = 0;
        		}
        		float4 t104;
        		if (t91.z > 0.00100000005) {
        			t104 = _t4.SampleGrad(sampler_t4, float3(t74, t75, t62.z), t95.xyx, t95.zwz);
        		} else {
        			t104 = 0;
        		}
        		t102 = float4(dot(float3(t102.x, t91.y, t104.x), float3(t91.x, t103.x, t91.z)), dot(float3(t102.y, t91.y, t104.y), float3(t91.x, t103.y, t91.z)), dot(float3(t102.z, t91.y, t104.z), float3(t91.x, t103.z, t91.z)), dot(float3(t102.w, t91.y, t104.w), float3(t91.x, t103.w, t91.z)));
        	} else {
        		t102 = 0;
        	}
        	float4 t105;
        	if (t65.w > 0) {
        		if (t91.x > 0.00100000005) {
        			t105 = _t4.SampleGrad(sampler_t4, float3(t72, t73, t62.w), t94.xyx, t94.zwz);
        		} else {
        			t105 = 0;
        		}
        		float4 t106;
        		if (t91.y > 0.00100000005) {
        			t106 = _t4.SampleGrad(sampler_t4, float3(t70, t71, t62.w), t93.xyx, t93.zwz);
        		} else {
        			t106 = 0;
        		}
        		float4 t107;
        		if (t91.z > 0.00100000005) {
        			t107 = _t4.SampleGrad(sampler_t4, float3(t74, t75, t62.w), t95.xyx, t95.zwz);
        		} else {
        			t107 = 0;
        		}
        		t105 = float4(dot(float3(t105.x, t91.y, t107.x), float3(t91.x, t106.x, t91.z)), dot(float3(t105.y, t91.y, t107.y), float3(t91.x, t106.y, t91.z)), dot(float3(t105.z, t91.y, t107.z), float3(t91.x, t106.z, t91.z)), dot(float3(t105.w, t91.y, t107.w), float3(t91.x, t106.w, t91.z)));
        	} else {
        		t105 = 0;
        	}
        	float t108 = max(max(t105.w, 0.00100000005) * t65.w, max(max(max(t102.w, 0.00100000005) * t65.z, max(t99.w, 0.00100000005) * t65.y), max(t96.w, 0.00100000005) * t65.x));
        	float t109 = max(t108 * _pad_cb0[7].x, 0.0000999999975);
        	float t110 = 1 / t109;
        	float t111 = t108 - t109;
        	float4 t112 = saturate(t110 * (max(float4(t96.w, t99.w, t102.w, t105.w), 0.00100000005) * t65 - t111));
        	float t113 = 1 / max(t112.y + t112.x + t112.z + t112.w, 0.00100000005);
        	t65 = t112 * t113;
        	float4 t114;
        	if (t91.x > 0.00100000005) {
        		t114 = _t5.SampleGrad(sampler_t5, float3(t72, t73, t62.x), t94.xyx, t94.zwz).wyxz;
        	} else {
        		t114 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t115;
        	if (t91.y > 0.00100000005) {
        		t115 = _t5.SampleGrad(sampler_t5, float3(t70, t71, t62.x), t93.xyx, t93.zwz).wyxz;
        	} else {
        		t115 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t116;
        	if (t91.z > 0.00100000005) {
        		t116 = _t5.SampleGrad(sampler_t5, float3(t74, t75, t62.x), t95.xyx, t95.zwz).wyxz;
        	} else {
        		t116 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t126 = 2 * t116.xy - 1;
        	float t127 = t69.y * t126.x;
        	float2 t129 = 2 * t114.xy - 1;
        	float t130 = t69.x * t129.x;
        	float2 t132 = 2 * t115.xy - 1;
        	float t125 = t37;
        	float t124 = t35;
        	float t123 = abs(t36) + 1;
        	float t131 = t125 * -t130 + t124 * -t129.y + t123;
        	float t122 = t36;
        	float t121 = t37;
        	float t120 = abs(t35) + 1;
        	float t133 = t122 * (t68 * t132.x) + t121 * -t132.y + t120;
        	float t119 = t36;
        	float t118 = t35;
        	float t117 = abs(t37) + 1;
        	float t128 = t119 * -t127 + t118 * -t126.y + t117;
        	float2 t134 = float2(t69.x * (t131 * t123 / t123 - 1) * t91.x + t91.y * (t133 * t122 / t120 - t68 * t132.x) + (t128 * t119 / t117 - t127) * t91.z, (t131 * t124 / t123 - t129.y) * t91.x + t91.y * (t68 * (t133 * t120 / t120 - 1)) + (t128 * t118 / t117 - t126.y) * t91.z);
        	float4 t135 = float4(t38.x * t134.x + t38.y * t134.y, -t60.x * t134.x - t60.y * t134.y - t60.z * ((t131 * t125 / t123 - t130) * t91.x + t91.y * (t133 * t121 / t120 - t132.y) + t92 * (t128 * t117 / t117 - 1) * t91.z), dot(float3(t114.z, t91.y, t116.z), float3(t91.x, t115.z, t91.z)), dot(float3(t114.w, t91.y, t116.w), float3(t91.x, t115.w, t91.z)));
        	float4 t136;
        	if (t65.y > 0) {
        		float4 t137;
        		if (t91.x > 0.00100000005) {
        			t137 = _t5.SampleGrad(sampler_t5, float3(t72, t73, t62.y), t94.xyx, t94.zwz).wyxz;
        		} else {
        			t137 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t138;
        		if (t91.y > 0.00100000005) {
        			t138 = _t5.SampleGrad(sampler_t5, float3(t70, t71, t62.y), t93.xyx, t93.zwz).wyxz;
        		} else {
        			t138 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t139;
        		if (t91.z > 0.00100000005) {
        			t139 = _t5.SampleGrad(sampler_t5, float3(t74, t75, t62.y), t95.xyx, t95.zwz).wyxz;
        		} else {
        			t139 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t140 = 2 * t139.xy - 1;
        		float t141 = t69.y * t140.x;
        		float t142 = t119 * -t141 + t118 * -t140.y + t117;
        		float2 t143 = 2 * t137.xy - 1;
        		float t144 = t69.x * t143.x;
        		float t145 = t125 * -t144 + t124 * -t143.y + t123;
        		float2 t146 = 2 * t138.xy - 1;
        		float t147 = t122 * (t68 * t146.x) + t121 * -t146.y + t120;
        		float2 t148 = float2(t69.x * (t145 * t123 / t123 - 1) * t91.x + t91.y * (t147 * t122 / t120 - t68 * t146.x) + (t142 * t119 / t117 - t141) * t91.z, (t145 * t124 / t123 - t143.y) * t91.x + t91.y * (t68 * (t147 * t120 / t120 - 1)) + (t142 * t118 / t117 - t140.y) * t91.z);
        		t136 = float4(t38.x * t148.x + t38.y * t148.y, -t60.x * t148.x - t60.y * t148.y - t60.z * ((t145 * t125 / t123 - t144) * t91.x + t91.y * (t147 * t121 / t120 - t146.y) + t92 * (t142 * t117 / t117 - 1) * t91.z), dot(float3(t137.z, t91.y, t139.z), float3(t91.x, t138.z, t91.z)), dot(float3(t137.w, t91.y, t139.w), float3(t91.x, t138.w, t91.z)));
        	} else {
        		t136 = float4(0, 0, 0, 1);
        	}
        	float4 t149;
        	if (t65.z > 0) {
        		float4 t150;
        		if (t91.x > 0.00100000005) {
        			t150 = _t5.SampleGrad(sampler_t5, float3(t72, t73, t62.z), t94.xyx, t94.zwz).wyxz;
        		} else {
        			t150 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t151;
        		if (t91.y > 0.00100000005) {
        			t151 = _t5.SampleGrad(sampler_t5, float3(t70, t71, t62.z), t93.xyx, t93.zwz).wyxz;
        		} else {
        			t151 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t152;
        		if (t91.z > 0.00100000005) {
        			t152 = _t5.SampleGrad(sampler_t5, float3(t74, t75, t62.z), t95.xyx, t95.zwz).wyxz;
        		} else {
        			t152 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t153 = 2 * t152.xy - 1;
        		float t154 = t69.y * t153.x;
        		float t155 = t119 * -t154 + t118 * -t153.y + t117;
        		float2 t156 = 2 * t150.xy - 1;
        		float t157 = t69.x * t156.x;
        		float t158 = t125 * -t157 + t124 * -t156.y + t123;
        		float2 t159 = 2 * t151.xy - 1;
        		float t160 = t122 * (t68 * t159.x) + t121 * -t159.y + t120;
        		float2 t161 = float2(t69.x * (t158 * t123 / t123 - 1) * t91.x + t91.y * (t160 * t122 / t120 - t68 * t159.x) + (t155 * t119 / t117 - t154) * t91.z, (t158 * t124 / t123 - t156.y) * t91.x + t91.y * (t68 * (t160 * t120 / t120 - 1)) + (t155 * t118 / t117 - t153.y) * t91.z);
        		t149 = float4(t38.x * t161.x + t38.y * t161.y, -t60.x * t161.x - t60.y * t161.y - t60.z * ((t158 * t125 / t123 - t157) * t91.x + t91.y * (t160 * t121 / t120 - t159.y) + t92 * (t155 * t117 / t117 - 1) * t91.z), dot(float3(t150.z, t91.y, t152.z), float3(t91.x, t151.z, t91.z)), dot(float3(t150.w, t91.y, t152.w), float3(t91.x, t151.w, t91.z)));
        	} else {
        		t149 = float4(0, 0, 0, 1);
        	}
        	float4 t162;
        	if (t65.w > 0) {
        		float4 t163;
        		if (t91.x > 0.00100000005) {
        			t163 = _t5.SampleGrad(sampler_t5, float3(t72, t73, t62.w), t94.xyx, t94.zwz).wyxz;
        		} else {
        			t163 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t164;
        		if (t91.y > 0.00100000005) {
        			t164 = _t5.SampleGrad(sampler_t5, float3(t70, t71, t62.w), t93.xyx, t93.zwz).wyxz;
        		} else {
        			t164 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t165;
        		if (t91.z > 0.00100000005) {
        			t165 = _t5.SampleGrad(sampler_t5, float3(t74, t75, t62.w), t95.xyx, t95.zwz).wyxz;
        		} else {
        			t165 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t166 = 2 * t165.xy - 1;
        		float t167 = t69.y * t166.x;
        		float t168 = t119 * -t167 + t118 * -t166.y + t117;
        		float2 t169 = 2 * t163.xy - 1;
        		float t170 = t69.x * t169.x;
        		float t171 = t125 * -t170 + t124 * -t169.y + t123;
        		float2 t172 = 2 * t164.xy - 1;
        		float t173 = t122 * (t68 * t172.x) + t121 * -t172.y + t120;
        		float2 t174 = float2(t69.x * (t171 * t123 / t123 - 1) * t91.x + t91.y * (t173 * t122 / t120 - t68 * t172.x) + (t168 * t119 / t117 - t167) * t91.z, (t171 * t124 / t123 - t169.y) * t91.x + t91.y * (t68 * (t173 * t120 / t120 - 1)) + (t168 * t118 / t117 - t166.y) * t91.z);
        		t162 = float4(t38.x * t174.x + t38.y * t174.y, -t60.x * t174.x - t60.y * t174.y - t60.z * ((t171 * t125 / t123 - t170) * t91.x + t91.y * (t173 * t121 / t120 - t172.y) + t92 * (t168 * t117 / t117 - 1) * t91.z), dot(float3(t163.z, t91.y, t165.z), float3(t91.x, t164.z, t91.z)), dot(float3(t163.w, t91.y, t165.w), float3(t91.x, t164.w, t91.z)));
        	} else {
        		t162 = float4(0, 0, 0, 1);
        	}
        	float2 t175 = float2(dot(float4(t135.x, t65.y, t149.x, t162.x), float4(t65.x, t136.x, t65.zw)), dot(float4(t135.y, t65.y, t149.y, t162.y), float4(t65.x, t136.y, t65.zw)));
        	float t176 = _t4.SampleLevel(sampler_t4, float3(t63, t62.x), 11).x;
        	float t177 = _t5.SampleLevel(sampler_t5, float3(t63, t62.x), 11).x;
        	float t178 = saturate(t176 + 2) * saturate(t177 + 2);
        	float3 t179 = _t8.SampleLevel(sampler_t8, float2(t62.w, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t180 = _t8.SampleLevel(sampler_t8, float2(t62.x, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t181 = _t8.SampleLevel(sampler_t8, float2(t62.y, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t182 = _t8.SampleLevel(sampler_t8, float2(t62.z, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t183 = t178 * (t180 * t96.xyz * t65.x + t65.y * (t181 * t99.xyz) + t182 * t102.xyz * t65.z + t179 * t105.xyz * t65.w);
        	float3 t184 = t178 * float3(t175, sqrt(1 - min(dot(t175, t175), 1)));
        	float2 t185 = float2(dot(float4(t135.z, t65.y, t149.z, t162.z), float4(t65.x, t136.z, t65.zw)), dot(float4(t135.w, t65.y, t149.w, t162.w), float4(t65.x, t136.w, t65.zw)));
        	float4 t186;
        	if (_uCB4_0.x == 1) {
        		float3 t187 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord.x + i.texcoord.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord.z + _uCB4_4.xyz : i.texcoord) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t188 = max(0.25 * t187.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		t186 = _t2.Sample(sampler_t2, float3(t188, t187.yz));
        	} else {
        		t186 = 1;
        	}
        	float t189 = saturate(dot(_uCB2_46, t186));
        	float t191 = t184.x * t38.z - t60.z * t184.y + t184.z * t37;
        	float t192 = t184.x * t38.y - t60.y * t184.y + t184.z * t35;
        	float t193 = t184.x * t38.x - t60.x * t184.y + t184.z * t36;
        	float t190 = 1 - t185.x;
        	t36 = normalize(float3(t193, t192, t191)).x;
        	t35 = normalize(float3(t193, t192, t191)).y;
        	t37 = normalize(float3(t193, t192, t191)).z;
        	float3 t194 = reflect(-t64, float3(t36, t35, t37));
        	float3 t195 = t189 * unity_ObjectToWorld[2].xyz;
        	float3 t196;
        	if (_uCB3_2.w > 0) {
        		float3 t197 = normalize(t194);
        		float3 t198 = t197 > 0 ? (_uCB3_0.xyz - i.texcoord) / t197 : (_uCB3_1.xyz - i.texcoord) / t197;
        		float t199 = min(t198.z, min(t198.y, t198.x));
        		t196 = i.texcoord - _uCB3_2.xyz + t197 * t199;
        	} else {
        		t196 = t194;
        	}
        	float t200 = 6 * ((-0.699999988 * t190 + 1.70000005) * t190);
        	float4 t202 = _t0.SampleLevel(sampler_t0, t196, t200);
        	float3 t203 = t202.xyz;
        	float t201 = pow(_uCB3_3.w * (t202.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t204 = t201 * t202.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t205 = normalize(t194);
        			float3 t206 = t205 > 0 ? (_uCB3_4.xyz - i.texcoord) / t205 : (_uCB3_5.xyz - i.texcoord) / t205;
        			float t207 = min(t206.z, min(t206.y, t206.x));
        			t194 = i.texcoord - _uCB3_6.xyz + t205 * t207;
        		}
        		float4 t208 = _t1.SampleLevel(sampler_t1, t194, t200);
        		float t209 = pow(_uCB3_7.w * (t208.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t204 = lerp(t208.xyz * t209, t201 * t203, _uCB3_1.w);
        	}
        	float t210 = t36 * t64.x + t35 * t64.y + t37 * t64.z;
        	float t211 = 1 - abs(t210);
        	float t212 = t211 * t211;
        	float t213 = t211 * (t212 * t212);
        	float t214 = t213 * (saturate(t185.x + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t215 = saturate(t36 * _uCB2_0.x + t35 * _uCB2_0.y + t37 * _uCB2_0.z);
        	float t216 = 1 - t215;
        	float t217 = t216 * t216;
        	float t218 = max(t190 * t190, 0.00200000009);
        	float t219 = 1 / (t218 * t218 + 1);
        	float3 t220 = t34 * t39 + _uCB2_0.xyz;
        	float3 t221 = t220 * rsqrt(max(dot(t220, t220), 0.00100000005));
        	float t222 = saturate(dot(_uCB2_0.xyz, t221));
        	float t223 = t222 * t222;
        	float t224 = dot((float2)t223, (float2)t190) - 0.5;
        	float t225 = t215 * ((t224 * t213 + 1) * (t224 * (t216 * (t217 * t217)) + 1));
        	float t226 = 1 - t222;
        	float t227 = t226 * t226;
        	float t228 = 0.959999979 * (t226 * (t227 * t227)) + 0.0399999991;
        	float t229 = saturate(t36 * t221.x + t35 * t221.y + t37 * t221.z);
        	float t230 = (t229 * (t218 * t218) - t229) * t229 + 1;
        	float t231 = max(t215 * (3.14159274 * (0.5 / (t215 * lerp(t218, 1, abs(t210)) + abs(t210) * lerp(t218, 1, t215) + 0.00000999999975) * (0.318309873 * (t218 * t218) / (t230 * t230 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t183 * (t225 * t195) + t228 * (t195 * t231) + t185.y * t204 * t219 * t214, 1);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = (i.texccoord3.xy * (_pad_cb0[12].zw - 1) + 0.5) * _pad_cb0[12].xy;
        	float4 t1 = _t4.Sample(sampler_t4, t0).wxyz;
        	bool t2 = t1.y >= 0;
        	float3 t3 = t2 ? float3(t1.y, 0, 0) : float3(0, t2 ? float2(t1.y, 0) : float2(0, t2 ? t1.y : 0));
        	bool3 t4 = t1.z >= t3;
        	float t5 = t2 ? 0 : t2 ? t1.y : 0;
        	bool t6 = t1.z >= t5;
        	float4 t7 = _t5.Sample(sampler_t5, t0).wxyz;
        	float4 t8 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z), t1.z >= t3.z, t4.z ? 0 : t6 ? 1 : t2 ? 0.0 : 0.0);
        	float4 t9 = t4.x ? float4(t1.z, 1, t3.xy) : float4(t3.x, t2 ? 0.0 : 0.0, t4.y ? float2(t1.z, t3.y) : float2(t3.y, t8.y));
        	bool3 t10 = t1.w >= t9.xzw;
        	float4 t11 = float4(t4.y ? t3.z : t8.x, t1.z >= t3.y, t4.y ? 0 : t8.zw);
        	float3 t12 = t4.x ? float3(t3.z, 0, 0) : t11.xzy;
        	bool t13 = t1.w >= t12.x;
        	float4 t14 = t10.z ? float4(t9.w, t1.w, 2, t12.y) : float4(t13 ? t1.w : t12.x, t9.w, t12.y, t13 ? 2 : t4.x ? 0 : t11.w);
        	float4 t15 = t10.x ? float4(t1.w, 2, t9.xz) : float4(t9.xy, t10.y ? float2(t1.w, t9.z) : float2(t9.z, t14.y));
        	bool3 t16 = t1.x >= t15.xzw;
        	float4 t17 = t10.y ? float4(t9.w, 2, t12.zy) : float4(t14.x, t12.z, t14.zw);
        	float3 t18 = t10.x ? float3(t9.w, t12.z, t9.y) : t17.xzy;
        	bool t19 = t1.x >= t18.x;
        	float4 t20 = t16.z ? float4(t15.w, t1.x, 3, t18.y) : float4(t19 ? t1.x : t18.x, t15.w, t18.y, t19 ? 3 : t10.x ? t12.y : t17.w);
        	float4 t21 = t16.x ? float4(t1.x, 3, t15.xz) : float4(t15.xy, t16.y ? float2(t1.x, t15.z) : float2(t15.z, t20.y));
        	bool3 t22 = t7.y >= t21.xzw;
        	float4 t23 = t16.y ? float4(t15.w, 3, t18.zy) : float4(t20.x, t18.z, t20.zw);
        	float3 t24 = t16.x ? float3(t15.w, t18.z, t15.y) : t23.xzy;
        	bool t25 = t7.y >= t24.x;
        	float4 t26 = t22.z ? float4(t21.w, t7.y, 4, t24.y) : float4(t25 ? t7.y : t24.x, t21.w, t24.y, t25 ? 4 : t16.x ? t18.y : t23.w);
        	float4 t27 = t22.x ? float4(t7.y, 4, t21.xz) : float4(t21.xy, t22.y ? float2(t7.y, t21.z) : float2(t21.z, t26.y));
        	bool3 t28 = t7.z >= t27.xzw;
        	float4 t29 = t22.y ? float4(t21.w, 4, t24.zy) : float4(t26.x, t24.z, t26.zw);
        	float3 t30 = t22.x ? float3(t21.w, t24.z, t21.y) : t29.xzy;
        	bool t31 = t7.z >= t30.x;
        	float4 t32 = t28.z ? float4(t27.w, t7.z, 5, t30.y) : float4(t31 ? t7.z : t30.x, t27.w, t30.y, t31 ? 5 : t22.x ? t24.y : t29.w);
        	float4 t35 = t28.x ? float4(t7.z, 5, t27.xz) : float4(t27.xy, t28.y ? float2(t7.z, t27.z) : float2(t27.z, t32.y));
        	bool3 t36 = t7.w >= t35.xzw;
        	float4 t37 = t28.y ? float4(t27.w, 5, t30.zy) : float4(t32.x, t30.z, t32.zw);
        	float3 t38 = t28.x ? float3(t27.w, t30.z, t27.y) : t37.xzy;
        	bool t39 = t7.w >= t38.x;
        	float4 t40 = t36.z ? float4(t35.w, t7.w, 6, t38.y) : float4(t39 ? t7.w : t38.x, t35.w, t38.y, t39 ? 6 : t28.x ? t30.y : t37.w);
        	float4 t41 = t36.x ? float4(t7.w, 6, t35.xz) : float4(t35.xy, t36.y ? float2(t7.w, t35.z) : float2(t35.z, t40.y));
        	bool3 t42 = t7.x >= t41.xzw;
        	float t43 = t42.x ? t7.x : t41.x;
        	bool t44 = 0 >= t43;
        	float2 t45 = t44 ? float2(1, 0) : float2(t43, t42.x ? t41.x : t42.y ? t7.x : t41.z);
        	float4 t46 = t36.y ? float4(t35.w, 6, t38.zy) : float4(t40.x, t38.z, t40.zw);
        	float3 t47 = t36.x ? float3(t35.wy, t38.z) : t46.xyz;
        	bool t48 = t7.x >= t47.x;
        	float4 t49 = t42.z ? float4(t7.x, t41.w, 7, t47.z) : float4(t41.w, t48 ? t7.x : t47.x, t47.z, t48 ? 7 : t36.x ? t38.y : t46.w);
        	float2 t50 = float2(1, 0);
        	float4 t51 = t42.x ? float4(7, t41.y, t47.yz) : float4(t41.y, t42.y ? float3(7, t47.yz) : float3(t47.y, t49.zw));
        	float2 t52 = i.texccoord3.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	int t53 = (int)round(_pad_cb0[15].x);
        	float2 t33 = t44 ? 0 : t42.x ? t41.zw : t42.y ? t41.zw : t49.xy;
        	float3 t54 = cross(i.texcoord2.xyz, i.texcoord1) * i.texcoord2.w;
        	float t34 = 1 / length(float4(t45, t33));
        	float4 t55 = float4(t45, t33) * t34;
        	if (t53 == (int)t51.x) {
        		discard;
        	} else {
        		float3 t56 = 1 / max(t55.x + t55.zyy + t33.yyx * t34, 0.00100000005);
        		bool3 t57 = t53 == (int3)t51.yzw && t55.yzw > 0;
        		t55 = t57.x ? float4(t56.x * t55.x, 0, t56.x * t55.zw) : t57.y ? float4(t56.y * t55.xy, 0, t56.y * t55.w) : t57.z ? float4(t56.z * t55.xyz, 0) : t55;
        	}
        	float3 t66 = normalize(i.texcoord1.xzy);
        	float4 t79 = 0.100000001 * _pad_cb0[16].xyxy;
        	float3 t80 = pow(abs(t66), abs(_pad_cb0[15].z));
        	float t81 = 1 / max(t80.z + t80.x + t80.y, 0.00100000005);
        	float2 t59;
        	t59.x = t66.x < 0 ? -1.0 : 1.0;
        	float t58 = t66.z < 0 ? -1.0 : 1.0;
        	t59.y = t66.y < 0 ? 1.0 : -1.0;
        	float t82 = t66.y < 0 ? -1.0 : 1.0;
        	float3 t83 = t80.xzy * t81;
        	float t60 = t58 * (_pad_cb0[16].z - t79.z * i.texcoord.x);
        	float t76 = ddy(t60);
        	float t78 = ddx(t60);
        	float t61 = t79.w * i.texcoord.z + _pad_cb0[16].w;
        	float t75 = ddy(t61);
        	float t77 = ddx(t61);
        	float t62 = t59.x * (i.texcoord.z * t79.x + _pad_cb0[16].z);
        	float t72 = ddy(t62);
        	float t74 = ddx(t62);
        	float t64 = t59.y * (i.texcoord.x * t79.z + _pad_cb0[16].z);
        	float t68 = ddy(t64);
        	float t70 = ddx(t64);
        	float4 t84 = float4(dot((float4)t78, t55), dot((float4)t77, t55), dot((float4)t76, t55), dot((float4)t75, t55));
        	float t63 = i.texcoord.y * t79.y + _pad_cb0[16].w;
        	float t71 = ddy(t63);
        	float t73 = ddx(t63);
        	float t65 = i.texcoord.y * t79.w + _pad_cb0[16].w;
        	float t67 = ddy(t65);
        	float t69 = ddx(t65);
        	float4 t85 = float4(dot((float4)t74, t55), dot((float4)t73, t55), dot((float4)t72, t55), dot((float4)t71, t55));
        	float4 t86 = float4(dot((float4)t70, t55), dot((float4)t69, t55), dot((float4)t68, t55), dot((float4)t67, t55));
        	float4 t87;
        	if (t83.x > 0.00100000005) {
        		t87 = _t2.SampleGrad(sampler_t2, float3(t62, t63, t51.x), t85.xyx, t85.zwz);
        	} else {
        		t87 = 0;
        	}
        	float4 t88;
        	if (t83.y > 0.00100000005) {
        		t88 = _t2.SampleGrad(sampler_t2, float3(t60, t61, t51.x), t84.xyx, t84.zwz);
        	} else {
        		t88 = 0;
        	}
        	float4 t89;
        	if (t83.z > 0.00100000005) {
        		t89 = _t2.SampleGrad(sampler_t2, float3(t64, t65, t51.x), t86.xyx, t86.zwz);
        	} else {
        		t89 = 0;
        	}
        	t87 = float4(dot(float3(t87.x, t83.y, t89.x), float3(t83.x, t88.x, t83.z)), dot(float3(t87.y, t83.y, t89.y), float3(t83.x, t88.y, t83.z)), dot(float3(t87.z, t83.y, t89.z), float3(t83.x, t88.z, t83.z)), dot(float3(t87.w, t83.y, t89.w), float3(t83.x, t88.w, t83.z)));
        	float4 t90;
        	if (t55.y > 0) {
        		if (t83.x > 0.00100000005) {
        			t90 = _t2.SampleGrad(sampler_t2, float3(t62, t63, t51.y), t85.xyx, t85.zwz);
        		} else {
        			t90 = 0;
        		}
        		float4 t91;
        		if (t83.y > 0.00100000005) {
        			t91 = _t2.SampleGrad(sampler_t2, float3(t60, t61, t51.y), t84.xyx, t84.zwz);
        		} else {
        			t91 = 0;
        		}
        		float4 t92;
        		if (t83.z > 0.00100000005) {
        			t92 = _t2.SampleGrad(sampler_t2, float3(t64, t65, t51.y), t86.xyx, t86.zwz);
        		} else {
        			t92 = 0;
        		}
        		t90 = float4(dot(float3(t90.x, t83.y, t92.x), float3(t83.x, t91.x, t83.z)), dot(float3(t90.y, t83.y, t92.y), float3(t83.x, t91.y, t83.z)), dot(float3(t90.z, t83.y, t92.z), float3(t83.x, t91.z, t83.z)), dot(float3(t90.w, t83.y, t92.w), float3(t83.x, t91.w, t83.z)));
        	} else {
        		t90 = 0;
        	}
        	float4 t93;
        	if (t55.z > 0) {
        		if (t83.x > 0.00100000005) {
        			t93 = _t2.SampleGrad(sampler_t2, float3(t62, t63, t51.z), t85.xyx, t85.zwz);
        		} else {
        			t93 = 0;
        		}
        		float4 t94;
        		if (t83.y > 0.00100000005) {
        			t94 = _t2.SampleGrad(sampler_t2, float3(t60, t61, t51.z), t84.xyx, t84.zwz);
        		} else {
        			t94 = 0;
        		}
        		float4 t95;
        		if (t83.z > 0.00100000005) {
        			t95 = _t2.SampleGrad(sampler_t2, float3(t64, t65, t51.z), t86.xyx, t86.zwz);
        		} else {
        			t95 = 0;
        		}
        		t93 = float4(dot(float3(t93.x, t83.y, t95.x), float3(t83.x, t94.x, t83.z)), dot(float3(t93.y, t83.y, t95.y), float3(t83.x, t94.y, t83.z)), dot(float3(t93.z, t83.y, t95.z), float3(t83.x, t94.z, t83.z)), dot(float3(t93.w, t83.y, t95.w), float3(t83.x, t94.w, t83.z)));
        	} else {
        		t93 = 0;
        	}
        	float4 t96;
        	if (t55.w > 0) {
        		if (t83.x > 0.00100000005) {
        			t96 = _t2.SampleGrad(sampler_t2, float3(t62, t63, t51.w), t85.xyx, t85.zwz);
        		} else {
        			t96 = 0;
        		}
        		float4 t97;
        		if (t83.y > 0.00100000005) {
        			t97 = _t2.SampleGrad(sampler_t2, float3(t60, t61, t51.w), t84.xyx, t84.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t83.z > 0.00100000005) {
        			t98 = _t2.SampleGrad(sampler_t2, float3(t64, t65, t51.w), t86.xyx, t86.zwz);
        		} else {
        			t98 = 0;
        		}
        		t96 = float4(dot(float3(t96.x, t83.y, t98.x), float3(t83.x, t97.x, t83.z)), dot(float3(t96.y, t83.y, t98.y), float3(t83.x, t97.y, t83.z)), dot(float3(t96.z, t83.y, t98.z), float3(t83.x, t97.z, t83.z)), dot(float3(t96.w, t83.y, t98.w), float3(t83.x, t97.w, t83.z)));
        	} else {
        		t96 = 0;
        	}
        	float t99 = max(max(t96.w, 0.00100000005) * t55.w, max(max(max(t93.w, 0.00100000005) * t55.z, max(t90.w, 0.00100000005) * t55.y), max(t87.w, 0.00100000005) * t55.x));
        	float t100 = max(t99 * _pad_cb0[11].x, 0.0000999999975);
        	float t101 = 1 / t100;
        	float t102 = t99 - t100;
        	float4 t103 = saturate(t101 * (max(float4(t87.w, t90.w, t93.w, t96.w), 0.00100000005) * t55 - t102));
        	float t104 = 1 / max(t103.y + t103.x + t103.z + t103.w, 0.00100000005);
        	t55 = t103 * t104;
        	float3 t105;
        	if (t83.x > 0.00100000005) {
        		t105 = _t3.SampleGrad(sampler_t3, float3(t62, t63, t51.x), t85.xyx, t85.zwz).wyx;
        	} else {
        		t105 = float3(0.5, 0.5, 0);
        	}
        	float3 t106;
        	if (t83.y > 0.00100000005) {
        		t106 = _t3.SampleGrad(sampler_t3, float3(t60, t61, t51.x), t84.xyx, t84.zwz).wyx;
        	} else {
        		t106 = float3(0.5, 0.5, 0);
        	}
        	float3 t107;
        	if (t83.z > 0.00100000005) {
        		t107 = _t3.SampleGrad(sampler_t3, float3(t64, t65, t51.x), t86.xyx, t86.zwz).wyx;
        	} else {
        		t107 = float3(0.5, 0.5, 0);
        	}
        	float2 t117 = 2 * t105.xy - 1;
        	float t118 = t59.x * t117.x;
        	float2 t120 = 2 * t107.xy - 1;
        	float t121 = t59.y * t120.x;
        	float2 t123 = 2 * t106.xy - 1;
        	float t116 = i.texcoord1.z;
        	float t115 = i.texcoord1.y;
        	float t114 = abs(i.texcoord1.x) + 1;
        	float t119 = t116 * -t118 + t115 * -t117.y + t114;
        	float t113 = i.texcoord1.x;
        	float t112 = i.texcoord1.z;
        	float t111 = abs(i.texcoord1.y) + 1;
        	float t124 = t113 * (t58 * t123.x) + t112 * -t123.y + t111;
        	float t110 = i.texcoord1.x;
        	float t109 = i.texcoord1.y;
        	float t108 = abs(i.texcoord1.z) + 1;
        	float t122 = t110 * -t121 + t109 * -t120.y + t108;
        	float3 t125 = float3(t59.x * (t119 * t114 / t114 - 1) * t83.x + t83.y * (t124 * t113 / t111 - t58 * t123.x) + (t122 * t110 / t108 - t121) * t83.z, (t119 * t115 / t114 - t117.y) * t83.x + t83.y * (t58 * (t124 * t111 / t111 - 1)) + (t122 * t109 / t108 - t120.y) * t83.z, (t119 * t116 / t114 - t118) * t83.x + t83.y * (t124 * t112 / t111 - t123.y) + t82 * (t122 * t108 / t108 - 1) * t83.z);
        	float3 t126 = float3(i.texcoord2.x * t125.x + i.texcoord2.y * t125.y + i.texcoord2.z * t125.z, -t54.x * t125.x - t54.y * t125.y - t54.z * t125.z, dot(float3(t105.z, t83.y, t107.z), float3(t83.x, t106.z, t83.z)));
        	float3 t127;
        	if (t55.y > 0) {
        		float3 t128;
        		if (t83.x > 0.00100000005) {
        			t128 = _t3.SampleGrad(sampler_t3, float3(t62, t63, t51.y), t85.xyx, t85.zwz).wyx;
        		} else {
        			t128 = float3(0.5, 0.5, 0);
        		}
        		float3 t129;
        		if (t83.y > 0.00100000005) {
        			t129 = _t3.SampleGrad(sampler_t3, float3(t60, t61, t51.y), t84.xyx, t84.zwz).wyx;
        		} else {
        			t129 = float3(0.5, 0.5, 0);
        		}
        		float3 t130;
        		if (t83.z > 0.00100000005) {
        			t130 = _t3.SampleGrad(sampler_t3, float3(t64, t65, t51.y), t86.xyx, t86.zwz).wyx;
        		} else {
        			t130 = float3(0.5, 0.5, 0);
        		}
        		float2 t131 = 2 * t128.xy - 1;
        		float t132 = t59.x * t131.x;
        		float t133 = t116 * -t132 + t115 * -t131.y + t114;
        		float2 t134 = 2 * t130.xy - 1;
        		float t135 = t59.y * t134.x;
        		float t136 = t110 * -t135 + t109 * -t134.y + t108;
        		float2 t137 = 2 * t129.xy - 1;
        		float t138 = t113 * (t58 * t137.x) + t112 * -t137.y + t111;
        		float3 t139 = float3(t59.x * (t133 * t114 / t114 - 1) * t83.x + t83.y * (t138 * t113 / t111 - t58 * t137.x) + (t136 * t110 / t108 - t135) * t83.z, (t133 * t115 / t114 - t131.y) * t83.x + t83.y * (t58 * (t138 * t111 / t111 - 1)) + (t136 * t109 / t108 - t134.y) * t83.z, (t133 * t116 / t114 - t132) * t83.x + t83.y * (t138 * t112 / t111 - t137.y) + t82 * (t136 * t108 / t108 - 1) * t83.z);
        		t127 = float3(i.texcoord2.x * t139.x + i.texcoord2.y * t139.y + i.texcoord2.z * t139.z, -t54.x * t139.x - t54.y * t139.y - t54.z * t139.z, dot(float3(t128.z, t83.y, t130.z), float3(t83.x, t129.z, t83.z)));
        	} else {
        		t127 = 0;
        	}
        	float3 t140;
        	if (t55.z > 0) {
        		float3 t141;
        		if (t83.x > 0.00100000005) {
        			t141 = _t3.SampleGrad(sampler_t3, float3(t62, t63, t51.z), t85.xyx, t85.zwz).wyx;
        		} else {
        			t141 = float3(0.5, 0.5, 0);
        		}
        		float3 t142;
        		if (t83.y > 0.00100000005) {
        			t142 = _t3.SampleGrad(sampler_t3, float3(t60, t61, t51.z), t84.xyx, t84.zwz).wyx;
        		} else {
        			t142 = float3(0.5, 0.5, 0);
        		}
        		float3 t143;
        		if (t83.z > 0.00100000005) {
        			t143 = _t3.SampleGrad(sampler_t3, float3(t64, t65, t51.z), t86.xyx, t86.zwz).wyx;
        		} else {
        			t143 = float3(0.5, 0.5, 0);
        		}
        		float2 t144 = 2 * t141.xy - 1;
        		float t145 = t59.x * t144.x;
        		float t146 = t116 * -t145 + t115 * -t144.y + t114;
        		float2 t147 = 2 * t143.xy - 1;
        		float t148 = t59.y * t147.x;
        		float t149 = t110 * -t148 + t109 * -t147.y + t108;
        		float2 t150 = 2 * t142.xy - 1;
        		float t151 = t113 * (t58 * t150.x) + t112 * -t150.y + t111;
        		float3 t152 = float3(t59.x * (t146 * t114 / t114 - 1) * t83.x + t83.y * (t151 * t113 / t111 - t58 * t150.x) + (t149 * t110 / t108 - t148) * t83.z, (t146 * t115 / t114 - t144.y) * t83.x + t83.y * (t58 * (t151 * t111 / t111 - 1)) + (t149 * t109 / t108 - t147.y) * t83.z, (t146 * t116 / t114 - t145) * t83.x + t83.y * (t151 * t112 / t111 - t150.y) + t82 * (t149 * t108 / t108 - 1) * t83.z);
        		t140 = float3(i.texcoord2.x * t152.x + i.texcoord2.y * t152.y + i.texcoord2.z * t152.z, -t54.x * t152.x - t54.y * t152.y - t54.z * t152.z, dot(float3(t141.z, t83.y, t143.z), float3(t83.x, t142.z, t83.z)));
        	} else {
        		t140 = 0;
        	}
        	float3 t153;
        	if (t55.w > 0) {
        		float3 t154;
        		if (t83.x > 0.00100000005) {
        			t154 = _t3.SampleGrad(sampler_t3, float3(t62, t63, t51.w), t85.xyx, t85.zwz).wyx;
        		} else {
        			t154 = float3(0.5, 0.5, 0);
        		}
        		float3 t155;
        		if (t83.y > 0.00100000005) {
        			t155 = _t3.SampleGrad(sampler_t3, float3(t60, t61, t51.w), t84.xyx, t84.zwz).wyx;
        		} else {
        			t155 = float3(0.5, 0.5, 0);
        		}
        		float3 t156;
        		if (t83.z > 0.00100000005) {
        			t156 = _t3.SampleGrad(sampler_t3, float3(t64, t65, t51.w), t86.xyx, t86.zwz).wyx;
        		} else {
        			t156 = float3(0.5, 0.5, 0);
        		}
        		float2 t157 = 2 * t154.xy - 1;
        		float t158 = t59.x * t157.x;
        		float t159 = t116 * -t158 + t115 * -t157.y + t114;
        		float2 t160 = 2 * t156.xy - 1;
        		float t161 = t59.y * t160.x;
        		float t162 = t110 * -t161 + t109 * -t160.y + t108;
        		float2 t163 = 2 * t155.xy - 1;
        		float t164 = t113 * (t58 * t163.x) + t112 * -t163.y + t111;
        		float3 t165 = float3(t59.x * (t159 * t114 / t114 - 1) * t83.x + t83.y * (t164 * t113 / t111 - t58 * t163.x) + (t162 * t110 / t108 - t161) * t83.z, (t159 * t115 / t114 - t157.y) * t83.x + t83.y * (t58 * (t164 * t111 / t111 - 1)) + (t162 * t109 / t108 - t160.y) * t83.z, (t159 * t116 / t114 - t158) * t83.x + t83.y * (t164 * t112 / t111 - t163.y) + t82 * (t162 * t108 / t108 - 1) * t83.z);
        		t153 = float3(i.texcoord2.x * t165.x + i.texcoord2.y * t165.y + i.texcoord2.z * t165.z, -t54.x * t165.x - t54.y * t165.y - t54.z * t165.z, dot(float3(t154.z, t83.y, t156.z), float3(t83.x, t155.z, t83.z)));
        	} else {
        		t153 = 0;
        	}
        	float2 t168 = float2(dot(float4(t126.x, t55.y, t140.x, t153.x), float4(t55.x, t127.x, t55.zw)), dot(float4(t126.y, t55.y, t140.y, t153.y), float4(t55.x, t127.y, t55.zw)));
        	float t169 = _t2.SampleLevel(sampler_t2, float3(t52, t51.x), 11).x;
        	float t170 = _t3.SampleLevel(sampler_t3, float3(t52, t51.x), 11).x;
        	float t171 = saturate(t169 + 2) * saturate(t170 + 2);
        	float3 t172 = t171 * float3(t168, sqrt(1 - min(dot(t168, t168), 1)));
        	float3 t173 = _t6.SampleLevel(sampler_t6, float2(t51.w, 1.5) * _pad_cb0[14].xy, 0).xyz;
        	float3 t174 = _t6.SampleLevel(sampler_t6, float2(t51.x, 1.5) * _pad_cb0[14].xy, 0).xyz;
        	float3 t175 = _t6.SampleLevel(sampler_t6, float2(t51.y, 1.5) * _pad_cb0[14].xy, 0).xyz;
        	float3 t176 = _t6.SampleLevel(sampler_t6, float2(t51.z, 1.5) * _pad_cb0[14].xy, 0).xyz;
        	float3 t177 = _pad_cb0[4].xyz * i.texcoord.x + i.texcoord.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord.z;
        	float3 t178 = t171 * (t174 * t87.xyz * t55.x + t55.y * (t175 * t90.xyz) + t176 * t93.xyz * t55.z + t173 * t96.xyz * t55.w);
        	float4 t179 = float4(t177.xy + _pad_cb0[7].xy, dot(float4(t126.z, t55.y, t140.z, t153.z), float4(t55.x, t127.z, t55.zw)), t177.z + _pad_cb0[7].z);
        	float3 t166 = _WorldSpaceLightPos0.xyz - i.texcoord;
        	float t180 = t172.x * i.texcoord2.z - t54.z * t172.y + t172.z * i.texcoord1.z;
        	float t181 = t172.x * i.texcoord2.y - t54.y * t172.y + t172.z * i.texcoord1.y;
        	float t182 = t172.x * i.texcoord2.x - t54.x * t172.y + t172.z * i.texcoord1.x;
        	float t167 = 1 / length(t166);
        	t54.x = normalize(float3(t182, t181, t180)).x;
        	t54.y = normalize(float3(t182, t181, t180)).y;
        	t54.z = normalize(float3(t182, t181, t180)).z;
        	float3 t183 = normalize(_pad_cb1[4].xyz - i.texcoord);
        	float3 t184 = t166 * t167;
        	float4 t185;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t186 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord.x + i.texcoord.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord.z + _pad_cb3[4].xyz : i.texcoord) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t187 = max(0.25 * t186.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t185 = _t1.Sample(sampler_t1, float3(t187, t186.yz));
        	} else {
        		t185 = 1;
        	}
        	float t188 = dot(t54, t183);
        	float t189 = 1 - abs(t188);
        	float t190 = t189 * t189;
        	float t191 = saturate(dot(t54, t184));
        	float t192 = 1 - t191;
        	float t193 = t192 * t192;
        	float t194 = max((1 - t179.z) * (1 - t179.z), 0.00200000009);
        	float3 t195 = t166 * t167 + t183;
        	float3 t196 = t195 * rsqrt(max(dot(t195, t195), 0.00100000005));
        	float t197 = saturate(dot(t184, t196));
        	float t198 = t197 * (2 * t197) * (1 - t179.z) - 0.5;
        	float t199 = t191 * ((t198 * (t189 * (t190 * t190)) + 1) * (t198 * (t192 * (t193 * t193)) + 1));
        	float t200 = 1 - t197;
        	float t201 = t200 * t200;
        	float t202 = 0.959999979 * (t200 * (t201 * t201)) + 0.0399999991;
        	float t203 = saturate(dot(t54, t196));
        	float t204 = (t203 * (t194 * t194) - t203) * t203 + 1;
        	float t205 = max(t191 * (3.14159274 * (0.318309873 * (t194 * t194) / (t204 * t204 + 0.000000100000001) * (0.5 / (t191 * lerp(t194, 1, abs(t188)) + abs(t188) * lerp(t194, 1, t191) + 0.00000999999975)))), 0);
        	float t206 = _t0.Sample(sampler_t0, dot(t179.xyw, t179.xyw)).x;
        	float t207 = saturate(dot(_pad_cb2[46], t185)) * t206;
        	float3 t208 = t207 * _pad_cb0[2].xyz;
        	return float4(0.959999979 * t178 * (t199 * t208) + t202 * (t208 * t205), 1);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "DEFERRED"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: MicroSplat_Terrain.p0.126.Vertex + MicroSplat_Terrain.p0.168.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_14;
        float4 _uCB0_15;
        float4 _uCB0_16;
        float4 _uCB0_20;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        float4 _uCB2_0;
        float4 _uCB2_46;
        float4 _uCB3_0;
        float4 _uCB3_1;
        float4 _uCB3_2;
        float4 _uCB3_3;
        float4 _uCB3_4;
        float4 _uCB3_5;
        float4 _uCB3_6;
        cbuffer UnityPerDraw : register(b0)
        {
        };
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        Texture2D _t0;
        Texture3D _t1;
        Texture2D _t2;
        Texture2DArray<float> _t3;
        Texture2DArray<float> _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        
        struct VS_IN
        {
        	float3 texcoord : TEXCOORD;
        	float4 texccoord3 : TEXCCOORD3;
        };
        Texture2DArray<float> _t0;
        Texture2DArray<float> _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texccoord3 : TEXCCOORD3;
        	float4 texcoord9 : TEXCOORD9;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t7;
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
        float4 vert(VS_IN i) : SV_Position
        {
        	float2 t0 = (i.texccoord3.xy * (_uCB0_12.zw - 1) + 0.5) * _uCB0_12.xy;
        	float3 t1 = _t2.Sample(sampler_t2, (i.texccoord3.xy / _uCB0_20.zw + 0.5) * _uCB0_20.xy).xyz;
        	float3 t2 = 2 * t1 - 1;
        	float4 t3 = _t5.Sample(sampler_t5, t0).wxyz;
        	bool t4 = t3.y >= 0;
        	float3 t5 = t4 ? float3(t3.y, 0, 0) : float3(0, t4 ? float2(t3.y, 0) : float2(0, t4 ? t3.y : 0));
        	bool3 t6 = t3.z >= t5;
        	float t7 = t4 ? 0 : t4 ? t3.y : 0;
        	bool t8 = t3.z >= t7;
        	float4 t9 = _t6.Sample(sampler_t6, t0).wxyz;
        	float4 t10 = float4(t6.z ? float2(t5.z, t3.z) : float2(t8 ? t3.z : t7, t5.z), t3.z >= t5.z, t6.z ? 0 : t8 ? 1 : t4 ? 0.0 : 0.0);
        	float4 t11 = t6.x ? float4(t3.z, 1, t5.xy) : float4(t5.x, t4 ? 0.0 : 0.0, t6.y ? float2(t3.z, t5.y) : float2(t5.y, t10.y));
        	bool3 t12 = t3.w >= t11.xzw;
        	float4 t13 = float4(t6.y ? t5.z : t10.x, t3.z >= t5.y, t6.y ? 0 : t10.zw);
        	float3 t14 = t6.x ? float3(t5.z, 0, 0) : t13.xzy;
        	bool t15 = t3.w >= t14.x;
        	float4 t16 = t12.z ? float4(t11.w, t3.w, 2, t14.y) : float4(t15 ? t3.w : t14.x, t11.w, t14.y, t15 ? 2 : t6.x ? 0 : t13.w);
        	float4 t17 = t12.x ? float4(t3.w, 2, t11.xz) : float4(t11.xy, t12.y ? float2(t3.w, t11.z) : float2(t11.z, t16.y));
        	bool3 t18 = t3.x >= t17.xzw;
        	float4 t19 = t12.y ? float4(t11.w, 2, t14.zy) : float4(t16.x, t14.z, t16.zw);
        	float3 t20 = t12.x ? float3(t11.w, t14.z, t11.y) : t19.xzy;
        	bool t21 = t3.x >= t20.x;
        	float4 t22 = t18.z ? float4(t17.w, t3.x, 3, t20.y) : float4(t21 ? t3.x : t20.x, t17.w, t20.y, t21 ? 3 : t12.x ? t14.y : t19.w);
        	float4 t23 = t18.x ? float4(t3.x, 3, t17.xz) : float4(t17.xy, t18.y ? float2(t3.x, t17.z) : float2(t17.z, t22.y));
        	bool3 t24 = t9.y >= t23.xzw;
        	float4 t25 = t18.y ? float4(t17.w, 3, t20.zy) : float4(t22.x, t20.z, t22.zw);
        	float3 t26 = t18.x ? float3(t17.w, t20.z, t17.y) : t25.xzy;
        	bool t27 = t9.y >= t26.x;
        	float4 t28 = t24.z ? float4(t23.w, t9.y, 4, t26.y) : float4(t27 ? t9.y : t26.x, t23.w, t26.y, t27 ? 4 : t18.x ? t20.y : t25.w);
        	float4 t29 = t24.x ? float4(t9.y, 4, t23.xz) : float4(t23.xy, t24.y ? float2(t9.y, t23.z) : float2(t23.z, t28.y));
        	bool3 t30 = t9.z >= t29.xzw;
        	float4 t31 = t24.y ? float4(t23.w, 4, t26.zy) : float4(t28.x, t26.z, t28.zw);
        	float3 t32 = t24.x ? float3(t23.w, t26.z, t23.y) : t31.xzy;
        	bool t33 = t9.z >= t32.x;
        	float4 t40 = t30.z ? float4(t29.w, t9.z, 5, t32.y) : float4(t33 ? t9.z : t32.x, t29.w, t32.y, t33 ? 5 : t24.x ? t26.y : t31.w);
        	float4 t41 = t30.x ? float4(t9.z, 5, t29.xz) : float4(t29.xy, t30.y ? float2(t9.z, t29.z) : float2(t29.z, t40.y));
        	bool3 t42 = t9.w >= t41.xzw;
        	float4 t43 = t30.y ? float4(t29.w, 5, t32.zy) : float4(t40.x, t32.z, t40.zw);
        	float3 t44 = t30.x ? float3(t29.w, t32.z, t29.y) : t43.xzy;
        	bool t45 = t9.w >= t44.x;
        	float4 t46 = t42.z ? float4(t41.w, t9.w, 6, t44.y) : float4(t45 ? t9.w : t44.x, t41.w, t44.y, t45 ? 6 : t30.x ? t32.y : t43.w);
        	float4 t47 = t42.x ? float4(t9.w, 6, t41.xz) : float4(t41.xy, t42.y ? float2(t9.w, t41.z) : float2(t41.z, t46.y));
        	bool3 t48 = t9.x >= t47.xzw;
        	float t49 = t48.x ? t9.x : t47.x;
        	bool t50 = 0 >= t49;
        	float2 t51 = t50 ? float2(1, 0) : float2(t49, t48.x ? t47.x : t48.y ? t9.x : t47.z);
        	float4 t52 = t42.y ? float4(t41.w, 6, t44.zy) : float4(t46.x, t44.z, t46.zw);
        	float3 t53 = t42.x ? float3(t41.wy, t44.z) : t52.xyz;
        	bool t54 = t9.x >= t53.x;
        	float4 t55 = t48.z ? float4(t9.x, t47.w, 7, t53.z) : float4(t47.w, t54 ? t9.x : t53.x, t53.z, t54 ? 7 : t42.x ? t44.y : t52.w);
        	float2 t56 = float2(1, 0);
        	float t35 = normalize(t2).x;
        	float2 t57 = float2(-t35, 0);
        	float t34 = normalize(t2).y;
        	float t37 = normalize(t2).z;
        	float4 t58 = t48.x ? float4(7, t47.y, t53.yz) : float4(t47.y, t48.y ? float3(7, t53.yz) : float3(t53.y, t55.zw));
        	int t59 = (int)round(_uCB0_15.x);
        	float2 t36 = t50 ? 0 : t48.x ? t47.zw : t48.y ? t47.zw : t55.xy;
        	float3 t38 = float3(t34, t57.x, 0) / length(float2(t34, t57.x));
        	float t39 = 1 / length(float4(t51, t36));
        	float3 t60 = normalize(cross(float3(t35, t34, t37), t38));
        	float2 t61 = i.texccoord3.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	float4 t62 = float4(t51, t36) * t39;
        	if (t59 == (int)t58.x) {
        		discard;
        	} else {
        		float3 t63 = 1 / max(t62.x + t62.zyy + t36.yyx * t39, 0.00100000005);
        		bool3 t64 = t59 == (int3)t58.yzw && t62.yzw > 0;
        		t62 = t64.x ? float4(t63.x * t62.x, 0, t63.x * t62.zw) : t64.y ? float4(t63.y * t62.xy, 0, t63.y * t62.w) : t64.z ? float4(t63.z * t62.xyz, 0) : t62;
        	}
        	float4 t73 = _uCB0_16 * float4(0.100000001, 0.100000001, 1, 1);
        	float3 t86 = pow(abs(float3(t35, t34, t37)), abs(_uCB0_15.z));
        	float t87 = 1 / max(t86.y + t86.x + t86.z, 0.00100000005);
        	float3 t88 = t86 * t87;
        	float2 t66;
        	t66.x = t35 < 0 ? -1.0 : 1.0;
        	float t65 = t34 < 0 ? -1.0 : 1.0;
        	t66.y = t37 < 0 ? 1.0 : -1.0;
        	float t89 = t37 < 0 ? -1.0 : 1.0;
        	float t67 = t65 * (-i.texcoord.x * t73.x + t73.z);
        	float t83 = ddy(t67);
        	float t85 = ddx(t67);
        	float t68 = i.texcoord.z * t73.y + t73.w;
        	float t82 = ddy(t68);
        	float t84 = ddx(t68);
        	float t69 = t66.x * (i.texcoord.z * t73.x + t73.z);
        	float t79 = ddy(t69);
        	float t81 = ddx(t69);
        	float t71 = t66.y * (i.texcoord.x * t73.x + t73.z);
        	float t75 = ddy(t71);
        	float t77 = ddx(t71);
        	float4 t90 = float4(dot((float4)t85, t62), dot((float4)t84, t62), dot((float4)t83, t62), dot((float4)t82, t62));
        	float t70 = i.texcoord.y * t73.y + t73.w;
        	float t78 = ddy(t70);
        	float t80 = ddx(t70);
        	float t72 = i.texcoord.y * t73.y + t73.w;
        	float t74 = ddy(t72);
        	float t76 = ddx(t72);
        	float4 t91 = float4(dot((float4)t81, t62), dot((float4)t80, t62), dot((float4)t79, t62), dot((float4)t78, t62));
        	float4 t92 = float4(dot((float4)t77, t62), dot((float4)t76, t62), dot((float4)t75, t62), dot((float4)t74, t62));
        	float4 t93;
        	if (t88.x > 0.00100000005) {
        		t93 = _t3.SampleGrad(sampler_t3, float3(t69, t70, t58.x), t91.xyx, t91.zwz);
        	} else {
        		t93 = 0;
        	}
        	float4 t94;
        	if (t88.y > 0.00100000005) {
        		t94 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t58.x), t90.xyx, t90.zwz);
        	} else {
        		t94 = 0;
        	}
        	float4 t95;
        	if (t88.z > 0.00100000005) {
        		t95 = _t3.SampleGrad(sampler_t3, float3(t71, t72, t58.x), t92.xyx, t92.zwz);
        	} else {
        		t95 = 0;
        	}
        	t93 = float4(dot(float3(t93.x, t88.y, t95.x), float3(t88.x, t94.x, t88.z)), dot(float3(t93.y, t88.y, t95.y), float3(t88.x, t94.y, t88.z)), dot(float3(t93.z, t88.y, t95.z), float3(t88.x, t94.z, t88.z)), dot(float3(t93.w, t88.y, t95.w), float3(t88.x, t94.w, t88.z)));
        	float4 t96;
        	if (t62.y > 0) {
        		if (t88.x > 0.00100000005) {
        			t96 = _t3.SampleGrad(sampler_t3, float3(t69, t70, t58.y), t91.xyx, t91.zwz);
        		} else {
        			t96 = 0;
        		}
        		float4 t97;
        		if (t88.y > 0.00100000005) {
        			t97 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t58.y), t90.xyx, t90.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t88.z > 0.00100000005) {
        			t98 = _t3.SampleGrad(sampler_t3, float3(t71, t72, t58.y), t92.xyx, t92.zwz);
        		} else {
        			t98 = 0;
        		}
        		t96 = float4(dot(float3(t96.x, t88.y, t98.x), float3(t88.x, t97.x, t88.z)), dot(float3(t96.y, t88.y, t98.y), float3(t88.x, t97.y, t88.z)), dot(float3(t96.z, t88.y, t98.z), float3(t88.x, t97.z, t88.z)), dot(float3(t96.w, t88.y, t98.w), float3(t88.x, t97.w, t88.z)));
        	} else {
        		t96 = 0;
        	}
        	float4 t99;
        	if (t62.z > 0) {
        		if (t88.x > 0.00100000005) {
        			t99 = _t3.SampleGrad(sampler_t3, float3(t69, t70, t58.z), t91.xyx, t91.zwz);
        		} else {
        			t99 = 0;
        		}
        		float4 t100;
        		if (t88.y > 0.00100000005) {
        			t100 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t58.z), t90.xyx, t90.zwz);
        		} else {
        			t100 = 0;
        		}
        		float4 t101;
        		if (t88.z > 0.00100000005) {
        			t101 = _t3.SampleGrad(sampler_t3, float3(t71, t72, t58.z), t92.xyx, t92.zwz);
        		} else {
        			t101 = 0;
        		}
        		t99 = float4(dot(float3(t99.x, t88.y, t101.x), float3(t88.x, t100.x, t88.z)), dot(float3(t99.y, t88.y, t101.y), float3(t88.x, t100.y, t88.z)), dot(float3(t99.z, t88.y, t101.z), float3(t88.x, t100.z, t88.z)), dot(float3(t99.w, t88.y, t101.w), float3(t88.x, t100.w, t88.z)));
        	} else {
        		t99 = 0;
        	}
        	float4 t102;
        	if (t62.w > 0) {
        		if (t88.x > 0.00100000005) {
        			t102 = _t3.SampleGrad(sampler_t3, float3(t69, t70, t58.w), t91.xyx, t91.zwz);
        		} else {
        			t102 = 0;
        		}
        		float4 t103;
        		if (t88.y > 0.00100000005) {
        			t103 = _t3.SampleGrad(sampler_t3, float3(t67, t68, t58.w), t90.xyx, t90.zwz);
        		} else {
        			t103 = 0;
        		}
        		float4 t104;
        		if (t88.z > 0.00100000005) {
        			t104 = _t3.SampleGrad(sampler_t3, float3(t71, t72, t58.w), t92.xyx, t92.zwz);
        		} else {
        			t104 = 0;
        		}
        		t102 = float4(dot(float3(t102.x, t88.y, t104.x), float3(t88.x, t103.x, t88.z)), dot(float3(t102.y, t88.y, t104.y), float3(t88.x, t103.y, t88.z)), dot(float3(t102.z, t88.y, t104.z), float3(t88.x, t103.z, t88.z)), dot(float3(t102.w, t88.y, t104.w), float3(t88.x, t103.w, t88.z)));
        	} else {
        		t102 = 0;
        	}
        	float t105 = max(max(t102.w, 0.00100000005) * t62.w, max(max(max(t99.w, 0.00100000005) * t62.z, max(t96.w, 0.00100000005) * t62.y), max(t93.w, 0.00100000005) * t62.x));
        	float t106 = max(t105 * _uCB0_11.x, 0.0000999999975);
        	float t107 = 1 / t106;
        	float t108 = t105 - t106;
        	float4 t109 = saturate(t107 * (max(float4(t93.w, t96.w, t99.w, t102.w), 0.00100000005) * t62 - t108));
        	float t110 = 1 / max(t109.y + t109.x + t109.z + t109.w, 0.00100000005);
        	t62 = t109 * t110;
        	float3 t111;
        	if (t88.x > 0.00100000005) {
        		t111 = _t4.SampleGrad(sampler_t4, float3(t69, t70, t58.x), t91.xyx, t91.zwz).wyx;
        	} else {
        		t111 = float3(0.5, 0.5, 0);
        	}
        	float3 t112;
        	if (t88.y > 0.00100000005) {
        		t112 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t58.x), t90.xyx, t90.zwz).wyx;
        	} else {
        		t112 = float3(0.5, 0.5, 0);
        	}
        	float3 t113;
        	if (t88.z > 0.00100000005) {
        		t113 = _t4.SampleGrad(sampler_t4, float3(t71, t72, t58.x), t92.xyx, t92.zwz).wyx;
        	} else {
        		t113 = float3(0.5, 0.5, 0);
        	}
        	float2 t123 = 2 * t113.xy - 1;
        	float t124 = t66.y * t123.x;
        	float2 t126 = 2 * t111.xy - 1;
        	float t127 = t66.x * t126.x;
        	float2 t129 = 2 * t112.xy - 1;
        	float t122 = t37;
        	float t121 = t34;
        	float t120 = abs(t35) + 1;
        	float t128 = t122 * -t127 + t121 * -t126.y + t120;
        	float t119 = t35;
        	float t118 = t37;
        	float t117 = abs(t34) + 1;
        	float t130 = t119 * (t65 * t129.x) + t118 * -t129.y + t117;
        	float t116 = t35;
        	float t115 = t34;
        	float t114 = abs(t37) + 1;
        	float t125 = t116 * -t124 + t115 * -t123.y + t114;
        	float2 t131 = float2(t66.x * (t128 * t120 / t120 - 1) * t88.x + t88.y * (t130 * t119 / t117 - t65 * t129.x) + (t125 * t116 / t114 - t124) * t88.z, (t128 * t121 / t120 - t126.y) * t88.x + t88.y * (t65 * (t130 * t117 / t117 - 1)) + (t125 * t115 / t114 - t123.y) * t88.z);
        	float3 t132 = float3(t38.x * t131.x + t38.y * t131.y, -t60.x * t131.x - t60.y * t131.y - t60.z * ((t128 * t122 / t120 - t127) * t88.x + t88.y * (t130 * t118 / t117 - t129.y) + t89 * (t125 * t114 / t114 - 1) * t88.z), dot(float3(t111.z, t88.y, t113.z), float3(t88.x, t112.z, t88.z)));
        	float3 t133;
        	if (t62.y > 0) {
        		float3 t134;
        		if (t88.x > 0.00100000005) {
        			t134 = _t4.SampleGrad(sampler_t4, float3(t69, t70, t58.y), t91.xyx, t91.zwz).wyx;
        		} else {
        			t134 = float3(0.5, 0.5, 0);
        		}
        		float3 t135;
        		if (t88.y > 0.00100000005) {
        			t135 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t58.y), t90.xyx, t90.zwz).wyx;
        		} else {
        			t135 = float3(0.5, 0.5, 0);
        		}
        		float3 t136;
        		if (t88.z > 0.00100000005) {
        			t136 = _t4.SampleGrad(sampler_t4, float3(t71, t72, t58.y), t92.xyx, t92.zwz).wyx;
        		} else {
        			t136 = float3(0.5, 0.5, 0);
        		}
        		float2 t137 = 2 * t136.xy - 1;
        		float t138 = t66.y * t137.x;
        		float t139 = t116 * -t138 + t115 * -t137.y + t114;
        		float2 t140 = 2 * t134.xy - 1;
        		float t141 = t66.x * t140.x;
        		float t142 = t122 * -t141 + t121 * -t140.y + t120;
        		float2 t143 = 2 * t135.xy - 1;
        		float t144 = t119 * (t65 * t143.x) + t118 * -t143.y + t117;
        		float2 t145 = float2(t66.x * (t142 * t120 / t120 - 1) * t88.x + t88.y * (t144 * t119 / t117 - t65 * t143.x) + (t139 * t116 / t114 - t138) * t88.z, (t142 * t121 / t120 - t140.y) * t88.x + t88.y * (t65 * (t144 * t117 / t117 - 1)) + (t139 * t115 / t114 - t137.y) * t88.z);
        		t133 = float3(t38.x * t145.x + t38.y * t145.y, -t60.x * t145.x - t60.y * t145.y - t60.z * ((t142 * t122 / t120 - t141) * t88.x + t88.y * (t144 * t118 / t117 - t143.y) + t89 * (t139 * t114 / t114 - 1) * t88.z), dot(float3(t134.z, t88.y, t136.z), float3(t88.x, t135.z, t88.z)));
        	} else {
        		t133 = 0;
        	}
        	float3 t146;
        	if (t62.z > 0) {
        		float3 t147;
        		if (t88.x > 0.00100000005) {
        			t147 = _t4.SampleGrad(sampler_t4, float3(t69, t70, t58.z), t91.xyx, t91.zwz).wyx;
        		} else {
        			t147 = float3(0.5, 0.5, 0);
        		}
        		float3 t148;
        		if (t88.y > 0.00100000005) {
        			t148 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t58.z), t90.xyx, t90.zwz).wyx;
        		} else {
        			t148 = float3(0.5, 0.5, 0);
        		}
        		float3 t149;
        		if (t88.z > 0.00100000005) {
        			t149 = _t4.SampleGrad(sampler_t4, float3(t71, t72, t58.z), t92.xyx, t92.zwz).wyx;
        		} else {
        			t149 = float3(0.5, 0.5, 0);
        		}
        		float2 t150 = 2 * t149.xy - 1;
        		float t151 = t66.y * t150.x;
        		float t152 = t116 * -t151 + t115 * -t150.y + t114;
        		float2 t153 = 2 * t147.xy - 1;
        		float t154 = t66.x * t153.x;
        		float t155 = t122 * -t154 + t121 * -t153.y + t120;
        		float2 t156 = 2 * t148.xy - 1;
        		float t157 = t119 * (t65 * t156.x) + t118 * -t156.y + t117;
        		float2 t158 = float2(t66.x * (t155 * t120 / t120 - 1) * t88.x + t88.y * (t157 * t119 / t117 - t65 * t156.x) + (t152 * t116 / t114 - t151) * t88.z, (t155 * t121 / t120 - t153.y) * t88.x + t88.y * (t65 * (t157 * t117 / t117 - 1)) + (t152 * t115 / t114 - t150.y) * t88.z);
        		t146 = float3(t38.x * t158.x + t38.y * t158.y, -t60.x * t158.x - t60.y * t158.y - t60.z * ((t155 * t122 / t120 - t154) * t88.x + t88.y * (t157 * t118 / t117 - t156.y) + t89 * (t152 * t114 / t114 - 1) * t88.z), dot(float3(t147.z, t88.y, t149.z), float3(t88.x, t148.z, t88.z)));
        	} else {
        		t146 = 0;
        	}
        	float3 t159;
        	if (t62.w > 0) {
        		float3 t160;
        		if (t88.x > 0.00100000005) {
        			t160 = _t4.SampleGrad(sampler_t4, float3(t69, t70, t58.w), t91.xyx, t91.zwz).wyx;
        		} else {
        			t160 = float3(0.5, 0.5, 0);
        		}
        		float3 t161;
        		if (t88.y > 0.00100000005) {
        			t161 = _t4.SampleGrad(sampler_t4, float3(t67, t68, t58.w), t90.xyx, t90.zwz).wyx;
        		} else {
        			t161 = float3(0.5, 0.5, 0);
        		}
        		float3 t162;
        		if (t88.z > 0.00100000005) {
        			t162 = _t4.SampleGrad(sampler_t4, float3(t71, t72, t58.w), t92.xyx, t92.zwz).wyx;
        		} else {
        			t162 = float3(0.5, 0.5, 0);
        		}
        		float2 t163 = 2 * t162.xy - 1;
        		float t164 = t66.y * t163.x;
        		float t165 = t116 * -t164 + t115 * -t163.y + t114;
        		float2 t166 = 2 * t160.xy - 1;
        		float t167 = t66.x * t166.x;
        		float t168 = t122 * -t167 + t121 * -t166.y + t120;
        		float2 t169 = 2 * t161.xy - 1;
        		float t170 = t119 * (t65 * t169.x) + t118 * -t169.y + t117;
        		float2 t171 = float2(t66.x * (t168 * t120 / t120 - 1) * t88.x + t88.y * (t170 * t119 / t117 - t65 * t169.x) + (t165 * t116 / t114 - t164) * t88.z, (t168 * t121 / t120 - t166.y) * t88.x + t88.y * (t65 * (t170 * t117 / t117 - 1)) + (t165 * t115 / t114 - t163.y) * t88.z);
        		t159 = float3(t38.x * t171.x + t38.y * t171.y, -t60.x * t171.x - t60.y * t171.y - t60.z * ((t168 * t122 / t120 - t167) * t88.x + t88.y * (t170 * t118 / t117 - t169.y) + t89 * (t165 * t114 / t114 - 1) * t88.z), dot(float3(t160.z, t88.y, t162.z), float3(t88.x, t161.z, t88.z)));
        	} else {
        		t159 = 0;
        	}
        	float2 t174 = float2(dot(float4(t132.x, t62.y, t146.x, t159.x), float4(t62.x, t133.x, t62.zw)), dot(float4(t132.y, t62.y, t146.y, t159.y), float4(t62.x, t133.y, t62.zw)));
        	float t175 = _t3.SampleLevel(sampler_t3, float3(t61, t58.x), 11).x;
        	float t176 = _t4.SampleLevel(sampler_t4, float3(t61, t58.x), 11).x;
        	float t177 = saturate(t175 + 2) * saturate(t176 + 2);
        	float3 t178 = t177 * float3(t174, sqrt(1 - min(dot(t174, t174), 1)));
        	float3 t179 = _t7.SampleLevel(sampler_t7, float2(t58.w, 1.5) * _uCB0_14.xy, 0).xyz;
        	float3 t180 = _t7.SampleLevel(sampler_t7, float2(t58.x, 1.5) * _uCB0_14.xy, 0).xyz;
        	float3 t181 = _t7.SampleLevel(sampler_t7, float2(t58.y, 1.5) * _uCB0_14.xy, 0).xyz;
        	float3 t182 = _t7.SampleLevel(sampler_t7, float2(t58.z, 1.5) * _uCB0_14.xy, 0).xyz;
        	float3 t183 = _pad_cb0[4].xyz * i.texcoord.x + i.texcoord.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord.z + _pad_cb0[7].xyz;
        	float3 t184 = t177 * (t180 * t93.xyz * t62.x + t62.y * (t181 * t96.xyz) + t182 * t99.xyz * t62.z + t179 * t102.xyz * t62.w);
        	float3 t172 = _uCB2_0.xyz - i.texcoord;
        	float t185 = t178.x * t38.z - t60.z * t178.y + t178.z * t37;
        	float t186 = t178.x * t38.y - t60.y * t178.y + t178.z * t34;
        	float t187 = t178.x * t38.x - t60.x * t178.y + t178.z * t35;
        	float t173 = 1 / length(t172);
        	t35 = normalize(float3(t187, t186, t185)).x;
        	t34 = normalize(float3(t187, t186, t185)).y;
        	t37 = normalize(float3(t187, t186, t185)).z;
        	float3 t188 = normalize(_pad_cb1[4].xyz - i.texcoord);
        	float3 t189 = t172 * t173;
        	float t190 = dot(float4(t132.z, t62.y, t146.z, t159.z), float4(t62.x, t133.z, t62.zw));
        	float4 t191;
        	if (_uCB3_0.x == 1) {
        		float3 t192 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord.x + i.texcoord.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord.z + _uCB3_4.xyz : i.texcoord) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t193 = max(0.25 * t192.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t191 = _t1.Sample(sampler_t1, float3(t193, t192.yz));
        	} else {
        		t191 = 1;
        	}
        	float t194 = t35 * t188.x + t34 * t188.y + t37 * t188.z;
        	float t195 = 1 - abs(t194);
        	float t196 = t195 * t195;
        	float t197 = saturate(t35 * t189.x + t34 * t189.y + t37 * t189.z);
        	float t198 = 1 - t197;
        	float t199 = t198 * t198;
        	float t200 = max((1 - t190) * (1 - t190), 0.00200000009);
        	float3 t201 = t172 * t173 + t188;
        	float3 t202 = t201 * rsqrt(max(dot(t201, t201), 0.00100000005));
        	float t203 = saturate(dot(t189, t202));
        	float t204 = t203 * t203;
        	float t205 = dot((float2)t204, (float2)(1 - t190)) - 0.5;
        	float t206 = t197 * ((t205 * (t195 * (t196 * t196)) + 1) * (t205 * (t198 * (t199 * t199)) + 1));
        	float t207 = 1 - t203;
        	float t208 = t207 * t207;
        	float t209 = 0.959999979 * (t207 * (t208 * t208)) + 0.0399999991;
        	float t210 = saturate(t35 * t202.x + t34 * t202.y + t37 * t202.z);
        	float t211 = (t210 * (t200 * t200) - t210) * t210 + 1;
        	float t212 = max(t197 * (3.14159274 * (0.318309873 * (t200 * t200) / (t211 * t211 + 0.000000100000001) * (0.5 / (t197 * lerp(t200, 1, abs(t194)) + abs(t194) * lerp(t200, 1, t197) + 0.00000999999975)))), 0);
        	float t213 = _t0.Sample(sampler_t0, dot(t183, t183)).x;
        	float t214 = saturate(dot(_uCB2_46, t191)) * t213;
        	float3 t215 = t214 * unity_ObjectToWorld[2].xyz;
        	return float4(0.959999979 * t184 * (t206 * t215) + t209 * (t215 * t212), 1);
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = (i.texccoord3.xy * (_uCB0_8.zw - 1) + 0.5) * _uCB0_8.xy;
        	float4 t1 = _t2.Sample(sampler_t2, t0).wxyz;
        	bool t2 = t1.y >= 0;
        	float3 t3 = t2 ? float3(t1.y, 0, 0) : float3(0, t2 ? float2(t1.y, 0) : float2(0, t2 ? t1.y : 0));
        	bool3 t4 = t1.z >= t3;
        	float t5 = t2 ? 0 : t2 ? t1.y : 0;
        	bool t6 = t1.z >= t5;
        	float4 t7 = _t3.Sample(sampler_t3, t0).wxyz;
        	float4 t8 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z), t1.z >= t3.z, t4.z ? 0 : t6 ? 1 : t2 ? 0.0 : 0.0);
        	float4 t9 = t4.x ? float4(t1.z, 1, t3.xy) : float4(t3.x, t2 ? 0.0 : 0.0, t4.y ? float2(t1.z, t3.y) : float2(t3.y, t8.y));
        	bool3 t10 = t1.w >= t9.xzw;
        	float4 t11 = float4(t4.y ? t3.z : t8.x, t1.z >= t3.y, t4.y ? 0 : t8.zw);
        	float3 t12 = t4.x ? float3(t3.z, 0, 0) : t11.xzy;
        	bool t13 = t1.w >= t12.x;
        	float4 t14 = t10.z ? float4(t9.w, t1.w, 2, t12.y) : float4(t13 ? t1.w : t12.x, t9.w, t12.y, t13 ? 2 : t4.x ? 0 : t11.w);
        	float4 t15 = t10.x ? float4(t1.w, 2, t9.xz) : float4(t9.xy, t10.y ? float2(t1.w, t9.z) : float2(t9.z, t14.y));
        	bool3 t16 = t1.x >= t15.xzw;
        	float4 t17 = t10.y ? float4(t9.w, 2, t12.zy) : float4(t14.x, t12.z, t14.zw);
        	float3 t18 = t10.x ? float3(t9.w, t12.z, t9.y) : t17.xzy;
        	bool t19 = t1.x >= t18.x;
        	float4 t20 = t16.z ? float4(t15.w, t1.x, 3, t18.y) : float4(t19 ? t1.x : t18.x, t15.w, t18.y, t19 ? 3 : t10.x ? t12.y : t17.w);
        	float4 t21 = t16.x ? float4(t1.x, 3, t15.xz) : float4(t15.xy, t16.y ? float2(t1.x, t15.z) : float2(t15.z, t20.y));
        	bool3 t22 = t7.y >= t21.xzw;
        	float4 t23 = t16.y ? float4(t15.w, 3, t18.zy) : float4(t20.x, t18.z, t20.zw);
        	float3 t24 = t16.x ? float3(t15.w, t18.z, t15.y) : t23.xzy;
        	bool t25 = t7.y >= t24.x;
        	float4 t26 = t22.z ? float4(t21.w, t7.y, 4, t24.y) : float4(t25 ? t7.y : t24.x, t21.w, t24.y, t25 ? 4 : t16.x ? t18.y : t23.w);
        	float4 t27 = t22.x ? float4(t7.y, 4, t21.xz) : float4(t21.xy, t22.y ? float2(t7.y, t21.z) : float2(t21.z, t26.y));
        	bool3 t28 = t7.z >= t27.xzw;
        	float4 t29 = t22.y ? float4(t21.w, 4, t24.zy) : float4(t26.x, t24.z, t26.zw);
        	float3 t30 = t22.x ? float3(t21.w, t24.z, t21.y) : t29.xzy;
        	bool t31 = t7.z >= t30.x;
        	float4 t32 = t28.z ? float4(t27.w, t7.z, 5, t30.y) : float4(t31 ? t7.z : t30.x, t27.w, t30.y, t31 ? 5 : t22.x ? t24.y : t29.w);
        	float4 t35 = t28.x ? float4(t7.z, 5, t27.xz) : float4(t27.xy, t28.y ? float2(t7.z, t27.z) : float2(t27.z, t32.y));
        	bool3 t36 = t7.w >= t35.xzw;
        	float4 t37 = t28.y ? float4(t27.w, 5, t30.zy) : float4(t32.x, t30.z, t32.zw);
        	float3 t38 = t28.x ? float3(t27.w, t30.z, t27.y) : t37.xzy;
        	bool t39 = t7.w >= t38.x;
        	float4 t40 = t36.z ? float4(t35.w, t7.w, 6, t38.y) : float4(t39 ? t7.w : t38.x, t35.w, t38.y, t39 ? 6 : t28.x ? t30.y : t37.w);
        	float4 t41 = t36.x ? float4(t7.w, 6, t35.xz) : float4(t35.xy, t36.y ? float2(t7.w, t35.z) : float2(t35.z, t40.y));
        	bool3 t42 = t7.x >= t41.xzw;
        	float t43 = t42.x ? t7.x : t41.x;
        	bool t44 = 0 >= t43;
        	float2 t45 = t44 ? float2(1, 0) : float2(t43, t42.x ? t41.x : t42.y ? t7.x : t41.z);
        	float4 t46 = t36.y ? float4(t35.w, 6, t38.zy) : float4(t40.x, t38.z, t40.zw);
        	float3 t47 = t36.x ? float3(t35.wy, t38.z) : t46.xyz;
        	bool t48 = t7.x >= t47.x;
        	float4 t49 = t42.z ? float4(t7.x, t41.w, 7, t47.z) : float4(t41.w, t48 ? t7.x : t47.x, t47.z, t48 ? 7 : t36.x ? t38.y : t46.w);
        	float2 t50 = float2(1, 0);
        	float4 t51 = t42.x ? float4(7, t41.y, t47.yz) : float4(t41.y, t42.y ? float3(7, t47.yz) : float3(t47.y, t49.zw));
        	float2 t52 = i.texccoord3.xy * _uCB0_6.xy + _uCB0_6.zw;
        	int t53 = (int)round(_uCB0_11.x);
        	float2 t33 = t44 ? 0 : t42.x ? t41.zw : t42.y ? t41.zw : t49.xy;
        	float3 t54 = cross(i.texcoord2.xyz, i.texcoord1) * i.texcoord2.w;
        	float t34 = 1 / length(float4(t45, t33));
        	float4 t55 = float4(t45, t33) * t34;
        	if (t53 == (int)t51.x) {
        		discard;
        	} else {
        		float3 t56 = 1 / max(t55.x + t55.zyy + t33.yyx * t34, 0.00100000005);
        		bool3 t57 = t53 == (int3)t51.yzw && t55.yzw > 0;
        		t55 = t57.x ? float4(t56.x * t55.x, 0, t56.x * t55.zw) : t57.y ? float4(t56.y * t55.xy, 0, t56.y * t55.w) : t57.z ? float4(t56.z * t55.xyz, 0) : t55;
        	}
        	float4 t66 = _uCB0_12 * float4(0.100000001, 0.100000001, 1, 1);
        	float t87 = i.texcoord.y * t66.y + t66.w;
        	float3 t67 = normalize(i.texcoord1.xzy);
        	float3 t80 = pow(abs(t67), abs(_uCB0_11.z));
        	float t81 = 1 / max(t80.z + t80.x + t80.y, 0.00100000005);
        	float2 t59;
        	t59.x = t67.x < 0 ? -1.0 : 1.0;
        	float t58 = t67.z < 0 ? -1.0 : 1.0;
        	t59.y = t67.y < 0 ? 1.0 : -1.0;
        	float t82 = t67.y < 0 ? -1.0 : 1.0;
        	float3 t83 = t80.xzy * t81;
        	float t60 = t58 * (-i.texcoord.x * t66.x + t66.z);
        	float t77 = ddy(t60);
        	float t79 = ddx(t60);
        	float t61 = i.texcoord.z * t66.y + t66.w;
        	float t76 = ddy(t61);
        	float t78 = ddx(t61);
        	float t62 = t59.x * (i.texcoord.z * t66.x + t66.z);
        	float t73 = ddy(t62);
        	float t75 = ddx(t62);
        	float t64 = t59.y * (i.texcoord.x * t66.x + t66.z);
        	float t69 = ddy(t64);
        	float t71 = ddx(t64);
        	float4 t84 = float4(dot((float4)t79, t55), dot((float4)t78, t55), dot((float4)t77, t55), dot((float4)t76, t55));
        	float t63 = t87;
        	float t72 = ddy(t63);
        	float t74 = ddx(t63);
        	float t65 = t87;
        	float t68 = ddy(t65);
        	float t70 = ddx(t65);
        	float4 t85 = float4(dot((float4)t75, t55), dot((float4)t74, t55), dot((float4)t73, t55), dot((float4)t72, t55));
        	float4 t86 = float4(dot((float4)t71, t55), dot((float4)t70, t55), dot((float4)t69, t55), dot((float4)t68, t55));
        	float4 t88;
        	if (t83.x > 0.00100000005) {
        		t88 = _t0.SampleGrad(sampler_t0, float3(t62, t63, t51.x), t85.xyx, t85.zwz);
        	} else {
        		t88 = 0;
        	}
        	float4 t89;
        	if (t83.y > 0.00100000005) {
        		t89 = _t0.SampleGrad(sampler_t0, float3(t60, t61, t51.x), t84.xyx, t84.zwz);
        	} else {
        		t89 = 0;
        	}
        	float4 t90;
        	if (t83.z > 0.00100000005) {
        		t90 = _t0.SampleGrad(sampler_t0, float3(t64, t65, t51.x), t86.xyx, t86.zwz);
        	} else {
        		t90 = 0;
        	}
        	t88 = float4(dot(float3(t88.x, t83.y, t90.x), float3(t83.x, t89.x, t83.z)), dot(float3(t88.y, t83.y, t90.y), float3(t83.x, t89.y, t83.z)), dot(float3(t88.z, t83.y, t90.z), float3(t83.x, t89.z, t83.z)), dot(float3(t88.w, t83.y, t90.w), float3(t83.x, t89.w, t83.z)));
        	float4 t91;
        	if (t55.y > 0) {
        		if (t83.x > 0.00100000005) {
        			t91 = _t0.SampleGrad(sampler_t0, float3(t62, t63, t51.y), t85.xyx, t85.zwz);
        		} else {
        			t91 = 0;
        		}
        		float4 t92;
        		if (t83.y > 0.00100000005) {
        			t92 = _t0.SampleGrad(sampler_t0, float3(t60, t61, t51.y), t84.xyx, t84.zwz);
        		} else {
        			t92 = 0;
        		}
        		float4 t93;
        		if (t83.z > 0.00100000005) {
        			t93 = _t0.SampleGrad(sampler_t0, float3(t64, t65, t51.y), t86.xyx, t86.zwz);
        		} else {
        			t93 = 0;
        		}
        		t91 = float4(dot(float3(t91.x, t83.y, t93.x), float3(t83.x, t92.x, t83.z)), dot(float3(t91.y, t83.y, t93.y), float3(t83.x, t92.y, t83.z)), dot(float3(t91.z, t83.y, t93.z), float3(t83.x, t92.z, t83.z)), dot(float3(t91.w, t83.y, t93.w), float3(t83.x, t92.w, t83.z)));
        	} else {
        		t91 = 0;
        	}
        	float4 t94;
        	if (t55.z > 0) {
        		if (t83.x > 0.00100000005) {
        			t94 = _t0.SampleGrad(sampler_t0, float3(t62, t63, t51.z), t85.xyx, t85.zwz);
        		} else {
        			t94 = 0;
        		}
        		float4 t95;
        		if (t83.y > 0.00100000005) {
        			t95 = _t0.SampleGrad(sampler_t0, float3(t60, t61, t51.z), t84.xyx, t84.zwz);
        		} else {
        			t95 = 0;
        		}
        		float4 t96;
        		if (t83.z > 0.00100000005) {
        			t96 = _t0.SampleGrad(sampler_t0, float3(t64, t65, t51.z), t86.xyx, t86.zwz);
        		} else {
        			t96 = 0;
        		}
        		t94 = float4(dot(float3(t94.x, t83.y, t96.x), float3(t83.x, t95.x, t83.z)), dot(float3(t94.y, t83.y, t96.y), float3(t83.x, t95.y, t83.z)), dot(float3(t94.z, t83.y, t96.z), float3(t83.x, t95.z, t83.z)), dot(float3(t94.w, t83.y, t96.w), float3(t83.x, t95.w, t83.z)));
        	} else {
        		t94 = 0;
        	}
        	float4 t97;
        	if (t55.w > 0) {
        		if (t83.x > 0.00100000005) {
        			t97 = _t0.SampleGrad(sampler_t0, float3(t62, t63, t51.w), t85.xyx, t85.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t83.y > 0.00100000005) {
        			t98 = _t0.SampleGrad(sampler_t0, float3(t60, t61, t51.w), t84.xyx, t84.zwz);
        		} else {
        			t98 = 0;
        		}
        		float4 t99;
        		if (t83.z > 0.00100000005) {
        			t99 = _t0.SampleGrad(sampler_t0, float3(t64, t65, t51.w), t86.xyx, t86.zwz);
        		} else {
        			t99 = 0;
        		}
        		t97 = float4(dot(float3(t97.x, t83.y, t99.x), float3(t83.x, t98.x, t83.z)), dot(float3(t97.y, t83.y, t99.y), float3(t83.x, t98.y, t83.z)), dot(float3(t97.z, t83.y, t99.z), float3(t83.x, t98.z, t83.z)), dot(float3(t97.w, t83.y, t99.w), float3(t83.x, t98.w, t83.z)));
        	} else {
        		t97 = 0;
        	}
        	float t100 = max(max(t97.w, 0.00100000005) * t55.w, max(max(max(t94.w, 0.00100000005) * t55.z, max(t91.w, 0.00100000005) * t55.y), max(t88.w, 0.00100000005) * t55.x));
        	float t101 = max(t100 * _uCB0_7.x, 0.0000999999975);
        	float t102 = 1 / t101;
        	float t103 = t100 - t101;
        	float4 t104 = saturate(t102 * (max(float4(t88.w, t91.w, t94.w, t97.w), 0.00100000005) * t55 - t103));
        	float t105 = 1 / max(t104.y + t104.x + t104.z + t104.w, 0.00100000005);
        	t55 = t104 * t105;
        	float4 t106;
        	if (t83.x > 0.00100000005) {
        		t106 = _t1.SampleGrad(sampler_t1, float3(t62, t63, t51.x), t85.xyx, t85.zwz).wyxz;
        	} else {
        		t106 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t107;
        	if (t83.y > 0.00100000005) {
        		t107 = _t1.SampleGrad(sampler_t1, float3(t60, t61, t51.x), t84.xyx, t84.zwz).wyxz;
        	} else {
        		t107 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t108;
        	if (t83.z > 0.00100000005) {
        		t108 = _t1.SampleGrad(sampler_t1, float3(t64, t65, t51.x), t86.xyx, t86.zwz).wyxz;
        	} else {
        		t108 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t118 = 2 * t106.xy - 1;
        	float t119 = t59.x * t118.x;
        	float2 t121 = 2 * t108.xy - 1;
        	float t122 = t59.y * t121.x;
        	float2 t124 = 2 * t107.xy - 1;
        	float t117 = i.texcoord1.z;
        	float t116 = i.texcoord1.y;
        	float t115 = abs(i.texcoord1.x) + 1;
        	float t120 = t117 * -t119 + t116 * -t118.y + t115;
        	float t114 = i.texcoord1.x;
        	float t113 = i.texcoord1.z;
        	float t112 = abs(i.texcoord1.y) + 1;
        	float t125 = t114 * (t58 * t124.x) + t113 * -t124.y + t112;
        	float t111 = i.texcoord1.x;
        	float t110 = i.texcoord1.y;
        	float t109 = abs(i.texcoord1.z) + 1;
        	float t123 = t111 * -t122 + t110 * -t121.y + t109;
        	float3 t126 = float3(t59.x * (t120 * t115 / t115 - 1) * t83.x + t83.y * (t125 * t114 / t112 - t58 * t124.x) + (t123 * t111 / t109 - t122) * t83.z, (t120 * t116 / t115 - t118.y) * t83.x + t83.y * (t58 * (t125 * t112 / t112 - 1)) + (t123 * t110 / t109 - t121.y) * t83.z, (t120 * t117 / t115 - t119) * t83.x + t83.y * (t125 * t113 / t112 - t124.y) + t82 * (t123 * t109 / t109 - 1) * t83.z);
        	float4 t127 = float4(i.texcoord2.x * t126.x + i.texcoord2.y * t126.y + i.texcoord2.z * t126.z, -t54.x * t126.x - t54.y * t126.y - t54.z * t126.z, dot(float3(t106.z, t83.y, t108.z), float3(t83.x, t107.z, t83.z)), dot(float3(t106.w, t83.y, t108.w), float3(t83.x, t107.w, t83.z)));
        	float4 t128;
        	if (t55.y > 0) {
        		float4 t129;
        		if (t83.x > 0.00100000005) {
        			t129 = _t1.SampleGrad(sampler_t1, float3(t62, t63, t51.y), t85.xyx, t85.zwz).wyxz;
        		} else {
        			t129 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t130;
        		if (t83.y > 0.00100000005) {
        			t130 = _t1.SampleGrad(sampler_t1, float3(t60, t61, t51.y), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t130 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t131;
        		if (t83.z > 0.00100000005) {
        			t131 = _t1.SampleGrad(sampler_t1, float3(t64, t65, t51.y), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t131 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t132 = 2 * t129.xy - 1;
        		float t133 = t59.x * t132.x;
        		float t134 = t117 * -t133 + t116 * -t132.y + t115;
        		float2 t135 = 2 * t131.xy - 1;
        		float t136 = t59.y * t135.x;
        		float t137 = t111 * -t136 + t110 * -t135.y + t109;
        		float2 t138 = 2 * t130.xy - 1;
        		float t139 = t114 * (t58 * t138.x) + t113 * -t138.y + t112;
        		float3 t140 = float3(t59.x * (t134 * t115 / t115 - 1) * t83.x + t83.y * (t139 * t114 / t112 - t58 * t138.x) + (t137 * t111 / t109 - t136) * t83.z, (t134 * t116 / t115 - t132.y) * t83.x + t83.y * (t58 * (t139 * t112 / t112 - 1)) + (t137 * t110 / t109 - t135.y) * t83.z, (t134 * t117 / t115 - t133) * t83.x + t83.y * (t139 * t113 / t112 - t138.y) + t82 * (t137 * t109 / t109 - 1) * t83.z);
        		t128 = float4(i.texcoord2.x * t140.x + i.texcoord2.y * t140.y + i.texcoord2.z * t140.z, -t54.x * t140.x - t54.y * t140.y - t54.z * t140.z, dot(float3(t129.z, t83.y, t131.z), float3(t83.x, t130.z, t83.z)), dot(float3(t129.w, t83.y, t131.w), float3(t83.x, t130.w, t83.z)));
        	} else {
        		t128 = float4(0, 0, 0, 1);
        	}
        	float4 t141;
        	if (t55.z > 0) {
        		float4 t142;
        		if (t83.x > 0.00100000005) {
        			t142 = _t1.SampleGrad(sampler_t1, float3(t62, t63, t51.z), t85.xyx, t85.zwz).wyxz;
        		} else {
        			t142 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t143;
        		if (t83.y > 0.00100000005) {
        			t143 = _t1.SampleGrad(sampler_t1, float3(t60, t61, t51.z), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t143 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t144;
        		if (t83.z > 0.00100000005) {
        			t144 = _t1.SampleGrad(sampler_t1, float3(t64, t65, t51.z), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t144 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t145 = 2 * t142.xy - 1;
        		float t146 = t59.x * t145.x;
        		float t147 = t117 * -t146 + t116 * -t145.y + t115;
        		float2 t148 = 2 * t144.xy - 1;
        		float t149 = t59.y * t148.x;
        		float t150 = t111 * -t149 + t110 * -t148.y + t109;
        		float2 t151 = 2 * t143.xy - 1;
        		float t152 = t114 * (t58 * t151.x) + t113 * -t151.y + t112;
        		float3 t153 = float3(t59.x * (t147 * t115 / t115 - 1) * t83.x + t83.y * (t152 * t114 / t112 - t58 * t151.x) + (t150 * t111 / t109 - t149) * t83.z, (t147 * t116 / t115 - t145.y) * t83.x + t83.y * (t58 * (t152 * t112 / t112 - 1)) + (t150 * t110 / t109 - t148.y) * t83.z, (t147 * t117 / t115 - t146) * t83.x + t83.y * (t152 * t113 / t112 - t151.y) + t82 * (t150 * t109 / t109 - 1) * t83.z);
        		t141 = float4(i.texcoord2.x * t153.x + i.texcoord2.y * t153.y + i.texcoord2.z * t153.z, -t54.x * t153.x - t54.y * t153.y - t54.z * t153.z, dot(float3(t142.z, t83.y, t144.z), float3(t83.x, t143.z, t83.z)), dot(float3(t142.w, t83.y, t144.w), float3(t83.x, t143.w, t83.z)));
        	} else {
        		t141 = float4(0, 0, 0, 1);
        	}
        	float4 t154;
        	if (t55.w > 0) {
        		float4 t155;
        		if (t83.x > 0.00100000005) {
        			t155 = _t1.SampleGrad(sampler_t1, float3(t62, t63, t51.w), t85.xyx, t85.zwz).wyxz;
        		} else {
        			t155 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t156;
        		if (t83.y > 0.00100000005) {
        			t156 = _t1.SampleGrad(sampler_t1, float3(t60, t61, t51.w), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t156 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t157;
        		if (t83.z > 0.00100000005) {
        			t157 = _t1.SampleGrad(sampler_t1, float3(t64, t65, t51.w), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t157 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t158 = 2 * t155.xy - 1;
        		float t159 = t59.x * t158.x;
        		float t160 = t117 * -t159 + t116 * -t158.y + t115;
        		float2 t161 = 2 * t157.xy - 1;
        		float t162 = t59.y * t161.x;
        		float t163 = t111 * -t162 + t110 * -t161.y + t109;
        		float2 t164 = 2 * t156.xy - 1;
        		float t165 = t114 * (t58 * t164.x) + t113 * -t164.y + t112;
        		float3 t166 = float3(t59.x * (t160 * t115 / t115 - 1) * t83.x + t83.y * (t165 * t114 / t112 - t58 * t164.x) + (t163 * t111 / t109 - t162) * t83.z, (t160 * t116 / t115 - t158.y) * t83.x + t83.y * (t58 * (t165 * t112 / t112 - 1)) + (t163 * t110 / t109 - t161.y) * t83.z, (t160 * t117 / t115 - t159) * t83.x + t83.y * (t165 * t113 / t112 - t164.y) + t82 * (t163 * t109 / t109 - 1) * t83.z);
        		t154 = float4(i.texcoord2.x * t166.x + i.texcoord2.y * t166.y + i.texcoord2.z * t166.z, -t54.x * t166.x - t54.y * t166.y - t54.z * t166.z, dot(float3(t155.z, t83.y, t157.z), float3(t83.x, t156.z, t83.z)), dot(float3(t155.w, t83.y, t157.w), float3(t83.x, t156.w, t83.z)));
        	} else {
        		t154 = float4(0, 0, 0, 1);
        	}
        	float t167 = _t0.SampleLevel(sampler_t0, float3(t52, t51.x), 11).x;
        	float t168 = _t1.SampleLevel(sampler_t1, float3(t52, t51.x), 11).x;
        	float t169 = saturate(t167 + 2) * saturate(t168 + 2);
        	float3 t170 = _t4.SampleLevel(sampler_t4, float2(t51.w, 1.5) * _uCB0_10.xy, 0).xyz;
        	float3 t171 = _t4.SampleLevel(sampler_t4, float2(t51.x, 1.5) * _uCB0_10.xy, 0).xyz;
        	float3 t172 = _t4.SampleLevel(sampler_t4, float2(t51.y, 1.5) * _uCB0_10.xy, 0).xyz;
        	float3 t173 = _t4.SampleLevel(sampler_t4, float2(t51.z, 1.5) * _uCB0_10.xy, 0).xyz;
        	float4 t174 = t127 * t55.x + t55.y * t128 + t141 * t55.z;
        	float2 t175 = t154.xy * t55.w + t174.xy;
        	float3 t176 = t169 * float3(t175, sqrt(1 - min(dot(t175, t175), 1)));
        	float3 t177 = normalize(t176.x * i.texcoord2.xyz - t54 * t176.y + t176.z * i.texcoord1);
        	o.sv_target = float4(0.959999979 * (t169 * (t171 * t88.xyz * t55.x + t55.y * (t172 * t91.xyz) + t173 * t94.xyz * t55.z + t170 * t97.xyz * t55.w)), t154.w * t55.w + t174.w);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, t154.z * t55.w + t174.z);
        	o.sv_target2 = float4(0.5 * t177 + 0.5, 1);
        	o.sv_target3 = 1;
        
        	return o;
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "ShadowCaster"
        ZWrite On
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: MicroSplat_Terrain.p0.176.Vertex + MicroSplat_Terrain.p0.192.Fragment
        float4 _pad_cb0[64];
        float4 _uCB0_11;
        float4 _uCB0_8;
        cbuffer UnityLighting : register(b0)
        {
        };
        Texture2D _t0;
        Texture2DArray<float> _t1;
        Texture2DArray<float> _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        
        struct VS_IN
        {
        	float3 texcoord : TEXCOORD;
        	float4 texccoord3 : TEXCCOORD3;
        };
        
        struct VS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texccoord3 : TEXCCOORD3;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t5;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float2 t0 = (i.texccoord3.xy * (_pad_cb0[8].zw - 1) + 0.5) * _pad_cb0[8].xy;
        	float3 t1 = _t0.Sample(sampler_t0, (i.texccoord3.xy / _pad_cb0[16].zw + 0.5) * _pad_cb0[16].xy).xyz;
        	float3 t2 = 2 * t1 - 1;
        	float4 t3 = _t3.Sample(sampler_t3, t0).wxyz;
        	bool t4 = t3.y >= 0;
        	float3 t5 = t4 ? float3(t3.y, 0, 0) : float3(0, t4 ? float2(t3.y, 0) : float2(0, t4 ? t3.y : 0));
        	bool3 t6 = t3.z >= t5;
        	float t7 = t4 ? 0 : t4 ? t3.y : 0;
        	bool t8 = t3.z >= t7;
        	float4 t9 = _t4.Sample(sampler_t4, t0).wxyz;
        	float4 t10 = float4(t6.z ? float2(t5.z, t3.z) : float2(t8 ? t3.z : t7, t5.z), t3.z >= t5.z, t6.z ? 0 : t8 ? 1 : t4 ? 0.0 : 0.0);
        	float4 t11 = t6.x ? float4(t3.z, 1, t5.xy) : float4(t5.x, t4 ? 0.0 : 0.0, t6.y ? float2(t3.z, t5.y) : float2(t5.y, t10.y));
        	bool3 t12 = t3.w >= t11.xzw;
        	float4 t13 = float4(t6.y ? t5.z : t10.x, t3.z >= t5.y, t6.y ? 0 : t10.zw);
        	float3 t14 = t6.x ? float3(t5.z, 0, 0) : t13.xzy;
        	bool t15 = t3.w >= t14.x;
        	float4 t16 = t12.z ? float4(t11.w, t3.w, 2, t14.y) : float4(t15 ? t3.w : t14.x, t11.w, t14.y, t15 ? 2 : t6.x ? 0 : t13.w);
        	float4 t17 = t12.x ? float4(t3.w, 2, t11.xz) : float4(t11.xy, t12.y ? float2(t3.w, t11.z) : float2(t11.z, t16.y));
        	bool3 t18 = t3.x >= t17.xzw;
        	float4 t19 = t12.y ? float4(t11.w, 2, t14.zy) : float4(t16.x, t14.z, t16.zw);
        	float3 t20 = t12.x ? float3(t11.w, t14.z, t11.y) : t19.xzy;
        	bool t21 = t3.x >= t20.x;
        	float4 t22 = t18.z ? float4(t17.w, t3.x, 3, t20.y) : float4(t21 ? t3.x : t20.x, t17.w, t20.y, t21 ? 3 : t12.x ? t14.y : t19.w);
        	float4 t23 = t18.x ? float4(t3.x, 3, t17.xz) : float4(t17.xy, t18.y ? float2(t3.x, t17.z) : float2(t17.z, t22.y));
        	bool3 t24 = t9.y >= t23.xzw;
        	float4 t25 = t18.y ? float4(t17.w, 3, t20.zy) : float4(t22.x, t20.z, t22.zw);
        	float3 t26 = t18.x ? float3(t17.w, t20.z, t17.y) : t25.xzy;
        	bool t27 = t9.y >= t26.x;
        	float4 t28 = t24.z ? float4(t23.w, t9.y, 4, t26.y) : float4(t27 ? t9.y : t26.x, t23.w, t26.y, t27 ? 4 : t18.x ? t20.y : t25.w);
        	float4 t29 = t24.x ? float4(t9.y, 4, t23.xz) : float4(t23.xy, t24.y ? float2(t9.y, t23.z) : float2(t23.z, t28.y));
        	bool3 t30 = t9.z >= t29.xzw;
        	float4 t31 = t24.y ? float4(t23.w, 4, t26.zy) : float4(t28.x, t26.z, t28.zw);
        	float3 t32 = t24.x ? float3(t23.w, t26.z, t23.y) : t31.xzy;
        	bool t33 = t9.z >= t32.x;
        	float4 t40 = t30.z ? float4(t29.w, t9.z, 5, t32.y) : float4(t33 ? t9.z : t32.x, t29.w, t32.y, t33 ? 5 : t24.x ? t26.y : t31.w);
        	float4 t41 = t30.x ? float4(t9.z, 5, t29.xz) : float4(t29.xy, t30.y ? float2(t9.z, t29.z) : float2(t29.z, t40.y));
        	bool3 t42 = t9.w >= t41.xzw;
        	float4 t43 = t30.y ? float4(t29.w, 5, t32.zy) : float4(t40.x, t32.z, t40.zw);
        	float3 t44 = t30.x ? float3(t29.w, t32.z, t29.y) : t43.xzy;
        	bool t45 = t9.w >= t44.x;
        	float4 t46 = t42.z ? float4(t41.w, t9.w, 6, t44.y) : float4(t45 ? t9.w : t44.x, t41.w, t44.y, t45 ? 6 : t30.x ? t32.y : t43.w);
        	float4 t47 = t42.x ? float4(t9.w, 6, t41.xz) : float4(t41.xy, t42.y ? float2(t9.w, t41.z) : float2(t41.z, t46.y));
        	bool3 t48 = t9.x >= t47.xzw;
        	float t49 = t48.x ? t9.x : t47.x;
        	bool t50 = 0 >= t49;
        	float2 t51 = t50 ? float2(1, 0) : float2(t49, t48.x ? t47.x : t48.y ? t9.x : t47.z);
        	float4 t52 = t42.y ? float4(t41.w, 6, t44.zy) : float4(t46.x, t44.z, t46.zw);
        	float3 t53 = t42.x ? float3(t41.wy, t44.z) : t52.xyz;
        	bool t54 = t9.x >= t53.x;
        	float4 t55 = t48.z ? float4(t9.x, t47.w, 7, t53.z) : float4(t47.w, t54 ? t9.x : t53.x, t53.z, t54 ? 7 : t42.x ? t44.y : t52.w);
        	float2 t56 = float2(1, 0);
        	float t35 = normalize(t2).x;
        	float2 t57 = float2(-t35, 0);
        	float t34 = normalize(t2).y;
        	float t37 = normalize(t2).z;
        	float4 t58 = t48.x ? float4(7, t47.y, t53.yz) : float4(t47.y, t48.y ? float3(7, t53.yz) : float3(t53.y, t55.zw));
        	int t59 = (int)round(_pad_cb0[11].x);
        	float2 t36 = t50 ? 0 : t48.x ? t47.zw : t48.y ? t47.zw : t55.xy;
        	float3 t38 = float3(t34, t57.x, 0) / length(float2(t34, t57.x));
        	float t39 = 1 / length(float4(t51, t36));
        	float3 t60 = normalize(cross(float3(t35, t34, t37), t38));
        	float2 t61 = i.texccoord3.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float4 t62 = float4(t51, t36) * t39;
        	if (t59 == (int)t58.x) {
        		discard;
        	} else {
        		float3 t63 = 1 / max(t62.x + t62.zyy + t36.yyx * t39, 0.00100000005);
        		bool3 t64 = t59 == (int3)t58.yzw && t62.yzw > 0;
        		t62 = t64.x ? float4(t63.x * t62.x, 0, t63.x * t62.zw) : t64.y ? float4(t63.y * t62.xy, 0, t63.y * t62.w) : t64.z ? float4(t63.z * t62.xyz, 0) : t62;
        	}
        	float4 t85 = 0.100000001 * _pad_cb0[12].xyxy;
        	float3 t86 = pow(abs(float3(t35, t34, t37)), abs(_pad_cb0[11].z));
        	float t87 = 1 / max(t86.y + t86.x + t86.z, 0.00100000005);
        	float3 t88 = t86 * t87;
        	float2 t66;
        	t66.x = t35 < 0 ? -1.0 : 1.0;
        	float t65 = t34 < 0 ? -1.0 : 1.0;
        	t66.y = t37 < 0 ? 1.0 : -1.0;
        	float t89 = t37 < 0 ? -1.0 : 1.0;
        	float t67 = t65 * (_pad_cb0[12].z - t85.z * i.texcoord.x);
        	float t82 = ddy(t67);
        	float t84 = ddx(t67);
        	float t68 = t85.w * i.texcoord.z + _pad_cb0[12].w;
        	float t81 = ddy(t68);
        	float t83 = ddx(t68);
        	float t69 = t66.x * (i.texcoord.z * t85.x + _pad_cb0[12].z);
        	float t78 = ddy(t69);
        	float t80 = ddx(t69);
        	float t71 = t66.y * (i.texcoord.x * t85.z + _pad_cb0[12].z);
        	float t74 = ddy(t71);
        	float t76 = ddx(t71);
        	float4 t90 = float4(dot((float4)t84, t62), dot((float4)t83, t62), dot((float4)t82, t62), dot((float4)t81, t62));
        	float t70 = i.texcoord.y * t85.y + _pad_cb0[12].w;
        	float t77 = ddy(t70);
        	float t79 = ddx(t70);
        	float t72 = i.texcoord.y * t85.w + _pad_cb0[12].w;
        	float t73 = ddy(t72);
        	float t75 = ddx(t72);
        	float4 t91 = float4(dot((float4)t80, t62), dot((float4)t79, t62), dot((float4)t78, t62), dot((float4)t77, t62));
        	float4 t92 = float4(dot((float4)t76, t62), dot((float4)t75, t62), dot((float4)t74, t62), dot((float4)t73, t62));
        	float4 t93;
        	if (t88.x > 0.00100000005) {
        		t93 = _t1.SampleGrad(sampler_t1, float3(t69, t70, t58.x), t91.xyx, t91.zwz);
        	} else {
        		t93 = 0;
        	}
        	float4 t94;
        	if (t88.y > 0.00100000005) {
        		t94 = _t1.SampleGrad(sampler_t1, float3(t67, t68, t58.x), t90.xyx, t90.zwz);
        	} else {
        		t94 = 0;
        	}
        	float4 t95;
        	if (t88.z > 0.00100000005) {
        		t95 = _t1.SampleGrad(sampler_t1, float3(t71, t72, t58.x), t92.xyx, t92.zwz);
        	} else {
        		t95 = 0;
        	}
        	t93 = float4(dot(float3(t93.x, t88.y, t95.x), float3(t88.x, t94.x, t88.z)), dot(float3(t93.y, t88.y, t95.y), float3(t88.x, t94.y, t88.z)), dot(float3(t93.z, t88.y, t95.z), float3(t88.x, t94.z, t88.z)), dot(float3(t93.w, t88.y, t95.w), float3(t88.x, t94.w, t88.z)));
        	float4 t96;
        	if (t62.y > 0) {
        		if (t88.x > 0.00100000005) {
        			t96 = _t1.SampleGrad(sampler_t1, float3(t69, t70, t58.y), t91.xyx, t91.zwz);
        		} else {
        			t96 = 0;
        		}
        		float4 t97;
        		if (t88.y > 0.00100000005) {
        			t97 = _t1.SampleGrad(sampler_t1, float3(t67, t68, t58.y), t90.xyx, t90.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t88.z > 0.00100000005) {
        			t98 = _t1.SampleGrad(sampler_t1, float3(t71, t72, t58.y), t92.xyx, t92.zwz);
        		} else {
        			t98 = 0;
        		}
        		t96 = float4(dot(float3(t96.x, t88.y, t98.x), float3(t88.x, t97.x, t88.z)), dot(float3(t96.y, t88.y, t98.y), float3(t88.x, t97.y, t88.z)), dot(float3(t96.z, t88.y, t98.z), float3(t88.x, t97.z, t88.z)), dot(float3(t96.w, t88.y, t98.w), float3(t88.x, t97.w, t88.z)));
        	} else {
        		t96 = 0;
        	}
        	float4 t99;
        	if (t62.z > 0) {
        		if (t88.x > 0.00100000005) {
        			t99 = _t1.SampleGrad(sampler_t1, float3(t69, t70, t58.z), t91.xyx, t91.zwz);
        		} else {
        			t99 = 0;
        		}
        		float4 t100;
        		if (t88.y > 0.00100000005) {
        			t100 = _t1.SampleGrad(sampler_t1, float3(t67, t68, t58.z), t90.xyx, t90.zwz);
        		} else {
        			t100 = 0;
        		}
        		float4 t101;
        		if (t88.z > 0.00100000005) {
        			t101 = _t1.SampleGrad(sampler_t1, float3(t71, t72, t58.z), t92.xyx, t92.zwz);
        		} else {
        			t101 = 0;
        		}
        		t99 = float4(dot(float3(t99.x, t88.y, t101.x), float3(t88.x, t100.x, t88.z)), dot(float3(t99.y, t88.y, t101.y), float3(t88.x, t100.y, t88.z)), dot(float3(t99.z, t88.y, t101.z), float3(t88.x, t100.z, t88.z)), dot(float3(t99.w, t88.y, t101.w), float3(t88.x, t100.w, t88.z)));
        	} else {
        		t99 = 0;
        	}
        	float4 t102;
        	if (t62.w > 0) {
        		if (t88.x > 0.00100000005) {
        			t102 = _t1.SampleGrad(sampler_t1, float3(t69, t70, t58.w), t91.xyx, t91.zwz);
        		} else {
        			t102 = 0;
        		}
        		float4 t103;
        		if (t88.y > 0.00100000005) {
        			t103 = _t1.SampleGrad(sampler_t1, float3(t67, t68, t58.w), t90.xyx, t90.zwz);
        		} else {
        			t103 = 0;
        		}
        		float4 t104;
        		if (t88.z > 0.00100000005) {
        			t104 = _t1.SampleGrad(sampler_t1, float3(t71, t72, t58.w), t92.xyx, t92.zwz);
        		} else {
        			t104 = 0;
        		}
        		t102 = float4(dot(float3(t102.x, t88.y, t104.x), float3(t88.x, t103.x, t88.z)), dot(float3(t102.y, t88.y, t104.y), float3(t88.x, t103.y, t88.z)), dot(float3(t102.z, t88.y, t104.z), float3(t88.x, t103.z, t88.z)), dot(float3(t102.w, t88.y, t104.w), float3(t88.x, t103.w, t88.z)));
        	} else {
        		t102 = 0;
        	}
        	float t105 = max(max(t102.w, 0.00100000005) * t62.w, max(max(max(t99.w, 0.00100000005) * t62.z, max(t96.w, 0.00100000005) * t62.y), max(t93.w, 0.00100000005) * t62.x));
        	float t106 = max(t105 * _pad_cb0[7].x, 0.0000999999975);
        	float t107 = 1 / t106;
        	float t108 = t105 - t106;
        	float4 t109 = saturate(t107 * (max(float4(t93.w, t96.w, t99.w, t102.w), 0.00100000005) * t62 - t108));
        	float t110 = 1 / max(t109.y + t109.x + t109.z + t109.w, 0.00100000005);
        	t62 = t109 * t110;
        	float4 t111;
        	if (t88.x > 0.00100000005) {
        		t111 = _t2.SampleGrad(sampler_t2, float3(t69, t70, t58.x), t91.xyx, t91.zwz).wyxz;
        	} else {
        		t111 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t112;
        	if (t88.y > 0.00100000005) {
        		t112 = _t2.SampleGrad(sampler_t2, float3(t67, t68, t58.x), t90.xyx, t90.zwz).wyxz;
        	} else {
        		t112 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t113;
        	if (t88.z > 0.00100000005) {
        		t113 = _t2.SampleGrad(sampler_t2, float3(t71, t72, t58.x), t92.xyx, t92.zwz).wyxz;
        	} else {
        		t113 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t123 = 2 * t113.xy - 1;
        	float t124 = t66.y * t123.x;
        	float2 t126 = 2 * t111.xy - 1;
        	float t127 = t66.x * t126.x;
        	float2 t129 = 2 * t112.xy - 1;
        	float t122 = t37;
        	float t121 = t34;
        	float t120 = abs(t35) + 1;
        	float t128 = t122 * -t127 + t121 * -t126.y + t120;
        	float t119 = t35;
        	float t118 = t37;
        	float t117 = abs(t34) + 1;
        	float t130 = t119 * (t65 * t129.x) + t118 * -t129.y + t117;
        	float t116 = t35;
        	float t115 = t34;
        	float t114 = abs(t37) + 1;
        	float t125 = t116 * -t124 + t115 * -t123.y + t114;
        	float2 t131 = float2(t66.x * (t128 * t120 / t120 - 1) * t88.x + t88.y * (t130 * t119 / t117 - t65 * t129.x) + (t125 * t116 / t114 - t124) * t88.z, (t128 * t121 / t120 - t126.y) * t88.x + t88.y * (t65 * (t130 * t117 / t117 - 1)) + (t125 * t115 / t114 - t123.y) * t88.z);
        	float4 t132 = float4(t38.x * t131.x + t38.y * t131.y, -t60.x * t131.x - t60.y * t131.y - t60.z * ((t128 * t122 / t120 - t127) * t88.x + t88.y * (t130 * t118 / t117 - t129.y) + t89 * (t125 * t114 / t114 - 1) * t88.z), dot(float3(t111.z, t88.y, t113.z), float3(t88.x, t112.z, t88.z)), dot(float3(t111.w, t88.y, t113.w), float3(t88.x, t112.w, t88.z)));
        	float4 t133;
        	if (t62.y > 0) {
        		float4 t134;
        		if (t88.x > 0.00100000005) {
        			t134 = _t2.SampleGrad(sampler_t2, float3(t69, t70, t58.y), t91.xyx, t91.zwz).wyxz;
        		} else {
        			t134 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t135;
        		if (t88.y > 0.00100000005) {
        			t135 = _t2.SampleGrad(sampler_t2, float3(t67, t68, t58.y), t90.xyx, t90.zwz).wyxz;
        		} else {
        			t135 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t136;
        		if (t88.z > 0.00100000005) {
        			t136 = _t2.SampleGrad(sampler_t2, float3(t71, t72, t58.y), t92.xyx, t92.zwz).wyxz;
        		} else {
        			t136 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t137 = 2 * t136.xy - 1;
        		float t138 = t66.y * t137.x;
        		float t139 = t116 * -t138 + t115 * -t137.y + t114;
        		float2 t140 = 2 * t134.xy - 1;
        		float t141 = t66.x * t140.x;
        		float t142 = t122 * -t141 + t121 * -t140.y + t120;
        		float2 t143 = 2 * t135.xy - 1;
        		float t144 = t119 * (t65 * t143.x) + t118 * -t143.y + t117;
        		float2 t145 = float2(t66.x * (t142 * t120 / t120 - 1) * t88.x + t88.y * (t144 * t119 / t117 - t65 * t143.x) + (t139 * t116 / t114 - t138) * t88.z, (t142 * t121 / t120 - t140.y) * t88.x + t88.y * (t65 * (t144 * t117 / t117 - 1)) + (t139 * t115 / t114 - t137.y) * t88.z);
        		t133 = float4(t38.x * t145.x + t38.y * t145.y, -t60.x * t145.x - t60.y * t145.y - t60.z * ((t142 * t122 / t120 - t141) * t88.x + t88.y * (t144 * t118 / t117 - t143.y) + t89 * (t139 * t114 / t114 - 1) * t88.z), dot(float3(t134.z, t88.y, t136.z), float3(t88.x, t135.z, t88.z)), dot(float3(t134.w, t88.y, t136.w), float3(t88.x, t135.w, t88.z)));
        	} else {
        		t133 = float4(0, 0, 0, 1);
        	}
        	float4 t146;
        	if (t62.z > 0) {
        		float4 t147;
        		if (t88.x > 0.00100000005) {
        			t147 = _t2.SampleGrad(sampler_t2, float3(t69, t70, t58.z), t91.xyx, t91.zwz).wyxz;
        		} else {
        			t147 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t148;
        		if (t88.y > 0.00100000005) {
        			t148 = _t2.SampleGrad(sampler_t2, float3(t67, t68, t58.z), t90.xyx, t90.zwz).wyxz;
        		} else {
        			t148 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t149;
        		if (t88.z > 0.00100000005) {
        			t149 = _t2.SampleGrad(sampler_t2, float3(t71, t72, t58.z), t92.xyx, t92.zwz).wyxz;
        		} else {
        			t149 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t150 = 2 * t149.xy - 1;
        		float t151 = t66.y * t150.x;
        		float t152 = t116 * -t151 + t115 * -t150.y + t114;
        		float2 t153 = 2 * t147.xy - 1;
        		float t154 = t66.x * t153.x;
        		float t155 = t122 * -t154 + t121 * -t153.y + t120;
        		float2 t156 = 2 * t148.xy - 1;
        		float t157 = t119 * (t65 * t156.x) + t118 * -t156.y + t117;
        		float2 t158 = float2(t66.x * (t155 * t120 / t120 - 1) * t88.x + t88.y * (t157 * t119 / t117 - t65 * t156.x) + (t152 * t116 / t114 - t151) * t88.z, (t155 * t121 / t120 - t153.y) * t88.x + t88.y * (t65 * (t157 * t117 / t117 - 1)) + (t152 * t115 / t114 - t150.y) * t88.z);
        		t146 = float4(t38.x * t158.x + t38.y * t158.y, -t60.x * t158.x - t60.y * t158.y - t60.z * ((t155 * t122 / t120 - t154) * t88.x + t88.y * (t157 * t118 / t117 - t156.y) + t89 * (t152 * t114 / t114 - 1) * t88.z), dot(float3(t147.z, t88.y, t149.z), float3(t88.x, t148.z, t88.z)), dot(float3(t147.w, t88.y, t149.w), float3(t88.x, t148.w, t88.z)));
        	} else {
        		t146 = float4(0, 0, 0, 1);
        	}
        	float4 t159;
        	if (t62.w > 0) {
        		float4 t160;
        		if (t88.x > 0.00100000005) {
        			t160 = _t2.SampleGrad(sampler_t2, float3(t69, t70, t58.w), t91.xyx, t91.zwz).wyxz;
        		} else {
        			t160 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t161;
        		if (t88.y > 0.00100000005) {
        			t161 = _t2.SampleGrad(sampler_t2, float3(t67, t68, t58.w), t90.xyx, t90.zwz).wyxz;
        		} else {
        			t161 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t162;
        		if (t88.z > 0.00100000005) {
        			t162 = _t2.SampleGrad(sampler_t2, float3(t71, t72, t58.w), t92.xyx, t92.zwz).wyxz;
        		} else {
        			t162 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t163 = 2 * t162.xy - 1;
        		float t164 = t66.y * t163.x;
        		float t165 = t116 * -t164 + t115 * -t163.y + t114;
        		float2 t166 = 2 * t160.xy - 1;
        		float t167 = t66.x * t166.x;
        		float t168 = t122 * -t167 + t121 * -t166.y + t120;
        		float2 t169 = 2 * t161.xy - 1;
        		float t170 = t119 * (t65 * t169.x) + t118 * -t169.y + t117;
        		float2 t171 = float2(t66.x * (t168 * t120 / t120 - 1) * t88.x + t88.y * (t170 * t119 / t117 - t65 * t169.x) + (t165 * t116 / t114 - t164) * t88.z, (t168 * t121 / t120 - t166.y) * t88.x + t88.y * (t65 * (t170 * t117 / t117 - 1)) + (t165 * t115 / t114 - t163.y) * t88.z);
        		t159 = float4(t38.x * t171.x + t38.y * t171.y, -t60.x * t171.x - t60.y * t171.y - t60.z * ((t168 * t122 / t120 - t167) * t88.x + t88.y * (t170 * t118 / t117 - t169.y) + t89 * (t165 * t114 / t114 - 1) * t88.z), dot(float3(t160.z, t88.y, t162.z), float3(t88.x, t161.z, t88.z)), dot(float3(t160.w, t88.y, t162.w), float3(t88.x, t161.w, t88.z)));
        	} else {
        		t159 = float4(0, 0, 0, 1);
        	}
        	float t172 = _t1.SampleLevel(sampler_t1, float3(t61, t58.x), 11).x;
        	float t173 = _t2.SampleLevel(sampler_t2, float3(t61, t58.x), 11).x;
        	float t174 = saturate(t172 + 2) * saturate(t173 + 2);
        	float3 t175 = _t5.SampleLevel(sampler_t5, float2(t58.w, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t176 = _t5.SampleLevel(sampler_t5, float2(t58.x, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t177 = _t5.SampleLevel(sampler_t5, float2(t58.y, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float3 t178 = _t5.SampleLevel(sampler_t5, float2(t58.z, 1.5) * _pad_cb0[10].xy, 0).xyz;
        	float4 t179 = t132 * t62.x + t62.y * t133 + t146 * t62.z;
        	float2 t180 = t159.xy * t62.w + t179.xy;
        	float3 t181 = t174 * float3(t180, sqrt(1 - min(dot(t180, t180), 1)));
        	float3 t182 = normalize(t181.x * t38 - t60 * t181.y + t181.z * float3(t35, t34, t37));
        	o.sv_target = float4(0.959999979 * (t174 * (t176 * t93.xyz * t62.x + t62.y * (t177 * t96.xyz) + t178 * t99.xyz * t62.z + t175 * t102.xyz * t62.w)), t159.w * t62.w + t179.w);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, t159.z * t62.w + t179.z);
        	o.sv_target2 = float4(0.5 * t182 + 0.5, 1);
        	o.sv_target3 = 1;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = (i.texccoord3.xy * (_uCB0_8.zw - 1) + 0.5) * _uCB0_8.xy;
        	float4 t1 = _t0.Sample(sampler_t0, t0).zxwy;
        	float t2 = t1.y >= 0 ? t1.y : 0;
        	float t3 = t1.w >= t2 ? t1.w : t2;
        	bool t4 = t1.x >= t3;
        	float t5 = t4 ? t1.x : t3;
        	bool t6 = t1.z >= t5;
        	float t7 = t6 ? t1.z : t5;
        	float4 t8 = _t1.Sample(sampler_t1, t0).zxyw;
        	bool t9 = t8.y >= t7;
        	float t10 = t9 ? t8.y : t7;
        	bool t11 = t8.z >= t10;
        	float t12 = t11 ? t8.z : t10;
        	bool t13 = t8.x >= t12;
        	if ((int)round(_uCB0_11.x) == (t8.w >= (t13 ? t8.x : t12) ? 7 : (int)(t13 ? 6 : t11 ? 5 : t9 ? 4 : t6 ? 3 : t4 ? 2 : step(t2, t1.w)))) {
        		discard;
        	}
        	return 0;
        }
        
        ENDHLSL
    }
}
}
