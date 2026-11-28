// 移植层日志：所有 Unity 日志 + 设备/渲染信息落到应用外部目录。
// Android 上 Application.persistentDataPath = /storage/emulated/0/Android/data/<包名>/files
// 这里的日志路径就是：<上面那串>/logs/raft-<时间戳>.log
using System;using System.Collections.Generic;using System.IO;using System.Text;using UnityEngine;

public static class PortLog
{
    static readonly object Gate = new object();
    static readonly Queue<string> Pending = new Queue<string>();
    static StreamWriter _w;
    static string _path = "";

    public static string Path_ => _path;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
    static void Init()
    {
        try
        {
            var dir = Path.Combine(Application.persistentDataPath, "logs");
            Directory.CreateDirectory(dir);
            _path = Path.Combine(dir, "raft-" + DateTime.Now.ToString("yyyyMMdd-HHmmss") + ".log");
            _w = new StreamWriter(_path, false, new UTF8Encoding(false)) { AutoFlush = true };
            WriteHeader();
            Application.logMessageReceivedThreaded += OnLog;
            Application.lowMemory += () => OnLog("[PortLog] lowMemory 回调", "", LogType.Warning);
            Application.quitting += () => { lock (Gate) { _w?.Flush(); } };
        }
        catch (Exception e)
        {
            Debug.LogError("[PortLog] 初始化失败: " + e);
        }
    }

    static void WriteHeader()
    {
        var sb = new StringBuilder();
        sb.AppendLine("# Raft 移植 · 运行日志");
        sb.AppendLine("# 时间: " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"));
        sb.AppendLine("# 包名: " + Application.identifier);
        sb.AppendLine("# 版本: " + Application.version + " (" + Application.unityVersion + ")");
        sb.AppendLine("# persistentDataPath: " + Application.persistentDataPath);
        sb.AppendLine("# 日志文件: " + _path);
        sb.AppendLine("# 设备: " + SystemInfo.deviceModel + " / " + SystemInfo.deviceName);
        sb.AppendLine("# 系统: " + SystemInfo.operatingSystem + " / " + SystemInfo.deviceType);
        sb.AppendLine("# CPU: " + SystemInfo.processorType + " x" + SystemInfo.processorCount
                      + " @ " + SystemInfo.processorFrequency + "MHz");
        sb.AppendLine("# 内存: system=" + SystemInfo.systemMemorySize + "MB graphics=" + SystemInfo.graphicsMemorySize + "MB");
        sb.AppendLine("# GPU: " + SystemInfo.graphicsDeviceName + " / vendor=" + SystemInfo.graphicsDeviceVendor
                      + " / version=" + SystemInfo.graphicsDeviceVersion + " / type=" + SystemInfo.graphicsDeviceType);
        sb.AppendLine("# GPU 能力: shaderLevel=" + SystemInfo.graphicsShaderLevel
                      + " maxTex=" + SystemInfo.maxTextureSize + " compute=" + SystemInfo.supportsComputeShaders
                      + " instancing=" + SystemInfo.supportsInstancing + " asyncCompute=" + SystemInfo.supportsAsyncCompute);
        sb.AppendLine("# Vulkan: " + (SystemInfo.graphicsDeviceType == UnityEngine.Rendering.GraphicsDeviceType.Vulkan));
        sb.AppendLine("# 屏幕: " + Screen.width + "x" + Screen.height + " @" + Screen.dpi
                      + " fullscreen=" + Screen.fullScreen + " quality=" + QualitySettings.GetQualityLevel()
                      + " vSync=" + QualitySettings.vSyncCount);
        sb.AppendLine("# 目标帧率: " + Application.targetFrameRate);
        sb.AppendLine("# ----------------------------------------");
        lock (Gate) { _w.Write(sb.ToString()); }
    }

    static void OnLog(string condition, string stackTrace, LogType type)
    {
        try
        {
            var line = DateTime.Now.ToString("HH:mm:ss.fff") + " [" + type + "] " + condition;
            if (!string.IsNullOrEmpty(stackTrace) && (type == LogType.Error || type == LogType.Exception || type == LogType.Assert))
                line += "\n" + stackTrace;
            lock (Gate) { _w?.WriteLine(line); }
        }
        catch { }
    }

    // 每帧心跳（可选调用，默认不挂，避免影响性能基线）
    public static void Heartbeat(string tag)
    {
        OnLog("[heartbeat] " + tag + " frame=" + Time.frameCount
              + " fps=" + (Time.deltaTime > 0 ? (1f / Time.deltaTime).ToString("F1") : "-")
              + " mono=" + (GC.GetTotalMemory(false) / 1024) + "KB", "", LogType.Log);
    }
}
