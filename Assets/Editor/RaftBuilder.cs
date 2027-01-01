using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;

namespace RaftPort.EditorTools
{
    /// <summary>
    /// Android 构建入口（GameCI: buildMethod = RaftPort.EditorTools.RaftBuilder.Build）。
    /// 目标：Unity 2021.3.45f2 / IL2CPP / ARM64 / Vulkan-only / minSdk 26 / targetSdk 33。
    /// 成功：写 Evidence/build_report.json 并正常返回（退出码 0）。
    /// 失败：写报告后 EditorApplication.Exit(1)，杜绝 GameCI 假绿。
    /// </summary>
    public static class RaftBuilder
    {
        public const string PackageId = "com.redbeet.raft.port";
        public const string BootScenePath = "Assets/Scenes/Boot.unity";
        public const string ApkPath = "build/Android/Raft.apk";
        public const string EvidenceDir = "Evidence";

        [MenuItem("RaftPort/Build Android APK")]
        public static void Build()
        {
            try
            {
                Configure();
                EnsureBootScene();

                Directory.CreateDirectory(Path.GetDirectoryName(ApkPath) ?? "build/Android");
                Directory.CreateDirectory(EvidenceDir);

                var opts = new BuildPlayerOptions
                {
                    scenes = new[] { BootScenePath },
                    locationPathName = ApkPath,
                    target = BuildTarget.Android,
                    options = BuildOptions.None,
                };

                Debug.Log("[RaftPort] BUILD_START unity=" + Application.unityVersion + " target=" + EditorUserBuildSettings.activeBuildTarget);
                BuildReport report = BuildPipeline.BuildPlayer(opts);
                BuildSummary s = report.summary;

                string json = "{\n" +
                              "  \"result\": \"" + s.result + "\",\n" +
                              "  \"totalSize\": " + s.totalSize + ",\n" +
                              "  \"totalErrors\": " + s.totalErrors + ",\n" +
                              "  \"totalWarnings\": " + s.totalWarnings + ",\n" +
                              "  \"totalTime\": \"" + s.totalTime + "\",\n" +
                              "  \"unityVersion\": \"" + Application.unityVersion + "\",\n" +
                              "  \"outputPath\": \"" + Escape(s.outputPath) + "\",\n" +
                              "  \"scenes\": [\"" + BootScenePath + "\"]\n" +
                              "}\n";
                File.WriteAllText(Path.Combine(EvidenceDir, "build_report.json"), json);
                Debug.Log("[RaftPort] BUILD_RESULT " + s.result + " size=" + s.totalSize + " errors=" + s.totalErrors + " warnings=" + s.totalWarnings + " time=" + s.totalTime);

                if (s.result != BuildResult.Succeeded)
                {
                    EditorApplication.Exit(1);
                }
            }
            catch (Exception e)
            {
                Debug.LogException(e);
                try
                {
                    Directory.CreateDirectory(EvidenceDir);
                    File.WriteAllText(Path.Combine(EvidenceDir, "build_error.txt"), e.ToString());
                }
                catch { /* ignore */ }
                EditorApplication.Exit(1);
            }
        }

        public static void Configure()
        {
            PlayerSettings.companyName = "Redbeet Interactive";
            PlayerSettings.productName = "Raft";
            PlayerSettings.bundleVersion = "1.1.01";
            PlayerSettings.SetApplicationIdentifier(BuildTargetGroup.Android, PackageId);
            PlayerSettings.colorSpace = ColorSpace.Linear;
            PlayerSettings.allowUnsafeCode = true;
            // 严格对齐原版：PC 工程 gcIncremental=0（非增量 GC），不引入 Android 专属 GC 模式。
            PlayerSettings.gcIncremental = false;

            // 后端：IL2CPP（Unity 2021 的 Android ARM64 只支持 IL2CPP）
            PlayerSettings.SetScriptingBackend(BuildTargetGroup.Android, ScriptingImplementation.IL2CPP);
            PlayerSettings.SetIl2CppCompilerConfiguration(BuildTargetGroup.Android, Il2CppCompilerConfiguration.Release);
            PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;

            // SDK
            PlayerSettings.Android.minSdkVersion = (AndroidSdkVersions)26;
            PlayerSettings.Android.targetSdkVersion = (AndroidSdkVersions)33;

            // 图形 API：仅 Vulkan（无 GLES3 兜底）
            PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.Android, false);
            PlayerSettings.SetGraphicsAPIs(BuildTarget.Android, new[] { GraphicsDeviceType.Vulkan });
            PlayerSettings.Android.blitType = AndroidBlitType.Never;

