using System;using System.IO;using System.Text;
using UnityEditor;using UnityEditor.Build.Reporting;using UnityEngine;using UnityEngine.Rendering;

// Android IL2CPP / arm64 / 仅 Vulkan：把"真编译"从 Linux 播放器搬到目标后端。
// 场景仍是 level2（资产 + 材质 + 脚本都在），产物落 Builds/android。
public static class PortAndroidProbe
{
    public static void Run()
    {
        string res;
        try
        {
            EditorBuildSettings.scenes = new[] { new EditorBuildSettingsScene("Assets/ScenesExport/level2/level2.unity", true) };
            var g = BuildTargetGroup.Android;
            PlayerSettings.SetScriptingBackend(g, ScriptingImplementation.IL2CPP);
            PlayerSettings.SetApiCompatibilityLevel(g, ApiCompatibilityLevel.NET_4_6);
            PlayerSettings.SetGraphicsAPIs(BuildTarget.Android, new[] { GraphicsDeviceType.Vulkan });
            PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.Android, false);
            PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
            PlayerSettings.Android.minSdkVersion = AndroidSdkVersions.AndroidApiLevel26;
            PlayerSettings.Android.targetSdkVersion = AndroidSdkVersions.AndroidApiLevel33;
            PlayerSettings.SetIl2CppCompilerConfiguration(g, Il2CppCompilerConfiguration.Release);
            PlayerSettings.SetApplicationIdentifier(g, "com.redbeet.raft.port");
            PlayerSettings.productName = "Raft";
            PlayerSettings.companyName = "Redbeet Interactive";
            PlayerSettings.bundleVersion = "1.1.01";
            PlayerSettings.colorSpace = ColorSpace.Linear;
            PlayerSettings.graphicsJobs = false;
            // 完整日志：所有级别都带完整堆栈
            PlayerSettings.SetStackTraceLogType(LogType.Log, StackTraceLogType.ScriptOnly);
            PlayerSettings.SetStackTraceLogType(LogType.Warning, StackTraceLogType.ScriptOnly);
            PlayerSettings.SetStackTraceLogType(LogType.Error, StackTraceLogType.Full);
            PlayerSettings.SetStackTraceLogType(LogType.Exception, StackTraceLogType.Full);
            PlayerSettings.SetStackTraceLogType(LogType.Assert, StackTraceLogType.Full);
            PlayerSettings.Android.forceInternetPermission = true;
            PlayerSettings.Android.forceSDCardPermission = false;
            Directory.CreateDirectory("Builds/android");
            var rep = BuildPipeline.BuildPlayer(new BuildPlayerOptions
            {
                scenes = new[] { "Assets/ScenesExport/level2/level2.unity" },
                locationPathName = "Builds/android/raft.apk",
                target = BuildTarget.Android,
                // 不用 Development/AllowDebugging：调试态会带 debugger 与空引用/越界检查，
                // 撑大 il2cpp 代码段，触发 aarch64 CALL26 分支溢出（#16 链接失败）。
                options = BuildOptions.DetailedBuildReport,
            });
            var s = rep.summary;
            res = "{\"result\":\"" + s.result + "\",\"errors\":" + s.totalErrors
                + ",\"warnings\":" + s.totalWarnings + ",\"size\":" + (long)s.totalSize
                + ",\"time_s\":" + (int)s.totalTime.TotalSeconds + "}";
        }
        catch (Exception e) { res = "{\"exception\":\"" + e.GetType().Name + ":" + e.Message.Replace("\"", "'") + "\"}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/android_probe.json", res, new UTF8Encoding(false));
        Debug.Log("[androidprobe] " + res);
        EditorApplication.Exit(0);
    }
}
