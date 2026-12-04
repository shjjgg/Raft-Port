using System;using System.Collections.Generic;using System.IO;using System.Text;using System.Text.RegularExpressions;
using UnityEditor;using UnityEditor.Build.Reporting;using UnityEngine;using UnityEngine.Rendering;

// Android IL2CPP / arm64 / 仅 Vulkan：把"真编译"从 Linux 播放器搬到目标后端。
// 全量 40 个场景按 build index 升序编入（level0=主菜单、level1=主世界、level2..39=地标岛），
// 产物落 Builds/android。
public static class PortAndroidProbe
{
    static readonly List<string> Hits = new List<string>();

    // ShaderUtil 只回泛化消息时，真实错误只在 Console 出现一次；
    // 挂 logMessageReceived 才能拿到 "Shader error in 'X' ... at line N"。
    static void Hook()
    {
        Application.logMessageReceived += (cond, trace, type) =>
        {
            if (type == LogType.Error || type == LogType.Assert ||
                (type == LogType.Warning && cond.Contains("Shader")))
            {
                var one = cond.Replace("\n", " ").Replace("\"", "'");
                if (one.Length > 400) one = one.Substring(0, 400);
                if (Hits.Count < 200) Hits.Add(type + "|" + one);
            }
        };
    }

    static string JsonArray(List<string> xs)
    {
        var sb = new StringBuilder("[");
        for (int i = 0; i < xs.Count && i < 80; i++)
        {
            if (i > 0) sb.Append(',');
            sb.Append('"').Append(xs[i].Replace("\\", "/").Replace("\"", "'")).Append('"');
        }
        return sb.Append(']').ToString();
    }

    static string ScanShaders()
    {
        var sb = new StringBuilder("[");
        var dir = new DirectoryInfo("Assets/Shaders/Port");
        if (dir.Exists)
        {
            var files = dir.GetFiles("*.shader");
            Array.Sort(files, (a, b) => string.CompareOrdinal(a.Name, b.Name));
            var first = true;
            foreach (var f in files)
            {
                var path = f.FullName.Substring(f.FullName.IndexOf("Assets/"));
                // ForceUpdate：不强制重导就拿不到新鲜错误（Unity 只把编译错误在导入时打印一次）
                AssetDatabase.ImportAsset(path, ImportAssetOptions.ForceUpdate);
                var sh = AssetDatabase.LoadAssetAtPath<Shader>(path);
                int errs = 0, warns = 0;
                string detail = "";
                if (sh == null) errs = 1;
                else
                {
                    var msgs = ShaderUtil.GetShaderMessages(sh);
                    var list = new List<string>();
                    foreach (var m in msgs)
                    {
                        if (m.severity == UnityEditor.Rendering.ShaderCompilerMessageSeverity.Error) errs++;
                        else warns++;
                        if (list.Count < 6)
                            list.Add(m.severity + "@L" + m.line + "@" + m.platform + ":"
                                     + m.message.Replace("\"", "'").Replace("\n", " ")
                                     + (string.IsNullOrEmpty(m.messageDetails) ? ""
                                        : " {" + m.messageDetails.Replace("\"", "'")
                                            .Replace("\n", " ").Substring(0, Math.Min(160, m.messageDetails.Length)) + "}"));
                    }
                    detail = string.Join(" || ", list);
                    if (errs == 0 && ShaderUtil.ShaderHasError(sh)) { errs = 1; detail = "ShaderHasError"; }
                }
                if (errs > 0)
                {
                    // 兜底：从 Console 捕获里捞这个 shader 的报错文本
                    var extra = new List<string>();
                    foreach (var h in Hits)
                        if (h.Contains(f.Name.Replace(".shader", "")) && extra.Count < 4)
                            extra.Add(h);
                    if (extra.Count > 0) detail = (detail + " || " + string.Join(" || ", extra)).Trim(' ', '|');
                }
                if (!first) sb.Append(',');
                first = false;
                sb.Append("{\"file\":\"").Append(f.Name).Append("\",\"errors\":").Append(errs)
                  .Append(",\"warnings\":").Append(warns)
                  .Append(",\"detail\":\"").Append(detail.Replace("\"", "'")).Append("\"}");
            }
        }
        sb.Append(']');
        return sb.ToString();
    }

