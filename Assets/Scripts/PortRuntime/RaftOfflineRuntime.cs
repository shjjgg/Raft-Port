using System;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace RaftPort
{
    public class RaftOfflineRuntime : MonoBehaviour
    {
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Init()
        {
            try
            {
                var go = new GameObject("RaftOfflineRuntime");
                DontDestroyOnLoad(go);
                go.AddComponent<RaftOfflineRuntime>();
            }
            catch (Exception e)
            {
                Debug.LogError("[RaftOffline] Init failed: " + e);
            }
        }

        float _orientTimer;
        float _perfAccumTime;
        int _perfFrames;
        float _perfWorstDelta;
        long _lastGcMem;
        float _peakRssMb;

        void Awake()
        {
            DontDestroyOnLoad(gameObject);
            Application.targetFrameRate = 60;
            QualitySettings.vSyncCount = 0;
            Screen.sleepTimeout = SleepTimeout.NeverSleep;
            PortLog.Init();
            Application.lowMemory += OnLowMemory;
            EnforceLandscape();
            ApplyPerformanceTuning();

            try { FmodAndroidInit.TryInit(); }
            catch (Exception e) { PortLog.Warn("FMOD_INIT_FAIL " + e.Message); }

            AppDomain.CurrentDomain.UnhandledException += (s, e) =>
            {
                try { PortLog.Error("UNHANDLED " + e.ExceptionObject); } catch { }
            };

            // LAN UI & offline socket discovery (inert until user opens LAN panel).
            try
            {
                if (GetComponent<LanMenuUI>() == null)
                    gameObject.AddComponent<LanMenuUI>();
            }
            catch (Exception e) { PortLog.Error("LAN_UI_INIT_FAIL " + e); }

            SceneManager.sceneLoaded += (scene, mode) =>
            {
                try
                {
                    PortLog.Stage("SCENE_LOADED", scene.name + " mode=" + mode + " buildIndex=" + scene.buildIndex
                        + " totalInBuild=" + SceneManager.sceneCountInBuildSettings);
                }
                catch { }
            };

            PortLog.Stage("OFFLINE_FULL_BOOT", "scenesInBuildSettings=" + SceneManager.sceneCountInBuildSettings
                + " activeScene=" + SceneManager.GetActiveScene().name
                + " persistent=" + Application.persistentDataPath);
        }

        static void ApplyQualityTuning(bool log)
        {
            try
            {
                QualitySettings.antiAliasing = 0;
                QualitySettings.shadowCascades = 2;
                if (QualitySettings.shadowResolution > ShadowResolution.Medium) QualitySettings.shadowResolution = ShadowResolution.Medium;
                if (QualitySettings.shadowDistance > 80f) QualitySettings.shadowDistance = 80f;
                if (QualitySettings.pixelLightCount > 2) QualitySettings.pixelLightCount = 2;
                QualitySettings.realtimeReflectionProbes = false;
                QualitySettings.softParticles = false;
                QualitySettings.skinWeights = SkinWeights.TwoBones;
            }
            catch { }
            try { System.Runtime.GCSettings.LatencyMode = System.Runtime.GCLatencyMode.SustainedLowLatency; } catch { }
            if (log)
                PortLog.Stage("PERF_QUALITY", "aa=0 cascades=2 maxShadowDist=" + QualitySettings.shadowDistance
                    + " pixelLights=" + QualitySettings.pixelLightCount + " rtRefl=false lodBias=" + QualitySettings.lodBias.ToString("F2"));
        }

        static void ApplyPerformanceTuning()
        {
            try { Physics.reuseCollisionCallbacks = true; }
            catch (Exception e) { PortLog.Warn("PERF_PHYSICS_FAIL " + e.Message); }

            try { Application.backgroundLoadingPriority = ThreadPriority.Normal; }
            catch (Exception e) { PortLog.Warn("PERF_LOADPRIO_FAIL " + e.Message); }

            ApplyQualityTuning(true);

            PortLog.Stage("PERF_TUNING", "vSync=" + QualitySettings.vSyncCount + " targetFps=" + Application.targetFrameRate
                + " reuseCollisionCb=" + Physics.reuseCollisionCallbacks + " bgLoadPrio=" + Application.backgroundLoadingPriority);
        }

        void EnforceLandscape()
        {
            try
            {
                Screen.autorotateToPortrait = false;
                Screen.autorotateToPortraitUpsideDown = false;
                Screen.autorotateToLandscapeLeft = true;
                Screen.autorotateToLandscapeRight = true;
                // 只在处于竖屏时纠正方向，避免每 0.5s 重写 Screen.orientation 触发 Surface 横竖屏重建抖动。
                if (Screen.orientation != ScreenOrientation.LandscapeLeft && Screen.orientation != ScreenOrientation.LandscapeRight)
                    Screen.orientation = ScreenOrientation.LandscapeLeft;
            }
            catch (Exception e) { PortLog.Warn("ORIENT_FAIL " + e.Message); }
        }

        static float ReadProcessRssMb()
        {
            try
            {
                if (System.IO.File.Exists("/proc/self/status"))
                {
                    foreach (string line in System.IO.File.ReadLines("/proc/self/status"))
                    {
                        if (line.StartsWith("VmRSS:"))
                        {
                            long kb;
                            if (long.TryParse(line.Substring(6).Replace("kB", "").Trim(), out kb)) return kb / 1024f;
                        }
                    }
                }
            }
            catch { }
            return 0f;
        }

        void OnLowMemory()
        {
            try
            {
                PortLog.Warn("LOW_MEMORY_CALLBACK -> UnloadUnusedAssets + GC.Collect");
                Resources.UnloadUnusedAssets();
                GC.Collect();
            }
            catch { }
        }

        float _memCleanAccum;

        void Update()
        {
            _memCleanAccum += Time.unscaledDeltaTime;
            if (_memCleanAccum >= 45f)
            {
                _memCleanAccum = 0f;
                float rssBefore = ReadProcessRssMb();
                if (rssBefore > 1650f)
                {
                    try
                    {
                        Resources.UnloadUnusedAssets();
                        GC.Collect();
                        float rssAfter = ReadProcessRssMb();
                        PortLog.Stage("MEM_CLEANUP", "rssBeforeMb=" + rssBefore.ToString("F0") + " rssAfterMb=" + rssAfter.ToString("F0"));
                    }
                    catch { }
                }
            }
            _orientTimer += Time.unscaledDeltaTime;
            if (_orientTimer >= 0.5f)
            {
                _orientTimer = 0f;
                EnforceLandscape();
                if (QualitySettings.vSyncCount != 0) QualitySettings.vSyncCount = 0;
                if (Application.targetFrameRate != 60) Application.targetFrameRate = 60;
                if (QualitySettings.antiAliasing != 0 || QualitySettings.realtimeReflectionProbes)
                    ApplyQualityTuning(false);
            }

            float dt = Time.unscaledDeltaTime;
            if (dt > 0f && dt < 1f)
            {
                _perfAccumTime += dt;
                _perfFrames++;
                if (dt > _perfWorstDelta) _perfWorstDelta = dt;
            }
            if (_perfAccumTime >= 20f)
            {
                try
                {
                    float avgFps = _perfFrames / _perfAccumTime;
                    float worstMs = _perfWorstDelta * 1000f;
                    long mem = GC.GetTotalMemory(false);
                    long memDeltaMb = _lastGcMem != 0 ? (mem - _lastGcMem) / (1024 * 1024) : 0;
                    _lastGcMem = mem;
                    float rssMb = ReadProcessRssMb();
                    if (rssMb > _peakRssMb) _peakRssMb = rssMb;
                    string qname = "";
                    try { qname = QualitySettings.names[QualitySettings.GetQualityLevel()]; } catch { }
                    PortLog.Stage("FPS_STAT", "avgFps=" + avgFps.ToString("F1") + " worstFrameMs=" + worstMs.ToString("F1")
                        + " rssMb=" + rssMb.ToString("F0") + " peakRssMb=" + _peakRssMb.ToString("F0")
                        + " scenes=" + SceneManager.sceneCount
                        + " monoHeapMb=" + (mem / (1024 * 1024)) + " memDeltaMb=" + memDeltaMb
                        + " quality=" + qname);
                }
                catch { }
                _perfAccumTime = 0f;
                _perfFrames = 0;
                _perfWorstDelta = 0f;
            }
        }
    }
}
