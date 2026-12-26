using System;
using System.Collections;
using System.IO;
using UnityEngine;
using UnityEngine.Networking;
using UnityEngine.SceneManagement;

namespace RaftPort
{
    /// <summary>
    /// P4：外置 AssetBundle 引导。
    /// 1) 检查 persistentDataPath/bundles/raft_core.bundle 是否存在且大小正确；
    /// 2) 缺失/不完整则断点续传下载（UnityWebRequest + Range，支持多 URL 回退）；
    /// 3) AssetBundle.LoadFromFile 后从 bundle 内载入 MainMenuScene；
    /// 4) 全程 PortLog 打点：## STAGE BUNDLE_CHECK / BUNDLE_DL / BUNDLE_READY / SCENE_LOADING / SCENE_LOADED。
    /// </summary>
    public class RaftBundleBootstrap : MonoBehaviour
    {
        public const string BundleFileName = "raft_core.bundle";
        public const long BundleSize = 610301736L; // run 51983422398 产物（字节）
        public const string SceneAssetPath = "Assets/_Scenes/Semih/Latest/MainMenuScene.unity";
        public const string SceneName = "MainMenuScene";

        // 按顺序尝试：CDN 优先、GitHub Release 回退（可在构建前替换为可用链接）
        public static readonly string[] BundleUrls =
        {
            "https://aka.doubaocdn.com/s/rHKnEklNm0", // 国内 CDN（FileBatchUpload）
            "https://github.com/shjjgg/Raft-Port/releases/download/bundles-v1/raft_core.bundle", // GitHub Release 回退
        };

        static float _lastLogTime;
        static int _lastPct = -10;

        void Start()
        {
            StartCoroutine(Run());
        }

        static string BundleDir { get { return Path.Combine(Application.persistentDataPath, "bundles"); } }
        static string BundlePath { get { return Path.Combine(BundleDir, BundleFileName); } }

        IEnumerator Run()
        {
            string path = BundlePath;
            try
            {
                Directory.CreateDirectory(BundleDir);
            }
            catch (Exception e)
            {
                PortLog.Error("BUNDLE_DIR_FAIL " + e.Message);
            }

            long existSize = 0;
            try { existSize = File.Exists(path) ? new FileInfo(path).Length : 0; } catch { }
            PortLog.Stage("BUNDLE_CHECK", "path=" + path + " exists=" + (existSize > 0) + " size=" + existSize + " expect=" + BundleSize);

            if (existSize != BundleSize)
            {
                if (existSize > 0)
                {
                    try { File.Delete(path); } catch { }
                }
                yield return StartCoroutine(DownloadAll());
                yield return null;
            }

            long finalSize = 0;
            try { finalSize = File.Exists(path) ? new FileInfo(path).Length : 0; } catch { }
            if (finalSize != BundleSize)
            {
                PortLog.Error("BUNDLE_INCOMPLETE size=" + finalSize + " expect=" + BundleSize + " —— 停留在 Boot 场景；可将 raft_core.bundle 手动放到 " + path);
                yield break;
            }
            PortLog.Stage("BUNDLE_READY", "size=" + finalSize);

            AssetBundle ab = null;
            try
            {
                ab = AssetBundle.LoadFromFile(path);
            }
            catch (Exception e)
            {
                PortLog.Error("BUNDLE_LOAD_EX " + e);
            }
            if (ab == null)
            {
                PortLog.Error("BUNDLE_LOAD_FAIL 文件损坏或格式不符（不是 2021.3.45f2 Android 产物）");
                try { File.Delete(path); } catch { }
                yield break;
            }

            string[] assets = ab.GetAllAssetNames();
            bool hasScene = false;
            for (int i = 0; i < assets.Length; i++)
            {
                if (assets[i].IndexOf("mainmenuscene", StringComparison.OrdinalIgnoreCase) >= 0) { hasScene = true; break; }
            }
            PortLog.Info("BUNDLE_LOADED assets=" + assets.Length + " hasMainMenu=" + hasScene + " first=" + (assets.Length > 0 ? assets[0] : "-"));

            yield return StartCoroutine(LoadMainMenu());
        }

