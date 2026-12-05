// subshader 0 tags: [('IGNOREPROJECTOR', 'true'), ('PreviewType', 'Skybox'), ('QUEUE', 'Background'), ('RenderType', 'Background')]
// subshader 0: 装配 1/1 个 pass
Shader "Azure[Sky]/Pixel Static Cloud"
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
        // 变体来源: Azure_Sky__Pixel_Static_Cloud.p0.0.Vertex + Azure_Sky__Pixel_Static_Cloud.p0.1.Fragment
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
        Texture2D _t4;
        Texture2D _t5;
        
        struct PS_IN
        {
        	float4 sv_position : SV_Position;
        	float3 texcoord[5] : TEXCOORD;
        };
        SamplerState sampler_t0;
        SamplerState sampler_t1;
        SamplerState sampler_t2;
        SamplerState sampler_t3;
        SamplerState sampler_t4;
        SamplerState sampler_t5;
        
        
        
        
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
        	float3 t3 = _pad_cb0[38].xyz * t2.x + t2.y * _pad_cb0[39].xyz + _pad_cb0[40].xyz * t2.z;
        	float3 t4 = _pad_cb0[34].xyz * normalize(t3).x + normalize(t3).y * _pad_cb0[35].xyz + _pad_cb0[36].xyz * normalize(t3).z;
        	o.sv_position = _pad_cb2[17] * t0.x + t0.y * _pad_cb2[18] + _pad_cb2[19] * t0.z + _pad_cb2[20] * t0.w;
        	o.texcoord[0] = normalize(t3);
        	o.texcoord[1] = (_pad_cb0[18].xyz * position.x + position.y * _pad_cb0[19].xyz + _pad_cb0[20].xyz * position.z) * _pad_cb0[2].y;
        	o.texcoord[2] = float3(-0.75, 0.75, 0.75) * ((_pad_cb0[22].xyz * position.x + position.y * _pad_cb0[23].xyz + _pad_cb0[24].xyz * position.z) * _pad_cb0[2].z);
        	o.texcoord[3] = _pad_cb0[26].xyz * t4.x + t4.y * _pad_cb0[27].xyz + _pad_cb0[28].xyz * t4.z;
        	o.texcoord[4] = _pad_cb0[30].xyz * position.x + position.y * _pad_cb0[31].xyz + _pad_cb0[32].xyz * position.z;
        
        	return o;
        }
        
        
        float4 frag(PS_IN i) : SV_Target
        {
        	float3 t0 = normalize(i.texcoord[0]);
        	float t1 = dot(_pad_cb0[6].xyz, t0);
        	float2 t2 = saturate(float2(dot(_pad_cb0[7].xyz, t0), 500 * _pad_cb0[6].y / abs(_pad_cb0[2].x)));
        	float4 t3;
        	float4 t4;
        	float3 t5;
        	if (_Azure_SunsetColorMode == 0) {
        		float3 t6 = (0.5 * t1 * t1 + 2) * (_Azure_Pi316 * _pad_cb0[8].xyz) * _pad_cb0[12].xyz;
        		float t7 = _pad_cb0[10].x / pow(-_pad_cb0[10].z * t1 + _pad_cb0[10].y, 1.5);
        		float t8 = clamp(_pad_cb0[6].y, 0, 0.5);
        		float t9 = saturate(t0.y);
        		float t10 = sqrt(1 - t9) * (((-0.0187292993 * t9 + 0.0742610022) * t9 - 0.212114394) * t9 + 1.57072878);
        		float t11 = 0.150000006 * pow(93.8850021 - 180 * t10 / _pad_cb0[1].y, -1.25300002) + cos(t10);
        		float t12 = _pad_cb0[3].w / t11;
        		float t13 = _pad_cb0[4].x / t11;
        		float3 t14 = exp2(-1.44269502 * (_pad_cb0[8].xyz * t12 + t13 * _pad_cb0[9].xyz));
        		float t15 = 1 - t14.y;
        		float t16 = lerp(t14.y, t15, t8);
        		t3 = float4(t14.xz, 0, 0);
        		float3 _qd = float3(1 - t3.x, t15, 1 - t3.y) * (t6 / (_pad_cb0[8].xyz + _pad_cb0[9].xyz) * _pad_cb0[1].w);
        		t4 = float4(_qd.x, _qd.y, _qd.z, 0);
        		t5 = t2.y * float3((1 - t3.x) * ((t6.x * lerp(t3.x, 1 - t3.x, t8) + t2.y * (lerp(t3.x, 1 - t3.x, t8) * (t7 * (_Azure_Pi14 * _pad_cb0[9].x) * _pad_cb0[13].x))) / (_pad_cb0[8].x + _pad_cb0[9].x) * _Azure_Scattering.x), t15 * ((t6.y * t16 + t2.y * (t16 * (t7 * (_Azure_Pi14 * _pad_cb0[9].y) * _pad_cb0[13].y))) / (_pad_cb0[8].y + _pad_cb0[9].y) * _Azure_Scattering.x), (1 - t3.y) * ((t6.z * lerp(t3.y, 1 - t3.y, t8) + t2.y * (lerp(t3.y, 1 - t3.y, t8) * (t7 * (_Azure_Pi14 * _pad_cb0[9].z) * _pad_cb0[13].z))) / (_pad_cb0[8].z + _pad_cb0[9].z) * _Azure_Scattering.x));
        	} else {
        		float3 t17 = (0.5 * t1 * t1 + 2) * (_Azure_Pi316 * _pad_cb0[8].xyz) * _pad_cb0[12].xyz;
        		float t18 = _pad_cb0[10].x / pow(-_pad_cb0[10].z * t1 + _pad_cb0[10].y, 1.5);
        		float3 t19 = _pad_cb0[8].xyz + _pad_cb0[9].xyz;
        		float t20 = abs(t0.y);
        		float t21 = sqrt(1 - t20) * (((-0.0187292993 * t20 + 0.0742610022) * t20 - 0.212114394) * t20 + 1.57072878);
        		float t22 = 0.150000006 * pow(93.8850021 - 180 * t21 / _pad_cb0[1].y, -1.25300002) + cos(t21);
        		float t23 = _pad_cb0[3].w / t22;
        		float t24 = _pad_cb0[4].x / t22;
        		float3 t25 = -1.44269502 * (_pad_cb0[8].xyz * t23 + t24 * _pad_cb0[9].xyz);
        		float t26 = 1 - exp2(t25.y);
        		t3 = exp2(t25.xz);
        		float3 _qd = float3(1 - t3.x, t26, 1 - t3.y) * (t17 / t19 * _pad_cb0[1].w);
        		t4 = float4(_qd.x, _qd.y, _qd.z, 0);
        		t5 = t2.y * ((t18 * (_Azure_Pi14 * _pad_cb0[9].xyz) * _pad_cb0[13].xyz * t2.y + t17) / t19 * _Azure_Scattering.x * float3(1 - t3.x, t26, 1 - t3.y));
        	}
        	float t27 = min(abs(t0.x), abs(t0.z)) * (1 / max(abs(t0.x), abs(t0.z)));
        	float t28 = t27 * t27;
        	float t29 = t28 * (t28 * (t28 * (0.0208350997 * t28 - 0.0851330012) + 0.180141002) - 0.330299497) + 0.999866009;
        	float t30 = t27 * t29 + (abs(t0.x) < abs(t0.z) ? -2 * t27 * t29 + 1.57079637 : 0) + (t0.x < 0 ? -3.14159274 : 0);
        	float t31 = dot(t0, -_pad_cb0[7].xyz) + 1;
        	float t32 = 1 / (t31 * _pad_cb0[2].w + 1);
        	float t33 = 1 / (200 * t31 + _pad_cb0[3].x);
        	float3 t34 = t4 + t5 + (t32 * _pad_cb0[16].xyz + t33 * _pad_cb0[15].xyz) * saturate(500 * _pad_cb0[7].y / abs(_pad_cb0[2].x));
        	float3 t35 = 38400 * (_pad_cb0[2].z * _pad_cb0[7].xyz);
        	float t36 = dot(t0, -t35);
        	float t37 = t36 * t36 - (dot(-t35, -t35) - 301716896);
        	float t38 = -sqrt(abs(t37)) - t36;
        	bool t39 = min(t37, t38) >= 0;
        	float t40 = max(dot(_pad_cb0[6].xyz, normalize(t0 * t38 - t35)), 0);
        	float3 t41 = _t0.Sample(sampler_t0, i.texcoord[1].xy + 0.5).xyz;
        	float3 t42 = t41 * _pad_cb0[14].xyz * _pad_cb0[1].x;
        	float t43 = t3.y * saturate(1000 * t0.y);
        	float t44 = abs(t0.y);
        	float t45 = ((-0.0187292993 * t44 + 0.0742610022) * t44 - 0.212114394) * t44 + 1.57072878;
        	float4 t46 = _t1.Sample(sampler_t1, i.texcoord[2].xy + 0.5);
        	float4 t47 = t2.x * t46;
        	float t48 = dot((float2)t40, (float2)t47.w);
        	float t49 = -t46.w * t2.x + 1;
        	float t50 = _t2.Sample(sampler_t2, i.texcoord[4]).x;
        	float4 t51 = _t3.Sample(sampler_t3, i.texcoord[3]);
        	float2 t52 = float2(-(max(t0.x, t0.z) >= -max(t0.x, t0.z) && min(t0.x, t0.z) < 0 ? -t30 : t30) / (2 * _pad_cb0[1].y) - _pad_cb0[5].y, -(t45 * sqrt(1 - t44) + (t0.y < 0 ? -2 * sqrt(1 - t44) * t45 + 3.14159274 : 0)) / _pad_cb0[1].y);
        	float2 t53 = _t4.Sample(sampler_t4, t52).xz;
        	float2 t54 = _t5.Sample(sampler_t5, t52).xz;
        	float2 t55 = lerp(t53, t54, _pad_cb0[5].z);
        	float t56 = saturate(_pad_cb0[5].x) * -t55.y + 1;
        	float t57 = pow(t3.x, _pad_cb0[4].z) * t55.x;
        	return float4(pow(lerp(1 - exp((t34 + pow((t57 * (-t34 * _pad_cb0[4].y + _pad_cb0[17].xyz) + t34 * _pad_cb0[4].y) * _pad_cb0[5].x, _pad_cb0[4].w) + (t42 * t42 * (saturate(t1) * t3.y) + t43 * (t49 * ((t51.xyz * t51.w * (2 * t50) + pow(t51.xyz, 1.5) * _pad_cb0[3].z) * _pad_cb0[11].xyz)) * _pad_cb0[3].y + (t39 ? t43 * (t48 * t47.xyz * _pad_cb0[15].xyz) : 0)) * t56) * -_pad_cb0[1].z), 1 - exp(t34 * -_pad_cb0[1].z), 1 - saturate(4 * i.texcoord[0].y)), 2.20000005), 1);
        }
        
        ENDHLSL
    }
}
}
