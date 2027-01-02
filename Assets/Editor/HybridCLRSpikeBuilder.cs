using System;
using System.IO;
using System.Linq;
using HybridCLR.Editor;
using HybridCLR.Editor.Commands;
using HybridCLR.Editor.Installer;
using HybridCLR.Editor.Settings;
using UnityEditor;
using UnityEditorInternal;
using UnityEngine;

namespace RaftPort.EditorTools
{
    // Isolated HybridCLR spike entry point. It does not modify Raft gameplay code/assets;
    // it only prepares the local HybridCLR il2cpp, generates the tiny hot-update probe,
    // stages that DLL into Resources, and then invokes the existing MainMenuScene builder.
    public static class HybridCLRSpikeBuilder
    {
        const string ProbeAssembly = "HybridCLRProbe";
        const string LogTag = "[HybridCLRSpike]";

        public static void BuildMainMenuSpike()
        {
            try
            {
                Directory.CreateDirectory("Evidence");
                Debug.Log(LogTag + " START unity=" + Application.unityVersion + " target=" + EditorUserBuildSettings.activeBuildTarget);
                if (EditorUserBuildSettings.activeBuildTarget != BuildTarget.Android)
                {
                    bool switched = EditorUserBuildSettings.SwitchActiveBuildTarget(BuildTargetGroup.Android, BuildTarget.Android);
                    Debug.Log(LogTag + " SWITCH_TARGET result=" + switched + " active=" + EditorUserBuildSettings.activeBuildTarget);
                    if (!switched || EditorUserBuildSettings.activeBuildTarget != BuildTarget.Android)
                        throw new Exception("Unable to switch active build target to Android");
                }
                EditorUserBuildSettings.development = false;
                PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
                Debug.Log(LogTag + " ARCH targetArchitectures=" + PlayerSettings.Android.targetArchitectures
                    + " scriptingBackend=" + PlayerSettings.GetScriptingBackend(BuildTargetGroup.Android));

                ConfigureHybridCLR();
                EnsureInstalled();

                Debug.Log(LogTag + " GENERATE_ALL_BEGIN");
                GenerateAllMainMenuScoped();
                Debug.Log(LogTag + " GENERATE_ALL_END");

                StageProbeDll();
                WritePrepareReport();

                Debug.Log(LogTag + " BUILD_MAINMENU_BEGIN");
                RaftOfflineFullBuilder.BuildOfflineMainMenu();
                Debug.Log(LogTag + " BUILD_MAINMENU_RETURNED");
            }
            catch (Exception e)
            {
                Debug.LogException(e);
                try
                {
                    Directory.CreateDirectory("Evidence");
                    File.WriteAllText("Evidence/hybridclr_spike_error.txt", e.ToString());
                }
                catch { }
                EditorApplication.Exit(1);
            }
        }

        static void ConfigureHybridCLR()
        {
            HybridCLRSettings s = HybridCLRSettings.LoadOrCreate();
            s.enable = true;
            s.useGlobalIl2cpp = false;
            s.hybridclrRepoURL = "https://github.com/focus-creative-games/hybridclr";
            s.il2cppPlusRepoURL = "https://github.com/focus-creative-games/il2cpp_plus";
            s.hotUpdateAssemblyDefinitions = new AssemblyDefinitionAsset[0];
            s.hotUpdateAssemblies = new[] { ProbeAssembly };
            s.preserveHotUpdateAssemblies = new string[0];
            s.externalHotUpdateAssembliyDirs = new string[0];
            s.patchAOTAssemblies = new string[0];
            s.hotUpdateDllCompileOutputRootDir = "HybridCLRData/HotUpdateDlls";
            s.strippedAOTDllOutputRootDir = "HybridCLRData/AssembliesPostIl2CppStrip";
            s.outputLinkFile = "HybridCLRGenerate/link.xml";
            s.outputAOTGenericReferenceFile = "HybridCLRGenerate/AOTGenericReferences.cs";
            s.maxGenericReferenceIteration = 10;
            s.maxMethodBridgeGenericIteration = 10;
            HybridCLRSettings.Save();
            Debug.Log(LogTag + " SETTINGS hotUpdate=" + ProbeAssembly + " patchAOT=0 repo=" + s.hybridclrRepoURL
                + " useGlobalIl2cpp=" + s.useGlobalIl2cpp);
        }

        static void EnsureInstalled()
        {
            var installer = new InstallerController();
            Debug.Log(LogTag + " INSTALL_STATE before=" + installer.HasInstalledHybridCLR()
                + " pkg=" + installer.PackageVersion + " installed=" + installer.InstalledLibil2cppVersion);
            if (!installer.HasInstalledHybridCLR() || installer.PackageVersion != installer.InstalledLibil2cppVersion)
            {
                Debug.Log(LogTag + " INSTALL_BEGIN");
                installer.InstallDefaultHybridCLR();
                Debug.Log(LogTag + " INSTALL_END");
            }
            if (!installer.HasInstalledHybridCLR())
                throw new Exception("HybridCLR local il2cpp install failed");
            Debug.Log(LogTag + " INSTALL_READY version=" + installer.InstalledLibil2cppVersion
                + " localIl2cpp=" + SettingsUtil.LocalIl2CppDir);
        }

