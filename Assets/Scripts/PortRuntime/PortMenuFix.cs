// Port: 主菜单能点但点不出弹层 / 点不到 Create —— 两处兜底。
//
// 1) 「New Game」按钮在 level0 里绑的是 StartMenuScreen.ShowBox(MenuBox)，
//    参数对象就是 NewGameBox 组件（fileID 24150，guid e5c64c0d = NewGameBox.cs）。
//    绑定本身是对的，但 MenuBox.Open 里第一句依赖
//    SimpleMonoBehaviourSingleton<CustomInputConfig>.Instance，这条链在移植版里
//    不可靠；真机日志里点完 New world 之后连一条 [Port] 日志都没有，说明
//    ShowBox 这条持久化调用根本没跑起来。这里把 New Game 按钮的持久化调用
//    整个换成我们自己的实现：先 SetActive(true) 强制开层，再尽力调 Open()，
//    任何异常都吐日志而不是静默吞掉。
//
// 2) 弹层里的 CreateGameButton 同理再兜一次：直接反射调
//    NewGameBox.Button_CreateNewGame()。
//
// 3) 顺带把「输入框里名字为空」这个最可能的原因显式打到日志里 ——
//    Button_CreateNewGame 源码第一句就是 if (!inputfield_GameName.text.IsNullOrEmpty())，
//    名字空时它一句不响，而 text_nameFeedback 那个提示 Text 现在没字体也没位置，
//    玩家看到的就只是「点了没反应」。
using System;
using System.Collections;
using System.Reflection;
using UnityEngine;
using UnityEngine.UI;

public class PortMenuFix : MonoBehaviour
{
    static bool s_openBound;
    static bool s_createBound;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
    static void Boot()
    {
        var go = new GameObject("PortMenuFix");
        UnityEngine.Object.DontDestroyOnLoad(go);
        go.AddComponent<PortMenuFix>();
        PortLog.Stage("MENUFIX boot");
    }

    void Start()
    {
        PortLog.Stage("MENUFIX start");
        StartCoroutine(Loop());
    }

    IEnumerator Loop()
    {
        for (int k = 0; k < 40; k++)
        {
            yield return new WaitForSeconds(0.5f);
            try { Bind(); } catch (Exception e) { PortLog.Stage("MENUFIX err " + e.GetType().Name + ": " + e.Message); }
            if (k < 12) PortLog.Stage("MENUFIX tick " + k + " box=" + (FindBox() == null ? "NULL" : "OK")
                + " open=" + s_openBound + " create=" + s_createBound);
        }
    }

    static NewGameBox FindBox()
    {
        var boxes = Resources.FindObjectsOfTypeAll<NewGameBox>();
        if (boxes == null || boxes.Length == 0) return null;
        return boxes[0];
    }

