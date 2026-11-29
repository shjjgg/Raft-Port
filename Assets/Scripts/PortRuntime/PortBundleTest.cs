// 前置技术验证：把 PC 版 level0 的 SerializedFile 原字节塞进一个 UnityFS 包，
// 看 Android IL2CPP 能不能直接 LoadFromMemory 读出来。如果这一步成功，
// 场景/预制体/图集就不必再逐字段重建 YAML —— 原版字节直接可用。
using System.Collections;
using UnityEngine;
using UnityEngine.Networking;

public static class PortBundleTest
{
    public static IEnumerator Run()
    {
        string url = Application.streamingAssetsPath + "/porttest/level0.bundle";
        PortLog.Stage("[Port] BUNDLE_TEST start url=" + url);
        using (var req = UnityWebRequest.Get(url))
        {
            yield return req.SendWebRequest();
            if (req.result != UnityWebRequest.Result.Success)
            {
                PortLog.Stage("[Port] BUNDLE_TEST dl_fail " + req.error);
                yield break;
            }
            byte[] raw = req.downloadHandler.data;
            PortLog.Stage("[Port] BUNDLE_TEST bytes=" + (raw == null ? -1 : raw.Length));
            if (raw == null || raw.Length == 0) yield break;

            AssetBundle b = null;
            try { b = AssetBundle.LoadFromMemory(raw); }
            catch (System.Exception e) { PortLog.Stage("[Port] BUNDLE_TEST load_ex " + e.GetType().Name + ": " + e.Message); yield break; }

            if (b == null) { PortLog.Stage("[Port] BUNDLE_TEST null"); yield break; }

            string[] names = b.GetAllAssetNames();
            string[] scenes = b.GetAllScenePaths();
            PortLog.Stage("[Port] BUNDLE_TEST ok name=" + b.name
                + " streamedScene=" + b.isStreamedSceneAssetBundle
                + " assets=" + names.Length + " scenes=" + scenes.Length);
            if (names.Length > 0) PortLog.Stage("[Port] BUNDLE_TEST asset0=" + names[0]);
            if (scenes.Length > 0) PortLog.Stage("[Port] BUNDLE_TEST scene0=" + scenes[0]);
        }
    }
}
