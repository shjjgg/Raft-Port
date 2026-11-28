// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Skybox'), ('QUEUE', 'Background'), ('RenderType', 'Background')]
// subshader 0: 装配 1/1 个 pass
Shader "Raft/Port/Azure_Sky__Pixel_Dynamic_Cloud"
{
Properties
{
    _Color ("Main Color", Color) = (1,1,1,1)
}

SubShader
{
    Tags { "RenderType"="Background" "Queue"="Background" }
    LOD 0
    Pass
    {
        ZWrite Off
        Cull Off
        HLSLPROGRAM
        #pragma vertex vert
        #pragma fragment frag
        // 变体来源: Azure_Sky__Pixel_Dynamic_Cloud.p0.0.Vertex + Azure_Sky__Pixel_Dynamic_Cloud.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        float _Azure_SunSize;
        float _Azure_MoonSize;
        float _Azure_DynamicCloudLayer1Altitude;
        float _Azure_DynamicCloudLayer1Direction;
        float _Azure_DynamicCloudLayer1Speed;
        row_major float4x4 _Azure_SunMatrix;
        row_major float4x4 _Azure_MoonMatrix;
        row_major float4x4 _Azure_StarMatrix;
        row_major float4x4 _Azure_NoiseMatrix;
        row_major float4x4 _Azure_RelativeSunMatrix;
        row_major float4x4 _Azure_UpMatrix;
        
        cbuffer UnityPerCamera : register(b1)
        {
        	float4 _Time : packoffset(c0);
        };
        
        cbuffer UnityPerDraw : register(b2)
        {
        	row_major float4x4 unity_ObjectToWorld : packoffset(c0);
        	row_major float4x4 unity_WorldToObject : packoffset(c4);
        };
        
        cbuffer UnityPerFrame : register(b3)
        {
        	row_major float4x4 unity_MatrixVP : packoffset(c17);
        };
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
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
        TextureCube _t3;
        TextureCube _t4;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord : TEXCOORD;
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
        float _Azure_Pi14;
        float _Azure_Pi316;
        float _Azure_Scattering;
        float _Azure_SunsetColorMode;
        float4x4 unity_ObjectToWorld;
        float _Azure_Pi14;
        float _Azure_Pi316;
        float _Azure_Scattering;
        float _Azure_SunsetColorMode;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float3 t1 = _pad_cb2[4].xyz * position.x + position.y * _pad_cb2[5].xyz + _pad_cb2[6].xyz * position.z;
        	float3 t2 = normalize(t1);
        	float3 t3 = _pad_cb0[38].xyz * t2.x + t2.y * _pad_cb0[39].xyz + _pad_cb0[40].xyz * t2.z;
        	float t4 = _pad_cb0[4].w * _Time.x;
        	float3 t5 = normalize(t3);
        	float3 t6 = _pad_cb0[34].xyz * t5.x + t5.y * _pad_cb0[35].xyz + _pad_cb0[36].xyz * t5.z;
        	float t7 = t5.x * cos(_pad_cb0[4].z) + t5.z * sin(_pad_cb0[4].z);
        	float t8 = t5.y * _pad_cb0[4].y;
        	float t9 = t5.x * -sin(_pad_cb0[4].z) + t5.z * cos(_pad_cb0[4].z);
        	float3 t10 = normalize(float3(t7, t8, t9));
        	o.sv_position = _pad_cb3[17] * t0.x + t0.y * _pad_cb3[18] + _pad_cb3[19] * t0.z + _pad_cb3[20] * t0.w;
        	o.texcoord = t5;
        	o.texcoord1 = (_pad_cb0[18].xyz * position.x + position.y * _pad_cb0[19].xyz + _pad_cb0[20].xyz * position.z) * _pad_cb0[2].y;
        	o.texcoord2 = float3(-0.75, 0.75, 0.75) * ((_pad_cb0[22].xyz * position.x + position.y * _pad_cb0[23].xyz + _pad_cb0[24].xyz * position.z) * _pad_cb0[2].z);
        	o.texcoord3 = _pad_cb0[26].xyz * t6.x + t6.y * _pad_cb0[27].xyz + _pad_cb0[28].xyz * t6.z;
        	o.texcoord4 = _pad_cb0[30].xyz * position.x + position.y * _pad_cb0[31].xyz + _pad_cb0[32].xyz * position.z;
        	o.texcoord5 = t10;
        	o.texcoord6 = float4(0.25 * t10.x - 0.00499999989 + 0.0500000007 * t4, 0.25 * t10.z + t4 - 0.00499999989, 0.349999994 * t10.xz + t4 * float2(0.0500000007, 1) - 0.00650000013);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = normalize(i.texcoord);
        	float t1 = dot(_pad_cb0[5].yzw, t0);
        	float2 t2 = saturate(float2(dot(_pad_cb0[6].xyz, t0), 500 * _pad_cb0[5].z / abs(_pad_cb0[2].x)));
        	float t3;
        	float3 t4;
        	float3 t5;
        	if (_Azure_SunsetColorMode == 0) {
        		float3 t6 = (0.5 * t1 * t1 + 2) * (_Azure_Pi316 * _pad_cb0[7].xyz) * _pad_cb0[11].xyz;
        		float t7 = _pad_cb0[9].x / pow(-_pad_cb0[9].z * t1 + _pad_cb0[9].y, 1.5);
        		float t8 = clamp(_pad_cb0[5].z, 0, 0.5);
        		float t9 = saturate(t0.y);
        		float t10 = sqrt(1 - t9) * (((-0.0187292993 * t9 + 0.0742610022) * t9 - 0.212114394) * t9 + 1.57072878);
        		float t11 = 0.150000006 * pow(93.8850021 - 180 * t10 / _pad_cb0[1].y, -1.25300002) + cos(t10);
        		float t12 = _pad_cb0[3].w / t11;
        		float t13 = _pad_cb0[4].x / t11;
        		float3 t14 = -1.44269502 * (_pad_cb0[7].xyz * t12 + t13 * _pad_cb0[8].xyz);
        		float2 t15 = exp2(t14.xy);
        		float2 t16 = 1 - t15;
        		float2 t17 = lerp(t15, t16, t8);
        		t3 = exp2(t14.z);
        		t4 = float3(t16, 1 - t3) * (t6 / (_pad_cb0[7].xyz + _pad_cb0[8].xyz) * _pad_cb0[1].w);
        		t5 = t2.y * float3(t16 * ((t6.xy * t17 + t2.y * (t17 * (t7 * (_Azure_Pi14 * _pad_cb0[8].xy) * _pad_cb0[12].xy))) / (_pad_cb0[7].xy + _pad_cb0[8].xy) * _Azure_Scattering.xx), (1 - t3) * ((t6.z * lerp(t3, 1 - t3, t8) + t2.y * (lerp(t3, 1 - t3, t8) * (t7 * (_Azure_Pi14 * _pad_cb0[8].z) * _pad_cb0[12].z))) / (_pad_cb0[7].z + _pad_cb0[8].z) * _Azure_Scattering));
        	} else {
        		float3 t18 = (0.5 * t1 * t1 + 2) * (_Azure_Pi316 * _pad_cb0[7].xyz) * _pad_cb0[11].xyz;
        		float t19 = _pad_cb0[9].x / pow(-_pad_cb0[9].z * t1 + _pad_cb0[9].y, 1.5);
        		float3 t20 = _pad_cb0[7].xyz + _pad_cb0[8].xyz;
        		float t21 = abs(t0.y);
        		float t22 = sqrt(1 - t21) * (((-0.0187292993 * t21 + 0.0742610022) * t21 - 0.212114394) * t21 + 1.57072878);
        		float t23 = 0.150000006 * pow(93.8850021 - 180 * t22 / _pad_cb0[1].y, -1.25300002) + cos(t22);
        		float t24 = _pad_cb0[3].w / t23;
        		float t25 = _pad_cb0[4].x / t23;
        		float3 t26 = -1.44269502 * (_pad_cb0[7].xyz * t24 + t25 * _pad_cb0[8].xyz);
        		float2 t27 = 1 - exp2(t26.xy);
        		t3 = exp2(t26.z);
        		t4 = float3(t27, 1 - t3) * (t18 / t20 * _pad_cb0[1].w);
        		t5 = t2.y * (float3(t27, 1 - t3) * ((t19 * (_Azure_Pi14 * _pad_cb0[8].xyz) * _pad_cb0[12].xyz * t2.y + t18) / t20 * _Azure_Scattering));
        	}
        	float t28 = t3 * saturate(1000 * t0.y);
        	float3 t29;
        	float2 t30;
        	if (_pad_cb0[5].x < 25) {
        		float3 t31 = pow(_pad_cb0[16].xyz, 2.20000005);
        		float t32 = i.texcoord5.y * i.texcoord5.y;
        		float2 t33 = _t0.Sample(sampler_t0, i.texcoord6.xy).xy;
        		float2 t34 = _t0.Sample(sampler_t0, i.texcoord6.zw).yz;
        		float t35 = pow(t33.x * t34.y, 0.25);
        		float t36 = pow(t33.y + t34.x, 0.100000001);
        		float t37 = t35 * t36;
        		float t38 = pow(t37, _pad_cb0[5].x);
        		t29 = lerp(lerp(t31, 0, t36), 2.5 * lerp(t31, pow(_pad_cb0[17].xyz, 2.20000005), t35), t37);
        		t30 = float2(1 - min(t38, 1), saturate(t38 * (t32 * t32 * i.texcoord5.y)));
        	} else {
        		t29 = 0;
        		t30 = float2(1, 0);
        	}
        	float t39 = dot(t0, -_pad_cb0[6].xyz) + 1;
        	float t40 = 1 / (t39 * _pad_cb0[2].w + 1);
        	float t41 = 1 / (200 * t39 + _pad_cb0[3].x);
        	float3 t42 = 38400 * (_pad_cb0[2].z * _pad_cb0[6].xyz);
        	float t43 = dot(t0, -t42);
        	float t44 = t43 * t43 - (dot(-t42, -t42) - 301716896);
        	float t45 = -sqrt(abs(t44)) - t43;
        	bool t46 = min(t44, t45) >= 0;
        	float t47 = max(dot(_pad_cb0[5].yzw, normalize(t0 * t45 - t42)), 0);
        	float3 t48 = _t1.Sample(sampler_t1, i.texcoord1.xy + 0.5).xyz;
        	float3 t49 = t48 * _pad_cb0[13].xyz * _pad_cb0[1].x;
        	float4 t50 = _t2.Sample(sampler_t2, i.texcoord2.xy + 0.5);
        	float4 t51 = t2.x * t50;
        	float t52 = dot((float2)t47, (float2)t51.w);
        	float t53 = -t50.w * t2.x + 1;
        	float t54 = _t3.Sample(sampler_t3, i.texcoord4).x;
        	float4 t55 = _t4.Sample(sampler_t4, i.texcoord3);
        	return float4(lerp(pow(max(1 - exp((t49 * t49 * (t30.x * (saturate(t1) * t3)) + t5 + t4 + t28 * (t53 * ((t55.xyz * t55.w * (2 * t54) + pow(t55.xyz, 1.5) * _pad_cb0[3].z) * _pad_cb0[10].xyz)) * _pad_cb0[3].y * t30.x + (t46 ? t30.x * (t28 * (t52 * t51.xyz * _pad_cb0[14].xyz)) : 0) + (t40 * _pad_cb0[15].xyz + t41 * _pad_cb0[14].xyz) * saturate(500 * _pad_cb0[6].y / abs(_pad_cb0[2].x))) * -_pad_cb0[1].z), 0), 2.20000005), t29, t30.y), 1);
        }
        
        ENDHLSL
    }
}
}
