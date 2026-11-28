// subshader 0 tags: [('IGNOREPROJECTOR', 'False'), ('QUEUE', 'Geometry+100'), ('RenderType', 'Opaque'), ('SplatCount', '8'), ('TerrainCompatible', 'true')]
// subshader 0: 装配 4/4 个 pass
Shader "Raft/Port/MicroSplat_Terrain__1_"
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
        // 变体来源: MicroSplat_Terrain__1_.p0.0.Vertex + MicroSplat_Terrain__1_.p0.32.Fragment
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
        	float3 t8 = normalize(i.texcoord1.xzy);
        	float4 t21 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z), t1.z >= t3.z, t4.z ? 0 : t6 ? 1 : t2 ? 0.0 : 0.0);
        	float4 t22 = t4.x ? float4(t1.z, 1, t3.xy) : float4(t3.x, t2 ? 0.0 : 0.0, t4.y ? float2(t1.z, t3.y) : float2(t3.y, t21.y));
        	bool3 t23 = t1.w >= t22.xzw;
        	float4 t24 = float4(t4.y ? t3.z : t21.x, t1.z >= t3.y, t4.y ? 0 : t21.zw);
        	float3 t25 = t4.x ? float3(t3.z, 0, 0) : t24.xzy;
        	bool t26 = t1.w >= t25.x;
        	float4 t27 = t23.z ? float4(t22.w, t1.w, 2, t25.y) : float4(t26 ? t1.w : t25.x, t22.w, t25.y, t26 ? 2 : t4.x ? 0 : t24.w);
        	float4 t28 = t23.x ? float4(t1.w, 2, t22.xz) : float4(t22.xy, t23.y ? float2(t1.w, t22.z) : float2(t22.z, t27.y));
        	bool3 t29 = t1.x >= t28.xzw;
        	float4 t30 = t23.y ? float4(t22.w, 2, t25.zy) : float4(t27.x, t25.z, t27.zw);
        	float3 t31 = t23.x ? float3(t22.w, t25.z, t22.y) : t30.xzy;
        	bool t32 = t1.x >= t31.x;
        	float4 t33 = t29.z ? float4(t28.w, t1.x, 3, t31.y) : float4(t32 ? t1.x : t31.x, t28.w, t31.y, t32 ? 3 : t23.x ? t25.y : t30.w);
        	float4 t45 = t29.x ? float4(t1.x, 3, t28.xz) : float4(t28.xy, t29.y ? float2(t1.x, t28.z) : float2(t28.z, t33.y));
        	bool3 t46 = t7.y >= t45.xzw;
        	float4 t47 = t29.y ? float4(t28.w, 3, t31.zy) : float4(t33.x, t31.z, t33.zw);
        	float3 t48 = t29.x ? float3(t28.w, t31.z, t28.y) : t47.xzy;
        	bool t49 = t7.y >= t48.x;
        	float4 t50 = t46.z ? float4(t45.w, t7.y, 4, t48.y) : float4(t49 ? t7.y : t48.x, t45.w, t48.y, t49 ? 4 : t29.x ? t31.y : t47.w);
        	float4 t51 = t46.x ? float4(t7.y, 4, t45.xz) : float4(t45.xy, t46.y ? float2(t7.y, t45.z) : float2(t45.z, t50.y));
        	bool3 t52 = t7.z >= t51.xzw;
        	float4 t53 = t46.y ? float4(t45.w, 4, t48.zy) : float4(t50.x, t48.z, t50.zw);
        	float3 t54 = t46.x ? float3(t45.w, t48.z, t45.y) : t53.xzy;
        	bool t55 = t7.z >= t54.x;
        	float4 t56 = t52.z ? float4(t51.w, t7.z, 5, t54.y) : float4(t55 ? t7.z : t54.x, t51.w, t54.y, t55 ? 5 : t46.x ? t48.y : t53.w);
        	float4 t57 = t52.x ? float4(t7.z, 5, t51.xz) : float4(t51.xy, t52.y ? float2(t7.z, t51.z) : float2(t51.z, t56.y));
        	bool3 t58 = t7.w >= t57.xzw;
        	float4 t59 = t52.y ? float4(t51.w, 5, t54.zy) : float4(t56.x, t54.z, t56.zw);
        	float3 t60 = t52.x ? float3(t51.w, t54.z, t51.y) : t59.xzy;
        	bool t61 = t7.w >= t60.x;
        	float4 t62 = t58.z ? float4(t57.w, t7.w, 6, t60.y) : float4(t61 ? t7.w : t60.x, t57.w, t60.y, t61 ? 6 : t52.x ? t54.y : t59.w);
        	float4 t63 = t58.x ? float4(t7.w, 6, t57.xz) : float4(t57.xy, t58.y ? float2(t7.w, t57.z) : float2(t57.z, t62.y));
        	bool3 t64 = t7.x >= t63.xzw;
        	float t65 = t64.x ? t7.x : t63.x;
        	bool t66 = 0 >= t65;
        	float4 t67 = t58.y ? float4(t57.w, 6, t60.zy) : float4(t62.x, t60.z, t62.zw);
        	float3 t68 = t58.x ? float3(t57.wy, t60.z) : t67.xyz;
        	bool t69 = t7.x >= t68.x;
        	float4 t70 = t64.z ? float4(t7.x, t63.w, 7, t68.z) : float4(t63.w, t69 ? t7.x : t68.x, t68.z, t69 ? 7 : t58.x ? t60.y : t67.w);
        	float4 t71 = t66 ? float4(1, 0, 0, 0) : float4(t65, t64.x ? t63.xzw : t64.y ? float3(t7.x, t63.zw) : float3(t63.z, t70.xy));
        	float4 t72 = 0.100000001 * _pad_cb0[12].xyxy;
        	float3 t73 = pow(abs(t8), abs(_pad_cb0[11].x));
        	float t74 = 1 / max(t73.z + t73.x + t73.y, 0.00100000005);
        	float2 t75 = float2(1, 0);
        	float3 t34 = _pad_cb1[4].xyz - i.texcoord;
        	float3 t76 = cross(i.texcoord2.xyz, i.texcoord1) * i.texcoord2.w;
        	float t35 = 1 / length(t34);
        	float3 t77 = t34 * t35;
        	float4 t78 = t64.x ? float4(7, t63.y, t68.yz) : float4(t63.y, t64.y ? float3(7, t68.yz) : float3(t68.y, t70.zw));
        	float4 t38 = normalize(t71);
        	float2 t79 = i.texccoord3.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float3 t80 = t73.xzy * t74;
        	float2 t40;
        	t40.x = t8.x < 0 ? -1.0 : 1.0;
        	float t36 = t8.z < 0 ? -1.0 : 1.0;
        	float t37 = t36 * (_pad_cb0[12].z - t72.z * i.texcoord.x);
        	float t18 = ddy(t37);
        	float t20 = ddx(t37);
        	float t39 = t72.w * i.texcoord.z + _pad_cb0[12].w;
        	float t17 = ddy(t39);
        	float t19 = ddx(t39);
        	float4 t81 = float4(dot((float4)t20, t38), dot((float4)t19, t38), dot((float4)t18, t38), dot((float4)t17, t38));
        	float t42 = i.texcoord.y * t72.y + _pad_cb0[12].w;
        	float t13 = ddy(t42);
        	float t15 = ddx(t42);
        	float t44 = i.texcoord.y * t72.w + _pad_cb0[12].w;
        	float t9 = ddy(t44);
        	float t11 = ddx(t44);
        	t40.y = t8.y < 0 ? 1.0 : -1.0;
        	float t82 = t8.y < 0 ? -1.0 : 1.0;
        	float t41 = t40.x * (i.texcoord.z * t72.x + _pad_cb0[12].z);
        	float t14 = ddy(t41);
        	float t16 = ddx(t41);
        	float t43 = t40.y * (i.texcoord.x * t72.z + _pad_cb0[12].z);
        	float t10 = ddy(t43);
        	float t12 = ddx(t43);
        	float4 t83 = float4(dot((float4)t16, t38), dot((float4)t15, t38), dot((float4)t14, t38), dot((float4)t13, t38));
        	float4 t84 = float4(dot((float4)t12, t38), dot((float4)t11, t38), dot((float4)t10, t38), dot((float4)t9, t38));
        	float4 t85;
        	if (t80.x > 0.00100000005) {
        		t85 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t78.x), t83.xyx, t83.zwz);
        	} else {
        		t85 = 0;
        	}
        	float4 t86;
        	if (t80.y > 0.00100000005) {
        		t86 = _t3.SampleGrad(sampler_t3, float3(t37, t39, t78.x), t81.xyx, t81.zwz);
        	} else {
        		t86 = 0;
        	}
        	float4 t87;
        	if (t80.z > 0.00100000005) {
        		t87 = _t3.SampleGrad(sampler_t3, float3(t43, t44, t78.x), t84.xyx, t84.zwz);
        	} else {
        		t87 = 0;
        	}
        	float t88 = t85.w;
        	float t91 = t80.x / (t80.x + t80.y + t80.z);
        	float t90 = t80.y / (t80.x + t80.y + t80.z);
        	float t89 = t80.z / (t80.x + t80.y + t80.z);
        	float t95 = max(3 * t89 + t87.w, max(3 * t90 + t86.w, 3 * t91 + t88)) - _pad_cb0[7].x;
        	float3 t96 = max(float3(3 * t91 + t88, 3 * t90 + t86.w, 3 * t89 + t87.w) - t95, 0);
        	float t97 = t96.x + t96.y + t96.z;
        	float t94 = t96.x / t97;
        	float t93 = t96.y / t97;
        	float t92 = t96.z / t97;
        	t85.xyz = t85.xyz * t94 + t86.xyz * t93 + t87.xyz * t92;
        	t85.w = dot(float3(t88, t86.w, t87.w), float3(t94, t93, t92));
        	float4 t98;
        	float3 t99;
        	if (t38.y > 0) {
        		if (t80.x > 0.00100000005) {
        			t98 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t78.y), t83.xyx, t83.zwz);
        		} else {
        			t98 = 0;
        		}
        		float4 t100;
        		if (t80.y > 0.00100000005) {
        			t100 = _t3.SampleGrad(sampler_t3, float3(t37, t39, t78.y), t81.xyx, t81.zwz);
        		} else {
        			t100 = 0;
        		}
        		float4 t101;
        		if (t80.z > 0.00100000005) {
        			t101 = _t3.SampleGrad(sampler_t3, float3(t43, t44, t78.y), t84.xyx, t84.zwz);
        		} else {
        			t101 = 0;
        		}
        		float t102 = max(3 * t89 + t101.w, max(3 * t90 + t100.w, 3 * t91 + t98.w)) - _pad_cb0[7].x;
        		float3 t103 = max(float3(3 * t91 + t98.w, 3 * t90 + t100.w, 3 * t89 + t101.w) - t102, 0);
        		float t104 = t103.x + t103.y + t103.z;
        		t99 = t103 / t104;
        		t98 = t98 * t99.x + t100 * t99.y + t101 * t99.z;
        	} else {
        		t98 = 0;
        		t99 = t80;
        	}
        	float3 t105;
        	float4 t106;
        	if (t38.z > 0) {
        		if (t80.x > 0.00100000005) {
        			t106 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t78.z), t83.xyx, t83.zwz);
        		} else {
        			t106 = 0;
        		}
        		float4 t107;
        		if (t80.y > 0.00100000005) {
        			t107 = _t3.SampleGrad(sampler_t3, float3(t37, t39, t78.z), t81.xyx, t81.zwz);
        		} else {
        			t107 = 0;
        		}
        		float4 t108;
        		if (t80.z > 0.00100000005) {
        			t108 = _t3.SampleGrad(sampler_t3, float3(t43, t44, t78.z), t84.xyx, t84.zwz);
        		} else {
        			t108 = 0;
        		}
        		float t109 = max(3 * t89 + t108.w, max(3 * t90 + t107.w, 3 * t91 + t106.w)) - _pad_cb0[7].x;
        		float3 t110 = max(float3(3 * t91 + t106.w, 3 * t90 + t107.w, 3 * t89 + t108.w) - t109, 0);
        		float t111 = t110.x + t110.y + t110.z;
        		t105 = t110 / t111;
        		t106 = float4(dot(float3(t106.x, t105.y, t108.x), float3(t105.x, t107.x, t105.z)), dot(float3(t106.y, t105.y, t108.y), float3(t105.x, t107.y, t105.z)), dot(float3(t106.z, t105.y, t108.z), float3(t105.x, t107.z, t105.z)), dot(float3(t106.w, t105.y, t108.w), float3(t105.x, t107.w, t105.z)));
        	} else {
        		t105 = t80;
        		t106 = 0;
        	}
        	float4 t112;
        	if (t38.w > 0) {
        		float4 t113;
        		if (t80.x > 0.00100000005) {
        			t113 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t78.w), t83.xyx, t83.zwz);
        		} else {
        			t113 = 0;
        		}
        		float4 t114;
        		if (t80.y > 0.00100000005) {
        			t114 = _t3.SampleGrad(sampler_t3, float3(t37, t39, t78.w), t81.xyx, t81.zwz);
        		} else {
        			t114 = 0;
        		}
        		if (t80.z > 0.00100000005) {
        			t112 = _t3.SampleGrad(sampler_t3, float3(t43, t44, t78.w), t84.xyx, t84.zwz);
        		} else {
        			t112 = 0;
        		}
        		float t115 = max(3 * t89 + t112.w, max(3 * t90 + t114.w, 3 * t91 + t113.w)) - _pad_cb0[7].x;
        		float3 t116 = max(float3(3 * t91 + t113.w, 3 * t90 + t114.w, 3 * t89 + t112.w) - t115, 0);
        		float t117 = t116.x + t116.y + t116.z;
        		t80 = t116 / t117;
        		t112 = float4(dot(float3(t113.x, t80.y, t112.x), float3(t80.x, t114.x, t80.z)), dot(float3(t113.y, t80.y, t112.y), float3(t80.x, t114.y, t80.z)), dot(float3(t113.z, t80.y, t112.z), float3(t80.x, t114.z, t80.z)), dot(float3(t113.w, t80.y, t112.w), float3(t80.x, t114.w, t80.z)));
        	} else {
        		t112 = 0;
        	}
        	float t118 = max(max(t112.w, 0.00100000005) * t38.w, max(max(max(t106.w, 0.00100000005) * t38.z, max(t98.w, 0.00100000005) * t38.y), max(t88, 0.00100000005) * t38.x));
        	float t119 = max(t118 * _pad_cb0[7].x, 0.0000999999975);
        	float t120 = 1 / t119;
        	float t121 = t118 - t119;
        	float4 t122 = saturate(t120 * (max(float4(t88, t98.w, t106.w, t112.w), 0.00100000005) * t38 - t121));
        	float t123 = 1 / max(t122.y + t122.x + t122.z + t122.w, 0.00100000005);
        	t38 = t122 * t123;
        	float4 t124;
        	if (t94 > 0.00100000005) {
        		t124 = _t4.SampleGrad(sampler_t4, float3(t41, t42, t78.x), t83.xyx, t83.zwz).wyxz;
        	} else {
        		t124 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t125;
        	if (t93 > 0.00100000005) {
        		t125 = _t4.SampleGrad(sampler_t4, float3(t37, t39, t78.x), t81.xyx, t81.zwz).wyxz;
        	} else {
        		t125 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t126;
        	if (t92 > 0.00100000005) {
        		t126 = _t4.SampleGrad(sampler_t4, float3(t43, t44, t78.x), t84.xyx, t84.zwz).wyxz;
        	} else {
        		t126 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t136 = 2 * t124.xy - 1;
        	float t137 = t40.x * t136.x;
        	float2 t139 = 2 * t126.xy - 1;
        	float t140 = t40.y * t139.x;
        	float2 t142 = 2 * t125.xy - 1;
        	float t135 = i.texcoord1.z;
        	float t134 = i.texcoord1.y;
        	float t133 = abs(i.texcoord1.x) + 1;
        	float t138 = t135 * -t137 + t134 * -t136.y + t133;
        	float t132 = i.texcoord1.x;
        	float t131 = i.texcoord1.z;
        	float t130 = abs(i.texcoord1.y) + 1;
        	float t143 = t132 * (t36 * t142.x) + t131 * -t142.y + t130;
        	float t129 = i.texcoord1.x;
        	float t128 = i.texcoord1.y;
        	float t127 = abs(i.texcoord1.z) + 1;
        	float t141 = t129 * -t140 + t128 * -t139.y + t127;
        	float3 t144 = float3(t40.x * (t138 * t133 / t133 - 1) * t94 + t93 * (t143 * t132 / t130 - t36 * t142.x) + (t141 * t129 / t127 - t140) * t92, (t138 * t134 / t133 - t136.y) * t94 + t93 * (t36 * (t143 * t130 / t130 - 1)) + (t141 * t128 / t127 - t139.y) * t92, (t138 * t135 / t133 - t137) * t94 + t93 * (t143 * t131 / t130 - t142.y) + t82 * (t141 * t127 / t127 - 1) * t92);
        	float4 t145 = float4(i.texcoord2.x * t144.x + i.texcoord2.y * t144.y + i.texcoord2.z * t144.z, -t76.x * t144.x - t76.y * t144.y - t76.z * t144.z, dot(float3(t124.z, t93, t126.z), float3(t94, t125.z, t92)), dot(float3(t124.w, t93, t126.w), float3(t94, t125.w, t92)));
        	float4 t146;
        	if (t38.y > 0) {
        		float4 t147;
        		if (t99.x > 0.00100000005) {
        			t147 = _t4.SampleGrad(sampler_t4, float3(t41, t42, t78.y), t83.xyx, t83.zwz).wyxz;
        		} else {
        			t147 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t148;
        		if (t99.y > 0.00100000005) {
        			t148 = _t4.SampleGrad(sampler_t4, float3(t37, t39, t78.y), t81.xyx, t81.zwz).wyxz;
        		} else {
        			t148 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t149;
        		if (t99.z > 0.00100000005) {
        			t149 = _t4.SampleGrad(sampler_t4, float3(t43, t44, t78.y), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t149 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t150 = 2 * t147.xy - 1;
        		float t151 = t40.x * t150.x;
        		float t152 = t135 * -t151 + t134 * -t150.y + t133;
        		float2 t153 = 2 * t149.xy - 1;
        		float t154 = t40.y * t153.x;
        		float t155 = t129 * -t154 + t128 * -t153.y + t127;
        		float2 t156 = 2 * t148.xy - 1;
        		float t157 = t132 * (t36 * t156.x) + t131 * -t156.y + t130;
        		float3 t158 = float3(t40.x * (t152 * t133 / t133 - 1) * t99.x + t99.y * (t157 * t132 / t130 - t36 * t156.x) + (t155 * t129 / t127 - t154) * t99.z, (t152 * t134 / t133 - t150.y) * t99.x + t99.y * (t36 * (t157 * t130 / t130 - 1)) + (t155 * t128 / t127 - t153.y) * t99.z, (t152 * t135 / t133 - t151) * t99.x + t99.y * (t157 * t131 / t130 - t156.y) + t82 * (t155 * t127 / t127 - 1) * t99.z);
        		t146 = float4(i.texcoord2.x * t158.x + i.texcoord2.y * t158.y + i.texcoord2.z * t158.z, -t76.x * t158.x - t76.y * t158.y - t76.z * t158.z, dot(float3(t147.z, t99.y, t149.z), float3(t99.x, t148.z, t99.z)), dot(float3(t147.w, t99.y, t149.w), float3(t99.x, t148.w, t99.z)));
        	} else {
        		t146 = float4(0, 0, 0, 1);
        	}
        	float4 t159;
        	if (t38.z > 0) {
        		float4 t160;
        		if (t105.x > 0.00100000005) {
        			t160 = _t4.SampleGrad(sampler_t4, float3(t41, t42, t78.z), t83.xyx, t83.zwz).wyxz;
        		} else {
        			t160 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t161;
        		if (t105.y > 0.00100000005) {
        			t161 = _t4.SampleGrad(sampler_t4, float3(t37, t39, t78.z), t81.xyx, t81.zwz).wyxz;
        		} else {
        			t161 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t162;
        		if (t105.z > 0.00100000005) {
        			t162 = _t4.SampleGrad(sampler_t4, float3(t43, t44, t78.z), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t162 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t163 = 2 * t160.xy - 1;
        		float t164 = t40.x * t163.x;
        		float t165 = t135 * -t164 + t134 * -t163.y + t133;
        		float2 t166 = 2 * t162.xy - 1;
        		float t167 = t40.y * t166.x;
        		float t168 = t129 * -t167 + t128 * -t166.y + t127;
        		float2 t169 = 2 * t161.xy - 1;
        		float t170 = t132 * (t36 * t169.x) + t131 * -t169.y + t130;
        		float3 t171 = float3(t40.x * (t165 * t133 / t133 - 1) * t105.x + t105.y * (t170 * t132 / t130 - t36 * t169.x) + (t168 * t129 / t127 - t167) * t105.z, (t165 * t134 / t133 - t163.y) * t105.x + t105.y * (t36 * (t170 * t130 / t130 - 1)) + (t168 * t128 / t127 - t166.y) * t105.z, (t165 * t135 / t133 - t164) * t105.x + t105.y * (t170 * t131 / t130 - t169.y) + t82 * (t168 * t127 / t127 - 1) * t105.z);
        		t159 = float4(i.texcoord2.x * t171.x + i.texcoord2.y * t171.y + i.texcoord2.z * t171.z, -t76.x * t171.x - t76.y * t171.y - t76.z * t171.z, dot(float3(t160.z, t105.y, t162.z), float3(t105.x, t161.z, t105.z)), dot(float3(t160.w, t105.y, t162.w), float3(t105.x, t161.w, t105.z)));
        	} else {
        		t159 = float4(0, 0, 0, 1);
        	}
        	float2 t172;
        	if (t38.w > 0) {
        		float4 t173;
        		if (t80.x > 0.00100000005) {
        			t173 = _t4.SampleGrad(sampler_t4, float3(t41, t42, t78.w), t83.xyx, t83.zwz).wyxz;
        		} else {
        			t173 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t174;
        		if (t80.y > 0.00100000005) {
        			t174 = _t4.SampleGrad(sampler_t4, float3(t37, t39, t78.w), t81.xyx, t81.zwz).wyxz;
        		} else {
        			t174 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t175;
        		if (t80.z > 0.00100000005) {
        			t175 = _t4.SampleGrad(sampler_t4, float3(t43, t44, t78.w), t84.xyx, t84.zwz).wyxz;
        		} else {
        			t175 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t176 = 2 * t173.xy - 1;
        		float t177 = t40.x * t176.x;
        		float t178 = t135 * -t177 + t134 * -t176.y + t133;
        		float2 t179 = 2 * t175.xy - 1;
        		float t180 = t40.y * t179.x;
        		float t181 = t129 * -t180 + t128 * -t179.y + t127;
        		float2 t182 = 2 * t174.xy - 1;
        		float t183 = t132 * (t36 * t182.x) + t131 * -t182.y + t130;
        		float3 t184 = float3(t40.x * (t178 * t133 / t133 - 1) * t80.x + t80.y * (t183 * t132 / t130 - t36 * t182.x) + (t181 * t129 / t127 - t180) * t80.z, (t178 * t134 / t133 - t176.y) * t80.x + t80.y * (t36 * (t183 * t130 / t130 - 1)) + (t181 * t128 / t127 - t179.y) * t80.z, (t178 * t135 / t133 - t177) * t80.x + t80.y * (t183 * t131 / t130 - t182.y) + t82 * (t181 * t127 / t127 - 1) * t80.z);
        		t40.x = i.texcoord2.x * t184.x + i.texcoord2.y * t184.y + i.texcoord2.z * t184.z;
        		t36 = -t76.x * t184.x - t76.y * t184.y - t76.z * t184.z;
        		t172 = float2(dot(float3(t173.z, t80.y, t175.z), float3(t80.x, t174.z, t80.z)), dot(float3(t173.w, t80.y, t175.w), float3(t80.x, t174.w, t80.z)));
        	} else {
        		t40.x = 0;
        		t36 = 0;
        		t172 = float2(0, 1);
        	}
        	float2 t185 = float2(dot(float4(t145.x, t38.y, t159.x, t40.x), float4(t38.x, t146.x, t38.zw)), dot(float4(t145.y, t38.y, t159.y, t36), float4(t38.x, t146.y, t38.zw)));
        	float t186 = _t3.SampleLevel(sampler_t3, float3(t79, t78.x), 11).x;
        	float t187 = _t4.SampleLevel(sampler_t4, float3(t79, t78.x), 11).x;
        	float t188 = saturate(t186 + 2) * saturate(t187 + 2);
        	float3 t189 = float3(dot(float4(t85.x, t38.y, t106.x, t112.x), float4(t38.x, t98.x, t38.zw)), dot(float4(t85.y, t38.y, t106.y, t112.y), float4(t38.x, t98.y, t38.zw)), dot(float4(t85.z, t38.y, t106.z, t112.z), float4(t38.x, t98.z, t38.zw)));
        	float3 t190 = t188 * t189;
        	float3 t191 = t188 * float3(t185, sqrt(1 - min(dot(t185, t185), 1)));
        	t38.zw = float2(dot(float4(t145.z, t38.y, t159.z, t172.x), float4(t38.x, t146.z, t38.zw)), dot(float4(t145.w, t38.y, t159.w, t172.y), float4(t38.x, t146.w, t38.zw)));
        	float4 t192;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t193 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb4[1].xyz * i.texcoord.x + i.texcoord.y * _pad_cb4[2].xyz + _pad_cb4[3].xyz * i.texcoord.z + _pad_cb4[4].xyz : i.texcoord) - _pad_cb4[6].xyz) * _pad_cb4[5].xyz;
        		float t194 = max(0.25 * t193.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t192 = _t2.Sample(sampler_t2, float3(t194, t193.yz));
        	} else {
        		t192 = 1;
        	}
        	float t195 = saturate(dot(_pad_cb2[46], t192));
        	float t196 = t191.x * i.texcoord2.z - t76.z * t191.y + t191.z * i.texcoord1.z;
        	float t197 = t191.x * i.texcoord2.y - t76.y * t191.y + t191.z * i.texcoord1.y;
        	float t198 = t191.x * i.texcoord2.x - t76.x * t191.y + t191.z * i.texcoord1.x;
        	t76.x = normalize(float3(t198, t197, t196)).x;
        	t76.y = normalize(float3(t198, t197, t196)).y;
        	t76.z = normalize(float3(t198, t197, t196)).z;
        	float3 t199 = reflect(-t77, t76);
        	t192.xyz = t195 * _pad_cb0[2].xyz;
        	float t200 = 1 - t38.z;
        	float3 t201;
        	if (_pad_cb3[2].w > 0) {
        		float3 t202 = normalize(t199);
        		float3 t203 = t202 > 0 ? (unity_SpecCube0_BoxMax.xyz - i.texcoord) / t202 : (_pad_cb3[1].xyz - i.texcoord) / t202;
        		float t204 = min(t203.z, min(t203.y, t203.x));
        		t201 = i.texcoord - _pad_cb3[2].xyz + t202 * t204;
        	} else {
        		t201 = t199;
        	}
        	float t205 = 6 * ((-0.699999988 * t200 + 1.70000005) * t200);
        	float4 t207 = _t0.SampleLevel(sampler_t0, t201, t205);
        	float3 t208 = t207.xyz;
        	float t206 = pow(_pad_cb3[3].w * (t207.w - 1) + 1, _pad_cb3[3].y) * _pad_cb3[3].x;
        	float3 t209 = t206 * t207.xyz;
        	if (_pad_cb3[1].w < 0.999989986) {
        		if (_pad_cb3[6].w > 0) {
        			float3 t210 = normalize(t199);
        			float3 t211 = t210 > 0 ? (_pad_cb3[4].xyz - i.texcoord) / t210 : (_pad_cb3[5].xyz - i.texcoord) / t210;
        			float t212 = min(t211.z, min(t211.y, t211.x));
        			t199 = i.texcoord - _pad_cb3[6].xyz + t210 * t212;
        		}
        		float4 t213 = _t1.SampleLevel(sampler_t1, t199, t205);
        		float t214 = pow(_pad_cb3[7].w * (t213.w - 1) + 1, _pad_cb3[7].y) * _pad_cb3[7].x;
        		t209 = lerp(t213.xyz * t214, t206 * t208, _pad_cb3[1].w);
        	}
        	float t215 = dot(t76, t77);
        	float t216 = 1 - abs(t215);
        	float t217 = t216 * t216;
        	float t218 = t216 * (t217 * t217);
        	float t219 = t218 * (saturate(t38.z + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t220 = saturate(dot(_WorldSpaceLightPos0.xyz, t76));
        	float t221 = 1 - t220;
        	float t222 = t221 * t221;
        	float t223 = max(t200 * t200, 0.00200000009);
        	float t224 = 1 / (t223 * t223 + 1);
        	float3 t225 = t34 * t35 + _WorldSpaceLightPos0.xyz;
        	float3 t226 = t225 * rsqrt(max(dot(t225, t225), 0.00100000005));
        	float t227 = saturate(dot(_WorldSpaceLightPos0.xyz, t226));
        	float t228 = t227 * t227;
        	float t229 = dot((float2)t228, (float2)t200) - 0.5;
        	float t230 = t220 * ((t229 * t218 + 1) * (t229 * (t221 * (t222 * t222)) + 1));
        	float t231 = 1 - t227;
        	float t232 = t231 * t231;
        	float t233 = 0.959999979 * (t231 * (t232 * t232)) + 0.0399999991;
        	float t234 = saturate(dot(t76, t226));
        	float t235 = (t234 * (t223 * t223) - t234) * t234 + 1;
        	float t236 = max(t220 * (3.14159274 * (0.318309873 * (t223 * t223) / (t235 * t235 + 0.000000100000001) * (0.5 / (t220 * lerp(t223, 1, abs(t215)) + abs(t215) * lerp(t223, 1, t220) + 0.00000999999975)))), 0);
        	return float4(0.959999979 * t190 * (t230 * t192.xyz) + t233 * (t192.xyz * t236) + t38.w * t209 * t224 * t219, 1);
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
        // 变体来源: MicroSplat_Terrain__1_.p0.40.Vertex + MicroSplat_Terrain__1_.p0.100.Fragment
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
        	float4 t21 = _t7.Sample(sampler_t7, t0).wxyz;
        	float4 t22 = float4(t6.z ? float2(t5.z, t3.z) : float2(t8 ? t3.z : t7, t5.z), t3.z >= t5.z, t6.z ? 0 : t8 ? 1 : t4 ? 0.0 : 0.0);
        	float4 t23 = t6.x ? float4(t3.z, 1, t5.xy) : float4(t5.x, t4 ? 0.0 : 0.0, t6.y ? float2(t3.z, t5.y) : float2(t5.y, t22.y));
        	bool3 t24 = t3.w >= t23.xzw;
        	float4 t25 = float4(t6.y ? t5.z : t22.x, t3.z >= t5.y, t6.y ? 0 : t22.zw);
        	float3 t26 = t6.x ? float3(t5.z, 0, 0) : t25.xzy;
        	bool t27 = t3.w >= t26.x;
        	float4 t28 = t24.z ? float4(t23.w, t3.w, 2, t26.y) : float4(t27 ? t3.w : t26.x, t23.w, t26.y, t27 ? 2 : t6.x ? 0 : t25.w);
        	float4 t29 = t24.x ? float4(t3.w, 2, t23.xz) : float4(t23.xy, t24.y ? float2(t3.w, t23.z) : float2(t23.z, t28.y));
        	bool3 t30 = t3.x >= t29.xzw;
        	float4 t31 = t24.y ? float4(t23.w, 2, t26.zy) : float4(t28.x, t26.z, t28.zw);
        	float3 t32 = t24.x ? float3(t23.w, t26.z, t23.y) : t31.xzy;
        	bool t33 = t3.x >= t32.x;
        	float4 t34 = t30.z ? float4(t29.w, t3.x, 3, t32.y) : float4(t33 ? t3.x : t32.x, t29.w, t32.y, t33 ? 3 : t24.x ? t26.y : t31.w);
        	float4 t50 = t30.x ? float4(t3.x, 3, t29.xz) : float4(t29.xy, t30.y ? float2(t3.x, t29.z) : float2(t29.z, t34.y));
        	bool3 t51 = t21.y >= t50.xzw;
        	float4 t52 = t30.y ? float4(t29.w, 3, t32.zy) : float4(t34.x, t32.z, t34.zw);
        	float3 t53 = t30.x ? float3(t29.w, t32.z, t29.y) : t52.xzy;
        	bool t54 = t21.y >= t53.x;
        	float4 t55 = t51.z ? float4(t50.w, t21.y, 4, t53.y) : float4(t54 ? t21.y : t53.x, t50.w, t53.y, t54 ? 4 : t30.x ? t32.y : t52.w);
        	float4 t56 = t51.x ? float4(t21.y, 4, t50.xz) : float4(t50.xy, t51.y ? float2(t21.y, t50.z) : float2(t50.z, t55.y));
        	bool3 t57 = t21.z >= t56.xzw;
        	float4 t58 = t51.y ? float4(t50.w, 4, t53.zy) : float4(t55.x, t53.z, t55.zw);
        	float3 t59 = t51.x ? float3(t50.w, t53.z, t50.y) : t58.xzy;
        	bool t60 = t21.z >= t59.x;
        	float4 t61 = t57.z ? float4(t56.w, t21.z, 5, t59.y) : float4(t60 ? t21.z : t59.x, t56.w, t59.y, t60 ? 5 : t51.x ? t53.y : t58.w);
        	float4 t62 = t57.x ? float4(t21.z, 5, t56.xz) : float4(t56.xy, t57.y ? float2(t21.z, t56.z) : float2(t56.z, t61.y));
        	bool3 t63 = t21.w >= t62.xzw;
        	float4 t64 = t57.y ? float4(t56.w, 5, t59.zy) : float4(t61.x, t59.z, t61.zw);
        	float3 t65 = t57.x ? float3(t56.w, t59.z, t56.y) : t64.xzy;
        	bool t66 = t21.w >= t65.x;
        	float4 t67 = t63.z ? float4(t62.w, t21.w, 6, t65.y) : float4(t66 ? t21.w : t65.x, t62.w, t65.y, t66 ? 6 : t57.x ? t59.y : t64.w);
        	float4 t68 = t63.x ? float4(t21.w, 6, t62.xz) : float4(t62.xy, t63.y ? float2(t21.w, t62.z) : float2(t62.z, t67.y));
        	bool3 t69 = t21.x >= t68.xzw;
        	float t70 = t69.x ? t21.x : t68.x;
        	bool t71 = 0 >= t70;
        	float4 t72 = t63.y ? float4(t62.w, 6, t65.zy) : float4(t67.x, t65.z, t67.zw);
        	float3 t73 = t63.x ? float3(t62.wy, t65.z) : t72.xyz;
        	bool t74 = t21.x >= t73.x;
        	float4 t75 = t69.z ? float4(t21.x, t68.w, 7, t73.z) : float4(t68.w, t74 ? t21.x : t73.x, t73.z, t74 ? 7 : t63.x ? t65.y : t72.w);
        	float4 t76 = t71 ? float4(1, 0, 0, 0) : float4(t70, t69.x ? t68.xzw : t69.y ? float3(t21.x, t68.zw) : float3(t68.z, t75.xy));
        	float4 t77 = 0.100000001 * _uCB0_12.xyxy;
        	float3 t80 = 0;
        	float3 t81 = 0;
        	float2 t82 = float2(1, 0);
        	float3 t35 = _pad_cb1[4].xyz - i.texcoord;
        	float t36 = 1 / length(t35);
        	float3 t84 = t35 * t36;
        	float t38 = normalize(t2).x;
        	float2 t83 = float2(-t38, 0);
        	float t37 = normalize(t2).y;
        	float t39 = normalize(t2).z;
        	float3 t78 = pow(abs(float3(t38, t37, t39)), abs(_uCB0_11.x));
        	float t79 = 1 / max(t78.y + t78.x + t78.z, 0.00100000005);
        	float3 t40 = float3(t37, t83.x, 0) / length(float2(t37, t83.x));
        	float3 t85 = normalize(cross(float3(t38, t37, t39), t40));
        	float4 t86 = t69.x ? float4(7, t68.y, t73.yz) : float4(t68.y, t69.y ? float3(7, t73.yz) : float3(t73.y, t75.zw));
        	float4 t43 = normalize(t76);
        	float2 t87 = i.texccoord3.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float2 t45;
        	t45.x = t38 < 0 ? -1.0 : 1.0;
        	float t41 = t37 < 0 ? -1.0 : 1.0;
        	float3 t88 = t78 * t79;
        	float t42 = t41 * (_uCB0_12.z - t77.z * i.texcoord.x);
        	float t18 = ddy(t42);
        	float t20 = ddx(t42);
        	float t44 = t77.w * i.texcoord.z + _uCB0_12.w;
        	float t17 = ddy(t44);
        	float t19 = ddx(t44);
        	float4 t89 = float4(dot((float4)t20, t43), dot((float4)t19, t43), dot((float4)t18, t43), dot((float4)t17, t43));
        	float t47 = i.texcoord.y * t77.y + _uCB0_12.w;
        	float t13 = ddy(t47);
        	float t15 = ddx(t47);
        	float t49 = i.texcoord.y * t77.w + _uCB0_12.w;
        	float t9 = ddy(t49);
        	float t11 = ddx(t49);
        	t45.y = t39 < 0 ? 1.0 : -1.0;
        	float t90 = t39 < 0 ? -1.0 : 1.0;
        	float t46 = t45.x * (i.texcoord.z * t77.x + _uCB0_12.z);
        	float t14 = ddy(t46);
        	float t16 = ddx(t46);
        	float t48 = t45.y * (i.texcoord.x * t77.z + _uCB0_12.z);
        	float t10 = ddy(t48);
        	float t12 = ddx(t48);
        	float4 t91 = float4(dot((float4)t16, t43), dot((float4)t15, t43), dot((float4)t14, t43), dot((float4)t13, t43));
        	float4 t92 = float4(dot((float4)t12, t43), dot((float4)t11, t43), dot((float4)t10, t43), dot((float4)t9, t43));
        	float4 t93;
        	if (t88.x > 0.00100000005) {
        		t93 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t86.x), t91.xyx, t91.zwz);
        	} else {
        		t93 = 0;
        	}
        	float4 t94;
        	if (t88.y > 0.00100000005) {
        		t94 = _t4.SampleGrad(sampler_t4, float3(t42, t44, t86.x), t89.xyx, t89.zwz);
        	} else {
        		t94 = 0;
        	}
        	float4 t95;
        	if (t88.z > 0.00100000005) {
        		t95 = _t4.SampleGrad(sampler_t4, float3(t48, t49, t86.x), t92.xyx, t92.zwz);
        	} else {
        		t95 = 0;
        	}
        	float t96 = t93.w;
        	float t99 = t88.x / (t88.x + t88.y + t88.z);
        	float t98 = t88.y / (t88.x + t88.y + t88.z);
        	float t97 = t88.z / (t88.x + t88.y + t88.z);
        	float t103 = max(3 * t97 + t95.w, max(3 * t98 + t94.w, 3 * t99 + t96)) - _pad_cb0[7].x;
        	float3 t104 = max(float3(3 * t99 + t96, 3 * t98 + t94.w, 3 * t97 + t95.w) - t103, 0);
        	float t105 = t104.x + t104.y + t104.z;
        	float t102 = t104.x / t105;
        	float t101 = t104.y / t105;
        	float t100 = t104.z / t105;
        	t93.xyz = t93.xyz * t102 + t94.xyz * t101 + t95.xyz * t100;
        	t93.w = dot(float3(t96, t94.w, t95.w), float3(t102, t101, t100));
        	float4 t106;
        	float3 t107;
        	if (t43.y > 0) {
        		if (t88.x > 0.00100000005) {
        			t106 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t86.y), t91.xyx, t91.zwz);
        		} else {
        			t106 = 0;
        		}
        		float4 t108;
        		if (t88.y > 0.00100000005) {
        			t108 = _t4.SampleGrad(sampler_t4, float3(t42, t44, t86.y), t89.xyx, t89.zwz);
        		} else {
        			t108 = 0;
        		}
        		float4 t109;
        		if (t88.z > 0.00100000005) {
        			t109 = _t4.SampleGrad(sampler_t4, float3(t48, t49, t86.y), t92.xyx, t92.zwz);
        		} else {
        			t109 = 0;
        		}
        		float t110 = max(3 * t97 + t109.w, max(3 * t98 + t108.w, 3 * t99 + t106.w)) - _pad_cb0[7].x;
        		float3 t111 = max(float3(3 * t99 + t106.w, 3 * t98 + t108.w, 3 * t97 + t109.w) - t110, 0);
        		float t112 = t111.x + t111.y + t111.z;
        		t107 = t111 / t112;
        		t106 = t106 * t107.x + t108 * t107.y + t109 * t107.z;
        	} else {
        		t106 = 0;
        		t107 = t88;
        	}
        	float3 t113;
        	float4 t114;
        	if (t43.z > 0) {
        		if (t88.x > 0.00100000005) {
        			t114 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t86.z), t91.xyx, t91.zwz);
        		} else {
        			t114 = 0;
        		}
        		float4 t115;
        		if (t88.y > 0.00100000005) {
        			t115 = _t4.SampleGrad(sampler_t4, float3(t42, t44, t86.z), t89.xyx, t89.zwz);
        		} else {
        			t115 = 0;
        		}
        		float4 t116;
        		if (t88.z > 0.00100000005) {
        			t116 = _t4.SampleGrad(sampler_t4, float3(t48, t49, t86.z), t92.xyx, t92.zwz);
        		} else {
        			t116 = 0;
        		}
        		float t117 = max(3 * t97 + t116.w, max(3 * t98 + t115.w, 3 * t99 + t114.w)) - _pad_cb0[7].x;
        		float3 t118 = max(float3(3 * t99 + t114.w, 3 * t98 + t115.w, 3 * t97 + t116.w) - t117, 0);
        		float t119 = t118.x + t118.y + t118.z;
        		t113 = t118 / t119;
        		t114 = float4(dot(float3(t114.x, t113.y, t116.x), float3(t113.x, t115.x, t113.z)), dot(float3(t114.y, t113.y, t116.y), float3(t113.x, t115.y, t113.z)), dot(float3(t114.z, t113.y, t116.z), float3(t113.x, t115.z, t113.z)), dot(float3(t114.w, t113.y, t116.w), float3(t113.x, t115.w, t113.z)));
        	} else {
        		t113 = t88;
        		t114 = 0;
        	}
        	float4 t120;
        	if (t43.w > 0) {
        		float4 t121;
        		if (t88.x > 0.00100000005) {
        			t121 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t86.w), t91.xyx, t91.zwz);
        		} else {
        			t121 = 0;
        		}
        		float4 t122;
        		if (t88.y > 0.00100000005) {
        			t122 = _t4.SampleGrad(sampler_t4, float3(t42, t44, t86.w), t89.xyx, t89.zwz);
        		} else {
        			t122 = 0;
        		}
        		if (t88.z > 0.00100000005) {
        			t120 = _t4.SampleGrad(sampler_t4, float3(t48, t49, t86.w), t92.xyx, t92.zwz);
        		} else {
        			t120 = 0;
        		}
        		float t123 = max(3 * t97 + t120.w, max(3 * t98 + t122.w, 3 * t99 + t121.w)) - _pad_cb0[7].x;
        		float3 t124 = max(float3(3 * t99 + t121.w, 3 * t98 + t122.w, 3 * t97 + t120.w) - t123, 0);
        		float t125 = t124.x + t124.y + t124.z;
        		t88 = t124 / t125;
        		t120 = float4(dot(float3(t121.x, t88.y, t120.x), float3(t88.x, t122.x, t88.z)), dot(float3(t121.y, t88.y, t120.y), float3(t88.x, t122.y, t88.z)), dot(float3(t121.z, t88.y, t120.z), float3(t88.x, t122.z, t88.z)), dot(float3(t121.w, t88.y, t120.w), float3(t88.x, t122.w, t88.z)));
        	} else {
        		t120 = 0;
        	}
        	float t126 = max(max(t120.w, 0.00100000005) * t43.w, max(max(max(t114.w, 0.00100000005) * t43.z, max(t106.w, 0.00100000005) * t43.y), max(t96, 0.00100000005) * t43.x));
        	float t127 = max(t126 * _pad_cb0[7].x, 0.0000999999975);
        	float t128 = 1 / t127;
        	float t129 = t126 - t127;
        	float4 t130 = saturate(t128 * (max(float4(t96, t106.w, t114.w, t120.w), 0.00100000005) * t43 - t129));
        	float t131 = 1 / max(t130.y + t130.x + t130.z + t130.w, 0.00100000005);
        	t43 = t130 * t131;
        	float4 t132;
        	if (t102 > 0.00100000005) {
        		t132 = _t5.SampleGrad(sampler_t5, float3(t46, t47, t86.x), t91.xyx, t91.zwz).wyxz;
        	} else {
        		t132 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t133;
        	if (t101 > 0.00100000005) {
        		t133 = _t5.SampleGrad(sampler_t5, float3(t42, t44, t86.x), t89.xyx, t89.zwz).wyxz;
        	} else {
        		t133 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t134;
        	if (t100 > 0.00100000005) {
        		t134 = _t5.SampleGrad(sampler_t5, float3(t48, t49, t86.x), t92.xyx, t92.zwz).wyxz;
        	} else {
        		t134 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t144 = 2 * t134.xy - 1;
        	float t145 = t45.y * t144.x;
        	float2 t147 = 2 * t132.xy - 1;
        	float t148 = t45.x * t147.x;
        	float2 t150 = 2 * t133.xy - 1;
        	float t143 = t39;
        	float t142 = t37;
        	float t141 = abs(t38) + 1;
        	float t149 = t143 * -t148 + t142 * -t147.y + t141;
        	float t140 = t38;
        	float t139 = t39;
        	float t138 = abs(t37) + 1;
        	float t151 = t140 * (t41 * t150.x) + t139 * -t150.y + t138;
        	float t137 = t38;
        	float t136 = t37;
        	float t135 = abs(t39) + 1;
        	float t146 = t137 * -t145 + t136 * -t144.y + t135;
        	float2 t152 = float2(t45.x * (t149 * t141 / t141 - 1) * t102 + t101 * (t151 * t140 / t138 - t41 * t150.x) + (t146 * t137 / t135 - t145) * t100, (t149 * t142 / t141 - t147.y) * t102 + t101 * (t41 * (t151 * t138 / t138 - 1)) + (t146 * t136 / t135 - t144.y) * t100);
        	float4 t153 = float4(t40.x * t152.x + t40.y * t152.y, -t85.x * t152.x - t85.y * t152.y - t85.z * ((t149 * t143 / t141 - t148) * t102 + t101 * (t151 * t139 / t138 - t150.y) + t90 * (t146 * t135 / t135 - 1) * t100), dot(float3(t132.z, t101, t134.z), float3(t102, t133.z, t100)), dot(float3(t132.w, t101, t134.w), float3(t102, t133.w, t100)));
        	float4 t154;
        	if (t43.y > 0) {
        		float4 t155;
        		if (t107.x > 0.00100000005) {
        			t155 = _t5.SampleGrad(sampler_t5, float3(t46, t47, t86.y), t91.xyx, t91.zwz).wyxz;
        		} else {
        			t155 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t156;
        		if (t107.y > 0.00100000005) {
        			t156 = _t5.SampleGrad(sampler_t5, float3(t42, t44, t86.y), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t156 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t157;
        		if (t107.z > 0.00100000005) {
        			t157 = _t5.SampleGrad(sampler_t5, float3(t48, t49, t86.y), t92.xyx, t92.zwz).wyxz;
        		} else {
        			t157 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t158 = 2 * t157.xy - 1;
        		float t159 = t45.y * t158.x;
        		float t160 = t137 * -t159 + t136 * -t158.y + t135;
        		float2 t161 = 2 * t155.xy - 1;
        		float t162 = t45.x * t161.x;
        		float t163 = t143 * -t162 + t142 * -t161.y + t141;
        		float2 t164 = 2 * t156.xy - 1;
        		float t165 = t140 * (t41 * t164.x) + t139 * -t164.y + t138;
        		float2 t166 = float2(t45.x * (t163 * t141 / t141 - 1) * t107.x + t107.y * (t165 * t140 / t138 - t41 * t164.x) + (t160 * t137 / t135 - t159) * t107.z, (t163 * t142 / t141 - t161.y) * t107.x + t107.y * (t41 * (t165 * t138 / t138 - 1)) + (t160 * t136 / t135 - t158.y) * t107.z);
        		t154 = float4(t40.x * t166.x + t40.y * t166.y, -t85.x * t166.x - t85.y * t166.y - t85.z * ((t163 * t143 / t141 - t162) * t107.x + t107.y * (t165 * t139 / t138 - t164.y) + t90 * (t160 * t135 / t135 - 1) * t107.z), dot(float3(t155.z, t107.y, t157.z), float3(t107.x, t156.z, t107.z)), dot(float3(t155.w, t107.y, t157.w), float3(t107.x, t156.w, t107.z)));
        	} else {
        		t154 = float4(0, 0, 0, 1);
        	}
        	float4 t167;
        	if (t43.z > 0) {
        		float4 t168;
        		if (t113.x > 0.00100000005) {
        			t168 = _t5.SampleGrad(sampler_t5, float3(t46, t47, t86.z), t91.xyx, t91.zwz).wyxz;
        		} else {
        			t168 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t169;
        		if (t113.y > 0.00100000005) {
        			t169 = _t5.SampleGrad(sampler_t5, float3(t42, t44, t86.z), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t169 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t170;
        		if (t113.z > 0.00100000005) {
        			t170 = _t5.SampleGrad(sampler_t5, float3(t48, t49, t86.z), t92.xyx, t92.zwz).wyxz;
        		} else {
        			t170 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t171 = 2 * t170.xy - 1;
        		float t172 = t45.y * t171.x;
        		float t173 = t137 * -t172 + t136 * -t171.y + t135;
        		float2 t174 = 2 * t168.xy - 1;
        		float t175 = t45.x * t174.x;
        		float t176 = t143 * -t175 + t142 * -t174.y + t141;
        		float2 t177 = 2 * t169.xy - 1;
        		float t178 = t140 * (t41 * t177.x) + t139 * -t177.y + t138;
        		float2 t179 = float2(t45.x * (t176 * t141 / t141 - 1) * t113.x + t113.y * (t178 * t140 / t138 - t41 * t177.x) + (t173 * t137 / t135 - t172) * t113.z, (t176 * t142 / t141 - t174.y) * t113.x + t113.y * (t41 * (t178 * t138 / t138 - 1)) + (t173 * t136 / t135 - t171.y) * t113.z);
        		t167 = float4(t40.x * t179.x + t40.y * t179.y, -t85.x * t179.x - t85.y * t179.y - t85.z * ((t176 * t143 / t141 - t175) * t113.x + t113.y * (t178 * t139 / t138 - t177.y) + t90 * (t173 * t135 / t135 - 1) * t113.z), dot(float3(t168.z, t113.y, t170.z), float3(t113.x, t169.z, t113.z)), dot(float3(t168.w, t113.y, t170.w), float3(t113.x, t169.w, t113.z)));
        	} else {
        		t167 = float4(0, 0, 0, 1);
        	}
        	float2 t180;
        	if (t43.w > 0) {
        		float4 t181;
        		if (t88.x > 0.00100000005) {
        			t181 = _t5.SampleGrad(sampler_t5, float3(t46, t47, t86.w), t91.xyx, t91.zwz).wyxz;
        		} else {
        			t181 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t182;
        		if (t88.y > 0.00100000005) {
        			t182 = _t5.SampleGrad(sampler_t5, float3(t42, t44, t86.w), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t182 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t183;
        		if (t88.z > 0.00100000005) {
        			t183 = _t5.SampleGrad(sampler_t5, float3(t48, t49, t86.w), t92.xyx, t92.zwz).wyxz;
        		} else {
        			t183 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t184 = 2 * t183.xy - 1;
        		float t185 = t45.y * t184.x;
        		float t186 = t137 * -t185 + t136 * -t184.y + t135;
        		float2 t187 = 2 * t181.xy - 1;
        		float t188 = t45.x * t187.x;
        		float t189 = t143 * -t188 + t142 * -t187.y + t141;
        		float2 t190 = 2 * t182.xy - 1;
        		float t191 = t140 * (t41 * t190.x) + t139 * -t190.y + t138;
        		float2 t192 = float2(t45.x * (t189 * t141 / t141 - 1) * t88.x + t88.y * (t191 * t140 / t138 - t41 * t190.x) + (t186 * t137 / t135 - t185) * t88.z, (t189 * t142 / t141 - t187.y) * t88.x + t88.y * (t41 * (t191 * t138 / t138 - 1)) + (t186 * t136 / t135 - t184.y) * t88.z);
        		t45.x = t40.x * t192.x + t40.y * t192.y;
        		t41 = -t85.x * t192.x - t85.y * t192.y - t85.z * ((t189 * t143 / t141 - t188) * t88.x + t88.y * (t191 * t139 / t138 - t190.y) + t90 * (t186 * t135 / t135 - 1) * t88.z);
        		t180 = float2(dot(float3(t181.z, t88.y, t183.z), float3(t88.x, t182.z, t88.z)), dot(float3(t181.w, t88.y, t183.w), float3(t88.x, t182.w, t88.z)));
        	} else {
        		t45.x = 0;
        		t41 = 0;
        		t180 = float2(0, 1);
        	}
        	float2 t193 = float2(dot(float4(t153.x, t43.y, t167.x, t45.x), float4(t43.x, t154.x, t43.zw)), dot(float4(t153.y, t43.y, t167.y, t41), float4(t43.x, t154.y, t43.zw)));
        	float t194 = _t4.SampleLevel(sampler_t4, float3(t87, t86.x), 11).x;
        	float t195 = _t5.SampleLevel(sampler_t5, float3(t87, t86.x), 11).x;
        	float t196 = saturate(t194 + 2) * saturate(t195 + 2);
        	float3 t197 = float3(dot(float4(t93.x, t43.y, t114.x, t120.x), float4(t43.x, t106.x, t43.zw)), dot(float4(t93.y, t43.y, t114.y, t120.y), float4(t43.x, t106.y, t43.zw)), dot(float4(t93.z, t43.y, t114.z, t120.z), float4(t43.x, t106.z, t43.zw)));
        	float3 t198 = t196 * t197;
        	float3 t199 = t196 * float3(t193, sqrt(1 - min(dot(t193, t193), 1)));
        	t43.zw = float2(dot(float4(t153.z, t43.y, t167.z, t180.x), float4(t43.x, t154.z, t43.zw)), dot(float4(t153.w, t43.y, t167.w, t180.y), float4(t43.x, t154.w, t43.zw)));
        	float4 t200;
        	if (_uCB4_0.x == 1) {
        		float3 t201 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord.x + i.texcoord.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord.z + _uCB4_4.xyz : i.texcoord) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t202 = max(0.25 * t201.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		t200 = _t2.Sample(sampler_t2, float3(t202, t201.yz));
        	} else {
        		t200 = 1;
        	}
        	float t203 = saturate(dot(_uCB2_46, t200));
        	float t205 = t199.x * t40.z - t85.z * t199.y + t199.z * t39;
        	float t206 = t199.x * t40.y - t85.y * t199.y + t199.z * t37;
        	float t207 = t199.x * t40.x - t85.x * t199.y + t199.z * t38;
        	float t204 = 1 - t43.z;
        	t38 = normalize(float3(t207, t206, t205)).x;
        	t37 = normalize(float3(t207, t206, t205)).y;
        	t39 = normalize(float3(t207, t206, t205)).z;
        	float3 t208 = reflect(-t84, float3(t38, t37, t39));
        	float3 t209 = t203 * unity_ObjectToWorld[2].xyz;
        	float3 t210;
        	if (_uCB3_2.w > 0) {
        		float3 t211 = normalize(t208);
        		float3 t212 = t211 > 0 ? (_uCB3_0.xyz - i.texcoord) / t211 : (_uCB3_1.xyz - i.texcoord) / t211;
        		float t213 = min(t212.z, min(t212.y, t212.x));
        		t210 = i.texcoord - _uCB3_2.xyz + t211 * t213;
        	} else {
        		t210 = t208;
        	}
        	float t214 = 6 * ((-0.699999988 * t204 + 1.70000005) * t204);
        	float4 t216 = _t0.SampleLevel(sampler_t0, t210, t214);
        	float3 t217 = t216.xyz;
        	float t215 = pow(_uCB3_3.w * (t216.w - 1) + 1, _uCB3_3.y) * _uCB3_3.x;
        	float3 t218 = t215 * t216.xyz;
        	if (_uCB3_1.w < 0.999989986) {
        		if (_uCB3_6.w > 0) {
        			float3 t219 = normalize(t208);
        			float3 t220 = t219 > 0 ? (_uCB3_4.xyz - i.texcoord) / t219 : (_uCB3_5.xyz - i.texcoord) / t219;
        			float t221 = min(t220.z, min(t220.y, t220.x));
        			t208 = i.texcoord - _uCB3_6.xyz + t219 * t221;
        		}
        		float4 t222 = _t1.SampleLevel(sampler_t1, t208, t214);
        		float t223 = pow(_uCB3_7.w * (t222.w - 1) + 1, _uCB3_7.y) * _uCB3_7.x;
        		t218 = lerp(t222.xyz * t223, t215 * t217, _uCB3_1.w);
        	}
        	float t224 = t38 * t84.x + t37 * t84.y + t39 * t84.z;
        	float t225 = 1 - abs(t224);
        	float t226 = t225 * t225;
        	float t227 = t225 * (t226 * t226);
        	float t228 = t227 * (saturate(t43.z + 0.0400000215) - 0.0399999991) + 0.0399999991;
        	float t229 = saturate(t38 * _uCB2_0.x + t37 * _uCB2_0.y + t39 * _uCB2_0.z);
        	float t230 = 1 - t229;
        	float t231 = t230 * t230;
        	float t232 = max(t204 * t204, 0.00200000009);
        	float t233 = 1 / (t232 * t232 + 1);
        	float3 t234 = t35 * t36 + _uCB2_0.xyz;
        	float3 t235 = t234 * rsqrt(max(dot(t234, t234), 0.00100000005));
        	float t236 = saturate(dot(_uCB2_0.xyz, t235));
        	float t237 = t236 * t236;
        	float t238 = dot((float2)t237, (float2)t204) - 0.5;
        	float t239 = t229 * ((t238 * t227 + 1) * (t238 * (t230 * (t231 * t231)) + 1));
        	float t240 = 1 - t236;
        	float t241 = t240 * t240;
        	float t242 = 0.959999979 * (t240 * (t241 * t241)) + 0.0399999991;
        	float t243 = saturate(t38 * t235.x + t37 * t235.y + t39 * t235.z);
        	float t244 = (t243 * (t232 * t232) - t243) * t243 + 1;
        	float t245 = max(t229 * (3.14159274 * (0.5 / (t229 * lerp(t232, 1, abs(t224)) + abs(t224) * lerp(t232, 1, t229) + 0.00000999999975) * (0.318309873 * (t232 * t232) / (t244 * t244 + 0.000000100000001)))), 0);
        	return float4(0.959999979 * t198 * (t239 * t209) + t242 * (t209 * t245) + t43.w * t218 * t233 * t228, 1);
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
        	float3 t8 = normalize(i.texcoord1.xzy);
        	float4 t21 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z), t1.z >= t3.z, t4.z ? 0 : t6 ? 1 : t2 ? 0.0 : 0.0);
        	float4 t22 = t4.x ? float4(t1.z, 1, t3.xy) : float4(t3.x, t2 ? 0.0 : 0.0, t4.y ? float2(t1.z, t3.y) : float2(t3.y, t21.y));
        	bool3 t23 = t1.w >= t22.xzw;
        	float4 t24 = float4(t4.y ? t3.z : t21.x, t1.z >= t3.y, t4.y ? 0 : t21.zw);
        	float3 t25 = t4.x ? float3(t3.z, 0, 0) : t24.xzy;
        	bool t26 = t1.w >= t25.x;
        	float4 t27 = t23.z ? float4(t22.w, t1.w, 2, t25.y) : float4(t26 ? t1.w : t25.x, t22.w, t25.y, t26 ? 2 : t4.x ? 0 : t24.w);
        	float4 t28 = t23.x ? float4(t1.w, 2, t22.xz) : float4(t22.xy, t23.y ? float2(t1.w, t22.z) : float2(t22.z, t27.y));
        	bool3 t29 = t1.x >= t28.xzw;
        	float4 t30 = t23.y ? float4(t22.w, 2, t25.zy) : float4(t27.x, t25.z, t27.zw);
        	float3 t31 = t23.x ? float3(t22.w, t25.z, t22.y) : t30.xzy;
        	bool t32 = t1.x >= t31.x;
        	float4 t33 = t29.z ? float4(t28.w, t1.x, 3, t31.y) : float4(t32 ? t1.x : t31.x, t28.w, t31.y, t32 ? 3 : t23.x ? t25.y : t30.w);
        	float4 t43 = t29.x ? float4(t1.x, 3, t28.xz) : float4(t28.xy, t29.y ? float2(t1.x, t28.z) : float2(t28.z, t33.y));
        	bool3 t44 = t7.y >= t43.xzw;
        	float4 t45 = t29.y ? float4(t28.w, 3, t31.zy) : float4(t33.x, t31.z, t33.zw);
        	float3 t46 = t29.x ? float3(t28.w, t31.z, t28.y) : t45.xzy;
        	bool t47 = t7.y >= t46.x;
        	float4 t48 = t44.z ? float4(t43.w, t7.y, 4, t46.y) : float4(t47 ? t7.y : t46.x, t43.w, t46.y, t47 ? 4 : t29.x ? t31.y : t45.w);
        	float4 t49 = t44.x ? float4(t7.y, 4, t43.xz) : float4(t43.xy, t44.y ? float2(t7.y, t43.z) : float2(t43.z, t48.y));
        	bool3 t50 = t7.z >= t49.xzw;
        	float4 t51 = t44.y ? float4(t43.w, 4, t46.zy) : float4(t48.x, t46.z, t48.zw);
        	float3 t52 = t44.x ? float3(t43.w, t46.z, t43.y) : t51.xzy;
        	bool t53 = t7.z >= t52.x;
        	float4 t54 = t50.z ? float4(t49.w, t7.z, 5, t52.y) : float4(t53 ? t7.z : t52.x, t49.w, t52.y, t53 ? 5 : t44.x ? t46.y : t51.w);
        	float4 t55 = t50.x ? float4(t7.z, 5, t49.xz) : float4(t49.xy, t50.y ? float2(t7.z, t49.z) : float2(t49.z, t54.y));
        	bool3 t56 = t7.w >= t55.xzw;
        	float4 t57 = t50.y ? float4(t49.w, 5, t52.zy) : float4(t54.x, t52.z, t54.zw);
        	float3 t58 = t50.x ? float3(t49.w, t52.z, t49.y) : t57.xzy;
        	bool t59 = t7.w >= t58.x;
        	float4 t60 = t56.z ? float4(t55.w, t7.w, 6, t58.y) : float4(t59 ? t7.w : t58.x, t55.w, t58.y, t59 ? 6 : t50.x ? t52.y : t57.w);
        	float4 t61 = t56.x ? float4(t7.w, 6, t55.xz) : float4(t55.xy, t56.y ? float2(t7.w, t55.z) : float2(t55.z, t60.y));
        	bool3 t62 = t7.x >= t61.xzw;
        	float t63 = t62.x ? t7.x : t61.x;
        	bool t64 = 0 >= t63;
        	float4 t65 = t56.y ? float4(t55.w, 6, t58.zy) : float4(t60.x, t58.z, t60.zw);
        	float3 t66 = t56.x ? float3(t55.wy, t58.z) : t65.xyz;
        	bool t67 = t7.x >= t66.x;
        	float4 t68 = t62.z ? float4(t7.x, t61.w, 7, t66.z) : float4(t61.w, t67 ? t7.x : t66.x, t66.z, t67 ? 7 : t56.x ? t58.y : t65.w);
        	float4 t69 = t64 ? float4(1, 0, 0, 0) : float4(t63, t62.x ? t61.xzw : t62.y ? float3(t7.x, t61.zw) : float3(t61.z, t68.xy));
        	float4 t70 = 0.100000001 * _pad_cb0[16].xyxy;
        	float3 t71 = pow(abs(t8), abs(_pad_cb0[15].x));
        	float t72 = 1 / max(t71.z + t71.x + t71.y, 0.00100000005);
        	float2 t73 = float2(1, 0);
        	float3 t74 = cross(i.texcoord2.xyz, i.texcoord1) * i.texcoord2.w;
        	float4 t75 = t62.x ? float4(7, t61.y, t66.yz) : float4(t61.y, t62.y ? float3(7, t66.yz) : float3(t66.y, t68.zw));
        	float4 t36 = normalize(t69);
        	float2 t76 = i.texccoord3.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	float3 t77 = t71.xzy * t72;
        	float2 t38;
        	t38.x = t8.x < 0 ? -1.0 : 1.0;
        	float t34 = t8.z < 0 ? -1.0 : 1.0;
        	float t35 = t34 * (_pad_cb0[16].z - t70.z * i.texcoord.x);
        	float t18 = ddy(t35);
        	float t20 = ddx(t35);
        	float t37 = t70.w * i.texcoord.z + _pad_cb0[16].w;
        	float t17 = ddy(t37);
        	float t19 = ddx(t37);
        	float4 t78 = float4(dot((float4)t20, t36), dot((float4)t19, t36), dot((float4)t18, t36), dot((float4)t17, t36));
        	float t40 = i.texcoord.y * t70.y + _pad_cb0[16].w;
        	float t13 = ddy(t40);
        	float t15 = ddx(t40);
        	float t42 = i.texcoord.y * t70.w + _pad_cb0[16].w;
        	float t9 = ddy(t42);
        	float t11 = ddx(t42);
        	t38.y = t8.y < 0 ? 1.0 : -1.0;
        	float t79 = t8.y < 0 ? -1.0 : 1.0;
        	float t39 = t38.x * (i.texcoord.z * t70.x + _pad_cb0[16].z);
        	float t14 = ddy(t39);
        	float t16 = ddx(t39);
        	float t41 = t38.y * (i.texcoord.x * t70.z + _pad_cb0[16].z);
        	float t10 = ddy(t41);
        	float t12 = ddx(t41);
        	float4 t80 = float4(dot((float4)t16, t36), dot((float4)t15, t36), dot((float4)t14, t36), dot((float4)t13, t36));
        	float4 t81 = float4(dot((float4)t12, t36), dot((float4)t11, t36), dot((float4)t10, t36), dot((float4)t9, t36));
        	float4 t82;
        	if (t77.x > 0.00100000005) {
        		t82 = _t2.SampleGrad(sampler_t2, float3(t39, t40, t75.x), t80.xyx, t80.zwz);
        	} else {
        		t82 = 0;
        	}
        	float4 t83;
        	if (t77.y > 0.00100000005) {
        		t83 = _t2.SampleGrad(sampler_t2, float3(t35, t37, t75.x), t78.xyx, t78.zwz);
        	} else {
        		t83 = 0;
        	}
        	float4 t84;
        	if (t77.z > 0.00100000005) {
        		t84 = _t2.SampleGrad(sampler_t2, float3(t41, t42, t75.x), t81.xyx, t81.zwz);
        	} else {
        		t84 = 0;
        	}
        	float t85 = t82.w;
        	float t88 = t77.x / (t77.x + t77.y + t77.z);
        	float t87 = t77.y / (t77.x + t77.y + t77.z);
        	float t86 = t77.z / (t77.x + t77.y + t77.z);
        	float t92 = max(3 * t86 + t84.w, max(3 * t87 + t83.w, 3 * t88 + t85)) - _pad_cb0[11].x;
        	float3 t93 = max(float3(3 * t88 + t85, 3 * t87 + t83.w, 3 * t86 + t84.w) - t92, 0);
        	float t94 = t93.x + t93.y + t93.z;
        	float t91 = t93.x / t94;
        	float t90 = t93.y / t94;
        	float t89 = t93.z / t94;
        	t82.xyz = t82.xyz * t91 + t83.xyz * t90 + t84.xyz * t89;
        	t82.w = dot(float3(t85, t83.w, t84.w), float3(t91, t90, t89));
        	float4 t95;
        	float3 t96;
        	if (t36.y > 0) {
        		if (t77.x > 0.00100000005) {
        			t95 = _t2.SampleGrad(sampler_t2, float3(t39, t40, t75.y), t80.xyx, t80.zwz);
        		} else {
        			t95 = 0;
        		}
        		float4 t97;
        		if (t77.y > 0.00100000005) {
        			t97 = _t2.SampleGrad(sampler_t2, float3(t35, t37, t75.y), t78.xyx, t78.zwz);
        		} else {
        			t97 = 0;
        		}
        		float4 t98;
        		if (t77.z > 0.00100000005) {
        			t98 = _t2.SampleGrad(sampler_t2, float3(t41, t42, t75.y), t81.xyx, t81.zwz);
        		} else {
        			t98 = 0;
        		}
        		float t99 = max(3 * t86 + t98.w, max(3 * t87 + t97.w, 3 * t88 + t95.w)) - _pad_cb0[11].x;
        		float3 t100 = max(float3(3 * t88 + t95.w, 3 * t87 + t97.w, 3 * t86 + t98.w) - t99, 0);
        		float t101 = t100.x + t100.y + t100.z;
        		t96 = t100 / t101;
        		t95 = t95 * t96.x + t97 * t96.y + t98 * t96.z;
        	} else {
        		t95 = 0;
        		t96 = t77;
        	}
        	float3 t102;
        	float4 t103;
        	if (t36.z > 0) {
        		if (t77.x > 0.00100000005) {
        			t103 = _t2.SampleGrad(sampler_t2, float3(t39, t40, t75.z), t80.xyx, t80.zwz);
        		} else {
        			t103 = 0;
        		}
        		float4 t104;
        		if (t77.y > 0.00100000005) {
        			t104 = _t2.SampleGrad(sampler_t2, float3(t35, t37, t75.z), t78.xyx, t78.zwz);
        		} else {
        			t104 = 0;
        		}
        		float4 t105;
        		if (t77.z > 0.00100000005) {
        			t105 = _t2.SampleGrad(sampler_t2, float3(t41, t42, t75.z), t81.xyx, t81.zwz);
        		} else {
        			t105 = 0;
        		}
        		float t106 = max(3 * t86 + t105.w, max(3 * t87 + t104.w, 3 * t88 + t103.w)) - _pad_cb0[11].x;
        		float3 t107 = max(float3(3 * t88 + t103.w, 3 * t87 + t104.w, 3 * t86 + t105.w) - t106, 0);
        		float t108 = t107.x + t107.y + t107.z;
        		t102 = t107 / t108;
        		t103 = float4(dot(float3(t103.x, t102.y, t105.x), float3(t102.x, t104.x, t102.z)), dot(float3(t103.y, t102.y, t105.y), float3(t102.x, t104.y, t102.z)), dot(float3(t103.z, t102.y, t105.z), float3(t102.x, t104.z, t102.z)), dot(float3(t103.w, t102.y, t105.w), float3(t102.x, t104.w, t102.z)));
        	} else {
        		t102 = t77;
        		t103 = 0;
        	}
        	float4 t109;
        	if (t36.w > 0) {
        		float4 t110;
        		if (t77.x > 0.00100000005) {
        			t110 = _t2.SampleGrad(sampler_t2, float3(t39, t40, t75.w), t80.xyx, t80.zwz);
        		} else {
        			t110 = 0;
        		}
        		float4 t111;
        		if (t77.y > 0.00100000005) {
        			t111 = _t2.SampleGrad(sampler_t2, float3(t35, t37, t75.w), t78.xyx, t78.zwz);
        		} else {
        			t111 = 0;
        		}
        		if (t77.z > 0.00100000005) {
        			t109 = _t2.SampleGrad(sampler_t2, float3(t41, t42, t75.w), t81.xyx, t81.zwz);
        		} else {
        			t109 = 0;
        		}
        		float t112 = max(3 * t86 + t109.w, max(3 * t87 + t111.w, 3 * t88 + t110.w)) - _pad_cb0[11].x;
        		float3 t113 = max(float3(3 * t88 + t110.w, 3 * t87 + t111.w, 3 * t86 + t109.w) - t112, 0);
        		float t114 = t113.x + t113.y + t113.z;
        		t77 = t113 / t114;
        		t109 = float4(dot(float3(t110.x, t77.y, t109.x), float3(t77.x, t111.x, t77.z)), dot(float3(t110.y, t77.y, t109.y), float3(t77.x, t111.y, t77.z)), dot(float3(t110.z, t77.y, t109.z), float3(t77.x, t111.z, t77.z)), dot(float3(t110.w, t77.y, t109.w), float3(t77.x, t111.w, t77.z)));
        	} else {
        		t109 = 0;
        	}
        	float t115 = max(max(t109.w, 0.00100000005) * t36.w, max(max(max(t103.w, 0.00100000005) * t36.z, max(t95.w, 0.00100000005) * t36.y), max(t85, 0.00100000005) * t36.x));
        	float t116 = max(t115 * _pad_cb0[11].x, 0.0000999999975);
        	float t117 = 1 / t116;
        	float t118 = t115 - t116;
        	float4 t119 = saturate(t117 * (max(float4(t85, t95.w, t103.w, t109.w), 0.00100000005) * t36 - t118));
        	float t120 = 1 / max(t119.y + t119.x + t119.z + t119.w, 0.00100000005);
        	t36 = t119 * t120;
        	float3 t121;
        	if (t91 > 0.00100000005) {
        		t121 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.x), t80.xyx, t80.zwz).wyx;
        	} else {
        		t121 = float3(0.5, 0.5, 0);
        	}
        	float3 t122;
        	if (t90 > 0.00100000005) {
        		t122 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.x), t78.xyx, t78.zwz).wyx;
        	} else {
        		t122 = float3(0.5, 0.5, 0);
        	}
        	float3 t123;
        	if (t89 > 0.00100000005) {
        		t123 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t75.x), t81.xyx, t81.zwz).wyx;
        	} else {
        		t123 = float3(0.5, 0.5, 0);
        	}
        	float2 t133 = 2 * t121.xy - 1;
        	float t134 = t38.x * t133.x;
        	float2 t136 = 2 * t123.xy - 1;
        	float t137 = t38.y * t136.x;
        	float2 t139 = 2 * t122.xy - 1;
        	float t132 = i.texcoord1.z;
        	float t131 = i.texcoord1.y;
        	float t130 = abs(i.texcoord1.x) + 1;
        	float t135 = t132 * -t134 + t131 * -t133.y + t130;
        	float t129 = i.texcoord1.x;
        	float t128 = i.texcoord1.z;
        	float t127 = abs(i.texcoord1.y) + 1;
        	float t140 = t129 * (t34 * t139.x) + t128 * -t139.y + t127;
        	float t126 = i.texcoord1.x;
        	float t125 = i.texcoord1.y;
        	float t124 = abs(i.texcoord1.z) + 1;
        	float t138 = t126 * -t137 + t125 * -t136.y + t124;
        	float3 t141 = float3(t38.x * (t135 * t130 / t130 - 1) * t91 + t90 * (t140 * t129 / t127 - t34 * t139.x) + (t138 * t126 / t124 - t137) * t89, (t135 * t131 / t130 - t133.y) * t91 + t90 * (t34 * (t140 * t127 / t127 - 1)) + (t138 * t125 / t124 - t136.y) * t89, (t135 * t132 / t130 - t134) * t91 + t90 * (t140 * t128 / t127 - t139.y) + t79 * (t138 * t124 / t124 - 1) * t89);
        	float3 t142 = float3(i.texcoord2.x * t141.x + i.texcoord2.y * t141.y + i.texcoord2.z * t141.z, -t74.x * t141.x - t74.y * t141.y - t74.z * t141.z, dot(float3(t121.z, t90, t123.z), float3(t91, t122.z, t89)));
        	float3 t143;
        	if (t36.y > 0) {
        		float3 t144;
        		if (t96.x > 0.00100000005) {
        			t144 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.y), t80.xyx, t80.zwz).wyx;
        		} else {
        			t144 = float3(0.5, 0.5, 0);
        		}
        		float3 t145;
        		if (t96.y > 0.00100000005) {
        			t145 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.y), t78.xyx, t78.zwz).wyx;
        		} else {
        			t145 = float3(0.5, 0.5, 0);
        		}
        		float3 t146;
        		if (t96.z > 0.00100000005) {
        			t146 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t75.y), t81.xyx, t81.zwz).wyx;
        		} else {
        			t146 = float3(0.5, 0.5, 0);
        		}
        		float2 t147 = 2 * t144.xy - 1;
        		float t148 = t38.x * t147.x;
        		float t149 = t132 * -t148 + t131 * -t147.y + t130;
        		float2 t150 = 2 * t146.xy - 1;
        		float t151 = t38.y * t150.x;
        		float t152 = t126 * -t151 + t125 * -t150.y + t124;
        		float2 t153 = 2 * t145.xy - 1;
        		float t154 = t129 * (t34 * t153.x) + t128 * -t153.y + t127;
        		float3 t155 = float3(t38.x * (t149 * t130 / t130 - 1) * t96.x + t96.y * (t154 * t129 / t127 - t34 * t153.x) + (t152 * t126 / t124 - t151) * t96.z, (t149 * t131 / t130 - t147.y) * t96.x + t96.y * (t34 * (t154 * t127 / t127 - 1)) + (t152 * t125 / t124 - t150.y) * t96.z, (t149 * t132 / t130 - t148) * t96.x + t96.y * (t154 * t128 / t127 - t153.y) + t79 * (t152 * t124 / t124 - 1) * t96.z);
        		t143 = float3(i.texcoord2.x * t155.x + i.texcoord2.y * t155.y + i.texcoord2.z * t155.z, -t74.x * t155.x - t74.y * t155.y - t74.z * t155.z, dot(float3(t144.z, t96.y, t146.z), float3(t96.x, t145.z, t96.z)));
        	} else {
        		t143 = 0;
        	}
        	float3 t156;
        	if (t36.z > 0) {
        		float3 t157;
        		if (t102.x > 0.00100000005) {
        			t157 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.z), t80.xyx, t80.zwz).wyx;
        		} else {
        			t157 = float3(0.5, 0.5, 0);
        		}
        		float3 t158;
        		if (t102.y > 0.00100000005) {
        			t158 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.z), t78.xyx, t78.zwz).wyx;
        		} else {
        			t158 = float3(0.5, 0.5, 0);
        		}
        		float3 t159;
        		if (t102.z > 0.00100000005) {
        			t159 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t75.z), t81.xyx, t81.zwz).wyx;
        		} else {
        			t159 = float3(0.5, 0.5, 0);
        		}
        		float2 t160 = 2 * t157.xy - 1;
        		float t161 = t38.x * t160.x;
        		float t162 = t132 * -t161 + t131 * -t160.y + t130;
        		float2 t163 = 2 * t159.xy - 1;
        		float t164 = t38.y * t163.x;
        		float t165 = t126 * -t164 + t125 * -t163.y + t124;
        		float2 t166 = 2 * t158.xy - 1;
        		float t167 = t129 * (t34 * t166.x) + t128 * -t166.y + t127;
        		float3 t168 = float3(t38.x * (t162 * t130 / t130 - 1) * t102.x + t102.y * (t167 * t129 / t127 - t34 * t166.x) + (t165 * t126 / t124 - t164) * t102.z, (t162 * t131 / t130 - t160.y) * t102.x + t102.y * (t34 * (t167 * t127 / t127 - 1)) + (t165 * t125 / t124 - t163.y) * t102.z, (t162 * t132 / t130 - t161) * t102.x + t102.y * (t167 * t128 / t127 - t166.y) + t79 * (t165 * t124 / t124 - 1) * t102.z);
        		t156 = float3(i.texcoord2.x * t168.x + i.texcoord2.y * t168.y + i.texcoord2.z * t168.z, -t74.x * t168.x - t74.y * t168.y - t74.z * t168.z, dot(float3(t157.z, t102.y, t159.z), float3(t102.x, t158.z, t102.z)));
        	} else {
        		t156 = 0;
        	}
        	float t169;
        	if (t36.w > 0) {
        		float3 t170;
        		if (t77.x > 0.00100000005) {
        			t170 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.w), t80.xyx, t80.zwz).wyx;
        		} else {
        			t170 = float3(0.5, 0.5, 0);
        		}
        		float3 t171;
        		if (t77.y > 0.00100000005) {
        			t171 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.w), t78.xyx, t78.zwz).wyx;
        		} else {
        			t171 = float3(0.5, 0.5, 0);
        		}
        		float3 t172;
        		if (t77.z > 0.00100000005) {
        			t172 = _t3.SampleGrad(sampler_t3, float3(t41, t42, t75.w), t81.xyx, t81.zwz).wyx;
        		} else {
        			t172 = float3(0.5, 0.5, 0);
        		}
        		float2 t173 = 2 * t170.xy - 1;
        		float t174 = t38.x * t173.x;
        		float t175 = t132 * -t174 + t131 * -t173.y + t130;
        		float2 t176 = 2 * t172.xy - 1;
        		float t177 = t38.y * t176.x;
        		float t178 = t126 * -t177 + t125 * -t176.y + t124;
        		float2 t179 = 2 * t171.xy - 1;
        		float t180 = t129 * (t34 * t179.x) + t128 * -t179.y + t127;
        		float3 t181 = float3(t38.x * (t175 * t130 / t130 - 1) * t77.x + t77.y * (t180 * t129 / t127 - t34 * t179.x) + (t178 * t126 / t124 - t177) * t77.z, (t175 * t131 / t130 - t173.y) * t77.x + t77.y * (t34 * (t180 * t127 / t127 - 1)) + (t178 * t125 / t124 - t176.y) * t77.z, (t175 * t132 / t130 - t174) * t77.x + t77.y * (t180 * t128 / t127 - t179.y) + t79 * (t178 * t124 / t124 - 1) * t77.z);
        		t38.x = i.texcoord2.x * t181.x + i.texcoord2.y * t181.y + i.texcoord2.z * t181.z;
        		t34 = -t74.x * t181.x - t74.y * t181.y - t74.z * t181.z;
        		t169 = dot(float3(t170.z, t77.y, t172.z), float3(t77.x, t171.z, t77.z));
        	} else {
        		t38.x = 0;
        		t34 = 0;
        		t169 = 0;
        	}
        	float2 t184 = float2(dot(float4(t142.x, t36.y, t156.x, t38.x), float4(t36.x, t143.x, t36.zw)), dot(float4(t142.y, t36.y, t156.y, t34), float4(t36.x, t143.y, t36.zw)));
        	float t185 = _t2.SampleLevel(sampler_t2, float3(t76, t75.x), 11).x;
        	float t186 = _t3.SampleLevel(sampler_t3, float3(t76, t75.x), 11).x;
        	float t187 = saturate(t185 + 2) * saturate(t186 + 2);
        	float3 t188 = t187 * float3(t184, sqrt(1 - min(dot(t184, t184), 1)));
        	float3 t189 = _pad_cb0[4].xyz * i.texcoord.x + i.texcoord.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord.z;
        	float3 t190 = float3(dot(float4(t82.x, t36.y, t103.x, t109.x), float4(t36.x, t95.x, t36.zw)), dot(float4(t82.y, t36.y, t103.y, t109.y), float4(t36.x, t95.y, t36.zw)), dot(float4(t82.z, t36.y, t103.z, t109.z), float4(t36.x, t95.z, t36.zw)));
        	float3 t191 = t187 * t190;
        	float3 t182 = _WorldSpaceLightPos0.xyz - i.texcoord;
        	float t192 = t188.x * i.texcoord2.z - t74.z * t188.y + t188.z * i.texcoord1.z;
        	float t193 = t188.x * i.texcoord2.y - t74.y * t188.y + t188.z * i.texcoord1.y;
        	float t194 = t188.x * i.texcoord2.x - t74.x * t188.y + t188.z * i.texcoord1.x;
        	float t183 = 1 / length(t182);
        	t74.x = normalize(float3(t194, t193, t192)).x;
        	t74.y = normalize(float3(t194, t193, t192)).y;
        	t74.z = normalize(float3(t194, t193, t192)).z;
        	float2 t195 = t189.xy + _pad_cb0[7].xy;
        	t36.z = dot(float4(t142.z, t36.y, t156.z, t169), float4(t36.x, t143.z, t36.zw));
        	float t196 = t189.z + _pad_cb0[7].z;
        	float3 t197 = normalize(_pad_cb1[4].xyz - i.texcoord);
        	float3 t198 = t182 * t183;
        	float4 t199;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t200 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb3[1].xyz * i.texcoord.x + i.texcoord.y * _pad_cb3[2].xyz + _pad_cb3[3].xyz * i.texcoord.z + _pad_cb3[4].xyz : i.texcoord) - _pad_cb3[6].xyz) * _pad_cb3[5].xyz;
        		float t201 = max(0.25 * t200.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t199 = _t1.Sample(sampler_t1, float3(t201, t200.yz));
        	} else {
        		t199 = 1;
        	}
        	float t202 = dot(t74, t197);
        	float t203 = 1 - abs(t202);
        	float t204 = t203 * t203;
        	float t205 = saturate(dot(t74, t198));
        	float t206 = 1 - t205;
        	float t207 = t206 * t206;
        	float t208 = max((1 - t36.z) * (1 - t36.z), 0.00200000009);
        	float3 t209 = t182 * t183 + t197;
        	float3 t210 = t209 * rsqrt(max(dot(t209, t209), 0.00100000005));
        	float t211 = saturate(dot(t198, t210));
        	float t212 = t211 * t211;
        	float t213 = dot((float2)t212, (float2)(1 - t36.z)) - 0.5;
        	float t214 = t205 * ((t213 * (t203 * (t204 * t204)) + 1) * (t213 * (t206 * (t207 * t207)) + 1));
        	float t215 = 1 - t211;
        	float t216 = t215 * t215;
        	float t217 = 0.959999979 * (t215 * (t216 * t216)) + 0.0399999991;
        	float t218 = saturate(dot(t74, t210));
        	float t219 = (t218 * (t208 * t208) - t218) * t218 + 1;
        	float t220 = max(t205 * (3.14159274 * (0.318309873 * (t208 * t208) / (t219 * t219 + 0.000000100000001) * (0.5 / (t205 * lerp(t208, 1, abs(t202)) + abs(t202) * lerp(t208, 1, t205) + 0.00000999999975)))), 0);
        	float t221 = _t0.Sample(sampler_t0, dot(float3(t195, t196), float3(t195, t196))).x;
        	float t222 = saturate(dot(_pad_cb2[46], t199)) * t221;
        	float3 t223 = t222 * _pad_cb0[2].xyz;
        	return float4(0.959999979 * t191 * (t214 * t223) + t217 * (t223 * t220), 1);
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
        // 变体来源: MicroSplat_Terrain__1_.p0.126.Vertex + MicroSplat_Terrain__1_.p0.168.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_11;
        float4 _uCB0_12;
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
        	float4 t21 = _t6.Sample(sampler_t6, t0).wxyz;
        	float4 t22 = float4(t6.z ? float2(t5.z, t3.z) : float2(t8 ? t3.z : t7, t5.z), t3.z >= t5.z, t6.z ? 0 : t8 ? 1 : t4 ? 0.0 : 0.0);
        	float4 t23 = t6.x ? float4(t3.z, 1, t5.xy) : float4(t5.x, t4 ? 0.0 : 0.0, t6.y ? float2(t3.z, t5.y) : float2(t5.y, t22.y));
        	bool3 t24 = t3.w >= t23.xzw;
        	float4 t25 = float4(t6.y ? t5.z : t22.x, t3.z >= t5.y, t6.y ? 0 : t22.zw);
        	float3 t26 = t6.x ? float3(t5.z, 0, 0) : t25.xzy;
        	bool t27 = t3.w >= t26.x;
        	float4 t28 = t24.z ? float4(t23.w, t3.w, 2, t26.y) : float4(t27 ? t3.w : t26.x, t23.w, t26.y, t27 ? 2 : t6.x ? 0 : t25.w);
        	float4 t29 = t24.x ? float4(t3.w, 2, t23.xz) : float4(t23.xy, t24.y ? float2(t3.w, t23.z) : float2(t23.z, t28.y));
        	bool3 t30 = t3.x >= t29.xzw;
        	float4 t31 = t24.y ? float4(t23.w, 2, t26.zy) : float4(t28.x, t26.z, t28.zw);
        	float3 t32 = t24.x ? float3(t23.w, t26.z, t23.y) : t31.xzy;
        	bool t33 = t3.x >= t32.x;
        	float4 t34 = t30.z ? float4(t29.w, t3.x, 3, t32.y) : float4(t33 ? t3.x : t32.x, t29.w, t32.y, t33 ? 3 : t24.x ? t26.y : t31.w);
        	float4 t48 = t30.x ? float4(t3.x, 3, t29.xz) : float4(t29.xy, t30.y ? float2(t3.x, t29.z) : float2(t29.z, t34.y));
        	bool3 t49 = t21.y >= t48.xzw;
        	float4 t50 = t30.y ? float4(t29.w, 3, t32.zy) : float4(t34.x, t32.z, t34.zw);
        	float3 t51 = t30.x ? float3(t29.w, t32.z, t29.y) : t50.xzy;
        	bool t52 = t21.y >= t51.x;
        	float4 t53 = t49.z ? float4(t48.w, t21.y, 4, t51.y) : float4(t52 ? t21.y : t51.x, t48.w, t51.y, t52 ? 4 : t30.x ? t32.y : t50.w);
        	float4 t54 = t49.x ? float4(t21.y, 4, t48.xz) : float4(t48.xy, t49.y ? float2(t21.y, t48.z) : float2(t48.z, t53.y));
        	bool3 t55 = t21.z >= t54.xzw;
        	float4 t56 = t49.y ? float4(t48.w, 4, t51.zy) : float4(t53.x, t51.z, t53.zw);
        	float3 t57 = t49.x ? float3(t48.w, t51.z, t48.y) : t56.xzy;
        	bool t58 = t21.z >= t57.x;
        	float4 t59 = t55.z ? float4(t54.w, t21.z, 5, t57.y) : float4(t58 ? t21.z : t57.x, t54.w, t57.y, t58 ? 5 : t49.x ? t51.y : t56.w);
        	float4 t60 = t55.x ? float4(t21.z, 5, t54.xz) : float4(t54.xy, t55.y ? float2(t21.z, t54.z) : float2(t54.z, t59.y));
        	bool3 t61 = t21.w >= t60.xzw;
        	float4 t62 = t55.y ? float4(t54.w, 5, t57.zy) : float4(t59.x, t57.z, t59.zw);
        	float3 t63 = t55.x ? float3(t54.w, t57.z, t54.y) : t62.xzy;
        	bool t64 = t21.w >= t63.x;
        	float4 t65 = t61.z ? float4(t60.w, t21.w, 6, t63.y) : float4(t64 ? t21.w : t63.x, t60.w, t63.y, t64 ? 6 : t55.x ? t57.y : t62.w);
        	float4 t66 = t61.x ? float4(t21.w, 6, t60.xz) : float4(t60.xy, t61.y ? float2(t21.w, t60.z) : float2(t60.z, t65.y));
        	bool3 t67 = t21.x >= t66.xzw;
        	float t68 = t67.x ? t21.x : t66.x;
        	bool t69 = 0 >= t68;
        	float4 t70 = t61.y ? float4(t60.w, 6, t63.zy) : float4(t65.x, t63.z, t65.zw);
        	float3 t71 = t61.x ? float3(t60.wy, t63.z) : t70.xyz;
        	bool t72 = t21.x >= t71.x;
        	float4 t73 = t67.z ? float4(t21.x, t66.w, 7, t71.z) : float4(t66.w, t72 ? t21.x : t71.x, t71.z, t72 ? 7 : t61.x ? t63.y : t70.w);
        	float4 t74 = t69 ? float4(1, 0, 0, 0) : float4(t68, t67.x ? t66.xzw : t67.y ? float3(t21.x, t66.zw) : float3(t66.z, t73.xy));
        	float4 t75 = 0.100000001 * _uCB0_16.xyxy;
        	float3 t78 = 0;
        	float3 t79 = 0;
        	float2 t80 = float2(1, 0);
        	float t36 = normalize(t2).x;
        	float2 t81 = float2(-t36, 0);
        	float t35 = normalize(t2).y;
        	float t37 = normalize(t2).z;
        	float3 t76 = pow(abs(float3(t36, t35, t37)), abs(_uCB0_15.x));
        	float t77 = 1 / max(t76.y + t76.x + t76.z, 0.00100000005);
        	float3 t38 = float3(t35, t81.x, 0) / length(float2(t35, t81.x));
        	float3 t82 = normalize(cross(float3(t36, t35, t37), t38));
        	float4 t83 = t67.x ? float4(7, t66.y, t71.yz) : float4(t66.y, t67.y ? float3(7, t71.yz) : float3(t71.y, t73.zw));
        	float4 t41 = normalize(t74);
        	float2 t84 = i.texccoord3.xy * _pad_cb0[10].xy + _pad_cb0[10].zw;
        	float2 t43;
        	t43.x = t36 < 0 ? -1.0 : 1.0;
        	float t39 = t35 < 0 ? -1.0 : 1.0;
        	float3 t85 = t76 * t77;
        	float t40 = t39 * (_uCB0_16.z - t75.z * i.texcoord.x);
        	float t18 = ddy(t40);
        	float t20 = ddx(t40);
        	float t42 = t75.w * i.texcoord.z + _uCB0_16.w;
        	float t17 = ddy(t42);
        	float t19 = ddx(t42);
        	float4 t86 = float4(dot((float4)t20, t41), dot((float4)t19, t41), dot((float4)t18, t41), dot((float4)t17, t41));
        	float t45 = i.texcoord.y * t75.y + _uCB0_16.w;
        	float t13 = ddy(t45);
        	float t15 = ddx(t45);
        	float t47 = i.texcoord.y * t75.w + _uCB0_16.w;
        	float t9 = ddy(t47);
        	float t11 = ddx(t47);
        	t43.y = t37 < 0 ? 1.0 : -1.0;
        	float t87 = t37 < 0 ? -1.0 : 1.0;
        	float t44 = t43.x * (i.texcoord.z * t75.x + _uCB0_16.z);
        	float t14 = ddy(t44);
        	float t16 = ddx(t44);
        	float t46 = t43.y * (i.texcoord.x * t75.z + _uCB0_16.z);
        	float t10 = ddy(t46);
        	float t12 = ddx(t46);
        	float4 t88 = float4(dot((float4)t16, t41), dot((float4)t15, t41), dot((float4)t14, t41), dot((float4)t13, t41));
        	float4 t89 = float4(dot((float4)t12, t41), dot((float4)t11, t41), dot((float4)t10, t41), dot((float4)t9, t41));
        	float4 t90;
        	if (t85.x > 0.00100000005) {
        		t90 = _t3.SampleGrad(sampler_t3, float3(t44, t45, t83.x), t88.xyx, t88.zwz);
        	} else {
        		t90 = 0;
        	}
        	float4 t91;
        	if (t85.y > 0.00100000005) {
        		t91 = _t3.SampleGrad(sampler_t3, float3(t40, t42, t83.x), t86.xyx, t86.zwz);
        	} else {
        		t91 = 0;
        	}
        	float4 t92;
        	if (t85.z > 0.00100000005) {
        		t92 = _t3.SampleGrad(sampler_t3, float3(t46, t47, t83.x), t89.xyx, t89.zwz);
        	} else {
        		t92 = 0;
        	}
        	float t93 = t90.w;
        	float t96 = t85.x / (t85.x + t85.y + t85.z);
        	float t95 = t85.y / (t85.x + t85.y + t85.z);
        	float t94 = t85.z / (t85.x + t85.y + t85.z);
        	float t100 = max(3 * t94 + t92.w, max(3 * t95 + t91.w, 3 * t96 + t93)) - _uCB0_11.x;
        	float3 t101 = max(float3(3 * t96 + t93, 3 * t95 + t91.w, 3 * t94 + t92.w) - t100, 0);
        	float t102 = t101.x + t101.y + t101.z;
        	float t99 = t101.x / t102;
        	float t98 = t101.y / t102;
        	float t97 = t101.z / t102;
        	t90.xyz = t90.xyz * t99 + t91.xyz * t98 + t92.xyz * t97;
        	t90.w = dot(float3(t93, t91.w, t92.w), float3(t99, t98, t97));
        	float4 t103;
        	float3 t104;
        	if (t41.y > 0) {
        		if (t85.x > 0.00100000005) {
        			t103 = _t3.SampleGrad(sampler_t3, float3(t44, t45, t83.y), t88.xyx, t88.zwz);
        		} else {
        			t103 = 0;
        		}
        		float4 t105;
        		if (t85.y > 0.00100000005) {
        			t105 = _t3.SampleGrad(sampler_t3, float3(t40, t42, t83.y), t86.xyx, t86.zwz);
        		} else {
        			t105 = 0;
        		}
        		float4 t106;
        		if (t85.z > 0.00100000005) {
        			t106 = _t3.SampleGrad(sampler_t3, float3(t46, t47, t83.y), t89.xyx, t89.zwz);
        		} else {
        			t106 = 0;
        		}
        		float t107 = max(3 * t94 + t106.w, max(3 * t95 + t105.w, 3 * t96 + t103.w)) - _uCB0_11.x;
        		float3 t108 = max(float3(3 * t96 + t103.w, 3 * t95 + t105.w, 3 * t94 + t106.w) - t107, 0);
        		float t109 = t108.x + t108.y + t108.z;
        		t104 = t108 / t109;
        		t103 = t103 * t104.x + t105 * t104.y + t106 * t104.z;
        	} else {
        		t103 = 0;
        		t104 = t85;
        	}
        	float3 t110;
        	float4 t111;
        	if (t41.z > 0) {
        		if (t85.x > 0.00100000005) {
        			t111 = _t3.SampleGrad(sampler_t3, float3(t44, t45, t83.z), t88.xyx, t88.zwz);
        		} else {
        			t111 = 0;
        		}
        		float4 t112;
        		if (t85.y > 0.00100000005) {
        			t112 = _t3.SampleGrad(sampler_t3, float3(t40, t42, t83.z), t86.xyx, t86.zwz);
        		} else {
        			t112 = 0;
        		}
        		float4 t113;
        		if (t85.z > 0.00100000005) {
        			t113 = _t3.SampleGrad(sampler_t3, float3(t46, t47, t83.z), t89.xyx, t89.zwz);
        		} else {
        			t113 = 0;
        		}
        		float t114 = max(3 * t94 + t113.w, max(3 * t95 + t112.w, 3 * t96 + t111.w)) - _uCB0_11.x;
        		float3 t115 = max(float3(3 * t96 + t111.w, 3 * t95 + t112.w, 3 * t94 + t113.w) - t114, 0);
        		float t116 = t115.x + t115.y + t115.z;
        		t110 = t115 / t116;
        		t111 = float4(dot(float3(t111.x, t110.y, t113.x), float3(t110.x, t112.x, t110.z)), dot(float3(t111.y, t110.y, t113.y), float3(t110.x, t112.y, t110.z)), dot(float3(t111.z, t110.y, t113.z), float3(t110.x, t112.z, t110.z)), dot(float3(t111.w, t110.y, t113.w), float3(t110.x, t112.w, t110.z)));
        	} else {
        		t110 = t85;
        		t111 = 0;
        	}
        	float4 t117;
        	if (t41.w > 0) {
        		float4 t118;
        		if (t85.x > 0.00100000005) {
        			t118 = _t3.SampleGrad(sampler_t3, float3(t44, t45, t83.w), t88.xyx, t88.zwz);
        		} else {
        			t118 = 0;
        		}
        		float4 t119;
        		if (t85.y > 0.00100000005) {
        			t119 = _t3.SampleGrad(sampler_t3, float3(t40, t42, t83.w), t86.xyx, t86.zwz);
        		} else {
        			t119 = 0;
        		}
        		if (t85.z > 0.00100000005) {
        			t117 = _t3.SampleGrad(sampler_t3, float3(t46, t47, t83.w), t89.xyx, t89.zwz);
        		} else {
        			t117 = 0;
        		}
        		float t120 = max(3 * t94 + t117.w, max(3 * t95 + t119.w, 3 * t96 + t118.w)) - _uCB0_11.x;
        		float3 t121 = max(float3(3 * t96 + t118.w, 3 * t95 + t119.w, 3 * t94 + t117.w) - t120, 0);
        		float t122 = t121.x + t121.y + t121.z;
        		t85 = t121 / t122;
        		t117 = float4(dot(float3(t118.x, t85.y, t117.x), float3(t85.x, t119.x, t85.z)), dot(float3(t118.y, t85.y, t117.y), float3(t85.x, t119.y, t85.z)), dot(float3(t118.z, t85.y, t117.z), float3(t85.x, t119.z, t85.z)), dot(float3(t118.w, t85.y, t117.w), float3(t85.x, t119.w, t85.z)));
        	} else {
        		t117 = 0;
        	}
        	float t123 = max(max(t117.w, 0.00100000005) * t41.w, max(max(max(t111.w, 0.00100000005) * t41.z, max(t103.w, 0.00100000005) * t41.y), max(t93, 0.00100000005) * t41.x));
        	float t124 = max(t123 * _uCB0_11.x, 0.0000999999975);
        	float t125 = 1 / t124;
        	float t126 = t123 - t124;
        	float4 t127 = saturate(t125 * (max(float4(t93, t103.w, t111.w, t117.w), 0.00100000005) * t41 - t126));
        	float t128 = 1 / max(t127.y + t127.x + t127.z + t127.w, 0.00100000005);
        	t41 = t127 * t128;
        	float3 t129;
        	if (t99 > 0.00100000005) {
        		t129 = _t4.SampleGrad(sampler_t4, float3(t44, t45, t83.x), t88.xyx, t88.zwz).wyx;
        	} else {
        		t129 = float3(0.5, 0.5, 0);
        	}
        	float3 t130;
        	if (t98 > 0.00100000005) {
        		t130 = _t4.SampleGrad(sampler_t4, float3(t40, t42, t83.x), t86.xyx, t86.zwz).wyx;
        	} else {
        		t130 = float3(0.5, 0.5, 0);
        	}
        	float3 t131;
        	if (t97 > 0.00100000005) {
        		t131 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t83.x), t89.xyx, t89.zwz).wyx;
        	} else {
        		t131 = float3(0.5, 0.5, 0);
        	}
        	float2 t141 = 2 * t131.xy - 1;
        	float t142 = t43.y * t141.x;
        	float2 t144 = 2 * t129.xy - 1;
        	float t145 = t43.x * t144.x;
        	float2 t147 = 2 * t130.xy - 1;
        	float t140 = t37;
        	float t139 = t35;
        	float t138 = abs(t36) + 1;
        	float t146 = t140 * -t145 + t139 * -t144.y + t138;
        	float t137 = t36;
        	float t136 = t37;
        	float t135 = abs(t35) + 1;
        	float t148 = t137 * (t39 * t147.x) + t136 * -t147.y + t135;
        	float t134 = t36;
        	float t133 = t35;
        	float t132 = abs(t37) + 1;
        	float t143 = t134 * -t142 + t133 * -t141.y + t132;
        	float2 t149 = float2(t43.x * (t146 * t138 / t138 - 1) * t99 + t98 * (t148 * t137 / t135 - t39 * t147.x) + (t143 * t134 / t132 - t142) * t97, (t146 * t139 / t138 - t144.y) * t99 + t98 * (t39 * (t148 * t135 / t135 - 1)) + (t143 * t133 / t132 - t141.y) * t97);
        	float3 t150 = float3(t38.x * t149.x + t38.y * t149.y, -t82.x * t149.x - t82.y * t149.y - t82.z * ((t146 * t140 / t138 - t145) * t99 + t98 * (t148 * t136 / t135 - t147.y) + t87 * (t143 * t132 / t132 - 1) * t97), dot(float3(t129.z, t98, t131.z), float3(t99, t130.z, t97)));
        	float3 t151;
        	if (t41.y > 0) {
        		float3 t152;
        		if (t104.x > 0.00100000005) {
        			t152 = _t4.SampleGrad(sampler_t4, float3(t44, t45, t83.y), t88.xyx, t88.zwz).wyx;
        		} else {
        			t152 = float3(0.5, 0.5, 0);
        		}
        		float3 t153;
        		if (t104.y > 0.00100000005) {
        			t153 = _t4.SampleGrad(sampler_t4, float3(t40, t42, t83.y), t86.xyx, t86.zwz).wyx;
        		} else {
        			t153 = float3(0.5, 0.5, 0);
        		}
        		float3 t154;
        		if (t104.z > 0.00100000005) {
        			t154 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t83.y), t89.xyx, t89.zwz).wyx;
        		} else {
        			t154 = float3(0.5, 0.5, 0);
        		}
        		float2 t155 = 2 * t154.xy - 1;
        		float t156 = t43.y * t155.x;
        		float t157 = t134 * -t156 + t133 * -t155.y + t132;
        		float2 t158 = 2 * t152.xy - 1;
        		float t159 = t43.x * t158.x;
        		float t160 = t140 * -t159 + t139 * -t158.y + t138;
        		float2 t161 = 2 * t153.xy - 1;
        		float t162 = t137 * (t39 * t161.x) + t136 * -t161.y + t135;
        		float2 t163 = float2(t43.x * (t160 * t138 / t138 - 1) * t104.x + t104.y * (t162 * t137 / t135 - t39 * t161.x) + (t157 * t134 / t132 - t156) * t104.z, (t160 * t139 / t138 - t158.y) * t104.x + t104.y * (t39 * (t162 * t135 / t135 - 1)) + (t157 * t133 / t132 - t155.y) * t104.z);
        		t151 = float3(t38.x * t163.x + t38.y * t163.y, -t82.x * t163.x - t82.y * t163.y - t82.z * ((t160 * t140 / t138 - t159) * t104.x + t104.y * (t162 * t136 / t135 - t161.y) + t87 * (t157 * t132 / t132 - 1) * t104.z), dot(float3(t152.z, t104.y, t154.z), float3(t104.x, t153.z, t104.z)));
        	} else {
        		t151 = 0;
        	}
        	float3 t164;
        	if (t41.z > 0) {
        		float3 t165;
        		if (t110.x > 0.00100000005) {
        			t165 = _t4.SampleGrad(sampler_t4, float3(t44, t45, t83.z), t88.xyx, t88.zwz).wyx;
        		} else {
        			t165 = float3(0.5, 0.5, 0);
        		}
        		float3 t166;
        		if (t110.y > 0.00100000005) {
        			t166 = _t4.SampleGrad(sampler_t4, float3(t40, t42, t83.z), t86.xyx, t86.zwz).wyx;
        		} else {
        			t166 = float3(0.5, 0.5, 0);
        		}
        		float3 t167;
        		if (t110.z > 0.00100000005) {
        			t167 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t83.z), t89.xyx, t89.zwz).wyx;
        		} else {
        			t167 = float3(0.5, 0.5, 0);
        		}
        		float2 t168 = 2 * t167.xy - 1;
        		float t169 = t43.y * t168.x;
        		float t170 = t134 * -t169 + t133 * -t168.y + t132;
        		float2 t171 = 2 * t165.xy - 1;
        		float t172 = t43.x * t171.x;
        		float t173 = t140 * -t172 + t139 * -t171.y + t138;
        		float2 t174 = 2 * t166.xy - 1;
        		float t175 = t137 * (t39 * t174.x) + t136 * -t174.y + t135;
        		float2 t176 = float2(t43.x * (t173 * t138 / t138 - 1) * t110.x + t110.y * (t175 * t137 / t135 - t39 * t174.x) + (t170 * t134 / t132 - t169) * t110.z, (t173 * t139 / t138 - t171.y) * t110.x + t110.y * (t39 * (t175 * t135 / t135 - 1)) + (t170 * t133 / t132 - t168.y) * t110.z);
        		t164 = float3(t38.x * t176.x + t38.y * t176.y, -t82.x * t176.x - t82.y * t176.y - t82.z * ((t173 * t140 / t138 - t172) * t110.x + t110.y * (t175 * t136 / t135 - t174.y) + t87 * (t170 * t132 / t132 - 1) * t110.z), dot(float3(t165.z, t110.y, t167.z), float3(t110.x, t166.z, t110.z)));
        	} else {
        		t164 = 0;
        	}
        	float t177;
        	if (t41.w > 0) {
        		float3 t178;
        		if (t85.x > 0.00100000005) {
        			t178 = _t4.SampleGrad(sampler_t4, float3(t44, t45, t83.w), t88.xyx, t88.zwz).wyx;
        		} else {
        			t178 = float3(0.5, 0.5, 0);
        		}
        		float3 t179;
        		if (t85.y > 0.00100000005) {
        			t179 = _t4.SampleGrad(sampler_t4, float3(t40, t42, t83.w), t86.xyx, t86.zwz).wyx;
        		} else {
        			t179 = float3(0.5, 0.5, 0);
        		}
        		float3 t180;
        		if (t85.z > 0.00100000005) {
        			t180 = _t4.SampleGrad(sampler_t4, float3(t46, t47, t83.w), t89.xyx, t89.zwz).wyx;
        		} else {
        			t180 = float3(0.5, 0.5, 0);
        		}
        		float2 t181 = 2 * t180.xy - 1;
        		float t182 = t43.y * t181.x;
        		float t183 = t134 * -t182 + t133 * -t181.y + t132;
        		float2 t184 = 2 * t178.xy - 1;
        		float t185 = t43.x * t184.x;
        		float t186 = t140 * -t185 + t139 * -t184.y + t138;
        		float2 t187 = 2 * t179.xy - 1;
        		float t188 = t137 * (t39 * t187.x) + t136 * -t187.y + t135;
        		float2 t189 = float2(t43.x * (t186 * t138 / t138 - 1) * t85.x + t85.y * (t188 * t137 / t135 - t39 * t187.x) + (t183 * t134 / t132 - t182) * t85.z, (t186 * t139 / t138 - t184.y) * t85.x + t85.y * (t39 * (t188 * t135 / t135 - 1)) + (t183 * t133 / t132 - t181.y) * t85.z);
        		t43.x = t38.x * t189.x + t38.y * t189.y;
        		t39 = -t82.x * t189.x - t82.y * t189.y - t82.z * ((t186 * t140 / t138 - t185) * t85.x + t85.y * (t188 * t136 / t135 - t187.y) + t87 * (t183 * t132 / t132 - 1) * t85.z);
        		t177 = dot(float3(t178.z, t85.y, t180.z), float3(t85.x, t179.z, t85.z));
        	} else {
        		t43.x = 0;
        		t39 = 0;
        		t177 = 0;
        	}
        	float2 t192 = float2(dot(float4(t150.x, t41.y, t164.x, t43.x), float4(t41.x, t151.x, t41.zw)), dot(float4(t150.y, t41.y, t164.y, t39), float4(t41.x, t151.y, t41.zw)));
        	float t193 = _t3.SampleLevel(sampler_t3, float3(t84, t83.x), 11).x;
        	float t194 = _t4.SampleLevel(sampler_t4, float3(t84, t83.x), 11).x;
        	float t195 = saturate(t193 + 2) * saturate(t194 + 2);
        	float3 t196 = t195 * float3(t192, sqrt(1 - min(dot(t192, t192), 1)));
        	float3 t197 = float3(dot(float4(t90.x, t41.y, t111.x, t117.x), float4(t41.x, t103.x, t41.zw)), dot(float4(t90.y, t41.y, t111.y, t117.y), float4(t41.x, t103.y, t41.zw)), dot(float4(t90.z, t41.y, t111.z, t117.z), float4(t41.x, t103.z, t41.zw)));
        	float3 t198 = _pad_cb0[4].xyz * i.texcoord.x + i.texcoord.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord.z + _pad_cb0[7].xyz;
        	float3 t199 = t195 * t197;
        	float3 t190 = _uCB2_0.xyz - i.texcoord;
        	float t200 = t196.x * t38.z - t82.z * t196.y + t196.z * t37;
        	float t201 = t196.x * t38.y - t82.y * t196.y + t196.z * t35;
        	float t202 = t196.x * t38.x - t82.x * t196.y + t196.z * t36;
        	float t191 = 1 / length(t190);
        	t36 = normalize(float3(t202, t201, t200)).x;
        	t35 = normalize(float3(t202, t201, t200)).y;
        	t37 = normalize(float3(t202, t201, t200)).z;
        	float3 t203 = normalize(_pad_cb1[4].xyz - i.texcoord);
        	float3 t204 = t190 * t191;
        	t41.z = dot(float4(t150.z, t41.y, t164.z, t177), float4(t41.x, t151.z, t41.zw));
        	float4 t205;
        	if (_uCB3_0.x == 1) {
        		float3 t206 = ((_uCB3_0.y == 1 ? _uCB3_1.xyz * i.texcoord.x + i.texcoord.y * _uCB3_2.xyz + _uCB3_3.xyz * i.texcoord.z + _uCB3_4.xyz : i.texcoord) - _uCB3_6.xyz) * _uCB3_5.xyz;
        		float t207 = max(0.25 * t206.x + 0.75, 0.5 * _uCB3_0.z + 0.75);
        		t205 = _t1.Sample(sampler_t1, float3(t207, t206.yz));
        	} else {
        		t205 = 1;
        	}
        	float t208 = t36 * t203.x + t35 * t203.y + t37 * t203.z;
        	float t209 = 1 - abs(t208);
        	float t210 = t209 * t209;
        	float t211 = saturate(t36 * t204.x + t35 * t204.y + t37 * t204.z);
        	float t212 = 1 - t211;
        	float t213 = t212 * t212;
        	float t214 = max((1 - t41.z) * (1 - t41.z), 0.00200000009);
        	float3 t215 = t190 * t191 + t203;
        	float3 t216 = t215 * rsqrt(max(dot(t215, t215), 0.00100000005));
        	float t217 = saturate(dot(t204, t216));
        	float t218 = t217 * t217;
        	float t219 = dot((float2)t218, (float2)(1 - t41.z)) - 0.5;
        	float t220 = t211 * ((t219 * (t209 * (t210 * t210)) + 1) * (t219 * (t212 * (t213 * t213)) + 1));
        	float t221 = 1 - t217;
        	float t222 = t221 * t221;
        	float t223 = 0.959999979 * (t221 * (t222 * t222)) + 0.0399999991;
        	float t224 = saturate(t36 * t216.x + t35 * t216.y + t37 * t216.z);
        	float t225 = (t224 * (t214 * t214) - t224) * t224 + 1;
        	float t226 = max(t211 * (3.14159274 * (0.318309873 * (t214 * t214) / (t225 * t225 + 0.000000100000001) * (0.5 / (t211 * lerp(t214, 1, abs(t208)) + abs(t208) * lerp(t214, 1, t211) + 0.00000999999975)))), 0);
        	float t227 = _t0.Sample(sampler_t0, dot(t198, t198)).x;
        	float t228 = saturate(dot(_uCB2_46, t205)) * t227;
        	float3 t229 = t228 * unity_ObjectToWorld[2].xyz;
        	return float4(0.959999979 * t199 * (t220 * t229) + t223 * (t229 * t226), 1);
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
        	float3 t8 = normalize(i.texcoord1.xzy);
        	float4 t21 = float4(t4.z ? float2(t3.z, t1.z) : float2(t6 ? t1.z : t5, t3.z), t1.z >= t3.z, t4.z ? 0 : t6 ? 1 : t2 ? 0.0 : 0.0);
        	float4 t22 = t4.x ? float4(t1.z, 1, t3.xy) : float4(t3.x, t2 ? 0.0 : 0.0, t4.y ? float2(t1.z, t3.y) : float2(t3.y, t21.y));
        	bool3 t23 = t1.w >= t22.xzw;
        	float4 t24 = float4(t4.y ? t3.z : t21.x, t1.z >= t3.y, t4.y ? 0 : t21.zw);
        	float3 t25 = t4.x ? float3(t3.z, 0, 0) : t24.xzy;
        	bool t26 = t1.w >= t25.x;
        	float4 t27 = t23.z ? float4(t22.w, t1.w, 2, t25.y) : float4(t26 ? t1.w : t25.x, t22.w, t25.y, t26 ? 2 : t4.x ? 0 : t24.w);
        	float4 t28 = t23.x ? float4(t1.w, 2, t22.xz) : float4(t22.xy, t23.y ? float2(t1.w, t22.z) : float2(t22.z, t27.y));
        	bool3 t29 = t1.x >= t28.xzw;
        	float4 t30 = t23.y ? float4(t22.w, 2, t25.zy) : float4(t27.x, t25.z, t27.zw);
        	float3 t31 = t23.x ? float3(t22.w, t25.z, t22.y) : t30.xzy;
        	bool t32 = t1.x >= t31.x;
        	float4 t33 = t29.z ? float4(t28.w, t1.x, 3, t31.y) : float4(t32 ? t1.x : t31.x, t28.w, t31.y, t32 ? 3 : t23.x ? t25.y : t30.w);
        	float4 t43 = t29.x ? float4(t1.x, 3, t28.xz) : float4(t28.xy, t29.y ? float2(t1.x, t28.z) : float2(t28.z, t33.y));
        	bool3 t44 = t7.y >= t43.xzw;
        	float4 t45 = t29.y ? float4(t28.w, 3, t31.zy) : float4(t33.x, t31.z, t33.zw);
        	float3 t46 = t29.x ? float3(t28.w, t31.z, t28.y) : t45.xzy;
        	bool t47 = t7.y >= t46.x;
        	float4 t48 = t44.z ? float4(t43.w, t7.y, 4, t46.y) : float4(t47 ? t7.y : t46.x, t43.w, t46.y, t47 ? 4 : t29.x ? t31.y : t45.w);
        	float4 t49 = t44.x ? float4(t7.y, 4, t43.xz) : float4(t43.xy, t44.y ? float2(t7.y, t43.z) : float2(t43.z, t48.y));
        	bool3 t50 = t7.z >= t49.xzw;
        	float4 t51 = t44.y ? float4(t43.w, 4, t46.zy) : float4(t48.x, t46.z, t48.zw);
        	float3 t52 = t44.x ? float3(t43.w, t46.z, t43.y) : t51.xzy;
        	bool t53 = t7.z >= t52.x;
        	float4 t54 = t50.z ? float4(t49.w, t7.z, 5, t52.y) : float4(t53 ? t7.z : t52.x, t49.w, t52.y, t53 ? 5 : t44.x ? t46.y : t51.w);
        	float4 t55 = t50.x ? float4(t7.z, 5, t49.xz) : float4(t49.xy, t50.y ? float2(t7.z, t49.z) : float2(t49.z, t54.y));
        	bool3 t56 = t7.w >= t55.xzw;
        	float4 t57 = t50.y ? float4(t49.w, 5, t52.zy) : float4(t54.x, t52.z, t54.zw);
        	float3 t58 = t50.x ? float3(t49.w, t52.z, t49.y) : t57.xzy;
        	bool t59 = t7.w >= t58.x;
        	float4 t60 = t56.z ? float4(t55.w, t7.w, 6, t58.y) : float4(t59 ? t7.w : t58.x, t55.w, t58.y, t59 ? 6 : t50.x ? t52.y : t57.w);
        	float4 t61 = t56.x ? float4(t7.w, 6, t55.xz) : float4(t55.xy, t56.y ? float2(t7.w, t55.z) : float2(t55.z, t60.y));
        	bool3 t62 = t7.x >= t61.xzw;
        	float t63 = t62.x ? t7.x : t61.x;
        	bool t64 = 0 >= t63;
        	float4 t65 = t56.y ? float4(t55.w, 6, t58.zy) : float4(t60.x, t58.z, t60.zw);
        	float3 t66 = t56.x ? float3(t55.wy, t58.z) : t65.xyz;
        	bool t67 = t7.x >= t66.x;
        	float4 t68 = t62.z ? float4(t7.x, t61.w, 7, t66.z) : float4(t61.w, t67 ? t7.x : t66.x, t66.z, t67 ? 7 : t56.x ? t58.y : t65.w);
        	float4 t69 = t64 ? float4(1, 0, 0, 0) : float4(t63, t62.x ? t61.xzw : t62.y ? float3(t7.x, t61.zw) : float3(t61.z, t68.xy));
        	float4 t70 = 0.100000001 * _uCB0_12.xyxy;
        	float3 t71 = pow(abs(t8), abs(_uCB0_11.x));
        	float t72 = 1 / max(t71.z + t71.x + t71.y, 0.00100000005);
        	float2 t73 = float2(1, 0);
        	float3 t74 = cross(i.texcoord2.xyz, i.texcoord1) * i.texcoord2.w;
        	float4 t75 = t62.x ? float4(7, t61.y, t66.yz) : float4(t61.y, t62.y ? float3(7, t66.yz) : float3(t66.y, t68.zw));
        	float4 t36 = normalize(t69);
        	float2 t76 = i.texccoord3.xy * _uCB0_6.xy + _uCB0_6.zw;
        	float3 t77 = t71.xzy * t72;
        	float2 t38;
        	t38.x = t8.x < 0 ? -1.0 : 1.0;
        	float t34 = t8.z < 0 ? -1.0 : 1.0;
        	float t35 = t34 * (_uCB0_12.z - t70.z * i.texcoord.x);
        	float t18 = ddy(t35);
        	float t20 = ddx(t35);
        	float t37 = t70.w * i.texcoord.z + _uCB0_12.w;
        	float t17 = ddy(t37);
        	float t19 = ddx(t37);
        	float4 t78 = float4(dot((float4)t20, t36), dot((float4)t19, t36), dot((float4)t18, t36), dot((float4)t17, t36));
        	float t40 = i.texcoord.y * t70.y + _uCB0_12.w;
        	float t13 = ddy(t40);
        	float t15 = ddx(t40);
        	float t42 = i.texcoord.y * t70.w + _uCB0_12.w;
        	float t9 = ddy(t42);
        	float t11 = ddx(t42);
        	t38.y = t8.y < 0 ? 1.0 : -1.0;
        	float t79 = t8.y < 0 ? -1.0 : 1.0;
        	float t39 = t38.x * (i.texcoord.z * t70.x + _uCB0_12.z);
        	float t14 = ddy(t39);
        	float t16 = ddx(t39);
        	float t41 = t38.y * (i.texcoord.x * t70.z + _uCB0_12.z);
        	float t10 = ddy(t41);
        	float t12 = ddx(t41);
        	float4 t80 = float4(dot((float4)t16, t36), dot((float4)t15, t36), dot((float4)t14, t36), dot((float4)t13, t36));
        	float4 t81 = float4(dot((float4)t12, t36), dot((float4)t11, t36), dot((float4)t10, t36), dot((float4)t9, t36));
        	float4 t82;
        	if (t77.x > 0.00100000005) {
        		t82 = _t0.SampleGrad(sampler_t0, float3(t39, t40, t75.x), t80.xyx, t80.zwz);
        	} else {
        		t82 = 0;
        	}
        	float4 t83;
        	if (t77.y > 0.00100000005) {
        		t83 = _t0.SampleGrad(sampler_t0, float3(t35, t37, t75.x), t78.xyx, t78.zwz);
        	} else {
        		t83 = 0;
        	}
        	float4 t84;
        	if (t77.z > 0.00100000005) {
        		t84 = _t0.SampleGrad(sampler_t0, float3(t41, t42, t75.x), t81.xyx, t81.zwz);
        	} else {
        		t84 = 0;
        	}
        	float t85 = t82.w;
        	float t95 = t77.x + t77.y + t77.z;
        	float t88 = t77.x / t95;
        	float t87 = t77.y / t95;
        	float t86 = t77.z / t95;
        	float t92 = max(3 * t86 + t84.w, max(3 * t87 + t83.w, 3 * t88 + t85)) - _uCB0_7.x;
        	float3 t93 = max(float3(3 * t88 + t85, 3 * t87 + t83.w, 3 * t86 + t84.w) - t92, 0);
        	float t94 = t93.x + t93.y + t93.z;
        	float t91 = t93.x / t94;
        	float t90 = t93.y / t94;
        	float t89 = t93.z / t94;
        	t82.xyz = t82.xyz * t91 + t83.xyz * t90 + t84.xyz * t89;
        	t82.w = dot(float3(t85, t83.w, t84.w), float3(t91, t90, t89));
        	float4 t96;
        	float3 t97;
        	if (t36.y > 0) {
        		if (t77.x > 0.00100000005) {
        			t96 = _t0.SampleGrad(sampler_t0, float3(t39, t40, t75.y), t80.xyx, t80.zwz);
        		} else {
        			t96 = 0;
        		}
        		float4 t98;
        		if (t77.y > 0.00100000005) {
        			t98 = _t0.SampleGrad(sampler_t0, float3(t35, t37, t75.y), t78.xyx, t78.zwz);
        		} else {
        			t98 = 0;
        		}
        		float4 t99;
        		if (t77.z > 0.00100000005) {
        			t99 = _t0.SampleGrad(sampler_t0, float3(t41, t42, t75.y), t81.xyx, t81.zwz);
        		} else {
        			t99 = 0;
        		}
        		float t100 = max(3 * t86 + t99.w, max(3 * t87 + t98.w, 3 * t88 + t96.w)) - _uCB0_7.x;
        		float3 t101 = max(float3(3 * t88 + t96.w, 3 * t87 + t98.w, 3 * t86 + t99.w) - t100, 0);
        		float t102 = t101.x + t101.y + t101.z;
        		t97 = t101 / t102;
        		t96 = t96 * t97.x + t98 * t97.y + t99 * t97.z;
        	} else {
        		t96 = 0;
        		t97 = t77;
        	}
        	float3 t103;
        	float4 t104;
        	if (t36.z > 0) {
        		if (t77.x > 0.00100000005) {
        			t104 = _t0.SampleGrad(sampler_t0, float3(t39, t40, t75.z), t80.xyx, t80.zwz);
        		} else {
        			t104 = 0;
        		}
        		float4 t105;
        		if (t77.y > 0.00100000005) {
        			t105 = _t0.SampleGrad(sampler_t0, float3(t35, t37, t75.z), t78.xyx, t78.zwz);
        		} else {
        			t105 = 0;
        		}
        		float4 t106;
        		if (t77.z > 0.00100000005) {
        			t106 = _t0.SampleGrad(sampler_t0, float3(t41, t42, t75.z), t81.xyx, t81.zwz);
        		} else {
        			t106 = 0;
        		}
        		float t107 = max(3 * t86 + t106.w, max(3 * t87 + t105.w, 3 * t88 + t104.w)) - _uCB0_7.x;
        		float3 t108 = max(float3(3 * t88 + t104.w, 3 * t87 + t105.w, 3 * t86 + t106.w) - t107, 0);
        		float t109 = t108.x + t108.y + t108.z;
        		t103 = t108 / t109;
        		t104 = float4(dot(float3(t104.x, t103.y, t106.x), float3(t103.x, t105.x, t103.z)), dot(float3(t104.y, t103.y, t106.y), float3(t103.x, t105.y, t103.z)), dot(float3(t104.z, t103.y, t106.z), float3(t103.x, t105.z, t103.z)), dot(float3(t104.w, t103.y, t106.w), float3(t103.x, t105.w, t103.z)));
        	} else {
        		t103 = t77;
        		t104 = 0;
        	}
        	float4 t110;
        	if (t36.w > 0) {
        		float4 t111;
        		if (t77.x > 0.00100000005) {
        			t111 = _t0.SampleGrad(sampler_t0, float3(t39, t40, t75.w), t80.xyx, t80.zwz);
        		} else {
        			t111 = 0;
        		}
        		float4 t112;
        		if (t77.y > 0.00100000005) {
        			t112 = _t0.SampleGrad(sampler_t0, float3(t35, t37, t75.w), t78.xyx, t78.zwz);
        		} else {
        			t112 = 0;
        		}
        		if (t77.z > 0.00100000005) {
        			t110 = _t0.SampleGrad(sampler_t0, float3(t41, t42, t75.w), t81.xyx, t81.zwz);
        		} else {
        			t110 = 0;
        		}
        		float t113 = max(3 * t86 + t110.w, max(3 * t87 + t112.w, 3 * t88 + t111.w)) - _uCB0_7.x;
        		float3 t114 = max(float3(3 * t88 + t111.w, 3 * t87 + t112.w, 3 * t86 + t110.w) - t113, 0);
        		float t115 = t114.x + t114.y + t114.z;
        		t77 = t114 / t115;
        		t110 = float4(dot(float3(t111.x, t77.y, t110.x), float3(t77.x, t112.x, t77.z)), dot(float3(t111.y, t77.y, t110.y), float3(t77.x, t112.y, t77.z)), dot(float3(t111.z, t77.y, t110.z), float3(t77.x, t112.z, t77.z)), dot(float3(t111.w, t77.y, t110.w), float3(t77.x, t112.w, t77.z)));
        	} else {
        		t110 = 0;
        	}
        	float t116 = max(max(t110.w, 0.00100000005) * t36.w, max(max(max(t104.w, 0.00100000005) * t36.z, max(t96.w, 0.00100000005) * t36.y), max(t85, 0.00100000005) * t36.x));
        	float t117 = max(t116 * _uCB0_7.x, 0.0000999999975);
        	float t118 = 1 / t117;
        	float t119 = t116 - t117;
        	float4 t120 = saturate(t118 * (max(float4(t85, t96.w, t104.w, t110.w), 0.00100000005) * t36 - t119));
        	float t121 = 1 / max(t120.y + t120.x + t120.z + t120.w, 0.00100000005);
        	t36 = t120 * t121;
        	float4 t122;
        	if (t91 > 0.00100000005) {
        		t122 = _t1.SampleGrad(sampler_t1, float3(t39, t40, t75.x), t80.xyx, t80.zwz).wyxz;
        	} else {
        		t122 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t123;
        	if (t90 > 0.00100000005) {
        		t123 = _t1.SampleGrad(sampler_t1, float3(t35, t37, t75.x), t78.xyx, t78.zwz).wyxz;
        	} else {
        		t123 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t124;
        	if (t89 > 0.00100000005) {
        		t124 = _t1.SampleGrad(sampler_t1, float3(t41, t42, t75.x), t81.xyx, t81.zwz).wyxz;
        	} else {
        		t124 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t134 = 2 * t122.xy - 1;
        	float t135 = t38.x * t134.x;
        	float2 t137 = 2 * t124.xy - 1;
        	float t138 = t38.y * t137.x;
        	float2 t140 = 2 * t123.xy - 1;
        	float t133 = i.texcoord1.z;
        	float t132 = i.texcoord1.y;
        	float t131 = abs(i.texcoord1.x) + 1;
        	float t136 = t133 * -t135 + t132 * -t134.y + t131;
        	float t130 = i.texcoord1.x;
        	float t129 = i.texcoord1.z;
        	float t128 = abs(i.texcoord1.y) + 1;
        	float t141 = t130 * (t34 * t140.x) + t129 * -t140.y + t128;
        	float t127 = i.texcoord1.x;
        	float t126 = i.texcoord1.y;
        	float t125 = abs(i.texcoord1.z) + 1;
        	float t139 = t127 * -t138 + t126 * -t137.y + t125;
        	float3 t142 = float3(t38.x * (t136 * t131 / t131 - 1) * t91 + t90 * (t141 * t130 / t128 - t34 * t140.x) + (t139 * t127 / t125 - t138) * t89, (t136 * t132 / t131 - t134.y) * t91 + t90 * (t34 * (t141 * t128 / t128 - 1)) + (t139 * t126 / t125 - t137.y) * t89, (t136 * t133 / t131 - t135) * t91 + t90 * (t141 * t129 / t128 - t140.y) + t79 * (t139 * t125 / t125 - 1) * t89);
        	float4 t143 = float4(i.texcoord2.x * t142.x + i.texcoord2.y * t142.y + i.texcoord2.z * t142.z, -t74.x * t142.x - t74.y * t142.y - t74.z * t142.z, dot(float3(t122.z, t90, t124.z), float3(t91, t123.z, t89)), dot(float3(t122.w, t90, t124.w), float3(t91, t123.w, t89)));
        	float4 t144;
        	if (t36.y > 0) {
        		float4 t145;
        		if (t97.x > 0.00100000005) {
        			t145 = _t1.SampleGrad(sampler_t1, float3(t39, t40, t75.y), t80.xyx, t80.zwz).wyxz;
        		} else {
        			t145 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t146;
        		if (t97.y > 0.00100000005) {
        			t146 = _t1.SampleGrad(sampler_t1, float3(t35, t37, t75.y), t78.xyx, t78.zwz).wyxz;
        		} else {
        			t146 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t147;
        		if (t97.z > 0.00100000005) {
        			t147 = _t1.SampleGrad(sampler_t1, float3(t41, t42, t75.y), t81.xyx, t81.zwz).wyxz;
        		} else {
        			t147 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t148 = 2 * t145.xy - 1;
        		float t149 = t38.x * t148.x;
        		float t150 = t133 * -t149 + t132 * -t148.y + t131;
        		float2 t151 = 2 * t147.xy - 1;
        		float t152 = t38.y * t151.x;
        		float t153 = t127 * -t152 + t126 * -t151.y + t125;
        		float2 t154 = 2 * t146.xy - 1;
        		float t155 = t130 * (t34 * t154.x) + t129 * -t154.y + t128;
        		float3 t156 = float3(t38.x * (t150 * t131 / t131 - 1) * t97.x + t97.y * (t155 * t130 / t128 - t34 * t154.x) + (t153 * t127 / t125 - t152) * t97.z, (t150 * t132 / t131 - t148.y) * t97.x + t97.y * (t34 * (t155 * t128 / t128 - 1)) + (t153 * t126 / t125 - t151.y) * t97.z, (t150 * t133 / t131 - t149) * t97.x + t97.y * (t155 * t129 / t128 - t154.y) + t79 * (t153 * t125 / t125 - 1) * t97.z);
        		t144 = float4(i.texcoord2.x * t156.x + i.texcoord2.y * t156.y + i.texcoord2.z * t156.z, -t74.x * t156.x - t74.y * t156.y - t74.z * t156.z, dot(float3(t145.z, t97.y, t147.z), float3(t97.x, t146.z, t97.z)), dot(float3(t145.w, t97.y, t147.w), float3(t97.x, t146.w, t97.z)));
        	} else {
        		t144 = float4(0, 0, 0, 1);
        	}
        	float4 t157;
        	if (t36.z > 0) {
        		float4 t158;
        		if (t103.x > 0.00100000005) {
        			t158 = _t1.SampleGrad(sampler_t1, float3(t39, t40, t75.z), t80.xyx, t80.zwz).wyxz;
        		} else {
        			t158 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t159;
        		if (t103.y > 0.00100000005) {
        			t159 = _t1.SampleGrad(sampler_t1, float3(t35, t37, t75.z), t78.xyx, t78.zwz).wyxz;
        		} else {
        			t159 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t160;
        		if (t103.z > 0.00100000005) {
        			t160 = _t1.SampleGrad(sampler_t1, float3(t41, t42, t75.z), t81.xyx, t81.zwz).wyxz;
        		} else {
        			t160 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t161 = 2 * t158.xy - 1;
        		float t162 = t38.x * t161.x;
        		float t163 = t133 * -t162 + t132 * -t161.y + t131;
        		float2 t164 = 2 * t160.xy - 1;
        		float t165 = t38.y * t164.x;
        		float t166 = t127 * -t165 + t126 * -t164.y + t125;
        		float2 t167 = 2 * t159.xy - 1;
        		float t168 = t130 * (t34 * t167.x) + t129 * -t167.y + t128;
        		float3 t169 = float3(t38.x * (t163 * t131 / t131 - 1) * t103.x + t103.y * (t168 * t130 / t128 - t34 * t167.x) + (t166 * t127 / t125 - t165) * t103.z, (t163 * t132 / t131 - t161.y) * t103.x + t103.y * (t34 * (t168 * t128 / t128 - 1)) + (t166 * t126 / t125 - t164.y) * t103.z, (t163 * t133 / t131 - t162) * t103.x + t103.y * (t168 * t129 / t128 - t167.y) + t79 * (t166 * t125 / t125 - 1) * t103.z);
        		t157 = float4(i.texcoord2.x * t169.x + i.texcoord2.y * t169.y + i.texcoord2.z * t169.z, -t74.x * t169.x - t74.y * t169.y - t74.z * t169.z, dot(float3(t158.z, t103.y, t160.z), float3(t103.x, t159.z, t103.z)), dot(float3(t158.w, t103.y, t160.w), float3(t103.x, t159.w, t103.z)));
        	} else {
        		t157 = float4(0, 0, 0, 1);
        	}
        	float2 t170;
        	if (t36.w > 0) {
        		float4 t171;
        		if (t77.x > 0.00100000005) {
        			t171 = _t1.SampleGrad(sampler_t1, float3(t39, t40, t75.w), t80.xyx, t80.zwz).wyxz;
        		} else {
        			t171 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t172;
        		if (t77.y > 0.00100000005) {
        			t172 = _t1.SampleGrad(sampler_t1, float3(t35, t37, t75.w), t78.xyx, t78.zwz).wyxz;
        		} else {
        			t172 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t173;
        		if (t77.z > 0.00100000005) {
        			t173 = _t1.SampleGrad(sampler_t1, float3(t41, t42, t75.w), t81.xyx, t81.zwz).wyxz;
        		} else {
        			t173 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t174 = 2 * t171.xy - 1;
        		float t175 = t38.x * t174.x;
        		float t176 = t133 * -t175 + t132 * -t174.y + t131;
        		float2 t177 = 2 * t173.xy - 1;
        		float t178 = t38.y * t177.x;
        		float t179 = t127 * -t178 + t126 * -t177.y + t125;
        		float2 t180 = 2 * t172.xy - 1;
        		float t181 = t130 * (t34 * t180.x) + t129 * -t180.y + t128;
        		float3 t182 = float3(t38.x * (t176 * t131 / t131 - 1) * t77.x + t77.y * (t181 * t130 / t128 - t34 * t180.x) + (t179 * t127 / t125 - t178) * t77.z, (t176 * t132 / t131 - t174.y) * t77.x + t77.y * (t34 * (t181 * t128 / t128 - 1)) + (t179 * t126 / t125 - t177.y) * t77.z, (t176 * t133 / t131 - t175) * t77.x + t77.y * (t181 * t129 / t128 - t180.y) + t79 * (t179 * t125 / t125 - 1) * t77.z);
        		t38.x = i.texcoord2.x * t182.x + i.texcoord2.y * t182.y + i.texcoord2.z * t182.z;
        		t34 = -t74.x * t182.x - t74.y * t182.y - t74.z * t182.z;
        		t170 = float2(dot(float3(t171.z, t77.y, t173.z), float3(t77.x, t172.z, t77.z)), dot(float3(t171.w, t77.y, t173.w), float3(t77.x, t172.w, t77.z)));
        	} else {
        		t38.x = 0;
        		t34 = 0;
        		t170 = float2(0, 1);
        	}
        	float t183 = _t0.SampleLevel(sampler_t0, float3(t76, t75.x), 11).x;
        	float t184 = _t1.SampleLevel(sampler_t1, float3(t76, t75.x), 11).x;
        	float t185 = saturate(t183 + 2) * saturate(t184 + 2);
        	float4 t186 = t143 * t36.x + t36.y * t144 + t157 * t36.z;
        	float2 t187 = float2(t38.x, t34) * t36.w + t186.xy;
        	float3 t188 = t185 * float3(t187, sqrt(1 - min(dot(t187, t187), 1)));
        	float3 t189 = normalize(t188.x * i.texcoord2.xyz - t74 * t188.y + t188.z * i.texcoord1);
        	o.sv_target = float4(0.959999979 * (t185 * (t82.xyz * t36.x + t36.y * t96.xyz + t104.xyz * t36.z + t110.xyz * t36.w)), t170.y * t36.w + t186.w);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, t170.x * t36.w + t186.z);
        	o.sv_target2 = float4(0.5 * t189 + 0.5, 1);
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
        // 变体来源: MicroSplat_Terrain__1_.p0.176.Vertex + MicroSplat_Terrain__1_.p0.192.Fragment
        float4 _pad_cb0[64];
        cbuffer UnityLighting : register(b0)
        {
        };
        Texture2D _t0;
        Texture2DArray<float> _t1;
        Texture2DArray<float> _t2;
        Texture2D _t3;
        Texture2D _t4;
        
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
        	float4 t21 = _t4.Sample(sampler_t4, t0).wxyz;
        	float4 t22 = float4(t6.z ? float2(t5.z, t3.z) : float2(t8 ? t3.z : t7, t5.z), t3.z >= t5.z, t6.z ? 0 : t8 ? 1 : t4 ? 0.0 : 0.0);
        	float4 t23 = t6.x ? float4(t3.z, 1, t5.xy) : float4(t5.x, t4 ? 0.0 : 0.0, t6.y ? float2(t3.z, t5.y) : float2(t5.y, t22.y));
        	bool3 t24 = t3.w >= t23.xzw;
        	float4 t25 = float4(t6.y ? t5.z : t22.x, t3.z >= t5.y, t6.y ? 0 : t22.zw);
        	float3 t26 = t6.x ? float3(t5.z, 0, 0) : t25.xzy;
        	bool t27 = t3.w >= t26.x;
        	float4 t28 = t24.z ? float4(t23.w, t3.w, 2, t26.y) : float4(t27 ? t3.w : t26.x, t23.w, t26.y, t27 ? 2 : t6.x ? 0 : t25.w);
        	float4 t29 = t24.x ? float4(t3.w, 2, t23.xz) : float4(t23.xy, t24.y ? float2(t3.w, t23.z) : float2(t23.z, t28.y));
        	bool3 t30 = t3.x >= t29.xzw;
        	float4 t31 = t24.y ? float4(t23.w, 2, t26.zy) : float4(t28.x, t26.z, t28.zw);
        	float3 t32 = t24.x ? float3(t23.w, t26.z, t23.y) : t31.xzy;
        	bool t33 = t3.x >= t32.x;
        	float4 t34 = t30.z ? float4(t29.w, t3.x, 3, t32.y) : float4(t33 ? t3.x : t32.x, t29.w, t32.y, t33 ? 3 : t24.x ? t26.y : t31.w);
        	float4 t48 = t30.x ? float4(t3.x, 3, t29.xz) : float4(t29.xy, t30.y ? float2(t3.x, t29.z) : float2(t29.z, t34.y));
        	bool3 t49 = t21.y >= t48.xzw;
        	float4 t50 = t30.y ? float4(t29.w, 3, t32.zy) : float4(t34.x, t32.z, t34.zw);
        	float3 t51 = t30.x ? float3(t29.w, t32.z, t29.y) : t50.xzy;
        	bool t52 = t21.y >= t51.x;
        	float4 t53 = t49.z ? float4(t48.w, t21.y, 4, t51.y) : float4(t52 ? t21.y : t51.x, t48.w, t51.y, t52 ? 4 : t30.x ? t32.y : t50.w);
        	float4 t54 = t49.x ? float4(t21.y, 4, t48.xz) : float4(t48.xy, t49.y ? float2(t21.y, t48.z) : float2(t48.z, t53.y));
        	bool3 t55 = t21.z >= t54.xzw;
        	float4 t56 = t49.y ? float4(t48.w, 4, t51.zy) : float4(t53.x, t51.z, t53.zw);
        	float3 t57 = t49.x ? float3(t48.w, t51.z, t48.y) : t56.xzy;
        	bool t58 = t21.z >= t57.x;
        	float4 t59 = t55.z ? float4(t54.w, t21.z, 5, t57.y) : float4(t58 ? t21.z : t57.x, t54.w, t57.y, t58 ? 5 : t49.x ? t51.y : t56.w);
        	float4 t60 = t55.x ? float4(t21.z, 5, t54.xz) : float4(t54.xy, t55.y ? float2(t21.z, t54.z) : float2(t54.z, t59.y));
        	bool3 t61 = t21.w >= t60.xzw;
        	float4 t62 = t55.y ? float4(t54.w, 5, t57.zy) : float4(t59.x, t57.z, t59.zw);
        	float3 t63 = t55.x ? float3(t54.w, t57.z, t54.y) : t62.xzy;
        	bool t64 = t21.w >= t63.x;
        	float4 t65 = t61.z ? float4(t60.w, t21.w, 6, t63.y) : float4(t64 ? t21.w : t63.x, t60.w, t63.y, t64 ? 6 : t55.x ? t57.y : t62.w);
        	float4 t66 = t61.x ? float4(t21.w, 6, t60.xz) : float4(t60.xy, t61.y ? float2(t21.w, t60.z) : float2(t60.z, t65.y));
        	bool3 t67 = t21.x >= t66.xzw;
        	float t68 = t67.x ? t21.x : t66.x;
        	bool t69 = 0 >= t68;
        	float4 t70 = t61.y ? float4(t60.w, 6, t63.zy) : float4(t65.x, t63.z, t65.zw);
        	float3 t71 = t61.x ? float3(t60.wy, t63.z) : t70.xyz;
        	bool t72 = t21.x >= t71.x;
        	float4 t73 = t67.z ? float4(t21.x, t66.w, 7, t71.z) : float4(t66.w, t72 ? t21.x : t71.x, t71.z, t72 ? 7 : t61.x ? t63.y : t70.w);
        	float4 t74 = t69 ? float4(1, 0, 0, 0) : float4(t68, t67.x ? t66.xzw : t67.y ? float3(t21.x, t66.zw) : float3(t66.z, t73.xy));
        	float4 t75 = 0.100000001 * _pad_cb0[12].xyxy;
        	float3 t78 = 0;
        	float3 t79 = 0;
        	float2 t80 = float2(1, 0);
        	float t36 = normalize(t2).x;
        	float2 t81 = float2(-t36, 0);
        	float t35 = normalize(t2).y;
        	float t37 = normalize(t2).z;
        	float3 t76 = pow(abs(float3(t36, t35, t37)), abs(_pad_cb0[11].x));
        	float t77 = 1 / max(t76.y + t76.x + t76.z, 0.00100000005);
        	float3 t38 = float3(t35, t81.x, 0) / length(float2(t35, t81.x));
        	float3 t82 = normalize(cross(float3(t36, t35, t37), t38));
        	float4 t83 = t67.x ? float4(7, t66.y, t71.yz) : float4(t66.y, t67.y ? float3(7, t71.yz) : float3(t71.y, t73.zw));
        	float4 t41 = normalize(t74);
        	float2 t84 = i.texccoord3.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	float2 t43;
        	t43.x = t36 < 0 ? -1.0 : 1.0;
        	float t39 = t35 < 0 ? -1.0 : 1.0;
        	float3 t85 = t76 * t77;
        	float t40 = t39 * (_pad_cb0[12].z - t75.z * i.texcoord.x);
        	float t18 = ddy(t40);
        	float t20 = ddx(t40);
        	float t42 = t75.w * i.texcoord.z + _pad_cb0[12].w;
        	float t17 = ddy(t42);
        	float t19 = ddx(t42);
        	float4 t86 = float4(dot((float4)t20, t41), dot((float4)t19, t41), dot((float4)t18, t41), dot((float4)t17, t41));
        	float t45 = i.texcoord.y * t75.y + _pad_cb0[12].w;
        	float t13 = ddy(t45);
        	float t15 = ddx(t45);
        	float t47 = i.texcoord.y * t75.w + _pad_cb0[12].w;
        	float t9 = ddy(t47);
        	float t11 = ddx(t47);
        	t43.y = t37 < 0 ? 1.0 : -1.0;
        	float t87 = t37 < 0 ? -1.0 : 1.0;
        	float t44 = t43.x * (i.texcoord.z * t75.x + _pad_cb0[12].z);
        	float t14 = ddy(t44);
        	float t16 = ddx(t44);
        	float t46 = t43.y * (i.texcoord.x * t75.z + _pad_cb0[12].z);
        	float t10 = ddy(t46);
        	float t12 = ddx(t46);
        	float4 t88 = float4(dot((float4)t16, t41), dot((float4)t15, t41), dot((float4)t14, t41), dot((float4)t13, t41));
        	float4 t89 = float4(dot((float4)t12, t41), dot((float4)t11, t41), dot((float4)t10, t41), dot((float4)t9, t41));
        	float4 t90;
        	if (t85.x > 0.00100000005) {
        		t90 = _t1.SampleGrad(sampler_t1, float3(t44, t45, t83.x), t88.xyx, t88.zwz);
        	} else {
        		t90 = 0;
        	}
        	float4 t91;
        	if (t85.y > 0.00100000005) {
        		t91 = _t1.SampleGrad(sampler_t1, float3(t40, t42, t83.x), t86.xyx, t86.zwz);
        	} else {
        		t91 = 0;
        	}
        	float4 t92;
        	if (t85.z > 0.00100000005) {
        		t92 = _t1.SampleGrad(sampler_t1, float3(t46, t47, t83.x), t89.xyx, t89.zwz);
        	} else {
        		t92 = 0;
        	}
        	float t93 = t90.w;
        	float t103 = t85.x + t85.y + t85.z;
        	float t96 = t85.x / t103;
        	float t95 = t85.y / t103;
        	float t94 = t85.z / t103;
        	float t100 = max(3 * t94 + t92.w, max(3 * t95 + t91.w, 3 * t96 + t93)) - _pad_cb0[7].x;
        	float3 t101 = max(float3(3 * t96 + t93, 3 * t95 + t91.w, 3 * t94 + t92.w) - t100, 0);
        	float t102 = t101.x + t101.y + t101.z;
        	float t99 = t101.x / t102;
        	float t98 = t101.y / t102;
        	float t97 = t101.z / t102;
        	t90.xyz = t90.xyz * t99 + t91.xyz * t98 + t92.xyz * t97;
        	t90.w = dot(float3(t93, t91.w, t92.w), float3(t99, t98, t97));
        	float4 t104;
        	float3 t105;
        	if (t41.y > 0) {
        		if (t85.x > 0.00100000005) {
        			t104 = _t1.SampleGrad(sampler_t1, float3(t44, t45, t83.y), t88.xyx, t88.zwz);
        		} else {
        			t104 = 0;
        		}
        		float4 t106;
        		if (t85.y > 0.00100000005) {
        			t106 = _t1.SampleGrad(sampler_t1, float3(t40, t42, t83.y), t86.xyx, t86.zwz);
        		} else {
        			t106 = 0;
        		}
        		float4 t107;
        		if (t85.z > 0.00100000005) {
        			t107 = _t1.SampleGrad(sampler_t1, float3(t46, t47, t83.y), t89.xyx, t89.zwz);
        		} else {
        			t107 = 0;
        		}
        		float t108 = max(3 * t94 + t107.w, max(3 * t95 + t106.w, 3 * t96 + t104.w)) - _pad_cb0[7].x;
        		float3 t109 = max(float3(3 * t96 + t104.w, 3 * t95 + t106.w, 3 * t94 + t107.w) - t108, 0);
        		float t110 = t109.x + t109.y + t109.z;
        		t105 = t109 / t110;
        		t104 = t104 * t105.x + t106 * t105.y + t107 * t105.z;
        	} else {
        		t104 = 0;
        		t105 = t85;
        	}
        	float3 t111;
        	float4 t112;
        	if (t41.z > 0) {
        		if (t85.x > 0.00100000005) {
        			t112 = _t1.SampleGrad(sampler_t1, float3(t44, t45, t83.z), t88.xyx, t88.zwz);
        		} else {
        			t112 = 0;
        		}
        		float4 t113;
        		if (t85.y > 0.00100000005) {
        			t113 = _t1.SampleGrad(sampler_t1, float3(t40, t42, t83.z), t86.xyx, t86.zwz);
        		} else {
        			t113 = 0;
        		}
        		float4 t114;
        		if (t85.z > 0.00100000005) {
        			t114 = _t1.SampleGrad(sampler_t1, float3(t46, t47, t83.z), t89.xyx, t89.zwz);
        		} else {
        			t114 = 0;
        		}
        		float t115 = max(3 * t94 + t114.w, max(3 * t95 + t113.w, 3 * t96 + t112.w)) - _pad_cb0[7].x;
        		float3 t116 = max(float3(3 * t96 + t112.w, 3 * t95 + t113.w, 3 * t94 + t114.w) - t115, 0);
        		float t117 = t116.x + t116.y + t116.z;
        		t111 = t116 / t117;
        		t112 = float4(dot(float3(t112.x, t111.y, t114.x), float3(t111.x, t113.x, t111.z)), dot(float3(t112.y, t111.y, t114.y), float3(t111.x, t113.y, t111.z)), dot(float3(t112.z, t111.y, t114.z), float3(t111.x, t113.z, t111.z)), dot(float3(t112.w, t111.y, t114.w), float3(t111.x, t113.w, t111.z)));
        	} else {
        		t111 = t85;
        		t112 = 0;
        	}
        	float4 t118;
        	if (t41.w > 0) {
        		float4 t119;
        		if (t85.x > 0.00100000005) {
        			t119 = _t1.SampleGrad(sampler_t1, float3(t44, t45, t83.w), t88.xyx, t88.zwz);
        		} else {
        			t119 = 0;
        		}
        		float4 t120;
        		if (t85.y > 0.00100000005) {
        			t120 = _t1.SampleGrad(sampler_t1, float3(t40, t42, t83.w), t86.xyx, t86.zwz);
        		} else {
        			t120 = 0;
        		}
        		if (t85.z > 0.00100000005) {
        			t118 = _t1.SampleGrad(sampler_t1, float3(t46, t47, t83.w), t89.xyx, t89.zwz);
        		} else {
        			t118 = 0;
        		}
        		float t121 = max(3 * t94 + t118.w, max(3 * t95 + t120.w, 3 * t96 + t119.w)) - _pad_cb0[7].x;
        		float3 t122 = max(float3(3 * t96 + t119.w, 3 * t95 + t120.w, 3 * t94 + t118.w) - t121, 0);
        		float t123 = t122.x + t122.y + t122.z;
        		t85 = t122 / t123;
        		t118 = float4(dot(float3(t119.x, t85.y, t118.x), float3(t85.x, t120.x, t85.z)), dot(float3(t119.y, t85.y, t118.y), float3(t85.x, t120.y, t85.z)), dot(float3(t119.z, t85.y, t118.z), float3(t85.x, t120.z, t85.z)), dot(float3(t119.w, t85.y, t118.w), float3(t85.x, t120.w, t85.z)));
        	} else {
        		t118 = 0;
        	}
        	float t124 = max(max(t118.w, 0.00100000005) * t41.w, max(max(max(t112.w, 0.00100000005) * t41.z, max(t104.w, 0.00100000005) * t41.y), max(t93, 0.00100000005) * t41.x));
        	float t125 = max(t124 * _pad_cb0[7].x, 0.0000999999975);
        	float t126 = 1 / t125;
        	float t127 = t124 - t125;
        	float4 t128 = saturate(t126 * (max(float4(t93, t104.w, t112.w, t118.w), 0.00100000005) * t41 - t127));
        	float t129 = 1 / max(t128.y + t128.x + t128.z + t128.w, 0.00100000005);
        	t41 = t128 * t129;
        	float4 t130;
        	if (t99 > 0.00100000005) {
        		t130 = _t2.SampleGrad(sampler_t2, float3(t44, t45, t83.x), t88.xyx, t88.zwz).wyxz;
        	} else {
        		t130 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t131;
        	if (t98 > 0.00100000005) {
        		t131 = _t2.SampleGrad(sampler_t2, float3(t40, t42, t83.x), t86.xyx, t86.zwz).wyxz;
        	} else {
        		t131 = float4(0.5, 0.5, 0, 1);
        	}
        	float4 t132;
        	if (t97 > 0.00100000005) {
        		t132 = _t2.SampleGrad(sampler_t2, float3(t46, t47, t83.x), t89.xyx, t89.zwz).wyxz;
        	} else {
        		t132 = float4(0.5, 0.5, 0, 1);
        	}
        	float2 t142 = 2 * t132.xy - 1;
        	float t143 = t43.y * t142.x;
        	float2 t145 = 2 * t130.xy - 1;
        	float t146 = t43.x * t145.x;
        	float2 t148 = 2 * t131.xy - 1;
        	float t141 = t37;
        	float t140 = t35;
        	float t139 = abs(t36) + 1;
        	float t147 = t141 * -t146 + t140 * -t145.y + t139;
        	float t138 = t36;
        	float t137 = t37;
        	float t136 = abs(t35) + 1;
        	float t149 = t138 * (t39 * t148.x) + t137 * -t148.y + t136;
        	float t135 = t36;
        	float t134 = t35;
        	float t133 = abs(t37) + 1;
        	float t144 = t135 * -t143 + t134 * -t142.y + t133;
        	float2 t150 = float2(t43.x * (t147 * t139 / t139 - 1) * t99 + t98 * (t149 * t138 / t136 - t39 * t148.x) + (t144 * t135 / t133 - t143) * t97, (t147 * t140 / t139 - t145.y) * t99 + t98 * (t39 * (t149 * t136 / t136 - 1)) + (t144 * t134 / t133 - t142.y) * t97);
        	float4 t151 = float4(t38.x * t150.x + t38.y * t150.y, -t82.x * t150.x - t82.y * t150.y - t82.z * ((t147 * t141 / t139 - t146) * t99 + t98 * (t149 * t137 / t136 - t148.y) + t87 * (t144 * t133 / t133 - 1) * t97), dot(float3(t130.z, t98, t132.z), float3(t99, t131.z, t97)), dot(float3(t130.w, t98, t132.w), float3(t99, t131.w, t97)));
        	float4 t152;
        	if (t41.y > 0) {
        		float4 t153;
        		if (t105.x > 0.00100000005) {
        			t153 = _t2.SampleGrad(sampler_t2, float3(t44, t45, t83.y), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t153 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t154;
        		if (t105.y > 0.00100000005) {
        			t154 = _t2.SampleGrad(sampler_t2, float3(t40, t42, t83.y), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t154 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t155;
        		if (t105.z > 0.00100000005) {
        			t155 = _t2.SampleGrad(sampler_t2, float3(t46, t47, t83.y), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t155 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t156 = 2 * t155.xy - 1;
        		float t157 = t43.y * t156.x;
        		float t158 = t135 * -t157 + t134 * -t156.y + t133;
        		float2 t159 = 2 * t153.xy - 1;
        		float t160 = t43.x * t159.x;
        		float t161 = t141 * -t160 + t140 * -t159.y + t139;
        		float2 t162 = 2 * t154.xy - 1;
        		float t163 = t138 * (t39 * t162.x) + t137 * -t162.y + t136;
        		float2 t164 = float2(t43.x * (t161 * t139 / t139 - 1) * t105.x + t105.y * (t163 * t138 / t136 - t39 * t162.x) + (t158 * t135 / t133 - t157) * t105.z, (t161 * t140 / t139 - t159.y) * t105.x + t105.y * (t39 * (t163 * t136 / t136 - 1)) + (t158 * t134 / t133 - t156.y) * t105.z);
        		t152 = float4(t38.x * t164.x + t38.y * t164.y, -t82.x * t164.x - t82.y * t164.y - t82.z * ((t161 * t141 / t139 - t160) * t105.x + t105.y * (t163 * t137 / t136 - t162.y) + t87 * (t158 * t133 / t133 - 1) * t105.z), dot(float3(t153.z, t105.y, t155.z), float3(t105.x, t154.z, t105.z)), dot(float3(t153.w, t105.y, t155.w), float3(t105.x, t154.w, t105.z)));
        	} else {
        		t152 = float4(0, 0, 0, 1);
        	}
        	float4 t165;
        	if (t41.z > 0) {
        		float4 t166;
        		if (t111.x > 0.00100000005) {
        			t166 = _t2.SampleGrad(sampler_t2, float3(t44, t45, t83.z), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t166 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t167;
        		if (t111.y > 0.00100000005) {
        			t167 = _t2.SampleGrad(sampler_t2, float3(t40, t42, t83.z), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t167 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t168;
        		if (t111.z > 0.00100000005) {
        			t168 = _t2.SampleGrad(sampler_t2, float3(t46, t47, t83.z), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t168 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t169 = 2 * t168.xy - 1;
        		float t170 = t43.y * t169.x;
        		float t171 = t135 * -t170 + t134 * -t169.y + t133;
        		float2 t172 = 2 * t166.xy - 1;
        		float t173 = t43.x * t172.x;
        		float t174 = t141 * -t173 + t140 * -t172.y + t139;
        		float2 t175 = 2 * t167.xy - 1;
        		float t176 = t138 * (t39 * t175.x) + t137 * -t175.y + t136;
        		float2 t177 = float2(t43.x * (t174 * t139 / t139 - 1) * t111.x + t111.y * (t176 * t138 / t136 - t39 * t175.x) + (t171 * t135 / t133 - t170) * t111.z, (t174 * t140 / t139 - t172.y) * t111.x + t111.y * (t39 * (t176 * t136 / t136 - 1)) + (t171 * t134 / t133 - t169.y) * t111.z);
        		t165 = float4(t38.x * t177.x + t38.y * t177.y, -t82.x * t177.x - t82.y * t177.y - t82.z * ((t174 * t141 / t139 - t173) * t111.x + t111.y * (t176 * t137 / t136 - t175.y) + t87 * (t171 * t133 / t133 - 1) * t111.z), dot(float3(t166.z, t111.y, t168.z), float3(t111.x, t167.z, t111.z)), dot(float3(t166.w, t111.y, t168.w), float3(t111.x, t167.w, t111.z)));
        	} else {
        		t165 = float4(0, 0, 0, 1);
        	}
        	float2 t178;
        	if (t41.w > 0) {
        		float4 t179;
        		if (t85.x > 0.00100000005) {
        			t179 = _t2.SampleGrad(sampler_t2, float3(t44, t45, t83.w), t88.xyx, t88.zwz).wyxz;
        		} else {
        			t179 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t180;
        		if (t85.y > 0.00100000005) {
        			t180 = _t2.SampleGrad(sampler_t2, float3(t40, t42, t83.w), t86.xyx, t86.zwz).wyxz;
        		} else {
        			t180 = float4(0.5, 0.5, 0, 1);
        		}
        		float4 t181;
        		if (t85.z > 0.00100000005) {
        			t181 = _t2.SampleGrad(sampler_t2, float3(t46, t47, t83.w), t89.xyx, t89.zwz).wyxz;
        		} else {
        			t181 = float4(0.5, 0.5, 0, 1);
        		}
        		float2 t182 = 2 * t181.xy - 1;
        		float t183 = t43.y * t182.x;
        		float t184 = t135 * -t183 + t134 * -t182.y + t133;
        		float2 t185 = 2 * t179.xy - 1;
        		float t186 = t43.x * t185.x;
        		float t187 = t141 * -t186 + t140 * -t185.y + t139;
        		float2 t188 = 2 * t180.xy - 1;
        		float t189 = t138 * (t39 * t188.x) + t137 * -t188.y + t136;
        		float2 t190 = float2(t43.x * (t187 * t139 / t139 - 1) * t85.x + t85.y * (t189 * t138 / t136 - t39 * t188.x) + (t184 * t135 / t133 - t183) * t85.z, (t187 * t140 / t139 - t185.y) * t85.x + t85.y * (t39 * (t189 * t136 / t136 - 1)) + (t184 * t134 / t133 - t182.y) * t85.z);
        		t43.x = t38.x * t190.x + t38.y * t190.y;
        		t39 = -t82.x * t190.x - t82.y * t190.y - t82.z * ((t187 * t141 / t139 - t186) * t85.x + t85.y * (t189 * t137 / t136 - t188.y) + t87 * (t184 * t133 / t133 - 1) * t85.z);
        		t178 = float2(dot(float3(t179.z, t85.y, t181.z), float3(t85.x, t180.z, t85.z)), dot(float3(t179.w, t85.y, t181.w), float3(t85.x, t180.w, t85.z)));
        	} else {
        		t43.x = 0;
        		t39 = 0;
        		t178 = float2(0, 1);
        	}
        	float t191 = _t1.SampleLevel(sampler_t1, float3(t84, t83.x), 11).x;
        	float t192 = _t2.SampleLevel(sampler_t2, float3(t84, t83.x), 11).x;
        	float t193 = saturate(t191 + 2) * saturate(t192 + 2);
        	float4 t194 = t151 * t41.x + t41.y * t152 + t165 * t41.z;
        	float2 t195 = float2(t43.x, t39) * t41.w + t194.xy;
        	float3 t196 = t193 * float3(t195, sqrt(1 - min(dot(t195, t195), 1)));
        	float3 t197 = normalize(t196.x * t38 - t82 * t196.y + t196.z * float3(t36, t35, t37));
        	o.sv_target = float4(0.959999979 * (t193 * (t90.xyz * t41.x + t41.y * t104.xyz + t112.xyz * t41.z + t118.xyz * t41.w)), t178.y * t41.w + t194.w);
        	o.sv_target1 = float4(0.0399999991, 0.0399999991, 0.0399999991, t178.x * t41.w + t194.z);
        	o.sv_target2 = float4(0.5 * t197 + 0.5, 1);
        	o.sv_target3 = 1;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	return 0;
        }
        
        ENDHLSL
    }
}
}