    // 关：SceneLoader.LoadScenes 用 `SceneManager.sceneCountInBuildSettings - 2` 推算关卡数，
    // 从 build index 2 开始按 NameFromIndex(i) 取文件名加载（SceneLoader.cs:143/234）。
    // 所以 build settings 必须是 [主场景0, 主场景1, level2..level39] 的严格升序，
    // 且场景文件名保持 levelN —— 与 PC 版 Raft_Data/levelN 一一对应，缺一个就少一座岛。
    //
    // PROBE_SCENES 环境变量：
    //   core —— 只编 level0/1/2（12M+3.4M+63K）。40 个场景合计 1.1GB YAML，其中
    //           level30/34/29 是 360/298/153MB，Editor 导 YAML 解析极易挂死，
    //           所以先用 core 打通启动链路，之后再按批扩大场景集；
    //   其他/缺省 —— 全量 40 个。
    static string[] LevelScenes()
    {
        // GameCI 的 unity-builder 不会把 step env 透传进 Unity 进程（实测 scene_count 仍是 37），
        // 所以场景集以仓库里的 probe_scenes.txt 为准，env 只作为兜底。
        string mode = null;
        if (System.IO.File.Exists("probe_scenes.txt"))
            mode = System.IO.File.ReadAllText("probe_scenes.txt").Trim();
        if (string.IsNullOrEmpty(mode))
            mode = System.Environment.GetEnvironmentVariable("PROBE_SCENES");
        if (string.IsNullOrEmpty(mode)) mode = "all";
        var idx = new System.Collections.Generic.List<int>();
        var pth = new System.Collections.Generic.List<string>();
        string root = "Assets/ScenesExport";
        if (!System.IO.Directory.Exists(root)) return new string[0];
        foreach (string d in System.IO.Directory.GetDirectories(root))
        {
            string n = System.IO.Path.GetFileName(d);
            if (!n.StartsWith("level")) continue;
            int i;
            if (!int.TryParse(n.Substring(5), out i)) continue;
            if (mode == "core" && i > 2) continue;
            string p = d + "/" + n + ".unity";
            if (!System.IO.File.Exists(p)) continue;
            idx.Add(i); pth.Add(p);
        }
        var pairs = new System.Collections.Generic.List<object[]>();
        for (int k = 0; k < idx.Count; k++) pairs.Add(new object[] { idx[k], pth[k] });
        pairs.Sort((a, b) => ((int)a[0]).CompareTo((int)b[0]));
        pth.Clear();
        foreach (var pr in pairs) pth.Add((string)pr[1]);
        return pth.ToArray();
    }


