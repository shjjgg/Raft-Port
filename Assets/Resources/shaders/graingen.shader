Shader "Hidden/Post FX/Grain Generator"
{
    CGINCLUDE
        
        #pragma exclude_renderers d3d11_9x
        #pragma target 3.0
        #include "UnityCG.cginc"
        #include "Common.cginc"

        float _Phase;

        // Implementation based on Timothy Lottes' "Large Grain"
        // Reference code: https://www.shadertoy.com/view/4sSXDW
        // Other article of interest: http://devlog-martinsh.blogspot.fr/2013/05/image-imperfections-and-film-grain-post.html
        float Noise(float2 n, float x)
        {
            n += x;
            return frac(sin(dot(n.xy, float2(12.9898, 78.233))) * 43758.5453);
        }

        float Step1(float2 uv, float n)
        {
            float b = 2.0, c = -12.0;
            return (1.0 / (4.0 + b * 4.0 + abs(c))) * (
                Noise(uv + float2(-1.0, -1.0), n) +
                Noise(uv + float2( 0.0, -1.0), n) * b +
                Noise(uv + float2( 1.0, -1.0), n) +
                Noise(uv + float2(-1.0,  0.0), n) * b +
                Noise(uv + float2( 0.0,  0.0), n) * c +
                Noise(uv + float2( 1.0,  0.0), n) * b +
                Noise(uv + float2(-1.0,  1.0), n) +
                Noise(uv + float2( 0.0,  1.0), n) * b +
                Noise(uv + float2( 1.0,  1.0), n)
            );
        }

        float Step2(float2 uv, float n)
        {
            float b = 2.0, c = 4.0;
            return (1.0 / (4.0 + b * 4.0 + abs(c))) * (
                Step1(uv + float2(-1.0, -1.0), n) +
                Step1(uv + float2( 0.0, -1.0), n) * b +
                Step1(uv + float2( 1.0, -1.0), n) +
                Step1(uv + float2(-1.0,  0.0), n) * b +
                Step1(uv + float2( 0.0,  0.0), n) * c +
                Step1(uv + float2( 1.0,  0.0), n) * b +
                Step1(uv + float2(-1.0,  1.0), n) +
                Step1(uv + float2( 0.0,  1.0), n) * b +
                Step1(uv + float2( 1.0,  1.0), n)
            );
        }

        float Step3BW(float2 uv)
        {
            return Step2(uv, frac(_Phase));
        }

        float3 Step3(float2 uv)
        {
            float a = Step2(uv, 0.07 * frac(_Phase));
            float b = Step2(uv, 0.11 * frac(_Phase));
            float c = Step2(uv, 0.13 * frac(_Phase));
            return float3(a, b, c);
        }

        float4 FragGrain(VaryingsDefault i) : SV_Target
        {
            float grain = Step3BW(i.uv * float2(192.0, 192.0));
            return float4(grain.xxx, 1.0);
        }

        float4 FragGrainColored(VaryingsDefault i) : SV_Target
        {
            float3 grain = Step3(i.uv * float2(192.0, 192.0));
            return float4(grain, 1.0);
        }

    ENDCG

    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        Pass
        {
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
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4 _MainTex_ST;
float _Phase;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    float4 cb1[4];
    cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb2[21];
    cb2[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb2[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb2[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb2[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb2[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb2[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb2[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb2[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb2[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb2[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb2[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb2[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb2[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb2[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb2[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb2[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb2[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb2[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb2[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb2[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb2[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    o.f_TEXCOORD1.zw = float2((v.a1.x * cb0[3].x + cb0[3].z), (v.a1.y * cb0[3].y + cb0[3].w));
    o.f_TEXCOORD1.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_Phase, 0.0, 0.0, 0.0);
    r0.y = frac(cb0[4].x);
    r1.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + r0.y), (i.f_TEXCOORD1.y * 192.0 + r0.y), (i.f_TEXCOORD1.x * 192.0 + r0.y), (i.f_TEXCOORD1.y * 192.0 + r0.y));
    r2.xyzw = float4((r1.z + -2.0), (r1.w + -2.0), (r1.z + -1.0), (r1.w + -2.0));
    r2.x = ((r2.x * 12.989800453186035) + (r2.y * 78.23300170898438));
    r2.y = ((r2.z * 12.989800453186035) + (r2.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r2.x, _s0, _c0);
        float _s1, _c1; sincos(r2.y, _s1, _c1);
        r2.xy = float2(_s0, _s1);
    }
    r2.xy = float2((r2.x * 43758.546875), (r2.y * 43758.546875));
    r2.xy = float2(frac(r2.x), frac(r2.y));
    r2.x = (r2.y * 2.0 + r2.x);
    r0.xzw = float3(0.0, -2.0, -1.0);
    r3.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + r0.x), (i.f_TEXCOORD1.y * 192.0 + r0.y), (i.f_TEXCOORD1.x * 192.0 + r0.y), (i.f_TEXCOORD1.y * 192.0 + r0.x));
    r4.xyzw = float4((r0.y + r3.x), (r0.z + r3.y), (r0.y + r3.x), (r0.w + r3.y));
    r5.xyzw = float4((r0.z + r3.z), (r0.y + r3.w), (r0.w + r3.z), (r0.y + r3.w));
    r0.w = ((r4.x * 12.989800453186035) + (r4.y * 78.23300170898438));
    r2.z = ((r4.z * 12.989800453186035) + (r4.w * 78.23300170898438));
    {
        float _s2, _c2; sincos(r2.z, _s2, _c2);
        r2.z = _s2;
    }
    r2.z = (r2.z * 43758.546875);
    {
        float _s3, _c3; sincos(r0.w, _s3, _c3);
        r0.w = _s3;
    }
    r0.w = (r0.w * 43758.546875);
    r0.w = frac(r0.w);
    r2.x = (r0.w + r2.x);
    r4.xyzw = float4((r1.z + -2.0), (r1.w + -1.0), (r1.z + -1.0), (r1.w + -1.0));
    r2.w = ((r4.x * 12.989800453186035) + (r4.y * 78.23300170898438));
    r4.x = ((r4.z * 12.989800453186035) + (r4.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r4.x, _s0, _c0);
        r4.x = _s0;
    }
    r4.x = (r4.x * 43758.546875);
    r4.x = frac(r4.x);
    {
        float _s3, _c3; sincos(r2.w, _s3, _c3);
        r2.w = _s3;
    }
    r2.w = (r2.w * 43758.546875);
    r2.zw = float2(frac(r2.z), frac(r2.w));
    r2.x = (r2.w * 2.0 + r2.x);
    r2.w = (r4.x * 2.0 + r2.w);
    r2.x = (r4.x * -12.0 + r2.x);
    r2.x = (r2.z * 2.0 + r2.x);
    r4.y = ((r5.x * 12.989800453186035) + (r5.y * 78.23300170898438));
    r4.z = ((r5.z * 12.989800453186035) + (r5.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r4.y, _s1, _c1);
        float _s2, _c2; sincos(r4.z, _s2, _c2);
        r4.yz = float2(_s1, _s2);
    }
    r4.yz = float2((r4.y * 43758.546875), (r4.z * 43758.546875));
    r4.yz = float2(frac(r4.y), frac(r4.z));
    r2.x = (r2.x + r4.y);
    r2.x = (r4.z * 2.0 + r2.x);
    r4.w = ((r1.z * 12.989800453186035) + (r1.w * 78.23300170898438));
    {
        float _s3, _c3; sincos(r4.w, _s3, _c3);
        r4.w = _s3;
    }
    r4.w = (r4.w * 43758.546875);
    r4.w = frac(r4.w);
    r2.y = (r0.w * 2.0 + r2.y);
    r5.xyzw = float4((r1.z + 1.0), (r1.w + -2.0), (r1.z + 1.0), (r1.w + -1.0));
    r5.x = ((r5.x * 12.989800453186035) + (r5.y * 78.23300170898438));
    r5.y = ((r5.z * 12.989800453186035) + (r5.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r5.x, _s0, _c0);
        float _s1, _c1; sincos(r5.y, _s1, _c1);
        r5.xy = float2(_s0, _s1);
    }
    r5.xy = float2((r5.x * 43758.546875), (r5.y * 43758.546875));
    r5.xy = float2(frac(r5.x), frac(r5.y));
    r2.y = (r2.y + r5.x);
    r0.w = (r5.x * 2.0 + r0.w);
    r2.y = (r4.x * 2.0 + r2.y);
    r4.x = (r2.z * 2.0 + r4.x);
    r4.x = (r5.y + r4.x);
    r4.x = (r4.z * 2.0 + r4.x);
    r4.x = (r4.w * -12.0 + r4.x);
    r2.y = (r2.z * -12.0 + r2.y);
    r2.y = (r5.y * 2.0 + r2.y);
    r2.xy = float2((r4.w + r2.x), (r4.z + r2.y));
    r2.y = (r4.w * 2.0 + r2.y);
    r0.xz = float2(1.0, 2.0);
    r6.xyzw = float4((r0.x + r3.z), (r0.y + r3.w), (r0.z + r3.z), (r0.y + r3.w));
    r3.xyzw = float4((r0.y + r3.x), (r0.x + r3.y), (r0.y + r3.x), (r0.z + r3.y));
    r0.x = ((r6.x * 12.989800453186035) + (r6.y * 78.23300170898438));
    r0.y = ((r6.z * 12.989800453186035) + (r6.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r0.x, _s0, _c0);
        float _s1, _c1; sincos(r0.y, _s1, _c1);
        r0.xy = float2(_s0, _s1);
    }
    r0.xy = float2((r0.x * 43758.546875), (r0.y * 43758.546875));
    r0.xy = float2(frac(r0.x), frac(r0.y));
    r0.z = (r0.x + r2.y);
    r0.z = (r0.z * 0.0833333358168602);
    r0.z = (r2.x * 0.0416666679084301 + r0.z);
    r6.xyzw = float4((r1.z + 2.0), (r1.w + -2.0), (r1.z + 2.0), (r1.w + -1.0));
    r2.x = ((r6.x * 12.989800453186035) + (r6.y * 78.23300170898438));
    r2.y = ((r6.z * 12.989800453186035) + (r6.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r2.x, _s0, _c0);
        float _s1, _c1; sincos(r2.y, _s1, _c1);
        r2.xy = float2(_s0, _s1);
    }
    r2.xy = float2((r2.x * 43758.546875), (r2.y * 43758.546875));
    r2.xy = float2(frac(r2.x), frac(r2.y));
    r0.w = (r0.w + r2.x);
    r0.w = (r2.z * 2.0 + r0.w);
    r2.x = (r5.y * 2.0 + r2.z);
    r0.w = (r5.y * -12.0 + r0.w);
    r0.w = (r2.y * 2.0 + r0.w);
    r2.xw = float2((r2.y + r2.x), (r2.z + r2.w));
    r2.x = (r4.w * 2.0 + r2.x);
    r2.x = (r0.x * -12.0 + r2.x);
    r2.x = (r0.y * 2.0 + r2.x);
    r0.w = (r4.w + r0.w);
    r0.w = (r0.x * 2.0 + r0.w);
    r0.w = (r0.y + r0.w);
    r0.z = (r0.w * 0.0416666679084301 + r0.z);
    r0.w = (r4.y * 2.0 + r2.w);
    r2.y = (r4.z * 2.0 + r4.y);
    r2.y = (r4.w + r2.y);
    r0.w = (r4.z * -12.0 + r0.w);
    r2.z = (r4.w * 2.0 + r4.z);
    r2.z = (r0.x + r2.z);
    r0.w = (r4.w * 2.0 + r0.w);
    r2.w = (r0.x * 2.0 + r4.w);
    r0.x = (r0.x * 2.0 + r4.x);
    r0.y = (r0.y + r2.w);
    r4.xyzw = float4((r1.z + -2.0), (r1.w + 1.0), (r1.z + -1.0), (r1.w + 1.0));
    r2.w = ((r4.x * 12.989800453186035) + (r4.y * 78.23300170898438));
    r4.x = ((r4.z * 12.989800453186035) + (r4.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r4.x, _s0, _c0);
        r4.x = _s0;
    }
    r4.x = (r4.x * 43758.546875);
    r4.x = frac(r4.x);
    {
        float _s3, _c3; sincos(r2.w, _s3, _c3);
        r2.w = _s3;
    }
    r2.w = (r2.w * 43758.546875);
    r2.w = frac(r2.w);
    r0.w = (r0.w + r2.w);
    r2.y = (r2.w * 2.0 + r2.y);
    r2.y = (r4.x * -12.0 + r2.y);
    r0.w = (r4.x * 2.0 + r0.w);
    r2.w = ((r3.x * 12.989800453186035) + (r3.y * 78.23300170898438));
    r3.x = ((r3.z * 12.989800453186035) + (r3.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r3.x, _s0, _c0);
        r3.x = _s0;
    }
    r3.x = (r3.x * 43758.546875);
    {
        float _s3, _c3; sincos(r2.w, _s3, _c3);
        r2.w = _s3;
    }
    r2.w = (r2.w * 43758.546875);
    r2.w = frac(r2.w);
    r0.w = (r0.w + r2.w);
    r0.z = (r0.w * 0.0833333358168602 + r0.z);
    r0.x = (r0.x + r4.x);
    r0.w = (r4.x * 2.0 + r2.z);
    r0.w = (r2.w * -12.0 + r0.w);
    r0.x = (r2.w * 2.0 + r0.x);
    r4.xyzw = float4((r1.z + 1.0), (r1.w + 1.0), (r1.z + 2.0), (r1.w + 1.0));
    r2.z = ((r4.x * 12.989800453186035) + (r4.y * 78.23300170898438));
    r3.y = ((r4.z * 12.989800453186035) + (r4.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r3.y, _s1, _c1);
        r3.y = _s1;
    }
    r3.y = (r3.y * 43758.546875);
    r3.xy = float2(frac(r3.x), frac(r3.y));
    {
        float _s2, _c2; sincos(r2.z, _s2, _c2);
        r2.z = _s2;
    }
    r2.z = (r2.z * 43758.546875);
    r2.z = frac(r2.z);
    r0.x = (r0.x + r2.z);
    r0.x = (r0.x * 0.1666666716337204 + r0.z);
    r0.z = (r2.w + r2.x);
    r0.z = (r2.z * 2.0 + r0.z);
    r0.z = (r3.y + r0.z);
    r0.x = (r0.z * 0.0833333358168602 + r0.x);
    r0.z = (r2.w * 2.0 + r2.y);
    r0.y = (r2.w * 2.0 + r0.y);
    r0.y = (r2.z * -12.0 + r0.y);
    r0.w = (r2.z * 2.0 + r0.w);
    r0.y = (r3.y * 2.0 + r0.y);
    r2.xyzw = float4((r1.z + -2.0), (r1.w + 2.0), (r1.z + -1.0), (r1.w + 2.0));
    r1.xyzw = float4((r1.x + 1.0), (r1.y + 2.0), (r1.z + 2.0), (r1.w + 2.0));
    r2.x = ((r2.x * 12.989800453186035) + (r2.y * 78.23300170898438));
    r2.y = ((r2.z * 12.989800453186035) + (r2.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r2.x, _s0, _c0);
        float _s1, _c1; sincos(r2.y, _s1, _c1);
        r2.xy = float2(_s0, _s1);
    }
    r2.xy = float2((r2.x * 43758.546875), (r2.y * 43758.546875));
    r2.xy = float2(frac(r2.x), frac(r2.y));
    r0.zw = float2((r0.z + r2.x), (r0.w + r2.y));
    r0.z = (r2.y * 2.0 + r0.z);
    r0.w = (r3.x * 2.0 + r0.w);
    r0.yz = float2((r3.x + r0.y), (r3.x + r0.z));
    r0.x = (r0.z * 0.0416666679084301 + r0.x);
    r0.z = ((r1.x * 12.989800453186035) + (r1.y * 78.23300170898438));
    r1.x = ((r1.z * 12.989800453186035) + (r1.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        r1.x = _s0;
    }
    r1.x = (r1.x * 43758.546875);
    r1.x = frac(r1.x);
    {
        float _s2, _c2; sincos(r0.z, _s2, _c2);
        r0.z = _s2;
    }
    r0.z = (r0.z * 43758.546875);
    r0.z = frac(r0.z);
    r0.w = (r0.z + r0.w);
    r0.y = (r0.z * 2.0 + r0.y);
    r0.y = (r1.x + r0.y);
    r0.x = (r0.w * 0.0833333358168602 + r0.x);
    r0.x = (r0.y * 0.0416666679084301 + r0.x);
    o0.xyz = float3((r0.x * 0.0625), (r0.x * 0.0625), (r0.x * 0.0625));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }

        Pass
        {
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
    float4 f_TEXCOORD1 : TEXCOORD1;
};
float4 _MainTex_ST;
float _Phase;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[4];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(_MainTex_ST.x, _MainTex_ST.y, _MainTex_ST.z, _MainTex_ST.w);
    float4 cb1[4];
    cb1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
    cb1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
    cb1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
    cb1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);
    float4 cb2[21];
    cb2[0] = float4(glstate_lightmodel_ambient.x, glstate_lightmodel_ambient.y, glstate_lightmodel_ambient.z, glstate_lightmodel_ambient.w);
    cb2[1] = float4(unity_AmbientSky.x, unity_AmbientSky.y, unity_AmbientSky.z, unity_AmbientSky.w);
    cb2[2] = float4(unity_AmbientEquator.x, unity_AmbientEquator.y, unity_AmbientEquator.z, unity_AmbientEquator.w);
    cb2[3] = float4(unity_AmbientGround.x, unity_AmbientGround.y, unity_AmbientGround.z, unity_AmbientGround.w);
    cb2[4] = float4(unity_IndirectSpecColor.x, unity_IndirectSpecColor.y, unity_IndirectSpecColor.z, unity_IndirectSpecColor.w);
    cb2[5] = float4(glstate_matrix_projection[0][0], glstate_matrix_projection[1][0], glstate_matrix_projection[2][0], glstate_matrix_projection[3][0]);
    cb2[6] = float4(glstate_matrix_projection[0][1], glstate_matrix_projection[1][1], glstate_matrix_projection[2][1], glstate_matrix_projection[3][1]);
    cb2[7] = float4(glstate_matrix_projection[0][2], glstate_matrix_projection[1][2], glstate_matrix_projection[2][2], glstate_matrix_projection[3][2]);
    cb2[8] = float4(glstate_matrix_projection[0][3], glstate_matrix_projection[1][3], glstate_matrix_projection[2][3], glstate_matrix_projection[3][3]);
    cb2[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
    cb2[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
    cb2[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
    cb2[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);
    cb2[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
    cb2[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
    cb2[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
    cb2[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);
    cb2[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
    cb2[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
    cb2[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
    cb2[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);
    r0.xyzw = float4((v.a0.y * cb1[1].x), (v.a0.y * cb1[1].y), (v.a0.y * cb1[1].z), (v.a0.y * cb1[1].w));
    r0.xyzw = float4((cb1[0].x * v.a0.x + r0.x), (cb1[0].y * v.a0.x + r0.y), (cb1[0].z * v.a0.x + r0.z), (cb1[0].w * v.a0.x + r0.w));
    r0.xyzw = float4((cb1[2].x * v.a0.z + r0.x), (cb1[2].y * v.a0.z + r0.y), (cb1[2].z * v.a0.z + r0.z), (cb1[2].w * v.a0.z + r0.w));
    r0.xyzw = float4((r0.x + cb1[3].x), (r0.y + cb1[3].y), (r0.z + cb1[3].z), (r0.w + cb1[3].w));
    r1.xyzw = float4((r0.y * cb2[18].x), (r0.y * cb2[18].y), (r0.y * cb2[18].z), (r0.y * cb2[18].w));
    r1.xyzw = float4((cb2[17].x * r0.x + r1.x), (cb2[17].y * r0.x + r1.y), (cb2[17].z * r0.x + r1.z), (cb2[17].w * r0.x + r1.w));
    r1.xyzw = float4((cb2[19].x * r0.z + r1.x), (cb2[19].y * r0.z + r1.y), (cb2[19].z * r0.z + r1.z), (cb2[19].w * r0.z + r1.w));
    o.f_SV_Position.xyzw = float4((cb2[20].x * r0.w + r1.x), (cb2[20].y * r0.w + r1.y), (cb2[20].z * r0.w + r1.z), (cb2[20].w * r0.w + r1.w));
    o.f_TEXCOORD1.zw = float2((v.a1.x * cb0[3].x + cb0[3].z), (v.a1.y * cb0[3].y + cb0[3].w));
    o.f_TEXCOORD1.xy = float2(v.a1.x, v.a1.y);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    float4 r5 = 0.0;
    float4 r6 = 0.0;
    float4 r7 = 0.0;
    float4 r8 = 0.0;
    float4 r9 = 0.0;
    float4 r10 = 0.0;
    float4 r11 = 0.0;
    float4 r12 = 0.0;
    float4 r13 = 0.0;
    float4 r14 = 0.0;
    float4 r15 = 0.0;
    float4 r16 = 0.0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_Phase, 0.0, 0.0, 0.0);
    r0.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + -2.0), (i.f_TEXCOORD1.y * 192.0 + -2.0), (i.f_TEXCOORD1.x * 192.0 + -1.0), (i.f_TEXCOORD1.y * 192.0 + -1.0));
    r1.x = frac(cb0[4].x);
    r2.xyzw = float4((r1.x * 0.12999999523162842 + r0.x), (r1.x * 0.12999999523162842 + r0.y), (r1.x * 0.12999999523162842 + r0.z), (r1.x * 0.12999999523162842 + r0.w));
    r1.y = ((r2.x * 12.989800453186035) + (r2.y * 78.23300170898438));
    r1.z = ((r2.z * 12.989800453186035) + (r2.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r1.y, _s1, _c1);
        float _s2, _c2; sincos(r1.z, _s2, _c2);
        r1.yz = float2(_s1, _s2);
    }
    r1.yz = float2((r1.y * 43758.546875), (r1.z * 43758.546875));
    r2.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + -1.0), (i.f_TEXCOORD1.y * 192.0 + -2.0), (i.f_TEXCOORD1.x * 192.0 + 0.0), (i.f_TEXCOORD1.y * 192.0 + -2.0));
    r3.xyzw = float4((r1.x * 0.12999999523162842 + r2.x), (r1.x * 0.12999999523162842 + r2.y), (r1.x * 0.12999999523162842 + r2.z), (r1.x * 0.12999999523162842 + r2.w));
    r1.w = ((r3.x * 12.989800453186035) + (r3.y * 78.23300170898438));
    r3.x = ((r3.z * 12.989800453186035) + (r3.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r3.x, _s0, _c0);
        r3.x = _s0;
    }
    r3.x = (r3.x * 43758.546875);
    r3.x = frac(r3.x);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.yzw = float3(frac(r1.y), frac(r1.z), frac(r1.w));
    r1.y = (r1.w * 2.0 + r1.y);
    r1.w = (r3.x * 2.0 + r1.w);
    r1.y = (r3.x + r1.y);
    r4.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + -2.0), (i.f_TEXCOORD1.y * 192.0 + -1.0), (i.f_TEXCOORD1.x * 192.0 + 0.0), (i.f_TEXCOORD1.y * 192.0 + -1.0));
    r5.xyzw = float4((r1.x * 0.12999999523162842 + r4.x), (r1.x * 0.12999999523162842 + r4.y), (r1.x * 0.12999999523162842 + r4.z), (r1.x * 0.12999999523162842 + r4.w));
    r3.y = ((r5.x * 12.989800453186035) + (r5.y * 78.23300170898438));
    r3.z = ((r5.z * 12.989800453186035) + (r5.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r3.y, _s1, _c1);
        float _s2, _c2; sincos(r3.z, _s2, _c2);
        r3.yz = float2(_s1, _s2);
    }
    r3.yz = float2((r3.y * 43758.546875), (r3.z * 43758.546875));
    r3.yz = float2(frac(r3.y), frac(r3.z));
    r1.y = (r3.y * 2.0 + r1.y);
    r3.y = (r1.z * 2.0 + r3.y);
    r3.y = (r3.z + r3.y);
    r1.y = (r1.z * -12.0 + r1.y);
    r1.y = (r3.z * 2.0 + r1.y);
    r5.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + -2.0), (i.f_TEXCOORD1.y * 192.0 + 0.0), (i.f_TEXCOORD1.x * 192.0 + -1.0), (i.f_TEXCOORD1.y * 192.0 + 0.0));
    r6.xyzw = float4((r1.x * 0.12999999523162842 + r5.x), (r1.x * 0.12999999523162842 + r5.y), (r1.x * 0.12999999523162842 + r5.z), (r1.x * 0.12999999523162842 + r5.w));
    r3.w = ((r6.x * 12.989800453186035) + (r6.y * 78.23300170898438));
    r6.x = ((r6.z * 12.989800453186035) + (r6.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r6.x, _s0, _c0);
        r6.x = _s0;
    }
    r6.x = (r6.x * 43758.546875);
    r6.x = frac(r6.x);
    {
        float _s3, _c3; sincos(r3.w, _s3, _c3);
        r3.w = _s3;
    }
    r3.w = (r3.w * 43758.546875);
    r3.w = frac(r3.w);
    r1.y = (r1.y + r3.w);
    r1.y = (r6.x * 2.0 + r1.y);
    r6.yzw = float3((r1.x * 0.07000000029802322), (r1.x * 0.10999999940395355), (r1.x * 0.12999999523162842));
    r7.xy = float2((i.f_TEXCOORD1.x * 192.0 + r6.w), (i.f_TEXCOORD1.y * 192.0 + r6.w));
    r8.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + r6.y), (i.f_TEXCOORD1.y * 192.0 + r6.y), (i.f_TEXCOORD1.x * 192.0 + r6.z), (i.f_TEXCOORD1.y * 192.0 + r6.z));
    r6.y = ((r7.x * 12.989800453186035) + (r7.y * 78.23300170898438));
    {
        float _s1, _c1; sincos(r6.y, _s1, _c1);
        r6.y = _s1;
    }
    r6.y = (r6.y * 43758.546875);
    r6.y = frac(r6.y);
    r7.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + 1.0), (i.f_TEXCOORD1.y * 192.0 + -2.0), (i.f_TEXCOORD1.x * 192.0 + 1.0), (i.f_TEXCOORD1.y * 192.0 + -1.0));
    r9.xyzw = float4((r1.x * 0.12999999523162842 + r7.x), (r1.x * 0.12999999523162842 + r7.y), (r1.x * 0.12999999523162842 + r7.z), (r1.x * 0.12999999523162842 + r7.w));
    r6.z = ((r9.x * 12.989800453186035) + (r9.y * 78.23300170898438));
    r6.w = ((r9.z * 12.989800453186035) + (r9.w * 78.23300170898438));
    {
        float _s2, _c2; sincos(r6.z, _s2, _c2);
        float _s3, _c3; sincos(r6.w, _s3, _c3);
        r6.zw = float2(_s2, _s3);
    }
    r6.zw = float2((r6.z * 43758.546875), (r6.w * 43758.546875));
    r6.zw = float2(frac(r6.z), frac(r6.w));
    r1.yw = float2((r1.y + r6.y), (r1.w + r6.z));
    r3.x = (r6.z * 2.0 + r3.x);
    r1.w = (r1.z * 2.0 + r1.w);
    r1.z = (r3.z * 2.0 + r1.z);
    r1.z = (r6.w + r1.z);
    r1.z = (r6.x * 2.0 + r1.z);
    r1.z = (r6.y * -12.0 + r1.z);
    r1.w = (r3.z * -12.0 + r1.w);
    r1.w = (r6.w * 2.0 + r1.w);
    r1.w = (r6.x + r1.w);
    r1.w = (r6.y * 2.0 + r1.w);
    r9.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + 1.0), (i.f_TEXCOORD1.y * 192.0 + 0.0), (i.f_TEXCOORD1.x * 192.0 + 2.0), (i.f_TEXCOORD1.y * 192.0 + -2.0));
    r10.xyzw = float4((r1.x * 0.12999999523162842 + r9.x), (r1.x * 0.12999999523162842 + r9.y), (r1.x * 0.12999999523162842 + r9.z), (r1.x * 0.12999999523162842 + r9.w));
    r6.z = ((r10.x * 12.989800453186035) + (r10.y * 78.23300170898438));
    r10.x = ((r10.z * 12.989800453186035) + (r10.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r10.x, _s0, _c0);
        r10.x = _s0;
    }
    r10.x = (r10.x * 43758.546875);
    r10.x = frac(r10.x);
    r3.x = (r3.x + r10.x);
    r3.x = (r3.z * 2.0 + r3.x);
    r3.z = (r6.w * 2.0 + r3.z);
    r3.x = (r6.w * -12.0 + r3.x);
    {
        float _s2, _c2; sincos(r6.z, _s2, _c2);
        r6.z = _s2;
    }
    r6.z = (r6.z * 43758.546875);
    r6.z = frac(r6.z);
    r1.w = (r1.w + r6.z);
    r1.w = (r1.w * 0.0833333358168602);
    r1.y = (r1.y * 0.0416666679084301 + r1.w);
    r10.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + 2.0), (i.f_TEXCOORD1.y * 192.0 + -1.0), (i.f_TEXCOORD1.x * 192.0 + 2.0), (i.f_TEXCOORD1.y * 192.0 + 0.0));
    r11.xyzw = float4((r1.x * 0.12999999523162842 + r10.x), (r1.x * 0.12999999523162842 + r10.y), (r1.x * 0.12999999523162842 + r10.z), (r1.x * 0.12999999523162842 + r10.w));
    r1.w = ((r11.x * 12.989800453186035) + (r11.y * 78.23300170898438));
    r6.w = ((r11.z * 12.989800453186035) + (r11.w * 78.23300170898438));
    {
        float _s3, _c3; sincos(r6.w, _s3, _c3);
        r6.w = _s3;
    }
    r6.w = (r6.w * 43758.546875);
    r6.w = frac(r6.w);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.w = frac(r1.w);
    r3.x = (r1.w * 2.0 + r3.x);
    r1.w = (r1.w + r3.z);
    r1.w = (r6.y * 2.0 + r1.w);
    r1.w = (r6.z * -12.0 + r1.w);
    r1.w = (r6.w * 2.0 + r1.w);
    r3.x = (r6.y + r3.x);
    r3.x = (r6.z * 2.0 + r3.x);
    r3.x = (r6.w + r3.x);
    r1.y = (r3.x * 0.0416666679084301 + r1.y);
    r3.x = (r3.w * 2.0 + r3.y);
    r3.y = (r6.x * 2.0 + r3.w);
    r3.x = (r6.x * -12.0 + r3.x);
    r3.z = (r6.y * 2.0 + r6.x);
    r3.x = (r6.y * 2.0 + r3.x);
    r3.w = (r6.z * 2.0 + r6.y);
    r1.z = (r6.z * 2.0 + r1.z);
    r3.yzw = float3((r6.y + r3.y), (r6.z + r3.z), (r6.w + r3.w));
    r6.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + -2.0), (i.f_TEXCOORD1.y * 192.0 + 1.0), (i.f_TEXCOORD1.x * 192.0 + -1.0), (i.f_TEXCOORD1.y * 192.0 + 1.0));
    r11.xyzw = float4((r1.x * 0.12999999523162842 + r6.x), (r1.x * 0.12999999523162842 + r6.y), (r1.x * 0.12999999523162842 + r6.z), (r1.x * 0.12999999523162842 + r6.w));
    r11.x = ((r11.x * 12.989800453186035) + (r11.y * 78.23300170898438));
    r11.y = ((r11.z * 12.989800453186035) + (r11.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r11.x, _s0, _c0);
        float _s1, _c1; sincos(r11.y, _s1, _c1);
        r11.xy = float2(_s0, _s1);
    }
    r11.xy = float2((r11.x * 43758.546875), (r11.y * 43758.546875));
    r11.xy = float2(frac(r11.x), frac(r11.y));
    r3.x = (r3.x + r11.x);
    r3.y = (r11.x * 2.0 + r3.y);
    r3.y = (r11.y * -12.0 + r3.y);
    r3.x = (r11.y * 2.0 + r3.x);
    r12.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + 0.0), (i.f_TEXCOORD1.y * 192.0 + 1.0), (i.f_TEXCOORD1.x * 192.0 + 1.0), (i.f_TEXCOORD1.y * 192.0 + 1.0));
    r13.xyzw = float4((r1.x * 0.12999999523162842 + r12.x), (r1.x * 0.12999999523162842 + r12.y), (r1.x * 0.12999999523162842 + r12.z), (r1.x * 0.12999999523162842 + r12.w));
    r11.x = ((r13.x * 12.989800453186035) + (r13.y * 78.23300170898438));
    r11.z = ((r13.z * 12.989800453186035) + (r13.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r11.x, _s0, _c0);
        float _s2, _c2; sincos(r11.z, _s2, _c2);
        r11.xz = float2(_s0, _s2);
    }
    r11.xz = float2((r11.x * 43758.546875), (r11.z * 43758.546875));
    r11.xz = float2(frac(r11.x), frac(r11.z));
    r3.x = (r3.x + r11.x);
    r1.y = (r3.x * 0.0833333358168602 + r1.y);
    r1.z = (r1.z + r11.y);
    r3.x = (r11.y * 2.0 + r3.z);
    r3.x = (r11.x * -12.0 + r3.x);
    r3.x = (r11.z * 2.0 + r3.x);
    r1.z = (r11.x * 2.0 + r1.z);
    r1.z = (r11.z + r1.z);
    r1.y = (r1.z * 0.1666666716337204 + r1.y);
    r1.z = (r1.w + r11.x);
    r1.z = (r11.z * 2.0 + r1.z);
    r13.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + 2.0), (i.f_TEXCOORD1.y * 192.0 + 1.0), (i.f_TEXCOORD1.x * 192.0 + -2.0), (i.f_TEXCOORD1.y * 192.0 + 2.0));
    r14.xyzw = float4((r1.x * 0.12999999523162842 + r13.x), (r1.x * 0.12999999523162842 + r13.y), (r1.x * 0.12999999523162842 + r13.z), (r1.x * 0.12999999523162842 + r13.w));
    r1.w = ((r14.x * 12.989800453186035) + (r14.y * 78.23300170898438));
    r3.z = ((r14.z * 12.989800453186035) + (r14.w * 78.23300170898438));
    {
        float _s2, _c2; sincos(r3.z, _s2, _c2);
        r3.z = _s2;
    }
    r3.z = (r3.z * 43758.546875);
    r3.z = frac(r3.z);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.w = frac(r1.w);
    r1.z = (r1.w + r1.z);
    r1.y = (r1.z * 0.0833333358168602 + r1.y);
    r1.z = (r11.x * 2.0 + r3.y);
    r3.y = (r11.x * 2.0 + r3.w);
    r3.y = (r11.z * -12.0 + r3.y);
    r1.w = (r1.w * 2.0 + r3.y);
    r1.z = (r3.z + r1.z);
    r11.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + -1.0), (i.f_TEXCOORD1.y * 192.0 + 2.0), (i.f_TEXCOORD1.x * 192.0 + 0.0), (i.f_TEXCOORD1.y * 192.0 + 2.0));
    r14.xyzw = float4((r1.x * 0.12999999523162842 + r11.x), (r1.x * 0.12999999523162842 + r11.y), (r1.x * 0.12999999523162842 + r11.z), (r1.x * 0.12999999523162842 + r11.w));
    r3.y = ((r14.x * 12.989800453186035) + (r14.y * 78.23300170898438));
    r3.z = ((r14.z * 12.989800453186035) + (r14.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r3.y, _s1, _c1);
        float _s2, _c2; sincos(r3.z, _s2, _c2);
        r3.yz = float2(_s1, _s2);
    }
    r3.yz = float2((r3.y * 43758.546875), (r3.z * 43758.546875));
    r3.yz = float2(frac(r3.y), frac(r3.z));
    r1.z = (r3.y * 2.0 + r1.z);
    r3.x = (r3.y + r3.x);
    r3.x = (r3.z * 2.0 + r3.x);
    r1.zw = float2((r1.z + r3.z), (r1.w + r3.z));
    r1.y = (r1.z * 0.0416666679084301 + r1.y);
    r14.xyzw = float4((i.f_TEXCOORD1.x * 192.0 + 1.0), (i.f_TEXCOORD1.y * 192.0 + 2.0), (i.f_TEXCOORD1.x * 192.0 + 2.0), (i.f_TEXCOORD1.y * 192.0 + 2.0));
    r15.xyzw = float4((r1.x * 0.12999999523162842 + r14.x), (r1.x * 0.12999999523162842 + r14.y), (r1.x * 0.12999999523162842 + r14.z), (r1.x * 0.12999999523162842 + r14.w));
    r1.z = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r3.y = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r3.y, _s1, _c1);
        r3.y = _s1;
    }
    r3.y = (r3.y * 43758.546875);
    r3.y = frac(r3.y);
    {
        float _s2, _c2; sincos(r1.z, _s2, _c2);
        r1.z = _s2;
    }
    r1.z = (r1.z * 43758.546875);
    r1.z = frac(r1.z);
    r3.x = (r1.z + r3.x);
    r1.z = (r1.z * 2.0 + r1.w);
    r1.z = (r3.y + r1.z);
    r1.y = (r3.x * 0.0833333358168602 + r1.y);
    r1.y = (r1.z * 0.0416666679084301 + r1.y);
    o0.z = (r1.y * 0.0625);
    r3.xyzw = float4((r1.x * 0.07000000029802322 + r0.x), (r1.x * 0.07000000029802322 + r0.y), (r1.x * 0.07000000029802322 + r0.z), (r1.x * 0.07000000029802322 + r0.w));
    r0.xyzw = float4((r1.x * 0.10999999940395355 + r0.x), (r1.x * 0.10999999940395355 + r0.y), (r1.x * 0.10999999940395355 + r0.z), (r1.x * 0.10999999940395355 + r0.w));
    r1.y = ((r3.x * 12.989800453186035) + (r3.y * 78.23300170898438));
    r1.z = ((r3.z * 12.989800453186035) + (r3.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r1.y, _s1, _c1);
        float _s2, _c2; sincos(r1.z, _s2, _c2);
        r1.yz = float2(_s1, _s2);
    }
    r1.yz = float2((r1.y * 43758.546875), (r1.z * 43758.546875));
    r3.xyzw = float4((r1.x * 0.07000000029802322 + r2.x), (r1.x * 0.07000000029802322 + r2.y), (r1.x * 0.07000000029802322 + r2.z), (r1.x * 0.07000000029802322 + r2.w));
    r2.xyzw = float4((r1.x * 0.10999999940395355 + r2.x), (r1.x * 0.10999999940395355 + r2.y), (r1.x * 0.10999999940395355 + r2.z), (r1.x * 0.10999999940395355 + r2.w));
    r1.w = ((r3.x * 12.989800453186035) + (r3.y * 78.23300170898438));
    r3.x = ((r3.z * 12.989800453186035) + (r3.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r3.x, _s0, _c0);
        r3.x = _s0;
    }
    r3.x = (r3.x * 43758.546875);
    r3.x = frac(r3.x);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.yzw = float3(frac(r1.y), frac(r1.z), frac(r1.w));
    r1.y = (r1.w * 2.0 + r1.y);
    r1.w = (r3.x * 2.0 + r1.w);
    r1.y = (r3.x + r1.y);
    r15.xyzw = float4((r1.x * 0.07000000029802322 + r4.x), (r1.x * 0.07000000029802322 + r4.y), (r1.x * 0.07000000029802322 + r4.z), (r1.x * 0.07000000029802322 + r4.w));
    r4.xyzw = float4((r1.x * 0.10999999940395355 + r4.x), (r1.x * 0.10999999940395355 + r4.y), (r1.x * 0.10999999940395355 + r4.z), (r1.x * 0.10999999940395355 + r4.w));
    r3.y = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r3.z = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r3.y, _s1, _c1);
        float _s2, _c2; sincos(r3.z, _s2, _c2);
        r3.yz = float2(_s1, _s2);
    }
    r3.yz = float2((r3.y * 43758.546875), (r3.z * 43758.546875));
    r3.yz = float2(frac(r3.y), frac(r3.z));
    r1.y = (r3.y * 2.0 + r1.y);
    r3.y = (r1.z * 2.0 + r3.y);
    r3.y = (r3.z + r3.y);
    r1.y = (r1.z * -12.0 + r1.y);
    r1.y = (r3.z * 2.0 + r1.y);
    r15.xyzw = float4((r1.x * 0.07000000029802322 + r5.x), (r1.x * 0.07000000029802322 + r5.y), (r1.x * 0.07000000029802322 + r5.z), (r1.x * 0.07000000029802322 + r5.w));
    r5.xyzw = float4((r1.x * 0.10999999940395355 + r5.x), (r1.x * 0.10999999940395355 + r5.y), (r1.x * 0.10999999940395355 + r5.z), (r1.x * 0.10999999940395355 + r5.w));
    r3.w = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r15.x = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r15.x, _s0, _c0);
        r15.x = _s0;
    }
    r15.x = (r15.x * 43758.546875);
    r15.x = frac(r15.x);
    {
        float _s3, _c3; sincos(r3.w, _s3, _c3);
        r3.w = _s3;
    }
    r3.w = (r3.w * 43758.546875);
    r3.w = frac(r3.w);
    r1.y = (r1.y + r3.w);
    r1.y = (r15.x * 2.0 + r1.y);
    r8.x = ((r8.x * 12.989800453186035) + (r8.y * 78.23300170898438));
    r8.y = ((r8.z * 12.989800453186035) + (r8.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r8.x, _s0, _c0);
        float _s1, _c1; sincos(r8.y, _s1, _c1);
        r8.xy = float2(_s0, _s1);
    }
    r8.xy = float2((r8.x * 43758.546875), (r8.y * 43758.546875));
    r8.xy = float2(frac(r8.x), frac(r8.y));
    r16.xyzw = float4((r1.x * 0.07000000029802322 + r7.x), (r1.x * 0.07000000029802322 + r7.y), (r1.x * 0.07000000029802322 + r7.z), (r1.x * 0.07000000029802322 + r7.w));
    r7.xyzw = float4((r1.x * 0.10999999940395355 + r7.x), (r1.x * 0.10999999940395355 + r7.y), (r1.x * 0.10999999940395355 + r7.z), (r1.x * 0.10999999940395355 + r7.w));
    r8.z = ((r16.x * 12.989800453186035) + (r16.y * 78.23300170898438));
    r8.w = ((r16.z * 12.989800453186035) + (r16.w * 78.23300170898438));
    {
        float _s2, _c2; sincos(r8.z, _s2, _c2);
        float _s3, _c3; sincos(r8.w, _s3, _c3);
        r8.zw = float2(_s2, _s3);
    }
    r8.zw = float2((r8.z * 43758.546875), (r8.w * 43758.546875));
    r8.zw = float2(frac(r8.z), frac(r8.w));
    r1.yw = float2((r1.y + r8.x), (r1.w + r8.z));
    r3.x = (r8.z * 2.0 + r3.x);
    r1.w = (r1.z * 2.0 + r1.w);
    r1.z = (r3.z * 2.0 + r1.z);
    r1.z = (r8.w + r1.z);
    r1.z = (r15.x * 2.0 + r1.z);
    r1.z = (r8.x * -12.0 + r1.z);
    r1.w = (r3.z * -12.0 + r1.w);
    r1.w = (r8.w * 2.0 + r1.w);
    r1.w = (r15.x + r1.w);
    r1.w = (r8.x * 2.0 + r1.w);
    r16.xyzw = float4((r1.x * 0.07000000029802322 + r9.x), (r1.x * 0.07000000029802322 + r9.y), (r1.x * 0.07000000029802322 + r9.z), (r1.x * 0.07000000029802322 + r9.w));
    r9.xyzw = float4((r1.x * 0.10999999940395355 + r9.x), (r1.x * 0.10999999940395355 + r9.y), (r1.x * 0.10999999940395355 + r9.z), (r1.x * 0.10999999940395355 + r9.w));
    r8.z = ((r16.x * 12.989800453186035) + (r16.y * 78.23300170898438));
    r15.y = ((r16.z * 12.989800453186035) + (r16.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r15.y, _s1, _c1);
        r15.y = _s1;
    }
    r15.y = (r15.y * 43758.546875);
    r15.y = frac(r15.y);
    r3.x = (r3.x + r15.y);
    r3.x = (r3.z * 2.0 + r3.x);
    r3.z = (r8.w * 2.0 + r3.z);
    r3.x = (r8.w * -12.0 + r3.x);
    {
        float _s2, _c2; sincos(r8.z, _s2, _c2);
        r8.z = _s2;
    }
    r8.z = (r8.z * 43758.546875);
    r8.z = frac(r8.z);
    r1.w = (r1.w + r8.z);
    r1.w = (r1.w * 0.0833333358168602);
    r1.y = (r1.y * 0.0416666679084301 + r1.w);
    r16.xyzw = float4((r1.x * 0.07000000029802322 + r10.x), (r1.x * 0.07000000029802322 + r10.y), (r1.x * 0.07000000029802322 + r10.z), (r1.x * 0.07000000029802322 + r10.w));
    r10.xyzw = float4((r1.x * 0.10999999940395355 + r10.x), (r1.x * 0.10999999940395355 + r10.y), (r1.x * 0.10999999940395355 + r10.z), (r1.x * 0.10999999940395355 + r10.w));
    r1.w = ((r16.x * 12.989800453186035) + (r16.y * 78.23300170898438));
    r8.w = ((r16.z * 12.989800453186035) + (r16.w * 78.23300170898438));
    {
        float _s3, _c3; sincos(r8.w, _s3, _c3);
        r8.w = _s3;
    }
    r8.w = (r8.w * 43758.546875);
    r8.w = frac(r8.w);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.w = frac(r1.w);
    r3.x = (r1.w * 2.0 + r3.x);
    r1.w = (r1.w + r3.z);
    r1.w = (r8.x * 2.0 + r1.w);
    r1.w = (r8.z * -12.0 + r1.w);
    r1.w = (r8.w * 2.0 + r1.w);
    r3.x = (r8.x + r3.x);
    r3.x = (r8.z * 2.0 + r3.x);
    r3.x = (r8.w + r3.x);
    r1.y = (r3.x * 0.0416666679084301 + r1.y);
    r3.x = (r3.w * 2.0 + r3.y);
    r3.y = (r15.x * 2.0 + r3.w);
    r3.x = (r15.x * -12.0 + r3.x);
    r3.z = (r8.x * 2.0 + r15.x);
    r3.x = (r8.x * 2.0 + r3.x);
    r3.w = (r8.z * 2.0 + r8.x);
    r1.z = (r8.z * 2.0 + r1.z);
    r3.yzw = float3((r8.x + r3.y), (r8.z + r3.z), (r8.w + r3.w));
    r15.xyzw = float4((r1.x * 0.07000000029802322 + r6.x), (r1.x * 0.07000000029802322 + r6.y), (r1.x * 0.07000000029802322 + r6.z), (r1.x * 0.07000000029802322 + r6.w));
    r6.xyzw = float4((r1.x * 0.10999999940395355 + r6.x), (r1.x * 0.10999999940395355 + r6.y), (r1.x * 0.10999999940395355 + r6.z), (r1.x * 0.10999999940395355 + r6.w));
    r8.x = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r8.z = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r8.x, _s0, _c0);
        float _s2, _c2; sincos(r8.z, _s2, _c2);
        r8.xz = float2(_s0, _s2);
    }
    r8.xz = float2((r8.x * 43758.546875), (r8.z * 43758.546875));
    r8.xz = float2(frac(r8.x), frac(r8.z));
    r3.x = (r3.x + r8.x);
    r3.y = (r8.x * 2.0 + r3.y);
    r3.y = (r8.z * -12.0 + r3.y);
    r3.x = (r8.z * 2.0 + r3.x);
    r15.xyzw = float4((r1.x * 0.07000000029802322 + r12.x), (r1.x * 0.07000000029802322 + r12.y), (r1.x * 0.07000000029802322 + r12.z), (r1.x * 0.07000000029802322 + r12.w));
    r12.xyzw = float4((r1.x * 0.10999999940395355 + r12.x), (r1.x * 0.10999999940395355 + r12.y), (r1.x * 0.10999999940395355 + r12.z), (r1.x * 0.10999999940395355 + r12.w));
    r8.x = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r8.w = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r8.x, _s0, _c0);
        float _s3, _c3; sincos(r8.w, _s3, _c3);
        r8.xw = float2(_s0, _s3);
    }
    r8.xw = float2((r8.x * 43758.546875), (r8.w * 43758.546875));
    r8.xw = float2(frac(r8.x), frac(r8.w));
    r3.x = (r3.x + r8.x);
    r1.y = (r3.x * 0.0833333358168602 + r1.y);
    r1.z = (r1.z + r8.z);
    r3.x = (r8.z * 2.0 + r3.z);
    r3.x = (r8.x * -12.0 + r3.x);
    r3.x = (r8.w * 2.0 + r3.x);
    r1.z = (r8.x * 2.0 + r1.z);
    r1.z = (r8.w + r1.z);
    r1.y = (r1.z * 0.1666666716337204 + r1.y);
    r1.z = (r1.w + r8.x);
    r1.z = (r8.w * 2.0 + r1.z);
    r15.xyzw = float4((r1.x * 0.07000000029802322 + r13.x), (r1.x * 0.07000000029802322 + r13.y), (r1.x * 0.07000000029802322 + r13.z), (r1.x * 0.07000000029802322 + r13.w));
    r13.xyzw = float4((r1.x * 0.10999999940395355 + r13.x), (r1.x * 0.10999999940395355 + r13.y), (r1.x * 0.10999999940395355 + r13.z), (r1.x * 0.10999999940395355 + r13.w));
    r1.w = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r3.z = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s2, _c2; sincos(r3.z, _s2, _c2);
        r3.z = _s2;
    }
    r3.z = (r3.z * 43758.546875);
    r3.z = frac(r3.z);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.w = frac(r1.w);
    r1.z = (r1.w + r1.z);
    r1.y = (r1.z * 0.0833333358168602 + r1.y);
    r1.z = (r8.x * 2.0 + r3.y);
    r3.y = (r8.x * 2.0 + r3.w);
    r3.y = (r8.w * -12.0 + r3.y);
    r1.w = (r1.w * 2.0 + r3.y);
    r1.z = (r3.z + r1.z);
    r15.xyzw = float4((r1.x * 0.07000000029802322 + r11.x), (r1.x * 0.07000000029802322 + r11.y), (r1.x * 0.07000000029802322 + r11.z), (r1.x * 0.07000000029802322 + r11.w));
    r11.xyzw = float4((r1.x * 0.10999999940395355 + r11.x), (r1.x * 0.10999999940395355 + r11.y), (r1.x * 0.10999999940395355 + r11.z), (r1.x * 0.10999999940395355 + r11.w));
    r3.y = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r3.z = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r3.y, _s1, _c1);
        float _s2, _c2; sincos(r3.z, _s2, _c2);
        r3.yz = float2(_s1, _s2);
    }
    r3.yz = float2((r3.y * 43758.546875), (r3.z * 43758.546875));
    r3.yz = float2(frac(r3.y), frac(r3.z));
    r1.z = (r3.y * 2.0 + r1.z);
    r3.x = (r3.y + r3.x);
    r3.x = (r3.z * 2.0 + r3.x);
    r1.zw = float2((r1.z + r3.z), (r1.w + r3.z));
    r1.y = (r1.z * 0.0416666679084301 + r1.y);
    r15.xyzw = float4((r1.x * 0.07000000029802322 + r14.x), (r1.x * 0.07000000029802322 + r14.y), (r1.x * 0.07000000029802322 + r14.z), (r1.x * 0.07000000029802322 + r14.w));
    r14.xyzw = float4((r1.x * 0.10999999940395355 + r14.x), (r1.x * 0.10999999940395355 + r14.y), (r1.x * 0.10999999940395355 + r14.z), (r1.x * 0.10999999940395355 + r14.w));
    r1.x = ((r15.x * 12.989800453186035) + (r15.y * 78.23300170898438));
    r1.z = ((r15.z * 12.989800453186035) + (r15.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        float _s2, _c2; sincos(r1.z, _s2, _c2);
        r1.xz = float2(_s0, _s2);
    }
    r1.xz = float2((r1.x * 43758.546875), (r1.z * 43758.546875));
    r1.xz = float2(frac(r1.x), frac(r1.z));
    r3.x = (r1.x + r3.x);
    r1.x = (r1.x * 2.0 + r1.w);
    r1.x = (r1.z + r1.x);
    r1.y = (r3.x * 0.0833333358168602 + r1.y);
    r1.x = (r1.x * 0.0416666679084301 + r1.y);
    o0.x = (r1.x * 0.0625);
    r0.x = ((r0.x * 12.989800453186035) + (r0.y * 78.23300170898438));
    r0.y = ((r0.z * 12.989800453186035) + (r0.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r0.x, _s0, _c0);
        float _s1, _c1; sincos(r0.y, _s1, _c1);
        r0.xy = float2(_s0, _s1);
    }
    r0.xy = float2((r0.x * 43758.546875), (r0.y * 43758.546875));
    r0.z = ((r2.x * 12.989800453186035) + (r2.y * 78.23300170898438));
    r0.w = ((r2.z * 12.989800453186035) + (r2.w * 78.23300170898438));
    {
        float _s2, _c2; sincos(r0.z, _s2, _c2);
        float _s3, _c3; sincos(r0.w, _s3, _c3);
        r0.zw = float2(_s2, _s3);
    }
    r0.zw = float2((r0.z * 43758.546875), (r0.w * 43758.546875));
    r0.xyzw = float4(frac(r0.x), frac(r0.y), frac(r0.z), frac(r0.w));
    r0.x = (r0.z * 2.0 + r0.x);
    r0.z = (r0.w * 2.0 + r0.z);
    r0.x = (r0.w + r0.x);
    r1.x = ((r4.x * 12.989800453186035) + (r4.y * 78.23300170898438));
    r1.y = ((r4.z * 12.989800453186035) + (r4.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        float _s1, _c1; sincos(r1.y, _s1, _c1);
        r1.xy = float2(_s0, _s1);
    }
    r1.xy = float2((r1.x * 43758.546875), (r1.y * 43758.546875));
    r1.xy = float2(frac(r1.x), frac(r1.y));
    r0.x = (r1.x * 2.0 + r0.x);
    r1.x = (r0.y * 2.0 + r1.x);
    r1.x = (r1.y + r1.x);
    r0.x = (r0.y * -12.0 + r0.x);
    r0.x = (r1.y * 2.0 + r0.x);
    r1.z = ((r5.x * 12.989800453186035) + (r5.y * 78.23300170898438));
    r1.w = ((r5.z * 12.989800453186035) + (r5.w * 78.23300170898438));
    {
        float _s2, _c2; sincos(r1.z, _s2, _c2);
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.zw = float2(_s2, _s3);
    }
    r1.zw = float2((r1.z * 43758.546875), (r1.w * 43758.546875));
    r1.zw = float2(frac(r1.z), frac(r1.w));
    r0.x = (r0.x + r1.z);
    r0.x = (r1.w * 2.0 + r0.x);
    r0.x = (r8.y + r0.x);
    r2.x = ((r7.x * 12.989800453186035) + (r7.y * 78.23300170898438));
    r2.y = ((r7.z * 12.989800453186035) + (r7.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r2.x, _s0, _c0);
        float _s1, _c1; sincos(r2.y, _s1, _c1);
        r2.xy = float2(_s0, _s1);
    }
    r2.xy = float2((r2.x * 43758.546875), (r2.y * 43758.546875));
    r2.xy = float2(frac(r2.x), frac(r2.y));
    r0.z = (r0.z + r2.x);
    r0.w = (r2.x * 2.0 + r0.w);
    r0.z = (r0.y * 2.0 + r0.z);
    r0.y = (r1.y * 2.0 + r0.y);
    r0.y = (r2.y + r0.y);
    r0.y = (r1.w * 2.0 + r0.y);
    r0.y = (r8.y * -12.0 + r0.y);
    r0.z = (r1.y * -12.0 + r0.z);
    r0.z = (r2.y * 2.0 + r0.z);
    r0.z = (r1.w + r0.z);
    r0.z = (r8.y * 2.0 + r0.z);
    r2.x = ((r9.x * 12.989800453186035) + (r9.y * 78.23300170898438));
    r2.z = ((r9.z * 12.989800453186035) + (r9.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r2.x, _s0, _c0);
        float _s2, _c2; sincos(r2.z, _s2, _c2);
        r2.xz = float2(_s0, _s2);
    }
    r2.xz = float2((r2.x * 43758.546875), (r2.z * 43758.546875));
    r2.xz = float2(frac(r2.x), frac(r2.z));
    r0.zw = float2((r0.z + r2.x), (r0.w + r2.z));
    r0.w = (r1.y * 2.0 + r0.w);
    r1.y = (r2.y * 2.0 + r1.y);
    r0.w = (r2.y * -12.0 + r0.w);
    r0.z = (r0.z * 0.0833333358168602);
    r0.x = (r0.x * 0.0416666679084301 + r0.z);
    r0.z = ((r10.x * 12.989800453186035) + (r10.y * 78.23300170898438));
    r2.y = ((r10.z * 12.989800453186035) + (r10.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r2.y, _s1, _c1);
        r2.y = _s1;
    }
    r2.y = (r2.y * 43758.546875);
    r2.y = frac(r2.y);
    {
        float _s2, _c2; sincos(r0.z, _s2, _c2);
        r0.z = _s2;
    }
    r0.z = (r0.z * 43758.546875);
    r0.z = frac(r0.z);
    r0.w = (r0.z * 2.0 + r0.w);
    r0.z = (r0.z + r1.y);
    r0.z = (r8.y * 2.0 + r0.z);
    r0.z = (r2.x * -12.0 + r0.z);
    r0.z = (r2.y * 2.0 + r0.z);
    r0.w = (r8.y + r0.w);
    r0.w = (r2.x * 2.0 + r0.w);
    r0.w = (r2.y + r0.w);
    r0.x = (r0.w * 0.0416666679084301 + r0.x);
    r0.w = (r1.z * 2.0 + r1.x);
    r1.x = (r1.w * 2.0 + r1.z);
    r1.x = (r8.y + r1.x);
    r0.w = (r1.w * -12.0 + r0.w);
    r1.y = (r8.y * 2.0 + r1.w);
    r0.w = (r8.y * 2.0 + r0.w);
    r1.z = (r2.x * 2.0 + r8.y);
    r0.y = (r2.x * 2.0 + r0.y);
    r1.yz = float2((r2.x + r1.y), (r2.y + r1.z));
    r1.w = ((r6.x * 12.989800453186035) + (r6.y * 78.23300170898438));
    r2.x = ((r6.z * 12.989800453186035) + (r6.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r2.x, _s0, _c0);
        r2.x = _s0;
    }
    r2.x = (r2.x * 43758.546875);
    r2.x = frac(r2.x);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.w = frac(r1.w);
    r0.w = (r0.w + r1.w);
    r1.x = (r1.w * 2.0 + r1.x);
    r1.x = (r2.x * -12.0 + r1.x);
    r0.w = (r2.x * 2.0 + r0.w);
    r1.w = ((r12.x * 12.989800453186035) + (r12.y * 78.23300170898438));
    r2.y = ((r12.z * 12.989800453186035) + (r12.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r2.y, _s1, _c1);
        r2.y = _s1;
    }
    r2.y = (r2.y * 43758.546875);
    r2.y = frac(r2.y);
    {
        float _s3, _c3; sincos(r1.w, _s3, _c3);
        r1.w = _s3;
    }
    r1.w = (r1.w * 43758.546875);
    r1.w = frac(r1.w);
    r0.w = (r0.w + r1.w);
    r0.x = (r0.w * 0.0833333358168602 + r0.x);
    r0.y = (r0.y + r2.x);
    r0.w = (r2.x * 2.0 + r1.y);
    r0.w = (r1.w * -12.0 + r0.w);
    r0.w = (r2.y * 2.0 + r0.w);
    r0.y = (r1.w * 2.0 + r0.y);
    r0.y = (r2.y + r0.y);
    r0.x = (r0.y * 0.1666666716337204 + r0.x);
    r0.y = (r0.z + r1.w);
    r0.y = (r2.y * 2.0 + r0.y);
    r0.z = ((r13.x * 12.989800453186035) + (r13.y * 78.23300170898438));
    r1.y = ((r13.z * 12.989800453186035) + (r13.w * 78.23300170898438));
    {
        float _s1, _c1; sincos(r1.y, _s1, _c1);
        r1.y = _s1;
    }
    r1.y = (r1.y * 43758.546875);
    r1.y = frac(r1.y);
    {
        float _s2, _c2; sincos(r0.z, _s2, _c2);
        r0.z = _s2;
    }
    r0.z = (r0.z * 43758.546875);
    r0.z = frac(r0.z);
    r0.y = (r0.z + r0.y);
    r0.x = (r0.y * 0.0833333358168602 + r0.x);
    r0.y = (r1.w * 2.0 + r1.x);
    r1.x = (r1.w * 2.0 + r1.z);
    r1.x = (r2.y * -12.0 + r1.x);
    r0.z = (r0.z * 2.0 + r1.x);
    r0.y = (r1.y + r0.y);
    r1.x = ((r11.x * 12.989800453186035) + (r11.y * 78.23300170898438));
    r1.y = ((r11.z * 12.989800453186035) + (r11.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        float _s1, _c1; sincos(r1.y, _s1, _c1);
        r1.xy = float2(_s0, _s1);
    }
    r1.xy = float2((r1.x * 43758.546875), (r1.y * 43758.546875));
    r1.xy = float2(frac(r1.x), frac(r1.y));
    r0.y = (r1.x * 2.0 + r0.y);
    r0.yzw = float3((r0.y + r1.y), (r0.z + r1.y), (r0.w + r1.x));
    r0.w = (r1.y * 2.0 + r0.w);
    r0.x = (r0.y * 0.0416666679084301 + r0.x);
    r0.y = ((r14.x * 12.989800453186035) + (r14.y * 78.23300170898438));
    r1.x = ((r14.z * 12.989800453186035) + (r14.w * 78.23300170898438));
    {
        float _s0, _c0; sincos(r1.x, _s0, _c0);
        r1.x = _s0;
    }
    r1.x = (r1.x * 43758.546875);
    r1.x = frac(r1.x);
    {
        float _s1, _c1; sincos(r0.y, _s1, _c1);
        r0.y = _s1;
    }
    r0.y = (r0.y * 43758.546875);
    r0.y = frac(r0.y);
    r0.w = (r0.y + r0.w);
    r0.y = (r0.y * 2.0 + r0.z);
    r0.y = (r1.x + r0.y);
    r0.x = (r0.w * 0.0833333358168602 + r0.x);
    r0.x = (r0.y * 0.0416666679084301 + r0.x);
    o0.y = (r0.x * 0.0625);
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }
    }
}
