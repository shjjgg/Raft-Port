using System;using System.IO;using System.Text;using UnityEditor;using UnityEngine;

public static class AssetProbe4
{
    public static void Run()
    {
        var path = "Assets/Shaders/Port/BlockPaint.shader";
        AssetDatabase.ImportAsset(path, ImportAssetOptions.ForceUpdate);
        var sh = AssetDatabase.LoadAssetAtPath<Shader>(path);
        var msgs = ShaderUtil.GetShaderMessages(sh);
        var sb = new StringBuilder("{\"programs\":").Append(ShaderUtil.GetShaderMessageCount(sh)).Append(",\"messages\":[");
        for (int i = 0; i < msgs.Length; i++)
        {
            if (i > 0) sb.Append(",");
            sb.Append("{\"sev\":").Append((int)msgs[i].severity)
              .Append(",\"line\":").Append(msgs[i].line)
              .Append(",\"msg\":\"").Append(msgs[i].message.Replace("\"", "'").Replace("\n", " ")).Append("\"}");
        }
        sb.Append("]}");
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/shader_compile.json", sb.ToString(), new UTF8Encoding(false));
        Debug.Log("[probe4] " + sb.ToString().Substring(0, Math.Min(600, sb.Length)));
        EditorApplication.Exit(0);
    }
}
