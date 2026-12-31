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
                System.IntPtr prevAffinity;
                bool affinityChanged = PrepareBuildMemoryAndParallelism(out prevAffinity);
                BuildReport report;
                try
                {
                    report = BuildPipeline.BuildPlayer(opts);
                }
                finally
                {
                    if (affinityChanged) RestoreAffinity(prevAffinity);
                }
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
                try { WriteEditorLogTail(); } catch { }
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

        static int GetEditorRssMb()
        {
            try
            {
                foreach (string line in File.ReadAllLines("/proc/self/status"))
                {
                    if (line.StartsWith("VmRSS:"))
                    {
                        string kb = line.Substring(5).Trim().Split(' ')[0];
                        return int.Parse(kb) / 1024;
                    }
                }
            }
            catch { }
            return -1;
        }


        static bool PrepareBuildMemoryAndParallelism(out System.IntPtr originalAffinity)
        {
            originalAffinity = System.IntPtr.Zero;
            int rssBefore = GetEditorRssMb();
            // Free unreferenced Editor assets and managed objects before IL2CPP C++ workers spawn.
            try { Resources.UnloadUnusedAssets(); } catch { }
            try { GC.Collect(); GC.WaitForPendingFinalizers(); GC.Collect(); } catch { }
            int rssAfterGc = GetEditorRssMb();

            bool changed = false;
            try
            {
                var proc = System.Diagnostics.Process.GetCurrentProcess();
                originalAffinity = proc.ProcessorAffinity;
                long mask = originalAffinity.ToInt64();
                // Restrict CPU affinity to 2 logical cores for Unity and its Bee/clang child processes
                // so concurrent C++ translation units stay under the container RAM ceiling.
                if (mask == 0 || (mask & (mask - 1)) != 0)
                {
                    if (mask == 0 || mask > 3)
                    {
                        var twoCoreMask = new System.IntPtr(0x3);
                        proc.ProcessorAffinity = twoCoreMask;
                        changed = (proc.ProcessorAffinity.ToInt64() != mask);
                    }
                }
            }
            catch (Exception ex)
            {
                Debug.LogWarning("[OfflineFull] ProcessorAffinity cap skipped: " + ex.Message);
            }
            Debug.Log("[OfflineFull] PREBUILD_MEM rssMb=" + rssBefore + " -> " + rssAfterGc
                + " affOrig=0x" + originalAffinity.ToInt64().ToString("X") + " affinityCapped=" + changed);
            return changed;
        }

        static void RestoreAffinity(System.IntPtr originalAffinity)
        {
            try
            {
                var proc = System.Diagnostics.Process.GetCurrentProcess();
                proc.ProcessorAffinity = originalAffinity;
                Debug.Log("[OfflineFull] ProcessorAffinity restored to 0x" + proc.ProcessorAffinity.ToInt64().ToString("X"));
            }
            catch (Exception ex)
            {
                Debug.LogWarning("[OfflineFull] RestoreAffinity warning: " + ex.Message);
            }
        }

        static void WriteEditorLogTail()
        {
            string home = Environment.GetEnvironmentVariable("HOME") ?? "/root";
            string[] candidates =
            {
                Path.Combine(home, ".local/share/unity3d/Editor/Editor.log"),
                Path.Combine(home, ".local/share/unity3d/Editor/editor.log"),
            };
            foreach (string p in candidates)
            {
                if (!File.Exists(p)) continue;
                using (var fs = new FileStream(p, FileMode.Open, FileAccess.Read, FileShare.ReadWrite))
                {
                    long take = Math.Min(fs.Length, 128 * 1024);
                    fs.Seek(-take, SeekOrigin.End);
                    byte[] buf = new byte[take];
                    int read = 0;
                    while (read < take)
                    {
                        int n = fs.Read(buf, read, (int)(take - read));
                        if (n <= 0) break;
                        read += n;
                    }
                    File.WriteAllText(Path.Combine(EvidenceDir, "editor_log_tail.txt"), Encoding.UTF8.GetString(buf, 0, read));
                }
                return;
            }
        }
    }
}
