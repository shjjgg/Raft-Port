using System;using System.IO;using System.Text;
using UnityEditor;using UnityEditor.Build.Reporting;using UnityEngine;

// 只为"逼 Unity 真编译 shader"而存在：batchmode 下 ShaderUtil.GetShaderMessages 恒为 0，
// 唯一能让编译器真正跑一遍的方式是一次 BuildPlayer。LinuxStandalone64 + Mono 是最省时的组合。
public static class PortCompileProbe
{
    public static void Run()
    {
        string res;
        try
        {
            EditorBuildSettings.scenes = new[] { new EditorBuildSettingsScene("Assets/ScenesExport/level2/level2.unity", true) };
            PlayerSettings.SetScriptingBackend(BuildTargetGroup.Standalone, ScriptingImplementation.Mono2x);
            Directory.CreateDirectory("Builds/compileprobe");
            var opts = new BuildPlayerOptions
            {
                scenes = new[] { "Assets/ScenesExport/level2/level2.unity" },
                locationPathName = "Builds/compileprobe/raft",
                target = BuildTarget.StandaloneLinux64,
                options = BuildOptions.None,
            };
            var rep = BuildPipeline.BuildPlayer(opts);
            var s = rep.summary;
            var sb = new StringBuilder();
            sb.Append("{\"result\":\"" + s.result + "\",\"errors\":" + s.totalErrors
                + ",\"warnings\":" + s.totalWarnings + ",\"size\":" + (long)s.totalSize
                + ",\"time_s\":" + (int)s.totalTime.TotalSeconds + "}");
            res = sb.ToString();
        }
        catch (Exception e) { res = "{\"exception\":\"" + e.GetType().Name + ":" + e.Message.Replace("\"", "'") + "\"}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/build_probe.json", res, new UTF8Encoding(false));
        Debug.Log("[buildprobe] " + res);
        EditorApplication.Exit(0);
    }
}
