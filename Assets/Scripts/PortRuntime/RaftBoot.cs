using System;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// 引导脚本（挂在 Boot.unity 的 RaftBoot 物体上）。
    /// 当前阶段（P1 空壳流水线）：只做日志 / 设备信息 / 生命周期打点，
    /// 用于验证 APK 可装、可启动、日志落盘。后续阶段再挂 AssetBundle 与场景加载。
    /// </summary>
    public class RaftBoot : MonoBehaviour
    {
        float _heartbeat;
        int _frames;
        float _orientTimer;

        void Awake()
        {
            DontDestroyOnLoad(gameObject);
            // RaftPort: 帧率由原版 GameManager.targetFrameRate / GraphicsSettingsBox 自行设置，这里不再覆写。
            Screen.sleepTimeout = SleepTimeout.NeverSleep;

            // 强制横屏（P4.2 / P4.3.3）：manifest 锁定 LandscapeLeft，运行时再兜底；
            // 竖屏被传感器或场景脚本翻出来时，Update 里会再次强制拉回。
            try
            {
                Screen.autorotateToPortrait = false;
                Screen.autorotateToPortraitUpsideDown = false;
                Screen.autorotateToLandscapeLeft = true;
                Screen.autorotateToLandscapeRight = true;
                Screen.orientation = ScreenOrientation.LandscapeLeft;
            }
            catch (Exception e) { PortLog.Warn("ORIENT_FAIL " + e.Message); }

            PortLog.Init();
            string info = "unity=" + Application.unityVersion
                          + " version=" + Application.version
                          + " platform=" + Application.platform
                          + " device=" + SystemInfo.deviceModel
                          + " gpu=" + SystemInfo.graphicsDeviceName
                          + " gfx=" + SystemInfo.graphicsDeviceType
                          + " api=" + SystemInfo.graphicsDeviceVersion
                          + " ram=" + SystemInfo.systemMemorySize + "MB"
                          + " orient=" + Screen.orientation
                          + " screen=" + Screen.width + "x" + Screen.height
                          + " persistent=" + Application.persistentDataPath;
            PortLog.Stage("BOOT", info);
            PortLog.Info("log file: " + PortLog.LogPath);

            // P4.3.2: PC 版 FMODUnity.dll 编译时未启用 UNITY_ANDROID 分支，
            // 不会调用 org.fmod.FMOD.init(activity) 注册 Android AssetManager，
            // 导致 bank 路径 file:///android_asset/xxx.bank 报 ERR_FILE_NOTFOUND。这里手动补上。
            FmodAndroidInit.TryInit();

            AppDomain.CurrentDomain.UnhandledException += (s, e) =>
            {
                try { PortLog.Error("UNHANDLED " + e.ExceptionObject); } catch { }
            };

            // P4：外置 bundle 引导（检查/下载 raft_core.bundle → 载入 MainMenuScene）
            try { gameObject.AddComponent<RaftBundleBootstrap>(); }
            catch (Exception e) { PortLog.Error("BOOTSTRAP_ADD_FAIL " + e); }

            // P4.3：FMOD bank 加载状态探针
            try { gameObject.AddComponent<FmodProbe>(); }
            catch (Exception e) { PortLog.Warn("FMOD_PROBE_ADD_FAIL " + e.Message); }
        }

        void Update()
        {
            _frames++;
            _heartbeat += Time.unscaledDeltaTime;

            // 横屏兜底：每 0.5s 无条件再强制一次 LandscapeLeft（manifest 已锁 landscape，
            // 这里防场景脚本 / 传感器 / 保存设置把表面翻成竖屏）。
            _orientTimer += Time.unscaledDeltaTime;
            if (_orientTimer >= 0.5f)
            {
                _orientTimer = 0f;
                try
                {
                    Screen.autorotateToPortrait = false;
                    Screen.autorotateToPortraitUpsideDown = false;
                    Screen.orientation = ScreenOrientation.LandscapeLeft;
                }
                catch (Exception e) { PortLog.Warn("ORIENT_REASSERT " + e.Message); }
            }

            if (_heartbeat >= 10f)
            {
                PortLog.Info("HEARTBEAT frames=" + _frames + " fps=" + Mathf.RoundToInt(_frames / _heartbeat) + " scene=" + gameObject.scene.name);
                _heartbeat = 0f;
                _frames = 0;
            }
        }

        void OnApplicationPause(bool paused) { PortLog.Stage(paused ? "APP_PAUSE" : "APP_RESUME", ""); }
        void OnApplicationFocus(bool focused) { PortLog.Stage(focused ? "APP_FOCUS" : "APP_BLUR", ""); }
        void OnApplicationQuit() { PortLog.Stage("APP_QUIT", ""); }
    }
}