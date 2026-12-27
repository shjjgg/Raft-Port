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
        public const long BundleSize = 610371114L; // run 52029463120 产物（字节）
        public const string SceneAssetPath = "Assets/_Scenes/Semih/Latest/MainMenuScene.unity";
        public const string SceneName = "MainMenuScene";

        // 按顺序尝试：CDN 优先、GitHub Release 回退（可在构建前替换为可用链接）
        public static readonly string[] BundleUrls =
        {
            "https://aka.doubaocdn.com/s/DJjUqegL0t", // 国内 CDN（FileBatchUpload）
            "https://github.com/shjjgg/Raft-Port/releases/download/bundles-v2/raft_core.bundle", // GitHub Release 回退
        };

        static float _lastLogTime;
        static int _lastPct = -10;
        static string _bundleScenePath;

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
            string[] scenePaths = ab.GetAllScenePaths();
            _bundleScenePath = scenePaths.Length > 0 ? scenePaths[0] : null;
            bool hasScene = scenePaths.Length > 0;
            if (!hasScene)
            {
                for (int i = 0; i < assets.Length; i++)
                {
                    if (assets[i].IndexOf("mainmenuscene", StringComparison.OrdinalIgnoreCase) >= 0) { hasScene = true; break; }
                }
            }
            PortLog.Info("BUNDLE_LOADED assets=" + assets.Length + " scenes=" + scenePaths.Length + " hasMainMenu=" + hasScene
                         + " scenePath0=" + (scenePaths.Length > 0 ? scenePaths[0] : "-")
                         + " first=" + (assets.Length > 0 ? assets[0] : "-"));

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
                for (int attempt = 1; attempt <= 6 && !ok; attempt++)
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
                        // P5: 不再用 req.timeout（整体 30s 会在大文件中途掐断连接）；
                        // 改为下面的「无进度 25s 才 Abort」停滞检测，然后断点续传。
                        req.timeout = 0;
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
                        long lastBytes = -1;
                        float lastProgressTime = Time.realtimeSinceStartup;
                        bool stalled = false;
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
                                if (cur != lastBytes)
                                {
                                    lastBytes = cur;
                                    lastProgressTime = now;
                                }
                                else if (now - lastProgressTime >= 25f)
                                {
                                    // 无进度 25 秒：认为连接死掉，主动 Abort 走下一轮断点续传
                                    stalled = true;
                                    try { req.Abort(); } catch { }
                                    break;
                                }
                            }
                            yield return null;
                        }
                        if (stalled)
                        {
                            // 等一帧让 Abort 生效，然后走失败分支（不清 .part）
                            yield return null;
                            try { req.Dispose(); } catch { }
                            PortLog.Warn("BUNDLE_DL_STALL url=" + u + " attempt=" + attempt + " have=" + (File.Exists(part) ? new FileInfo(part).Length : 0));
                            yield return new WaitForSecondsRealtime(2f);
                            continue;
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
                        yield return new WaitForSecondsRealtime(attempt >= 6 ? 1f : 3f);
                    }
                }
                if (ok) yield break;
            }
            PortLog.Error("BUNDLE_DL_ALL_FAILED urls=" + BundleUrls.Length);
        }

        IEnumerator LoadMainMenu()
        {
            string first = !string.IsNullOrEmpty(_bundleScenePath) ? _bundleScenePath : SceneAssetPath;
            PortLog.Stage("SCENE_LOADING", first);
            yield return null; // 让上一帧日志落盘

            AsyncOperation op = null;
            string[] candidates = new[] { first, SceneAssetPath, SceneName };
            string errs = "";
            for (int i = 0; i < candidates.Length && op == null; i++)
            {
                try
                {
                    op = SceneManager.LoadSceneAsync(candidates[i], LoadSceneMode.Single);
                    if (op != null) PortLog.Info("SCENE_LOAD_TRY ok path=" + candidates[i]);
                }
                catch (Exception e)
                {
                    errs += " [" + i + "]" + candidates[i] + " ex=" + e.Message;
                }
            }
            if (op == null)
            {
                PortLog.Error("SCENE_LOAD_NULL " + errs);
                yield break;
            }
            yield return op;

            PortLog.Stage("SCENE_LOADED", SceneName + " active=" + SceneManager.GetActiveScene().name + " roots=" + SceneManager.GetActiveScene().rootCount);
            yield return StartCoroutine(PostSceneDiagnostics());
        }

        /// <summary>
        /// P4.1 现场诊断：场景加载后按时间点打快照（根对象/相机/Canvas/EventSystem），并在 8s、20s 截屏到 persistentDataPath/screens/，
        /// 用户把 screens 与 logs 一起打包回传即可定位黑屏/花屏/无响应/无 UI。
        /// </summary>
        IEnumerator PostSceneDiagnostics()
        {
            float t0 = Time.realtimeSinceStartup;
            Snapshot("t0");
            yield return new WaitForSecondsRealtime(1.5f);
            Snapshot("t1.5");
            yield return new WaitForSecondsRealtime(3.5f);
            Snapshot("t5");
            yield return new WaitForSecondsRealtime(3f);
            Snapshot("t8");
            Capture("menu_t8s");
            yield return new WaitForSecondsRealtime(12f);
            Snapshot("t20");
            Capture("menu_t20s");
            PortLog.Info("DIAG_DONE elapsed=" + (Time.realtimeSinceStartup - t0).ToString("F1"));
        }

        static void Capture(string name)
        {
            try
            {
                string dir = Path.Combine(Application.persistentDataPath, "screens");
                Directory.CreateDirectory(dir);
                string p = Path.Combine(dir, name + ".png");
                if (File.Exists(p)) File.Delete(p);
                ScreenCapture.CaptureScreenshot(p, 1);
                PortLog.Info("SCREENSHOT " + p);
            }
            catch (Exception e)
            {
                PortLog.Warn("SCREENSHOT_FAIL " + name + " " + e.Message);
            }
        }

        static void Snapshot(string tag)
        {
            try
            {
                Scene sc = SceneManager.GetActiveScene();
                var sb = new System.Text.StringBuilder();
                sb.Append("DIAG ").Append(tag)
                  .Append(" frame=").Append(Time.frameCount)
                  .Append(" rt=").Append(Time.realtimeSinceStartup.ToString("F1"))
                  .Append(" scene=").Append(sc.name).Append("(").Append(sc.isLoaded ? "loaded" : "notloaded").Append(")")
                  .Append(" roots=").Append(sc.rootCount)
                  .Append(" focused=").Append(Application.isFocused)
                  .Append(" orient=").Append(Screen.orientation)
                  .Append(" screen=").Append(Screen.width).Append("x").Append(Screen.height)
                  .Append(" curRes=").Append(Screen.currentResolution.width).Append("x").Append(Screen.currentResolution.height);

                // 根对象清单
                var roots = sc.GetRootGameObjects();
                sb.Append(" rootNames=[");
                for (int i = 0; i < roots.Length; i++)
                {
                    if (i > 0) sb.Append(", ");
                    sb.Append(roots[i] != null ? roots[i].name : "null");
                }
                sb.Append("]");

                // 场景总数（含 DontDestroyOnLoad）
                sb.Append(" sceneCount=").Append(SceneManager.sceneCount);
                for (int i = 0; i < SceneManager.sceneCount; i++)
                {
                    Scene s = SceneManager.GetSceneAt(i);
                    sb.Append(" ").Append(s.name).Append(":").Append(s.rootCount).Append(s.isLoaded ? "" : "!");
                }

                // 相机
                Camera main = Camera.main;
                sb.Append(" camCount=").Append(Camera.allCamerasCount);
                if (main == null) sb.Append(" mainCam=NULL");
                else
                {
                    sb.Append(" mainCam=").Append(main.name)
                      .Append(" enabled=").Append(main.enabled)
                      .Append(" activeInHierarchy=").Append(main.gameObject.activeInHierarchy)
                      .Append(" clearFlags=").Append(main.clearFlags)
                      .Append(" bg=").Append(ColorUtility.ToHtmlStringRGBA(main.backgroundColor))
                      .Append(" mask=0x").Append(main.cullingMask.ToString("X8"))
                      .Append(" ort=").Append(main.orthographic)
                      .Append(" fov=").Append(main.fieldOfView.ToString("F1"))
                      .Append(" pos=").Append(main.transform.position.ToString("F1"))
                      .Append(" rt=").Append(main.targetTexture != null ? main.targetTexture.name : "null");
                }

                // Canvas / EventSystem / Raycaster
                Canvas[] canvases = UnityEngine.Object.FindObjectsOfType<Canvas>(true);
                sb.Append(" canvases=").Append(canvases.Length);
                for (int i = 0; i < canvases.Length && i < 8; i++)
                {
                    Canvas c = canvases[i];
                    sb.Append(" [").Append(c.name)
                      .Append(" active=").Append(c.gameObject.activeInHierarchy ? 1 : 0)
                      .Append(" enabled=").Append(c.enabled ? 1 : 0)
                      .Append(" mode=").Append(c.renderMode)
                      .Append(" order=").Append(c.sortingOrder)
                      .Append(" cam=").Append(c.worldCamera != null ? c.worldCamera.name : "null")
                      .Append(" layer=").Append(c.gameObject.layer)
                      .Append("]");
                }
                UnityEngine.UI.GraphicRaycaster[] rays = UnityEngine.Object.FindObjectsOfType<UnityEngine.UI.GraphicRaycaster>(true);
                sb.Append(" raycaster=").Append(rays.Length);
                UnityEngine.EventSystems.EventSystem es = UnityEngine.EventSystems.EventSystem.current;
                sb.Append(" eventSystem=").Append(es != null ? es.name : "null");

                PortLog.Info(sb.ToString());
            }
            catch (Exception e)
            {
                PortLog.Warn("DIAG_FAIL " + tag + " " + e.Message);
            }
        }
    }
}