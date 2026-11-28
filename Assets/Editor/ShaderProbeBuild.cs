using System;using System.IO;using System.Text;
using UnityEditor;using UnityEditor.Build.Reporting;using UnityEditor.SceneManagement;using UnityEngine;

// 探针场景：只有一个相机 + 每个材质一块 quad，不带任何 MonoBehaviour。
// 目的：让 BuildPlayer 真的跑一遍 shader 编译器（batchmode 下 ShaderUtil.GetShaderMessages 恒为 0）。
public static class ShaderProbeBuild
{
    const string ScenePath = "Assets/ScenesExport/ShaderProbe/ShaderProbe.unity";

    static void MakeScene()
    {
        var sc = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
        var cam = new GameObject("ProbeCamera").AddComponent<Camera>();
        cam.transform.position = new Vector3(0, 0, -6);
        var mats = new[]
        {
            "Assets/ScenesExport/level2/Materials/Beds.mat",
            "Assets/ScenesExport/level2/Materials/BigAnchor_WaterPress.mat",
            "Assets/ScenesExport/level2/Materials/PlasticScrapThatchBarrels.mat",
            "Assets/ScenesExport/level2/Materials/FloatingLandmarks.mat",
        };
        for (int i = 0; i < mats.Length; i++)
        {
            var go = GameObject.CreatePrimitive(PrimitiveType.Quad);
            go.name = "Probe" + i;
            go.transform.position = new Vector3((i - 1.5f) * 1.2f, 0, 0);
            go.transform.localScale = new Vector3(1, 1, 1);
            var mat = AssetDatabase.LoadAssetAtPath<Material>(mats[i]);
            if (mat != null) go.GetComponent<MeshRenderer>().sharedMaterial = mat;
            else Debug.LogError("[probe] 材质加载失败 " + mats[i]);
        }
        var dir = Path.GetDirectoryName(ScenePath);
        Directory.CreateDirectory(dir);
        EditorSceneManager.SaveScene(sc, ScenePath);
    }

    public static void Run()
    {
        string res;
        try
        {
            MakeScene();
            AssetDatabase.SaveAssets();
            PlayerSettings.SetScriptingBackend(BuildTargetGroup.Standalone, ScriptingImplementation.Mono2x);
            Directory.CreateDirectory("Builds/shaderprobe");
            var rep = BuildPipeline.BuildPlayer(new BuildPlayerOptions
            {
                scenes = new[] { ScenePath },
                locationPathName = "Builds/shaderprobe/probe",
                target = BuildTarget.StandaloneLinux64,
                options = BuildOptions.None,
            });
            var s = rep.summary;
            res = "{\"result\":\"" + s.result + "\",\"errors\":" + s.totalErrors
                + ",\"warnings\":" + s.totalWarnings + ",\"size\":" + (long)s.totalSize
                + ",\"time_s\":" + (int)s.totalTime.TotalSeconds + "}";
        }
        catch (Exception e) { res = "{\"exception\":\"" + e.GetType().Name + ":" + e.Message.Replace("\"", "'") + "\"}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/shader_probe_build.json", res, new UTF8Encoding(false));
        Debug.Log("[shaderprobe] " + res);
        EditorApplication.Exit(0);
    }
}
