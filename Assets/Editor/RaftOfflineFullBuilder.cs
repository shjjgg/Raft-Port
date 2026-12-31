using System;
using System.IO;
using System.Linq;
using System.Text;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEngine;

namespace RaftPort.EditorTools
{
    /// <summary>
    /// 完整版单离线 APK 构建入口（GameCI buildMethod = RaftPort.EditorTools.RaftOfflineFullBuilder.BuildOfflineFull）。
    /// BuildPlayerOptions.scenes 直接放入 EditorBuildSettings 原版 40 个场景（index 0 = MainMenuScene，与 PC 一致）；
    /// 不插入空 Boot 场景、不走外置 AssetBundle、运行时零网络下载；
    /// forceInternetPermission=false、useAPKExpansionFiles=false，输出单一离线 APK。
    /// </summary>
    public static class RaftOfflineFullBuilder
    {
        public const string OutputApk = "build/Android/RaftOfflineFull.apk";
        public const string EvidenceDir = "Evidence";

        static readonly string[] ExtraAssetsToKeep =
        {
            "Assets/Font/Roboto-Bold.ttf",
            "Assets/MonoBehaviour/InputSystem.inputsettings.asset",
            "Assets/Sprite/LaunchSplashImagesAxolot.asset",
            "Assets/Sprite/LaunchSplashImagesRedbeet.asset",
            "Assets/Sprite/LaunchSplashImagesSpeedTree&FMOD.asset",
            "Assets/Texture2D/LaunchSplashImagesAxolot.png",
            "Assets/Texture2D/LaunchSplashImagesRedbeet.png",
            "Assets/Texture2D/LaunchSplashImagesSpeedTree&FMOD.png",
            "Assets/Texture2D/Texture2D.png",
        };

        public static void BuildOfflineFull()
        {
            try
            {
                RaftBuilder.Configure();
                // 局域网联机需要 Android INTERNET 权限才能收发本地 socket 数据包（APK 本身完全离线、零网络下载）。
                PlayerSettings.Android.forceInternetPermission = true;
                PlayerSettings.Android.useAPKExpansionFiles = false;

                RaftBuilder.EnsureAlwaysIncludedShaders();
                BuildPortFullAssetKeeper();
                EnsureBlueSplash();

                var scenes = EditorBuildSettings.scenes
                    .Where(s => s.enabled && !string.IsNullOrEmpty(s.path) && !s.path.EndsWith("Boot.unity"))
                    .Select(s => s.path)
                    .ToArray();

                if (scenes.Length != 40)
                    throw new Exception("Expected 40 build scenes for full offline build, got " + scenes.Length);
                if (!scenes[0].Contains("MainMenuScene") || !scenes[1].EndsWith("/MainScene.unity"))
                    throw new Exception("Unexpected scene order: [0]=" + scenes[0] + " [1]=" + scenes[1]);

                Directory.CreateDirectory(Path.GetDirectoryName(OutputApk) ?? "build/Android");
                Directory.CreateDirectory(EvidenceDir);

                var opts = new BuildPlayerOptions
                {
                    scenes = scenes,
                    locationPathName = OutputApk,
                    target = BuildTarget.Android,
                    options = BuildOptions.None,
                };

                Debug.Log("[OfflineFull] BUILD_START scenes=" + scenes.Length + " unity=" + Application.unityVersion);
                try
                {
                    // Unity 2021.3 SetCompressionType(BuildTargetGroup, internal enum Compression) is internal-typed -> invoke via reflection.
                    var sm = typeof(EditorUserBuildSettings).GetMethod("SetCompressionType", System.Reflection.BindingFlags.Static | System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.NonPublic);
                    if (sm != null)
                    {
                        var pType = sm.GetParameters()[1].ParameterType;
                        sm.Invoke(null, new object[] { BuildTargetGroup.Android, System.Enum.Parse(pType, "Lz4HC") });
                    }
                }
                catch (Exception ce) { Debug.LogWarning("[OfflineFull] SetCompressionType Lz4HC skipped: " + ce.Message); }
                BuildReport report = BuildPipeline.BuildPlayer(opts);
                BuildSummary s = report.summary;

                long apkBytes = File.Exists(OutputApk) ? new FileInfo(OutputApk).Length : 0L;
                var sb = new StringBuilder();
                sb.AppendLine("{");
                sb.AppendLine("  \"result\": \"" + s.result + "\",");
                sb.AppendLine("  \"totalSize\": " + s.totalSize + ",");
                sb.AppendLine("  \"totalErrors\": " + s.totalErrors + ",");
                sb.AppendLine("  \"totalWarnings\": " + s.totalWarnings + ",");
                sb.AppendLine("  \"totalTime\": \"" + s.totalTime + "\",");
                sb.AppendLine("  \"apkBytes\": " + apkBytes + ",");
                sb.AppendLine("  \"sceneCount\": " + scenes.Length + ",");
                sb.AppendLine("  \"outputPath\": \"" + OutputApk + "\"");
                sb.AppendLine("}");
                File.WriteAllText(Path.Combine(EvidenceDir, "build_report.json"), sb.ToString());
                Debug.Log("[OfflineFull] BUILD_RESULT " + s.result + " apkBytes=" + apkBytes + " totalSize=" + s.totalSize
                    + " errors=" + s.totalErrors + " warnings=" + s.totalWarnings + " time=" + s.totalTime);

                if (s.result != BuildResult.Succeeded || apkBytes <= 0)
                    EditorApplication.Exit(1);
            }
            catch (Exception e)
            {
                Debug.LogException(e);
                try
                {
                    Directory.CreateDirectory(EvidenceDir);
                    File.WriteAllText(Path.Combine(EvidenceDir, "build_error.txt"), e.ToString());
                }
                catch { }
                EditorApplication.Exit(1);
            }
        }

