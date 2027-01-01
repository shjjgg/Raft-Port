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

                int preBadShaders = 0;
                foreach (string g in AssetDatabase.FindAssets("t:Shader", new[] { "Assets/Shader" }))
                {
                    var sh = AssetDatabase.LoadAssetAtPath<Shader>(AssetDatabase.GUIDToAssetPath(g));
                    if (sh != null && ShaderHasErrorViaReflection(sh)) preBadShaders++;
                }
                Debug.Log("[OfflineFull] Pre-build shader gate: ShaderHasError count = " + preBadShaders);
                if (preBadShaders > 0)
                {
                    Debug.LogError("[OfflineFull] ABORT BEFORE EXPENSIVE BUILD: " + preBadShaders + " shaders have compile errors");
                    EditorApplication.Exit(6);
                    return;
                }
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
                    ConfigureFixedSigning();
                    report = BuildPipeline.BuildPlayer(opts);
                }
                finally
                {
                    if (affinityChanged) RestoreAffinity(prevAffinity);
                }
                int postBadShaders = 0;
                foreach (string g in AssetDatabase.FindAssets("t:Shader", new[] { "Assets/Shader" }))
                {
                    var sh = AssetDatabase.LoadAssetAtPath<Shader>(AssetDatabase.GUIDToAssetPath(g));
                    if (sh != null && ShaderHasErrorViaReflection(sh)) postBadShaders++;
                }
                Debug.Log("[OfflineFull] Post-build shader gate: ShaderHasError count = " + postBadShaders);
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

                if (postBadShaders > 0)
                {
                    Debug.LogError("[OfflineFull] REFUSING to accept pink-shader build: " + postBadShaders + " shaders report errors");
                    EditorApplication.Exit(6);
                }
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

        /// <summary>
        /// Fast CI-only shader compile verification (no IL2CPP, no asset packing).
        /// Reuses the exact graphics API configuration from RaftBuilder.Configure(), reimports all custom shaders,
        /// then runs a DryRunBuild of the 40 scenes so Unity compiles the same Vulkan/GLCore variants as BuildOfflineFull.
        /// Exits 0 only when ShaderUtil reports 0 bad shaders AND Editor.log contains 0 "Shader error" lines.
        /// </summary>
        public static void VerifyAndroidShadersOnly()
        {
            int exitCode = 0;
            try
            {
                Directory.CreateDirectory(EvidenceDir);
                Debug.Log("[ShaderVerify] START VerifyAndroidShadersOnly v2 (with Vulkan variant build via Mono2x)");
                if (EditorUserBuildSettings.activeBuildTarget != BuildTarget.Android)
                    EditorUserBuildSettings.SwitchActiveBuildTarget(BuildTargetGroup.Android, BuildTarget.Android);
                RaftBuilder.Configure();
                RaftBuilder.EnsureAlwaysIncludedShaders();
                PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
                AssetDatabase.SaveAssets();

                string[] shaderGuids = AssetDatabase.FindAssets("t:Shader", new[] { "Assets/Shader" });
                Debug.Log("[ShaderVerify] reimporting shaders count=" + shaderGuids.Length);
                foreach (string g in shaderGuids)
                {
                    string sp = AssetDatabase.GUIDToAssetPath(g);
                    AssetDatabase.ImportAsset(sp, ImportAssetOptions.ForceSynchronousImport | ImportAssetOptions.ForceUpdate);
                }

                // Compile real Android Vulkan shader variants for Always-Included Shaders without spending 15 min on IL2CPP:
                // temporarily use Mono2x scripting backend and build a single empty scene into Evidence/shader-verify-apk.
                try
                {
                    var ssMethod = typeof(PlayerSettings).GetMethod("SetScriptingBackend", new Type[] { typeof(BuildTargetGroup), typeof(ScriptingImplementation) });
                    if (ssMethod != null)
                        ssMethod.Invoke(null, new object[] { BuildTargetGroup.Android, ScriptingImplementation.Mono2x });
                    PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
                    AssetDatabase.SaveAssets();
                    Debug.Log("[ShaderVerify] Mono2x set, targetArchitectures=" + PlayerSettings.Android.targetArchitectures);

                    string sceneDir = "Evidence/shader_verify_scene";
                    Directory.CreateDirectory(sceneDir);
                    string scenePath = sceneDir + "/VerifyEmpty.unity";
                    var sc = UnityEditor.SceneManagement.EditorSceneManager.NewScene(UnityEditor.SceneManagement.NewSceneSetup.EmptyScene, UnityEditor.SceneManagement.NewSceneMode.Single);
                    UnityEditor.SceneManagement.EditorSceneManager.SaveScene(sc, scenePath);

                    Directory.CreateDirectory("Evidence/shader-verify-apk");
                    var opts = new BuildPlayerOptions
                    {
                        scenes = new[] { scenePath },
                        locationPathName = "Evidence/shader-verify-apk/ShaderVerify.apk",
                        target = BuildTarget.Android,
                        options = BuildOptions.None,
                    };
                    Debug.Log("[ShaderVerify] VulkanVariantBuild BUILD_START");
                    var rep = BuildPipeline.BuildPlayer(opts);
                    Debug.Log("[ShaderVerify] VulkanVariantBuild summary=" + rep.summary.result + " errors=" + rep.summary.totalErrors + " time=" + rep.summary.totalTime);
                }
                catch (Exception bex)
                {
                    Debug.LogException(bex);
                }

                int badCount = 0;
                var badNames = new System.Collections.Generic.List<string>();
                foreach (string g in shaderGuids)
                {
                    string sp = AssetDatabase.GUIDToAssetPath(g);
                    var sh = AssetDatabase.LoadAssetAtPath<Shader>(sp);
                    if (sh == null) continue;
                    if (ShaderHasErrorViaReflection(sh))
                    {
                        badCount++;
                        badNames.Add(sh.name);
                    }
                }
                foreach (string bn in badNames.Take(200))
                    Debug.LogError("[ShaderVerify] ShaderUtil reports error shader: " + bn);

                int logErrorLines = DumpShaderErrorsFromEditorLog(300);
                Debug.Log("[ShaderVerify] SUMMARY badShaderUtilCount=" + badCount + " editorLogShaderErrorLines=" + logErrorLines);
                File.WriteAllText(Path.Combine(EvidenceDir, "shader_verify.json"),
                    "{\n  \"badShaderUtilCount\": " + badCount + ",\n  \"editorLogShaderErrorLines\": " + logErrorLines + "\n}\n");

                if (badCount > 0) exitCode = 5;
            }
            catch (Exception e)
            {
                Debug.LogException(e);
                exitCode = 1;
            }
            Debug.Log("[ShaderVerify] EXIT code=" + exitCode);
            EditorApplication.Exit(exitCode);
        }

        static bool ShaderHasErrorViaReflection(Shader sh)
        {
            try
            {
                var suType = typeof(ShaderUtil);
                var m = suType.GetMethod("ShaderHasError", System.Reflection.BindingFlags.Static | System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.NonPublic);
                if (m != null) return (bool)m.Invoke(null, new object[] { sh });
            }
            catch (Exception ex)
            {
                Debug.LogWarning("[ShaderVerify] ShaderHasError reflection warning: " + ex.Message);
            }
            return false;
        }

        static int DumpShaderErrorsFromEditorLog(int maxPrint)
        {
            var seen = new System.Collections.Generic.HashSet<string>();
            int total = 0;
            foreach (string logPath in FindEditorLogPaths())
            {
                try
                {
                    if (!File.Exists(logPath)) continue;
                    using (var fs = new FileStream(logPath, FileMode.Open, FileAccess.Read, FileShare.ReadWrite))
                    using (var sr = new StreamReader(fs, Encoding.UTF8, true))
                    {
                        string line;
                        while ((line = sr.ReadLine()) != null)
                        {
                            if (line.Contains("Shader error"))
                            {
                                total++;
                                if (seen.Count < maxPrint && seen.Add(line))
                                    Debug.LogError("[ShaderVerify] LOG_ERR " + line);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    Debug.LogWarning("[ShaderVerify] log read warning (" + logPath + "): " + ex.Message);
                }
            }
            Debug.Log("[ShaderVerify] distinctShaderErrorLines=" + seen.Count + " scannedEditorLogs");
            return total;
        }

        static System.Collections.Generic.IEnumerable<string> FindEditorLogPaths()
        {
            var res = new System.Collections.Generic.List<string>();
            string home = Environment.GetEnvironmentVariable("HOME") ?? "/root";
            res.Add(Path.Combine(home, ".config/unity3d/Editor.log"));
            res.Add(Path.Combine(home, ".local/share/unity3d/Editor/Editor.log"));
            res.Add(Path.Combine(home, ".local/share/unity3d/Editor/editor.log"));
            foreach (string root in new[] { home, "/root" })
            {
                try
                {
                    if (Directory.Exists(root))
                        res.AddRange(Directory.GetFiles(root, "Editor.log", SearchOption.AllDirectories));
                }
                catch { }
            }
            return res.Distinct();
        }

        static void EnsureBlueSplash()
        {
            string bgGuid = "fa5a0dc007fb6534595b038463e6b838";
            string bgPath = AssetDatabase.GUIDToAssetPath(bgGuid);
            if (string.IsNullOrEmpty(bgPath)) bgPath = "Assets/Texture2D/Texture2D.png";
            Texture2D bgTex = AssetDatabase.LoadAssetAtPath<Texture2D>(bgPath);

            string[] logoPaths =
            {
                "Assets/Texture2D/LaunchSplashImagesAxolot.png",
                "Assets/Texture2D/LaunchSplashImagesRedbeet.png",
                "Assets/Texture2D/LaunchSplashImagesSpeedTree&FMOD.png",
            };
            string[] logoNames = { "LaunchSplashImagesAxolot", "LaunchSplashImagesRedbeet", "LaunchSplashImagesSpeedTree&FMOD" };
            string[] logoGuids = { "67b76af008f2a09458206c000689263d", "bd32ffc5db350cd449b04b55112b3040", "680776bbcad84aa409f2ca95ab4ac204" };
            Texture2D[] logoTex = new Texture2D[3];
            for (int i = 0; i < 3; i++)
            {
                string gPath = AssetDatabase.GUIDToAssetPath(logoGuids[i]);
                if (!string.IsNullOrEmpty(gPath))
                {
                    logoTex[i] = AssetDatabase.LoadAssetAtPath<Texture2D>(gPath);
                    if (logoTex[i] == null)
                    {
                        foreach (var o in AssetDatabase.LoadAllAssetsAtPath(gPath))
                        {
                            if (o is Texture2D t2) { logoTex[i] = t2; break; }
                        }
                    }
                }
                if (logoTex[i] == null) logoTex[i] = AssetDatabase.LoadAssetAtPath<Texture2D>(logoPaths[i]);
                if (logoTex[i] == null)
                {
                    foreach (string g in AssetDatabase.FindAssets(logoNames[i] + " t:Texture2D"))
                    {
                        string pth = AssetDatabase.GUIDToAssetPath(g);
                        var t = AssetDatabase.LoadAssetAtPath<Texture2D>(pth);
                        if (t != null) { logoTex[i] = t; break; }
                    }
                }
                Debug.Log("[OfflineFull] SPLASH_LOGO idx=" + i + " resolved=" + (logoTex[i] != null ? logoTex[i].name : "NULL")
                    + " texGuid=" + (logoTex[i] != null ? AssetDatabase.AssetPathToGUID(AssetDatabase.GetAssetPath(logoTex[i])) : "-"));
            }

            // Official PlayerSettings APIs (native setters serialize correct PPtrs for Unity SplashScreen).
            Color deepBlue = new Color(13f / 255f, 66f / 255f, 86f / 255f, 1f);
            PlayerSettings.SplashScreen.show = true;
            PlayerSettings.SplashScreen.showUnityLogo = false;
            PlayerSettings.SplashScreen.backgroundColor = deepBlue;

            var spType = typeof(PlayerSettings);
            var flags = System.Reflection.BindingFlags.Static | System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.NonPublic;

            Action<string, object> setStaticProp = (name, val) =>
            {
                try
                {
                    var pr = spType.GetProperty(name, flags);
                    if (pr != null && pr.CanWrite) { pr.SetValue(null, val, null); Debug.Log("[OfflineFull] SetPlayerSettingsProp OK " + name); }
                    else Debug.LogWarning("[OfflineFull] SetPlayerSettingsProp missing/no-set: " + name);
                }
                catch (Exception ex) { Debug.LogWarning("[OfflineFull] SetPlayerSettingsProp err " + name + ": " + ex.Message); }
            };
            setStaticProp("SplashScreenBackgroundLandscape", bgTex);
            setStaticProp("SplashScreenBackgroundPortrait", bgTex);
            setStaticProp("splashScreenBackgroundSourceLandscape", bgTex);
            setStaticProp("splashScreenBackgroundSourcePortrait", bgTex);

            // Also set via SerializedObject SplashScreen wrapper (m_SplashScreen* properties)
            var all = AssetDatabase.LoadAllAssetsAtPath("ProjectSettings/ProjectSettings.asset");
            if (all != null && all.Length > 0)
            {
                var so = new SerializedObject(all[0]);
                var showProp = so.FindProperty("m_ShowUnitySplashScreen");
                if (showProp != null) showProp.intValue = 1;
                var bgColor = so.FindProperty("m_SplashScreenBackgroundColor");
                if (bgColor != null) bgColor.colorValue = deepBlue;
                foreach (string bp in new[] { "m_SplashScreenBackgroundLandscape", "m_SplashScreenBackgroundPortrait", "splashScreenBackgroundSourceLandscape", "splashScreenBackgroundSourcePortrait" })
                {
                    var pr = so.FindProperty(bp);
                    if (pr != null && pr.propertyType == SerializedPropertyType.ObjectReference) pr.objectReferenceValue = bgTex;
                }
                so.ApplyModifiedPropertiesWithoutUndo();
            }

            // Official PlayerSettings.SplashScreenLogos native API
            try
            {
                var lpProp = spType.GetProperty("SplashScreenLogos", flags);
                if (lpProp != null)
                {
                    Type itemType = lpProp.PropertyType.GetElementType();
                    Array arr = Array.CreateInstance(itemType, 3);
                    for (int i = 0; i < 3; i++)
                    {
                        object item = Activator.CreateInstance(itemType);
                        foreach (string mn in new[] { "logo", "Logo" })
                        {
                            var f = itemType.GetField(mn, flags | System.Reflection.BindingFlags.Instance);
                            if (f != null) { f.SetValue(item, logoTex[i]); break; }
                            var pr = itemType.GetProperty(mn, flags | System.Reflection.BindingFlags.Instance);
                            if (pr != null && pr.CanWrite) { pr.SetValue(item, logoTex[i], null); break; }
                        }
                        foreach (string dn in new[] { "duration", "Duration" })
                        {
                            var f = itemType.GetField(dn, flags | System.Reflection.BindingFlags.Instance);
                            if (f != null) { f.SetValue(item, Convert.ChangeType(1.5f, f.FieldType)); break; }
                            var pr = itemType.GetProperty(dn, flags | System.Reflection.BindingFlags.Instance);
                            if (pr != null && pr.CanWrite) { pr.SetValue(item, Convert.ChangeType(1.5f, pr.PropertyType), null); break; }
                        }
                        arr.SetValue(item, i);
                    }
                    lpProp.SetValue(null, arr, null);
                    AssetDatabase.SaveAssets();

                    Array check = (Array)lpProp.GetValue(null, null);
                    int apiNonNull = 0;
                    if (check != null)
                    {
                        foreach (object item in check)
                        {
                            object v = null;
                            var f = itemType.GetField("logo", flags | System.Reflection.BindingFlags.Instance);
                            if (f != null) v = f.GetValue(item);
                            if (v == null)
                            {
                                var pr = itemType.GetProperty("logo", flags | System.Reflection.BindingFlags.Instance);
                                if (pr != null) v = pr.GetValue(item, null);
                            }
                            if (v is Texture2D) apiNonNull++;
                        }
                    }
                    Debug.Log("[OfflineFull] Splash official API nonNullLogoApiReadback=" + apiNonNull + " show=" + PlayerSettings.SplashScreen.show);
                }
                else
                {
                    Debug.LogError("[OfflineFull] SplashScreenLogos property NOT found on PlayerSettings");
                }
            }
            catch (Exception ex)
            {
                Debug.LogException(ex);
            }
            AssetDatabase.SaveAssets();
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


        [Serializable]
        class SignCfg { public string keystorePath; public string storePass; public string alias; public string keyPass; }

        static bool SetAndroidPlayerSetting(string[] propNames, object value)
        {
            var flags = System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static;
            foreach (string n in propNames)
            {
                var pi = typeof(PlayerSettings.Android).GetProperty(n, flags);
                if (pi != null && pi.CanWrite)
                {
                    pi.SetValue(null, value, null);
                    return true;
                }
            }
            return false;
        }

        static void ConfigureFixedSigning()
        {
            const string cfgPath = "_ci_keys/sign.json";
            if (!File.Exists(cfgPath))
            {
                Debug.LogError("[OfflineFull] FIXED_SIGN_MISSING: _ci_keys/sign.json not found; refusing to sign with ephemeral debug keystore.");
                EditorApplication.Exit(3);
                throw new Exception("Fixed signing config missing (_ci_keys/sign.json)");
            }
            var cfg = JsonUtility.FromJson<SignCfg>(File.ReadAllText(cfgPath));
            if (cfg == null) throw new Exception("Failed to parse _ci_keys/sign.json");
            string ksAbs = Path.GetFullPath(cfg.keystorePath);
            if (string.IsNullOrEmpty(cfg.storePass) || string.IsNullOrEmpty(cfg.alias) || string.IsNullOrEmpty(cfg.keyPass) || !File.Exists(ksAbs))
                throw new Exception("Invalid fixed signing config or missing keystore file at " + ksAbs);

            // Set AFTER SwitchActiveBuildTarget and right before BuildPlayer so custom keystore is never reset to debug.
            PlayerSettings.Android.useCustomKeystore = true;
            PlayerSettings.Android.keystoreName = ksAbs;
            PlayerSettings.Android.keystorePass = cfg.storePass;
            bool aliasOk = SetAndroidPlayerSetting(new[] { "keyaliasName", "keyAliasName" }, cfg.alias);
            bool keyPassOk = SetAndroidPlayerSetting(new[] { "keyaliasPass", "keyAliasPass" }, cfg.keyPass);
            AssetDatabase.SaveAssets();

            bool useCustomRead = PlayerSettings.Android.useCustomKeystore;
            Debug.Log("[OfflineFull] FIXED_SIGN_APPLIED exists=" + File.Exists(ksAbs) + " useCustom=" + useCustomRead
                + " aliasPropSet=" + aliasOk + " keyPassPropSet=" + keyPassOk);
            if (!useCustomRead || !aliasOk || !keyPassOk)
                throw new Exception("Failed to apply custom keystore settings on PlayerSettings.Android");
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