    // 场景引用能不能落到真实资产：这是"APK 里 MeshFilter 全空"的唯一前置判据。
    // guid 解析 -> 路径 -> （obj 看能不能取出 Mesh / png 看能不能取出 Texture2D）。
    static string AuditAssets(string[] scenes)
    {
        var seen = new HashSet<string>();
        var ex = new List<string>();
        foreach (string sc in scenes)
            foreach (Match m in Regex.Matches(File.ReadAllText(sc), @"guid: ([0-9a-f]{32})"))
                seen.Add(m.Groups[1].Value);
        int objOk = 0, objBad = 0, texOk = 0, texBad = 0, miss = 0, other = 0;
        foreach (string guid in seen)
        {
            string path = AssetDatabase.GUIDToAssetPath(guid);
            if (string.IsNullOrEmpty(path)) { miss++; if (ex.Count < 6) ex.Add("missing:" + guid); continue; }
            string low = path.ToLower();
            if (low.EndsWith(".obj"))
            {
                // 场景里写的是 {fileID: 4300000, guid: <obj>}，所以必须确认该子资产的
                // localId 真的是 4300000；只看 LoadAssetAtPath<Mesh> 非空是不够的。
                bool has4300 = false; var ids = new List<string>();
                foreach (UnityEngine.Object r in AssetDatabase.LoadAllAssetRepresentationsAtPath(path))
                {
                    string g; long lid;
                    if (!AssetDatabase.TryGetGUIDAndLocalFileIdentifier(r, out g, out lid)) continue;
                    if (ids.Count < 3) ids.Add(lid.ToString());
                    if (lid == 4300000L) has4300 = true;
                }
                if (has4300) objOk++;
                else { objBad++; if (ex.Count < 6) ex.Add("obj_no_4300000:" + System.IO.Path.GetFileName(path) + " ids=" + string.Join(",", ids.ToArray())); }
            }
            else if (low.EndsWith(".png"))
            {
                var t = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
                if (t == null) { texBad++; if (ex.Count < 6) ex.Add("png_no_tex:" + path); }
                else texOk++;
            }
            else other++;
        }
        return "{\"refs\":" + seen.Count + ",\"guid_missing\":" + miss + ",\"obj_mesh_ok\":" + objOk
            + ",\"obj_mesh_bad\":" + objBad + ",\"tex_ok\":" + texOk + ",\"tex_bad\":" + texBad
            + ",\"other\":" + other + ",\"ex\":" + JsonArray(ex) + "}";
    }


    // Unity 2021.3 的 ModelImporter 不再给模型/贴图子资产分配 4300000/2800000 这类固定号，
    // 而是算 (名字+classID) 的 64 位哈希。仓库里的场景是照 PC 序列化写的 {fileID: 4300000}，
    // 于是引用天生解不开，打包时被序列化成 {fileID:0, guid:全0}，资产一个都不进包（实测 3765 个）。
    // 这里按实际 localId 改写引用，并落一份 guid->localId 映射备查。
    static string FixRefLocalIds(string[] scenes)
    {
        var map = new Dictionary<string, long>();
        foreach (string f in Directory.GetFiles("Assets", "*.obj", SearchOption.AllDirectories))
        {
            string guid = AssetDatabase.AssetPathToGUID(f);
            if (string.IsNullOrEmpty(guid)) continue;
            foreach (UnityEngine.Object r in AssetDatabase.LoadAllAssetRepresentationsAtPath(f))
                if (r is Mesh) { string g; long lid; if (AssetDatabase.TryGetGUIDAndLocalFileIdentifier(r, out g, out lid)) { map[guid] = lid; break; } }
        }
        foreach (string f in Directory.GetFiles("Assets", "*.png", SearchOption.AllDirectories))
        {
            string guid = AssetDatabase.AssetPathToGUID(f);
            if (string.IsNullOrEmpty(guid)) continue;
            var t = AssetDatabase.LoadAssetAtPath<Texture2D>(f);
            if (t != null) { string g; long lid; if (AssetDatabase.TryGetGUIDAndLocalFileIdentifier(t, out g, out lid)) map[guid] = lid; }
        }
        var sb = new StringBuilder("{\n");
        foreach (var kv in map) sb.Append("  \"" + kv.Key + "\": " + kv.Value + ",\n");
        sb.Append("  \"_count\": " + map.Count + "\n}\n");
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/asset_localids.json", sb.ToString(), new UTF8Encoding(false));
        var touched = new List<string>();
        var files = new List<string>(scenes);
        files.AddRange(Directory.GetFiles("Assets/ScenesExport", "*.mat", SearchOption.AllDirectories));
        int n = 0;
        foreach (string f in files)
        {
            string txt = File.ReadAllText(f);
            string nb = Regex.Replace(txt, @"\{fileID: (\d+), guid: ([0-9a-f]{32}), type: 3\}", m =>
            {
                long lid;
                if (!map.TryGetValue(m.Groups[2].Value, out lid)) return m.Value;
                long old = 0; long.TryParse(m.Groups[1].Value, out old);
                if (old == lid) return m.Value;
                n++;
                return "{fileID: " + lid + ", guid: " + m.Groups[2].Value + ", type: 3}";
            });
            if (nb != txt) { File.WriteAllText(f, nb); touched.Add(f); }
        }
        // 只调用 Refresh 不够：大场景（level0 11.6MB）重导是异步的，Build 读到的还是
        // Library 里的旧序列化（fileID 4300000）。逐个 ImportAsset 强制同步重导后再 Build。
        foreach (string f in touched)
        {
            string rel = f.Replace("\\", "/");
            AssetDatabase.ImportAsset(rel, ImportAssetOptions.ForceUpdate | ImportAssetOptions.ForceSynchronousImport);
        }
        AssetDatabase.Refresh(ImportAssetOptions.ForceUpdate);
        AssetDatabase.SaveAssets();
        return "{\"mapped\":" + map.Count + ",\"rewritten\":" + n + ",\"reimported\":" + touched.Count + "}";
    }