        IEnumerator DownloadAll()
        {
            string part = BundlePath + ".part";
            for (int u = 0; u < BundleUrls.Length; u++)
            {
                string url = BundleUrls[u];
                PortLog.Stage("BUNDLE_DL", "url[" + u + "]=" + url);
                bool ok = false;
                for (int attempt = 1; attempt <= 3 && !ok; attempt++)
                {
                    long have = 0;
                    try { have = File.Exists(part) ? new FileInfo(part).Length : 0; } catch { }
                    if (have > BundleSize) { try { File.Delete(part); } catch { } have = 0; }
                    PortLog.Info("BUNDLE_DL_TRY url=" + u + " attempt=" + attempt + " have=" + have);

                    UnityWebRequest req = null;
                    UnityWebRequestAsyncOperation op = null;
                    string err = null;
                    try
                    {
                        req = UnityWebRequest.Get(url);
                        req.timeout = 30;
                        if (have > 0) req.SetRequestHeader("Range", "bytes=" + have + "-");
                        req.downloadHandler = new DownloadHandlerFile(part, have > 0);
                        op = req.SendWebRequest();
                    }
                    catch (Exception e)
                    {
                        err = "ex " + e.Message;
                    }

                    if (op != null)
                    {
                        float lastBeat = Time.realtimeSinceStartup;
                        while (!op.isDone)
                        {
                            float now = Time.realtimeSinceStartup;
                            if (now - lastBeat >= 5f)
                            {
                                lastBeat = now;
                                long cur = 0;
                                try { cur = File.Exists(part) ? new FileInfo(part).Length : 0; } catch { }
                                int pct = BundleSize > 0 ? (int)(cur * 100 / BundleSize) : 0;
                                PortLog.Info("BUNDLE_DL_PROGRESS pct=" + pct + " bytes=" + cur + "/" + BundleSize);
                            }
                            yield return null;
                        }

                        try
                        {
                            int code = (int)req.responseCode;
                            if (code == 200 && have > 0)
                            {
                                // 服务端忽略 Range 返回了整个文件并 append 到旧分片后面：清掉重下
                                try { File.Delete(part); } catch { }
                                err = "200_ignored_range_reset";
                            }
                            else if (req.result == UnityWebRequest.Result.Success || (code == 206 && have > 0))
                            {
                                long cur = File.Exists(part) ? new FileInfo(part).Length : 0;
                                if (cur == BundleSize)
                                {
                                    if (File.Exists(BundlePath)) File.Delete(BundlePath);
                                    File.Move(part, BundlePath);
                                    ok = true;
                                }
                                else
                                {
                                    err = "size_mismatch_after_200/206 cur=" + cur;
                                }
                            }
                            else if (code == 416 && have > 0)
                            {
                                // 已下完
                                if (have == BundleSize)
                                {
                                    if (File.Exists(BundlePath)) File.Delete(BundlePath);
                                    File.Move(part, BundlePath);
                                    ok = true;
                                }
                                else { try { File.Delete(part); } catch { } err = "416_reset"; }
                            }
                            else
                            {
                                err = "result=" + req.result + " code=" + code + " err=" + req.error;
                            }
                        }
                        catch (Exception e)
                        {
                            err = "ex " + e.Message;
                        }
                    }
                    if (req != null) req.Dispose();
                    if (!ok)
                    {
                        PortLog.Warn("BUNDLE_DL_FAIL url=" + u + " attempt=" + attempt + " " + err);
                        yield return new WaitForSecondsRealtime(attempt >= 3 ? 1f : 3f);
                    }
                }
                if (ok) yield break;
            }
            PortLog.Error("BUNDLE_DL_ALL_FAILED urls=" + BundleUrls.Length);
        }

        IEnumerator LoadMainMenu()
        {
            PortLog.Stage("SCENE_LOADING", SceneAssetPath);
            yield return null; // 让上一帧日志落盘

            AsyncOperation op = null;
            string err = null;
            try
            {
                op = SceneManager.LoadSceneAsync(SceneAssetPath, LoadSceneMode.Single);
            }
            catch (Exception e)
            {
                err = e.Message;
            }
            if (op == null)
            {
                try
                {
                    op = SceneManager.LoadSceneAsync(SceneName, LoadSceneMode.Single);
                }
                catch (Exception e2)
                {
                    PortLog.Error("SCENE_LOAD_EX " + (err ?? "") + " / " + e2.Message);
                    yield break;
                }
            }
            if (op == null)
            {
                PortLog.Error("SCENE_LOAD_NULL " + (err ?? ""));
                yield break;
            }
            yield return op;

            PortLog.Stage("SCENE_LOADED", SceneName + " active=" + SceneManager.GetActiveScene().name + " roots=" + SceneManager.GetActiveScene().rootCount);
        }
    }
}