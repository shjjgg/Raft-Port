using System;using System.Collections.Generic;using System.IO;using System.Text;
using UnityEditor;using UnityEngine;

public static class AssetProbe2
{
    public static void Run()
    {
        var dirs = new[] { "Assets/ScenesExport/level2/Meshes", "Assets/ScenesExport/level2/Textures" };
        var json = new StringBuilder("{\n\"assets\": [");
        bool first = true;
        int n = 0;
        foreach (var d in dirs)
        foreach (var guid in AssetDatabase.FindAssets("", new[] { d }))
        {
            var path = AssetDatabase.GUIDToAssetPath(guid);
            if (path.EndsWith(".meta")) continue;
            foreach (var a in AssetDatabase.LoadAllAssetsAtPath(path))
            {
                if (a == null) continue;
                long fid; string g = "";
                AssetDatabase.TryGetGUIDAndLocalFileIdentifier(a, out g, out fid);
                if (!first) json.Append(",");
                first = false;
                json.Append("{\"path\":\"").Append(path).Append("\",\"type\":\"").Append(a.GetType().Name)
                    .Append("\",\"name\":\"").Append(a.name).Append("\",\"guid\":\"").Append(g).Append("\",\"fileID\":").Append(fid).Append("}");
                Debug.Log("[probe2] " + path + " " + a.GetType().Name + " " + fid);
                n++;
            }
        }
        json.Append("]}\n");
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/asset_ids.json", json.ToString(), new UTF8Encoding(false));
        Debug.Log("[probe2] wrote Evidence/asset_ids.json entries=" + n);
        EditorApplication.Exit(0);
    }
}
