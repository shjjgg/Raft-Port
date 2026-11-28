using System;using System.Collections.Generic;using System.IO;using System.Text;
using UnityEditor;using UnityEditor.SceneManagement;using UnityEngine;

public static class AssetProbe5
{
    public static void Run()
    {
        string res;
        try
        {
            var sc = EditorSceneManager.OpenScene("Assets/ScenesExport/level2/level2.unity", OpenSceneMode.Single);
            int rend = 0, matNonNull = 0, shaderNull = 0, supported = 0;
            var mats = new List<string>();
            var shaders = new HashSet<string>();
            foreach (var r in sc.GetRootGameObjects())
            foreach (var mr in r.GetComponentsInChildren<MeshRenderer>(true))
            {
                rend++;
                foreach (var m in mr.sharedMaterials)
                {
                    if (m == null) continue;
                    matNonNull++;
                    if (!mats.Contains(m.name)) mats.Add(m.name);
                    if (m.shader == null) shaderNull++;
                    else { shaders.Add(m.shader.name); if (m.shader.isSupported) supported++; }
                }
            }
            var sb = new StringBuilder();
            sb.Append("{\"renderers\":" + rend + ",\"material_slots_nonnull\":" + matNonNull
                + ",\"shader_null\":" + shaderNull + ",\"shader_supported\":" + supported);
            sb.Append(",\"materials\":[");
            for (int i = 0; i < mats.Count; i++) { if (i > 0) sb.Append(","); sb.Append("\"" + mats[i] + "\""); }
            sb.Append("],\"shaders\":[");
            int k = 0; foreach (var s in shaders) { if (k++ > 0) sb.Append(","); sb.Append("\"" + s + "\""); }
            sb.Append("]}");
            res = sb.ToString();
        }
        catch (Exception e) { res = "{\"error\":\"" + e.GetType().Name + ":" + e.Message.Replace("\"", "'") + "\"}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/probe5.json", res, new UTF8Encoding(false));
        Debug.Log("[probe5] " + res);
        EditorApplication.Exit(0);
    }
}
