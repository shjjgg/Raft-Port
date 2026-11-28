Shader "Raft/Port/Vegetation"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _Cutoff ("Mask Clip Value", Float) = 0.5
    _Diffuse ("Diffuse", 2D) = "white" {}
    _MetallicRSmoothnessA ("Metallic(R)Smoothness(A)", 2D) = "black" {}
    _Normal ("Normal", 2D) = "bump" {}
    _GreenChannelMultiply ("GreenChannelMultiply", Color) = (0,0,0.5,0)
    _RedChannelMultiply ("RedChannelMultiply", Color) = (0,0,0.5,0)
    _WindSpeed ("WindSpeed", Color) = (0,0,1,0)
    _Waves ("Waves", Color) = (4.77488,0,10,0)
    _YMultiplier ("Y Multiplier", Color) = (0.5,0,1,0)
    _XMultiplier ("X Multiplier", Color) = (0.5,0,1,0)
    _ZMultiplier ("Z Multiplier", Color) = (0.5,0,1,0)
    _UVSwitch ("UVSwitch", Float) = 0
    _ShimmerColor ("ShimmerColor", Float) = 0
    _Shimmer ("Shimmer", Color) = (1,0,1,0)
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Opaque" }
    LOD 200
    Pass
    {
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag

        float _pad[12];
        float _UVSwitch;
        float _XMultiplier;
        float _YMultiplier;
        float _ZMultiplier;
        float _GreenChannelMultiply;
        float _RedChannelMultiply;
        float _texcoord_ST;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float _Time : packoffset(c0);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	float unity_WorldTransformParams : packoffset(c9);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	float unity_MatrixV : packoffset(c9);
        	float unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 tangent : TANGENT;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float texcoord4 : TEXCOORD4;
        	float4 texcoord1 : TEXCOORD1;
        	float4 texcoord2 : TEXCOORD2;
        	float4 texcoord3 : TEXCOORD3;
        	float4 color : COLOR;
        	float4 texcoord7 : TEXCOORD7;
        	float4 texcoord8 : TEXCOORD8;
        };
        
        float4 _pad[64];
        // 未在 Unity 元数据覆盖到的常量：按 slot/dword 偏移占位，不猜名字
        float4 _uCB4_0;
        float4 _uCB5_0;
        float4 _uCB5_1;
        float4 _uCB5_2;
        float4 _uCB5_3;
        float4 _uCB5_4;
        float4 _uCB5_5;
        float4 _uCB5_6;
        float4 _uCB6_0;
        // ---- vertex ----
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float3 t0 = _pad[0].xyz * i.tangent.x + i.tangent.y * _pad[1].xyz + _pad[2].xyz * i.tangent.z;
        	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB4_0.y + lerp(i.texcoord.x, i.texcoord.y, _pad[4].x)) * _uCB4_0.x)) - 1;
        	float3 t2 = t1 * _pad[4].yzw;
        	float3 t3 = (t2 * i.color.y * _pad[5].x + t2 * i.color.x * _pad[5].y) + i.position.xyz;
        	float t4 = i.tangent.w * _pad[9].w;
        	float4 t5 = _pad[0] * t3.x + t3.y * _pad[1];
        	float3 t6 = _pad[2].xyz * t3.z + t5.xyz;
        	float4 t7 = float4(t6, _pad[2].w * t3.z + t5.w) + _pad[3];
        	float3 t8 = float3(dot(_pad[5].xyz, i.normal), dot(_pad[6].xyz, i.normal), dot(_pad[4].xyz, i.normal));
        	o.sv_position = _pad[17] * t7.x + t7.y * _pad[18] + _pad[19] * t7.z + _pad[20] * t7.w;
        	o.texcoord = i.texcoord.xy * _pad[11].xy + _pad[11].zw;
        	o.texcoord4 = -(_pad[9].z * t7.x + t7.y * _pad[10].z + _pad[11].z * t7.z + _pad[12].z * t7.w);
        	o.texcoord1 = float4(normalize(t0.xzy).x, t4 * (normalize(t8).x * normalize(t0.xzy).y - normalize(t8).y * normalize(t0.xzy).z), normalize(t8).z, _pad[3].x * i.position.w + t6.x);
        	o.texcoord2 = float4(normalize(t0.xzy).z, t4 * (normalize(t8).y * normalize(t0.xzy).x - normalize(t8).z * normalize(t0.xzy).y), normalize(t8).x, _pad[3].y * i.position.w + t6.y);
        	o.texcoord3 = float4(normalize(t0.xzy).y, t4 * (normalize(t8).z * normalize(t0.xzy).z - normalize(t8).x * normalize(t0.xzy).x), normalize(t8).y, _pad[3].z * i.position.w + t6.z);
        	o.color = i.color;
        	o.texcoord7 = 0;
        	o.texcoord8 = 0;
        
        	return o;
        }

        // ---- fragment ----
        
        VS_OUT frag(VS_IN i)
        {
        	VS_OUT o;
        
        	int t0 = i.sv_instanceid + asint(_uCB4_0.x);
        	float t1 = 2 * sin(6.28318548 * ((_Time.y * _uCB6_0[t0].y + lerp(i.texcoord.x, i.texcoord.y, _pad[4].x)) * _uCB6_0[t0].x)) - 1;
        	float3 t2 = t1 * _pad[4].yzw;
        	float3 t3 = (t2 * i.color.y * _pad[5].x + t2 * i.color.x * _pad[5].y) + i.position.xyz;
        	int t4 = t0 * 8;
        	float3 t5 = _uCB5_0[t4].xyz * i.tangent.x + i.tangent.y * _uCB5_1[t4].xyz + _uCB5_2[t4].xyz * i.tangent.z;
        	float t6 = i.tangent.w * _pad[9].w;
        	float4 t7 = _uCB5_0[t4] * t3.x + t3.y * _uCB5_1[t4];
        	float3 t8 = _uCB5_2[t4].xyz * t3.z + t7.xyz;
        	float4 t9 = float4(t8, _uCB5_2[t4].w * t3.z + t7.w) + _uCB5_3[t4];
        	float4 t10 = _pad[17] * t9.x + t9.y * _pad[18] + _pad[19] * t9.z;
        	float t11 = 0.5 * (_pad[20].w * t9.w + t10.w);
        	float3 t12 = float3(dot(i.normal, _uCB5_5[t4].xyz), dot(i.normal, _uCB5_6[t4].xyz), dot(i.normal, _uCB5_4[t4].xyz));
        	o.sv_position = _pad[20] * t9.w + t10;
        	o.texcoord = i.texcoord.xy * _pad[11].xy + _pad[11].zw;
        	o.texcoord4 = -(_pad[9].z * t9.x + t9.y * _pad[10].z + _pad[11].z * t9.z + _pad[12].z * t9.w);
        	o.texcoord1 = float4(normalize(t5.xzy).x, t6 * (normalize(t12).x * normalize(t5.xzy).y - normalize(t12).y * normalize(t5.xzy).z), normalize(t12).z, _uCB5_3[t4].x * i.position.w + t8.x);
        	o.texcoord2 = float4(normalize(t5.xzy).z, t6 * (normalize(t12).y * normalize(t5.xzy).x - normalize(t12).z * normalize(t5.xzy).y), normalize(t12).x, _uCB5_3[t4].y * i.position.w + t8.y);
        	o.texcoord3 = float4(normalize(t5.xzy).y, t6 * (normalize(t12).z * normalize(t5.xzy).z - normalize(t12).x * normalize(t5.xzy).x), normalize(t12).y, _uCB5_3[t4].z * i.position.w + t8.z);
        	o.color = i.color;
        	o.texcoord7 = float4(t11 + 0.5 * (_pad[20].x * t9.w + t10.x), t11 + 0.5 * (_pad[20].y * t9.w + t10.y) * _pad[5].x, _pad[20].zw * t9.w + t10.zw);
        	o.texcoord8 = 0;
        	o.sv_instanceid = i.sv_instanceid;
        
        	return o;
        }
        ENDHLSL
    }
}
}
