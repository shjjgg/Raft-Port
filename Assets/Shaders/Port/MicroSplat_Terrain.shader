// subshader 0 tags: [('IGNOREPROJECTOR', 'False'), ('QUEUE', 'Geometry+100'), ('RenderType', 'Opaque'), ('SplatCount', '8'), ('TerrainCompatible', 'true')]
// subshader 0: 装配 4/4 个 pass
Shader "MicroSplat/Terrain"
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
        Texture2DArray _t3;
        Texture2DArray _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        
        
        
        
        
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
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	float3 t1 = mul(i.normal, (float3x3)unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = mul(i.position, (float4x3)unity_ObjectToWorld);
        	o.texcoord1 = normalize(t1);
        	o.texcoord2 = float4(normalize(t1).y);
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
        	float3 t3 = t2 ? float3(t1.y.xyz) : float3(0.xyz);
        	bool3 t4 = t1.z >= t3;
        	float t5 = t2 ? 0 : t2 ? t1.y : 0;
        	bool t6 = t1.z >= t5;
        	float4 t7 = _t6.Sample(sampler_t6, t0).wxyz;
        	float4 t8 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z));
        	float4 t9 = t4.x ? float4(t1.z) : float4(t3.x,t2 ? 0.0 : 0.0.x);
        	bool3 t10 = t1.w >= t9.xzw;
        	float4 t11 = float4(t4.y ? t3.z : t8.x);
        	float3 t12 = t4.x ? float3(t3.z) : t11.xzy;
        	bool t13 = t1.w >= t12.x;
        	float4 t14 = t10.z ? float4(t9.w) : float4(t13 ? t1.w : t12.x);
        	float4 t15 = t10.x ? float4(t1.w) : float4(t9.xy);
        	bool3 t16 = t1.x >= t15.xzw;
        	float4 t17 = t10.y ? float4(t9.w) : float4(t14.x);
        	float3 t18 = t10.x ? float3(t9.w.xyz) : t17.xzy;
        	bool t19 = t1.x >= t18.x;
        	float4 t20 = t16.z ? float4(t15.w) : float4(t19 ? t1.x : t18.x);
        	float4 t21 = t16.x ? float4(t1.x) : float4(t15.xy);
        	bool3 t22 = t7.y >= t21.xzw;
        	float4 t23 = t16.y ? float4(t15.w) : float4(t20.x);
        	float3 t24 = t16.x ? float3(t15.w.xyz) : t23.xzy;
        	bool t25 = t7.y >= t24.x;
        	float4 t26 = t22.z ? float4(t21.w) : float4(t25 ? t7.y : t24.x);
        	float4 t27 = t22.x ? float4(t7.y) : float4(t21.xy);
        	bool3 t28 = t7.z >= t27.xzw;
        	float4 t29 = t22.y ? float4(t21.w) : float4(t26.x);
        	float3 t30 = t22.x ? float3(t21.w.xyz) : t29.xzy;
        	bool t31 = t7.z >= t30.x;
        	float4 t32 = t28.z ? float4(t27.w) : float4(t31 ? t7.z : t30.x);
        	float4 t37 = t28.x ? float4(t7.z) : float4(t27.xy);
        	bool3 t38 = t7.w >= t37.xzw;
        	float4 t39 = t28.y ? float4(t27.w) : float4(t32.x);
        	float3 t40 = t28.x ? float3(t27.w.xyz) : t39.xzy;
        	bool t41 = t7.w >= t40.x;
        	float4 t42 = t38.z ? float4(t37.w) : float4(t41 ? t7.w : t40.x);
        	float4 t43 = t38.x ? float4(t7.w) : float4(t37.xy);
        	bool3 t44 = t7.x >= t43.xzw;
        	float t45 = t44.x ? t7.x : t43.x;
        	bool t46 = 0 >= t45;
        	float2 t47 = t46 ? float2(1.xy) : float2(t45,t44.x ? t43.x : t44.y ? t7.x : t43.z.x);
        	float4 t48 = t38.y ? float4(t37.w) : float4(t42.x);
        	float3 t49 = t38.x ? float3(t37.wy.xyz) : t48.xyz;
        	bool t50 = t7.x >= t49.x;
        	float4 t51 = t44.z ? float4(t7.x) : float4(t43.w);
        	float2 t52 = float2(1.xy);
        	float4 t53 = t44.x ? float4(7) : float4(t43.y);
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
        		t58 = t60.x ? float4(t59.x * t58.x,0.x) : t60.y ? float4(t59.y * t58.xy,0.x) : t60.z ? float4(t59.z * t58.xyz,0.x) : t58;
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
        	float4 t87 = float4(dot((float4)t81, t58));
        	float t66 = i.texcoord.y * t82.y + _pad_cb0[12].w;
        	float t74 = ddy(t66);
        	float t76 = ddx(t66);
        	float t68 = i.texcoord.y * t82.w + _pad_cb0[12].w;
        	float t70 = ddy(t68);
        	float t72 = ddx(t68);
        	float4 t88 = float4(dot((float4)t77, t58));
        	float4 t89 = float4(dot((float4)t73, t58));
        	float4 t90;
        	if (t86.x > 0.00100000005) {
        		t90 = _t3.SampleGrad(sampler_t3, float3(t65,t66,t53.x.x), t88.xyx, t88.zwz);
        	} else {
        		t90 = 0;
        	}
        	float4 t91;
        	if (t86.y > 0.00100000005) {
        		t91 = _t3.SampleGrad(sampler_t3, float3(t63,t64,t53.x.x), t87.xyx, t87.zwz);
        	} else {
        		t91 = 0;
        	}
        	float4 t92;
        	if (t86.z > 0.00100000005) {
        		t92 = _t3.SampleGrad(sampler_t3, float3(t67,t68,t53.x.x), t89.xyx, t89.zwz);
        	} else {
        		t92 = 0;
        	}
        	t90 = float4(dot(float3(t90.x, t86.y, t92.x), float3(t86.x, t91.x, t86.z)));
        	float4 t93;
        	if (t58.y > 0) {
        		if (t86.x > 0.00100000005) {
        			t93 = _t3.SampleGrad(sampler_t3, float3(t65,t66,t53.y.x), t88.xyx, t88.zwz);
        		} else {
        			t93 = 0;
        		}
        		float4 t94;
        		if (t86.y > 0.00100000005) {
        			t94 = _t3.SampleGrad(sampler_t3, float3(t63,t64,t53.y.x), t87.xyx, t87.zwz);
        		} else {
        			t94 = 0;
        		}
        		float4 t95;
        		if (t86.z > 0.00100000005) {
        			t95 = _t3.SampleGrad(sampler_t3, float3(t67,t68,t53.y.x), t89.xyx, t89.zwz);
        		} else {
        			t95 = 0;
        		}
        		t93 = float4(dot(float3(t93.x, t86.y, t95.x), float3(t86.x, t94.x, t86.z)));
        	} else {
        		t93 = 0;
        	}
        	float4 t96;
        	if (t58.z > 0) {
        		if (t86.x > 0.00100000005) {
        			t96 = _t3.SampleGrad(sampler_t3, float3(t65,t66,t53.z.x), t88.xyx, t88.zwz);
        		} else {
        			t96 = 0;
        		}
        		float4 t97;
        		if (t86.y > 0.00100000005) {
        			t97 = _t3.SampleGrad(sampler_t3, float3(t63,t64,t53.z.x), t87.xyx, t87.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t86.z > 0.00100000005) {
        			t98 = _t3.SampleGrad(sampler_t3, float3(t67,t68,t53.z.x), t89.xyx, t89.zwz);
        		} else {
        			t98 = 0;
        		}
        		t96 = float4(dot(float3(t96.x, t86.y, t98.x), float3(t86.x, t97.x, t86.z)));
        	} else {
        		t96 = 0;
        	}
        	float4 t99;
        	if (t58.w > 0) {
        		if (t86.x > 0.00100000005) {
        			t99 = _t3.SampleGrad(sampler_t3, float3(t65,t66,t53.w.x), t88.xyx, t88.zwz);
        		} else {
        			t99 = 0;
        		}
        		float4 t100;
        		if (t86.y > 0.00100000005) {
        			t100 = _t3.SampleGrad(sampler_t3, float3(t63,t64,t53.w.x), t87.xyx, t87.zwz);
        		} else {
        			t100 = 0;
        		}
        		float4 t101;
        		if (t86.z > 0.00100000005) {
        			t101 = _t3.SampleGrad(sampler_t3, float3(t67,t68,t53.w.x), t89.xyx, t89.zwz);
        		} else {
        			t101 = 0;
        		}
        		t99 = float4(dot(float3(t99.x, t86.y, t101.x), float3(t86.x, t100.x, t86.z)));
        	} else {
        		t99 = 0;
        	}
        	float t102 = max(max(t99.w, 0.00100000005) * t58.w, max(max(max(t96.w, 0.00100000005) * t58.z, max(t93.w, 0.00100000005) * t58.y), max(t90.w, 0.00100000005) * t58.x));
        	float t103 = max(t102 * _pad_cb0[7].x, 0.0000999999975);
        	float t104 = 1 / t103;
        	float t105 = t102 - t103;
        	float4 t106 = saturate(t104 * (max(float4(t90.w), 0.00100000005) * t58 - t105));
        	float t107 = 1 / max(t106.y + t106.x + t106.z + t106.w, 0.00100000005);
        	t58 = t106 * t107;
        	float4 t108;
        	if (t86.x > 0.00100000005) {
        		t108 = _t4.SampleGrad(sampler_t4, float3(t65,t66,t53.x.x), t88.xyx, t88.zwz).wyxz;
        	} else {
        		t108 = float4(0.5);
        	}
        	float4 t109;
        	if (t86.y > 0.00100000005) {
        		t109 = _t4.SampleGrad(sampler_t4, float3(t63,t64,t53.x.x), t87.xyx, t87.zwz).wyxz;
        	} else {
        		t109 = float4(0.5);
        	}
        	float4 t110;
        	if (t86.z > 0.00100000005) {
        		t110 = _t4.SampleGrad(sampler_t4, float3(t67,t68,t53.x.x), t89.xyx, t89.zwz).wyxz;
        	} else {
        		t110 = float4(0.5);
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
        	float3 t128 = float3(t62.x * (t122 * t117 / t117 - 1) * t86.x + t86.y * (t127 * t116 / t114 - t61 * t126.x) + (t125 * t113 / t111 - t124) * t86.z,(t122 * t118 / t117 - t120.y) * t86.x + t86.y * (t61 * (t127 * t114 / t114 - 1)) + (t125 * t112 / t111 - t123.y) * t86.z.x);
        	float4 t129 = float4(i.texcoord2.x * t128.x + i.texcoord2.y * t128.y + i.texcoord2.z * t128.z);
        	float4 t130;
        	if (t58.y > 0) {
        		float4 t131;
        		if (t86.x > 0.00100000005) {
        			t131 = _t4.SampleGrad(sampler_t4, float3(t65,t66,t53.y.x), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t131 = float4(0.5);
        		}
        		float4 t132;
        		if (t86.y > 0.00100000005) {
        			t132 = _t4.SampleGrad(sampler_t4, float3(t63,t64,t53.y.x), t87.xyx, t87.zwz).wyxz;
        		} else {
        			t132 = float4(0.5);
        		}
        		float4 t133;
        		if (t86.z > 0.00100000005) {
        			t133 = _t4.SampleGrad(sampler_t4, float3(t67,t68,t53.y.x), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t133 = float4(0.5);
        		}
        		float2 t134 = 2 * t131.xy - 1;
        		float t135 = t62.x * t134.x;
        		float t136 = t119 * -t135 + t118 * -t134.y + t117;
        		float2 t137 = 2 * t133.xy - 1;
        		float t138 = t62.y * t137.x;
        		float t139 = t113 * -t138 + t112 * -t137.y + t111;
        		float2 t140 = 2 * t132.xy - 1;
        		float t141 = t116 * (t61 * t140.x) + t115 * -t140.y + t114;
        		float3 t142 = float3(t62.x * (t136 * t117 / t117 - 1) * t86.x + t86.y * (t141 * t116 / t114 - t61 * t140.x) + (t139 * t113 / t111 - t138) * t86.z,(t136 * t118 / t117 - t134.y) * t86.x + t86.y * (t61 * (t141 * t114 / t114 - 1)) + (t139 * t112 / t111 - t137.y) * t86.z.x);
        		t130 = float4(i.texcoord2.x * t142.x + i.texcoord2.y * t142.y + i.texcoord2.z * t142.z);
        	} else {
        		t130 = float4(0);
        	}
        	float4 t143;
        	if (t58.z > 0) {
        		float4 t144;
        		if (t86.x > 0.00100000005) {
        			t144 = _t4.SampleGrad(sampler_t4, float3(t65,t66,t53.z.x), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t144 = float4(0.5);
        		}
        		float4 t145;
        		if (t86.y > 0.00100000005) {
        			t145 = _t4.SampleGrad(sampler_t4, float3(t63,t64,t53.z.x), t87.xyx, t87.zwz).wyxz;
        		} else {
        			t145 = float4(0.5);
        		}
        		float4 t146;
        		if (t86.z > 0.00100000005) {
        			t146 = _t4.SampleGrad(sampler_t4, float3(t67,t68,t53.z.x), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t146 = float4(0.5);
        		}
        		float2 t147 = 2 * t144.xy - 1;
        		float t148 = t62.x * t147.x;
        		float t149 = t119 * -t148 + t118 * -t147.y + t117;
        		float2 t150 = 2 * t146.xy - 1;
        		float t151 = t62.y * t150.x;
        		float t152 = t113 * -t151 + t112 * -t150.y + t111;
        		float2 t153 = 2 * t145.xy - 1;
        		float t154 = t116 * (t61 * t153.x) + t115 * -t153.y + t114;
        		float3 t155 = float3(t62.x * (t149 * t117 / t117 - 1) * t86.x + t86.y * (t154 * t116 / t114 - t61 * t153.x) + (t152 * t113 / t111 - t151) * t86.z,(t149 * t118 / t117 - t147.y) * t86.x + t86.y * (t61 * (t154 * t114 / t114 - 1)) + (t152 * t112 / t111 - t150.y) * t86.z.x);
        		t143 = float4(i.texcoord2.x * t155.x + i.texcoord2.y * t155.y + i.texcoord2.z * t155.z);
        	} else {
        		t143 = float4(0);
        	}
        	float4 t156;
        	if (t58.w > 0) {
        		float4 t157;
        		if (t86.x > 0.00100000005) {
        			t157 = _t4.SampleGrad(sampler_t4, float3(t65,t66,t53.w.x), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t157 = float4(0.5);
        		}
        		float4 t158;
        		if (t86.y > 0.00100000005) {
        			t158 = _t4.SampleGrad(sampler_t4, float3(t63,t64,t53.w.x), t87.xyx, t87.zwz).wyxz;
        		} else {
        			t158 = float4(0.5);
        		}
        		float4 t159;
        		if (t86.z > 0.00100000005) {
        			t159 = _t4.SampleGrad(sampler_t4, float3(t67,t68,t53.w.x), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t159 = float4(0.5);
        		}
        		float2 t160 = 2 * t157.xy - 1;
        		float t161 = t62.x * t160.x;
        		float t162 = t119 * -t161 + t118 * -t160.y + t117;
        		float2 t163 = 2 * t159.xy - 1;
        		float t164 = t62.y * t163.x;
        		float t165 = t113 * -t164 + t112 * -t163.y + t111;
        		float2 t166 = 2 * t158.xy - 1;
        		float t167 = t116 * (t61 * t166.x) + t115 * -t166.y + t114;
        		float3 t168 = float3(t62.x * (t162 * t117 / t117 - 1) * t86.x + t86.y * (t167 * t116 / t114 - t61 * t166.x) + (t165 * t113 / t111 - t164) * t86.z,(t162 * t118 / t117 - t160.y) * t86.x + t86.y * (t61 * (t167 * t114 / t114 - 1)) + (t165 * t112 / t111 - t163.y) * t86.z.x);
        		t156 = float4(i.texcoord2.x * t168.x + i.texcoord2.y * t168.y + i.texcoord2.z * t168.z);
        	} else {
        		t156 = float4(0);
        	}
        	float2 t169 = float2(dot(float4(t129.x, t58.y, t143.x, t156.x), float4(t58.x, t130.x, t58.zw)).xy);
        	float t170 = _t3.SampleLevel(sampler_t3, float3(t57,t53.x.x), 11).x;
        	float t171 = _t4.SampleLevel(sampler_t4, float3(t57,t53.x.x), 11).x;
        	float t172 = saturate(t170 + 2) * saturate(t171 + 2);
        	float3 t173 = _t7.SampleLevel(sampler_t7, float2(t53.w.xy) * _pad_cb0[10].xy, 0).xyz;
        	float3 t174 = _t7.SampleLevel(sampler_t7, float2(t53.x.xy) * _pad_cb0[10].xy, 0).xyz;
        	float3 t175 = _t7.SampleLevel(sampler_t7, float2(t53.y.xy) * _pad_cb0[10].xy, 0).xyz;
        	float3 t176 = _t7.SampleLevel(sampler_t7, float2(t53.z.xy) * _pad_cb0[10].xy, 0).xyz;
        	float3 t177 = t172 * (t174 * t90.xyz * t58.x + t58.y * (t175 * t93.xyz) + t176 * t96.xyz * t58.z + t173 * t99.xyz * t58.w);
        	float3 t178 = t172 * float3(t169,sqrt(1 - min(dot(t169, t169), 1)).x);
        	float2 t179 = float2(dot(float4(t129.z, t58.y, t143.z, t156.z), float4(t58.x, t130.z, t58.zw)).xy);
        	float4 t180;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t181 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord.x + i.texcoord.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord.z + _pad_cb4[4].xyz : i.texcoord) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t182 = max(0.25 * t181.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t180 = _t2.Sample(sampler_t2, float3(t182,t181.yz.xy));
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
        	float4 t189;
        	if (_pad_cb3[2].w > 0) {
        		float3 t190 = normalize(t187);
        		float3 t191 = t190 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord) / t190 : (_pad_cb3[1].xyz - i.texcoord) / t190;
        		float t192 = min(t191.z, min(t191.y, t191.x));
        		t189 = float4(i.texcoord - _pad_cb3[2].xyz + t190 * t192, 0);
        	} else {
        		t189 = float4(t187, 0);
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
        	return float4(0.959999979 * t177 * (t217 * t180.xyz) + t220 * (t180.xyz * t223) + t179.y * t197 * t212 * t207);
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
        // 变体来源: MicroSplat_Terrain.p0.48.Vertex + MicroSplat_Terrain.p0.100.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        
        
        
        
        
        
        
        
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
        	float3 texcoord8 : TEXCOORD8;
        	float4 texcoord9 : TEXCOORD9;
        };
        Texture2D _t0;
        Texture3D _t1;
        Texture2DArray _t2;
        Texture2DArray _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        
        
        
        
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
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t6;
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb1[0].xyz * i.normal.x + i.normal.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.normal.z;
        	float4 t1 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t2 = t1 + _pad_cb1[3];
        	float4 t3 = _pad_cb1[3] * i.position.w + t1;
        	o.sv_position = _uCB2_17 * t2.x + t2.y * _uCB2_18 + _uCB2_19 * t2.z + _uCB2_20 * t2.w;
        	o.texcoord = _pad_cb1[3].xyz * i.position.w + t1.xyz;
        	o.texcoord1 = normalize(t0);
        	o.texcoord2 = float4(normalize(t0).y);
        	o.texccoord3 = i.texcoord;
        	o.texcoord8 = _pad_cb0[4].xyz * t3.x + t3.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * t3.z + _pad_cb0[7].xyz * t3.w;
        	o.texcoord9 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t0 = (i.texccoord3.xy * (_pad_cb0[12].zw - 1) + 0.5) * _pad_cb0[12].xy;
        	float4 t1 = _t4.Sample(sampler_t4, t0).wxyz;
        	bool t2 = t1.y >= 0;
        	float3 t3 = t2 ? float3(t1.y.xyz) : float3(0.xyz);
        	bool3 t4 = t1.z >= t3;
        	float t5 = t2 ? 0 : t2 ? t1.y : 0;
        	bool t6 = t1.z >= t5;
        	float4 t7 = _t5.Sample(sampler_t5, t0).wxyz;
        	float4 t8 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z));
        	float4 t9 = t4.x ? float4(t1.z) : float4(t3.x);
        	bool3 t10 = t1.w >= t9.xzw;
        	float4 t11 = float4(t4.y ? t3.z : t8.x);
        	float3 t12 = t4.x ? float3(t3.z.xyz) : t11.xzy;
        	bool t13 = t1.w >= t12.x;
        	float4 t14 = t10.z ? float4(t9.w) : float4(t13 ? t1.w : t12.x);
        	float4 t15 = t10.x ? float4(t1.w) : float4(t9.xy);
        	bool3 t16 = t1.x >= t15.xzw;
        	float4 t17 = t10.y ? float4(t9.w) : float4(t14.x);
        	float3 t18 = t10.x ? float3(t9.w.xyz) : t17.xzy;
        	bool t19 = t1.x >= t18.x;
        	float4 t20 = t16.z ? float4(t15.w) : float4(t19 ? t1.x : t18.x);
        	float4 t21 = t16.x ? float4(t1.x) : float4(t15.xy);
        	bool3 t22 = t7.y >= t21.xzw;
        	float4 t23 = t16.y ? float4(t15.w) : float4(t20.x);
        	float3 t24 = t16.x ? float3(t15.w.xyz) : t23.xzy;
        	bool t25 = t7.y >= t24.x;
        	float4 t26 = t22.z ? float4(t21.w) : float4(t25 ? t7.y : t24.x);
        	float4 t27 = t22.x ? float4(t7.y) : float4(t21.xy);
        	bool3 t28 = t7.z >= t27.xzw;
        	float4 t29 = t22.y ? float4(t21.w) : float4(t26.x);
        	float3 t30 = t22.x ? float3(t21.w.xyz) : t29.xzy;
        	bool t31 = t7.z >= t30.x;
        	float4 t32 = t28.z ? float4(t27.w) : float4(t31 ? t7.z : t30.x);
        	float4 t35 = t28.x ? float4(t7.z) : float4(t27.xy);
        	bool3 t36 = t7.w >= t35.xzw;
        	float4 t37 = t28.y ? float4(t27.w) : float4(t32.x);
        	float3 t38 = t28.x ? float3(t27.w.xyz) : t37.xzy;
        	bool t39 = t7.w >= t38.x;
        	float4 t40 = t36.z ? float4(t35.w) : float4(t39 ? t7.w : t38.x);
        	float4 t41 = t36.x ? float4(t7.w) : float4(t35.xy);
        	bool3 t42 = t7.x >= t41.xzw;
        	float t43 = t42.x ? t7.x : t41.x;
        	bool t44 = 0 >= t43;
        	float2 t45 = t44 ? float2(1.xy) : float2(t43,t42.x ? t41.x : t42.y ? t7.x : t41.z.x);
        	float4 t46 = t36.y ? float4(t35.w) : float4(t40.x);
        	float3 t47 = t36.x ? float3(t35.wy.xyz) : t46.xyz;
        	bool t48 = t7.x >= t47.x;
        	float4 t49 = t42.z ? float4(t7.x) : float4(t41.w);
        	float2 t50 = float2(1.xy);
        	float4 t51 = t42.x ? float4(7) : float4(t41.y);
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
        		t55 = t57.x ? float4(t56.x * t55.x,0.x) : t57.y ? float4(t56.y * t55.xy,0.x) : t57.z ? float4(t56.z * t55.xyz,0.x) : t55;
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
        	float4 t84 = float4(dot((float4)t78, t55));
        	float t63 = i.texcoord.y * t79.y + _pad_cb0[16].w;
        	float t71 = ddy(t63);
        	float t73 = ddx(t63);
        	float t65 = i.texcoord.y * t79.w + _pad_cb0[16].w;
        	float t67 = ddy(t65);
        	float t69 = ddx(t65);
        	float4 t85 = float4(dot((float4)t74, t55));
        	float4 t86 = float4(dot((float4)t70, t55));
        	float4 t87;
        	if (t83.x > 0.00100000005) {
        		t87 = _t2.SampleGrad(sampler_t2, float3(t62,t63,t51.x.x), t85.xyx, t85.zwz);
        	} else {
        		t87 = 0;
        	}
        	float4 t88;
        	if (t83.y > 0.00100000005) {
        		t88 = _t2.SampleGrad(sampler_t2, float3(t60,t61,t51.x.x), t84.xyx, t84.zwz);
        	} else {
        		t88 = 0;
        	}
        	float4 t89;
        	if (t83.z > 0.00100000005) {
        		t89 = _t2.SampleGrad(sampler_t2, float3(t64,t65,t51.x.x), t86.xyx, t86.zwz);
        	} else {
        		t89 = 0;
        	}
        	t87 = float4(dot(float3(t87.x, t83.y, t89.x), float3(t83.x, t88.x, t83.z)));
        	float4 t90;
        	if (t55.y > 0) {
        		if (t83.x > 0.00100000005) {
        			t90 = _t2.SampleGrad(sampler_t2, float3(t62,t63,t51.y.x), t85.xyx, t85.zwz);
        		} else {
        			t90 = 0;
        		}
        		float4 t91;
        		if (t83.y > 0.00100000005) {
        			t91 = _t2.SampleGrad(sampler_t2, float3(t60,t61,t51.y.x), t84.xyx, t84.zwz);
        		} else {
        			t91 = 0;
        		}
        		float4 t92;
        		if (t83.z > 0.00100000005) {
        			t92 = _t2.SampleGrad(sampler_t2, float3(t64,t65,t51.y.x), t86.xyx, t86.zwz);
        		} else {
        			t92 = 0;
        		}
        		t90 = float4(dot(float3(t90.x, t83.y, t92.x), float3(t83.x, t91.x, t83.z)));
        	} else {
        		t90 = 0;
        	}
        	float4 t93;
        	if (t55.z > 0) {
        		if (t83.x > 0.00100000005) {
        			t93 = _t2.SampleGrad(sampler_t2, float3(t62,t63,t51.z.x), t85.xyx, t85.zwz);
        		} else {
        			t93 = 0;
        		}
        		float4 t94;
        		if (t83.y > 0.00100000005) {
        			t94 = _t2.SampleGrad(sampler_t2, float3(t60,t61,t51.z.x), t84.xyx, t84.zwz);
        		} else {
        			t94 = 0;
        		}
        		float4 t95;
        		if (t83.z > 0.00100000005) {
        			t95 = _t2.SampleGrad(sampler_t2, float3(t64,t65,t51.z.x), t86.xyx, t86.zwz);
        		} else {
        			t95 = 0;
        		}
        		t93 = float4(dot(float3(t93.x, t83.y, t95.x), float3(t83.x, t94.x, t83.z)));
        	} else {
        		t93 = 0;
        	}
        	float4 t96;
        	if (t55.w > 0) {
        		if (t83.x > 0.00100000005) {
        			t96 = _t2.SampleGrad(sampler_t2, float3(t62,t63,t51.w.x), t85.xyx, t85.zwz);
        		} else {
        			t96 = 0;
        		}
        		float4 t97;
        		if (t83.y > 0.00100000005) {
        			t97 = _t2.SampleGrad(sampler_t2, float3(t60,t61,t51.w.x), t84.xyx, t84.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t83.z > 0.00100000005) {
        			t98 = _t2.SampleGrad(sampler_t2, float3(t64,t65,t51.w.x), t86.xyx, t86.zwz);
        		} else {
        			t98 = 0;
        		}
        		t96 = float4(dot(float3(t96.x, t83.y, t98.x), float3(t83.x, t97.x, t83.z)));
        	} else {
        		t96 = 0;
        	}
        	float t99 = max(max(t96.w, 0.00100000005) * t55.w, max(max(max(t93.w, 0.00100000005) * t55.z, max(t90.w, 0.00100000005) * t55.y), max(t87.w, 0.00100000005) * t55.x));
        	float t100 = max(t99 * _pad_cb0[11].x, 0.0000999999975);
        	float t101 = 1 / t100;
        	float t102 = t99 - t100;
        	float4 t103 = saturate(t101 * (max(float4(t87.w), 0.00100000005) * t55 - t102));
        	float t104 = 1 / max(t103.y + t103.x + t103.z + t103.w, 0.00100000005);
        	t55 = t103 * t104;
        	float4 t105;
        	if (t83.x > 0.00100000005) {
        		t105 = _t3.SampleGrad(sampler_t3, float3(t62,t63,t51.x.x), t85.xyx, t85.zwz).wyx;
        	} else {
        		t105 = float4(float3(0.5.xyz), 0);
        	}
        	float4 t106;
        	if (t83.y > 0.00100000005) {
        		t106 = _t3.SampleGrad(sampler_t3, float3(t60,t61,t51.x.x), t84.xyx, t84.zwz).wyx;
        	} else {
        		t106 = float4(float3(0.5.xyz), 0);
        	}
        	float4 t107;
        	if (t83.z > 0.00100000005) {
        		t107 = _t3.SampleGrad(sampler_t3, float3(t64,t65,t51.x.x), t86.xyx, t86.zwz).wyx;
        	} else {
        		t107 = float4(float3(0.5.xyz), 0);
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
        	float3 t125 = float3(t59.x * (t119 * t114 / t114 - 1) * t83.x + t83.y * (t124 * t113 / t111 - t58 * t123.x) + (t122 * t110 / t108 - t121) * t83.z,(t119 * t115 / t114 - t117.y) * t83.x + t83.y * (t58 * (t124 * t111 / t111 - 1)) + (t122 * t109 / t108 - t120.y) * t83.z.x);
        	float3 t126 = float3(i.texcoord2.x * t125.x + i.texcoord2.y * t125.y + i.texcoord2.z * t125.z.xyz);
        	float3 t127;
        	if (t55.y > 0) {
        		float4 t128;
        		if (t83.x > 0.00100000005) {
        			t128 = _t3.SampleGrad(sampler_t3, float3(t62,t63,t51.y.x), t85.xyx, t85.zwz).wyx;
        		} else {
        			t128 = float4(float3(0.5.xyz), 0);
        		}
        		float4 t129;
        		if (t83.y > 0.00100000005) {
        			t129 = _t3.SampleGrad(sampler_t3, float3(t60,t61,t51.y.x), t84.xyx, t84.zwz).wyx;
        		} else {
        			t129 = float4(float3(0.5.xyz), 0);
        		}
        		float4 t130;
        		if (t83.z > 0.00100000005) {
        			t130 = _t3.SampleGrad(sampler_t3, float3(t64,t65,t51.y.x), t86.xyx, t86.zwz).wyx;
        		} else {
        			t130 = float4(float3(0.5.xyz), 0);
        		}
        		float2 t131 = 2 * t128.xy - 1;
        		float t132 = t59.x * t131.x;
        		float t133 = t116 * -t132 + t115 * -t131.y + t114;
        		float2 t134 = 2 * t130.xy - 1;
        		float t135 = t59.y * t134.x;
        		float t136 = t110 * -t135 + t109 * -t134.y + t108;
        		float2 t137 = 2 * t129.xy - 1;
        		float t138 = t113 * (t58 * t137.x) + t112 * -t137.y + t111;
        		float3 t139 = float3(t59.x * (t133 * t114 / t114 - 1) * t83.x + t83.y * (t138 * t113 / t111 - t58 * t137.x) + (t136 * t110 / t108 - t135) * t83.z,(t133 * t115 / t114 - t131.y) * t83.x + t83.y * (t58 * (t138 * t111 / t111 - 1)) + (t136 * t109 / t108 - t134.y) * t83.z.x);
        		t127 = float3(i.texcoord2.x * t139.x + i.texcoord2.y * t139.y + i.texcoord2.z * t139.z.xyz);
        	} else {
        		t127 = 0;
        	}
        	float3 t140;
        	if (t55.z > 0) {
        		float4 t141;
        		if (t83.x > 0.00100000005) {
        			t141 = _t3.SampleGrad(sampler_t3, float3(t62,t63,t51.z.x), t85.xyx, t85.zwz).wyx;
        		} else {
        			t141 = float4(float3(0.5.xyz), 0);
        		}
        		float4 t142;
        		if (t83.y > 0.00100000005) {
        			t142 = _t3.SampleGrad(sampler_t3, float3(t60,t61,t51.z.x), t84.xyx, t84.zwz).wyx;
        		} else {
        			t142 = float4(float3(0.5.xyz), 0);
        		}
        		float4 t143;
        		if (t83.z > 0.00100000005) {
        			t143 = _t3.SampleGrad(sampler_t3, float3(t64,t65,t51.z.x), t86.xyx, t86.zwz).wyx;
        		} else {
        			t143 = float4(float3(0.5.xyz), 0);
        		}
        		float2 t144 = 2 * t141.xy - 1;
        		float t145 = t59.x * t144.x;
        		float t146 = t116 * -t145 + t115 * -t144.y + t114;
        		float2 t147 = 2 * t143.xy - 1;
        		float t148 = t59.y * t147.x;
        		float t149 = t110 * -t148 + t109 * -t147.y + t108;
        		float2 t150 = 2 * t142.xy - 1;
        		float t151 = t113 * (t58 * t150.x) + t112 * -t150.y + t111;
        		float3 t152 = float3(t59.x * (t146 * t114 / t114 - 1) * t83.x + t83.y * (t151 * t113 / t111 - t58 * t150.x) + (t149 * t110 / t108 - t148) * t83.z,(t146 * t115 / t114 - t144.y) * t83.x + t83.y * (t58 * (t151 * t111 / t111 - 1)) + (t149 * t109 / t108 - t147.y) * t83.z.x);
        		t140 = float3(i.texcoord2.x * t152.x + i.texcoord2.y * t152.y + i.texcoord2.z * t152.z.xyz);
        	} else {
        		t140 = 0;
        	}
        	float3 t153;
        	if (t55.w > 0) {
        		float4 t154;
        		if (t83.x > 0.00100000005) {
        			t154 = _t3.SampleGrad(sampler_t3, float3(t62,t63,t51.w.x), t85.xyx, t85.zwz).wyx;
        		} else {
        			t154 = float4(float3(0.5.xyz), 0);
        		}
        		float4 t155;
        		if (t83.y > 0.00100000005) {
        			t155 = _t3.SampleGrad(sampler_t3, float3(t60,t61,t51.w.x), t84.xyx, t84.zwz).wyx;
        		} else {
        			t155 = float4(float3(0.5.xyz), 0);
        		}
        		float4 t156;
        		if (t83.z > 0.00100000005) {
        			t156 = _t3.SampleGrad(sampler_t3, float3(t64,t65,t51.w.x), t86.xyx, t86.zwz).wyx;
        		} else {
        			t156 = float4(float3(0.5.xyz), 0);
        		}
        		float2 t157 = 2 * t154.xy - 1;
        		float t158 = t59.x * t157.x;
        		float t159 = t116 * -t158 + t115 * -t157.y + t114;
        		float2 t160 = 2 * t156.xy - 1;
        		float t161 = t59.y * t160.x;
        		float t162 = t110 * -t161 + t109 * -t160.y + t108;
        		float2 t163 = 2 * t155.xy - 1;
        		float t164 = t113 * (t58 * t163.x) + t112 * -t163.y + t111;
        		float3 t165 = float3(t59.x * (t159 * t114 / t114 - 1) * t83.x + t83.y * (t164 * t113 / t111 - t58 * t163.x) + (t162 * t110 / t108 - t161) * t83.z,(t159 * t115 / t114 - t157.y) * t83.x + t83.y * (t58 * (t164 * t111 / t111 - 1)) + (t162 * t109 / t108 - t160.y) * t83.z.x);
        		t153 = float3(i.texcoord2.x * t165.x + i.texcoord2.y * t165.y + i.texcoord2.z * t165.z.xyz);
        	} else {
        		t153 = 0;
        	}
        	float2 t168 = float2(dot(float4(t126.x, t55.y, t140.x, t153.x), float4(t55.x, t127.x, t55.zw)).xy);
        	float t169 = _t2.SampleLevel(sampler_t2, float3(t52,t51.x.x), 11).x;
        	float t170 = _t3.SampleLevel(sampler_t3, float3(t52,t51.x.x), 11).x;
        	float t171 = saturate(t169 + 2) * saturate(t170 + 2);
        	float3 t172 = t171 * float3(t168,sqrt(1 - min(dot(t168, t168), 1)).x);
        	float3 t173 = _t6.SampleLevel(sampler_t6, float2(t51.w.xy) * _pad_cb0[14].xy, 0).xyz;
        	float3 t174 = _t6.SampleLevel(sampler_t6, float2(t51.x.xy) * _pad_cb0[14].xy, 0).xyz;
        	float3 t175 = _t6.SampleLevel(sampler_t6, float2(t51.y.xy) * _pad_cb0[14].xy, 0).xyz;
        	float3 t176 = _t6.SampleLevel(sampler_t6, float2(t51.z.xy) * _pad_cb0[14].xy, 0).xyz;
        	float3 t177 = _pad_cb0[4].xyz * i.texcoord.x + i.texcoord.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord.z;
        	float3 t178 = t171 * (t174 * t87.xyz * t55.x + t55.y * (t175 * t90.xyz) + t176 * t93.xyz * t55.z + t173 * t96.xyz * t55.w);
        	float4 t179 = float4(t177.xy + _pad_cb0[7].xy,dot(float4(t126.z, t55.y, t140.z, t153.z), float4(t55.x, t127.z, t55.zw)).x);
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
        		t185 = _t1.Sample(sampler_t1, float3(t187,t186.yz.xy));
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
        	return float4(0.959999979 * t178 * (t199 * t208) + t202 * (t208 * t205));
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
        // 变体来源: MicroSplat_Terrain.p0.152.Vertex + MicroSplat_Terrain.p0.168.Fragment
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        
        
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
        	float4 texcoord9 : TEXCOORD9;
        };
        Texture2DArray _t0;
        Texture2DArray _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        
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
        SamplerState sampler_t3;
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t4;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(i.position.xyz), unity_ObjectToWorld);
        	float3 t1 = mul(i.normal, (float3x3)unity_ObjectToWorld);
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = mul(i.position, (float4x3)unity_ObjectToWorld);
        	o.texcoord1 = normalize(t1);
        	o.texcoord2 = float4(normalize(t1).y);
        	o.texccoord3 = i.texcoord;
        	o.texcoord9 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float2 t0 = (i.texccoord3.xy * (_uCB0_8.zw - 1) + 0.5) * _uCB0_8.xy;
        	float4 t1 = _t2.Sample(sampler_t2, t0).wxyz;
        	bool t2 = t1.y >= 0;
        	float3 t3 = t2 ? float3(t1.y.xyz) : float3(0.xyz);
        	bool3 t4 = t1.z >= t3;
        	float t5 = t2 ? 0 : t2 ? t1.y : 0;
        	bool t6 = t1.z >= t5;
        	float4 t7 = _t3.Sample(sampler_t3, t0).wxyz;
        	float4 t8 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z));
        	float4 t9 = t4.x ? float4(t1.z) : float4(t3.x,t2 ? 0.0 : 0.0.x);
        	bool3 t10 = t1.w >= t9.xzw;
        	float4 t11 = float4(t4.y ? t3.z : t8.x);
        	float3 t12 = t4.x ? float3(t3.z) : t11.xzy;
        	bool t13 = t1.w >= t12.x;
        	float4 t14 = t10.z ? float4(t9.w) : float4(t13 ? t1.w : t12.x);
        	float4 t15 = t10.x ? float4(t1.w) : float4(t9.xy);
        	bool3 t16 = t1.x >= t15.xzw;
        	float4 t17 = t10.y ? float4(t9.w) : float4(t14.x);
        	float3 t18 = t10.x ? float3(t9.w.xyz) : t17.xzy;
        	bool t19 = t1.x >= t18.x;
        	float4 t20 = t16.z ? float4(t15.w) : float4(t19 ? t1.x : t18.x);
        	float4 t21 = t16.x ? float4(t1.x) : float4(t15.xy);
        	bool3 t22 = t7.y >= t21.xzw;
        	float4 t23 = t16.y ? float4(t15.w) : float4(t20.x);
        	float3 t24 = t16.x ? float3(t15.w.xyz) : t23.xzy;
        	bool t25 = t7.y >= t24.x;
        	float4 t26 = t22.z ? float4(t21.w) : float4(t25 ? t7.y : t24.x);
        	float4 t27 = t22.x ? float4(t7.y) : float4(t21.xy);
        	bool3 t28 = t7.z >= t27.xzw;
        	float4 t29 = t22.y ? float4(t21.w) : float4(t26.x);
        	float3 t30 = t22.x ? float3(t21.w.xyz) : t29.xzy;
        	bool t31 = t7.z >= t30.x;
        	float4 t32 = t28.z ? float4(t27.w) : float4(t31 ? t7.z : t30.x);
        	float4 t35 = t28.x ? float4(t7.z) : float4(t27.xy);
        	bool3 t36 = t7.w >= t35.xzw;
        	float4 t37 = t28.y ? float4(t27.w) : float4(t32.x);
        	float3 t38 = t28.x ? float3(t27.w.xyz) : t37.xzy;
        	bool t39 = t7.w >= t38.x;
        	float4 t40 = t36.z ? float4(t35.w) : float4(t39 ? t7.w : t38.x);
        	float4 t41 = t36.x ? float4(t7.w) : float4(t35.xy);
        	bool3 t42 = t7.x >= t41.xzw;
        	float t43 = t42.x ? t7.x : t41.x;
        	bool t44 = 0 >= t43;
        	float2 t45 = t44 ? float2(1.xy) : float2(t43,t42.x ? t41.x : t42.y ? t7.x : t41.z.x);
        	float4 t46 = t36.y ? float4(t35.w) : float4(t40.x);
        	float3 t47 = t36.x ? float3(t35.wy.xyz) : t46.xyz;
        	bool t48 = t7.x >= t47.x;
        	float4 t49 = t42.z ? float4(t7.x) : float4(t41.w);
        	float2 t50 = float2(1.xy);
        	float4 t51 = t42.x ? float4(7) : float4(t41.y);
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
        		t55 = t57.x ? float4(t56.x * t55.x,0.x) : t57.y ? float4(t56.y * t55.xy,0.x) : t57.z ? float4(t56.z * t55.xyz,0.x) : t55;
        	}
        	float4 t66 = _uCB0_12 * float4(0.100000001);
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
        	float4 t84 = float4(dot((float4)t79, t55));
        	float t63 = t87;
        	float t72 = ddy(t63);
        	float t74 = ddx(t63);
        	float t65 = t87;
        	float t68 = ddy(t65);
        	float t70 = ddx(t65);
        	float4 t85 = float4(dot((float4)t75, t55));
        	float4 t86 = float4(dot((float4)t71, t55));
        	float4 t88;
        	if (t83.x > 0.00100000005) {
        		t88 = _t0.SampleGrad(sampler_t0, float3(t62,t63,t51.x.x), t85.xyx, t85.zwz);
        	} else {
        		t88 = 0;
        	}
        	float4 t89;
        	if (t83.y > 0.00100000005) {
        		t89 = _t0.SampleGrad(sampler_t0, float3(t60,t61,t51.x.x), t84.xyx, t84.zwz);
        	} else {
        		t89 = 0;
        	}
        	float4 t90;
        	if (t83.z > 0.00100000005) {
        		t90 = _t0.SampleGrad(sampler_t0, float3(t64,t65,t51.x.x), t86.xyx, t86.zwz);
        	} else {
        		t90 = 0;
        	}
        	t88 = float4(dot(float3(t88.x, t83.y, t90.x), float3(t83.x, t89.x, t83.z)));
        	float4 t91;
        	if (t55.y > 0) {
        		if (t83.x > 0.00100000005) {
        			t91 = _t0.SampleGrad(sampler_t0, float3(t62,t63,t51.y.x), t85.xyx, t85.zwz);
        		} else {
        			t91 = 0;
        		}
        		float4 t92;
        		if (t83.y > 0.00100000005) {
        			t92 = _t0.SampleGrad(sampler_t0, float3(t60,t61,t51.y.x), t84.xyx, t84.zwz);
        		} else {
        			t92 = 0;
        		}
        		float4 t93;
        		if (t83.z > 0.00100000005) {
        			t93 = _t0.SampleGrad(sampler_t0, float3(t64,t65,t51.y.x), t86.xyx, t86.zwz);
        		} else {
        			t93 = 0;
        		}
        		t91 = float4(dot(float3(t91.x, t83.y, t93.x), float3(t83.x, t92.x, t83.z)));
        	} else {
        		t91 = 0;
        	}
        	float4 t94;
        	if (t55.z > 0) {
        		if (t83.x > 0.00100000005) {
        			t94 = _t0.SampleGrad(sampler_t0, float3(t62,t63,t51.z.x), t85.xyx, t85.zwz);
        		} else {
        			t94 = 0;
        		}
        		float4 t95;
        		if (t83.y > 0.00100000005) {
        			t95 = _t0.SampleGrad(sampler_t0, float3(t60,t61,t51.z.x), t84.xyx, t84.zwz);
        		} else {
        			t95 = 0;
        		}
        		float4 t96;
        		if (t83.z > 0.00100000005) {
        			t96 = _t0.SampleGrad(sampler_t0, float3(t64,t65,t51.z.x), t86.xyx, t86.zwz);
        		} else {
        			t96 = 0;
        		}
        		t94 = float4(dot(float3(t94.x, t83.y, t96.x), float3(t83.x, t95.x, t83.z)));
        	} else {
        		t94 = 0;
        	}
        	float4 t97;
        	if (t55.w > 0) {
        		if (t83.x > 0.00100000005) {
        			t97 = _t0.SampleGrad(sampler_t0, float3(t62,t63,t51.w.x), t85.xyx, t85.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t83.y > 0.00100000005) {
        			t98 = _t0.SampleGrad(sampler_t0, float3(t60,t61,t51.w.x), t84.xyx, t84.zwz);
        		} else {
        			t98 = 0;
        		}
        		float4 t99;
        		if (t83.z > 0.00100000005) {
        			t99 = _t0.SampleGrad(sampler_t0, float3(t64,t65,t51.w.x), t86.xyx, t86.zwz);
        		} else {
        			t99 = 0;
        		}
        		t97 = float4(dot(float3(t97.x, t83.y, t99.x), float3(t83.x, t98.x, t83.z)));
        	} else {
        		t97 = 0;
        	}
        	float t100 = max(max(t97.w, 0.00100000005) * t55.w, max(max(max(t94.w, 0.00100000005) * t55.z, max(t91.w, 0.00100000005) * t55.y), max(t88.w, 0.00100000005) * t55.x));
        	float t101 = max(t100 * _uCB0_7.x, 0.0000999999975);
        	float t102 = 1 / t101;
        	float t103 = t100 - t101;
        	float4 t104 = saturate(t102 * (max(float4(t88.w), 0.00100000005) * t55 - t103));
        	float t105 = 1 / max(t104.y + t104.x + t104.z + t104.w, 0.00100000005);
        	t55 = t104 * t105;
        	float4 t106;
        	if (t83.x > 0.00100000005) {
        		t106 = _t1.SampleGrad(sampler_t1, float3(t62,t63,t51.x.x), t85.xyx, t85.zwz).wyxz;
        	} else {
        		t106 = float4(0.5);
        	}
        	float4 t107;
        	if (t83.y > 0.00100000005) {
        		t107 = _t1.SampleGrad(sampler_t1, float3(t60,t61,t51.x.x), t84.xyx, t84.zwz).wyxz;
        	} else {
        		t107 = float4(0.5);
        	}
        	float4 t108;
        	if (t83.z > 0.00100000005) {
        		t108 = _t1.SampleGrad(sampler_t1, float3(t64,t65,t51.x.x), t86.xyx, t86.zwz).wyxz;
        	} else {
        		t108 = float4(0.5);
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
        	float3 t126 = float3(t59.x * (t120 * t115 / t115 - 1) * t83.x + t83.y * (t125 * t114 / t112 - t58 * t124.x) + (t123 * t111 / t109 - t122) * t83.z,(t120 * t116 / t115 - t118.y) * t83.x + t83.y * (t58 * (t125 * t112 / t112 - 1)) + (t123 * t110 / t109 - t121.y) * t83.z.x);
        	float4 t127 = float4(i.texcoord2.x * t126.x + i.texcoord2.y * t126.y + i.texcoord2.z * t126.z);
        	float4 t128;
        	if (t55.y > 0) {
        		float4 t129;
        		if (t83.x > 0.00100000005) {
        			t129 = _t1.SampleGrad(sampler_t1, float3(t62,t63,t51.y.x), t85.xyx, t85.zwz).wyxz;
        		} else {
        			t129 = float4(0.5);
        		}
        		float4 t130;
        		if (t83.y > 0.00100000005) {
        			t130 = _t1.SampleGrad(sampler_t1, float3(t60,t61,t51.y.x), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t130 = float4(0.5);
        		}
        		float4 t131;
        		if (t83.z > 0.00100000005) {
        			t131 = _t1.SampleGrad(sampler_t1, float3(t64,t65,t51.y.x), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t131 = float4(0.5);
        		}
        		float2 t132 = 2 * t129.xy - 1;
        		float t133 = t59.x * t132.x;
        		float t134 = t117 * -t133 + t116 * -t132.y + t115;
        		float2 t135 = 2 * t131.xy - 1;
        		float t136 = t59.y * t135.x;
        		float t137 = t111 * -t136 + t110 * -t135.y + t109;
        		float2 t138 = 2 * t130.xy - 1;
        		float t139 = t114 * (t58 * t138.x) + t113 * -t138.y + t112;
        		float3 t140 = float3(t59.x * (t134 * t115 / t115 - 1) * t83.x + t83.y * (t139 * t114 / t112 - t58 * t138.x) + (t137 * t111 / t109 - t136) * t83.z,(t134 * t116 / t115 - t132.y) * t83.x + t83.y * (t58 * (t139 * t112 / t112 - 1)) + (t137 * t110 / t109 - t135.y) * t83.z.x);
        		t128 = float4(i.texcoord2.x * t140.x + i.texcoord2.y * t140.y + i.texcoord2.z * t140.z);
        	} else {
        		t128 = float4(0);
        	}
        	float4 t141;
        	if (t55.z > 0) {
        		float4 t142;
        		if (t83.x > 0.00100000005) {
        			t142 = _t1.SampleGrad(sampler_t1, float3(t62,t63,t51.z.x), t85.xyx, t85.zwz).wyxz;
        		} else {
        			t142 = float4(0.5);
        		}
        		float4 t143;
        		if (t83.y > 0.00100000005) {
        			t143 = _t1.SampleGrad(sampler_t1, float3(t60,t61,t51.z.x), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t143 = float4(0.5);
        		}
        		float4 t144;
        		if (t83.z > 0.00100000005) {
        			t144 = _t1.SampleGrad(sampler_t1, float3(t64,t65,t51.z.x), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t144 = float4(0.5);
        		}
        		float2 t145 = 2 * t142.xy - 1;
        		float t146 = t59.x * t145.x;
        		float t147 = t117 * -t146 + t116 * -t145.y + t115;
        		float2 t148 = 2 * t144.xy - 1;
        		float t149 = t59.y * t148.x;
        		float t150 = t111 * -t149 + t110 * -t148.y + t109;
        		float2 t151 = 2 * t143.xy - 1;
        		float t152 = t114 * (t58 * t151.x) + t113 * -t151.y + t112;
        		float3 t153 = float3(t59.x * (t147 * t115 / t115 - 1) * t83.x + t83.y * (t152 * t114 / t112 - t58 * t151.x) + (t150 * t111 / t109 - t149) * t83.z,(t147 * t116 / t115 - t145.y) * t83.x + t83.y * (t58 * (t152 * t112 / t112 - 1)) + (t150 * t110 / t109 - t148.y) * t83.z.x);
        		t141 = float4(i.texcoord2.x * t153.x + i.texcoord2.y * t153.y + i.texcoord2.z * t153.z);
        	} else {
        		t141 = float4(0);
        	}
        	float4 t154;
        	if (t55.w > 0) {
        		float4 t155;
        		if (t83.x > 0.00100000005) {
        			t155 = _t1.SampleGrad(sampler_t1, float3(t62,t63,t51.w.x), t85.xyx, t85.zwz).wyxz;
        		} else {
        			t155 = float4(0.5);
        		}
        		float4 t156;
        		if (t83.y > 0.00100000005) {
        			t156 = _t1.SampleGrad(sampler_t1, float3(t60,t61,t51.w.x), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t156 = float4(0.5);
        		}
        		float4 t157;
        		if (t83.z > 0.00100000005) {
        			t157 = _t1.SampleGrad(sampler_t1, float3(t64,t65,t51.w.x), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t157 = float4(0.5);
        		}
        		float2 t158 = 2 * t155.xy - 1;
        		float t159 = t59.x * t158.x;
        		float t160 = t117 * -t159 + t116 * -t158.y + t115;
        		float2 t161 = 2 * t157.xy - 1;
        		float t162 = t59.y * t161.x;
        		float t163 = t111 * -t162 + t110 * -t161.y + t109;
        		float2 t164 = 2 * t156.xy - 1;
        		float t165 = t114 * (t58 * t164.x) + t113 * -t164.y + t112;
        		float3 t166 = float3(t59.x * (t160 * t115 / t115 - 1) * t83.x + t83.y * (t165 * t114 / t112 - t58 * t164.x) + (t163 * t111 / t109 - t162) * t83.z,(t160 * t116 / t115 - t158.y) * t83.x + t83.y * (t58 * (t165 * t112 / t112 - 1)) + (t163 * t110 / t109 - t161.y) * t83.z.x);
        		t154 = float4(i.texcoord2.x * t166.x + i.texcoord2.y * t166.y + i.texcoord2.z * t166.z);
        	} else {
        		t154 = float4(0);
        	}
        	float t167 = _t0.SampleLevel(sampler_t0, float3(t52,t51.x.x), 11).x;
        	float t168 = _t1.SampleLevel(sampler_t1, float3(t52,t51.x.x), 11).x;
        	float t169 = saturate(t167 + 2) * saturate(t168 + 2);
        	float3 t170 = _t4.SampleLevel(sampler_t4, float2(t51.w.xy) * _uCB0_10.xy, 0).xyz;
        	float3 t171 = _t4.SampleLevel(sampler_t4, float2(t51.x.xy) * _uCB0_10.xy, 0).xyz;
        	float3 t172 = _t4.SampleLevel(sampler_t4, float2(t51.y.xy) * _uCB0_10.xy, 0).xyz;
        	float3 t173 = _t4.SampleLevel(sampler_t4, float2(t51.z.xy) * _uCB0_10.xy, 0).xyz;
        	float4 t174 = t127 * t55.x + t55.y * t128 + t141 * t55.z;
        	float2 t175 = t154.xy * t55.w + t174.xy;
        	float3 t176 = t169 * float3(t175,sqrt(1 - min(dot(t175, t175), 1)).x);
        	float3 t177 = normalize(t176.x * i.texcoord2.xyz - t54 * t176.y + t176.z * i.texcoord1);
        	o.sv_target = float4(0.959999979 * (t169 * (t171 * t88.xyz * t55.x + t55.y * (t172 * t91.xyz) + t173 * t94.xyz * t55.z + t170 * t97.xyz * t55.w)));
        	o.sv_target1 = float4(0.0399999991);
        	o.sv_target2 = float4(0.5 * t177 + 0.5);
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
        // 变体来源: MicroSplat_Terrain.p0.184.Vertex + MicroSplat_Terrain.p0.192.Fragment
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float4 _uCB0_11;
        float4 _uCB0_8;
        
        
        
        
        
        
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
        };
        Texture2D _t0;
        Texture2D _t1;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texccoord3 : TEXCCOORD3;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(i.position, unity_ObjectToWorld);
        	float3 t1 = -t0.xyz * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	float3 t2 = mul(i.normal, (float3x3)unity_ObjectToWorld);
        	float4 t3 = _pad_cb3[20] * t0.w;
        	float3 t4 = normalize(t2);
        	float t5 = dot(t4, normalize(t1));
        	float t6 = sqrt(-t5 * t5 + 1) * _pad_cb1[5].z;
        	float3 t7 = _pad_cb1[5].z != 0 ? -t4 * t6 + t0.xyz : t0.xyz;
        	float4 t8 = _pad_cb3[17] * t7.x + t7.y * _pad_cb3[18] + _pad_cb3[19] * t7.z;
        	float t9 = t3.z + t8.z + max(min(_pad_cb1[5].x / (t3.w + t8.w), 0), -1);
        	o.sv_position = float4(t3.xy + t8.xy);
        	o.texcoord = mul(i.position, (float4x3)unity_ObjectToWorld);
        	o.texcoord1 = t4;
        	o.texcoord2 = float4(t4.y,-t4.x.x);
        	o.texccoord3 = i.texcoord;
        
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
