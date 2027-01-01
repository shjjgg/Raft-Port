Shader "Hidden/Post FX/Builtin Debug Views"
{
    CGINCLUDE

        #include "UnityCG.cginc"
        #include "Common.cginc"

        #pragma exclude_renderers d3d11_9x

        sampler2D_float _CameraDepthTexture;
        sampler2D_float _CameraDepthNormalsTexture;
        sampler2D_float _CameraMotionVectorsTexture;

        float4 _CameraDepthTexture_ST;
        float4 _CameraDepthNormalsTexture_ST;
        float4 _CameraMotionVectorsTexture_ST;

    #if SOURCE_GBUFFER
        sampler2D _CameraGBufferTexture2;
        float4 _CameraGBufferTexture2_ST;
    #endif

        // -----------------------------------------------------------------------------
        // Depth

        float _DepthScale;

        float4 FragDepth(VaryingsDefault i) : SV_Target
        {
            float depth = SAMPLE_DEPTH_TEXTURE(_CameraDepthTexture, UnityStereoScreenSpaceUVAdjust(i.uv, _CameraDepthTexture_ST));
            depth = Linear01Depth(depth) * _DepthScale;
            float3 d = depth.xxx;
            
        #if !UNITY_COLORSPACE_GAMMA
            d = GammaToLinearSpace(d);
        #endif

            return float4(d, 1.0);
        }

        // -----------------------------------------------------------------------------
        // Normals

        float3 SampleNormal(float2 uv)
        {
        #if SOURCE_GBUFFER
            float3 norm = tex2D(_CameraGBufferTexture2, uv).xyz * 2.0 - 1.0;
            return mul((float3x3)unity_WorldToCamera, norm);
        #else
            float4 cdn = tex2D(_CameraDepthNormalsTexture, uv);
            return DecodeViewNormalStereo(cdn) * float3(1.0, 1.0, -1.0);
        #endif
        }

        float4 FragNormals(VaryingsDefault i) : SV_Target
        {
            float3 n = SampleNormal(UnityStereoScreenSpaceUVAdjust(i.uv, _CameraDepthNormalsTexture_ST));

        #if UNITY_COLORSPACE_GAMMA
            n = LinearToGammaSpace(n);
        #endif

            return float4(n, 1.0);
        }

        // -----------------------------------------------------------------------------
        // Motion vectors

        float _Opacity;
        float _Amplitude;
        float4 _Scale;

        float4 FragMovecsOpacity(VaryingsDefault i) : SV_Target
        {
            float4 src = tex2D(_MainTex, i.uv);
            return float4(src.rgb * _Opacity, src.a);
        }

        // Convert a motion vector into RGBA color.
        float4 VectorToColor(float2 mv)
        {
            float phi = atan2(mv.x, mv.y);
            float hue = (phi / UNITY_PI + 1.0) * 0.5;

            float r = abs(hue * 6.0 - 3.0) - 1.0;
            float g = 2.0 - abs(hue * 6.0 - 2.0);
            float b = 2.0 - abs(hue * 6.0 - 4.0);
            float a = length(mv);

            return saturate(float4(r, g, b, a));
        }

        float4 FragMovecsImaging(VaryingsDefault i) : SV_Target
        {
            float4 src = tex2D(_MainTex, i.uv);

            float2 mv = tex2D(_CameraMotionVectorsTexture, i.uv).rg * _Amplitude;

        #if UNITY_UV_STARTS_AT_TOP
            mv.y *= -1.0;
        #endif

            float4 mc = VectorToColor(mv);

            float3 rgb = src.rgb;

        #if !UNITY_COLORSPACE_GAMMA
            rgb = LinearToGammaSpace(rgb);
        #endif

            rgb = lerp(rgb, mc.rgb, mc.a * _Opacity);

        #if !UNITY_COLORSPACE_GAMMA
            rgb = GammaToLinearSpace(rgb);
        #endif

            return float4(rgb, src.a);
        }

        struct VaryingsArrows
        {
            float4 vertex : SV_POSITION;
            float2 scoord : TEXCOORD;
            float4 color : COLOR;
        };

        VaryingsArrows VertArrows(AttributesDefault v)
        {
            // Retrieve the motion vector.
            float4 uv = float4(v.texcoord.xy, 0.0, 0.0);

        #if UNITY_UV_STARTS_AT_TOP
            uv.y = 1.0 - uv.y;
        #endif

            float2 mv = tex2Dlod(_CameraMotionVectorsTexture, uv).rg * _Amplitude;

        #if UNITY_UV_STARTS_AT_TOP
            mv.y *= -1.0;
        #endif

            // Arrow color
            float4 color = VectorToColor(mv);

            // Make a rotation matrix based on the motion vector.
            float2x2 rot = float2x2(mv.y, mv.x, -mv.x, mv.y);

            // Rotate and scale the body of the arrow.
            float2 pos = mul(rot, v.vertex.zy) * _Scale.xy;

            // Normalized variant of the motion vector and the rotation matrix.
            float2 mv_n = normalize(mv);
            float2x2 rot_n = float2x2(mv_n.y, mv_n.x, -mv_n.x, mv_n.y);

            // Rotate and scale the head of the arrow.
            float2 head = float2(v.vertex.x, -abs(v.vertex.x)) * 0.3;
            head *= saturate(color.a);
            pos += mul(rot_n, head) * _Scale.xy;

            // Offset the arrow position.
            pos += v.texcoord.xy * 2.0 - 1.0;

            // Convert to the screen coordinates.
            float2 scoord = (pos + 1.0) * 0.5 * _ScreenParams.xy;

            // Snap to a pixel-perfect position.
            scoord = round(scoord);

            // Bring back to the normalized screen space.
            pos = (scoord + 0.5) * (_ScreenParams.zw - 1.0) * 2.0 - 1.0;

            // Color tweaks
            color.rgb = GammaToLinearSpace(lerp(color.rgb, 1.0, 0.5));
            color.a *= _Opacity;

            // Output
            VaryingsArrows o;
            o.vertex = float4(pos, 0.0, 1.0);
            o.scoord = scoord;
            o.color = saturate(color);
            return o;
        }

        float4 FragMovecsArrows(VaryingsArrows i) : SV_Target
        {
            // Pseudo anti-aliasing.
            float aa = length(frac(i.scoord) - 0.5) / 0.707;
            aa *= (aa * (aa * 0.305306011 + 0.682171111) + 0.012522878); // gamma
            return float4(i.color.rgb, i.color.a * aa);
        }

    ENDCG

    SubShader
    {
        Cull Off ZWrite Off ZTest Always

        // (0) - Depth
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
float4 _CameraDepthTexture_ST;
float _DepthScale;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_CameraDepthTexture_ST.x, _CameraDepthTexture_ST.y, _CameraDepthTexture_ST.z, _CameraDepthTexture_ST.w);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(_DepthScale, 0.0, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[4].x + cb0[4].z), (i.f_TEXCOORD1.y * cb0[4].y + cb0[4].w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb1[7].x * r0.x + cb1[7].y);
    r0.x = (1.0 / r0.x);
    r0.x = (r0.x * cb0[7].x);
    r0.y = (r0.x * 0.30530601739883423 + 0.682171106338501);
    r0.y = (r0.x * r0.y + 0.012522878125309944);
    o0.xyz = float3((r0.y * r0.x), (r0.y * r0.x), (r0.y * r0.x));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }

        // (1) - Normals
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
float4 _CameraDepthNormalsTexture_ST;
Texture2D _CameraDepthNormalsTexture;
SamplerState sampler__CameraDepthNormalsTexture;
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
    float4 cb0[6];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(_CameraDepthNormalsTexture_ST.x, _CameraDepthNormalsTexture_ST.y, _CameraDepthNormalsTexture_ST.z, _CameraDepthNormalsTexture_ST.w);
    r0.xy = float2((i.f_TEXCOORD1.x * cb0[5].x + cb0[5].z), (i.f_TEXCOORD1.y * cb0[5].y + cb0[5].w));
    _smp = _CameraDepthNormalsTexture.Sample(sampler__CameraDepthNormalsTexture, float2(r0.x, r0.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x * 3.5553998947143555 + -1.7776999473571777), (r0.y * 3.5553998947143555 + -1.7776999473571777), (r0.z * 0.0 + 1.0));
    r0.z = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r0.z = (2.0 / r0.z);
    r1.xy = float2((r0.x * r0.z), (r0.y * r0.z));
    r1.z = (r0.z + -1.0);
    o0.xyz = float3((r1.x * 1.0), (r1.y * 1.0), (r1.z * -1.0));
    o0.w = 1.0;
    return o0;
}

            ENDCG
        }

        // (2) - Motion vectors - Opacity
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
float _Opacity;
Texture2D _MainTex;
SamplerState sampler__MainTex;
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, _Opacity, 0.0, 0.0);
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyz = float3((r0.x * cb0[7].y), (r0.y * cb0[7].y), (r0.z * cb0[7].y));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        // (3) - Motion vectors - Imaging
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
float _Opacity;
float _Amplitude;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
Texture2D _MainTex;
SamplerState sampler__MainTex;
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
    float4 cb0[8];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, _Opacity, _Amplitude, 0.0);
    _smp = _CameraMotionVectorsTexture.Sample(sampler__CameraMotionVectorsTexture, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.yz = float2((r0.x * cb0[7].z), (r0.y * cb0[7].z));
    r0.xw = float2(-(r0.z), -(r0.z));
    r1.x = max(abs(r0.x), abs(r0.y));
    r1.x = (1.0 / r1.x);
    r1.y = min(abs(r0.x), abs(r0.y));
    r1.x = (r1.x * r1.y);
    r1.y = (r1.x * r1.x);
    r1.z = (r1.y * 0.02083509974181652 + -0.08513300120830536);
    r1.z = (r1.y * r1.z + 0.18014100193977356);
    r1.z = (r1.y * r1.z + -0.3302994966506958);
    r1.y = (r1.y * r1.z + 0.9998660087585449);
    r1.z = (r1.y * r1.x);
    r1.z = (r1.z * -2.0 + 1.5707963705062866);
    r1.w = asfloat((((abs(r0.x)) < (abs(r0.y))) ? 0xFFFFFFFFu : 0u));
    r1.z = asfloat((asuint(r1.w) & asuint(r1.z)));
    r1.x = (r1.x * r1.y + r1.z);
    r0.z = asfloat((((r0.x) < (r0.z)) ? 0xFFFFFFFFu : 0u));
    r0.z = asfloat((asuint(r0.z) & asuint(-3.1415927410125732)));
    r0.z = (r0.z + r1.x);
    r1.x = min(r0.x, r0.y);
    r1.x = asfloat((((r1.x) < (-(r1.x))) ? 0xFFFFFFFFu : 0u));
    r0.x = max(r0.x, r0.y);
    r0.y = ((r0.y * r0.y) + (r0.w * r0.w));
    r0.y = saturate(sqrt(r0.y));
    r0.y = (r0.y * cb0[7].y);
    r0.x = asfloat((((r0.x) >= (-(r0.x))) ? 0xFFFFFFFFu : 0u));
    r0.x = asfloat((asuint(r0.x) & asuint(r1.x)));
    r0.x = ((asuint(r0.x) != 0u) ? -(r0.z) : r0.z);
    r0.x = (r0.x * 0.31830987334251404 + 1.0);
    r0.xzw = float3((r0.x * 3.0 + -3.0), (r0.x * 3.0 + -2.0), (r0.x * 3.0 + -4.0));
    r0.xzw = float3(saturate((abs(r0.x) * 1.0 + -1.0)), saturate((abs(r0.z) * -1.0 + 2.0)), saturate((abs(r0.w) * -1.0 + 2.0)));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3(max(r1.x, 0.0), max(r1.y, 0.0), max(r1.z, 0.0));
    o0.w = r1.w;
    r1.xyz = float3(log2(r1.x), log2(r1.y), log2(r1.z));
    r1.xyz = float3((r1.x * 0.4166666567325592), (r1.y * 0.4166666567325592), (r1.z * 0.4166666567325592));
    r1.xyz = float3(exp2(r1.x), exp2(r1.y), exp2(r1.z));
    r1.xyz = float3((r1.x * 1.0549999475479126 + -0.054999999701976776), (r1.y * 1.0549999475479126 + -0.054999999701976776), (r1.z * 1.0549999475479126 + -0.054999999701976776));
    r1.xyz = float3(max(r1.x, 0.0), max(r1.y, 0.0), max(r1.z, 0.0));
    r0.xzw = float3((r0.x + -(r1.x)), (r0.z + -(r1.y)), (r0.w + -(r1.z)));
    r0.xyz = float3((r0.y * r0.x + r1.x), (r0.y * r0.z + r1.y), (r0.y * r0.w + r1.z));
    r1.xyz = float3((r0.x * 0.30530601739883423 + 0.682171106338501), (r0.y * 0.30530601739883423 + 0.682171106338501), (r0.z * 0.30530601739883423 + 0.682171106338501));
    r1.xyz = float3((r0.x * r1.x + 0.012522878125309944), (r0.y * r1.y + 0.012522878125309944), (r0.z * r1.z + 0.012522878125309944));
    o0.xyz = float3((r0.x * r1.x), (r0.y * r1.y), (r0.z * r1.z));
    return o0;
}

            ENDCG
        }

        // (4) - Motion vectors - Arrows
        Pass
        {
            Blend SrcAlpha OneMinusSrcAlpha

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
    float4 f_COLOR0 : COLOR0;
};
float _Opacity;
float _Amplitude;
float4 _Scale;
Texture2D _CameraMotionVectorsTexture;
SamplerState sampler__CameraMotionVectorsTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 r4 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[9];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, _Opacity, _Amplitude, 0.0);
    cb0[8] = float4(_Scale.x, _Scale.y, _Scale.z, _Scale.w);
    float4 cb1[7];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    r0.y = -abs(v.a0.x);
    r0.x = v.a0.x;
    r0.zw = float2((v.a1.x * 1.0 + 0.0), (v.a1.y * -1.0 + 1.0));
    _smp = _CameraMotionVectorsTexture.SampleLevel(sampler__CameraMotionVectorsTexture, float2(r0.z, r0.w), 0.0);
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xy = float2((r1.x * cb0[7].z), (r1.y * cb0[7].z));
    r1.zw = float2(-(r1.y), -(r1.y));
    r0.z = ((r1.x * r1.x) + (r1.z * r1.z));
    r0.w = saturate(sqrt(r0.z));
    r0.z = rsqrt(r0.z);
    r2.xy = float2((r0.z * r1.x), (r0.z * r1.w));
    r3.x = ((r1.x * v.a0.y) + (r1.w * v.a0.z));
    r0.xy = float2((r0.w * r0.x), (r0.w * r0.y));
    o.f_COLOR0.w = saturate((r0.w * cb0[7].y));
    r0.xy = float2((r0.x * 0.30000001192092896), (r0.y * 0.30000001192092896));
    r2.z = -(r2.x);
    r4.y = ((r2.z * r0.x) + (r2.y * r0.y));
    r4.x = ((r2.y * r0.x) + (r2.x * r0.y));
    r0.xy = float2((r4.x * cb0[8].x), (r4.y * cb0[8].y));
    r3.y = ((-(r1.y) * v.a0.y) + (-(r1.x) * v.a0.z));
    r0.xy = float2((r3.x * cb0[8].x + r0.x), (r3.y * cb0[8].y + r0.y));
    r0.xy = float2((v.a1.x * 2.0 + r0.x), (v.a1.y * 2.0 + r0.y));
    r0.xy = float2((r0.x * cb1[6].x), (r0.y * cb1[6].y));
    r0.xy = float2((r0.x * 0.5), (r0.y * 0.5));
    r0.xy = float2(round(r0.x), round(r0.y));
    r0.zw = float2((r0.x + 0.5), (r0.y + 0.5));
    o.f_TEXCOORD0.xy = float2(r0.x, r0.y);
    r0.xy = float2((cb1[6].z + -1.0), (cb1[6].w + -1.0));
    r0.xy = float2((r0.x * r0.z), (r0.y * r0.w));
    o.f_SV_Position.xy = float2((r0.x * 2.0 + -1.0), (r0.y * 2.0 + -1.0));
    o.f_SV_Position.zw = float2(0.0, 1.0);
    r0.x = abs(r1.y);
    r0.y = max(r0.x, abs(r1.x));
    r0.y = (1.0 / r0.y);
    r0.z = min(r0.x, abs(r1.x));
    r0.x = asfloat((((r0.x) < (abs(r1.x))) ? 0xFFFFFFFFu : 0u));
    r0.y = (r0.y * r0.z);
    r0.z = (r0.y * r0.y);
    r0.w = (r0.z * 0.02083509974181652 + -0.08513300120830536);
    r0.w = (r0.z * r0.w + 0.18014100193977356);
    r0.w = (r0.z * r0.w + -0.3302994966506958);
    r0.z = (r0.z * r0.w + 0.9998660087585449);
    r0.w = (r0.z * r0.y);
    r0.w = (r0.w * -2.0 + 1.5707963705062866);
    r0.x = asfloat((asuint(r0.x) & asuint(r0.w)));
    r0.x = (r0.y * r0.z + r0.x);
    r0.y = asfloat((((-(r1.y)) < (r1.y)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(r0.y) & asuint(-3.1415927410125732)));
    r0.x = (r0.y + r0.x);
    r0.y = min(-(r1.y), r1.x);
    r0.z = max(-(r1.y), r1.x);
    r0.z = asfloat((((r0.z) >= (-(r0.z))) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((((r0.y) < (-(r0.y))) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(r0.z) & asuint(r0.y)));
    r0.x = ((asuint(r0.y) != 0u) ? -(r0.x) : r0.x);
    r0.x = (r0.x * 0.31830987334251404 + 1.0);
    r0.xyz = float3((r0.x * 3.0 + -3.0), (r0.x * 3.0 + -2.0), (r0.x * 3.0 + -4.0));
    r0.xyz = float3(saturate((abs(r0.x) * 1.0 + -1.0)), saturate((abs(r0.y) * -1.0 + 2.0)), saturate((abs(r0.z) * -1.0 + 2.0)));
    r1.xyz = float3((-(r0.x) + 1.0), (-(r0.y) + 1.0), (-(r0.z) + 1.0));
    r0.xyz = float3((r1.x * 0.5 + r0.x), (r1.y * 0.5 + r0.y), (r1.z * 0.5 + r0.z));
    r1.xyz = float3((r0.x * 0.30530601739883423 + 0.682171106338501), (r0.y * 0.30530601739883423 + 0.682171106338501), (r0.z * 0.30530601739883423 + 0.682171106338501));
    r1.xyz = float3((r0.x * r1.x + 0.012522878125309944), (r0.y * r1.y + 0.012522878125309944), (r0.z * r1.z + 0.012522878125309944));
    o.f_COLOR0.xyz = float3(saturate((r0.x * r1.x)), saturate((r0.y * r1.y)), saturate((r0.z * r1.z)));
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    r0.xy = float2(frac(i.f_TEXCOORD0.x), frac(i.f_TEXCOORD0.y));
    r0.xy = float2((r0.x + -0.5), (r0.y + -0.5));
    r0.x = ((r0.x * r0.x) + (r0.y * r0.y));
    r0.x = sqrt(r0.x);
    r0.y = (r0.x * 0.4318331182003021 + 0.682171106338501);
    r0.x = (r0.x * 1.4144271612167358);
    r0.y = (r0.x * r0.y + 0.012522878125309944);
    r0.x = (r0.y * r0.x);
    o0.w = (r0.x * i.f_COLOR0.w);
    o0.xyz = float3(i.f_COLOR0.x, i.f_COLOR0.y, i.f_COLOR0.z);
    return o0;
}

            ENDCG
        }
    }
}
