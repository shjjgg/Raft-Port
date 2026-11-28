// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('QUEUE', 'Transparent+0'), ('RenderType', 'Transparent')]
// subshader 0: 装配 2/2 个 pass
Shader "Raft/Port/Particle"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _TextureSample0 ("Texture Sample 0", 2D) = "white" {}
    _Color ("Color", Float) = 1
    _texcoord ("_texcoord", 2D) = "white" {}
    __dirty ("__dirty", Float) = 1
}

SubShader
{
    Tags { "RenderType"="Transparent" "Queue"="Transparent+0" }
    LOD 0
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend SrcAlpha OneMinusSrcAlpha
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Particle.p0.0.Vertex + Particle.p0.6.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB2_17;
        float4 _uCB2_18;
        float4 _uCB2_19;
        float4 _uCB2_20;
        float4 _texcoord_ST;
        
        cbuffer UnityPerFrame : register(b1)
        {
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float3 normal : NORMAL;
        	float4 texcoord : TEXCOORD;
        	float4 color : COLOR;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        Texture2D _t0;
        Texture3D _t1;
        
        cbuffer UnityLighting : register(b1)
        {
        	float4 unity_OcclusionMaskSelector : packoffset(c46);
        };
        
        cbuffer UnityProbeVolume : register(b2)
        {
        	float4 unity_ProbeVolumeParams : packoffset(c0);
        	row_major float4x4 unity_ProbeVolumeWorldToObject : packoffset(c1);
        	float3 unity_ProbeVolumeSizeInv : packoffset(c5);
        	float3 unity_ProbeVolumeMin : packoffset(c6);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float4 texcoord6 : TEXCOORD6;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        float4 unity_ProbeVolumeParams;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = _pad_cb1[0] * i.position.x + i.position.y * _pad_cb1[1] + _pad_cb1[2] * i.position.z;
        	float4 t1 = t0 + _pad_cb1[3];
        	float t2 = dot(_pad_cb1[4].xyz, i.normal);
        	float t3 = dot(_pad_cb1[5].xyz, i.normal);
        	float t4 = dot(_pad_cb1[6].xyz, i.normal);
        	o.sv_position = _uCB2_17 * t1.x + t1.y * _uCB2_18 + _uCB2_19 * t1.z + _uCB2_20 * t1.w;
        	o.texcoord = i.texcoord.xy * _pad_cb0[6].xy + _pad_cb0[6].zw;
        	o.texcoord1 = normalize(float3(t2, t3, t4));
        	o.texcoord2 = _pad_cb1[3].xyz * i.position.w + t0.xyz;
        	o.color = i.color;
        	o.texcoord6 = 0;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t1 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb2[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb2[2].xyz + _pad_cb2[3].xyz * i.texcoord2.z + _pad_cb2[4].xyz : i.texcoord2) - _pad_cb2[6].xyz) * _pad_cb2[5].xyz;
        		float t2 = max(0.25 * t1.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t0 = _t1.Sample(sampler_t1, float3(t2, t1.yz));
        	} else {
        		t0 = 1;
        	}
        	float2 t3 = i.texcoord * _pad_cb0[4].xy + _pad_cb0[4].zw;
        	return float4(_t0.Sample(sampler_t0, t3).xyz * _pad_cb0[5].xyz * i.color.xyz * _pad_cb0[2].xyz, (_pad_cb0[2].w == 0 ? 0 : saturate(saturate(dot(_pad_cb1[46], t0)) * _pad_cb0[2].w)) * _t0.Sample(sampler_t0, t3).w * i.color.w * _pad_cb0[5].w);
        }
        
        ENDHLSL
    }
    Pass
    {
        Name "FORWARD"
        ZWrite Off
        Blend SrcAlpha One
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Particle.p0.8.Vertex + Particle.p0.15.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        float4 _uCB0_2;
        float4 _uCB0_4;
        float4 _uCB0_5;
        float4 _uCB1_46;
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        };
        Texture2D _t0;
        Texture3D _t1;
        
        struct VS_IN
        {
        	float2 texcoord : TEXCOORD;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        };
        Texture3D _t2;
        
        cbuffer UnityLighting : register(b1)
        {
        	float4 unity_OcclusionMaskSelector : packoffset(c46);
        };
        
        cbuffer UnityProbeVolume : register(b2)
        {
        	float4 unity_ProbeVolumeParams : packoffset(c0);
        	row_major float4x4 unity_ProbeVolumeWorldToObject : packoffset(c1);
        	float3 unity_ProbeVolumeSizeInv : packoffset(c5);
        	float3 unity_ProbeVolumeMin : packoffset(c6);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float3 texcoord1 : TEXCOORD1;
        	float3 texcoord2 : TEXCOORD2;
        	float4 color : COLOR;
        	float3 texcoord3 : TEXCOORD3;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        SamplerState sampler_t2;
        float4 unity_ProbeVolumeParams;
        
        float4 vert(VS_IN i) : SV_Target
        {
        	float4 t0;
        	if (_pad_cb1[0].x == 1) {
        		float3 t1 = ((_pad_cb1[0].y == 1 ? _pad_cb1[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb1[2].xyz + _pad_cb1[3].xyz * i.texcoord2.z + _pad_cb1[4].xyz : i.texcoord2) - _pad_cb1[6].xyz) * _pad_cb1[5].xyz;
        		float t2 = max(0.25 * t1.x + 0.75, 0.5 * _pad_cb1[0].z + 0.75);
        		t0 = _t1.Sample(sampler_t1, float3(t2, t1.yz));
        	} else {
        		t0 = 1;
        	}
        	float2 t3 = i.texcoord * _uCB0_4.xy + _uCB0_4.zw;
        	return float4(_t0.Sample(sampler_t0, t3).xyz * _uCB0_5.xyz * i.color.xyz * _uCB0_2.xyz, (_uCB0_2.w == 0 ? 0 : saturate(saturate(dot(_uCB1_46, t0)) * _uCB0_2.w)) * _t0.Sample(sampler_t0, t3).w * i.color.w * _uCB0_5.w);
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = _pad_cb0[4].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb0[5].xyz + _pad_cb0[6].xyz * i.texcoord2.z + _pad_cb0[7].xyz;
        	float4 t1;
        	if (unity_ProbeVolumeParams.x == 1) {
        		float3 t2 = ((unity_ProbeVolumeParams.y == 1 ? _pad_cb2[1].xyz * i.texcoord2.x + i.texcoord2.y * _pad_cb2[2].xyz + _pad_cb2[3].xyz * i.texcoord2.z + _pad_cb2[4].xyz : i.texcoord2) - _pad_cb2[6].xyz) * _pad_cb2[5].xyz;
        		float t3 = max(0.25 * t2.x + 0.75, 0.5 * unity_ProbeVolumeParams.z + 0.75);
        		t1 = _t2.Sample(sampler_t2, float3(t3, t2.yz));
        	} else {
        		t1 = 1;
        	}
        	float2 t4 = i.texcoord * _pad_cb0[8].xy + _pad_cb0[8].zw;
        	float t5 = _t0.Sample(sampler_t0, dot(t0, t0)).x;
        	float t6 = saturate(dot(_pad_cb1[46], t1)) * t5;
        	float3 t7 = t6 * _pad_cb0[2].xyz / (0.000000999999997 + _pad_cb0[2].xyz);
        	return float4(_t1.Sample(sampler_t1, t4).xyz * _pad_cb0[9].xyz * i.color.xyz * _pad_cb0[2].xyz, saturate(max(t7.z, max(t7.y, t7.x)) * _pad_cb0[2].w) * _t1.Sample(sampler_t1, t4).w * i.color.w * _pad_cb0[9].w);
        }
        
        ENDHLSL
    }
}
}