    // 外部 dll（PlayerInput/TMP/MicroSplat…）里的组件，其 MonoScript guid 由 Unity 导入
    // dll 时分配，仓库里无从预知；导出阶段只能把类名写进 m_EditorClassIdentifier 占位。
    // 这里在编辑器里把「类名 -> MonoScript guid」导出来，交给下一轮构建前的
    // tools/prebuild_fix_refs.py 在 Unity 启动前回填。
    static string DumpScriptGuids()
    {
        var map = new Dictionary<string, string>();
        var mapId = new Dictionary<string, long>();
        var sb = new StringBuilder("{\n");
        int n = 0;
        // 第一轮：直接扫 Assets/Plugins 下的 dll —— dll 内的 MonoScript 是子资产，
        // AssetDatabase.FindAssets 不会返回它们（InputSystem 的 PlayerInput 就靠这一步）。
        foreach (string dll in Directory.GetFiles("Assets/Plugins", "*.dll", SearchOption.AllDirectories))
        {
            UnityEngine.Object[] objs;
            try { objs = AssetDatabase.LoadAllAssetsAtPath(dll); }
            catch { continue; }
            foreach (var o in objs)
            {
                var ms0 = o as MonoScript;
                if (ms0 == null) continue;
                string g0; long lid0;
                if (!AssetDatabase.TryGetGUIDAndLocalFileIdentifier(ms0, out g0, out lid0)) continue;
                string n0 = ms0.name;
                try { var c0 = ms0.GetClass(); if (c0 != null) n0 = c0.Name; } catch { }
                // Port: dll 内 MonoScript 的 name 有时为空（InputSystemUIInputModule 就是），
                // 这时按 dll 路径里的类顺序无法推断，退回用 GetClass 的 typeFullName 最后一段。
                if (string.IsNullOrEmpty(n0))
                {
                    try { var c0b = ms0.GetClass(); if (c0b != null) n0 = c0b.Name; } catch { }
                }
                if (!string.IsNullOrEmpty(n0) && n0.EndsWith(".cs")) n0 = n0.Substring(0, n0.Length - 3);
                if (string.IsNullOrEmpty(n0) || map.ContainsKey(n0)) continue;
                map[n0] = g0; mapId[n0] = lid0;
            }
        }
        // 第二轮：Assets/Packages 下的源码脚本（TMP 等在 UPM 包里）
        foreach (string guid in AssetDatabase.FindAssets("t:MonoScript", new[] { "Assets", "Packages" }))
        {
            string path = AssetDatabase.GUIDToAssetPath(guid);
            if (string.IsNullOrEmpty(path)) continue;
            var ms = AssetDatabase.LoadAssetAtPath<MonoScript>(path);
            {
                if (ms == null) continue;
                string g; long lid;
                if (!AssetDatabase.TryGetGUIDAndLocalFileIdentifier(ms, out g, out lid)) continue;
                string name = ms.name;
                try { var c = ms.GetClass(); if (c != null) name = c.Name; } catch { }
                if (string.IsNullOrEmpty(name) || map.ContainsKey(name)) continue;
                map[name] = g;
                mapId[name] = lid;
            }
        }
        foreach (var kv in map) { sb.Append("  \"" + kv.Key + "\": {\"g\": \"" + kv.Value + "\", \"i\": " + mapId[kv.Key] + "},\n"); n++; }
        sb.Append("  \"_count\": " + n + "\n}\n");
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/script_guids.json", sb.ToString(), new UTF8Encoding(false));
        return "{\"dll_scripts\":" + n + "}";
    }