        static void LogStage(string stage)
        {
            string line = DateTime.UtcNow.ToString("HH:mm:ss") + " " + stage;
            Debug.Log(LogTag + " STAGE " + line);
            try
            {
                Directory.CreateDirectory("Evidence");
                File.AppendAllText("Evidence/hybridclr_spike_progress.txt", line + "\n");
            }
            catch { }
        }

        static void GenerateAllMainMenuScoped()
        {
            BuildTarget target = EditorUserBuildSettings.activeBuildTarget;
            var installer = new InstallerController();
            if (!installer.HasInstalledHybridCLR())
                throw new Exception("HybridCLR local il2cpp is not installed before GenerateAll");

            LogStage("COMPILE_DLL_BEGIN");
            CompileDllCommand.CompileDll(target, EditorUserBuildSettings.development);
            LogStage("COMPILE_DLL_END");

            LogStage("IL2CPP_DEF_BEGIN");
            Il2CppDefGeneratorCommand.GenerateIl2CppDef();
            LogStage("IL2CPP_DEF_END");

            LogStage("LINK_XML_BEGIN");
            LinkGeneratorCommand.GenerateLinkXml(target);
            LogStage("LINK_XML_END");

            // HybridCLR's StripAOTDllCommand builds every enabled scene. In this Raft project
            // scene 55 (Landmark_Temperance) stalls build-time scene processing, so scope the
            // stripped-AOT probe build to MainMenuScene and restore the project list immediately.
            EditorBuildSettingsScene[] originalScenes = EditorBuildSettings.scenes;
            try
            {
                var main = originalScenes
                    .Where(s => s.enabled && !string.IsNullOrEmpty(s.path) && s.path.Contains("MainMenuScene"))
                    .ToArray();
                if (main.Length == 0)
                    throw new Exception("MainMenuScene not found in EditorBuildSettings");
                EditorBuildSettings.scenes = new[] { main[0] };
                LogStage("STRIP_AOT_BEGIN scenes=1 path=" + main[0].path);
                StripAOTDllCommand.GenerateStripedAOTDlls(target);
                LogStage("STRIP_AOT_END");
            }
            finally
            {
                EditorBuildSettings.scenes = originalScenes;
                LogStage("SCENES_RESTORED count=" + EditorBuildSettings.scenes.Length);
            }

            LogStage("METHOD_BRIDGE_BEGIN");
            MethodBridgeGeneratorCommand.GenerateMethodBridgeAndReversePInvokeWrapper(target);
            LogStage("METHOD_BRIDGE_END");

            LogStage("AOT_REF_BEGIN");
            AOTReferenceGeneratorCommand.GenerateAOTGenericReference(target);
            LogStage("AOT_REF_END");
        }

        static void StageProbeDll()
        {
            string src = "HybridCLRData/HotUpdateDlls/Android/" + ProbeAssembly + ".dll";
            if (!File.Exists(src))
                throw new FileNotFoundException("Hot update probe DLL not found", src);
            string dst = "Assets/Resources/" + ProbeAssembly + ".bytes";
            File.Copy(src, dst, true);
            AssetDatabase.Refresh();
            AssetDatabase.ImportAsset(dst, ImportAssetOptions.ForceUpdate);
            TextAsset ta = AssetDatabase.LoadAssetAtPath<TextAsset>(dst);
            long bytes = new FileInfo(src).Length;
            Debug.Log(LogTag + " PROBE_STAGED src=" + src + " bytes=" + bytes + " assetLoaded=" + (ta != null));
            if (ta == null)
                throw new Exception("Probe TextAsset failed to import: " + dst);
        }

        static void WritePrepareReport()
        {
            Directory.CreateDirectory("Evidence");
            string dll = "HybridCLRData/HotUpdateDlls/Android/" + ProbeAssembly + ".dll";
            string packageJson = File.ReadAllText("Packages/com.code-philosophy.hybridclr/package.json");
            string report = "unity=" + Application.unityVersion + "\n"
                + "hybridclrPackage=" + (packageJson.Contains("8.15.0") ? "8.15.0" : "unexpected") + "\n"
                + "localIl2cpp=" + SettingsUtil.LocalIl2CppDir + "\n"
                + "probeDllBytes=" + (File.Exists(dll) ? new FileInfo(dll).Length.ToString() : "missing") + "\n";
            File.WriteAllText("Evidence/hybridclr_spike_prepare.txt", report);
            Debug.Log(LogTag + " PREPARE_REPORT\n" + report);
        }
    }
}
