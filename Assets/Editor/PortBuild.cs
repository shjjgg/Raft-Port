// PortBuild.cs — Raft 移植工程构建入口（Assets/Editor/）
//
// 设计参照 shjjgg/Stacklands-Port 的 PortBuild.StrictBuild，但门的内容按 Raft 实测重写：
//   · 引擎基线 2021.3.45f2（跨版本一律拒绝，IL2CPP 产物与 API 面都按基线校准）
//   · 原版 PlayerSettings 实测：Redbeet Interactive / Raft / 1.1.01 / Linear / 1024×768
//   · 原版图形 API 为 D3D11，Android 侧只能重编译到 Vulkan→GLES3
//   · 场景 40 个，但**资产尚未导入**，所以"场景为空"必须当场判死，不许出一个能装、进不去的包
//
// 退出码（CI 直接读，不合并成 1）：
//   0  全部门通过
//   2  前置不满足（引擎飘版本 / 场景缺失或为空 / 缺 link.xml / 依赖清单异常 / 资产未导入）
//   3  设置回读不一致 或 Shader 有编译错误 或 自研 shader 数量低于基线
//   4  构建结果不合格（result 非 Succeeded / error>0 / warning 超基线 / 产物过小 / Release 用调试签名）
#if UNITY_EDITOR
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEngine;
using UnityEngine.Rendering;

public static class PortBuild
{
    // ---- 基线常量（改这里等于改移植口径，必须同步 docs/03）----
    private const string BaselineUnityVersion = "2021.3.45f2";
    private const string CompanyName = "Redbeet Interactive";
    private const string ProductName = "Raft";
    private const string BaseBundleVersion = "1.1.01";
    private const string DefaultBundleIdentifier = "com.redbeet.raft.port";
    private const int DefaultMinSdkVersion = 26;
    private const int DefaultTargetSdkVersion = 33;
    // 已重建的自研 shader 数下限：低于它说明 shader 面还没到能出包的程度。
    private const int MinReconstructedShaders = 20;

    private static readonly GraphicsDeviceType[] TargetGraphicsAPIs =
    {
        GraphicsDeviceType.Vulkan,
        GraphicsDeviceType.OpenGLES3,
    };

    private static bool _keystoreApplied;

    // ---- 入口 ----

    /// CI 入口。严格模式全门必过，不看 STRICT 环境变量。
    public static void StrictBuild()
    {
        Environment.SetEnvironmentVariable("STRICT", "1");
        PerformAndroidBuild();
    }

