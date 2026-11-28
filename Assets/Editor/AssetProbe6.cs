using System;using System.Collections.Generic;using System.IO;using System.Text;
using UnityEditor;using UnityEditor.SceneManagement;using UnityEngine;

public static class AssetProbe6
{
    public static void Run()
    {
        string res;
        try
        {
            var sc = EditorSceneManager.OpenScene("Assets/ScenesExport/level2/level2.unity", OpenSceneMode.Single);
            int rend = 0, mat = 0, comps = 0, mono = 0, missing = 0;
            var types = new HashSet<string>();
            foreach (var r in sc.GetRootGameObjects())
            foreach (var c in r.GetComponentsInChildren<Component>(true))
            {
                comps++;
                if (c == null) { missing++; continue; }
                if (c is MeshRenderer) rend++;
                if (c is MonoBehaviour) { mono++; types.Add(c.GetType().Name); }
            }
            var sb = new StringBuilder();
            sb.Append("{\"components\":" + comps + ",\"missing\":" + missing + ",\"renderers\":" + rend
                + ",\"mono\":" + mono + ",\"mono_types\":" + types.Count + ",\"types\":[");
            int i = 0; foreach (var t in types) { if (i++ > 0) sb.Append(","); sb.Append("\"" + t + "\""); }
            sb.Append("]}");
            res = sb.ToString();
        }
        catch (Exception e) { res = "{\"exception\":\"" + e.GetType().Name + ":" + e.Message.Replace("\"", "'") + "\"}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/probe6.json", res, new UTF8Encoding(false));
        Debug.Log("[probe6] " + res);
        EditorApplication.Exit(0);
    }
}
