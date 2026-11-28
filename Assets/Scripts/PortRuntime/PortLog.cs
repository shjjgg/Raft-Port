// 移植层日志：Unity 全部日志 + 启动阶段打点 + 未处理异常，落盘到应用 data/app 目录。
//
// Android 上同时写两份（内容一致）：
//   1) 内部：/data/data/com.redbeet.raft.port/files/logs/raft.log      <- 应用私有 data 路径
//   2) 外部：/sdcard/Android/data/com.redbeet.raft.port/files/logs/raft.log <- adb pull 免 root
// 抓取方式：
//   adb shell run-as com.redbeet.raft.port cat files/logs/raft.log
//   adb pull /sdcard/Android/data/com.redbeet.raft.port/files/logs/raft.log
//
// 日志固定名 raft.log（追加写，每次启动写分隔头），超过 4MB 时改名 raft.prev.log。
// 阶段打点用 "## STAGE"，崩溃时最后一条 STAGE 就是卡住的位置。
using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using UnityEngine;

public static class PortLog
{
    static readonly object Gate = new object();
    static readonly List<StreamWriter> Sinks = new List<StreamWriter>();
    static readonly List<string> Paths = new List<string>();
    static string _primary = "";
    const long RotateBytes = 4L * 1024 * 1024;

    /// <summary>第一个成功打开的日志路径（内部 data 优先）。</summary>
    public static string Path_ => _primary;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
    static void Init()
    {
        try
        {
            OpenSinks();
            WriteHeader();
            Hook();
            AppDomain.CurrentDomain.UnhandledException += OnUnhandled;
            Application.logMessageReceivedThreaded += OnLog;
            Application.lowMemory += () => OnLog("[PortLog] lowMemory 回调", "", LogType.Warning);
            Application.quitting += () => { lock (Gate) { foreach (var w in Sinks) { try { w.Flush(); } catch { } } } };
            Stage("BEFORE_SCENE_LOAD");
        }
        catch (Exception e)
        {
            Debug.LogError("[PortLog] 初始化失败: " + e);
        }
    }

    static void OpenSinks()
    {
        var dirs = new List<string>();
        var internalDir = InternalFilesDir();
        if (!string.IsNullOrEmpty(internalDir)) dirs.Add(Path.Combine(internalDir, "logs"));
        try
        {
            var ext = Path.Combine(Application.persistentDataPath, "logs");
            if (!dirs.Contains(ext)) dirs.Add(ext);
        }
        catch { }

        foreach (var dir in dirs)
        {
            try
            {
                Directory.CreateDirectory(dir);
                var file = Path.Combine(dir, "raft.log");
                Rotate(file);
                var w = new StreamWriter(file, true, new UTF8Encoding(false)) { AutoFlush = true };
                Sinks.Add(w);
                Paths.Add(file);
                if (_primary.Length == 0) _primary = file;
            }
            catch (Exception e)
            {
                Debug.LogWarning("[PortLog] 打开失败 " + dir + " : " + e.Message);
            }
        }
    }

    static void Rotate(string file)
    {
        try
        {
            if (File.Exists(file) && new FileInfo(file).Length > RotateBytes)
            {
                var prev = Path.ChangeExtension(file, ".prev.log");
                if (File.Exists(prev)) File.Delete(prev);
                File.Move(file, prev);
            }
        }
        catch { }
    }

    static string InternalFilesDir()
    {
#if UNITY_ANDROID && !UNITY_EDITOR
        try
        {
            using (var up = new AndroidJavaClass("com.unity3d.player.UnityPlayer"))
            using (var act = up.GetStatic<AndroidJavaObject>("currentActivity"))
            using (var f = act.Call<AndroidJavaObject>("getFilesDir"))
                return f.Call<string>("getAbsolutePath");
        }
        catch (Exception e) { Debug.LogWarning("[PortLog] getFilesDir 失败: " + e.Message); }
#endif
        return null;
    }