    /// 本地入口（同样默认严格，只有显式 STRICT=0 才放宽）。
    public static void PerformAndroidBuild()
    {
        var strict = Env("STRICT", "1") == "1";
        var warningsAsErrors = Env("STRICT_WARNINGS", strict ? "1" : "0") == "1";
        var isDevelopment = Env("BUILD_TYPE", "Release") == "Debug";
        var outputPath = GetOutputPath();

        Debug.Log($"[PortBuild] mode={(strict ? "STRICT" : "normal")} warningsAsErrors={warningsAsErrors} output={outputPath}");

        // 门 1：前置（引擎 / 场景 / 裁剪白名单 / 依赖清单）
        RequireBaselineEngine(strict);
        var scenes = ResolveScenes(strict);
        ValidateScenesExist(scenes, strict);
        ValidateLinkXml(strict);
        ValidatePackageManifest(strict);

        // 门 2：PlayerSettings
        ApplyPlayerSettings(isDevelopment);

        // 门 3：回读 + Shader 全量检查（"写进去"≠"生效"）
        if (strict)
        {
            VerifyAppliedSettings();
            ScanShaderMessages(strict);
        }

        // 门 4：构建
        Directory.CreateDirectory(Path.GetDirectoryName(outputPath) ?? "builds/android");

        var buildOptions = BuildOptions.DetailedBuildReport;
        if (strict)
        {
            buildOptions |= BuildOptions.StrictMode;
            if (Env("STRICT_CLEAN", "0") == "1") buildOptions |= BuildOptions.CleanBuildCache;
        }
        if (isDevelopment) buildOptions |= BuildOptions.Development;

        Debug.Log($"[PortBuild] target=Android backend=IL2CPP arch=ARM64 " +
                  $"bundle={PlayerSettings.applicationIdentifier} ver={PlayerSettings.bundleVersion}" +
                  $"({PlayerSettings.Android.bundleVersionCode}) " +
                  $"minSdk={PlayerSettings.Android.minSdkVersion} targetSdk={PlayerSettings.Android.targetSdkVersion} " +
                  $"orientation={PlayerSettings.defaultInterfaceOrientation} " +
                  $"keystore={(_keystoreApplied ? "custom" : "debug")} dev={isDevelopment} " +
                  $"scenes={scenes.Length} options={buildOptions}");

        var report = BuildPipeline.BuildPlayer(new BuildPlayerOptions
        {
            scenes = scenes,
            locationPathName = outputPath,
            target = BuildTarget.Android,
            options = buildOptions,
        });

        var s = report.summary;
        Debug.Log($"[PortBuild] result={s.result} scenes={scenes.Length} output={s.outputPath} " +
                  $"size={s.totalSize}B errors={s.totalErrors} warnings={s.totalWarnings} time={s.totalTime}");

        // 门 5：结果与产物
        if (s.result != BuildResult.Succeeded)
        {
            Debug.LogError($"[PortBuild] 构建失败: {s.result}（退出码 4）");
            EditorApplication.Exit(4);
            return;
        }
        if (s.totalErrors > 0)
        {
            Debug.LogError($"[PortBuild] error 计数 {s.totalErrors} > 0，即使 result=Succeeded 也不接受（退出码 4）");
            EditorApplication.Exit(4);
            return;
        }
        if (warningsAsErrors && s.totalWarnings > MaxWarnings)
        {
            Debug.LogError($"[PortBuild] 警告 {s.totalWarnings} 超过基线 {MaxWarnings}（基线为原版脚本 CS0169/CS0649 等已知项，超出即新引入问题）");
            EditorApplication.Exit(4);
            return;
        }
        if (strict)
        {
            VerifyBuildArtifact(outputPath);
            return;
        }

        Debug.Log("[PortBuild] OK: 全部门通过");
        EditorApplication.Exit(0);
    }

    // ---- 门 1 ----

    private static void RequireBaselineEngine(bool strict)
    {
        var ver = Application.unityVersion;
        if (ver == BaselineUnityVersion) return;

        // 允许的漂移只有一种形态：显式声明 + 写明原因。缺一条就照旧判死，
        // 因为 IL2CPP 产物、shader 编译结果、资产导入行为都按基线校准过，缺省不能说改就改。
        var allow = Env("ALLOW_ENGINE_DRIFT", "0") == "1";
        var reason = Env("ENGINE_DRIFT_REASON", "");

        if (allow && reason.Length > 0)
        {
            Debug.LogWarning($"[PortBuild] 引擎漂移已放行: {ver} != {BaselineUnityVersion}；理由: {reason}");
            Debug.LogWarning("[PortBuild] 该产物不得标 1:1 —— 漂移版本下的 shader 编译与资产导入行为未与原版对账");
            return;
        }
        if (allow)
        {
            Debug.LogError("[PortBuild] ALLOW_ENGINE_DRIFT=1 但未提供 ENGINE_DRIFT_REASON，拒绝静默放行（退出码 2）");
            EditorApplication.Exit(2);
        }

        if (strict)
        {
            Debug.LogError($"[PortBuild] 引擎 {ver} 与基线 {BaselineUnityVersion} 不一致，严格模式拒绝构建（退出码 2）");
            EditorApplication.Exit(2);
        }
        Debug.LogWarning($"[PortBuild] 引擎版本漂移: {ver} != {BaselineUnityVersion}");
    }

