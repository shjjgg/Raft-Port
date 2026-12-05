// 启动链路打点：场景加载完成 / 首帧 / 周期性心跳。
// 崩溃或卡死时，raft.log 里最后一条 STAGE/heartbeat 就是卡住的位置。
using UnityEngine;

public class PortBootTrace : MonoBehaviour
{
    float _nextBeat;
    int _beats;

    void Awake()
    {
        PortLog.Stage("BOOT_TRACE_AWAKE");
        ForceLandscape();
    }

    void Start()
    {
        try { PortUIFix.Apply(); } catch (System.Exception e) { PortLog.Stage("[Port] UIFIX FAIL " + e.GetType().Name); }
        PortLog.Stage("FIRST_FRAME_START");
        DiagWater();
        DiagShaders();
        _nextBeat = Time.realtimeSinceStartup + 10f;
    }

    static string Refl(object o, string name)
    {
        if (o == null) return "n/a";
        try
        {
            var f = o.GetType().GetField(name,
                System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public);
            if (f == null) return "nofield";
            var v = f.GetValue(o);
            return v == null ? "null" : v.GetType().Name;
        }
        catch (System.Exception e) { return "err:" + e.GetType().Name; }
    }

    // 水系统诊断：一次性打印场景里 Water/GameManager/WaterFloatSemih2 的真实状态，
    // 用于区分"组件没导进来"和"逻辑分支没走到"。
    static void DiagWater()
    {
        try
        {
            PortLog.Stage("WDIAG inMenu=" + Raft_Network.InMenuScene
                + " scene=" + UnityEngine.SceneManagement.SceneManager.GetActiveScene().name);
            var ws = UnityEngine.Object.FindObjectsOfType<UltimateWater.Water>(true);
            PortLog.Stage("WDIAG waters=" + ws.Length);
            for (int i = 0; i < ws.Length; i++)
            {
                PortLog.Stage("WDIAG water[" + i + "] go='" + ws[i].gameObject.name + "' active="
                    + ws[i].gameObject.activeInHierarchy + " enabled=" + ws[i].enabled);
                PortLog.Stage("WDIAG water[" + i + "] fields"
                    + " shaderSet=" + Refl(ws[i], "_ShaderSet")
                    + " geometry=" + Refl(ws[i], "_Geometry")
                    + " renderer=" + Refl(ws[i], "_WaterRenderer")
                    + " materials=" + Refl(ws[i], "_Materials")
                    + " profiles=" + Refl(ws[i], "_ProfilesManager")
                    + " volume=" + Refl(ws[i], "_Volume")
                    + " playing=" + Refl(ws[i], "_IsPlaying"));
            }
            try
            {
                var wq = UltimateWater.WaterQualitySettings.Instance;
                PortLog.Stage("WDIAG waterQuality=" + (wq == null ? "null" : wq.CurrentQualityLevel.ToString()));
            }
            catch (System.Exception e2) { PortLog.Stage("WDIAG waterQuality err " + e2.GetType().Name); }
            DiagRender();
            PortLog.Stage("WDIAG screen=" + UnityEngine.Screen.width + "x" + UnityEngine.Screen.height);
            var gms = UnityEngine.Object.FindObjectsOfType<GameManager>(true);
            PortLog.Stage("WDIAG gameManagers=" + gms.Length);
            if (gms.Length > 0)
                PortLog.Stage("WDIAG gm.water=" + (gms[0].water == null ? "null" : gms[0].water.gameObject.name)
                    + " leaving=" + GameManager.IsLeavingGame);
            var fs = UnityEngine.Object.FindObjectsOfType<WaterFloatSemih2>(true);
            PortLog.Stage("WDIAG waterFloats=" + fs.Length);
            for (int i = 0; i < fs.Length && i < 12; i++)
                PortLog.Stage("WDIAG f[" + i + "] go='" + fs[i].gameObject.name + "' active="
                    + fs[i].gameObject.activeInHierarchy + " enabled=" + fs[i].enabled);
        }
        catch (System.Exception e) { PortLog.Stage("WDIAG err " + e.GetType().Name + " " + e.Message); }
    }

