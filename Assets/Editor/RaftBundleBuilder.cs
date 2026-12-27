using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEngine;

namespace RaftPort.EditorTools
{
    /// <summary>
    /// P3 离线 AssetBundle 构建入口（Unity 2021.3.45f2 · BuildTarget.Android）。
    /// 资产与代码分离：资产从 GitHub Release（assets-v1）下载解到 Assets/ 根下，
    /// 这里按「入口场景闭包」打包，依赖由 BuildPipeline 自动收集。
    ///
    /// 入口：-executeMethod RaftPort.EditorTools.RaftBundleBuilder.BuildCore
    /// 产物：build/Android/bundles/raft_core.bundle + Evidence/bundle_report.json
    /// </summary>
    public static class RaftBundleBuilder
    {
        public const string BundleOutDir = "build/Android/bundles";
        public const string EvidenceDir = "Evidence";
        public const string MainMenuScene = "Assets/_Scenes/Semih/Latest/MainMenuScene.unity";

        public static void BuildCore()
        {
            int exit = 0;
            try
            {
                Configure();
                Directory.CreateDirectory(EvidenceDir);
                Directory.CreateDirectory(BundleOutDir);

                if (!File.Exists(MainMenuScene))
                {
                    throw new FileNotFoundException("资产未解包：缺少 " + MainMenuScene);
                }

                // Complete closure: MainMenuScene + MainScene + all GameObject prefabs explicitly included
                // so dynamic prefab/SO references (characters, items, entities) resolve inside raft_core.bundle.
                var entryList = new List<string> { MainMenuScene };
                string mainWorldScene = "Assets/_Scenes/Semih/Latest/MainScene.unity";
                if (File.Exists(mainWorldScene)) entryList.Add(mainWorldScene);
                if (Directory.Exists("Assets/GameObject"))
                {
                    entryList.AddRange(Directory.GetFiles("Assets/GameObject", "*.prefab")
                        .Select(f => f.Replace('\\', '/')).OrderBy(f => f));
                }
                var entryAssets = entryList.Distinct().ToList();
                Debug.Log("[RaftPort] BUNDLE_ENTRIES count=" + entryAssets.Count + " mainSceneIncluded=" + entryAssets.Contains(mainWorldScene));
                var builds = new[]
                {
                    new AssetBundleBuild
                    {
                        assetBundleName = "raft_core.bundle",
                        assetNames = entryAssets.ToArray(),
                    },
                };

                Debug.Log("[RaftPort] BUNDLE_START target=" + EditorUserBuildSettings.activeBuildTarget +
                          " unity=" + Application.unityVersion + " scene=" + MainMenuScene);

                var sw = System.Diagnostics.Stopwatch.StartNew();
                AssetBundleManifest manifest = BuildPipeline.BuildAssetBundles(
                    BundleOutDir,
                    builds,
                    BuildAssetBundleOptions.ChunkBasedCompression,
                    BuildTarget.Android);
                sw.Stop();

                if (manifest == null)
                {
                    throw new Exception("BuildAssetBundles 返回 null（详见 Editor.log）");
                }

                var sb = new System.Text.StringBuilder();
                sb.Append("{\n");
                sb.Append("  \"result\": \"Succeeded\",\n");
                sb.Append("  \"unityVersion\": \"" + Application.unityVersion + "\",\n");
                sb.Append("  \"target\": \"Android\",\n");
                sb.Append("  \"options\": \"ChunkBasedCompression\",\n");
                sb.Append("  \"totalTime\": \"" + sw.Elapsed + "\",\n");

                var names = manifest.GetAllAssetBundles();
                sb.Append("  \"bundles\": [\n");
                for (int i = 0; i < names.Length; i++)
                {
                    string n = names[i];
                    string p = Path.Combine(BundleOutDir, n);
                    long size = File.Exists(p) ? new FileInfo(p).Length : 0;
                    var deps = manifest.GetAllDependencies(n);
                    sb.Append("    {\"name\": \"" + n + "\", \"size\": " + size + ", \"deps\": [");
                    sb.Append(string.Join(", ", deps.Select(d => "\"" + d + "\"")));
                    sb.Append("]}" + (i < names.Length - 1 ? "," : "") + "\n");
                    Debug.Log("[RaftPort] BUNDLE " + n + " size=" + size + " deps=" + deps.Length);
                }
                sb.Append("  ]\n}\n");

                File.WriteAllText(Path.Combine(EvidenceDir, "bundle_report.json"), sb.ToString());
                Debug.Log("[RaftPort] BUNDLE_RESULT Succeeded bundles=" + names.Length + " time=" + sw.Elapsed);
            }
            catch (Exception e)
            {
                Debug.LogException(e);
                try
                {
                    Directory.CreateDirectory(EvidenceDir);
                    File.WriteAllText(Path.Combine(EvidenceDir, "bundle_error.txt"), e.ToString());
                }
                catch { /* ignore */ }
                exit = 1;
            }
            EditorApplication.Exit(exit);
        }

        public static void Configure()
        {
            // 与 Player 构建保持同一套颜色空间/后端配置（Linear 会影响贴图导入）
            RaftBuilder.Configure();
            if (EditorUserBuildSettings.activeBuildTarget != BuildTarget.Android)
            {
                EditorUserBuildSettings.SwitchActiveBuildTarget(BuildTargetGroup.Android, BuildTarget.Android);
            }
        }
    }
}