    // Port: 工程里一条 TMP Essential Resources 都没有（Assets/TextMesh Pro 目录不存在），
    // 于是 TMPro.TMP_Settings 为 null -> TMP_Text.LoadDefaultSettings 抛 NRE ->
    // 所有 TextMeshPro 组件 Awake 就挂，主菜单只剩纯色块（截图就是这样）。
    // TMP 包自带这个 unitypackage，构建前来一发就够；Raft 用的正是标准的 LiberationSans SDF。
    [UnityEditor.InitializeOnLoadMethod]
    static void TmpBootstrap()
    {
        // Port: 在 Run()（build method）里 ImportPackage 太晚了 —— 那一轮 build 的资产
        // 列表已经定下来，导入的 TMP 资源根本没进包（r51 只比 r50 大 6.7KB，字体没进）。
        // 改在编辑器加载时（build 之前）就导入，给 AssetDatabase 足够时间。
        // Port: batchmode 下 EditorApplication.delayCall 不会触发（r52 日志里只有 Run() 里
        // 那一次 "importing TMP"，说明 delayCall 根本没跑），所以改成同步调用。
        if (!System.IO.Directory.Exists("Assets/TextMesh Pro")) ImportTmpEssentials();
    }

    static void ImportTmpEssentials()
    {
        try
        {
            string pkg = "Packages/com.unity.textmeshpro/Package Resources/TMP Essential Resources.unitypackage";
            if (!System.IO.File.Exists(pkg))
            {
                var info = UnityEditor.PackageManager.PackageInfo.FindForAssembly(typeof(TMPro.TMP_Text).Assembly);
                if (info != null)
                    pkg = System.IO.Path.Combine(info.resolvedPath, "Package Resources", "TMP Essential Resources.unitypackage");
            }
            if (System.IO.File.Exists(pkg))
            {
                // ImportPackage 对 UPM 包里的虚拟 Packages/ 路径不认，先转绝对路径。
                string abs = System.IO.Path.GetFullPath(pkg);
                UnityEngine.Debug.Log("[Port] importing TMP Essentials: " + abs + " exists=" + System.IO.File.Exists(abs));
                AssetDatabase.ImportPackage(abs, false);
                AssetDatabase.Refresh();
                // 兜底：ImportPackage 静默失败时，把解出来的文件逐个强制导入。
                string dir = "Assets/TextMesh Pro";
                if (System.IO.Directory.Exists(dir))
                {
                    int n = 0;
                    foreach (string f in System.IO.Directory.GetFiles(dir, "*", System.IO.SearchOption.AllDirectories))
                    {
                        if (f.EndsWith(".meta")) continue;
                        AssetDatabase.ImportAsset(f, ImportAssetOptions.ForceSynchronousImport | ImportAssetOptions.ForceUpdate);
                        n++;
                    }
                    AssetDatabase.Refresh();
                    UnityEngine.Debug.Log("[Port] TMP essentials imported files=" + n);
                }
                else
                {
                    UnityEngine.Debug.LogWarning("[Port] TMP essentials: Assets/TextMesh Pro still missing after ImportPackage");
                }
            }
            else
            {
                UnityEngine.Debug.LogWarning("[Port] TMP Essential Resources package NOT FOUND");
            }
        }
        catch (System.Exception e)
        {
            UnityEngine.Debug.LogWarning("[Port] TMP essential import failed: " + e);
        }
    }

