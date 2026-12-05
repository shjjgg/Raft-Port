// 启动期重建 UGUI，修「横屏生效但 UI 横向拉伸」。
//
// r95 真机日志（raft.log 头部 + RDIAG）：
//   # 屏幕: 2358x1080 @480
//   ORIENT set LandscapeLeft, now=Landscape size=2358x1080
//   RDIAG screen=2358x1080 orientation=Landscape
// 方向本身是对的，但截图里主菜单文字被横向拉宽约 2.2 倍、纵向压扁约 0.45 倍，
// 两个比例正好是 2358/1080 与 1080/2358 —— 说明 Canvas 的 pixelRect 还是
// 场景加载那一刻的 1080x2358（竖屏），之后 Surface 旋转成横屏却没有重建 UGUI。
//
// 这里在开局的前几帧无条件重建一次 Canvas / CanvasScaler（不管
// Screen.width/height 有没有变，因为 Surface 换了但 Screen 报告也可能是旧值），
// 再挂一个尺寸变化监听，后续真正 rotation 时也能自愈。
using System.Collections;
using UnityEngine;
using UnityEngine.UI;

public class PortScreenFix : MonoBehaviour
{
    static PortScreenFix _inst;
    int _w, _h;
    int _rebuilt;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
    static void Boot()
    {
        if (_inst != null) return;
        var go = new GameObject("PortScreenFix");
        Object.DontDestroyOnLoad(go);
        _inst = go.AddComponent<PortScreenFix>();
    }

    void Start()
    {
        _w = Screen.width; _h = Screen.height;
        StartCoroutine(RebuildSchedule());
    }

    static int s_guardLog;

    void GuardPortrait()
    {
        // r111 真机日志（vivo Y52s / Android 10）：开局是好的 2408x1080，
        // 但打开 Settings 时又冒出
        //   SCREENFIX resize screen=1080x2408 canvases=2 scalers=2
        // 方向被某处改回竖屏了。这里每秒检查一次，只要发现宽 < 高就重新
        // 按 Display.main.systemWidth/Height 对齐一次。
        if (Time.frameCount % 60 != 0) return;
        var dm = Display.main;
        if (Screen.width >= Screen.height) return;
        if (s_guardLog < 20)
        {
            s_guardLog++;
            PortLog.Stage("SCREENFIX guard portrait detected screen=" + Screen.width + "x" + Screen.height
                + " system=" + dm.systemWidth + "x" + dm.systemHeight);
        }
        Screen.orientation = ScreenOrientation.LandscapeLeft;
        Screen.SetResolution(dm.systemWidth, dm.systemHeight, FullScreenMode.FullScreenWindow);
        _w = Screen.width; _h = Screen.height;
        Rebuild("guard");
    }

    IEnumerator RebuildSchedule()
    {
        yield return null;
        var dm = Display.main;
        Debug.Log("[Port] SCREENFIX display system=" + dm.systemWidth + "x" + dm.systemHeight
                  + " rendering=" + dm.renderingWidth + "x" + dm.renderingHeight
                  + " screen=" + Screen.width + "x" + Screen.height
                  + " dpi=" + Screen.dpi + " fullscreen=" + Screen.fullScreenMode);
        // 真机上 Screen 报的是逻辑尺寸（1260x2750），而 backbuffer 仍是物理
        // 2358x1080，两者不等就会把整张 UGUI 横向拉伸。强制把渲染尺寸对齐物理屏。
        if (dm.renderingWidth != dm.systemWidth || dm.renderingHeight != dm.systemHeight)
        {
            Screen.SetResolution(dm.systemWidth, dm.systemHeight, FullScreenMode.FullScreenWindow);
            yield return null;
            dm = Display.main;
            Debug.Log("[Port] SCREENFIX after SetResolution system=" + dm.systemWidth + "x" + dm.systemHeight
                      + " rendering=" + dm.renderingWidth + "x" + dm.renderingHeight
                      + " screen=" + Screen.width + "x" + Screen.height);
        }
        float[] delays = { 0f, 0.15f, 0.5f, 1.2f, 3.0f };
        foreach (var d in delays)
        {
            if (d > 0f) yield return new WaitForSeconds(d);
            Rebuild("boot" + _rebuilt);
            _rebuilt++;
        }
    }

    void Update()
    {
        GuardPortrait();
        if (Screen.width == _w && Screen.height == _h) return;
        _w = Screen.width; _h = Screen.height;
        Rebuild("resize");
    }

    void Rebuild(string why)
    {
        var canvases = Object.FindObjectsOfType<Canvas>();
        int n = 0;
        for (int i = 0; i < canvases.Length; i++)
        {
            var c = canvases[i];
            if (c == null) continue;
            c.enabled = false;
            c.enabled = true;
            n++;
        }
        var scalers = Object.FindObjectsOfType<CanvasScaler>();
        for (int i = 0; i < scalers.Length; i++)
        {
            var s = scalers[i];
            if (s == null) continue;
            s.enabled = false;
            s.enabled = true;
        }
        Canvas.ForceUpdateCanvases();
        Debug.Log("[Port] SCREENFIX " + why + " screen=" + Screen.width + "x" + Screen.height
                  + " canvases=" + n + " scalers=" + scalers.Length);
    }
}
