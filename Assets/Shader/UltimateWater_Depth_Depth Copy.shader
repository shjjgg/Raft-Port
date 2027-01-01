Shader "UltimateWater/Depth/Depth Copy"
{
    Properties
{
	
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _WaterDepthTexture;
SamplerState sampler__WaterDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _WaterDepthTexture.Sample(sampler__WaterDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyzw = float4(max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x));
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    _smp = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyzw = float4(max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x));
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
struct fragout {
    float oDepth : SV_Depth;
};
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o.oDepth = r0.x;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
struct fragout {
    float oDepth : SV_Depth;
};
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _WaterDepthTexture;
SamplerState sampler__WaterDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _WaterDepthTexture.Sample(sampler__WaterDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o.oDepth = max(r0.x, r1.x);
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
struct fragout {
    float oDepth : SV_Depth;
};
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

fragout frag(v2f i) {
    float4 _smp;
    fragout o = (fragout)0;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    _smp = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o.oDepth = max(r0.x, r1.x);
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    o0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _WaterDepthTexture;
SamplerState sampler__WaterDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _WaterDepthTexture.Sample(sampler__WaterDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyzw = float4(max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x));
    return o0;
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
struct appdata {
    float4 a0 : POSITION0;
    float4 a1 : TEXCOORD0;
};
struct v2f {
    float4 f_SV_Position : SV_Position;
    float4 f_TEXCOORD0 : TEXCOORD0;
};
Texture2D _WaterlessDepthTexture;
SamplerState sampler__WaterlessDepthTexture;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    v2f o = (v2f)0;
    o.f_SV_Position.xyz = float3(v.a0.x, v.a0.y, v.a0.z);
    o.f_SV_Position.w = 1.0;
    o.f_TEXCOORD0.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    _smp = _WaterlessDepthTexture.Sample(sampler__WaterlessDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD0.x, i.f_TEXCOORD0.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyzw = float4(max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x), max(r0.x, r1.x));
    return o0;
}

            ENDCG
        }
    }
    Fallback Off
}
