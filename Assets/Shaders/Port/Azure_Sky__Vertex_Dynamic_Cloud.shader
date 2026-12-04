// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Skybox'), ('QUEUE', 'Background'), ('RenderType', 'Background')]
// subshader 0: 装配 1/1 个 pass
Shader "Azure[Sky]/Vertex Dynamic Cloud"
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
        #pragma target 3.0
        #include "UnityCG.cginc"
        // 变体来源: Azure_Sky__Vertex_Dynamic_Cloud.p0.0.Vertex + Azure_Sky__Vertex_Dynamic_Cloud.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb2[64];
        float4 _pad_cb3[64];
        int _Azure_SunsetColorMode;
        float _Azure_Pi316;
        float _Azure_Pi14;
        float _Azure_Scattering;
        float _Azure_Pi;
        float _Azure_NightIntensity;
        float _Azure_LightSpeed;
        float _Azure_SunSize;
        float _Azure_MoonSize;
        float _Azure_MoonBrightRange;
        float _Azure_MoonEmission;
        float _Azure_Kr;
        float _Azure_Km;
        float _Azure_DynamicCloudLayer1Altitude;
        float _Azure_DynamicCloudLayer1Direction;
        float _Azure_DynamicCloudLayer1Speed;
        float3 _Azure_SunDirection;
        float3 _Azure_MoonDirection;
        float3 _Azure_Br;
        float3 _Azure_Bm;
        float3 _Azure_MieG;
        float4 _Azure_RayleighColor;
        float4 _Azure_MieColor;
        float4 _Azure_MoonColor;
        float4 _Azure_MoonBrightColor;
        row_major float4x4 _Azure_SunMatrix;
        row_major float4x4 _Azure_MoonMatrix;
        row_major float4x4 _Azure_StarMatrix;
        row_major float4x4 _Azure_NoiseMatrix;
        row_major float4x4 _Azure_RelativeSunMatrix;
        row_major float4x4 _Azure_UpMatrix;
        
        
        
        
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
        	float4 color : COLOR;
        	float4 color1 : COLOR1;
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
        	float4 color : COLOR;
        	float4 color1 : COLOR1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        float _Azure_Pi14;
        float _Azure_Pi316;
        float _Azure_Scattering;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t10 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float t12 = _pad_cb0[4].w * _Time.x;
        	float3 t3 = _pad_cb2[4].xyz * position.x + position.y * _pad_cb2[5].xyz + _pad_cb2[6].xyz * position.z;
        	float3 t4 = normalize(t3);
        	float3 t9 = _pad_cb0[38].xyz * t4.x + t4.y * _pad_cb0[39].xyz + _pad_cb0[40].xyz * t4.z;
        	float t1 = normalize(t9).x;
        	float t2 = normalize(t9).y;
        	float t0 = normalize(t9).z;
        	float3 t11 = _pad_cb0[34].xyz * t1 + t2 * _pad_cb0[35].xyz + _pad_cb0[36].xyz * t0;
        	float t5 = t1 * -sin(_pad_cb0[4].z) + t0 * cos(_pad_cb0[4].z);
        	float t6 = saturate(500 * _pad_cb0[5].z / abs(_pad_cb0[2].x));
        	float3 t7 = normalize(float3(t1 * cos(_pad_cb0[4].z) + t0 * sin(_pad_cb0[4].z), t2 * _pad_cb0[4].y, t5));
        	float t8 = dot(_pad_cb0[5].yzw, float3(t1, t2, t0));
        	o.sv_position = _pad_cb3[17] * t10.x + t10.y * _pad_cb3[18] + _pad_cb3[19] * t10.z + _pad_cb3[20] * t10.w;
        	o.texcoord1 = 2 * (_pad_cb0[18].xyz * position.x + position.y * _pad_cb0[19].xyz + _pad_cb0[20].xyz * position.z) * _pad_cb0[2].y;
        	o.texcoord2 = float3(-1.5, 1.5, 1.5) * ((_pad_cb0[22].xyz * position.x + position.y * _pad_cb0[23].xyz + _pad_cb0[24].xyz * position.z) * _pad_cb0[2].z);
        	o.texcoord3 = _pad_cb0[26].xyz * t11.x + t11.y * _pad_cb0[27].xyz + _pad_cb0[28].xyz * t11.z;
        	o.texcoord4 = _pad_cb0[30].xyz * position.x + position.y * _pad_cb0[31].xyz + _pad_cb0[32].xyz * position.z;
        	o.texcoord6 = float4(0.25 * t7.x - 0.00499999989 + 0.0500000007 * t12, 0.25 * t7.z + t12 - 0.00499999989, 0.349999994 * t7.xz + t12 * float2(0.0500000007, 1) - 0.00650000013);
        	float3 t13;
        	float3 t14;
        	float3 t15;
        	if (_Azure_SunsetColorMode == 0) {
        		float t16 = sqrt(1 - saturate(t2)) * (((-0.0187292993 * saturate(t2) + 0.0742610022) * saturate(t2) - 0.212114394) * saturate(t2) + 1.57072878);
        		float t17 = 0.150000006 * pow(93.8850021 - 180 * t16 / _pad_cb0[1].y, -1.25300002) + cos(t16);
        		float t18 = _pad_cb0[3].w / t17;
        		float t19 = _pad_cb0[4].x / t17;
        		float3 t20 = (0.5 * t8 * t8 + 2) * (_Azure_Pi316 * _pad_cb0[7].xyz) * _pad_cb0[11].xyz;
        		float t21 = _pad_cb0[9].x / pow(-_pad_cb0[9].z * t8 + _pad_cb0[9].y, 1.5);
        		t13 = exp2(-1.44269502 * (_pad_cb0[7].xyz * t18 + t19 * _pad_cb0[8].xyz));
        		t14 = (1 - t13) * (t20 / (_pad_cb0[7].xyz + _pad_cb0[8].xyz) * _pad_cb0[1].w);
        		t15 = t6 * ((1 - t13) * ((t20 * lerp(t13, 1 - t13, clamp(_pad_cb0[5].z, 0, 0.5)) + t6 * (lerp(t13, 1 - t13, clamp(_pad_cb0[5].z, 0, 0.5)) * (t21 * (_Azure_Pi14 * _pad_cb0[8].xyz) * _pad_cb0[12].xyz))) / (_pad_cb0[7].xyz + _pad_cb0[8].xyz) * _Azure_Scattering));
        	} else {
        		float t22 = sqrt(1 - abs(t2)) * (((-0.0187292993 * abs(t2) + 0.0742610022) * abs(t2) - 0.212114394) * abs(t2) + 1.57072878);
        		float t23 = 0.150000006 * pow(93.8850021 - 180 * t22 / _pad_cb0[1].y, -1.25300002) + cos(t22);
        		float t24 = _pad_cb0[3].w / t23;
        		float t25 = _pad_cb0[4].x / t23;
        		float3 t26 = (0.5 * t8 * t8 + 2) * (_Azure_Pi316 * _pad_cb0[7].xyz) * _pad_cb0[11].xyz;
        		float t27 = _pad_cb0[9].x / pow(-_pad_cb0[9].z * t8 + _pad_cb0[9].y, 1.5);
        		float3 t28 = _pad_cb0[7].xyz + _pad_cb0[8].xyz;
        		t13 = exp2(-1.44269502 * (_pad_cb0[7].xyz * t24 + t25 * _pad_cb0[8].xyz));
        		t14 = (1 - t13) * (t26 / t28 * _pad_cb0[1].w);
        		t15 = t6 * ((t27 * (_Azure_Pi14 * _pad_cb0[8].xyz) * _pad_cb0[12].xyz * t6 + t26) / t28 * _Azure_Scattering * (1 - t13));
        	}
        	float t29 = t1 * -_pad_cb0[6].x + t2 * -_pad_cb0[6].y + t0 * -_pad_cb0[6].z + 1;
        	float t30 = 1 / (t29 * _pad_cb0[2].w + 1);
        	float t31 = 1 / (200 * t29 + _pad_cb0[3].x);
        	o.texcoord = float3(t1, t2, t0);
        	o.texcoord5 = t7;
        	o.color = float4(t14 + t15 + (t30 * _pad_cb0[15].xyz + t31 * _pad_cb0[14].xyz) * saturate(500 * _pad_cb0[6].y / abs(_pad_cb0[2].x)), t13.z * saturate(1000 * t2));
        	o.color1 = float4(t13, t8);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float4 t0;
        	float t1;
        	if (_pad_cb0[5].x < 25) {
        		float3 t2 = pow(_pad_cb0[16].xyz, 2.20000005);
        		float t3 = i.texcoord5.y * i.texcoord5.y;
        		float2 t4 = _t0.Sample(sampler_t0, i.texcoord6.xy).xy;
        		float2 t5 = _t0.Sample(sampler_t0, i.texcoord6.zw).yz;
        		float t6 = pow(t4.x * t5.y, 0.25);
        		float t7 = pow(t4.y + t5.x, 0.100000001);
        		float t8 = t6 * t7;
        		float t9 = pow(t8, _pad_cb0[5].x);
        		t0 = float4(lerp(lerp(t2, 0, t7), 2.5 * lerp(t2, pow(_pad_cb0[17].xyz, 2.20000005), t6), t8), saturate(t9 * (t3 * t3 * i.texcoord5.y)));
        		t1 = 1 - min(t9, 1);
        	} else {
        		t0 = 0;
        		t1 = 1;
        	}
        	float3 t10 = 38400 * (_pad_cb0[2].z * _pad_cb0[6].xyz);
        	float3 t11 = normalize(i.texcoord);
        	float t12 = dot(t11, -t10);
        	float t13 = t12 * t12 - (dot(-t10, -t10) - 301716896);
        	float t14 = -sqrt(abs(t13)) - t12;
        	bool t15 = min(t13, t14) >= 0;
        	float t16 = max(dot(_pad_cb0[5].yzw, normalize(t11 * t14 - t10)), 0);
        	float t17 = saturate(dot(_pad_cb0[6].xyz, t11));
        	float3 t18 = _t1.Sample(sampler_t1, i.texcoord1.xy + 0.5).xyz;
        	float3 t19 = t18 * _pad_cb0[13].xyz * _pad_cb0[1].x;
        	float4 t20 = _t2.Sample(sampler_t2, i.texcoord2.xy + 0.5);
        	float4 t21 = t17 * t20;
        	float t22 = dot((float2)t16, (float2)t21.w);
        	float t23 = -t20.w * t17 + 1;
        	float t24 = _t3.Sample(sampler_t3, i.texcoord4).x;
        	float4 t25 = _t4.Sample(sampler_t4, i.texcoord3);
        	float4 t26 = t1 * float4(saturate(i.color1.w) * i.color1.z, t22 * t21.xyz * _pad_cb0[14].xyz * i.color.www);
        	return float4(lerp(pow(max(1 - exp((t19 * t19 * t26.x + i.color.xyz + t23 * ((t25.xyz * t25.w * (2 * t24) + pow(t25.xyz, 1.5) * _pad_cb0[3].z) * _pad_cb0[10].xyz) * i.color.w * _pad_cb0[3].y * t1 + (t15 ? t26.yzw : 0)) * -_pad_cb0[1].z), 0), 2.20000005), t0.xyz, t0.w), 1);
        }
        
        ENDHLSL
    }
}
}
