using System;
using System.Collections;
using UnityEngine;
using UnityEngine.Profiling;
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
        float _maintCooldown = 30f;
        float _sceneCleanDelay = -1f;
        bool _lowMemPending;
        bool _sceneCleanPending;
        bool _maintRunning;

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

            SceneManager.sceneUnloaded += (scene) =>
            {
                _sceneCleanPending = true;
                _sceneCleanDelay = 6f;
            };
            try { Application.quitting += OnAppQuit; } catch { }
            try
            {
                if (GetComponent<KernelEngineTuner>() == null)
                    gameObject.AddComponent<KernelEngineTuner>();
            }
            catch (Exception e) { PortLog.Warn("KERNEL_TUNER_ADD_FAIL " + e.Message); }

            try { if (GetComponent<TouchUiClickBridge>() == null) gameObject.AddComponent<TouchUiClickBridge>(); }
            catch (Exception e) { PortLog.Error("TOUCH_CLICK_BRIDGE_ADD_FAIL " + e.Message); }

            try { if (GetComponent<MenuLightingProbe>() == null) gameObject.AddComponent<MenuLightingProbe>(); }
            catch (Exception e) { PortLog.Warn("LIGHT_PROBE_ADD_FAIL " + e.Message); }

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
            // Do NOT downgrade shadows/reflections/AA/softParticles/skinWeights:
            // leave PC quality settings intact; only keep GC latency stable for memory pressure.
            try { System.Runtime.GCSettings.LatencyMode = System.Runtime.GCLatencyMode.Interactive; } catch { }
            if (log)
                PortLog.Stage("PERF_QUALITY", "keepPCQuality gc=Interactive aa=" + QualitySettings.antiAliasing
                    + " rtRefl=" + QualitySettings.realtimeReflectionProbes
                    + " softParticles=" + QualitySettings.softParticles);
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

        static void OnAppQuit() { try { PortLog.Flush(); } catch { } }

        void OnApplicationPause(bool paused)
        {
            if (paused) { try { PortLog.Flush(); } catch { } }
        }

        static float ReadPeakRssMb()
        {
            try
            {
                if (System.IO.File.Exists("/proc/self/status"))
                {
                    foreach (string line in System.IO.File.ReadLines("/proc/self/status"))
                    {
                        if (line.StartsWith("VmHWM:"))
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
            // Never run UnloadUnusedAssets / GC synchronously inside OS low-memory callback (causes frame freeze).
            // Just flag it; the async coroutine below spreads work across frames.
            _lowMemPending = true;
            try { PortLog.Warn("LOW_MEMORY_CALLBACK queued async maintenance"); } catch { }
        }

        void StartMaintenance(string reason)
        {
            if (_maintRunning) return;
            try { StartCoroutine(MaintenanceRoutine(reason)); }
            catch { _maintRunning = false; }
        }

        IEnumerator MaintenanceRoutine(string reason)
        {
            _maintRunning = true;
            _lowMemPending = false;
            _sceneCleanPending = false;
            _maintCooldown = reason == "low_memory" ? 45f : 90f;
            yield return null;

            float rssBefore = ReadProcessRssMb();
            long monoBefore = 0, monoAfter = 0;
            try { monoBefore = Profiler.GetMonoUsedSizeLong(); } catch { }

            AsyncOperation op = null;
            try { op = Resources.UnloadUnusedAssets(); } catch { }
            if (op != null) yield return op;

            // Non-blocking generation-0 collection only (no full-heap blocking collect in gameplay).
            try { GC.Collect(0); } catch { }

            float rssAfter = ReadProcessRssMb();
            try { monoAfter = Profiler.GetMonoUsedSizeLong(); } catch { }
            PortLog.Stage("MEM_CLEANUP_ASYNC",
                "reason=" + reason
                + " rssBeforeMb=" + rssBefore.ToString("F0") + " rssAfterMb=" + rssAfter.ToString("F0")
                + " monoBeforeMb=" + (monoBefore / 1048576L) + " monoAfterMb=" + (monoAfter / 1048576L));
            _maintRunning = false;
        }

        float _memCleanAccum;

        void Update()
        {
            _memCleanAccum += Time.unscaledDeltaTime;
            if (_maintCooldown > 0f) _maintCooldown -= Time.unscaledDeltaTime;
            if (_sceneCleanDelay > 0f)
            {
                _sceneCleanDelay -= Time.unscaledDeltaTime;
                if (_sceneCleanDelay <= 0f && _sceneCleanPending && _maintCooldown <= 0f)
                    StartMaintenance("scene_unload");
            }
            if (_memCleanAccum >= 10f)
            {
                _memCleanAccum = 0f;
                float rssNow = ReadProcessRssMb();
                if (_maintCooldown <= 0f)
                {
                    if (_lowMemPending) StartMaintenance("low_memory");
                    else if (_sceneCleanPending) StartMaintenance("scene_unload");
                    else if (rssNow > 1650f) StartMaintenance("rss_threshold");
                }
            }
            _orientTimer += Time.unscaledDeltaTime;
            if (_orientTimer >= 0.5f)
            {
                _orientTimer = 0f;
                EnforceLandscape();
                if (QualitySettings.vSyncCount != 0) QualitySettings.vSyncCount = 0;
                if (Application.targetFrameRate != 60) Application.targetFrameRate = 60;
                // Adaptive background streaming priority only (runtime property, not a saved config):
                // yield CPU to main thread while playing in a world; normal priority on menus/loads.
                try
                {
                    ThreadPriority wantPrio = LoadSceneManager.IsGameSceneLoaded ? ThreadPriority.BelowNormal : ThreadPriority.Normal;
                    if (Application.backgroundLoadingPriority != wantPrio) Application.backgroundLoadingPriority = wantPrio;
                }
                catch { }
                // do not force re-apply quality overrides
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
                    float hwmMb = ReadPeakRssMb();
                    long monoUsedMb = 0, nativeReservedMb = 0;
                    try { monoUsedMb = Profiler.GetMonoUsedSizeLong() / 1048576L; nativeReservedMb = Profiler.GetTotalReservedMemoryLong() / 1048576L; } catch { }
                    PortLog.Stage("FPS_STAT", "avgFps=" + avgFps.ToString("F1") + " worstFrameMs=" + worstMs.ToString("F1")
                        + " rssMb=" + rssMb.ToString("F0") + " peakRssMb=" + _peakRssMb.ToString("F0")
                        + " hwmRssMb=" + hwmMb.ToString("F0")
                        + " scenes=" + SceneManager.sceneCount
                        + " monoHeapMb=" + (mem / (1024 * 1024)) + " monoUsedMb=" + monoUsedMb
                        + " nativeReservedMb=" + nativeReservedMb + " memDeltaMb=" + memDeltaMb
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