    // 关键 shader 可达性：Shader.Find 只有在 shader 被打进包时才返回非空。
    // 返回 null 就说明既没有材质引用它、也不在 AlwaysIncludedShaders 里。
    static void DiagShaders()
    {
        string[] names =
        {
            "UltimateWater/Spectrum/Water Spectrum",
            "UltimateWater/Depth/Depth Copy",
            "UltimateWater/Water/Water",
            "UltimateWater/Water/Water (Simple)",
        };
        for (int i = 0; i < names.Length; i++)
        {
            Shader s = null;
            try { s = Shader.Find(names[i]); } catch (System.Exception) { }
            PortLog.Stage("SDIAG '" + names[i] + "' = " + (s == null ? "NULL" : "OK"));
        }
    }

    // 渲染面诊断：确认 3D 到底有没有画出来。
    static void DiagRender()
    {
        try
        {
            Camera[] cams = UnityEngine.Object.FindObjectsOfType<Camera>(true);
            PortLog.Stage("RDIAG cameras=" + cams.Length);
            for (int i = 0; i < cams.Length && i < 4; i++)
            {
                Camera c = cams[i];
                PortLog.Stage("RDIAG cam[" + i + "] name='" + c.gameObject.name + "'"
                    + " active=" + c.gameObject.activeInHierarchy
                    + " enabled=" + c.enabled
                    + " depth=" + c.depth
                    + " path=" + c.renderingPath
                    + " clear=" + c.clearFlags
                    + " bg=" + c.backgroundColor
                    + " mask=" + c.cullingMask);
            }
            PortLog.Stage("RDIAG skybox=" + (UnityEngine.RenderSettings.skybox == null ? "NULL" : UnityEngine.RenderSettings.skybox.name)
                + " ambientMode=" + UnityEngine.RenderSettings.ambientMode
                + " ambientIntensity=" + UnityEngine.RenderSettings.ambientIntensity);
            MeshRenderer[] mrs = UnityEngine.Object.FindObjectsOfType<MeshRenderer>(true);
            int withMat = 0, activeMs = 0, nullShader = 0;
            for (int i = 0; i < mrs.Length; i++)
            {
                MeshRenderer mr = mrs[i];
                if (mr.gameObject.activeInHierarchy) activeMs++;
                Material m = mr.sharedMaterial;
                if (m != null) { withMat++; if (m.shader == null) nullShader++; }
            }
            PortLog.Stage("RDIAG meshRenderers=" + mrs.Length + " active=" + activeMs
                + " withMaterial=" + withMat + " nullShader=" + nullShader);

            PortLog.Stage("RDIAG screen=" + UnityEngine.Screen.width + "x" + UnityEngine.Screen.height
                + " orientation=" + UnityEngine.Screen.orientation
                + " autorotate=" + UnityEngine.Screen.autorotateToLandscapeLeft
                + "/" + UnityEngine.Screen.autorotateToLandscapeRight
                + "/" + UnityEngine.Screen.autorotateToPortrait
                + " safeArea=" + UnityEngine.Screen.safeArea
                + " colorSpace=" + UnityEngine.QualitySettings.activeColorSpace
                + " tier=" + UnityEngine.Graphics.activeTier);
        }
        catch (System.Exception e) { PortLog.Stage("RDIAG err " + e.GetType().Name); }
    }

