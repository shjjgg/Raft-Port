// subshader 0 tags: [('IGNOREPROJECTOR', 'False'), ('QUEUE', 'Geometry+100'), ('RenderType', 'Opaque'), ('SplatCount', '8'), ('TerrainCompatible', 'true')]
// subshader 0: 装配 4/4 个 pass
Shader "MicroSplat/Terrain (1)"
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
        float4 _WorldSpaceCameraPos;
        float4 _WorldSpaceLightPos0;
        float4 unity_OcclusionMaskSelector;
        float4 unity_SpecCube0_BoxMax;
        float4 unity_SpecCube0_BoxMin;
        float4 unity_SpecCube0_ProbePosition;
        float4 unity_SpecCube0_HDR;
        float4 unity_SpecCube1_BoxMax;
        float4 unity_SpecCube1_BoxMin;
        float4 unity_SpecCube1_ProbePosition;
        float4 unity_SpecCube1_HDR;
        float4 unity_ProbeVolumeParams;
        float4 unity_ProbeVolumeSizeInv;
        float4 unity_ProbeVolumeMin;
        
        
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
        	float4 t201;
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
        // 变体来源: MicroSplat_Terrain__1_.p0.48.Vertex + MicroSplat_Terrain__1_.p0.100.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _WorldSpaceCameraPos;
        float4 _WorldSpaceLightPos0;
        float4 unity_OcclusionMaskSelector;
        float4 unity_ProbeVolumeParams;
        float4 unity_ProbeVolumeSizeInv;
        float4 unity_ProbeVolumeMin;
        
        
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
        Texture2DArray<float> _t2;
        Texture2DArray<float> _t3;
        Texture2D _t4;
        Texture2D _t5;
        
        
        
        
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
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        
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
        	o.texcoord2 = float4(normalize(t0).y, -normalize(t0).x, 0, -1);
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
        	float4 t121;
        	if (t91 > 0.00100000005) {
        		t121 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.x), t80.xyx, t80.zwz).wyx;
        	} else {
        		t121 = float3(0.5, 0.5, 0);
        	}
        	float4 t122;
        	if (t90 > 0.00100000005) {
        		t122 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.x), t78.xyx, t78.zwz).wyx;
        	} else {
        		t122 = float3(0.5, 0.5, 0);
        	}
        	float4 t123;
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
        		float4 t144;
        		if (t96.x > 0.00100000005) {
        			t144 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.y), t80.xyx, t80.zwz).wyx;
        		} else {
        			t144 = float3(0.5, 0.5, 0);
        		}
        		float4 t145;
        		if (t96.y > 0.00100000005) {
        			t145 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.y), t78.xyx, t78.zwz).wyx;
        		} else {
        			t145 = float3(0.5, 0.5, 0);
        		}
        		float4 t146;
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
        		float4 t157;
        		if (t102.x > 0.00100000005) {
        			t157 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.z), t80.xyx, t80.zwz).wyx;
        		} else {
        			t157 = float3(0.5, 0.5, 0);
        		}
        		float4 t158;
        		if (t102.y > 0.00100000005) {
        			t158 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.z), t78.xyx, t78.zwz).wyx;
        		} else {
        			t158 = float3(0.5, 0.5, 0);
        		}
        		float4 t159;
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
        	float3 t169;
        	if (t36.w > 0) {
        		float4 t170;
        		if (t77.x > 0.00100000005) {
        			t170 = _t3.SampleGrad(sampler_t3, float3(t39, t40, t75.w), t80.xyx, t80.zwz).wyx;
        		} else {
        			t170 = float3(0.5, 0.5, 0);
        		}
        		float4 t171;
        		if (t77.y > 0.00100000005) {
        			t171 = _t3.SampleGrad(sampler_t3, float3(t35, t37, t75.w), t78.xyx, t78.zwz).wyx;
        		} else {
        			t171 = float3(0.5, 0.5, 0);
        		}
        		float4 t172;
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
        // 变体来源: MicroSplat_Terrain__1_.p0.152.Vertex + MicroSplat_Terrain__1_.p0.168.Fragment
        float4 _pad_cb1[64];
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
        Texture2DArray<float> _t0;
        Texture2DArray<float> _t1;
        Texture2D _t2;
        Texture2D _t3;
        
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
        	o.texcoord9 = 0;
        
        	return o;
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
        // 变体来源: MicroSplat_Terrain__1_.p0.184.Vertex + MicroSplat_Terrain__1_.p0.192.Fragment
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float4 _WorldSpaceLightPos0;
        float4 unity_LightShadowBias;
        
        
        
        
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
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texccoord3 : TEXCCOORD3;
        };
        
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
        	o.sv_position = float4(t3.xy + t8.xy, lerp(t9, min(t3.w + t8.w, t9), _pad_cb1[5].y), t3.w + t8.w);
        	o.texcoord = mul(i.position, (float4x3)unity_ObjectToWorld);
        	o.texcoord1 = t4;
        	o.texcoord2 = float4(t4.y, -t4.x, 0, -1);
        	o.texccoord3 = i.texcoord;
        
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
