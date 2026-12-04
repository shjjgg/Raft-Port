// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Skybox'), ('QUEUE', 'Background'), ('RenderType', 'Background')]
// subshader 0: 装配 1/1 个 pass
Shader "Azure[Sky]/Vertex Static Cloud"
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
        // 变体来源: Azure_Sky__Vertex_Static_Cloud.p0.0.Vertex + Azure_Sky__Vertex_Static_Cloud.p0.1.Fragment
        float4 _pad_cb0[64];
        float4 _pad_cb1[64];
        float4 _pad_cb2[64];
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
        	float3 texcoord[5] : TEXCOORD;
        	float4 color : COLOR;
        	float4 color1 : COLOR1;
        };
        Texture2D _t0;
        Texture2D _t1;
        TextureCube _t2;
        TextureCube _t3;
        Texture2D _t4;
        Texture2D _t5;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord[5] : TEXCOORD;
        	float4 color : COLOR;
        	float4 color1 : COLOR1;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        float _Azure_Pi14;
        float _Azure_Pi316;
        float _Azure_Scattering;
        
        VS_OUT vert(float4 position : POSITION)
        {
        	VS_OUT o;
        
        	float4 t5 = mul(float4(position.xyz, 1), unity_ObjectToWorld);
        	float3 t1 = _pad_cb1[4].xyz * position.x + position.y * _pad_cb1[5].xyz + _pad_cb1[6].xyz * position.z;
        	float3 t2 = normalize(t1);
        	float3 t0 = normalize(_pad_cb0[38].xyz * t2.x + t2.y * _pad_cb0[39].xyz + _pad_cb0[40].xyz * t2.z);
        	float3 t6 = _pad_cb0[34].xyz * t0.x + t0.y * _pad_cb0[35].xyz + _pad_cb0[36].xyz * t0.z;
        	float t3 = saturate(500 * _pad_cb0[6].y / abs(_pad_cb0[2].x));
        	float t4 = dot(_pad_cb0[6].xyz, t0);
        	o.sv_position = _pad_cb2[17] * t5.x + t5.y * _pad_cb2[18] + _pad_cb2[19] * t5.z + _pad_cb2[20] * t5.w;
        	o.texcoord[1] = 2 * (_pad_cb0[18].xyz * position.x + position.y * _pad_cb0[19].xyz + _pad_cb0[20].xyz * position.z) * _pad_cb0[2].y;
        	o.texcoord[2] = float3(-1.5, 1.5, 1.5) * ((_pad_cb0[22].xyz * position.x + position.y * _pad_cb0[23].xyz + _pad_cb0[24].xyz * position.z) * _pad_cb0[2].z);
        	o.texcoord[3] = _pad_cb0[26].xyz * t6.x + t6.y * _pad_cb0[27].xyz + _pad_cb0[28].xyz * t6.z;
        	o.texcoord[4] = _pad_cb0[30].xyz * position.x + position.y * _pad_cb0[31].xyz + _pad_cb0[32].xyz * position.z;
        	float3 t7;
        	float3 t8;
        	float3 t9;
        	if (_Azure_SunsetColorMode == 0) {
        		float t10 = sqrt(1 - saturate(t0.y)) * (((-0.0187292993 * saturate(t0.y) + 0.0742610022) * saturate(t0.y) - 0.212114394) * saturate(t0.y) + 1.57072878);
        		float t11 = 0.150000006 * pow(93.8850021 - 180 * t10 / _pad_cb0[1].y, -1.25300002) + cos(t10);
        		float t12 = _pad_cb0[3].w / t11;
        		float t13 = _pad_cb0[4].x / t11;
        		float3 t14 = (0.5 * t4 * t4 + 2) * (_Azure_Pi316 * _pad_cb0[8].xyz) * _pad_cb0[12].xyz;
        		float t15 = _pad_cb0[10].x / pow(-_pad_cb0[10].z * t4 + _pad_cb0[10].y, 1.5);
        		t7 = exp2(-1.44269502 * (_pad_cb0[8].xyz * t12 + t13 * _pad_cb0[9].xyz));
        		t8 = (1 - t7) * (t14 / (_pad_cb0[8].xyz + _pad_cb0[9].xyz) * _pad_cb0[1].w);
        		t9 = t3 * ((1 - t7) * ((t14 * lerp(t7, 1 - t7, clamp(_pad_cb0[6].y, 0, 0.5)) + t3 * (lerp(t7, 1 - t7, clamp(_pad_cb0[6].y, 0, 0.5)) * (t15 * (_Azure_Pi14 * _pad_cb0[9].xyz) * _pad_cb0[13].xyz))) / (_pad_cb0[8].xyz + _pad_cb0[9].xyz) * _Azure_Scattering));
        	} else {
        		float3 t16 = (0.5 * t4 * t4 + 2) * (_Azure_Pi316 * _pad_cb0[8].xyz) * _pad_cb0[12].xyz;
        		float t17 = _pad_cb0[10].x / pow(-_pad_cb0[10].z * t4 + _pad_cb0[10].y, 1.5);
        		float3 t18 = _pad_cb0[8].xyz + _pad_cb0[9].xyz;
        		float t19 = abs(t0.y);
        		float t20 = sqrt(1 - t19) * (((-0.0187292993 * t19 + 0.0742610022) * t19 - 0.212114394) * t19 + 1.57072878);
        		float t21 = 0.150000006 * pow(93.8850021 - 180 * t20 / _pad_cb0[1].y, -1.25300002) + cos(t20);
        		float t22 = _pad_cb0[3].w / t21;
        		float t23 = _pad_cb0[4].x / t21;
        		t7 = exp2(-1.44269502 * (_pad_cb0[8].xyz * t22 + t23 * _pad_cb0[9].xyz));
        		t8 = (1 - t7) * (t16 / t18 * _pad_cb0[1].w);
        		t9 = t3 * ((t17 * (_Azure_Pi14 * _pad_cb0[9].xyz) * _pad_cb0[13].xyz * t3 + t16) / t18 * _Azure_Scattering * (1 - t7));
        	}
        	float t24 = dot(t0, -_pad_cb0[7].xyz) + 1;
        	float t25 = 1 / (t24 * _pad_cb0[2].w + 1);
        	float t26 = 1 / (200 * t24 + _pad_cb0[3].x);
        	o.texcoord[0] = t0;
        	o.color = float4(t8 + t9 + (t25 * _pad_cb0[16].xyz + t26 * _pad_cb0[15].xyz) * saturate(500 * _pad_cb0[7].y / abs(_pad_cb0[2].x)), t7.z * saturate(1000 * t0.y));
        	o.color1 = float4(t7, t4);
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = 38400 * (_pad_cb0[2].z * _pad_cb0[7].xyz);
        	float3 t1 = normalize(i.texcoord[0]);
        	float t2 = dot(t1, -t0);
        	float t3 = t2 * t2 - (dot(-t0, -t0) - 301716896);
        	float t4 = -sqrt(abs(t3)) - t2;
        	bool t5 = min(t3, t4) >= 0;
        	float t6 = max(dot(_pad_cb0[6].xyz, normalize(t1 * t4 - t0)), 0);
        	float t7 = saturate(dot(_pad_cb0[7].xyz, t1));
        	float t8 = max(i.texcoord[0].x, i.texcoord[0].z);
        	float3 t9 = _t0.Sample(sampler_t0, i.texcoord[1].xy + 0.5).xyz;
        	float3 t10 = t9 * _pad_cb0[14].xyz * _pad_cb0[1].x;
        	float t11 = abs(i.texcoord[0].y);
        	float t12 = ((-0.0187292993 * t11 + 0.0742610022) * t11 - 0.212114394) * t11 + 1.57072878;
        	float t13 = sqrt(1 - t11);
        	float t14 = abs(i.texcoord[0].x);
        	float t15 = abs(i.texcoord[0].z);
        	float t16 = 1 / max(t14, t15) * min(t14, t15);
        	float t17 = t16 * t16;
        	float t18 = t17 * (t17 * (t17 * (0.0208350997 * t17 - 0.0851330012) + 0.180141002) - 0.330299497) + 0.999866009;
        	float t19 = t16 * t18 + (t14 < t15 ? -2 * t16 * t18 + 1.57079637 : 0) + (i.texcoord[0].x < 0 ? -3.14159274 : 0);
        	float4 t20 = _t1.Sample(sampler_t1, i.texcoord[2].xy + 0.5);
        	float4 t21 = t7 * t20;
        	float t22 = dot((float2)t6, (float2)t21.w);
        	float t23 = -t20.w * t7 + 1;
        	float t24 = _t2.Sample(sampler_t2, i.texcoord[4]).x;
        	float4 t25 = _t3.Sample(sampler_t3, i.texcoord[3]);
        	float2 t26 = float2(-(t8 >= -t8 && min(i.texcoord[0].x, i.texcoord[0].z) < 0 ? -t19 : t19) / (2 * _pad_cb0[1].y) - _pad_cb0[5].y, -(t12 * t13 + (i.texcoord[0].y < 0 ? -2 * t12 * t13 + 3.14159274 : 0)) / _pad_cb0[1].y);
        	float2 t27 = _t4.Sample(sampler_t4, t26).xz;
        	float2 t28 = _t5.Sample(sampler_t5, t26).xz;
        	float2 t29 = lerp(t27, t28, _pad_cb0[5].z);
        	float t30 = saturate(_pad_cb0[5].x) * -t29.y + 1;
        	float t31 = pow(i.color1.x, _pad_cb0[4].z) * t29.x;
        	return float4(pow(max(1 - exp((pow((t31 * (-i.color.xyz * _pad_cb0[4].y + _pad_cb0[17].xyz) + i.color.xyz * _pad_cb0[4].y) * _pad_cb0[5].x, _pad_cb0[4].w) + i.color.xyz + (t10 * t10 * (saturate(i.color1.w) * i.color1.z) + t23 * ((t25.xyz * t25.w * (2 * t24) + pow(t25.xyz, 1.5) * _pad_cb0[3].z) * _pad_cb0[11].xyz) * i.color.w * _pad_cb0[3].y + (t5 ? t22 * t21.xyz * _pad_cb0[15].xyz * i.color.www : 0)) * t30) * -_pad_cb0[1].z), 0), 2.20000005), 1);
        }
        
        ENDHLSL
    }
}
}
