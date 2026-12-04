// subshader 0 tags: [('QUEUE', 'Geometry+0'), ('RenderType', 'Opaque')]
// subshader 0: 装配 4/4 个 pass
Shader "Mountains"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainNormal ("MainNormal", 2D) = "bump" {}
    _RockDiffuse ("RockDiffuse", 2D) = "white" {}
    _RockNormal ("RockNormal", 2D) = "bump" {}
    _RockNormalStrength ("RockNormalStrength", Color) = (1,0,1,0)
    _RockMetallicRSmoothnessA ("RockMetallic(R) Smoothness(A)", 2D) = "black" {}
    _FadeMask ("FadeMask", 2D) = "white" {}
    _GrassDiffuse ("GrassDiffuse", 2D) = "white" {}
    _GrassNormal ("GrassNormal", 2D) = "bump" {}
    _GrassMetallicRSmoothnessA ("GrassMetallic(R) Smoothness(A)", 2D) = "black" {}
    _RockTile ("RockTile", Color) = (1,1,100,0)
    _GrassTile ("GrassTile", Color) = (1,1,100,0)
    _Grassline_Position ("Grassline_Position", Color) = (0,-2,2,0)
    _GrassLine_Sharpness ("GrassLine_Sharpness", Color) = (0,0,4,0)
    _FadeMaskSwitch ("FadeMaskSwitch", Float) = 0
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" "Queue"="Geometry+0" }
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
        // 变体来源: Mountains.p0.0.Vertex + Mountains.p0.16.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _pad_cb4[64];
        float4 _uCB4_7;
        float4 _uCB5_0;
        float4 _uCB5_1;
        float4 _uCB5_2;
        float4 _uCB5_3;
        float4 _uCB5_4;
        float4 _uCB5_5;
        float4 _uCB5_6;
        float4 unity_WorldTransformParams;
        float4 _WorldSpaceCameraPos;
        float4 _WorldSpaceLightPos0;
        float4 unity_OcclusionMaskSelector;
        float4 unity_SpecCube0_BoxMax;
        float4 unity_SpecCube0_BoxMin;
        float4 unity_SpecCube0_ProbePosition;
        float4 unity_ProbeVolumeParams;
        float4 unity_ProbeVolumeSizeInv;
        float4 unity_ProbeVolumeMin;
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        TextureCube _t8;
        TextureCube _t9;
        Texture3D _t10;
        
        
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord6 : TEXCOORD6;
        	float4 texcoord7 : TEXCOORD7;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t7;
        SamplerState sampler_t10;
        SamplerState sampler_t8;
        SamplerState sampler_t9;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord6 = 0;
        	o.texcoord7 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t2 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t3 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t4 = 2 * float2(t3.x * t3.z, t3.y) - 1;
        	float t5 = sqrt(1 - min(dot(t4, t4), 1));
        	float t6 = saturate((i.texcoord2.x * t4.x + i.texcoord2.y * t4.y + i.texcoord2.z * t5) * _pad_cb0[6].x + _pad_cb0[6].y);
        	float4 t7 = i.texcoord.xyxy * _pad_cb0[4].yyzz;
        	float4 t8 = length(float3(unity_SpecCube0_BoxMax.x, _pad_cb3[1].x, _pad_cb3[2].x)) * t7;
        	float t9 = _t1.Sample(sampler_t1, lerp(t8.xy, t7.zw * length(float3(unity_SpecCube0_BoxMax.x, _pad_cb3[1].x, _pad_cb3[2].x)), _pad_cb0[6].z)).w;
        	float t10 = saturate(-(1 - t6) * t9 + t6);
        	float3 t11 = _t2.Sample(sampler_t2, t8.xy).xyw;
        	float2 t12 = (2 * float2(t11.x * t11.z, t11.y) - 1) * _pad_cb0[4].x;
        	float3 t13 = _t3.Sample(sampler_t3, t8.zw).xyw;
        	float2 t14 = 2 * float2(t13.x * t13.z, t13.y) - 1;
        	float2 t15 = t4 + lerp(t12, t14, t10);
        	float t16 = t5 * lerp(sqrt(1 - min(dot(t12, t12), 1)), sqrt(1 - min(dot(t14, t14), 1)), t10);
        	float3 t0 = _pad_cb1[4].xyz - float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w);
        	float3 t17 = normalize(float3(t15, t16));
        	float3 t18 = lerp(_t4.Sample(sampler_t4, t8.xy).xyz, _t5.Sample(sampler_t5, t8.zw).xyz, t10);
        	float2 t19 = lerp(_t6.Sample(sampler_t6, t8.xy).xw, _t7.Sample(sampler_t7, t8.zw).xw, t10);
        	float t1 = 1 / length(t0);
        	float3 t20 = t0 * t1;
        	float4 t21;
        	if (_uCB5_0.x == 1) {
        		float3 t22 = (_uCB5_0.y == 1 ? _uCB5_1.xyz * i.texcoord1.w + i.texcoord2.w * _uCB5_2.xyz + _uCB5_3.xyz * i.texcoord3.w + _uCB5_4.xyz : float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w)) - _uCB5_6.xyz;
        		float t23 = max(0.25 * t22.x * _uCB5_5.x + 0.75, 0.5 * _uCB5_0.z + 0.75);
        		float2 t24 = t22.yz * _uCB5_5.yz;
        		t21 = _t10.Sample(sampler_t10, float3(t23, t24));
        	} else {
        		t21 = 1;
        	}
        	float t25 = dot(i.texcoord1.xyz, t17);
        	float t26 = dot(i.texcoord2.xyz, t17);
        	float t27 = dot(i.texcoord3.xyz, t17);
        	float t28 = saturate(dot(_pad_cb2[46], t21));
        	t17 = normalize(float3(t25, t26, t27));
        	float3 t29 = reflect(-t20, t17);
        	float3 t30 = t28 * _pad_cb0[2].xyz;
        	float t31 = 1 - t19.y;
        	float4 t32;
        	if (_pad_cb4[2].w > 0) {
        		float3 t33 = normalize(t29);
        		float t34 = min(t33.z > 0 ? (unity_ProbeVolumeParams.z - i.texcoord3.w) / t33.z : (_pad_cb4[1].z - i.texcoord3.w) / t33.z, min(t33.y > 0 ? (unity_ProbeVolumeParams.y - i.texcoord2.w) / t33.y : (_pad_cb4[1].y - i.texcoord2.w) / t33.y, t33.x > 0 ? (unity_ProbeVolumeParams.x - i.texcoord1.w) / t33.x : (_pad_cb4[1].x - i.texcoord1.w) / t33.x));
        		t32 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb4[2].xyz + t33 * t34;
        	} else {
        		t32 = t29;
        	}
        	float t35 = 6 * ((-0.699999988 * t31 + 1.70000005) * t31);
        	float4 t37 = _t8.SampleLevel(sampler_t8, t32, t35);
        	float3 t38 = t37.xyz;
        	float t36 = pow(_pad_cb4[3].w * (t37.w - 1) + 1, _pad_cb4[3].y) * _pad_cb4[3].x;
        	float3 t39 = t36 * t37.xyz;
        	if (_pad_cb4[1].w < 0.999989986) {
        		if (_pad_cb4[6].w > 0) {
        			float3 t40 = normalize(t29);
        			float t41 = min(t40.z > 0 ? (_pad_cb4[4].z - i.texcoord3.w) / t40.z : (_pad_cb4[5].z - i.texcoord3.w) / t40.z, min(t40.y > 0 ? (_pad_cb4[4].y - i.texcoord2.w) / t40.y : (_pad_cb4[5].y - i.texcoord2.w) / t40.y, t40.x > 0 ? (_pad_cb4[4].x - i.texcoord1.w) / t40.x : (_pad_cb4[5].x - i.texcoord1.w) / t40.x));
        			t29 = float3(i.texcoord1.w, i.texcoord2.w, i.texcoord3.w) - _pad_cb4[6].xyz + t40 * t41;
        		}
        		float4 t42 = _t9.SampleLevel(sampler_t9, t29, t35);
        		float t43 = pow(_uCB4_7.w * (t42.w - 1) + 1, _uCB4_7.y) * _uCB4_7.x;
        		t39 = lerp(t42.xyz * t43, t36 * t38, _pad_cb4[1].w);
        	}
        	float t44 = dot(t17, t20);
        	float t45 = 1 - abs(t44);
        	float t46 = t45 * t45;
        	float t47 = t45 * (t46 * t46);
        	float t48 = saturate(dot(_WorldSpaceLightPos0.xyz, t17));
        	float t49 = 1 - t48;
        	float t50 = t49 * t49;
        	float t51 = max(t31 * t31, 0.00200000009);
        	float t52 = 1 / (t51 * t51 + 1);
        	float3 t53 = t19.x * (t18 - 0.0399999991) + 0.0399999991;
        	float3 t54 = t0 * t1 + _WorldSpaceLightPos0.xyz;
        	float3 t55 = t54 * rsqrt(max(dot(t54, t54), 0.00100000005));
        	float t56 = saturate(dot(t17, t55));
        	float t57 = (t56 * (t51 * t51) - t56) * t56 + 1;
        	float t58 = max(t48 * (3.14159274 * (0.5 / (t48 * lerp(t51, 1, abs(t44)) + abs(t44) * lerp(t51, 1, t48) + 0.00000999999975) * (0.318309873 * (t51 * t51) / (t57 * t57 + 0.000000100000001)))), 0) * (dot(t53, t53) != 0 ? 1.0 : 0);
        	float t59 = saturate(dot(_WorldSpaceLightPos0.xyz, t55));
        	float t60 = t59 * t59;
        	float t61 = dot((float2)t60, (float2)t31) - 0.5;
        	float t62 = t48 * ((t61 * t47 + 1) * (t61 * (t49 * (t50 * t50)) + 1));
        	float t63 = 1 - t59;
        	float t64 = t63 * t63;
        	float t65 = t63 * (t64 * t64);
        	float2 t66 = t19 * float2(-0.959999979, 1) + float2(0.959999979, 0);
        	float t67 = saturate(t66.y - t66.x + 1);
        	return float4(t66.x * t18 * (t62 * t30) + t30 * t58 * lerp(t53, 1, t65) + t39 * t52 * lerp(t53, t67, t47), 1);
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
        // 变体来源: Mountains.p0.24.Vertex + Mountains.p0.37.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb3[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_2;
        float4 _uCB0_3;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB0_6;
        float4 _uCB0_8;
        float4 _uCB0_9;
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _uCB4_0;
        float4 _uCB4_1;
        float4 _uCB4_2;
        float4 _uCB4_3;
        float4 _uCB4_4;
        float4 _uCB4_5;
        float4 _uCB4_6;
        float4 unity_WorldTransformParams;
        float4 _WorldSpaceCameraPos;
        float4 _WorldSpaceLightPos0;
        float4 unity_OcclusionMaskSelector;
        float4 unity_ProbeVolumeParams;
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        Texture2D _t8;
        Texture3D _t9;
        
        
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float3 texcoord3 : TEXCOORD3;
        	float3 texcoord4 : TEXCOORD4;
        	float3 texcoord5 : TEXCOORD5;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t7;
        SamplerState sampler_t9;
        SamplerState sampler_t8;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float4 t1 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t2 = t1 + _pad_cb1[3];
        	float4 t3 = _pad_cb1[3] * i.position.w + t1;
        	float t4 = i.tangent.w * _pad_cb1[9].w;
        	float3 t5 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _uCB2_17 * t2.x + t2.y * _uCB2_18 + _uCB2_19 * t2.z + _uCB2_20 * t2.w;
        	o.texcoord = i.texcoord.xy * _uCB0_11.xy + _uCB0_11.zw;
        	o.texcoord1 = float3(normalize(t0.xzy).x, t4 * (normalize(t5).x * normalize(t0.xzy).y - normalize(t5).y * normalize(t0.xzy).z), normalize(t5).z);
        	o.texcoord2 = float3(normalize(t0.xzy).z, t4 * (normalize(t5).y * normalize(t0.xzy).x - normalize(t5).z * normalize(t0.xzy).y), normalize(t5).x);
        	o.texcoord3 = float3(normalize(t0.xzy).y, t4 * (normalize(t5).z * normalize(t0.xzy).z - normalize(t5).x * normalize(t0.xzy).x), normalize(t5).y);
        	o.texcoord4 = _pad_cb1[3].xyz * i.position.w + t1.xyz;
        	o.texcoord5 = _pad_cb0[4].xyz * t3.z + (unity_ObjectToWorld[2].xyz * t3.x + unity_ObjectToWorld[3].xyz * t3.y) + _pad_cb0[5].xyz * t3.w;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float2 t2 = i.texcoord * _uCB0_9.xy + _uCB0_9.zw;
        	float3 t3 = _t0.Sample(sampler_t0, t2).xyw;
        	float2 t4 = 2 * float2(t3.x * t3.z, t3.y) - 1;
        	float t5 = sqrt(1 - min(dot(t4, t4), 1));
        	float t6 = saturate((i.texcoord2.x * t4.x + i.texcoord2.y * t4.y + i.texcoord2.z * t5) * _uCB0_10.x + _uCB0_10.y);
        	float4 t7 = i.texcoord.xyxy * _uCB0_8.yyzz;
        	float4 t8 = length(float3(unity_ProbeVolumeParams.x, _pad_cb3[1].x, _pad_cb3[2].x)) * t7;
        	float t9 = _t1.Sample(sampler_t1, lerp(t8.xy, t7.zw * length(float3(unity_ProbeVolumeParams.x, _pad_cb3[1].x, _pad_cb3[2].x)), _uCB0_10.z)).w;
        	float t10 = saturate(-(1 - t6) * t9 + t6);
        	float3 t11 = _t2.Sample(sampler_t2, t8.xy).xyw;
        	float2 t12 = (2 * float2(t11.x * t11.z, t11.y) - 1) * _uCB0_8.x;
        	float3 t13 = _t3.Sample(sampler_t3, t8.zw).xyw;
        	float2 t14 = 2 * float2(t13.x * t13.z, t13.y) - 1;
        	float2 t15 = t4 + lerp(t12, t14, t10);
        	float t16 = t5 * lerp(sqrt(1 - min(dot(t12, t12), 1)), sqrt(1 - min(dot(t14, t14), 1)), t10);
        	float3 t0 = _WorldSpaceLightPos0.xyz - i.texcoord4;
        	float t1 = 1 / length(t0);
        	float3 t17 = t0 * t1;
        	float3 t18 = normalize(_pad_cb0[4].xyz - i.texcoord4);
        	float3 t19 = normalize(float3(t15, t16));
        	float3 t20 = lerp(_t4.Sample(sampler_t4, t8.xy).xyz, _t5.Sample(sampler_t5, t8.zw).xyz, t10);
        	float2 t21 = lerp(_t6.Sample(sampler_t6, t8.xy).xw, _t7.Sample(sampler_t7, t8.zw).xw, t10);
        	float3 t22 = _uCB0_2.xyz * i.texcoord4.x + i.texcoord4.y * _uCB0_3.xyz + _uCB0_4.xyz * i.texcoord4.z + _uCB0_5.xyz;
        	float4 t23;
        	if (_uCB4_0.x == 1) {
        		float3 t24 = ((_uCB4_0.y == 1 ? _uCB4_1.xyz * i.texcoord4.x + i.texcoord4.y * _uCB4_2.xyz + _uCB4_3.xyz * i.texcoord4.z + _uCB4_4.xyz : i.texcoord4) - _uCB4_6.xyz) * _uCB4_5.xyz;
        		float t25 = max(0.25 * t24.x + 0.75, 0.5 * _uCB4_0.z + 0.75);
        		t23 = _t9.Sample(sampler_t9, float3(t25, t24.yz));
        	} else {
        		t23 = 1;
        	}
        	float t26 = dot(i.texcoord1, t19);
        	float t27 = dot(i.texcoord2, t19);
        	float t28 = dot(i.texcoord3, t19);
        	float3 t29 = normalize(float3(t26, t27, t28));
        	float t30 = dot(t29, t18);
        	float t31 = 1 - abs(t30);
        	float t32 = t31 * t31;
        	float t33 = saturate(dot(t29, t17));
        	float t34 = 1 - t33;
        	float t35 = t34 * t34;
        	float t36 = max((1 - t21.y) * (1 - t21.y), 0.00200000009);
        	float3 t37 = t21.x * (t20 - 0.0399999991) + 0.0399999991;
        	float3 t38 = t0 * t1 + t18;
        	float3 t39 = t38 * rsqrt(max(dot(t38, t38), 0.00100000005));
        	float t40 = saturate(dot(t29, t39));
        	float t41 = (t40 * (t36 * t36) - t40) * t40 + 1;
        	float t42 = (dot(t37, t37) != 0 ? 1.0 : 0) * max(t33 * (3.14159274 * (0.318309873 * (t36 * t36) / (t41 * t41 + 0.000000100000001) * (0.5 / (t33 * lerp(t36, 1, abs(t30)) + abs(t30) * lerp(t36, 1, t33) + 0.00000999999975)))), 0);
        	float t43 = saturate(dot(t17, t39));
        	float t44 = t43 * t43;
        	float t45 = dot((float2)t44, (float2)(1 - t21.y)) - 0.5;
        	float t46 = t33 * ((t45 * (t31 * (t32 * t32)) + 1) * (t45 * (t34 * (t35 * t35)) + 1));
        	float t47 = 1 - t43;
        	float t48 = t47 * t47;
        	float t49 = t47 * (t48 * t48);
        	float t50 = _t8.Sample(sampler_t8, dot(t22, t22)).x;
        	float t51 = saturate(dot(_pad_cb1[46], t23)) * t50;
        	float3 t52 = t51 * _uCB0_6.xyz;
        	return float4((-0.959999979 * t21.x + 0.959999979) * t20 * (t46 * t52) + t52 * t42 * lerp(t37, 1, t49), 1);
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
        // 变体来源: Mountains.p0.50.Vertex + Mountains.p0.58.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB1_0;
        float4 _uCB1_1;
        float4 _uCB1_2;
        float4 unity_WorldTransformParams;
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
        };
        Texture2D _t0;
        Texture2D _t1;
        Texture2D _t2;
        Texture2D _t3;
        Texture2D _t4;
        Texture2D _t5;
        Texture2D _t6;
        Texture2D _t7;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord5 : TEXCOORD5;
        };
        
        struct PS_OUT
        {
        	float4 sv_target : SV_Target;
        	float4 sv_target1 : SV_Target1;
        	float4 sv_target2 : SV_Target2;
        	float4 sv_target3 : SV_Target3;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        SamplerState sampler_t6;
        SamplerState sampler_t7;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float3 t2 = _pad_cb1[0].xyz * i.tangent.x + i.tangent.y * _pad_cb1[1].xyz + _pad_cb1[2].xyz * i.tangent.z;
        	float t3 = i.tangent.w * _pad_cb1[9].w;
        	float3 t4 = float3(dot(_pad_cb1[5].xyz, i.normal), dot(_pad_cb1[6].xyz, i.normal), dot(_pad_cb1[4].xyz, i.normal));
        	o.sv_position = _pad_cb2[17] * t1.x + t1.y * _pad_cb2[18] + _pad_cb2[19] * t1.z + _pad_cb2[20] * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[7].xy + _pad_cb0[7].zw;
        	o.texcoord1 = float4(normalize(t2.xzy).x, t3 * (normalize(t4).x * normalize(t2.xzy).y - normalize(t4).y * normalize(t2.xzy).z), normalize(t4).z, _pad_cb1[3].x * i.position.w + t0.x);
        	o.texcoord2 = float4(normalize(t2.xzy).z, t3 * (normalize(t4).y * normalize(t2.xzy).x - normalize(t4).z * normalize(t2.xzy).y), normalize(t4).x, _pad_cb1[3].y * i.position.w + t0.y);
        	o.texcoord3 = float4(normalize(t2.xzy).y, t3 * (normalize(t4).z * normalize(t2.xzy).z - normalize(t4).x * normalize(t2.xzy).x), normalize(t4).y, _pad_cb1[3].z * i.position.w + t0.z);
        	o.texcoord5 = 0;
        
        	return o;
        }
        
        
        PS_OUT frag(PS_IN i)
        {
        	PS_OUT o;
        
        	float4 t0 = length(float3(_uCB1_0.x, _uCB1_1.x, _uCB1_2.x)) * (i.texcoord.xyxy * _pad_cb0[4].yyzz);
        	float2 t1 = i.texcoord * _pad_cb0[5].xy + _pad_cb0[5].zw;
        	float3 t2 = _t0.Sample(sampler_t0, t1).xyw;
        	float2 t3 = 2 * float2(t2.x * t2.z, t2.y) - 1;
        	float t4 = sqrt(1 - min(dot(t3, t3), 1));
        	float t5 = saturate((i.texcoord2.x * t3.x + i.texcoord2.y * t3.y + i.texcoord2.z * t4) * _pad_cb0[6].x + _pad_cb0[6].y);
        	float t6 = _t1.Sample(sampler_t1, lerp(t0.xy, i.texcoord * _pad_cb0[4].z * length(float3(_uCB1_0.x, _uCB1_1.x, _uCB1_2.x)), _pad_cb0[6].z)).w;
        	float t7 = saturate(-(1 - t5) * t6 + t5);
        	float3 t8 = lerp(_t4.Sample(sampler_t4, t0.xy).xyz, _t5.Sample(sampler_t5, t0.zw).xyz, t7);
        	float t9 = lerp(_t6.Sample(sampler_t6, t0.xy).x, _t7.Sample(sampler_t7, t0.zw).x, t7);
        	float t10 = -0.959999979 * t9 + 0.959999979;
        	float3 t11 = _t2.Sample(sampler_t2, t0.xy).xyw;
        	float2 t12 = (2 * float2(t11.x * t11.z, t11.y) - 1) * _pad_cb0[4].x;
        	float3 t13 = _t3.Sample(sampler_t3, t0.zw).xyw;
        	float2 t14 = 2 * float2(t13.x * t13.z, t13.y) - 1;
        	float2 t15 = t3 + lerp(t12, t14, t7);
        	float t16 = t4 * lerp(sqrt(1 - min(dot(t12, t12), 1)), sqrt(1 - min(dot(t14, t14), 1)), t7);
        	float3 t17 = normalize(float3(t15, t16));
        	float t18 = i.texcoord1.x * t17.x + i.texcoord1.y * t17.y + i.texcoord1.z * t17.z;
        	float t19 = i.texcoord2.x * t17.x + i.texcoord2.y * t17.y + i.texcoord2.z * t17.z;
        	float t20 = i.texcoord3.x * t17.x + i.texcoord3.y * t17.y + i.texcoord3.z * t17.z;
        	float3 t21 = normalize(float3(t18, t19, t20));
        	o.sv_target = float4(t8 * t10, 1);
        	o.sv_target1 = float4(t9 * (t8 - 0.0399999991) + 0.0399999991, lerp(_t6.Sample(sampler_t6, t0.xy).w, _t7.Sample(sampler_t7, t0.zw).w, t7));
        	o.sv_target2 = float4(0.5 * t21 + 0.5, 1);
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
        // 变体来源: Mountains.p0.66.Vertex + Mountains.p0.70.Fragment
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float4 _WorldSpaceLightPos0;
        float4 unity_LightShadowBias;
        float4 unity_WorldTransformParams;
        
        
        
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 texcoord4 : TEXCOORD4;
        };
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb2[0] * i.position.x + i.position.y * _pad_cb2[1] + _pad_cb2[2] * i.position.z + _pad_cb2[3] * i.position.w;
        	float3 t1 = -t0.xyz * _WorldSpaceLightPos0.w + _WorldSpaceLightPos0.xyz;
        	float3 t2 = _pad_cb2[0].xyz * i.tangent.x + i.tangent.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.tangent.z;
        	float t3 = dot(_pad_cb2[6].xyz, i.normal);
        	float t4 = dot(_pad_cb2[4].xyz, i.normal);
        	float t5 = dot(_pad_cb2[5].xyz, i.normal);
        	float t6 = dot(normalize(float3(t4, t5, t3)), normalize(t1));
        	float t7 = sqrt(-t6 * t6 + 1) * _pad_cb1[5].z;
        	float3 t8 = _pad_cb1[5].z != 0 ? -normalize(float3(t4, t5, t3)) * t7 + t0.xyz : t0.xyz;
        	float4 t9 = _pad_cb3[17] * t8.x + t8.y * _pad_cb3[18] + _pad_cb3[19] * t8.z;
        	float t10 = i.tangent.w * _pad_cb2[9].w;
        	float4 t11 = _pad_cb3[20] * t0.w;
        	float t12 = t11.z + t9.z + max(min(_pad_cb1[5].x / (t11.w + t9.w), 0), -1);
        	float3 t13 = _pad_cb2[0].xyz * i.position.x + i.position.y * _pad_cb2[1].xyz + _pad_cb2[2].xyz * i.position.z;
        	o.sv_position = float4(t11.xy + t9.xy, lerp(t12, min(t11.w + t9.w, t12), _pad_cb1[5].y), t11.w + t9.w);
        	o.texcoord1 = i.texcoord.xy;
        	o.texcoord2 = float4(normalize(t2.xzy).x, t10 * (normalize(float3(t3, t4, t5)).z * normalize(t2.xzy).y - normalize(t2.xzy).z * normalize(float3(t3, t4, t5)).x), normalize(float3(t3, t4, t5)).y, _pad_cb2[3].x * i.position.w + t13.x);
        	o.texcoord3 = float4(normalize(t2.xzy).z, t10 * (normalize(float3(t3, t4, t5)).x * normalize(t2.xzy).x - normalize(t2.xzy).y * normalize(float3(t3, t4, t5)).y), normalize(float3(t3, t4, t5)).z, _pad_cb2[3].y * i.position.w + t13.y);
        	o.texcoord4 = float4(normalize(t2.xzy).y, t10 * (normalize(float3(t3, t4, t5)).y * normalize(t2.xzy).z - normalize(t2.xzy).x * normalize(float3(t3, t4, t5)).z), normalize(float3(t3, t4, t5)).x, _pad_cb2[3].z * i.position.w + t13.z);
        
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
