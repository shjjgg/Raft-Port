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

        void Awake()
        {
            DontDestroyOnLoad(gameObject);
            Application.targetFrameRate = 60;
            Screen.sleepTimeout = SleepTimeout.NeverSleep;
            PortLog.Init();
            EnforceLandscape();

            try { FmodAndroidInit.TryInit(); }
            catch (Exception e) { PortLog.Warn("FMOD_INIT_FAIL " + e.Message); }

            AppDomain.CurrentDomain.UnhandledException += (s, e) =>
            {
                try { PortLog.Error("UNHANDLED " + e.ExceptionObject); } catch { }
            };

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
            }
        }
    }
}
