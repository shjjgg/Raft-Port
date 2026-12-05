// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Skybox'), ('QUEUE', 'Background'), ('RenderType', 'Background')]
// subshader 0: 装配 1/1 个 pass
Shader "Azure[Sky]/Pixel Sky"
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
        // 变体来源: Azure_Sky__Pixel_Sky.p0.0.Vertex + Azure_Sky__Pixel_Sky.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
        
        
        row_major float4x4 _Azure_SunMatrix;
        row_major float4x4 _Azure_MoonMatrix;
        row_major float4x4 _Azure_StarMatrix;
        row_major float4x4 _Azure_NoiseMatrix;
        row_major float4x4 _Azure_RelativeSunMatrix;
        row_major float4x4 _Azure_UpMatrix;
        
        
        
        struct VS_OUT
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord[5] : TEXCOORD;
        };
        Texture2D _t0;
        Texture2D _t1;
        TextureCube _t2;
        TextureCube _t3;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord[5] : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        
        
        
        
        float4 _Azure_Pi14;
        float4 _Azure_Pi316;
        float4 _Azure_Scattering;
        float4 _Azure_SunsetColorMode;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t0 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float3 t1 = _pad_cb1[4].xyz * position.x + position.y * _pad_cb1[5].xyz + _pad_cb1[6].xyz * position.z;
        	float3 t2 = normalize(t1);
        	float3 t3 = _pad_cb0[35].xyz * t2.x + t2.y * _pad_cb0[36].xyz + _pad_cb0[37].xyz * t2.z;
        	float3 t4 = _pad_cb0[31].xyz * normalize(t3).x + normalize(t3).y * _pad_cb0[32].xyz + _pad_cb0[33].xyz * normalize(t3).z;
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord[0] = normalize(t3);
        	o.texcoord[1] = (_pad_cb0[15].xyz * position.x + position.y * _pad_cb0[16].xyz + _pad_cb0[17].xyz * position.z) * _pad_cb0[2].y;
        	o.texcoord[2] = float3(-0.75, 0.75, 0.75) * ((_pad_cb0[19].xyz * position.x + position.y * _pad_cb0[20].xyz + _pad_cb0[21].xyz * position.z) * _pad_cb0[2].z);
        	o.texcoord[3] = _pad_cb0[23].xyz * t4.x + t4.y * _pad_cb0[24].xyz + _pad_cb0[25].xyz * t4.z;
        	o.texcoord[4] = _pad_cb0[27].xyz * position.x + position.y * _pad_cb0[28].xyz + _pad_cb0[29].xyz * position.z;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = normalize(i.texcoord[0]);
        	float t1 = dot(_pad_cb0[4].yzw, t0);
        	float2 t2 = saturate(float2(dot(_pad_cb0[5].xyz, t0), 500 * _pad_cb0[4].z / abs(_pad_cb0[2].x)));
        	float4 t3;
        	float4 t4;
        	float3 t5;
        	if (_Azure_SunsetColorMode == 0) {
        		float3 t6 = (0.5 * t1 * t1 + 2) * (_Azure_Pi316 * _pad_cb0[6].xyz) * _pad_cb0[10].xyz;
        		float t7 = _pad_cb0[8].x / pow(-_pad_cb0[8].z * t1 + _pad_cb0[8].y, 1.5);
        		float t8 = clamp(_pad_cb0[4].z, 0, 0.5);
        		float t9 = saturate(t0.y);
        		float t10 = sqrt(1 - t9) * (((-0.0187292993 * t9 + 0.0742610022) * t9 - 0.212114394) * t9 + 1.57072878);
        		float t11 = 0.150000006 * pow(93.8850021 - 180 * t10 / _pad_cb0[1].y, -1.25300002) + cos(t10);
        		float t12 = _pad_cb0[3].w / t11;
        		float t13 = _pad_cb0[4].x / t11;
        		float3 t14 = -1.44269502 * (_pad_cb0[6].xyz * t12 + t13 * _pad_cb0[7].xyz);
        		float2 t15 = exp2(t14.xy);
        		float2 t16 = 1 - t15;
        		float2 t17 = lerp(t15, t16, t8);
        		t3 = exp2(t14.z);
        		float3 _q4 = float3(t16, 1 - t3, 0) * (t6 / (_pad_cb0[6].xyz + _pad_cb0[7].xyz) * _pad_cb0[1].w);
        		t4 = float4(_q4.x, _q4.y, _q4.z, 0);
        		t5 = t2.y * float3(t16 * ((t6.xy * t17 + t2.y * (t17 * (t7 * (_Azure_Pi14 * _pad_cb0[7].xy) * _pad_cb0[11].xy))) / (_pad_cb0[6].xy + _pad_cb0[7].xy) * _Azure_Scattering.xx), (1 - t3) * ((t6.z * lerp(t3, 1 - t3, t8) + t2.y * (lerp(t3, 1 - t3, t8) * (t7 * (_Azure_Pi14 * _pad_cb0[7].z) * _pad_cb0[11].z))) / (_pad_cb0[6].z + _pad_cb0[7].z) * _Azure_Scattering.x), 0);
        	} else {
        		float3 t18 = (0.5 * t1 * t1 + 2) * (_Azure_Pi316 * _pad_cb0[6].xyz) * _pad_cb0[10].xyz;
        		float t19 = _pad_cb0[8].x / pow(-_pad_cb0[8].z * t1 + _pad_cb0[8].y, 1.5);
        		float3 t20 = float3(_pad_cb0[6].xyz + _pad_cb0[7].xyz);
        		float t21 = abs(t0.y);
        		float t22 = sqrt(1 - t21) * (((-0.0187292993 * t21 + 0.0742610022) * t21 - 0.212114394) * t21 + 1.57072878);
        		float t23 = 0.150000006 * pow(93.8850021 - 180 * t22 / _pad_cb0[1].y, -1.25300002) + cos(t22);
        		float t24 = _pad_cb0[3].w / t23;
        		float t25 = _pad_cb0[4].x / t23;
        		float3 t26 = -1.44269502 * (_pad_cb0[6].xyz * t24 + t25 * _pad_cb0[7].xyz);
        		float2 t27 = 1 - exp2(t26.xy);
        		t3 = exp2(t26.z);
        		float3 _qd = float3(t27, 1 - t3) * (t18 / t20 * _pad_cb0[1].w);
        		t4 = float4(_qd.x, _qd.y, _qd.z, 0);
        		t5 = t2.y * (float3(t27, 1 - t3) * ((t19 * (_Azure_Pi14 * _pad_cb0[7].xyz) * _pad_cb0[11].xyz * t2.y + t18) / t20 * _Azure_Scattering.x));
        	}
        	float t28 = dot(t0, -_pad_cb0[5].xyz) + 1;
        	float t29 = 1 / (t28 * _pad_cb0[2].w + 1);
        	float t30 = 1 / (200 * t28 + _pad_cb0[3].x);
        	float3 t31 = 38400 * (_pad_cb0[2].z * _pad_cb0[5].xyz);
        	float t32 = dot(t0, -t31);
        	float t33 = t32 * t32 - (dot(-t31, -t31) - 301716896);
        	float t34 = -sqrt(abs(t33)) - t32;
        	bool t35 = min(t33, t34) >= 0;
        	float t36 = max(dot(_pad_cb0[4].yzw, normalize(t0 * t34 - t31)), 0);
        	float3 t37 = _t0.Sample(sampler_t0, i.texcoord[1].xy + 0.5).xyz;
        	float3 t38 = t37 * _pad_cb0[12].xyz * _pad_cb0[1].x;
        	float t39 = t3 * saturate(1000 * t0.y);
        	float4 t40 = _t1.Sample(sampler_t1, i.texcoord[2].xy + 0.5);
        	float4 t41 = t2.x * t40;
        	float t42 = dot((float2)t36, (float2)t41.w);
        	float t43 = -t40.w * t2.x + 1;
        	float t44 = _t2.Sample(sampler_t2, i.texcoord[4]).x;
        	float4 t45 = _t3.Sample(sampler_t3, i.texcoord[3]);
        	return float4(pow(max(1 - exp((t38 * t38 * (saturate(t1) * t3) + t5 + t4 + t39 * (t43 * ((t45.xyz * t45.w * (2 * t44) + pow(t45.xyz, 1.5) * _pad_cb0[3].z) * _pad_cb0[9].xyz)) * _pad_cb0[3].y + (t35 ? t39 * (t42 * t41.xyz * _pad_cb0[13].xyz) : 0) + (t29 * _pad_cb0[14].xyz + t30 * _pad_cb0[13].xyz) * saturate(500 * _pad_cb0[5].y / abs(_pad_cb0[2].x))) * -_pad_cb0[1].z), 0), 2.20000005), 1);
        }
        
        ENDHLSL
    }
}
}
