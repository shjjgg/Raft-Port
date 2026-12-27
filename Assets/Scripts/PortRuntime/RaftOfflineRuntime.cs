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

        void Awake()
        {
            DontDestroyOnLoad(gameObject);
            Application.targetFrameRate = 60;
            QualitySettings.vSyncCount = 0;
            Screen.sleepTimeout = SleepTimeout.NeverSleep;
            PortLog.Init();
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

        static void ApplyPerformanceTuning()
        {
            try
            {
                Physics.reuseCollisionCallbacks = true;
            }
            catch (Exception e) { PortLog.Warn("PERF_PHYSICS_FAIL " + e.Message); }

            try
            {
                Application.backgroundLoadingPriority = ThreadPriority.Normal;
            }
            catch (Exception e) { PortLog.Warn("PERF_LOADPRIO_FAIL " + e.Message); }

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
                Screen.orientation = ScreenOrientation.LandscapeLeft;
            }
            catch (Exception e) { PortLog.Warn("ORIENT_FAIL " + e.Message); }
        }

        void Update()
        {
            _orientTimer += Time.unscaledDeltaTime;
            if (_orientTimer >= 0.5f)
            {
                _orientTimer = 0f;
                EnforceLandscape();
                if (QualitySettings.vSyncCount != 0) QualitySettings.vSyncCount = 0;
                if (Application.targetFrameRate != 60) Application.targetFrameRate = 60;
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
                    string qname = "";
                    try { qname = QualitySettings.names[QualitySettings.GetQualityLevel()]; } catch { }
                    PortLog.Stage("FPS_STAT", "avgFps=" + avgFps.ToString("F1") + " worstFrameMs=" + worstMs.ToString("F1")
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
