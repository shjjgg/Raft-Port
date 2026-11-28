using System;using System.Collections.Generic;using System.IO;using System.Text;
using UnityEditor;using UnityEditor.Build.Reporting;using UnityEngine;using UnityEngine.Rendering;

// Android IL2CPP / arm64 / 仅 Vulkan：把"真编译"从 Linux 播放器搬到目标后端。
// 场景仍是 level2（资产 + 材质 + 脚本都在），产物落 Builds/android。
public static class PortAndroidProbe
{
    static readonly List<string> Hits = new List<string>();

    // ShaderUtil 只回泛化消息时，真实错误只在 Console 出现一次；
    // 挂 logMessageReceived 才能拿到 "Shader error in 'X' ... at line N"。
    static void Hook()
    {
        Application.logMessageReceived += (cond, trace, type) =>
        {
            if (type == LogType.Error || type == LogType.Assert ||
                (type == LogType.Warning && cond.Contains("Shader")))
            {
                var one = cond.Replace("\n", " ").Replace("\"", "'");
                if (one.Length > 400) one = one.Substring(0, 400);
                if (Hits.Count < 200) Hits.Add(type + "|" + one);
            }
        };
    }

    static string JsonArray(List<string> xs)
    {
        var sb = new StringBuilder("[");
        for (int i = 0; i < xs.Count && i < 80; i++)
        {
            if (i > 0) sb.Append(',');
            sb.Append('"').Append(xs[i].Replace("\\", "/").Replace("\"", "'")).Append('"');
        }
        return sb.Append(']').ToString();
    }

    static string ScanShaders()
    {
        var sb = new StringBuilder("[");
        var dir = new DirectoryInfo("Assets/Shaders/Port");
        if (dir.Exists)
        {
            var files = dir.GetFiles("*.shader");
            Array.Sort(files, (a, b) => string.CompareOrdinal(a.Name, b.Name));
            var first = true;
            foreach (var f in files)
            {
                var path = f.FullName.Substring(f.FullName.IndexOf("Assets/"));
                // ForceUpdate：不强制重导就拿不到新鲜错误（Unity 只把编译错误在导入时打印一次）
                AssetDatabase.ImportAsset(path, ImportAssetOptions.ForceUpdate);
                var sh = AssetDatabase.LoadAssetAtPath<Shader>(path);
                int errs = 0, warns = 0;
                string detail = "";
                if (sh == null) errs = 1;
                else
                {
                    var msgs = ShaderUtil.GetShaderMessages(sh);
                    var list = new List<string>();
                    foreach (var m in msgs)
                    {
                        if (m.severity == UnityEditor.Rendering.ShaderCompilerMessageSeverity.Error) errs++;
                        else warns++;
                        if (list.Count < 6)
                            list.Add(m.severity + ":" + m.message.Replace("\"", "'").Replace("\n", " "));
                    }
                    detail = string.Join(" || ", list);
                    if (errs == 0 && ShaderUtil.ShaderHasError(sh)) { errs = 1; detail = "ShaderHasError"; }
                }
                if (errs > 0)
                {
                    // 兜底：从 Console 捕获里捞这个 shader 的报错文本
                    var extra = new List<string>();
                    foreach (var h in Hits)
                        if (h.Contains(f.Name.Replace(".shader", "")) && extra.Count < 4)
                            extra.Add(h);
                    if (extra.Count > 0) detail = (detail + " || " + string.Join(" || ", extra)).Trim(' ', '|');
                }
                if (!first) sb.Append(',');
                first = false;
                sb.Append("{\"file\":\"").Append(f.Name).Append("\",\"errors\":").Append(errs)
                  .Append(",\"warnings\":").Append(warns)
                  .Append(",\"detail\":\"").Append(detail.Replace("\"", "'")).Append("\"}");
            }
        }
        sb.Append(']');
        return sb.ToString();
    }

    public static void Run()
    {
        string res;
        try
        {
            Hook();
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
                + ",\"time_s\":" + (int)s.totalTime.TotalSeconds
                + ",\"shaders\":" + ScanShaders()
                + ",\"console\":" + JsonArray(Hits) + "}";
        }
        catch (Exception e) { res = "{\"exception\":\"" + e.GetType().Name + ":" + e.Message.Replace("\"", "'") + "\",\"shaders\":" + ScanShaders() + "}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/android_probe.json", res, new UTF8Encoding(false));
        Debug.Log("[androidprobe] " + res);
        EditorApplication.Exit(0);
    }
}
