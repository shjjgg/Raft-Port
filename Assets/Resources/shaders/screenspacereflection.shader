/**
\author Michael Mara and Morgan McGuire, Casual Effects. 2015.
*/
Shader "Hidden/Post FX/Screen Space Reflection"
{
    Properties
    {
        _MainTex ("Base (RGB)", 2D) = "white" {}
    }

    CGINCLUDE

        #pragma target 3.0
        #include "UnityCG.cginc"
        #include "UnityPBSLighting.cginc"
        #include "UnityStandardBRDF.cginc"
        #include "UnityStandardUtils.cginc"
        #include "Common.cginc"
        #include "ScreenSpaceRaytrace.cginc"

        float4   _ProjInfo;
        float4x4 _WorldToCameraMatrix;
        float4x4 _CameraToWorldMatrix;
        float4x4 _ProjectToPixelMatrix;
        float2   _ScreenSize;
        float2   _ReflectionBufferSize;
        float2   _InvScreenSize;
        float3   _CameraClipInfo;

        sampler2D _CameraGBufferTexture0;
        sampler2D _CameraGBufferTexture1;
        sampler2D _CameraGBufferTexture2;
        sampler2D _CameraGBufferTexture3;
        sampler2D _CameraReflectionsTexture;

        float _CurrentMipLevel;
        float _RayStepSize;
        float _MaxRayTraceDistance;
        float _LayerThickness;
        float _FresnelFade;
        float _FresnelFadePower;
        float _ReflectionBlur;


        int _HalfResolution;
        int _TreatBackfaceHitAsMiss;
        int _AllowBackwardsRays;


        // RG: SS Hitpoint of ray
        // B: distance ray travelled, used for mip-selection in the final resolve
        // A: confidence value
        sampler2D _HitPointTexture;
        sampler2D _FinalReflectionTexture;

        // RGB: camera-space normal (encoded in [0-1])
        // A: Roughness
        sampler2D _NormalAndRoughnessTexture;

        int _EnableRefine;
        int _AdditiveReflection;

        float _ScreenEdgeFading;

        int _MaxSteps;

        int _BilateralUpsampling;

        float _MaxRoughness;
        float _RoughnessFalloffRange;
        float _SSRMultiplier;

        float _FadeDistance;

        int _TraceBehindObjects;
        int _UseEdgeDetector;
        int _HighlightSuppression;

        /** The height in pixels of a 1m object if viewed from 1m away. */
        float _PixelsPerMeterAtOneMeter;

        // For temporal filtering:
        float4x4    _CurrentCameraToPreviousCamera;
        sampler2D   _PreviousReflectionTexture;
        sampler2D   _PreviousCSZBuffer;
        float       _TemporalAlpha;
        int         _UseTemporalConfidence;

        struct v2f
        {
            float4 pos : SV_POSITION;
            float2 uv : TEXCOORD0;
            float2 uv2 : TEXCOORD1;
        };

        v2f vert( appdata_img v )
        {
            v2f o;

            o.pos = UnityObjectToClipPos(v.vertex);
            o.uv = v.texcoord.xy;
            o.uv2 = v.texcoord.xy;

        #if UNITY_UV_STARTS_AT_TOP
            if (_MainTex_TexelSize.y < 0)
                o.uv2.y = 1.0 - o.uv2.y;
        #endif

            return o;
        }

        float2 mipToSize(int mip)
        {
            return floor(_ReflectionBufferSize * exp2(-mip));
        }

        float3 ReconstructCSPosition(float2 S, float z)
        {
            float linEyeZ = -LinearEyeDepth(z);
            return float3((((S.xy * _MainTex_TexelSize.zw)) * _ProjInfo.xy + _ProjInfo.zw) * linEyeZ, linEyeZ);
        }

        /** Read the camera-space position of the point at screen-space pixel ssP */
        float3 GetPosition(float2 ssP)
        {
            float3 P;

            P.z = SAMPLE_DEPTH_TEXTURE(_CameraDepthTexture, ssP.xy);

            // Offset to pixel center
            P = ReconstructCSPosition(float2(ssP) /*+ float2(0.5, 0.5)*/, P.z);
            return P;
        }

        float applyEdgeFade(float2 tsP, float fadeStrength)
        {
            float maxFade = 0.1;

            float2 itsP = float2(1.0, 1.0) - tsP;
            float dist = min(min(itsP.x, itsP.y), min(tsP.x, tsP.x));
            float fade = dist / (maxFade*fadeStrength + 0.001);
            fade = max(min(fade, 1.0), 0.0);
            fade = pow(fade, 0.2);

            return fade;
        }

        float3 csMirrorVector(float3 csPosition, float3 csN)
        {
            float3 csE = -normalize(csPosition.xyz);
            float cos_o = dot(csN, csE);
            float3 c_mi = normalize((csN * (2.0 * cos_o)) - csE);

            return c_mi;
        }

        float4 fragRaytrace(v2f i, int stepRate)
        {
            float2 ssP = i.uv2.xy;
            float3 csPosition = GetPosition(ssP);

            float smoothness = tex2D(_CameraGBufferTexture1, ssP).a;
            if (csPosition.z < -100.0 || smoothness == 0.0)
            {
                return float4(0.0,0.0,0.0,0.0);
            }

            float3 wsNormal = tex2D(_CameraGBufferTexture2, ssP).rgb * 2.0 - 1.0;

            int2 ssC = int2(ssP * _ScreenSize);

            float3 csN = mul((float3x3)(_WorldToCameraMatrix), wsNormal);
            float3 csRayDirection = csMirrorVector(csPosition, csN);

            if (_AllowBackwardsRays == 0 && csRayDirection.z > 0.0)
            {
                return float4(0.0, 0.0, 0.0, 0.0);
            }

            float maxRayTraceDistance = _MaxRayTraceDistance;
            float jitterFraction = 0.0f;
            float layerThickness = _LayerThickness;

            int maxSteps = _MaxSteps;

            // Bump the ray more in world space as it gets farther away (and so each pixel covers more WS distance)
            float rayBump = max(-0.01*csPosition.z, 0.001);
            float2 hitPixel;
            float3 csHitPoint;
            float stepCount;

            bool wasHit = castDenseScreenSpaceRay
                        (csPosition + (csN) * rayBump,
                        csRayDirection,
                        _ProjectToPixelMatrix,
                        _ScreenSize,
                        _CameraClipInfo,
                        jitterFraction,
                        maxSteps,
                        layerThickness,
                        maxRayTraceDistance,
                        hitPixel,
                        stepRate,
                        _TraceBehindObjects == 1,
                        csHitPoint,
                        stepCount);

            float2 tsPResult = hitPixel / _ScreenSize;

            float rayDist = dot(csHitPoint - csPosition, csRayDirection);
            float confidence = 0.0;

            if (wasHit)
            {
                confidence = Pow2(1.0 - max(2.0*float(stepCount) / float(maxSteps) - 1.0, 0.0));
                confidence *= clamp(((_MaxRayTraceDistance - rayDist) / _FadeDistance), 0.0, 1.0);

                // Fake fresnel fade
                float3 csE = -normalize(csPosition.xyz);
                confidence *= max(0.0, lerp(pow(abs(dot(csRayDirection, -csE)), _FresnelFadePower), 1, 1.0 - _FresnelFade));

                if (_TreatBackfaceHitAsMiss > 0)
                {
                    float3 wsHitNormal = tex2Dlod(_CameraGBufferTexture2, float4(tsPResult, 0, 0)).rgb * 2.0 - 1.0;
                    float3 wsRayDirection = mul(_CameraToWorldMatrix, float4(csRayDirection, 0)).xyz;

                    if (dot(wsHitNormal, wsRayDirection) > 0)
                    {
                        confidence = 0.0;
                    }
                }
            }

            // Fade out reflections that hit near edge of screen, to prevent abrupt appearance/disappearance when object go off screen
            // Fade out reflections that hit near edge of screen,
            // to prevent abrupt appearance/disappearance when object go off screen
            float vignette = applyEdgeFade(tsPResult, _ScreenEdgeFading);
            confidence *= vignette;
            confidence *= vignette;

            return float4(tsPResult, rayDist, confidence);
        }

        float4 fragComposite(v2f i) : SV_Target
        {
            // Pixel being shaded
            float2 tsP = i.uv2.xy;

            // View space point being shaded
            float3 C = GetPosition(tsP);

            // Final image before this pass
            float4 gbuffer3 = tex2D(_MainTex, i.uv);

            float4 specEmission = float4(0.0,0.0,0.0,0.0);
            float3 specColor = tex2D(_CameraGBufferTexture1, tsP).rgb;

            float roughness = tex2D(_CameraGBufferTexture1, tsP).a;

            float4 reflectionTexel = tex2D(_FinalReflectionTexture, tsP);

            float4 gbuffer0 = tex2D(_CameraGBufferTexture0, tsP);
            // Let core Unity functions do the dirty work of applying the BRDF
            float3 baseColor = gbuffer0.rgb;
            float occlusion = gbuffer0.a;
            half oneMinusReflectivity;
            baseColor = EnergyConservationBetweenDiffuseAndSpecular(baseColor, specColor, oneMinusReflectivity);

            float3 wsNormal = tex2D(_CameraGBufferTexture2, tsP).rgb * 2.0 - 1.0;

            float3 csEyeVec = normalize(C);
            float3 eyeVec = mul(_CameraToWorldMatrix, float4(csEyeVec, 0)).xyz;

            float3 worldPos =  mul(_CameraToWorldMatrix, float4(C, 1)).xyz;

            float cos_o = dot(wsNormal, eyeVec);
            float3 w_mi = -normalize((wsNormal * (2.0 * cos_o)) - eyeVec);

            float3 incomingRadiance = reflectionTexel.rgb;

            UnityLight light;
            light.color = 0;
            light.dir = 0;
            #if UNITY_VERSION < 550
                light.ndotl = 0;
            #endif

            UnityIndirect ind;
            ind.diffuse = 0;
            ind.specular = incomingRadiance;

            float3 ssrResult = UNITY_BRDF_PBS (0, specColor, oneMinusReflectivity, roughness, wsNormal, -eyeVec, light, ind).rgb * _SSRMultiplier;
            float confidence = reflectionTexel.a;

            specEmission.rgb = tex2D(_CameraReflectionsTexture, tsP).rgb;
            float3 finalGlossyTerm;

            // Subtract out Unity's glossy result: (we're just applying the delta)
            if (_AdditiveReflection == 0)
            {
                gbuffer3 -= specEmission;
                // We may have blown out our dynamic range by adding then subtracting the reflection probes.
                // As a half-measure to fix this, simply clamp to zero
                gbuffer3 = max(gbuffer3, 0);
                finalGlossyTerm = lerp(specEmission.rgb, ssrResult, saturate(confidence));
            }
            else
            {
                finalGlossyTerm = ssrResult*saturate(confidence);
            }

            finalGlossyTerm *= occlusion;

            // Additively blend the glossy GI result with the output buffer
            return gbuffer3 + float4(finalGlossyTerm, 0);
        }

        float roughnessWeight(float midpointRoughness, float tapRoughness)
        {
            return (1.0 - sqrt(sqrt(abs(midpointRoughness-tapRoughness))));
        }

        float normalWeight(float3 midpointNormal, float3 tapNormal)
        {
            return clamp(dot(midpointNormal, tapNormal), 0, 1);
        }

        float highlightDecompression(float x)
        {
            return x / (1.0 - x);
        }

        float3 highlightDecompression(float3 x)
        {
            return float3(
                highlightDecompression(x.x),
                highlightDecompression(x.y),
                highlightDecompression(x.z)
            );
        }

        float highlightCompression(float x)
        {
            return x / (1.0 + x);
        }

        float3 highlightCompression(float3 x)
        {
            return float3(
                highlightCompression(x.x),
                highlightCompression(x.y),
                highlightCompression(x.z)
            );
        }

        float4 _Axis;
        float4 fragGBlur(v2f i) : SV_Target
        {
            int radius = 4;

            // Pixel being shaded
            float2 tsP = i.uv2.xy;

            float weightSum = 0.0;
            float gaussWeights[5] = { 0.225, 0.150, 0.110, 0.075, 0.0525 };//{0.225, 0.150, 0.110, 0.075, 0.0525};
            float4 resultSum = float4(0.0, 0.0, 0.0, 0.0);
            float4 unweightedResultSum = float4(0.0, 0.0, 0.0, 0.0);
            float4 nAndRough = tex2D(_NormalAndRoughnessTexture, tsP);
            float midpointRoughness = nAndRough.a;
            float3 midpointNormal = nAndRough.rgb * 2 - 1;

            for (int i = -radius; i <= radius; ++i)
            {
                float4 temp;
                float tapRoughness;
                float3 tapNormal;
                float2 tsTap = tsP + (_Axis.xy * _MainTex_TexelSize.xy * float2(i,i)*2.0);

                temp = tex2D(_MainTex, tsTap);

                float weight = temp.a * gaussWeights[abs(i)];
                // Bilateral filtering
                // if (_ImproveCorners)
                // {
                    nAndRough = tex2D(_NormalAndRoughnessTexture, tsTap);
                    tapRoughness = nAndRough.a;
                    tapNormal = nAndRough.rgb * 2 - 1;
                    weight *= normalWeight(midpointNormal, tapNormal);
                // }

                weightSum += weight;

                if (_HighlightSuppression)
                {
                    temp.rgb = highlightCompression(temp.rgb);
                }

                unweightedResultSum += temp;
                resultSum += temp*weight;
            }

            if (weightSum > 0.01)
            {
                float invWeightSum = (1.0/weightSum);
                // Adding the sqrt seems to decrease temporal flickering at the expense
                // of having larger "halos" of fallback on rough surfaces
                // Subject to change with testing. Sqrt around only half the expression is *intentional*.
                float confidence = min(resultSum.a * sqrt(max(invWeightSum, 2.0)), 1.0);
                float3 finalColor = resultSum.rgb * invWeightSum;

                if (_HighlightSuppression)
                {
                    finalColor = highlightDecompression(finalColor);
                }

                return float4(finalColor, confidence);
            }
            else
            {
                float3 finalColor = unweightedResultSum.rgb / (2 * radius + 1);

                if (_HighlightSuppression)
                {
                    finalColor = highlightDecompression(finalColor);
                }

                return float4(finalColor, 0.0);
            }
        }

        sampler2D _ReflectionTexture0;
        sampler2D _ReflectionTexture1;
        sampler2D _ReflectionTexture2;
        sampler2D _ReflectionTexture3;
        sampler2D _ReflectionTexture4;

        // Simulate mip maps, since we don't have NPOT mip-chains
        float4 getReflectionValue(float2 tsP, int mip)
        {
            float4 coord = float4(tsP,0,0);
            if (mip == 0)
            {
                return tex2Dlod(_ReflectionTexture0, coord);
            }
            else if (mip == 1)
            {
                return tex2Dlod(_ReflectionTexture1, coord);
            }
            else if (mip == 2)
            {
                return tex2Dlod(_ReflectionTexture2, coord);
            }
            else if (mip == 3)
            {
                return tex2Dlod(_ReflectionTexture3, coord);
            }
            else
            {
                return tex2Dlod(_ReflectionTexture4, coord);
            }
        }

        sampler2D _EdgeTexture0;
        sampler2D _EdgeTexture1;
        sampler2D _EdgeTexture2;
        sampler2D _EdgeTexture3;
        sampler2D _EdgeTexture4;

        // Simulate mip maps, since we don't have NPOT mip-chains
        float4 getEdgeValue(float2 tsP, int mip)
        {
            float4 coord = float4(tsP + float2(1.0/(2 * mipToSize(mip))),0,0);

            if (mip == 0)
            {
                return tex2Dlod(_EdgeTexture0, coord);
            }
            else if (mip == 1)
            {
                return tex2Dlod(_EdgeTexture1, coord);
            }
            else if (mip == 2)
            {
                return tex2Dlod(_EdgeTexture2, coord);
            }
            else if (mip == 3)
            {
                return tex2Dlod(_EdgeTexture3, coord);
            }
            else
            {
                return tex2Dlod(_EdgeTexture4, coord);
            }
        }

        float2 centerPixel(float2 inputP)
        {
            return floor(inputP - float2(0.5,0.5)) + float2(0.5,0.5);
        }

        float2 snapToTexelCenter(float2 inputP, float2 texSize, float2 texSizeInv)
        {
            return centerPixel(inputP * texSize) * texSizeInv;
        }

        float4 bilateralUpsampleReflection(float2 tsP, int mip)
        {
            float2 smallTexSize = mipToSize(mip);
            float2 smallPixelPos = tsP * smallTexSize;
            float2 smallPixelPosi = centerPixel(smallPixelPos);
            float2 smallTexSizeInv = 1.0 / smallTexSize;


            float2 p0 = smallPixelPosi * smallTexSizeInv;
            float2 p3 = (smallPixelPosi + float2(1.0, 1.0)) * smallTexSizeInv;
            float2 p1 = float2(p3.x, p0.y);
            float2 p2 = float2(p0.x, p3.y);

            float4 V0 = getReflectionValue(p0.xy, mip);
            float4 V1 = getReflectionValue(p1.xy, mip);
            float4 V2 = getReflectionValue(p2.xy, mip);
            float4 V3 = getReflectionValue(p3.xy, mip);

            // Bilateral weights:
            // Bilinear interpolation (filter distance)
            float2  smallPixelPosf  = smallPixelPos - smallPixelPosi;
            float a0 = (1.0 - smallPixelPosf.x) * (1.0 - smallPixelPosf.y);
            float a1 = smallPixelPosf.x * (1.0 - smallPixelPosf.y);
            float a2 = (1.0 - smallPixelPosf.x) * smallPixelPosf.y;
            float a3 = smallPixelPosf.x * smallPixelPosf.y;

            float2 fullTexSize = _ReflectionBufferSize;
            float2 fullTexSizeInv = 1.0 / fullTexSize;

            float4 hiP0 = float4(snapToTexelCenter(p0, fullTexSize, fullTexSizeInv), 0,0);
            float4 hiP3 = float4(snapToTexelCenter(p3, fullTexSize, fullTexSizeInv), 0,0);
            float4 hiP1 = float4(snapToTexelCenter(p1, fullTexSize, fullTexSizeInv), 0,0);
            float4 hiP2 = float4(snapToTexelCenter(p2, fullTexSize, fullTexSizeInv), 0,0);

            float4 tempCenter = tex2Dlod(_NormalAndRoughnessTexture, float4(tsP, 0, 0));
            float3 n  = tempCenter.xyz * 2 - 1;

            float4 temp0 = tex2Dlod(_NormalAndRoughnessTexture, hiP0);
            float4 temp1 = tex2Dlod(_NormalAndRoughnessTexture, hiP1);
            float4 temp2 = tex2Dlod(_NormalAndRoughnessTexture, hiP2);
            float4 temp3 = tex2Dlod(_NormalAndRoughnessTexture, hiP3);

            float3 n0 = temp0.xyz * 2 - 1;
            float3 n1 = temp1.xyz * 2 - 1;
            float3 n2 = temp2.xyz * 2 - 1;
            float3 n3 = temp3.xyz * 2 - 1;

            a0 *= normalWeight(n, n0);
            a1 *= normalWeight(n, n1);
            a2 *= normalWeight(n, n2);
            a3 *= normalWeight(n, n3);

            float r = tempCenter.a;
            float r0 = temp0.a;
            float r1 = temp1.a;
            float r2 = temp2.a;
            float r3 = temp3.a;

            a0 *= roughnessWeight(r, r0);
            a1 *= roughnessWeight(r, r1);
            a2 *= roughnessWeight(r, r2);
            a3 *= roughnessWeight(r, r3);

            // Slightly offset from zero
            a0 = max(a0, 0.001);
            a1 = max(a1, 0.001);
            a2 = max(a2, 0.001);
            a3 = max(a3, 0.001);

            // Nearest neighbor
            // a0 = a1 = a2 = a3 = 1.0;

            // Normalize the blending weights (weights were chosen so that
            // the denominator can never be zero)
            float norm = 1.0 / (a0 + a1 + a2 + a3);

            // Blend
            float4 value = (V0 * a0 + V1 * a1 + V2 * a2 + V3 * a3) * norm;
            //return V0;
            return value;
        }

        /** Explicit bilinear fetches; must be used if the reflection buffer is bound using point sampling */
        float4 bilinearUpsampleReflection(float2 tsP, int mip)
        {
            float2 smallTexSize = mipToSize(mip);
            float2 smallPixelPos = tsP * smallTexSize;
            float2 smallPixelPosi = centerPixel(smallPixelPos);
            float2 smallTexSizeInv = 1.0 / smallTexSize;


            float2 p0 = smallPixelPosi * smallTexSizeInv;
            float2 p3 = (smallPixelPosi + float2(1.0, 1.0)) * smallTexSizeInv;
            float2 p1 = float2(p3.x, p0.y);
            float2 p2 = float2(p0.x, p3.y);

            float4 V0 = getReflectionValue(p0.xy, mip);
            float4 V1 = getReflectionValue(p1.xy, mip);
            float4 V2 = getReflectionValue(p2.xy, mip);
            float4 V3 = getReflectionValue(p3.xy, mip);

            float a0 = 1.0;
            float a1 = 1.0;
            float a2 = 1.0;
            float a3 = 1.0;

            // Bilateral weights:
            // Bilinear interpolation (filter distance)
            float2  smallPixelPosf = smallPixelPos - smallPixelPosi;
            a0 = (1.0 - smallPixelPosf.x) * (1.0 - smallPixelPosf.y);
            a1 = smallPixelPosf.x * (1.0 - smallPixelPosf.y);
            a2 = (1.0 - smallPixelPosf.x) * smallPixelPosf.y;
            a3 = smallPixelPosf.x * smallPixelPosf.y;

            // Blend
            float4 value = (V0 * a0 + V1 * a1 + V2 * a2 + V3 * a3);
            return value;
        }

        // Unity's roughness is GGX roughness squared
        float roughnessToBlinnPhongExponent(float roughness)
        {
            float r2 = roughness*roughness;
            return 2.0f / r2*r2 - 2.0f;
        }

        float glossyLobeSlope(float roughness)
        {
            return pow(roughness, 4.0/3.0);
        }

        // Empirically based on our filter:
        //   Mip   | Pixels
        //  --------------
        //    0    |   1          no filter, so single pixel
        //    1    |   17         2r + 1 filter applied once, grabbing from pixels r away in either direction (r=8, four samples times stride of 2)
        //    2    |   50         2r + 1 filter applied on double size pixels, and each of those pixels had reached another r out to the side 2(2r + 1) + m_1
        //    3    |   118        4(2r + 1) + m_2
        //    4    |   254        8(2r + 1) + m_3
        //
        // Approximated by pixels = 16*2^mip-15
        // rearranging we get mip = log_2((pixels + 15) / 16)
        //
        float filterFootprintInPixelsToMip(float footprint)
        {
            return log2((footprint + 15) / 16);
        }

        float3 ansiGradient(float t)
        {
            //return float3(t, t, t);
            return fmod(floor(t * float3(8.0, 4.0, 2.0)), 2.0);
        }

        float4 fragCompositeSSR(v2f i) : SV_Target
        {
            // Pixel being shaded
            float2 tsP = i.uv2.xy;

            float roughness = 1.0-tex2D(_CameraGBufferTexture1, tsP).a;

            float rayDistance = tex2D(_HitPointTexture, tsP).z;

            // Get the camera space position of the reflection hit
            float3 csPosition = GetPosition(tsP);
            float3 wsNormal = tex2D(_CameraGBufferTexture2, tsP).rgb * 2.0 - 1.0;
            float3 csN = mul((float3x3)(_WorldToCameraMatrix), wsNormal);
            float3 c_mi = csMirrorVector(csPosition, csN);
            float3 csHitpoint = c_mi * rayDistance + csPosition;


            float gatherFootprintInMeters = glossyLobeSlope(roughness) * rayDistance;
            // We could add a term that incorporates the normal
            // This approximation assumes reflections happen at a glancing angle
            float filterFootprintInPixels = gatherFootprintInMeters * _PixelsPerMeterAtOneMeter / csHitpoint.z;
            if (_HalfResolution == 1)
            {
                filterFootprintInPixels *= 0.5;
            }

            float mip = filterFootprintInPixelsToMip(filterFootprintInPixels);

            float nonPhysicalMip = pow(roughness, 3.0 / 4.0) * UNITY_SPECCUBE_LOD_STEPS;

            if (_HalfResolution == 1)
            {
                nonPhysicalMip = nonPhysicalMip * 0.7;
            }

            mip = max(0, min(4, mip));

            float4 result = 0.;

            {
                int mipMin = int(mip);
                int mipMax = min(mipMin + 1, 4);
                float mipLerp = mip-mipMin;

                if (_BilateralUpsampling == 1)
                {
                    result = lerp(bilateralUpsampleReflection(tsP, mipMin), bilateralUpsampleReflection(tsP, mipMax), mipLerp);
                }
                else
                {
                    float4 minResult = getReflectionValue(tsP, mipMin);
                    float4 maxResult = getReflectionValue(tsP, mipMax);
                    result = lerp(minResult, maxResult, mipLerp);
                    result.a = min(minResult.a, maxResult.a);
                }
            }

            result.a = min(result.a, 1.0);
            float vignette = applyEdgeFade(tsP, _ScreenEdgeFading);
            result.a *= vignette;


            // THIS MIGHT BE SLIGHTLY WRONG, TRY STEP()
            float alphaModifier = 1.0 - clamp(roughness * .3, 0., 1.);
            result.a *= alphaModifier;
            return result;
        }

        int _LastMip;

        float4 fragMin(v2f i) : SV_Target
        {
            float2 tsP = i.uv2.xy;
            float2 lastTexSize = mipToSize(_LastMip);
            float2 lastTexSizeInv = 1.0 / lastTexSize;
            float2 p00 = snapToTexelCenter(tsP, lastTexSize, lastTexSizeInv);
            float2 p11 = p00 + lastTexSizeInv;

            return min(
                min(tex2D(_MainTex, p00), tex2D(_MainTex, p11)),
                min(tex2D(_MainTex, float2(p00.x, p11.y)), tex2D(_MainTex, float2(p11.x, p00.y)))
            );
        }

        float4 fragResolveHitPoints(v2f i) : SV_Target
        {
            float2 tsP = i.uv2.xy;
            float4 temp = tex2D(_HitPointTexture, tsP);
            float2 hitPoint = temp.xy;
            float confidence = temp.w;
            float3 colorResult = confidence > 0.0 ? tex2D(_MainTex, hitPoint).rgb : tex2D(_CameraReflectionsTexture, tsP).rgb;

            if (AnyIsNan(colorResult))
                colorResult = float3(0.0, 0.0, 0.0);

            return float4(colorResult, confidence);
        }

        float4 fragBilatKeyPack(v2f i) : SV_Target
        {
            float2 tsP = i.uv2.xy;
            float3 csN = tex2D(_CameraGBufferTexture2, tsP).xyz;
            float roughness = tex2D(_CameraGBufferTexture1, tsP).a;
            return float4(csN, roughness);
        }

        float4 fragDepthToCSZ(v2f i) : SV_Target
        {
            float depth = SAMPLE_DEPTH_TEXTURE(_CameraDepthTexture, i.uv2.xy);
            return float4(-LinearEyeDepth(depth), 0.0, 0.0, 0.0);
        }

        static const int NUM_POISSON_TAPS = 12;
        // Same as used in CameraMotionBlur.shader
        static const float2 poissonSamples[NUM_POISSON_TAPS] =
        {
            float2(-0.326212,-0.40581),
            float2(-0.840144,-0.07358),
            float2(-0.695914,0.457137),
            float2(-0.203345,0.620716),
            float2(0.96234,-0.194983),
            float2(0.473434,-0.480026),
            float2(0.519456,0.767022),
            float2(0.185461,-0.893124),
            float2(0.507431,0.064425),
            float2(0.89642,0.412458),
            float2(-0.32194,-0.932615),
            float2(-0.791559,-0.59771)
        };

        float4 fragFilterSharpReflections(v2f i) : SV_Target
        {
            // Could improve perf by not computing blur when we won't be sampling the highest level anyways
            float2 tsP = i.uv2.xy;
            float4 sum = 0.0;
            float sampleRadius = _MainTex_TexelSize.xy * _ReflectionBlur;

            for (int i = 0; i < NUM_POISSON_TAPS; i++)
            {
                float2 p = tsP + poissonSamples[i] * sampleRadius;

                float4 tap = tex2D(_MainTex, p);
                if (_HighlightSuppression)
                {
                    tap.rgb = highlightCompression(tap.rgb);
                }

                sum += tap;
            }

            float4 result = sum / float(NUM_POISSON_TAPS);

            if (_HighlightSuppression)
            {
                result.rgb = highlightDecompression(result.rgb);
            }

            return result;
        }

    ENDCG

    SubShader
    {
        ZTest Always Cull Off ZWrite Off

        // 0: Raytrace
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
float4 _MainTex_TexelSize;
float4 _ProjInfo;
float4x4 _WorldToCameraMatrix;
float4x4 _CameraToWorldMatrix;
float4x4 _ProjectToPixelMatrix;
float2 _ScreenSize;
float _RayStepSize;
float _MaxRayTraceDistance;
float _LayerThickness;
float _FresnelFade;
float _FresnelFadePower;
int _TreatBackfaceHitAsMiss;
int _AllowBackwardsRays;
float _ScreenEdgeFading;
int _MaxSteps;
float _FadeDistance;
int _TraceBehindObjects;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture1;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[27];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_ProjInfo.x, _ProjInfo.y, _ProjInfo.z, _ProjInfo.w);
    cb0[7] = float4(_WorldToCameraMatrix[0][0], _WorldToCameraMatrix[1][0], _WorldToCameraMatrix[2][0], _WorldToCameraMatrix[3][0]);
    cb0[8] = float4(_WorldToCameraMatrix[0][1], _WorldToCameraMatrix[1][1], _WorldToCameraMatrix[2][1], _WorldToCameraMatrix[3][1]);
    cb0[9] = float4(_WorldToCameraMatrix[0][2], _WorldToCameraMatrix[1][2], _WorldToCameraMatrix[2][2], _WorldToCameraMatrix[3][2]);
    cb0[10] = float4(_WorldToCameraMatrix[0][3], _WorldToCameraMatrix[1][3], _WorldToCameraMatrix[2][3], _WorldToCameraMatrix[3][3]);
    cb0[11] = float4(_CameraToWorldMatrix[0][0], _CameraToWorldMatrix[1][0], _CameraToWorldMatrix[2][0], _CameraToWorldMatrix[3][0]);
    cb0[12] = float4(_CameraToWorldMatrix[0][1], _CameraToWorldMatrix[1][1], _CameraToWorldMatrix[2][1], _CameraToWorldMatrix[3][1]);
    cb0[13] = float4(_CameraToWorldMatrix[0][2], _CameraToWorldMatrix[1][2], _CameraToWorldMatrix[2][2], _CameraToWorldMatrix[3][2]);
    cb0[14] = float4(_CameraToWorldMatrix[0][3], _CameraToWorldMatrix[1][3], _CameraToWorldMatrix[2][3], _CameraToWorldMatrix[3][3]);
    cb0[15] = float4(_ProjectToPixelMatrix[0][0], _ProjectToPixelMatrix[1][0], _ProjectToPixelMatrix[2][0], _ProjectToPixelMatrix[3][0]);
    cb0[16] = float4(_ProjectToPixelMatrix[0][1], _ProjectToPixelMatrix[1][1], _ProjectToPixelMatrix[2][1], _ProjectToPixelMatrix[3][1]);
    cb0[17] = float4(_ProjectToPixelMatrix[0][2], _ProjectToPixelMatrix[1][2], _ProjectToPixelMatrix[2][2], _ProjectToPixelMatrix[3][2]);
    cb0[18] = float4(_ProjectToPixelMatrix[0][3], _ProjectToPixelMatrix[1][3], _ProjectToPixelMatrix[2][3], _ProjectToPixelMatrix[3][3]);
    cb0[19] = float4(_ScreenSize.x, _ScreenSize.y, 0.0, 0.0);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(_RayStepSize, _MaxRayTraceDistance, _LayerThickness, _FresnelFade);
    cb0[23] = float4(_FresnelFadePower, 0.0, 0.0, (float)(_TreatBackfaceHitAsMiss));
    cb0[24] = float4((float)(_AllowBackwardsRays), 0.0, 0.0, _ScreenEdgeFading);
    cb0[25] = float4((float)(_MaxSteps), 0.0, 0.0, 0.0);
    cb0[26] = float4(0.0, _FadeDistance, (float)(_TraceBehindObjects), 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb1[7].z * r0.x + cb1[7].w);
    r0.x = (1.0 / r0.x);
    r1.z = -(r0.x);
    _smp = _CameraGBufferTexture1.Sample(sampler__CameraGBufferTexture1, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = asfloat((((r1.z) < (-100.0)) ? 0xFFFFFFFFu : 0u));
    r0.z = asfloat((((r2.w) == (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = asfloat((asuint(r0.z) | asuint(r0.y)));
    if (asuint(r0.y) == 0u) {
        r0.yz = float2((i.f_TEXCOORD1.z * cb0[4].z), (i.f_TEXCOORD1.w * cb0[4].w));
        r0.yz = float2((r0.y * cb0[6].x + cb0[6].z), (r0.z * cb0[6].y + cb0[6].w));
        r1.xy = float2((r1.z * r0.y), (r1.z * r0.z));
        _smp = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r0.yzw = float3((r2.x * 2.0 + -1.0), (r2.y * 2.0 + -1.0), (r2.z * 2.0 + -1.0));
        r2.xyz = float3((r0.z * cb0[8].x), (r0.z * cb0[8].y), (r0.z * cb0[8].z));
        r2.xyz = float3((cb0[7].x * r0.y + r2.x), (cb0[7].y * r0.y + r2.y), (cb0[7].z * r0.y + r2.z));
        r0.yzw = float3((cb0[9].x * r0.w + r2.x), (cb0[9].y * r0.w + r2.y), (cb0[9].z * r0.w + r2.z));
        r1.w = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
        r1.w = rsqrt(r1.w);
        r2.xyz = float3((r1.w * r1.x), (r1.w * r1.y), (r1.w * r1.z));
        r1.w = ((r0.y * -(r2.x)) + (r0.z * -(r2.y)) + (r0.w * -(r2.z)));
        r1.w = (r1.w + r1.w);
        r3.xyz = float3((r0.y * r1.w + r2.x), (r0.z * r1.w + r2.y), (r0.w * r1.w + r2.z));
        r1.w = ((r3.x * r3.x) + (r3.y * r3.y) + (r3.z * r3.z));
        r1.w = rsqrt(r1.w);
        r3.xyz = float3((r1.w * r3.x), (r1.w * r3.y), (r1.w * r3.z));
        r1.w = asfloat((((asint(cb0[24].x)) == (asint(0.0))) ? 0xFFFFFFFFu : 0u));
        r2.w = asfloat((((0.0) < (r3.z)) ? 0xFFFFFFFFu : 0u));
        r1.w = asfloat((asuint(r1.w) & asuint(r2.w)));
        if (asuint(r1.w) == 0u) {
            r0.x = (r0.x * 0.009999999776482582);
            r0.x = max(r0.x, 0.0010000000474974513);
            r0.xyz = float3((r0.y * r0.x + r1.x), (r0.z * r0.x + r1.y), (r0.w * r0.x + r1.z));
            r0.w = asfloat((((asint(cb0[26].z)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
            r4.xy = float2((1.0 / cb0[19].x), (1.0 / cb0[19].y));
            r1.w = (r3.z * cb0[22].y + r0.z);
            r1.w = asfloat((((-0.009999999776482582) < (r1.w)) ? 0xFFFFFFFFu : 0u));
            r2.w = (-(r0.z) + -0.009999999776482582);
            r2.w = (r2.w / r3.z);
            r1.w = ((asuint(r1.w) != 0u) ? r2.w : cb0[22].y);
            r5.xyz = float3((r3.x * r1.w + r0.x), (r3.y * r1.w + r0.y), (r3.z * r1.w + r0.z));
            r6.xyz = float3((r0.y * cb0[16].x), (r0.y * cb0[16].y), (r0.y * cb0[16].w));
            r6.xyz = float3((cb0[15].x * r0.x + r6.x), (cb0[15].y * r0.x + r6.y), (cb0[15].w * r0.x + r6.z));
            r6.xyz = float3((cb0[17].x * r0.z + r6.x), (cb0[17].y * r0.z + r6.y), (cb0[17].w * r0.z + r6.z));
            r6.xyz = float3((r6.x + cb0[18].x), (r6.y + cb0[18].y), (r6.z + cb0[18].w));
            r7.xyz = float3((r5.y * cb0[16].x), (r5.y * cb0[16].y), (r5.y * cb0[16].w));
            r7.xyz = float3((cb0[15].x * r5.x + r7.x), (cb0[15].y * r5.x + r7.y), (cb0[15].w * r5.x + r7.z));
            r7.xyz = float3((cb0[17].x * r5.z + r7.x), (cb0[17].y * r5.z + r7.y), (cb0[17].w * r5.z + r7.z));
            r7.xyz = float3((r7.x + cb0[18].x), (r7.y + cb0[18].y), (r7.z + cb0[18].w));
            r1.w = (1.0 / r6.z);
            r2.w = (1.0 / r7.z);
            r4.zw = float2((r1.w * r6.y), (r1.w * r6.x));
            r6.zw = float2((r2.w * r7.x), (r2.w * r7.y));
            r8.xyz = float3((r0.x * r1.w), (r0.y * r1.w), (r0.z * r1.w));
            r5.xyz = float3((r2.w * r5.x), (r2.w * r5.y), (r2.w * r5.z));
            r7.zw = float2((cb0[19].y + -0.5), (cb0[19].x + -0.5));
            r9.xy = float2(asfloat((((r7.z) < (r6.w)) ? 0xFFFFFFFFu : 0u)), asfloat((((r7.w) < (r6.z)) ? 0xFFFFFFFFu : 0u)));
            r9.zw = float2(asfloat((((r6.w) < (0.5)) ? 0xFFFFFFFFu : 0u)), asfloat((((r6.z) < (0.5)) ? 0xFFFFFFFFu : 0u)));
            r9.zw = float2(asfloat((asuint(r9.z) | asuint(r9.x))), asfloat((asuint(r9.w) | asuint(r9.y))));
            r7.zw = float2(((asuint(r9.x) != 0u) ? -(r7.z) : -0.5), ((asuint(r9.y) != 0u) ? -(r7.w) : -0.5));
            r7.zw = float2((r7.y * r2.w + r7.z), (r7.x * r2.w + r7.w));
            r7.xy = float2((r7.y * r2.w + -(r4.z)), (r7.x * r2.w + -(r4.w)));
            r7.xy = float2((r7.z / r7.x), (r7.w / r7.y));
            r3.w = asfloat((asuint(r7.x) & asuint(r9.z)));
            r5.w = max(r7.y, r3.w);
            r3.w = ((asuint(r9.w) != 0u) ? r5.w : r3.w);
            r7.xy = float2((r6.x * r1.w + -(r6.z)), (r6.y * r1.w + -(r6.w)));
            r6.zw = float2((r3.w * r7.x + r6.z), (r3.w * r7.y + r6.w));
            r5.w = (r1.w + -(r2.w));
            r2.w = (r3.w * r5.w + r2.w);
            r7.xyz = float3((r0.x * r1.w + -(r5.x)), (r0.y * r1.w + -(r5.y)), (r0.z * r1.w + -(r5.z)));
            r5.xyz = float3((r3.w * r7.x + r5.x), (r3.w * r7.y + r5.y), (r3.w * r7.z + r5.z));
            r7.xy = float2((r6.x * r1.w + -(r6.z)), (r6.y * r1.w + -(r6.w)));
            r3.w = ((r7.x * r7.x) + (r7.y * r7.y));
            r3.w = asfloat((((r3.w) < (9.999999747378752e-05)) ? 0xFFFFFFFFu : 0u));
            r7.xy = float2((r6.x * r1.w + 0.009999999776482582), (r6.y * r1.w + 0.009999999776482582));
            r7.xy = float2(((asuint(r3.w) != 0u) ? r7.x : r6.z), ((asuint(r3.w) != 0u) ? r7.y : r6.w));
            r7.zw = float2((-(r6.x) * r1.w + r7.x), (-(r6.y) * r1.w + r7.y));
            r3.w = asfloat((((abs(r7.z)) < (abs(r7.w))) ? 0xFFFFFFFFu : 0u));
            r4.zw = float2(((asuint(r3.w) != 0u) ? r4.z : r4.w), ((asuint(r3.w) != 0u) ? r4.w : r4.z));
            r6.xyz = float3(((asuint(r3.w) != 0u) ? r7.y : r7.x), ((asuint(r3.w) != 0u) ? r7.w : r7.z), ((asuint(r3.w) != 0u) ? r7.z : r7.w));
            r5.w = asfloat((((0.0) < (r6.y)) ? 0xFFFFFFFFu : 0u));
            r6.w = asfloat((((r6.y) < (0.0)) ? 0xFFFFFFFFu : 0u));
            r5.w = asfloat((asuint(-(r5.w)) + asuint(r6.w)));
            r7.x = (float)(asint(r5.w));
            r5.w = (r7.x / r6.y);
            r7.y = (r6.z * r5.w);
            r5.xyz = float3((-(r0.x) * r1.w + r5.x), (-(r0.y) * r1.w + r5.y), (-(r0.z) * r1.w + r5.z));
            r5.xyz = float3((r5.w * r5.x), (r5.w * r5.y), (r5.w * r5.z));
            r0.x = (-(r1.w) + r2.w);
            r0.x = (r5.w * r0.x);
            r0.y = trunc(cb0[22].x);
            r5.xyw = float3((r0.y * r5.x), (r0.y * r5.y), (r0.y * r5.z));
            r2.w = (r0.y * r0.x);
            r6.x = (r6.x * r7.x);
            r6.y = (-(cb0[22].z) + 100000.0);
            r6.y = asfloat((((r0.z) >= (r6.y)) ? 0xFFFFFFFFu : 0u));
            r6.z = asfloat((((100000.0) >= (r0.z)) ? 0xFFFFFFFFu : 0u));
            r6.y = asfloat((asuint(r6.z) & asuint(r6.y)));
            r9.x = r8.z;
            r9.y = r1.w;
            r6.zw = float2(-1.0, -1.0);
            r10.xy = float2(r4.z, r4.w);
            r7.z = 0.0;
            r7.w = r6.y;
            r11.y = r0.z;
            r8.w = r6.y;
            while (true) {
                r9.z = (r7.x * r10.x);
                r9.z = asfloat((((r6.x) >= (r9.z)) ? 0xFFFFFFFFu : 0u));
                r9.w = asfloat((((asint(r7.z)) < (asint(cb0[25].x))) ? 0xFFFFFFFFu : 0u));
                r9.z = asfloat((asuint(r9.w) & asuint(r9.z)));
                r9.w = asfloat(~asuint(r8.w));
                r9.z = asfloat((asuint(r9.w) & asuint(r9.z)));
                if (asuint(r9.z) == 0u) break;
                r9.z = (r5.w * 0.5 + r9.x);
                r9.w = (r2.w * 0.5 + r9.y);
                r11.x = (r9.z / r9.w);
                r9.z = asfloat((((r11.x) < (r11.y)) ? 0xFFFFFFFFu : 0u));
                r9.zw = float2(((asuint(r9.z) != 0u) ? r11.x : r11.y), ((asuint(r9.z) != 0u) ? r11.y : r11.x));
                r6.zw = float2(((asuint(r3.w) != 0u) ? r10.y : r10.x), ((asuint(r3.w) != 0u) ? r10.x : r10.y));
                r10.zw = float2((r4.x * r6.z), (r4.y * r6.w));
                _smp = _CameraDepthTexture.SampleLevel(sampler__CameraDepthTexture, float2(r10.z, r10.w), 0.0);
                r12.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                r10.z = (cb1[7].z * r12.x + cb1[7].w);
                r10.z = (1.0 / r10.z);
                r9.z = asfloat((((-(r10.z)) >= (r9.z)) ? 0xFFFFFFFFu : 0u));
                r10.z = (-(r10.z) + -(cb0[22].z));
                r9.w = asfloat((((r9.w) >= (r10.z)) ? 0xFFFFFFFFu : 0u));
                r7.w = asfloat((asuint(r9.w) & asuint(r9.z)));
                r8.w = ((asuint(r0.w) != 0u) ? r7.w : r9.z);
                r10.xy = float2((r7.x * r0.y + r10.x), (r7.y * r0.y + r10.y));
                r9.x = (r5.z * r0.y + r9.x);
                r9.y = (r0.x * r0.y + r9.y);
                r7.z = asfloat((asuint(r7.z) + asuint(1.401298464324817e-45)));
                r11.y = r11.x;
            }
            r4.z = (-(r5.z) * r0.y + r9.x);
            r0.x = (-(r0.x) * r0.y + r9.y);
            r0.y = (float)(asint(r7.z));
            r4.xy = float2((r5.x * r0.y + r8.x), (r5.y * r0.y + r8.y));
            r0.x = (1.0 / r0.x);
            r5.xy = float2((r6.z / cb0[19].x), (r6.w / cb0[19].y));
            r0.xzw = float3((r4.x * r0.x + -(r1.x)), (r4.y * r0.x + -(r1.y)), (r4.z * r0.x + -(r1.z)));
            r5.z = ((r0.x * r3.x) + (r0.z * r3.y) + (r0.w * r3.z));
            if (asuint(r7.w) != 0u) {
                r0.x = (r0.y + r0.y);
                r0.y = (float)(asint(cb0[25].x));
                r0.x = (r0.x / r0.y);
                r0.x = (r0.x + -1.0);
                r0.x = max(r0.x, 0.0);
                r0.x = (-(r0.x) + 1.0);
                r0.x = (r0.x * r0.x);
                r0.y = (-(r5.z) + cb0[22].y);
                r0.y = saturate((r0.y / cb0[26].y));
                r0.x = (r0.y * r0.x);
                r0.y = ((r3.x * r2.x) + (r3.y * r2.y) + (r3.z * r2.z));
                r0.y = log2(abs(r0.y));
                r0.y = (r0.y * cb0[23].x);
                r0.y = exp2(r0.y);
                r0.z = (-(cb0[22].w) + 1.0);
                r0.w = (-(r0.y) + 1.0);
                r0.y = (r0.z * r0.w + r0.y);
                r0.y = max(r0.y, 0.0);
                r0.x = (r0.y * r0.x);
                r0.y = asfloat((((asint(0.0)) < (asint(cb0[23].w))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r0.y) != 0u) {
                    _smp = _CameraGBufferTexture2.SampleLevel(sampler__CameraGBufferTexture2, float2(r5.x, r5.y), 0.0);
                    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    r0.yzw = float3((r1.x * 2.0 + -1.0), (r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0));
                    r1.xyz = float3((r3.y * cb0[12].x), (r3.y * cb0[12].y), (r3.y * cb0[12].z));
                    r1.xyz = float3((cb0[11].x * r3.x + r1.x), (cb0[11].y * r3.x + r1.y), (cb0[11].z * r3.x + r1.z));
                    r1.xyz = float3((cb0[13].x * r3.z + r1.x), (cb0[13].y * r3.z + r1.y), (cb0[13].z * r3.z + r1.z));
                    r0.y = ((r0.y * r1.x) + (r0.z * r1.y) + (r0.w * r1.z));
                    r0.y = asfloat((((0.0) < (r0.y)) ? 0xFFFFFFFFu : 0u));
                    r0.x = ((asuint(r0.y) != 0u) ? 0.0 : r0.x);
                }
            } else {
                r0.x = 0.0;
            }
            r0.yz = float2((-(r5.x) + 1.0), (-(r5.y) + 1.0));
            r0.y = min(r0.z, r0.y);
            r0.z = min(r5.x, r5.x);
            r0.y = min(r0.z, r0.y);
            r0.z = (cb0[24].w * 0.10000000149011612 + 0.0010000000474974513);
            r0.y = saturate((r0.y / r0.z));
            r0.y = log2(r0.y);
            r0.y = (r0.y * 0.20000000298023224);
            r0.y = exp2(r0.y);
            r0.y = (r0.y * r0.y);
            o0.w = (r0.x * r0.y);
            o0.xyz = float3(r5.x, r5.y, r5.z);
        } else {
            o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
        }
    } else {
        o0.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    }
    return o0;
}

            ENDCG
        }

        // 1: Composite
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
float4 _MainTex_TexelSize;
float4 _ProjInfo;
float4x4 _CameraToWorldMatrix;
int _AdditiveReflection;
float _SSRMultiplier;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
Texture2D _CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture1;
Texture2D _FinalReflectionTexture;
SamplerState sampler__FinalReflectionTexture;
Texture2D _CameraReflectionsTexture;
SamplerState sampler__CameraReflectionsTexture;
Texture2D _CameraGBufferTexture0;
SamplerState sampler__CameraGBufferTexture0;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 cb0[27];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_ProjInfo.x, _ProjInfo.y, _ProjInfo.z, _ProjInfo.w);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(_CameraToWorldMatrix[0][0], _CameraToWorldMatrix[1][0], _CameraToWorldMatrix[2][0], _CameraToWorldMatrix[3][0]);
    cb0[12] = float4(_CameraToWorldMatrix[0][1], _CameraToWorldMatrix[1][1], _CameraToWorldMatrix[2][1], _CameraToWorldMatrix[3][1]);
    cb0[13] = float4(_CameraToWorldMatrix[0][2], _CameraToWorldMatrix[1][2], _CameraToWorldMatrix[2][2], _CameraToWorldMatrix[3][2]);
    cb0[14] = float4(_CameraToWorldMatrix[0][3], _CameraToWorldMatrix[1][3], _CameraToWorldMatrix[2][3], _CameraToWorldMatrix[3][3]);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[24] = float4(0.0, 0.0, (float)(_AdditiveReflection), 0.0);
    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[26] = float4(_SSRMultiplier, 0.0, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    r0.xy = float2((i.f_TEXCOORD1.z * cb0[4].z), (i.f_TEXCOORD1.w * cb0[4].w));
    r0.xy = float2((r0.x * cb0[6].x + cb0[6].z), (r0.y * cb0[6].y + cb0[6].w));
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.z = (cb1[7].z * r1.x + cb1[7].w);
    r0.z = (1.0 / r0.z);
    r1.z = -(r0.z);
    r1.xy = float2((r0.x * r1.z), (r0.y * r1.z));
    r0.x = ((r1.x * r1.x) + (r1.y * r1.y) + (r1.z * r1.z));
    r0.x = rsqrt(r0.x);
    r0.xyz = float3((r0.x * r1.x), (r0.x * r1.y), (r0.x * r1.z));
    r1.xyz = float3((r0.y * cb0[12].x), (r0.y * cb0[12].y), (r0.y * cb0[12].z));
    r0.xyw = float3((cb0[11].x * r0.x + r1.x), (cb0[11].y * r0.x + r1.y), (cb0[11].z * r0.x + r1.z));
    r0.xyz = float3((cb0[13].x * r0.z + r0.x), (cb0[13].y * r0.z + r0.y), (cb0[13].z * r0.z + r0.w));
    _smp = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyz = float3((r1.x * 2.0 + -1.0), (r1.y * 2.0 + -1.0), (r1.z * 2.0 + -1.0));
    r0.x = ((r1.x * -(r0.x)) + (r1.y * -(r0.y)) + (r1.z * -(r0.z)));
    r0.x = (-abs(r0.x) + 1.0);
    r0.y = (r0.x * r0.x);
    r0.y = (r0.y * r0.y);
    r0.x = (r0.x * r0.y);
    _smp = _CameraGBufferTexture1.Sample(sampler__CameraGBufferTexture1, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = max(r1.y, r1.x);
    r0.y = max(r1.z, r0.y);
    r0.y = (-(r0.y) + 1.0);
    r0.y = (-(r0.y) + 1.0);
    r0.y = saturate((r0.y + r1.w));
    r0.yzw = float3((-(r1.x) + r0.y), (-(r1.y) + r0.y), (-(r1.z) + r0.y));
    r0.xyz = float3((r0.x * r0.y + r1.x), (r0.x * r0.z + r1.y), (r0.x * r0.w + r1.z));
    r0.w = (-(r1.w) + 1.0);
    r0.w = (r0.w * r0.w);
    r0.w = max(r0.w, 0.0020000000949949026);
    r0.w = (r0.w * r0.w + 1.0);
    r0.w = (1.0 / r0.w);
    _smp = _FinalReflectionTexture.Sample(sampler__FinalReflectionTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.w, _smp.x, _smp.y, _smp.z);
    r1.yzw = float3((r0.w * r1.y), (r0.w * r1.z), (r0.w * r1.w));
    r1.x = saturate(r1.x);
    r0.xyz = float3((r0.x * r1.y), (r0.y * r1.z), (r0.z * r1.w));
    r1.yzw = float3((r0.x * cb0[26].x), (r0.y * cb0[26].x), (r0.z * cb0[26].x));
    r1.yzw = float3((r1.x * r1.y), (r1.x * r1.z), (r1.x * r1.w));
    _smp = _CameraReflectionsTexture.Sample(sampler__CameraReflectionsTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x * cb0[26].x + -(r2.x)), (r0.y * cb0[26].x + -(r2.y)), (r0.z * cb0[26].x + -(r2.z)));
    r0.xyz = float3((r1.x * r0.x + r2.x), (r1.x * r0.y + r2.y), (r1.x * r0.z + r2.z));
    r0.xyz = float3(((asuint(cb0[24].z) != 0u) ? r1.y : r0.x), ((asuint(cb0[24].z) != 0u) ? r1.z : r0.y), ((asuint(cb0[24].z) != 0u) ? r1.w : r0.z));
    _smp = _CameraGBufferTexture0.Sample(sampler__CameraGBufferTexture0, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x * r1.w), (r0.y * r1.w), (r0.z * r1.w));
    r2.w = 0.0;
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.x, i.f_TEXCOORD1.y));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.xyzw = float4((-(r2.x) + r1.x), (-(r2.y) + r1.y), (-(r2.z) + r1.z), (-(r2.w) + r1.w));
    r2.xyzw = float4(max(r2.x, 0.0), max(r2.y, 0.0), max(r2.z, 0.0), max(r2.w, 0.0));
    r1.xyzw = float4(((asuint(cb0[24].z) != 0u) ? r1.x : r2.x), ((asuint(cb0[24].z) != 0u) ? r1.y : r2.y), ((asuint(cb0[24].z) != 0u) ? r1.z : r2.z), ((asuint(cb0[24].z) != 0u) ? r1.w : r2.w));
    r0.w = 0.0;
    o0.xyzw = float4((r0.x + r1.x), (r0.y + r1.y), (r0.z + r1.z), (r0.w + r1.w));
    return o0;
}

            ENDCG
        }

        // 2: GBlur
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
float4 _MainTex_TexelSize;
int _HighlightSuppression;
float4 _Axis;
Texture2D _NormalAndRoughnessTexture;
SamplerState sampler__NormalAndRoughnessTexture;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[34];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[27] = float4((float)(_HighlightSuppression), 0.0, 0.0, 0.0);
    cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[33] = float4(_Axis.x, _Axis.y, _Axis.z, _Axis.w);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.xyz = float3((r0.x * 2.0 + -1.0), (r0.y * 2.0 + -1.0), (r0.z * 2.0 + -1.0));
    r1.xy = float2((cb0[4].x * cb0[33].x), (cb0[4].y * cb0[33].y));
    r2.xyzw = float4((r1.x * -8.0 + i.f_TEXCOORD1.z), (r1.y * -8.0 + i.f_TEXCOORD1.w), (r1.x * -6.0 + i.f_TEXCOORD1.z), (r1.y * -6.0 + i.f_TEXCOORD1.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.x, r2.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = (r3.w * 0.05249999836087227);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r2.x, r2.y));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r4.xyz = float3((r4.x * 2.0 + -1.0), (r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0));
    r1.z = saturate(((r0.x * r4.x) + (r0.y * r4.y) + (r0.z * r4.z)));
    r1.w = (r0.w * r1.z);
    r4.xyz = float3((r3.x + 1.0), (r3.y + 1.0), (r3.z + 1.0));
    r4.xyz = float3((r3.x / r4.x), (r3.y / r4.y), (r3.z / r4.z));
    r3.xyz = float3(((asuint(cb0[27].x) != 0u) ? r4.x : r3.x), ((asuint(cb0[27].x) != 0u) ? r4.y : r3.y), ((asuint(cb0[27].x) != 0u) ? r4.z : r3.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r2.z, r2.w));
    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.x = (r4.w * 0.07500000298023224);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r2.z, r2.w));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yzw = float3((r5.x * 2.0 + -1.0), (r5.y * 2.0 + -1.0), (r5.z * 2.0 + -1.0));
    r2.y = saturate(((r0.x * r2.y) + (r0.y * r2.z) + (r0.z * r2.w)));
    r2.x = (r2.y * r2.x);
    r0.w = (r0.w * r1.z + r2.x);
    r2.yzw = float3((r4.x + 1.0), (r4.y + 1.0), (r4.z + 1.0));
    r2.yzw = float3((r4.x / r2.y), (r4.y / r2.z), (r4.z / r2.w));
    r4.xyz = float3(((asuint(cb0[27].x) != 0u) ? r2.y : r4.x), ((asuint(cb0[27].x) != 0u) ? r2.z : r4.y), ((asuint(cb0[27].x) != 0u) ? r2.w : r4.z));
    r5.xyzw = float4((r1.x * -4.0 + i.f_TEXCOORD1.z), (r1.y * -4.0 + i.f_TEXCOORD1.w), (r1.x * -2.0 + i.f_TEXCOORD1.z), (r1.y * -2.0 + i.f_TEXCOORD1.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r5.x, r5.y));
    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = (r6.w * 0.10999999940395355);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r5.x, r5.y));
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r2.yzw = float3((r7.x * 2.0 + -1.0), (r7.y * 2.0 + -1.0), (r7.z * 2.0 + -1.0));
    r2.y = saturate(((r0.x * r2.y) + (r0.y * r2.z) + (r0.z * r2.w)));
    r2.z = (r1.z * r2.y);
    r0.w = (r1.z * r2.y + r0.w);
    r7.xyz = float3((r6.x + 1.0), (r6.y + 1.0), (r6.z + 1.0));
    r7.xyz = float3((r6.x / r7.x), (r6.y / r7.y), (r6.z / r7.z));
    r6.xyz = float3(((asuint(cb0[27].x) != 0u) ? r7.x : r6.x), ((asuint(cb0[27].x) != 0u) ? r7.y : r6.y), ((asuint(cb0[27].x) != 0u) ? r7.z : r6.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r5.z, r5.w));
    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = (r7.w * 0.15000000596046448);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r5.z, r5.w));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r5.xyz = float3((r5.x * 2.0 + -1.0), (r5.y * 2.0 + -1.0), (r5.z * 2.0 + -1.0));
    r2.y = saturate(((r0.x * r5.x) + (r0.y * r5.y) + (r0.z * r5.z)));
    r2.w = (r1.z * r2.y);
    r0.w = (r1.z * r2.y + r0.w);
    r5.xyz = float3((r7.x + 1.0), (r7.y + 1.0), (r7.z + 1.0));
    r5.xyz = float3((r7.x / r5.x), (r7.y / r5.y), (r7.z / r5.z));
    r7.xyz = float3(((asuint(cb0[27].x) != 0u) ? r5.x : r7.x), ((asuint(cb0[27].x) != 0u) ? r5.y : r7.y), ((asuint(cb0[27].x) != 0u) ? r5.z : r7.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = (r5.w * 0.22499999403953552);
    r2.y = ((r0.x * r0.x) + (r0.y * r0.y) + (r0.z * r0.z));
    r2.y = min(r2.y, 1.0);
    r8.x = (r1.z * r2.y);
    r0.w = (r1.z * r2.y + r0.w);
    r8.yzw = float3((r5.x + 1.0), (r5.y + 1.0), (r5.z + 1.0));
    r8.yzw = float3((r5.x / r8.y), (r5.y / r8.z), (r5.z / r8.w));
    r5.xyz = float3(((asuint(cb0[27].x) != 0u) ? r8.y : r5.x), ((asuint(cb0[27].x) != 0u) ? r8.z : r5.y), ((asuint(cb0[27].x) != 0u) ? r8.w : r5.z));
    r8.yz = float2((r1.x * 2.0 + i.f_TEXCOORD1.z), (r1.y * 2.0 + i.f_TEXCOORD1.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r8.y, r8.z));
    r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = (r9.w * 0.15000000596046448);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r8.y, r8.z));
    r10.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r8.yzw = float3((r10.x * 2.0 + -1.0), (r10.y * 2.0 + -1.0), (r10.z * 2.0 + -1.0));
    r2.y = saturate(((r0.x * r8.y) + (r0.y * r8.z) + (r0.z * r8.w)));
    r8.y = (r1.z * r2.y);
    r0.w = (r1.z * r2.y + r0.w);
    r10.xyz = float3((r9.x + 1.0), (r9.y + 1.0), (r9.z + 1.0));
    r10.xyz = float3((r9.x / r10.x), (r9.y / r10.y), (r9.z / r10.z));
    r9.xyz = float3(((asuint(cb0[27].x) != 0u) ? r10.x : r9.x), ((asuint(cb0[27].x) != 0u) ? r10.y : r9.y), ((asuint(cb0[27].x) != 0u) ? r10.z : r9.z));
    r10.xyzw = float4((r1.x * 4.0 + i.f_TEXCOORD1.z), (r1.y * 4.0 + i.f_TEXCOORD1.w), (r1.x * 6.0 + i.f_TEXCOORD1.z), (r1.y * 6.0 + i.f_TEXCOORD1.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r10.x, r10.y));
    r11.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = (r11.w * 0.10999999940395355);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r10.x, r10.y));
    r12.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r12.xyz = float3((r12.x * 2.0 + -1.0), (r12.y * 2.0 + -1.0), (r12.z * 2.0 + -1.0));
    r2.y = saturate(((r0.x * r12.x) + (r0.y * r12.y) + (r0.z * r12.z)));
    r8.z = (r1.z * r2.y);
    r0.w = (r1.z * r2.y + r0.w);
    r12.xyz = float3((r11.x + 1.0), (r11.y + 1.0), (r11.z + 1.0));
    r12.xyz = float3((r11.x / r12.x), (r11.y / r12.y), (r11.z / r12.z));
    r11.xyz = float3(((asuint(cb0[27].x) != 0u) ? r12.x : r11.x), ((asuint(cb0[27].x) != 0u) ? r12.y : r11.y), ((asuint(cb0[27].x) != 0u) ? r12.z : r11.z));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r10.z, r10.w));
    r12.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = (r12.w * 0.07500000298023224);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r10.z, r10.w));
    r10.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r10.xyz = float3((r10.x * 2.0 + -1.0), (r10.y * 2.0 + -1.0), (r10.z * 2.0 + -1.0));
    r2.y = saturate(((r0.x * r10.x) + (r0.y * r10.y) + (r0.z * r10.z)));
    r8.w = (r1.z * r2.y);
    r0.w = (r1.z * r2.y + r0.w);
    r10.xyz = float3((r12.x + 1.0), (r12.y + 1.0), (r12.z + 1.0));
    r10.xyz = float3((r12.x / r10.x), (r12.y / r10.y), (r12.z / r10.z));
    r12.xyz = float3(((asuint(cb0[27].x) != 0u) ? r10.x : r12.x), ((asuint(cb0[27].x) != 0u) ? r10.y : r12.y), ((asuint(cb0[27].x) != 0u) ? r10.z : r12.z));
    r1.xy = float2((r1.x * 8.0 + i.f_TEXCOORD1.z), (r1.y * 8.0 + i.f_TEXCOORD1.w));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r10.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.z = (r10.w * 0.05249999836087227);
    _smp = _NormalAndRoughnessTexture.Sample(sampler__NormalAndRoughnessTexture, float2(r1.x, r1.y));
    r13.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r13.xyz = float3((r13.x * 2.0 + -1.0), (r13.y * 2.0 + -1.0), (r13.z * 2.0 + -1.0));
    r0.x = saturate(((r0.x * r13.x) + (r0.y * r13.y) + (r0.z * r13.z)));
    r0.y = (r0.x * r1.z);
    r0.x = (r1.z * r0.x + r0.w);
    r1.xyz = float3((r10.x + 1.0), (r10.y + 1.0), (r10.z + 1.0));
    r1.xyz = float3((r10.x / r1.x), (r10.y / r1.y), (r10.z / r1.z));
    r10.xyz = float3(((asuint(cb0[27].x) != 0u) ? r1.x : r10.x), ((asuint(cb0[27].x) != 0u) ? r1.y : r10.y), ((asuint(cb0[27].x) != 0u) ? r1.z : r10.z));
    r0.z = asfloat((((0.009999999776482582) < (r0.x)) ? 0xFFFFFFFFu : 0u));
    if (asuint(r0.z) != 0u) {
        r13.xyzw = float4((r2.x * r4.x), (r2.x * r4.y), (r2.x * r4.z), (r2.x * r4.w));
        r1.xyzw = float4((r3.x * r1.w + r13.x), (r3.y * r1.w + r13.y), (r3.z * r1.w + r13.z), (r3.w * r1.w + r13.w));
        r1.xyzw = float4((r6.x * r2.z + r1.x), (r6.y * r2.z + r1.y), (r6.z * r2.z + r1.z), (r6.w * r2.z + r1.w));
        r1.xyzw = float4((r7.x * r2.w + r1.x), (r7.y * r2.w + r1.y), (r7.z * r2.w + r1.z), (r7.w * r2.w + r1.w));
        r1.xyzw = float4((r5.x * r8.x + r1.x), (r5.y * r8.x + r1.y), (r5.z * r8.x + r1.z), (r5.w * r8.x + r1.w));
        r1.xyzw = float4((r9.x * r8.y + r1.x), (r9.y * r8.y + r1.y), (r9.z * r8.y + r1.z), (r9.w * r8.y + r1.w));
        r1.xyzw = float4((r11.x * r8.z + r1.x), (r11.y * r8.z + r1.y), (r11.z * r8.z + r1.z), (r11.w * r8.z + r1.w));
        r1.xyzw = float4((r12.x * r8.w + r1.x), (r12.y * r8.w + r1.y), (r12.z * r8.w + r1.z), (r12.w * r8.w + r1.w));
        r1.xyzw = float4((r10.x * r0.y + r1.x), (r10.y * r0.y + r1.y), (r10.z * r0.y + r1.z), (r10.w * r0.y + r1.w));
        r0.x = (1.0 / r0.x);
        r0.y = max(r0.x, 2.0);
        r0.y = sqrt(r0.y);
        r0.y = (r0.y * r1.w);
        o0.w = min(r0.y, 1.0);
        r0.yzw = float3((r0.x * r1.x), (r0.x * r1.y), (r0.x * r1.z));
        r1.xyz = float3((-(r1.x) * r0.x + 1.0), (-(r1.y) * r0.x + 1.0), (-(r1.z) * r0.x + 1.0));
        r1.xyz = float3((r0.y / r1.x), (r0.z / r1.y), (r0.w / r1.z));
        o0.xyz = float3(((asuint(cb0[27].x) != 0u) ? r1.x : r0.y), ((asuint(cb0[27].x) != 0u) ? r1.y : r0.z), ((asuint(cb0[27].x) != 0u) ? r1.z : r0.w));
        return o0;
    } else {
        r0.xyz = float3((r3.x + r4.x), (r3.y + r4.y), (r3.z + r4.z));
        r0.xyz = float3((r6.x + r0.x), (r6.y + r0.y), (r6.z + r0.z));
        r0.xyz = float3((r7.x + r0.x), (r7.y + r0.y), (r7.z + r0.z));
        r0.xyz = float3((r5.x + r0.x), (r5.y + r0.y), (r5.z + r0.z));
        r0.xyz = float3((r9.x + r0.x), (r9.y + r0.y), (r9.z + r0.z));
        r0.xyz = float3((r11.x + r0.x), (r11.y + r0.y), (r11.z + r0.z));
        r0.xyz = float3((r12.x + r0.x), (r12.y + r0.y), (r12.z + r0.z));
        r0.xyz = float3((r10.x + r0.x), (r10.y + r0.y), (r10.z + r0.z));
        r1.xyz = float3((r0.x * 0.1111111119389534), (r0.y * 0.1111111119389534), (r0.z * 0.1111111119389534));
        r0.xyz = float3((-(r0.x) * 0.1111111119389534 + 1.0), (-(r0.y) * 0.1111111119389534 + 1.0), (-(r0.z) * 0.1111111119389534 + 1.0));
        r0.xyz = float3((r1.x / r0.x), (r1.y / r0.y), (r1.z / r0.z));
        o0.xyz = float3(((asuint(cb0[27].x) != 0u) ? r0.x : r1.x), ((asuint(cb0[27].x) != 0u) ? r0.y : r1.y), ((asuint(cb0[27].x) != 0u) ? r0.z : r1.z));
        o0.w = 0.0;
        return o0;
    }
    return o0;
}

            ENDCG
        }

        // 3: CompositeSSR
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
float4 _MainTex_TexelSize;
float4 _ProjInfo;
float4x4 _WorldToCameraMatrix;
float2 _ReflectionBufferSize;
int _HalfResolution;
float _ScreenEdgeFading;
int _BilateralUpsampling;
float _PixelsPerMeterAtOneMeter;
Texture2D _CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture1;
Texture2D _HitPointTexture;
SamplerState sampler__HitPointTexture;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
Texture2D _ReflectionTexture0;
SamplerState sampler__ReflectionTexture0;
Texture2D _ReflectionTexture1;
SamplerState sampler__ReflectionTexture1;
Texture2D _ReflectionTexture2;
SamplerState sampler__ReflectionTexture2;
Texture2D _ReflectionTexture3;
SamplerState sampler__ReflectionTexture3;
Texture2D _ReflectionTexture4;
SamplerState sampler__ReflectionTexture4;
Texture2D _NormalAndRoughnessTexture;
SamplerState sampler__NormalAndRoughnessTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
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
    float4 cb0[28];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(_ProjInfo.x, _ProjInfo.y, _ProjInfo.z, _ProjInfo.w);
    cb0[7] = float4(_WorldToCameraMatrix[0][0], _WorldToCameraMatrix[1][0], _WorldToCameraMatrix[2][0], _WorldToCameraMatrix[3][0]);
    cb0[8] = float4(_WorldToCameraMatrix[0][1], _WorldToCameraMatrix[1][1], _WorldToCameraMatrix[2][1], _WorldToCameraMatrix[3][1]);
    cb0[9] = float4(_WorldToCameraMatrix[0][2], _WorldToCameraMatrix[1][2], _WorldToCameraMatrix[2][2], _WorldToCameraMatrix[3][2]);
    cb0[10] = float4(_WorldToCameraMatrix[0][3], _WorldToCameraMatrix[1][3], _WorldToCameraMatrix[2][3], _WorldToCameraMatrix[3][3]);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, _ReflectionBufferSize.x, _ReflectionBufferSize.y);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[23] = float4(0.0, 0.0, (float)(_HalfResolution), 0.0);
    cb0[24] = float4(0.0, 0.0, 0.0, _ScreenEdgeFading);
    cb0[25] = float4(0.0, (float)(_BilateralUpsampling), 0.0, 0.0);
    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[27] = float4(0.0, _PixelsPerMeterAtOneMeter, 0.0, 0.0);
    float4 cb1[8];
    cb1[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb1[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb1[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb1[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb1[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb1[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb1[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb1[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _CameraGBufferTexture1.Sample(sampler__CameraGBufferTexture1, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (-(r0.w) + 1.0);
    _smp = _HitPointTexture.Sample(sampler__HitPointTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.y = (cb1[7].z * r2.x + cb1[7].w);
    r0.y = (1.0 / r0.y);
    r2.z = -(r0.y);
    r0.yz = float2((i.f_TEXCOORD1.z * cb0[4].z), (i.f_TEXCOORD1.w * cb0[4].w));
    r0.yz = float2((r0.y * cb0[6].x + cb0[6].z), (r0.z * cb0[6].y + cb0[6].w));
    r2.xy = float2((r2.z * r0.y), (r2.z * r0.z));
    _smp = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.yzw = float3((r3.x * 2.0 + -1.0), (r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0));
    r1.xyw = float3((r0.z * cb0[8].x), (r0.z * cb0[8].y), (r0.z * cb0[8].z));
    r1.xyw = float3((cb0[7].x * r0.y + r1.x), (cb0[7].y * r0.y + r1.y), (cb0[7].z * r0.y + r1.w));
    r0.yzw = float3((cb0[9].x * r0.w + r1.x), (cb0[9].y * r0.w + r1.y), (cb0[9].z * r0.w + r1.w));
    r1.x = ((r2.x * r2.x) + (r2.y * r2.y) + (r2.z * r2.z));
    r1.x = rsqrt(r1.x);
    r1.xyw = float3((r1.x * r2.x), (r1.x * r2.y), (r1.x * r2.z));
    r2.x = ((r0.y * -(r1.x)) + (r0.z * -(r1.y)) + (r0.w * -(r1.w)));
    r2.x = (r2.x + r2.x);
    r0.yzw = float3((r0.y * r2.x + r1.x), (r0.z * r2.x + r1.y), (r0.w * r2.x + r1.w));
    r0.y = ((r0.y * r0.y) + (r0.z * r0.z) + (r0.w * r0.w));
    r0.y = rsqrt(r0.y);
    r0.y = (r0.y * r0.w);
    r0.y = (r0.y * r1.z + r2.z);
    r0.z = log2(r0.x);
    r0.z = (r0.z * 1.3333333730697632);
    r0.z = exp2(r0.z);
    r0.z = (r1.z * r0.z);
    r0.z = (r0.z * cb0[27].y);
    r0.y = (r0.z / r0.y);
    r0.z = asfloat((((asint(cb0[23].z)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
    r0.w = (r0.y * 0.5);
    r0.y = ((asuint(r0.z) != 0u) ? r0.w : r0.y);
    r0.y = (r0.y + 15.0);
    r0.y = (r0.y * 0.0625);
    r0.y = log2(r0.y);
    r0.y = min(r0.y, 4.0);
    r0.y = max(r0.y, 0.0);
    r0.z = asfloat((int)(r0.y));
    r0.w = asfloat((asuint(r0.z) + asuint(1.401298464324817e-45)));
    r0.w = asfloat(min(asint(r0.w), asint(5.605193857299268e-45)));
    r1.x = trunc(r0.y);
    r0.y = (r0.y + -(r1.x));
    r1.x = asfloat((((asint(cb0[25].y)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
    if (asuint(r1.x) != 0u) {
        r1.x = (float)(asint(-(r0.z)));
        r1.x = exp2(r1.x);
        r1.xyzw = float4((r1.x * cb0[19].z), (r1.x * cb0[19].w), (r1.x * cb0[19].z), (r1.x * cb0[19].w));
        r1.xyzw = float4(floor(r1.x), floor(r1.y), floor(r1.z), floor(r1.w));
        r2.xyzw = float4((i.f_TEXCOORD1.z * r1.z + -0.5), (i.f_TEXCOORD1.w * r1.w + -0.5), (i.f_TEXCOORD1.z * r1.z + -0.5), (i.f_TEXCOORD1.w * r1.w + -0.5));
        r2.xyzw = float4(floor(r2.x), floor(r2.y), floor(r2.z), floor(r2.w));
        r2.xyzw = float4((r2.x + 1.5), (r2.y + 0.5), (r2.z + 0.5), (r2.w + 1.5));
        r3.xyzw = float4((1.0 / r1.x), (1.0 / r1.y), (1.0 / r1.z), (1.0 / r1.w));
        r3.xyzw = float4((r2.x * r3.x), (r2.y * r3.y), (r2.z * r3.z), (r2.w * r3.w));
        if (asuint(r0.z) == 0u) {
            _smp = _ReflectionTexture0.SampleLevel(sampler__ReflectionTexture0, float2(r3.z, r3.y), 0.0);
            r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            _smp = _ReflectionTexture0.SampleLevel(sampler__ReflectionTexture0, float2(r3.x, r3.y), 0.0);
            r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            _smp = _ReflectionTexture0.SampleLevel(sampler__ReflectionTexture0, float2(r3.z, r3.w), 0.0);
            r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            _smp = _ReflectionTexture0.SampleLevel(sampler__ReflectionTexture0, float2(r3.x, r3.w), 0.0);
            r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r1.x = asfloat((((asint(r0.z)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
            if (asuint(r1.x) != 0u) {
                _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r3.z, r3.y), 0.0);
                r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r1.y = asfloat((((asint(r0.z)) == (asint(2.802596928649634e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r1.y) != 0u) {
                    _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r3.z, r3.y), 0.0);
                    r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    r1.y = asfloat((((asint(r0.z)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                    if (asuint(r1.y) != 0u) {
                        _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r3.z, r3.y), 0.0);
                        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    } else {
                        _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r3.z, r3.y), 0.0);
                        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    }
                }
            }
            if (asuint(r1.x) != 0u) {
                _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r3.x, r3.y), 0.0);
                r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r1.y = asfloat((((asint(r0.z)) == (asint(2.802596928649634e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r1.y) != 0u) {
                    _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r3.x, r3.y), 0.0);
                    r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    r1.y = asfloat((((asint(r0.z)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                    if (asuint(r1.y) != 0u) {
                        _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r3.x, r3.y), 0.0);
                        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    } else {
                        _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r3.x, r3.y), 0.0);
                        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    }
                }
            }
            if (asuint(r1.x) != 0u) {
                _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r3.z, r3.w), 0.0);
                r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r1.y = asfloat((((asint(r0.z)) == (asint(2.802596928649634e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r1.y) != 0u) {
                    _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r3.z, r3.w), 0.0);
                    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    r1.y = asfloat((((asint(r0.z)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                    if (asuint(r1.y) != 0u) {
                        _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r3.z, r3.w), 0.0);
                        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    } else {
                        _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r3.z, r3.w), 0.0);
                        r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    }
                }
            }
            if (asuint(r1.x) != 0u) {
                _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r3.x, r3.w), 0.0);
                r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r1.x = asfloat((((asint(r0.z)) == (asint(2.802596928649634e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r1.x) != 0u) {
                    _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r3.x, r3.w), 0.0);
                    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    r1.x = asfloat((((asint(r0.z)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                    if (asuint(r1.x) != 0u) {
                        _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r3.x, r3.w), 0.0);
                        r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    } else {
                        _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r3.x, r3.w), 0.0);
                        r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    }
                }
            }
        }
        r1.xy = float2((i.f_TEXCOORD1.z * r1.z + -(r2.z)), (i.f_TEXCOORD1.w * r1.w + -(r2.y)));
        r1.zw = float2((-(r1.y) + 1.0), (-(r1.x) + 1.0));
        r2.x = (r1.z * r1.w);
        r1.zw = float2((r1.z * r1.x), (r1.w * r1.y));
        r1.x = (r1.y * r1.x);
        r8.xyzw = float4((1.0 / cb0[19].z), (1.0 / cb0[19].w), (1.0 / cb0[19].z), (1.0 / cb0[19].w));
        r9.xyzw = float4((r3.z * cb0[19].z + -0.5), (r3.y * cb0[19].w + -0.5), (r3.x * cb0[19].z + -0.5), (r3.w * cb0[19].w + -0.5));
        r9.xyzw = float4(floor(r9.x), floor(r9.y), floor(r9.z), floor(r9.w));
        r9.xyzw = float4((r9.x + 0.5), (r9.y + 0.5), (r9.z + 0.5), (r9.w + 0.5));
        r9.xyzw = float4((r8.x * r9.x), (r8.y * r9.y), (r8.z * r9.z), (r8.w * r9.w));
        r3.xyzw = float4((r3.x * cb0[19].z + -0.5), (r3.y * cb0[19].w + -0.5), (r3.z * cb0[19].z + -0.5), (r3.w * cb0[19].w + -0.5));
        r3.xyzw = float4(floor(r3.x), floor(r3.y), floor(r3.z), floor(r3.w));
        r3.xyzw = float4((r3.x + 0.5), (r3.y + 0.5), (r3.z + 0.5), (r3.w + 0.5));
        r3.xyzw = float4((r8.x * r3.x), (r8.y * r3.y), (r8.z * r3.z), (r8.w * r3.w));
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
        r10.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r2.yzw = float3((r10.x * 2.0 + -1.0), (r10.y * 2.0 + -1.0), (r10.z * 2.0 + -1.0));
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r9.x, r9.y), 0.0);
        r11.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r3.x, r3.y), 0.0);
        r12.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r3.z, r3.w), 0.0);
        r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r9.z, r9.w), 0.0);
        r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r10.xyz = float3((r11.x * 2.0 + -1.0), (r11.y * 2.0 + -1.0), (r11.z * 2.0 + -1.0));
        r11.xyz = float3((r12.x * 2.0 + -1.0), (r12.y * 2.0 + -1.0), (r12.z * 2.0 + -1.0));
        r3.xyz = float3((r3.x * 2.0 + -1.0), (r3.y * 2.0 + -1.0), (r3.z * 2.0 + -1.0));
        r9.xyz = float3((r9.x * 2.0 + -1.0), (r9.y * 2.0 + -1.0), (r9.z * 2.0 + -1.0));
        r1.y = saturate(((r2.y * r10.x) + (r2.z * r10.y) + (r2.w * r10.z)));
        r1.y = (r1.y * r2.x);
        r2.x = saturate(((r2.y * r11.x) + (r2.z * r11.y) + (r2.w * r11.z)));
        r1.z = (r1.z * r2.x);
        r2.x = saturate(((r2.y * r3.x) + (r2.z * r3.y) + (r2.w * r3.z)));
        r1.w = (r1.w * r2.x);
        r2.x = saturate(((r2.y * r9.x) + (r2.z * r9.y) + (r2.w * r9.z)));
        r1.x = (r1.x * r2.x);
        r2.x = (r10.w + -(r11.w));
        r2.x = sqrt(abs(r2.x));
        r2.x = sqrt(r2.x);
        r2.x = (-(r2.x) + 1.0);
        r1.y = (r1.y * r2.x);
        r2.x = (r10.w + -(r12.w));
        r2.x = sqrt(abs(r2.x));
        r2.x = sqrt(r2.x);
        r2.x = (-(r2.x) + 1.0);
        r1.z = (r1.z * r2.x);
        r2.x = (-(r3.w) + r10.w);
        r2.x = sqrt(abs(r2.x));
        r2.x = sqrt(r2.x);
        r2.x = (-(r2.x) + 1.0);
        r1.w = (r1.w * r2.x);
        r2.x = (-(r9.w) + r10.w);
        r2.x = sqrt(abs(r2.x));
        r2.x = sqrt(r2.x);
        r2.x = (-(r2.x) + 1.0);
        r1.x = (r1.x * r2.x);
        r1.xyzw = float4(max(r1.x, 0.0010000000474974513), max(r1.y, 0.0010000000474974513), max(r1.z, 0.0010000000474974513), max(r1.w, 0.0010000000474974513));
        r2.x = (r1.z + r1.y);
        r2.x = (r1.w + r2.x);
        r2.x = (r1.x + r2.x);
        r2.x = (1.0 / r2.x);
        r3.xyzw = float4((r1.z * r5.x), (r1.z * r5.y), (r1.z * r5.z), (r1.z * r5.w));
        r3.xyzw = float4((r4.x * r1.y + r3.x), (r4.y * r1.y + r3.y), (r4.z * r1.y + r3.z), (r4.w * r1.y + r3.w));
        r3.xyzw = float4((r6.x * r1.w + r3.x), (r6.y * r1.w + r3.y), (r6.z * r1.w + r3.z), (r6.w * r1.w + r3.w));
        r1.xyzw = float4((r7.x * r1.x + r3.x), (r7.y * r1.x + r3.y), (r7.z * r1.x + r3.z), (r7.w * r1.x + r3.w));
        r1.xyzw = float4((r2.x * r1.x), (r2.x * r1.y), (r2.x * r1.z), (r2.x * r1.w));
        r2.x = (float)(asint(-(r0.w)));
        r2.x = exp2(r2.x);
        r3.xyzw = float4((r2.x * cb0[19].z), (r2.x * cb0[19].w), (r2.x * cb0[19].z), (r2.x * cb0[19].w));
        r3.xyzw = float4(floor(r3.x), floor(r3.y), floor(r3.z), floor(r3.w));
        r4.xyzw = float4((i.f_TEXCOORD1.z * r3.z + -0.5), (i.f_TEXCOORD1.w * r3.w + -0.5), (i.f_TEXCOORD1.z * r3.z + -0.5), (i.f_TEXCOORD1.w * r3.w + -0.5));
        r4.xyzw = float4(floor(r4.x), floor(r4.y), floor(r4.z), floor(r4.w));
        r4.xyzw = float4((r4.x + 1.5), (r4.y + 0.5), (r4.z + 0.5), (r4.w + 1.5));
        r5.xyzw = float4((1.0 / r3.x), (1.0 / r3.y), (1.0 / r3.z), (1.0 / r3.w));
        r5.xyzw = float4((r4.x * r5.x), (r4.y * r5.y), (r4.z * r5.z), (r4.w * r5.w));
        r2.x = asfloat((((asint(r0.w)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r2.x) != 0u) {
            _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r5.z, r5.y), 0.0);
            r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r5.x, r5.y), 0.0);
            r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r5.z, r5.w), 0.0);
            r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(r5.x, r5.w), 0.0);
            r11.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r2.x = asfloat((((asint(r0.w)) == (asint(2.802596928649634e-45))) ? 0xFFFFFFFFu : 0u));
            if (asuint(r2.x) != 0u) {
                _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r5.z, r5.y), 0.0);
                r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r3.x = asfloat((((asint(r0.w)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r3.x) != 0u) {
                    _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r5.z, r5.y), 0.0);
                    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r5.z, r5.y), 0.0);
                    r6.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                }
            }
            if (asuint(r2.x) != 0u) {
                _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r5.x, r5.y), 0.0);
                r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r3.x = asfloat((((asint(r0.w)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r3.x) != 0u) {
                    _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r5.x, r5.y), 0.0);
                    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r5.x, r5.y), 0.0);
                    r7.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                }
            }
            if (asuint(r2.x) != 0u) {
                _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r5.z, r5.w), 0.0);
                r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r3.x = asfloat((((asint(r0.w)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r3.x) != 0u) {
                    _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r5.z, r5.w), 0.0);
                    r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r5.z, r5.w), 0.0);
                    r9.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                }
            }
            if (asuint(r2.x) != 0u) {
                _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(r5.x, r5.w), 0.0);
                r11.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r2.x = asfloat((((asint(r0.w)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r2.x) != 0u) {
                    _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(r5.x, r5.w), 0.0);
                    r11.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(r5.x, r5.w), 0.0);
                    r11.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                }
            }
        }
        r3.xy = float2((i.f_TEXCOORD1.z * r3.z + -(r4.z)), (i.f_TEXCOORD1.w * r3.w + -(r4.y)));
        r3.zw = float2((-(r3.y) + 1.0), (-(r3.x) + 1.0));
        r2.x = (r3.z * r3.w);
        r3.zw = float2((r3.z * r3.x), (r3.w * r3.y));
        r3.x = (r3.y * r3.x);
        r4.xyzw = float4((r5.z * cb0[19].z + -0.5), (r5.y * cb0[19].w + -0.5), (r5.x * cb0[19].z + -0.5), (r5.w * cb0[19].w + -0.5));
        r4.xyzw = float4(floor(r4.x), floor(r4.y), floor(r4.z), floor(r4.w));
        r4.xyzw = float4((r4.x + 0.5), (r4.y + 0.5), (r4.z + 0.5), (r4.w + 0.5));
        r4.xyzw = float4((r8.x * r4.x), (r8.y * r4.y), (r8.z * r4.z), (r8.w * r4.w));
        r5.xyzw = float4((r5.x * cb0[19].z + -0.5), (r5.y * cb0[19].w + -0.5), (r5.z * cb0[19].z + -0.5), (r5.w * cb0[19].w + -0.5));
        r5.xyzw = float4(floor(r5.x), floor(r5.y), floor(r5.z), floor(r5.w));
        r5.xyzw = float4((r5.x + 0.5), (r5.y + 0.5), (r5.z + 0.5), (r5.w + 0.5));
        r5.xyzw = float4((r8.x * r5.x), (r8.y * r5.y), (r8.z * r5.z), (r8.w * r5.w));
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r4.x, r4.y), 0.0);
        r8.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r5.x, r5.y), 0.0);
        r12.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r5.z, r5.w), 0.0);
        r5.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        _smp = _NormalAndRoughnessTexture.SampleLevel(sampler__NormalAndRoughnessTexture, float2(r4.z, r4.w), 0.0);
        r4.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r8.xyz = float3((r8.x * 2.0 + -1.0), (r8.y * 2.0 + -1.0), (r8.z * 2.0 + -1.0));
        r10.xyz = float3((r12.x * 2.0 + -1.0), (r12.y * 2.0 + -1.0), (r12.z * 2.0 + -1.0));
        r5.xyz = float3((r5.x * 2.0 + -1.0), (r5.y * 2.0 + -1.0), (r5.z * 2.0 + -1.0));
        r4.xyz = float3((r4.x * 2.0 + -1.0), (r4.y * 2.0 + -1.0), (r4.z * 2.0 + -1.0));
        r3.y = saturate(((r2.y * r8.x) + (r2.z * r8.y) + (r2.w * r8.z)));
        r2.x = (r2.x * r3.y);
        r3.y = saturate(((r2.y * r10.x) + (r2.z * r10.y) + (r2.w * r10.z)));
        r3.y = (r3.y * r3.z);
        r3.z = saturate(((r2.y * r5.x) + (r2.z * r5.y) + (r2.w * r5.z)));
        r3.z = (r3.z * r3.w);
        r2.y = saturate(((r2.y * r4.x) + (r2.z * r4.y) + (r2.w * r4.z)));
        r2.y = (r2.y * r3.x);
        r2.z = (-(r8.w) + r10.w);
        r2.z = sqrt(abs(r2.z));
        r2.z = sqrt(r2.z);
        r2.z = (-(r2.z) + 1.0);
        r2.x = (r2.z * r2.x);
        r2.z = (r10.w + -(r12.w));
        r2.z = sqrt(abs(r2.z));
        r2.z = sqrt(r2.z);
        r2.z = (-(r2.z) + 1.0);
        r2.w = (-(r5.w) + r10.w);
        r2.w = sqrt(abs(r2.w));
        r2.w = sqrt(r2.w);
        r2.w = (-(r2.w) + 1.0);
        r2.zw = float2((r2.z * r3.y), (r2.w * r3.z));
        r3.x = (-(r4.w) + r10.w);
        r3.x = sqrt(abs(r3.x));
        r3.x = sqrt(r3.x);
        r3.x = (-(r3.x) + 1.0);
        r2.y = (r2.y * r3.x);
        r2.xyzw = float4(max(r2.x, 0.0010000000474974513), max(r2.y, 0.0010000000474974513), max(r2.z, 0.0010000000474974513), max(r2.w, 0.0010000000474974513));
        r3.x = (r2.z + r2.x);
        r3.x = (r2.w + r3.x);
        r3.x = (r2.y + r3.x);
        r3.x = (1.0 / r3.x);
        r4.xyzw = float4((r2.z * r7.x), (r2.z * r7.y), (r2.z * r7.z), (r2.z * r7.w));
        r4.xyzw = float4((r6.x * r2.x + r4.x), (r6.y * r2.x + r4.y), (r6.z * r2.x + r4.z), (r6.w * r2.x + r4.w));
        r4.xyzw = float4((r9.x * r2.w + r4.x), (r9.y * r2.w + r4.y), (r9.z * r2.w + r4.z), (r9.w * r2.w + r4.w));
        r2.xyzw = float4((r11.x * r2.y + r4.x), (r11.y * r2.y + r4.y), (r11.z * r2.y + r4.z), (r11.w * r2.y + r4.w));
        r2.xyzw = float4((r2.x * r3.x + -(r1.x)), (r2.y * r3.x + -(r1.y)), (r2.z * r3.x + -(r1.z)), (r2.w * r3.x + -(r1.w)));
        r1.xyzw = float4((r0.y * r2.w + r1.w), (r0.y * r2.x + r1.x), (r0.y * r2.y + r1.y), (r0.y * r2.z + r1.z));
        o0.xyz = float3(r1.y, r1.z, r1.w);
    } else {
        if (asuint(r0.z) == 0u) {
            _smp = _ReflectionTexture0.SampleLevel(sampler__ReflectionTexture0, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
            r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r1.y = asfloat((((asint(r0.z)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
            if (asuint(r1.y) != 0u) {
                _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
                r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r1.y = asfloat((((asint(r0.z)) == (asint(2.802596928649634e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r1.y) != 0u) {
                    _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
                    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    r0.z = asfloat((((asint(r0.z)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                    if (asuint(r0.z) != 0u) {
                        _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
                        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    } else {
                        _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
                        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                    }
                }
            }
        }
        r0.z = asfloat((((asint(r0.w)) == (asint(1.401298464324817e-45))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) {
            _smp = _ReflectionTexture1.SampleLevel(sampler__ReflectionTexture1, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
            r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        } else {
            r0.z = asfloat((((asint(r0.w)) == (asint(2.802596928649634e-45))) ? 0xFFFFFFFFu : 0u));
            if (asuint(r0.z) != 0u) {
                _smp = _ReflectionTexture2.SampleLevel(sampler__ReflectionTexture2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
                r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
            } else {
                r0.z = asfloat((((asint(r0.w)) == (asint(4.203895392974451e-45))) ? 0xFFFFFFFFu : 0u));
                if (asuint(r0.z) != 0u) {
                    _smp = _ReflectionTexture3.SampleLevel(sampler__ReflectionTexture3, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
                    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                } else {
                    _smp = _ReflectionTexture4.SampleLevel(sampler__ReflectionTexture4, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w), 0.0);
                    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
                }
            }
        }
        r1.yzw = float3((-(r2.x) + r3.x), (-(r2.y) + r3.y), (-(r2.z) + r3.z));
        o0.xyz = float3((r0.y * r1.y + r2.x), (r0.y * r1.z + r2.y), (r0.y * r1.w + r2.z));
        r1.x = min(r2.w, r3.w);
    }
    r0.y = min(r1.x, 1.0);
    r0.zw = float2((-(i.f_TEXCOORD1.z) + 1.0), (-(i.f_TEXCOORD1.w) + 1.0));
    r0.z = min(r0.w, r0.z);
    r0.z = min(r0.z, i.f_TEXCOORD1.z);
    r0.w = (cb0[24].w * 0.10000000149011612 + 0.0010000000474974513);
    r0.z = saturate((r0.z / r0.w));
    r0.z = log2(r0.z);
    r0.z = (r0.z * 0.20000000298023224);
    r0.z = exp2(r0.z);
    r0.y = (r0.z * r0.y);
    r0.x = saturate((r0.x * 0.30000001192092896));
    r0.x = (-(r0.x) + 1.0);
    o0.w = (r0.x * r0.y);
    return o0;
}

            ENDCG
        }

        // 4: Min mip generation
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
float4 _MainTex_TexelSize;
float2 _ReflectionBufferSize;
int _LastMip;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[35];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, _ReflectionBufferSize.x, _ReflectionBufferSize.y);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[23] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[27] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[28] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[29] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[30] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[31] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[32] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[33] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[34] = float4((float)(_LastMip), 0.0, 0.0, 0.0);
    r0.x = (float)(asint(-(cb0[34].x)));
    r0.x = exp2(r0.x);
    r0.xy = float2((r0.x * cb0[19].z), (r0.x * cb0[19].w));
    r0.xy = float2(floor(r0.x), floor(r0.y));
    r0.zw = float2((i.f_TEXCOORD1.z * r0.x + -0.5), (i.f_TEXCOORD1.w * r0.y + -0.5));
    r0.xy = float2((1.0 / r0.x), (1.0 / r0.y));
    r0.zw = float2(floor(r0.z), floor(r0.w));
    r0.zw = float2((r0.z + 0.5), (r0.w + 0.5));
    r1.xy = float2((r0.x * r0.z), (r0.y * r0.w));
    r1.zw = float2((r0.z * r0.x + r0.x), (r0.w * r0.y + r0.y));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r3.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.z, r1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r1.xyzw = float4(min(r1.x, r3.x), min(r1.y, r3.y), min(r1.z, r3.z), min(r1.w, r3.w));
    r0.xyzw = float4(min(r0.x, r2.x), min(r0.y, r2.y), min(r0.z, r2.z), min(r0.w, r2.w));
    o0.xyzw = float4(min(r0.x, r1.x), min(r0.y, r1.y), min(r0.z, r1.z), min(r0.w, r1.w));
    return o0;
}

            ENDCG
        }

        // 5: Hit point texture to reflection buffer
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
float4 _MainTex_TexelSize;
Texture2D _CameraReflectionsTexture;
SamplerState sampler__CameraReflectionsTexture;
Texture2D _HitPointTexture;
SamplerState sampler__HitPointTexture;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    _smp = _CameraReflectionsTexture.Sample(sampler__CameraReflectionsTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    _smp = _HitPointTexture.Sample(sampler__HitPointTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r1.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.w = asfloat((((0.0) < (r1.w)) ? 0xFFFFFFFFu : 0u));
    _smp = _MainTex.Sample(sampler__MainTex, float2(r1.x, r1.y));
    r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.w = r1.w;
    o0.xyz = float3(((asuint(r0.w) != 0u) ? r2.x : r0.x), ((asuint(r0.w) != 0u) ? r2.y : r0.y), ((asuint(r0.w) != 0u) ? r2.z : r0.z));
    return o0;
}

            ENDCG
        }

        // 6: Pack Bilateral Filter Keys in single buffer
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
float4 _MainTex_TexelSize;
Texture2D _CameraGBufferTexture2;
SamplerState sampler__CameraGBufferTexture2;
Texture2D _CameraGBufferTexture1;
SamplerState sampler__CameraGBufferTexture1;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    _smp = _CameraGBufferTexture2.Sample(sampler__CameraGBufferTexture2, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.xyz = float3(r0.x, r0.y, r0.z);
    _smp = _CameraGBufferTexture1.Sample(sampler__CameraGBufferTexture1, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }

        // 7: Blit depth information as camera space Z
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
float4 _MainTex_TexelSize;
Texture2D _CameraDepthTexture;
SamplerState sampler__CameraDepthTexture;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 cb0[8];
    cb0[0] = float4(_Time.x, _Time.y, _Time.z, _Time.w);
    cb0[1] = float4(_SinTime.x, _SinTime.y, _SinTime.z, _SinTime.w);
    cb0[2] = float4(_CosTime.x, _CosTime.y, _CosTime.z, _CosTime.w);
    cb0[3] = float4(unity_DeltaTime.x, unity_DeltaTime.y, unity_DeltaTime.z, unity_DeltaTime.w);
    cb0[4] = float4(_WorldSpaceCameraPos.x, _WorldSpaceCameraPos.y, _WorldSpaceCameraPos.z, 0.0);
    cb0[5] = float4(_ProjectionParams.x, _ProjectionParams.y, _ProjectionParams.z, _ProjectionParams.w);
    cb0[6] = float4(_ScreenParams.x, _ScreenParams.y, _ScreenParams.z, _ScreenParams.w);
    cb0[7] = float4(_ZBufferParams.x, _ZBufferParams.y, _ZBufferParams.z, _ZBufferParams.w);
    _smp = _CameraDepthTexture.Sample(sampler__CameraDepthTexture, float2(i.f_TEXCOORD1.z, i.f_TEXCOORD1.w));
    r0.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
    r0.x = (cb0[7].z * r0.x + cb0[7].w);
    r0.x = (1.0 / r0.x);
    o0.x = -(r0.x);
    o0.yzw = float3(0.0, 0.0, 0.0);
    return o0;
}

            ENDCG
        }

        // 8: Filter the highest quality reflection buffer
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
float4 _MainTex_TexelSize;
static const float4 icb[12] = { float4(-0.32621198892593384, -0.40580999851226807, 0.0, 0.0), float4(-0.8401439785957336, -0.07357999682426453, 0.0, 0.0), float4(-0.6959139704704285, 0.45713698863983154, 0.0, 0.0), float4(-0.20334500074386597, 0.6207159757614136, 0.0, 0.0), float4(0.9623399972915649, -0.19498300552368164, 0.0, 0.0), float4(0.4734340012073517, -0.4800260066986084, 0.0, 0.0), float4(0.5194560289382935, 0.7670220136642456, 0.0, 0.0), float4(0.18546099960803986, -0.893123984336853, 0.0, 0.0), float4(0.5074309706687927, 0.06442499905824661, 0.0, 0.0), float4(0.8964200019836426, 0.41245800256729126, 0.0, 0.0), float4(-0.32194000482559204, -0.9326149821281433, 0.0, 0.0), float4(-0.7915589809417725, -0.5977100133895874, 0.0, 0.0) };
float _ReflectionBlur;
int _HighlightSuppression;
Texture2D _MainTex;
SamplerState sampler__MainTex;
v2f vert(appdata v) {
    float4 _smp;
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    v2f o = (v2f)0;
    float4 cb0[5];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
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
    r0.x = asfloat((((cb0[4].y) < (0.0)) ? 0xFFFFFFFFu : 0u));
    r0.y = (-(v.a1.y) + 1.0);
    o.f_TEXCOORD1.w = ((asuint(r0.x) != 0u) ? r0.y : v.a1.y);
    o.f_TEXCOORD1.xyz = float3(v.a1.x, v.a1.y, v.a1.x);
    return o;
}

float4 frag(v2f i) : SV_Target {
    float4 _smp;
    float4 o0 = float4(0.0, 0.0, 0.0, 0.0);
    float4 r0 = 0.0;
    float4 r1 = 0.0;
    float4 r2 = 0.0;
    float4 r3 = 0.0;
    float4 cb0[28];
    cb0[0] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[1] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[2] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[3] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[4] = float4(_MainTex_TexelSize.x, _MainTex_TexelSize.y, _MainTex_TexelSize.z, _MainTex_TexelSize.w);
    cb0[5] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[6] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[7] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[8] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[9] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[10] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[11] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[12] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[13] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[14] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[15] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[16] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[17] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[18] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[19] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[20] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[21] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[22] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[23] = float4(0.0, _ReflectionBlur, 0.0, 0.0);
    cb0[24] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[25] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[26] = float4(0.0, 0.0, 0.0, 0.0);
    cb0[27] = float4((float)(_HighlightSuppression), 0.0, 0.0, 0.0);
    r0.x = (cb0[4].x * cb0[23].y);
    r1.xyzw = float4(0.0, 0.0, 0.0, 0.0);
    r0.y = 0.0;
    while (true) {
        r0.z = asfloat((((asint(r0.y)) >= (asint(1.6815581571897805e-44))) ? 0xFFFFFFFFu : 0u));
        if (asuint(r0.z) != 0u) break;
        r0.zw = float2((icb[(int)(r0.y)].x * r0.x + i.f_TEXCOORD1.z), (icb[(int)(r0.y)].y * r0.x + i.f_TEXCOORD1.w));
        _smp = _MainTex.Sample(sampler__MainTex, float2(r0.z, r0.w));
        r2.xyzw = float4(_smp.x, _smp.y, _smp.z, _smp.w);
        r3.xyz = float3((r2.x + 1.0), (r2.y + 1.0), (r2.z + 1.0));
        r3.xyz = float3((r2.x / r3.x), (r2.y / r3.y), (r2.z / r3.z));
        r2.xyz = float3(((asuint(cb0[27].x) != 0u) ? r3.x : r2.x), ((asuint(cb0[27].x) != 0u) ? r3.y : r2.y), ((asuint(cb0[27].x) != 0u) ? r3.z : r2.z));
        r1.xyzw = float4((r1.x + r2.x), (r1.y + r2.y), (r1.z + r2.z), (r1.w + r2.w));
        r0.y = asfloat((asuint(r0.y) + asuint(1.401298464324817e-45)));
    }
    r0.xyzw = float4((r1.x * 0.0833333358168602), (r1.y * 0.0833333358168602), (r1.z * 0.0833333358168602), (r1.w * 0.0833333358168602));
    r1.xyz = float3((-(r1.x) * 0.0833333358168602 + 1.0), (-(r1.y) * 0.0833333358168602 + 1.0), (-(r1.z) * 0.0833333358168602 + 1.0));
    r1.xyz = float3((r0.x / r1.x), (r0.y / r1.y), (r0.z / r1.z));
    o0.xyz = float3(((asuint(cb0[27].x) != 0u) ? r1.x : r0.x), ((asuint(cb0[27].x) != 0u) ? r1.y : r0.y), ((asuint(cb0[27].x) != 0u) ? r1.z : r0.z));
    o0.w = r0.w;
    return o0;
}

            ENDCG
        }
    }

    Fallback "Diffuse"
}
