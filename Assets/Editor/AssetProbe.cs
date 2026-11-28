using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

public static class AssetProbe
{
    const string SCENE = "Assets/ScenesExport/level2/level2.unity";

    public static void Run()
    {
        var sb = new StringBuilder();
        var json = new StringBuilder();
        json.Append("{\n");

        int meshIdCount = 0;
        var meshes = new StringBuilder();
        var guids = AssetDatabase.FindAssets("t:Mesh", new[] { "Assets/ScenesExport/level2/Meshes" });
        meshes.Append("\"meshes\": [");
        foreach (var g in guids)
        {
            var path = AssetDatabase.GUIDToAssetPath(g);
            var obj = AssetDatabase.LoadMainAssetAtPath(path);
            long fid = 0;
            string gg = "";
            if (obj != null) AssetDatabase.TryGetGUIDAndLocalFileIdentifier(obj, out gg, out fid);
            if (meshIdCount++ > 0) meshes.Append(",");
            meshes.Append("{\"path\":\"").Append(path).Append("\",\"fileID\":").Append(fid).Append("}");
            sb.Append("[probe] mesh ").Append(path).Append(" -> fileID ").Append(fid).Append("\n");
        }
        meshes.Append("]");

        int goCount = -1, missing = -1, roots = -1;
        string openErr = "";
        try
        {
            var scene = EditorSceneManager.OpenScene(SCENE, OpenSceneMode.Single);
            goCount = scene.GetRootGameObjects().Length > 0 ? 0 : 0;
            roots = scene.GetRootGameObjects().Length;
            foreach (var r in scene.GetRootGameObjects()) goCount += r.GetComponentsInChildren<Transform>(true).Length;
            missing = 0;
            foreach (var r in scene.GetRootGameObjects())
                foreach (var mb in r.GetComponentsInChildren<MonoBehaviour>(true))
                    if (mb == null || mb.GetType() == typeof(MonoBehaviour)) missing++;
            Debug.Log("[probe] scene opened, roots=" + roots + " transforms=" + goCount + " missingScripts~" + missing);
        }
        catch (Exception e)
        {
            openErr = e.GetType().Name + ": " + e.Message.Replace("\"", "'").Replace("\n", " ");
            Debug.LogError("[probe] open scene failed: " + openErr);
        }

        json.Append("\"scene\":\"").Append(SCENE).Append("\",");
        json.Append("\"roots\":").Append(roots).Append(",");
        json.Append("\"transforms\":").Append(goCount).Append(",");
        json.Append("\"missingScripts\":").Append(missing).Append(",");
        json.Append("\"openError\":\"").Append(openErr).Append("\",");
        json.Append(meshes).Append("\n}\n");

        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/asset_probe.json", json.ToString(), new UTF8Encoding(false));
        Debug.Log("[probe] wrote Evidence/asset_probe.json meshes=" + meshIdCount);
        EditorApplication.Exit(openErr.Length > 0 ? 3 : 0);
    }
}