    static void WriteHeader()
    {
        var sb = new StringBuilder();
        sb.AppendLine();
        sb.AppendLine("############################################################");
        sb.AppendLine("# Raft 移植 · 运行日志");
        sb.AppendLine("# 时间: " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"));
        sb.AppendLine("# 包名: " + Application.identifier);
        sb.AppendLine("# 版本: " + Application.version + " / Unity " + Application.unityVersion);
        sb.AppendLine("# persistentDataPath: " + Application.persistentDataPath);
        sb.AppendLine("# 日志文件: " + string.Join(" | ", Paths.ToArray()));
        sb.AppendLine("# 设备: " + SystemInfo.deviceModel + " / " + SystemInfo.deviceName);
        sb.AppendLine("# 系统: " + SystemInfo.operatingSystem + " / " + SystemInfo.deviceType);
        sb.AppendLine("# CPU: " + SystemInfo.processorType + " x" + SystemInfo.processorCount
                      + " @ " + SystemInfo.processorFrequency + "MHz");
        sb.AppendLine("# 内存: system=" + SystemInfo.systemMemorySize + "MB graphics=" + SystemInfo.graphicsMemorySize + "MB");
        sb.AppendLine("# GPU: " + SystemInfo.graphicsDeviceName + " / " + SystemInfo.graphicsDeviceVendor
                      + " / " + SystemInfo.graphicsDeviceVersion + " / " + SystemInfo.graphicsDeviceType);
        sb.AppendLine("# GPU 能力: shaderLevel=" + SystemInfo.graphicsShaderLevel + " maxTex=" + SystemInfo.maxTextureSize
                      + " compute=" + SystemInfo.supportsComputeShaders + " instancing=" + SystemInfo.supportsInstancing
                      + " asyncCompute=" + SystemInfo.supportsAsyncCompute);
        sb.AppendLine("# Vulkan: " + (SystemInfo.graphicsDeviceType == UnityEngine.Rendering.GraphicsDeviceType.Vulkan));
        sb.AppendLine("# 屏幕: " + Screen.width + "x" + Screen.height + " @" + Screen.dpi + " quality=" + QualitySettings.GetQualityLevel());
        sb.AppendLine("# targetFrameRate: " + Application.targetFrameRate);
        sb.AppendLine("# 场景数(buildSettings): " + UnityEngine.SceneManagement.SceneManager.sceneCountInBuildSettings);
        sb.AppendLine("# ----------------------------------------");
        lock (Gate) { foreach (var w in Sinks) { try { w.Write(sb.ToString()); } catch { } } }
    }

    /// <summary>启动阶段打点，崩溃时最后一条就是卡点。</summary>
    public static void Stage(string tag)
    {
        var line = "## STAGE " + tag + " @ " + DateTime.Now.ToString("HH:mm:ss.fff")
                   + " frame=" + (Time.frameCount) + " uptime=" + Time.realtimeSinceStartup.ToString("F2") + "s";
        lock (Gate) { foreach (var w in Sinks) { try { w.WriteLine(line); } catch { } } }
    }

    static void OnLog(string condition, string stackTrace, LogType type)
    {
        try
        {
            var line = DateTime.Now.ToString("HH:mm:ss.fff") + " [" + type + "] " + condition;
            if (!string.IsNullOrEmpty(stackTrace) && (type == LogType.Error || type == LogType.Exception || type == LogType.Assert))
                line += "\n" + stackTrace;
            lock (Gate) { foreach (var w in Sinks) { try { w.WriteLine(line); } catch { } } }
        }
        catch { }
    }

    static void OnUnhandled(object sender, UnhandledExceptionEventArgs e)
    {
        try
        {
            var ex = e.ExceptionObject as Exception;
            OnLog("[PortLog] UnhandledException: " + (ex != null ? ex.ToString() : Convert.ToString(e.ExceptionObject))
                  + (e.IsTerminating ? " (terminating)" : ""), "", LogType.Exception);
        }
        catch { }
    }

    static void Hook()
    {
        try
        {
            UnityEngine.SceneManagement.SceneManager.sceneLoaded += (s, m) =>
                Stage("SCENE_LOADED " + s.name + " mode=" + m + " idx=" + s.buildIndex);
            UnityEngine.SceneManagement.SceneManager.sceneUnloaded += s =>
                Stage("SCENE_UNLOADED " + s.name);
        }
        catch { }
    }

    public static void Heartbeat(string tag)
    {
        OnLog("[heartbeat] " + tag + " frame=" + Time.frameCount
              + " fps=" + (Time.deltaTime > 0 ? (1f / Time.deltaTime).ToString("F1") : "-")
              + " mono=" + (GC.GetTotalMemory(false) / 1024) + "KB", "", LogType.Log);
    }
}
