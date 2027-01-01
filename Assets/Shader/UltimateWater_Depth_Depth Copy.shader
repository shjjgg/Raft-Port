Shader "UltimateWater/Depth/Depth Copy"
{
    Properties
{
	
        _CameraDepthTexture ("CameraDepthTexture", 2D) = "white" {}
        _WaterDepthTexture ("WaterDepthTexture", 2D) = "white" {}
        _WaterlessDepthTexture ("WaterlessDepthTexture", 2D) = "white" {}
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;

SamplerState sampler__CameraDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	o.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	o.yzw = float3(0, 0, 1);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _WaterDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__WaterDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float4 r0;
	float4 r1;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = _WaterDepthTexture.Sample(sampler__WaterDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	o = max(r0.x, r1.x);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__WaterlessDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float4 r0;
	float4 r1;
	r0.x = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	o = max(r0.x, r1.x);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite On
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;

SamplerState sampler__CameraDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float frag(VS_OUT i) : SV_Depth
{


	float o;

	float4 r0;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	o = r0.x;

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite On
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _WaterDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__WaterDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float frag(VS_OUT i) : SV_Depth
{


	float o;

	float4 r0;
	float4 r1;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = _WaterDepthTexture.Sample(sampler__WaterDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	o = max(r0.x, r1.x);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite On
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__WaterlessDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float frag(VS_OUT i) : SV_Depth
{


	float o;

	float4 r0;
	float4 r1;
	r0.x = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	o = max(r0.x, r1.x);

	return o;

}
            ENDCG
        }
    }
    SubShader
    {
        
        LOD 200
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;

SamplerState sampler__CameraDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	o.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	o.yzw = float3(0, 0, 1);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _WaterDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__WaterDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float4 r0;
	float4 r1;
	r0.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = _WaterDepthTexture.Sample(sampler__WaterDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	o = max(r0.x, r1.x);

	return o;

}
            ENDCG
        }
        Pass
        {
			Cull Off
			ZWrite Off
			ZTest Always
            CGPROGRAM
            #pragma target 4.5
            #pragma vertex vert
            #pragma fragment frag
struct VS_IN
{
	float4 position : POSITION;
	float2 texcoord : TEXCOORD;
};

struct VS_OUT
{
	float4 sv_position : SV_Position;
	float2 texcoord : TEXCOORD;
};

Texture2D _CameraDepthTexture;
Texture2D _WaterlessDepthTexture;

SamplerState sampler__CameraDepthTexture;
SamplerState sampler__WaterlessDepthTexture;

VS_OUT vert(VS_IN i)
{


	VS_OUT o;

	o.sv_position = float4(i.position.xyz, 1);
	o.texcoord = i.texcoord;

	return o;

}

float4 frag(VS_OUT i) : SV_Target
{


	float4 o;

	float4 r0;
	float4 r1;
	r0.x = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, i.texcoord.xy);
	r0.yzw = float3(0, 0, 1);
	r1.x = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, i.texcoord.xy);
	r1.yzw = float3(0, 0, 1);
	o = max(r0.x, r1.x);

	return o;

}
            ENDCG
        }
    }
    Fallback Off
}
