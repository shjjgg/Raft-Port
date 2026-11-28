using System;using System.IO;using System.Text;
using UnityEditor;using UnityEditor.SceneManagement;using UnityEngine;

public static class AssetProbe3
{
    public static void Run()
    {
        string res;
        try
        {
            var sc = EditorSceneManager.OpenScene("Assets/ScenesExport/level2/level2.unity", OpenSceneMode.Single);
            int with = 0, without = 0; string first = "";
            foreach (var r in sc.GetRootGameObjects())
            foreach (var mf in r.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh != null) { with++; if (first.Length == 0) first = mf.sharedMesh.name; }
                else without++;
            }
            res = "{\"mesh_with\":" + with + ",\"mesh_without\":" + without + ",\"first\":\"" + first + "\"}";
        }
        catch (Exception e) { res = "{\"error\":\"" + e.GetType().Name + "\"}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/probe3.json", res, new UTF8Encoding(false));
        Debug.Log("[probe3] " + res);
        EditorApplication.Exit(0);
    }
}