            // 权限：P4 起需要网络（首次启动从 Release 下载 raft_core.bundle），不强制外部存储
            PlayerSettings.Android.forceInternetPermission = true;
            PlayerSettings.Android.forceSDCardPermission = false;
            PlayerSettings.Android.useAPKExpansionFiles = false;

            // 版本号：用 CI 的 run number，缺失时为 1
            int code = 1;
            int.TryParse(Environment.GetEnvironmentVariable("GITHUB_RUN_NUMBER"), out code);
            PlayerSettings.Android.bundleVersionCode = 10000 + (code < 1 ? 1 : code);

            // 屏幕方向：manifest 直接锁定横屏（landscape），运行时再兜底；P4.3.3 竖屏翻转兜底
            PlayerSettings.defaultInterfaceOrientation = UIOrientation.LandscapeLeft;
            PlayerSettings.useAnimatedAutorotation = false;
            PlayerSettings.allowedAutorotateToPortrait = false;
            PlayerSettings.allowedAutorotateToPortraitUpsideDown = false;
            PlayerSettings.allowedAutorotateToLandscapeLeft = true;
            PlayerSettings.allowedAutorotateToLandscapeRight = true;

            EnsureAlwaysIncludedShaders();

            if (EditorUserBuildSettings.activeBuildTarget != BuildTarget.Android)
            {
                EditorUserBuildSettings.SwitchActiveBuildTarget(BuildTargetGroup.Android, BuildTarget.Android);
            }
        }

        /// <summary>
        /// 把所有自定义 shader（Assets/Shader 下）加入 GraphicsSettings 的 Always Included Shaders：
        /// 游戏脚本大量用 Shader.Find("Sandbox/VolumetricLight" / "Hidden/BlitAdd" / "UltimateWater/..." 等按名取，
        /// 材质闭包没被引用到的 shader 不会进包，Shader.Find 返回 null 就会抛 Critical Error / ArgumentNullException。
        /// </summary>
        public static void EnsureAlwaysIncludedShaders()
        {
            try
            {
                var gs = AssetDatabase.LoadAllAssetsAtPath("ProjectSettings/GraphicsSettings.asset");
                if (gs == null || gs.Length == 0)
                {
                    Debug.LogWarning("[RaftPort] AlwaysIncludedShaders: GraphicsSettings.asset 未找到");
                    return;
                }
                var so = new SerializedObject(gs[0]);
                var arr = so.FindProperty("m_AlwaysIncludedShaders");
                if (arr == null)
                {
                    Debug.LogWarning("[RaftPort] AlwaysIncludedShaders: 属性 m_AlwaysIncludedShaders 未找到");
                    return;
                }
                var have = new HashSet<int>();
                for (int i = 0; i < arr.arraySize; i++)
                {
                    var s = arr.GetArrayElementAtIndex(i).objectReferenceValue;
                    if (s != null) have.Add(s.GetInstanceID());
                }
                int added = 0;
                foreach (var guid in AssetDatabase.FindAssets("t:Shader", new[] { "Assets/Shader" }))
                {
                    string path = AssetDatabase.GUIDToAssetPath(guid);
                    var sh = AssetDatabase.LoadAssetAtPath<Shader>(path);
                    if (sh == null || have.Contains(sh.GetInstanceID())) continue;
                    arr.InsertArrayElementAtIndex(arr.arraySize);
                    arr.GetArrayElementAtIndex(arr.arraySize - 1).objectReferenceValue = sh;
                    have.Add(sh.GetInstanceID());
                    added++;
                }
                so.ApplyModifiedPropertiesWithoutUndo();
                AssetDatabase.SaveAssets();
                Debug.Log("[RaftPort] AlwaysIncludedShaders added=" + added + " total=" + arr.arraySize);
            }
            catch (Exception e)
            {
                Debug.LogWarning("[RaftPort] EnsureAlwaysIncludedShaders failed: " + e);
            }
        }

        /// <summary>仓库里没有 Boot.unity 时，用编辑器脚本生成（避免手写 YAML）。</summary>
        public static void EnsureBootScene()
        {
            if (File.Exists(BootScenePath)) return;
            Directory.CreateDirectory(Path.GetDirectoryName(BootScenePath) ?? "Assets/Scenes");
            var scene = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            var go = new GameObject("RaftBoot");
            go.AddComponent<RaftPort.RaftBoot>();
            EditorSceneManager.SaveScene(scene, BootScenePath);
            AssetDatabase.Refresh();
            Debug.Log("[RaftPort] Boot scene generated: " + BootScenePath);
        }

        static string Escape(string s)
        {
            return (s ?? string.Empty).Replace("\\", "\\\\").Replace("\"", "\\\"");
        }
    }
}