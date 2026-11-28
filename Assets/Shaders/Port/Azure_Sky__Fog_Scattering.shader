// subshader 0 tags: []
// subshader 0: 装配 1/1 个 pass
Shader "Raft/Port/Azure_Sky__Fog_Scattering"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
    _MainTex ("Texture", 2D) = "white" {}
}

SubShader
{
    LOD 0
    Pass
    {
        ZWrite Off
        ZTest Always
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Azure_Sky__Fog_Scattering.p0.0.Vertex + Azure_Sky__Fog_Scattering.p0.2.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _uCB0_10;
        float4 _uCB0_11;
        float4 _uCB0_12;
        float4 _uCB0_13;
        float4 _uCB0_14;
        float4 _uCB0_15;
        float4 _uCB0_16;
        float4 _uCB0_17;
        float4 _uCB0_18;
        float4 _uCB0_19;
        float4 _uCB0_2[64];
        float4 _uCB0_20;
        float4 _uCB0_21;
        float4 _uCB0_3[64];
        float4 _uCB0_38;
        float4 _uCB0_39;
        float4 _uCB0_4[64];
        float4 _uCB0_40;
        float4 _uCB0_6;
        float4 _uCB0_7;
        float4 _uCB0_8;
        float4 _uCB0_9;
        cbuffer UnityPerDraw : register(b1)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        };
        
        cbuffer UnityPerFrame : register(b2)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_IN
        {
        	float4 position : POSITION;
        	float4 texcoord : TEXCOORD;
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord1 : TEXCOORD1;
        };
        Texture2D _t0;
        Texture2D _t1;
        cbuffer UnityPerCamera : register(b1)
        {
        	float3 _WorldSpaceCameraPos : packoffset(c4);
        	float4 _ProjectionParams : packoffset(c5);
        	float4 _ZBufferParams : packoffset(c7);
        };
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float2 texcoord : TEXCOORD;
        	float2 texcoord2 : TEXCOORD2;
        	float4 texcoord1 : TEXCOORD1;
        };
        SamplerState sampler_t1;
        SamplerState sampler_t0;
        float4x4 unity_ObjectToWorld;
        
        VS_OUT vert(VS_IN i)
        {
        	VS_OUT o;
        
        	float4 t0 = 0.100000001 * unity_ObjectToWorld[2] + mul(i.position.xy, (float2x4)unity_ObjectToWorld) + unity_ObjectToWorld[3];
        	float t1 = 2 * (_uCB0_6.y < 0 ? 1 - i.texcoord.y : i.texcoord.y) + i.texcoord.x;
        	int t2 = (int)t1;
        	float t3 = _uCB0_4[t2];
        	float t4 = _uCB0_2[t2];
        	float t5 = _uCB0_3[t2];
        	o.sv_position = _pad_cb1[17] * t0.x + t0.y * _pad_cb1[18] + _pad_cb1[19] * t0.z + _pad_cb1[20] * t0.w;
        	o.texcoord = float2(i.texcoord.x, _uCB0_6.y < 0 ? 1 - i.texcoord.y : i.texcoord.y);
        	o.texcoord2 = i.texcoord.xy;
        	o.texcoord1 = float4(_uCB0_38.xyz * t4 + t5 * _uCB0_39.xyz + _uCB0_40.xyz * t3, trunc(t1));
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float t0 = _t1.Sample(sampler_t1, i.texcoord2).x;
        	float4 t1 = float4(_t0.Sample(sampler_t0, i.texcoord).xyz, 1 / (_pad_cb0[7].x * t0 + _pad_cb0[7].y));
        	if (t1.w == 1) return float4(t1.xyz, 1);
        	float3 t2 = normalize(t1.w * i.texcoord1.xyz);
        	float t3 = dot(_uCB0_13.xyz, t2);
        	float t4 = saturate(_uCB0_11.w * (4 * t1.w - 1) + 1);
        	float3 t5;
        	float3 t6;
        	if (_uCB0_7.x == 0) {
        		float3 t7 = (0.5 * t3 * t3 + 2) * (_uCB0_7.y * _uCB0_15.xyz) * _uCB0_18.xyz;
        		float t8 = _uCB0_17.x / pow(-_uCB0_17.z * t3 + _uCB0_17.y, 1.5);
        		float t9 = saturate(dot(float3(-1, 1, -1), (float3)t1.w));
        		float t10 = sqrt(1 - t9) * (((-0.0187292993 * t9 + 0.0742610022) * t9 - 0.212114394) * t9 + 1.57072878) * _uCB0_10.y;
        		float t11 = 0.150000006 * pow(93.8850021 - 180 * t10 / _uCB0_8.x, -1.25300002) + cos(t10);
        		float2 t12 = _uCB0_12.xy / t11;
        		float3 t13 = exp2(-1.44269502 * (_uCB0_15.xyz * t12.x + t12.y * _uCB0_16.xyz));
        		float3 t14 = 1 - t13;
        		float3 t15 = lerp(t13, t14, clamp(_uCB0_13.y, 0, 0.5));
        		float t16 = saturate(500 * _uCB0_13.y / abs(_uCB0_8.w));
        		float3 t17 = _uCB0_15.xyz + _uCB0_16.xyz;
        		t5 = t14 * (t7 / t17 * _uCB0_8.z);
        		t6 = t16 * (t14 * ((t7 * t15 + t4 * (t16 * (t15 * (t8 * (_uCB0_7.z * _uCB0_16.xyz) * _uCB0_19.xyz)))) / t17 * _uCB0_7.w));
        	} else {
        		float3 t18 = (0.5 * t3 * t3 + 2) * (_uCB0_7.y * _uCB0_15.xyz) * _uCB0_18.xyz;
        		float t19 = _uCB0_17.x / pow(-_uCB0_17.z * t3 + _uCB0_17.y, 1.5);
        		float t20 = saturate(500 * _uCB0_13.y / abs(_uCB0_8.w));
        		float3 t21 = _uCB0_15.xyz + _uCB0_16.xyz;
        		float t22 = abs(t2.y);
        		float t23 = sqrt(1 - t22) * (((-0.0187292993 * t22 + 0.0742610022) * t22 - 0.212114394) * t22 + 1.57072878);
        		float t24 = 0.150000006 * pow(93.8850021 - 180 * t23 / _uCB0_8.x, -1.25300002) + cos(t23);
        		float2 t25 = _uCB0_12.xy / t24;
        		float3 t26 = 1 - exp2(-1.44269502 * (_uCB0_15.xyz * t25.x + t25.y * _uCB0_16.xyz));
        		t5 = t26 * (t18 / t21 * _uCB0_8.z);
        		t6 = t20 * (t26 * ((t20 * (t19 * (_uCB0_7.z * _uCB0_16.xyz) * _uCB0_19.xyz) * t4 + t18) / t21 * _uCB0_7.w));
        	}
        	float t27 = 1 - saturate((_uCB0_38.y * _pad_cb0[4].x + _uCB0_39.y * _pad_cb0[4].y + _uCB0_40.y * _pad_cb0[4].z + t1.w * i.texcoord1.y - _uCB0_11.y) / (_uCB0_11.y + _uCB0_11.z));
        	float t28 = saturate(smoothstep(0, 1, 1 / (1.25 + _uCB0_9.z) * (t1.w * _pad_cb0[5].z / _uCB0_10.x + _uCB0_9.z)) * _uCB0_9.w + smoothstep(0, 1, (t1.w * _pad_cb0[5].z / _uCB0_11.x + _uCB0_10.z) * (1 / (1.25 + _uCB0_10.z))) * (t27 * t27) * _uCB0_10.w);
        	float t29 = dot(t2, -_uCB0_14.xyz) + 1;
        	float t30 = 1 / (t29 * _uCB0_9.x + 1);
        	float t31 = 1 / (200 * t29 + _uCB0_9.y);
        	return float4(lerp(t1.xyz, pow(max(1 - exp((t6 + t5 + saturate(500 * _uCB0_14.y / abs(_uCB0_8.w)) * (t30 * _uCB0_21.xyz + t31 * _uCB0_20.xyz) * t4) * -_uCB0_8.y), 0), 2.20000005), t28), 1);
        }
        
        ENDHLSL
    }
}
}
