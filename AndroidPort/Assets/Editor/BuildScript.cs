// Android build entry for GameCI. Evidence: globalgamemanagers BuildSettings (2021.3.45f2, D3D11 on PC)
// + PlayerSettings (companyName=Redbeet Interactive, productName=Raft, m_ActiveColorSpace=1 Linear).
#if UNITY_EDITOR
using System;
using System.IO;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEngine;

public static class BuildScript
{
    [MenuItem("Raft/Build Android IL2CPP")]
    public static void BuildAndroid()
    {
        PlayerSettings.colorSpace = ColorSpace.Linear;           // 证据: m_ActiveColorSpace = 1
        PlayerSettings.SetScriptingBackend(BuildTargetGroup.Android, ScriptingImplementation.IL2CPP);
        PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
        PlayerSettings.SetApiCompatibilityLevel(BuildTargetGroup.Android, ApiCompatibilityLevel.NET_Standard_2_0);
        PlayerSettings.Android.minSdkVersion = AndroidSdkVersions.AndroidApiLevel26;
        PlayerSettings.Android.targetSdkVersion = AndroidSdkVersions.AndroidApiLevel33;
        PlayerSettings.Android.useAPKExpansionFiles = false;
        PlayerSettings.gpuSkinning = true;

        // PC 为 D3D11(m_GraphicsAPIs=[2])，Android 侧只能用 Vulkan/GLES3 重编译，不能复用 PC 变体
        PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.Android, false);
        PlayerSettings.SetGraphicsAPIs(BuildTarget.Android, new[]
        {
            UnityEngine.Rendering.GraphicsDeviceType.Vulkan,
            UnityEngine.Rendering.GraphicsDeviceType.OpenGLES3,
        });

        var outDir = Path.Combine("build", "Android");
        Directory.CreateDirectory(outDir);
        var report = BuildPipeline.BuildPlayer(new BuildPlayerOptions
        {
            scenes = EnabledScenes(),
            locationPathName = Path.Combine(outDir, "Raft.apk"),
            target = BuildTarget.Android,
            options = BuildOptions.None,
        });
        Debug.Log($"[BuildScript] result={report.summary.result} size={report.summary.totalSize} errors={report.summary.totalErrors}");
        if (report.summary.result != BuildResult.Succeeded)
            throw new Exception("Android build failed: " + report.summary.result);
    }

    private static string[] EnabledScenes()
    {
        var list = new System.Collections.Generic.List<string>();
        foreach (var s in EditorBuildSettings.scenes)
            if (s.enabled) list.Add(s.path);
        return list.ToArray();
    }
}
#endif