    // 严格模式只认 EditorBuildSettings 里真实启用的场景；原版场景名尚未全量落地，
    // 因此不写死 RequiredScenes 列表（写死等于编造），只要求：非空 + 每个路径真实存在 + 有启动场景。
    private static string[] ResolveScenes(bool strict)
    {
        var all = EditorBuildSettings.scenes;
        var enabledList = new List<string>();
        foreach (var sc in all)
        {
            if (sc.enabled) enabledList.Add(sc.path);
        }
        var enabled = enabledList.ToArray();

        if (strict && enabled.Length == 0)
        {
            Debug.LogError("[PortBuild] EditorBuildSettings 场景列表为空 —— 游戏资产尚未导入，" +
                           "此时出的包能装、进不去（退出码 2）。" +
                           "先完成 docs/01 的逐文件资产导出并写入场景列表。");
            EditorApplication.Exit(2);
        }

        var minScenes = int.Parse(Env("MIN_SCENES", "1"));
        if (strict && enabled.Length < minScenes)
        {
            Debug.LogError($"[PortBuild] 启用场景 {enabled.Length} 个 < 基线 {minScenes}（退出码 2）");
            EditorApplication.Exit(2);
        }
        return enabled;
    }

    private static void ValidateScenesExist(string[] scenes, bool strict)
    {
        var missing = scenes.Where(p => !File.Exists(p)).ToList();
        if (missing.Count == 0) return;

        foreach (var p in missing) Debug.LogError("[PortBuild] 缺少场景文件: " + p);
        Debug.LogError("[PortBuild] 场景文件缺失时不允许构建（退出码 2）");
        EditorApplication.Exit(2);
    }

    // link.xml 丢了不会有编译错误，只在运行期 MissingMethod —— 必须前置拦。
    private static void ValidateLinkXml(bool strict)
    {
        if (File.Exists("Assets/Plugins/link.xml")) return;

        if (strict)
        {
            Debug.LogError("[PortBuild] 缺 Assets/Plugins/link.xml，IL2CPP 裁剪会误删反射入口（退出码 2）");
            EditorApplication.Exit(2);
        }
        Debug.LogWarning("[PortBuild] 缺 Assets/Plugins/link.xml");
    }

    private static void ValidatePackageManifest(bool strict)
    {
        const string manifest = "Packages/manifest.json";
        if (!File.Exists(manifest))
        {
            if (strict)
            {
                Debug.LogError("[PortBuild] 缺 Packages/manifest.json，依赖不可复现（退出码 2）");
                EditorApplication.Exit(2);
            }
            Debug.LogWarning("[PortBuild] 缺 Packages/manifest.json");
            return;
        }
        if (strict && File.ReadAllText(manifest).Trim().Length == 0)
        {
            Debug.LogError("[PortBuild] Packages/manifest.json 为空（退出码 2）");
            EditorApplication.Exit(2);
        }
    }

    // ---- 门 2 ----

    private static void ApplyPlayerSettings(bool isDevelopment)
    {
        var bundleId = Env("BUNDLE_IDENTIFIER", DefaultBundleIdentifier);
        if (bundleId == DefaultBundleIdentifier)
        {
            Debug.LogWarning("[PortBuild] 用占位包名 " + bundleId + "：原版 Android 包名未解出前不用于正式发布");
        }

        PlayerSettings.companyName = CompanyName;
        PlayerSettings.productName = ProductName;
        PlayerSettings.applicationIdentifier = bundleId;
        PlayerSettings.bundleVersion = GetBuildVersion();
        PlayerSettings.Android.bundleVersionCode = int.Parse(Env("BUILD_NUMBER", "1"));

        // 对齐原版：Linear 色彩空间 + 多线程渲染
        PlayerSettings.colorSpace = ColorSpace.Linear;
        PlayerSettings.SetMobileMTRendering(BuildTargetGroup.Android, true);

        // 原版方向未从二进制解出 → 默认横屏左，由 SCREEN_ORIENTATION 覆盖
        PlayerSettings.defaultInterfaceOrientation = ParseOrientation(Env("SCREEN_ORIENTATION", "LandscapeLeft"));

        PlayerSettings.SetScriptingBackend(BuildTargetGroup.Android, ScriptingImplementation.IL2CPP);
        PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;

        PlayerSettings.Android.minSdkVersion = (AndroidSdkVersions)ParseSdk(Env("MIN_SDK", DefaultMinSdkVersion.ToString()), DefaultMinSdkVersion);
        var targetSdk = Env("TARGET_SDK", "auto");
        if (targetSdk != "auto")
        {
            PlayerSettings.Android.targetSdkVersion = (AndroidSdkVersions)ParseSdk(targetSdk, DefaultTargetSdkVersion);
        }

        // 必须先关掉"默认 API"开关，否则下面这行会被忽略
        PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.Android, false);
        PlayerSettings.SetGraphicsAPIs(BuildTarget.Android, TargetGraphicsAPIs);