    static void Bind()
    {
        var box = FindBox();
        if (box == null) return;

        if (!s_openBound)
        {
            // GameObject.Find 只能命中 activeInHierarchy，而 r111 真机日志证明
            // MENUFIX tick 一直是 open=False（Bind 里那个分支一次都没进），
            // 所以改成 Resources.FindObjectsOfTypeAll<Button>() 全量扫，
            // 用 GameObject 名匹配，连 inactive 的也能拿到。
            Button btn = null;
            var allBtn = Resources.FindObjectsOfTypeAll<Button>();
            for (int i = 0; i < allBtn.Length; i++)
            {
                var b = allBtn[i];
                if (b != null && b.gameObject.name == "New Game") { btn = b; break; }
            }
            PortLog.Stage("MENUFIX scanButtons total=" + (allBtn == null ? 0 : allBtn.Length)
                + " newGame=" + (btn == null ? "NULL" : "OK"));
            if (btn != null)
            {
                if (btn != null)
                {
                    s_openBound = true;
                    btn.onClick.RemoveAllListeners();
                    btn.onClick.AddListener(() =>
                    {
                        PortLog.Stage("MENUFIX click NEW_GAME");
                        try
                        {
                            box.gameObject.SetActive(true);
                            PortLog.Stage("MENUFIX box activeSelf=" + box.gameObject.activeSelf
                                + " inHierarchy=" + box.gameObject.activeInHierarchy);
                            box.Open();
                        }
                        catch (Exception e)
                        {
                            PortLog.Stage("MENUFIX open err " + e.GetType().Name + ": " + e.Message);
                        }
                        PortLog.Stage("MENUFIX after open activeSelf=" + box.gameObject.activeSelf
                            + " inHierarchy=" + box.gameObject.activeInHierarchy);
                    });
                    PortLog.Stage("MENUFIX bound NEW_GAME button");
                }
            }
        }

        if (!s_createBound)
        {
            var btns = Resources.FindObjectsOfTypeAll<Button>();
            foreach (var b in btns)
            {
                if (b == null || b.gameObject.name != "CreateGameButton") continue;
                s_createBound = true;
                // UI_AUDIT 里这个按钮是 interactable=False：原版在名字为空时会把它
                // 关掉，而移植版输入框既没键盘也没默认文案，于是永远点不动。
                // 这里先强行打开，配合下面填 "World" 才能真的走创建流程。
                var wasInteractable = b.interactable;
                b.interactable = true;
                PortLog.Stage("MENUFIX create interactable " + wasInteractable + " -> True");
                b.onClick.RemoveAllListeners();
                b.onClick.AddListener(() =>
                {
                    string nm = "UNKNOWN";
                    try
                    {
                        var fi = typeof(NewGameBox).GetField("inputfield_GameName",
                            BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
                        var fld = (InputField)fi.GetValue(box);
                        nm = fld == null ? "NULLFIELD" : "'" + fld.text + "'";
                    }
                    catch (Exception e) { nm = "ERR " + e.GetType().Name; }
                    PortLog.Stage("MENUFIX click CREATE name=" + nm);
                    // 原版 Button_CreateNewGame 第一句就是「名字为空就什么都不做」，
                    // 而移植版里输入框既没有键盘也没有默认文案，玩家点下去就是
                    // 一点动静都没有。这里在调原方法之前补一个默认名，只在端口层
                    // 兜底，不改 Assembly-CSharp 里的原逻辑。
                    try
                    {
                        var fi2 = typeof(NewGameBox).GetField("inputfield_GameName",
                            BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
                        var fld2 = (InputField)fi2.GetValue(box);
                        if (fld2 != null && string.IsNullOrEmpty(fld2.text))
                        {
                            fld2.text = "World";
                            PortLog.Stage("MENUFIX filled default name 'World'");
                        }
                    }
                    catch (Exception e) { PortLog.Stage("MENUFIX fill name err " + e.GetType().Name); }
                    // 直接自己走一遍创建流程，不调原方法。
                    // 原因：New Game Box 这个 GameObject 在 level0 里 m_IsActive = 0，
                    // NewGameBox 的 Awake/Start 从来没跑过，L58 的
                    //   network = ComponentManager<Raft_Network>.Value;
                    // 一直是 null；原方法 L219 的 network.HostGame(...) 必然空引用。
                    // 另外 authSettingDropdown.Hide() / tabGroup.SelectedTabButton
                    // 这些字段在 inactive 状态下也都没初始化。
                    try
                    {
                        GameManager.IsInNewGame = true;
                        GameManager.FriendlyFire = false;
                        GameManager.Crossplay = false;
                        SaveAndLoad.CurrentGameFileName = "World";

                        Raft_Network net = null;
                        try { net = ComponentManager<Raft_Network>.Value; } catch (Exception) { net = null; }
                        if (net == null)
                        {
                            var all = Resources.FindObjectsOfTypeAll<Raft_Network>();
                            if (all != null && all.Length > 0) net = all[0];
                        }
                        PortLog.Stage("MENUFIX net=" + (net == null ? "NULL" : ("OK host=" + Raft_Network.IsHost)));
                        if (net == null) { PortLog.Stage("MENUFIX abort: no Raft_Network"); return; }
                        net.HostGame(RequestJoinAuthSetting.ALLOW_NONE, "");
                        PortLog.Stage("MENUFIX HostGame returned");
                    }
                    catch (Exception e)
                    {
                        PortLog.Stage("MENUFIX create err " + e.GetType().Name + ": " + e.Message + "\n" + e.StackTrace);
                    }
                });
                PortLog.Stage("MENUFIX bound CREATE button");
                break;
            }
        }
    }
}