        static void EnsureBlueSplash()
        {
            // Restore exact PC SplashScreen background texture (blue sea splash) + 3 logos (3s each).
            Texture2D bgTex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Texture2D/Texture2D.png");
            var all = AssetDatabase.LoadAllAssetsAtPath("ProjectSettings/ProjectSettings.asset");
            if (all == null || all.Length == 0)
            {
                Debug.LogWarning("[OfflineFull] Splash: ProjectSettings asset not found");
                return;
            }
            var so = new SerializedObject(all[0]);
            int changed = 0;
            string[] bgProps = { "m_SplashScreenBackgroundLandscape", "splashScreenBackgroundSourceLandscape", "m_SplashScreenBackgroundLandscapeSource", "m_SplashScreenBackgroundSourceLandscape" };
            foreach (string propName in bgProps)
            {
                var prop = so.FindProperty(propName);
                if (prop != null && bgTex != null)
                {
                    prop.objectReferenceValue = bgTex;
                    changed++;
                }
            }
            var durArr = so.FindProperty("m_SplashScreenLogos");
            if (durArr != null && durArr.isArray)
            {
                for (int i = 0; i < durArr.arraySize; i++)
                {
                    var el = durArr.GetArrayElementAtIndex(i);
                    var dur = el.FindPropertyRelative("duration");
                    if (dur != null) dur.floatValue = 3f;
                }
            }
            so.ApplyModifiedPropertiesWithoutUndo();
            AssetDatabase.SaveAssets();
            Debug.Log("[OfflineFull] Splash ensured bg=" + (bgTex != null) + " bgPropsSet=" + changed + " logos=" + (durArr != null && durArr.isArray ? durArr.arraySize : -1));
        }

        static void BuildPortFullAssetKeeper()
        {
            const string assetPath = "Assets/Resources/PortFullAssetKeeper.asset";
            var so = AssetDatabase.LoadAssetAtPath<PortFullAssetKeeper>(assetPath);
            if (so == null)
            {
                so = ScriptableObject.CreateInstance<PortFullAssetKeeper>();
                AssetDatabase.CreateAsset(so, assetPath);
            }
            so.assets = ExtraAssetsToKeep
                .Select(AssetDatabase.LoadAssetAtPath<UnityEngine.Object>)
                .Where(o => o != null)
                .ToArray();
            EditorUtility.SetDirty(so);
            AssetDatabase.SaveAssets();
            Debug.Log("[OfflineFull] PortFullAssetKeeper loaded " + so.assets.Length + " extra assets");
        }
    }
}