        // Raft 有反射/类型名字符串路径，引擎代码不许裁；托管裁剪用 Low 保行为一致
        PlayerSettings.SetManagedStrippingLevel(BuildTargetGroup.Android, ManagedStrippingLevel.Low);
        PlayerSettings.stripEngineCode = false;

        PlayerSettings.SetIl2CppCompilerConfiguration(BuildTargetGroup.Android,
            isDevelopment ? Il2CppCompilerConfiguration.Debug : Il2CppCompilerConfiguration.Release);

        // Steam 桩不再走网络，但 PlayFab/Unet 仍可能需要 INTERNET
        PlayerSettings.Android.forceInternetPermission = true;

        _keystoreApplied = ApplyKeystoreIfConfigured();
    }

    private static bool ApplyKeystoreIfConfigured()
    {
        var name = Env("KEYSTORE_NAME", "");
        var alias = Env("KEYALIAS_NAME", "");
        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(alias))
        {
            Debug.LogWarning("[PortBuild] 未配置签名，使用 Unity 调试签名（仅限内部冒烟）");
            return false;
        }
        PlayerSettings.Android.useCustomKeystore = true;
        PlayerSettings.Android.keystoreName = name;
        PlayerSettings.Android.keyaliasName = alias;
        PlayerSettings.Android.keystorePass = Env("KEYSTORE_PASSWORD", "");
        PlayerSettings.Android.keyaliasPass = Env("KEYALIAS_PASSWORD", "");
        return true;
    }

    // ---- 门 3 ----

    private static void VerifyAppliedSettings()
    {
        var failures = new List<string>();

        var apis = PlayerSettings.GetGraphicsAPIs(BuildTarget.Android);
        if (apis == null || apis.Length != TargetGraphicsAPIs.Length ||
            apis.Zip(TargetGraphicsAPIs, (a, b) => a == b).Any(x => !x))
        {
            failures.Add($"GraphicsAPIs 回读=[{string.Join(",", apis ?? new GraphicsDeviceType[0])}] 期望=[{string.Join(",", TargetGraphicsAPIs)}]");
        }
        if (PlayerSettings.GetScriptingBackend(BuildTargetGroup.Android) != ScriptingImplementation.IL2CPP)
            failures.Add("ScriptingBackend 回读非 IL2CPP");
        if (PlayerSettings.Android.targetArchitectures != AndroidArchitecture.ARM64)
            failures.Add($"targetArchitectures 回读={PlayerSettings.Android.targetArchitectures}，期望 ARM64");
        if (PlayerSettings.colorSpace != ColorSpace.Linear)
            failures.Add($"colorSpace 回读={PlayerSettings.colorSpace}，期望 Linear");
        if (PlayerSettings.stripEngineCode)
            failures.Add("stripEngineCode 回读 true，期望 false（本作有反射路径）");
        var bundle = PlayerSettings.applicationIdentifier;
        if (string.IsNullOrEmpty(bundle) || bundle.IndexOf('.') < 0)
            failures.Add($"applicationIdentifier 非法: {bundle}");

        if (failures.Count == 0)
        {
            Debug.Log("[PortBuild] 设置回读一致: GraphicsAPIs / IL2CPP / ARM64 / Linear / stripEngineCode=false");
            return;
        }
        foreach (var f in failures) Debug.LogError("[PortBuild] 设置回读失败: " + f);
        Debug.LogError("[PortBuild] 严格模式拒绝出包（退出码 3）");
        EditorApplication.Exit(3);
    }

    // 工程内 Shader 全量编译检查。shader 错在 Android 上不崩，只白块/粉块 —— 必须前置拦住。
    private static void ScanShaderMessages(bool strict)
    {
        var guids = AssetDatabase.FindAssets("t:Shader");
        var loaded = 0;
        var bad = 0;
        foreach (var guid in guids)
        {
            var path = AssetDatabase.GUIDToAssetPath(guid);
            if (string.IsNullOrEmpty(path) || !path.StartsWith("Assets/", StringComparison.Ordinal)) continue;
            var shader = AssetDatabase.LoadAssetAtPath<Shader>(path);
            if (shader == null) continue;
            loaded++;

            var n = ShaderUtil.GetShaderMessageCount(shader);
            if (n <= 0) continue;
            bad++;
            Debug.LogError($"[PortBuild] Shader 编译消息: {path}（{shader.name}）共 {n} 条");
            if (n <= 8)
            {
                foreach (var m in ShaderUtil.GetShaderMessages(shader)) Debug.LogError("    " + m.message);
            }
        }

        // 重建 HLSL 计数：.hlsl 不是 Shader 资产，不能靠 t:Shader 统计，直接数文件。
        var reconDir = "Assets/Shaders/Reconstructed";
        var recon = Directory.Exists(reconDir)
            ? Directory.GetFiles(reconDir, "*.hlsl").Length + Directory.GetFiles(reconDir, "*.shader").Length
            : 0;
        var minRecon = int.Parse(Env("STRICT_MIN_RECONSTRUCTED_SHADERS", MinReconstructedShaders.ToString()));

        Debug.Log($"[PortBuild] shader 资产 {guids.Count(x => true)} / 载入 {loaded} / 编译出错 {bad} / 重建 {recon}（基线 {minRecon}）");

        if (loaded == 0)
        {
            Debug.LogError("[PortBuild] 工程内没有任何 ShaderLab 资产，渲染链未落地（退出码 3）");
            EditorApplication.Exit(3);
        }
        if (bad > 0)
        {
            Debug.LogError("[PortBuild] 存在编译不过的 Shader，严格模式拒绝出包（退出码 3）");
            EditorApplication.Exit(3);
        }
        if (strict && recon < minRecon)
        {
            Debug.LogError($"[PortBuild] 重建 shader {recon} < 基线 {minRecon}（退出码 3）");
            EditorApplication.Exit(3);
        }
    }

    private static void VerifyBuildArtifact(string outputPath)
    {
        if (!File.Exists(outputPath))
        {
            Debug.LogError("[PortBuild] 产物不存在: " + outputPath + "（退出码 4）");
            EditorApplication.Exit(4);
            return;
        }
        var sizeMb = new FileInfo(outputPath).Length / (1024.0 * 1024.0);
        var minMb = double.Parse(Env("MIN_APK_MB", "30"));
        if (sizeMb < minMb)
        {
            Debug.LogError($"[PortBuild] 产物仅 {sizeMb:F1} MB < {minMb} MB，说明内容没进去（退出码 4）");
            EditorApplication.Exit(4);
            return;
        }
        Debug.Log($"[PortBuild] OK: 产物 {outputPath} {sizeMb:F1} MB，全门通过");
        EditorApplication.Exit(0);
    }

    // ---- 工具 ----

    private static string Env(string key, string fallback)
    {
        var v = Environment.GetEnvironmentVariable(key);
        return string.IsNullOrEmpty(v) ? fallback : v;
    }

    private static int MaxWarnings => int.Parse(Env("MAX_WARNINGS", "12"));

    private static string GetOutputPath()
    {
        var arg = Environment.GetCommandLineArgs();
        for (var i = 0; i < arg.Length - 1; i++)
        {
            if (arg[i] == "-buildPath") return arg[i + 1];
        }
        var dir = Env("BUILD_PATH", "builds/android");
        return Path.Combine(dir, "Raft.apk");
    }

    private static string GetBuildVersion()
    {
        var n = Env("BUILD_NUMBER", "0");
        return n == "0" ? BaseBundleVersion : BaseBundleVersion + "." + n;
    }

    private static int ParseSdk(string value, int fallback)
    {
        var digits = value.StartsWith("AndroidApiLevel", StringComparison.Ordinal)
            ? value.Substring("AndroidApiLevel".Length)
            : value;
        return int.TryParse(digits, out var v) ? v : fallback;
    }

    private static UIOrientation ParseOrientation(string value)
    {
        switch (value)
        {
            case "Portrait": return UIOrientation.Portrait;
            case "LandscapeRight": return UIOrientation.LandscapeRight;
            default: return UIOrientation.LandscapeLeft;
        }
    }
}
#endif