    public static void Run()
    {
        string res;
        try
        {
            ImportTmpEssentials();
            Hook();
            string[] scenes = LevelScenes();
            AssetDatabase.Refresh();
            string audit = AuditAssets(scenes);
            string fix = FixRefLocalIds(scenes);
            string scripts = DumpScriptGuids();
            fix = fix.Substring(0, fix.Length - 1) + ",\"scripts\":" + scripts + "}";
            AssetDatabase.Refresh();
            EditorBuildSettings.scenes = System.Array.ConvertAll(scenes,
                p => new EditorBuildSettingsScene(p, true));
            var g = BuildTargetGroup.Android;
            PlayerSettings.SetScriptingBackend(g, ScriptingImplementation.IL2CPP);
            PlayerSettings.SetApiCompatibilityLevel(g, ApiCompatibilityLevel.NET_4_6);
            PlayerSettings.SetGraphicsAPIs(BuildTarget.Android, new[] { GraphicsDeviceType.Vulkan });
            PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.Android, false);
            PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
            PlayerSettings.Android.minSdkVersion = AndroidSdkVersions.AndroidApiLevel26;
            PlayerSettings.Android.targetSdkVersion = AndroidSdkVersions.AndroidApiLevel33;
            PlayerSettings.SetIl2CppCompilerConfiguration(g, Il2CppCompilerConfiguration.Release);
            PlayerSettings.SetApplicationIdentifier(g, "com.redbeet.raft.port");
            PlayerSettings.productName = "Raft";
            PlayerSettings.companyName = "Redbeet Interactive";
            PlayerSettings.bundleVersion = "1.1.01";
            PlayerSettings.colorSpace = ColorSpace.Linear;
            PlayerSettings.graphicsJobs = false;
            // 完整日志：所有级别都带完整堆栈
            PlayerSettings.SetStackTraceLogType(LogType.Log, StackTraceLogType.ScriptOnly);
            PlayerSettings.SetStackTraceLogType(LogType.Warning, StackTraceLogType.ScriptOnly);
            PlayerSettings.SetStackTraceLogType(LogType.Error, StackTraceLogType.Full);
            PlayerSettings.SetStackTraceLogType(LogType.Exception, StackTraceLogType.Full);
            PlayerSettings.SetStackTraceLogType(LogType.Assert, StackTraceLogType.Full);
            PlayerSettings.Android.forceInternetPermission = true;
            PlayerSettings.Android.forceSDCardPermission = false;
            Directory.CreateDirectory("Builds/android");
            var rep = BuildPipeline.BuildPlayer(new BuildPlayerOptions
            {
                scenes = scenes,
                locationPathName = "Builds/android/raft.apk",
                target = BuildTarget.Android,
                // 不用 Development/AllowDebugging：调试态会带 debugger 与空引用/越界检查，
                // 撑大 il2cpp 代码段，触发 aarch64 CALL26 分支溢出（#16 链接失败）。
                options = BuildOptions.DetailedBuildReport,
            });
            var s = rep.summary;
            res = "{\"result\":\"" + s.result + "\",\"errors\":" + s.totalErrors
                + ",\"warnings\":" + s.totalWarnings + ",\"size\":" + (long)s.totalSize
                + ",\"time_s\":" + (int)s.totalTime.TotalSeconds
                + ",\"scene_count\":" + scenes.Length
                + ",\"shaders\":" + ScanShaders()
                + ",\"fix\":" + fix + ",\"audit\":" + audit + ",\"console\":" + JsonArray(Hits) + "}";
        }
        catch (Exception e) { res = "{\"exception\":\"" + e.GetType().Name + ":" + e.Message.Replace("\"", "'") + "\",\"shaders\":" + ScanShaders() + "}"; }
        Directory.CreateDirectory("Evidence");
        File.WriteAllText("Evidence/android_probe.json", res, new UTF8Encoding(false));
        Debug.Log("[androidprobe] " + res);
        EditorApplication.Exit(0);
    }
}