    // Port: Raft 是 16:9 横屏游戏。真机日志
    //   RDIAG screen=1080x2358 orientation=Portrait
    // 说明 Unity 按竖屏建了渲染面，横屏布局被塞进竖屏，UI 只占左侧一条、
    // 3D 相机的视口位置也跟着错。这里在运行时把方向锁到横屏。
    static void ForceLandscape()
    {
        try
        {
            Screen.autorotateToPortrait = false;
            Screen.autorotateToPortraitUpsideDown = false;
            Screen.autorotateToLandscapeLeft = true;
            Screen.autorotateToLandscapeRight = true;
            // Manifest 已经是 android:screenOrientation="landscape"（r97 APK 里
            // 解析出来 screenOrientation=0 就是 SCREEN_ORIENTATION_LANDSCAPE），
            // 这里再调 setRequestedOrientation 反而会触发一次 Activity 重建，
            // 重建后 Unity 的 Surface 尺寸算错（r97 日志里启动是 2358x1080，
            // 0.3 秒后变成 1260x2750 竖屏逻辑尺寸）。所以只在方向确实不对时才设。
            bool needSet = Screen.orientation != ScreenOrientation.LandscapeLeft
                        && Screen.orientation != ScreenOrientation.LandscapeRight;
            PortLog.Stage("ORIENT now=" + Screen.orientation + " needSet=" + needSet
                + " size=" + Screen.width + "x" + Screen.height
                + " display=" + Display.main.systemWidth + "x" + Display.main.systemHeight
                + " rendering=" + Display.main.renderingWidth + "x" + Display.main.renderingHeight);
            if (needSet)
            {
                Screen.orientation = ScreenOrientation.LandscapeLeft;
                PortLog.Stage("ORIENT set LandscapeLeft, now=" + Screen.orientation
                    + " size=" + Screen.width + "x" + Screen.height);
            }
        }
        catch (System.Exception e) { PortLog.Stage("ORIENT err " + e.GetType().Name); }
    }

    void Update()
    {
        if (Time.realtimeSinceStartup >= _nextBeat)
        {
            _nextBeat = Time.realtimeSinceStartup + 10f;
            _beats++;
            if (_beats <= 30) // 前 5 分钟每 10s 一条，之后不再刷
                PortLog.Heartbeat("beat" + _beats);
        }
    }

    void OnApplicationPause(bool paused) { PortLog.Stage("APP_PAUSE " + paused); }
    void OnApplicationFocus(bool focus) { PortLog.Stage("APP_FOCUS " + focus); }
    void OnApplicationQuit() { PortLog.Stage("APP_QUIT"); }
}

public static class PortBootTraceInstaller
{
    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
    static void Install()
    {
        PortLog.Stage("AFTER_SCENE_LOAD");
        // TMP 是主菜单文字的唯一来源，前几版一直卡在 TMP_Settings 为 null。
        // 这一行把 settings / 默认字体 / glyph 数 / atlas 尺寸一次打全，
        // 日志里能直接判定字体到底有没有进包。
        try
        {
            var ts = TMPro.TMP_Settings.instance;
            string diag = "[TMP] settings=" + (ts == null ? "NULL" : "OK");
            if (ts != null)
            {
                var fa = TMPro.TMP_Settings.defaultFontAsset;
                diag += " font=" + (fa == null ? "NULL" : fa.name);
                if (fa != null)
                {
                    diag += " chars=" + (fa.characterTable == null ? -1 : fa.characterTable.Count);
                    diag += " atlas=" + (fa.atlasTexture == null ? "NULL"
                        : (fa.atlasTexture.width + "x" + fa.atlasTexture.height));
                    // 细分：数组本身是空（m_AtlasTextures 没解析出来），
                    // 还是数组有元素但元素是 null（PPtr 指向的纹理没加载）。
                    diag += " atlasN=" + (fa.atlasTextures == null ? -1 : fa.atlasTextures.Length);
                    var fm = fa.material;
                    diag += " mat=" + (fm == null ? "NULL"
                        : (fm.shader == null ? "NO_SHADER" : fm.shader.name));
                }
            }
            // 直接 Resources.Load 一份字体，用来区分"资产本身坏了"和"跨文件引用断了"：
            // 前者 resload_font 也是 NULL，后者 resload_font 有值但 settings 的 font 是 NULL。
            try
            {
                var raw = UnityEngine.Resources.Load<TMPro.TMP_FontAsset>("TMP/LiberationSans SDF");
                diag += " resload_font=" + (raw == null ? "NULL"
                    : (raw.name + "/" + (raw.characterTable == null ? -1 : raw.characterTable.Count)));
            }
            catch (System.Exception e2)
            {
                diag += " resload_font=EX " + e2.GetType().Name;
            }
            PortLog.Stage(diag);
        }
        catch (System.Exception e)
        {
            PortLog.Stage("[TMP] probe failed " + e.GetType().Name + ": " + e.Message);
        }
        var go = new GameObject("PortBootTrace");
        Object.DontDestroyOnLoad(go);
        go.AddComponent<PortBootTrace>();
        go.AddComponent<PortInputFix>();
    }
}
