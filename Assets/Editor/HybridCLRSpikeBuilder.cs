using System;
using System.IO;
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
                PrebuildCommand.GenerateAll();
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
