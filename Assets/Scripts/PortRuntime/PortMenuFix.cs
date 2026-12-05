// Port: 主菜单能点但点不出弹层 / 点不到 Create —— 两处兜底。
//
// r112 真机日志（22:14）证明：
//   MENUFIX boot / start / tick 0..11 box=OK
//   MENUFIX scanButtons total=194 newGame=NULL
// 也就是说 194 个 Button 里没有一个 GameObject 名等于 "New Game"，但静态扫
// YAML 明明能找到 pathID 24748、路径 MainMenuCanvas/MenuButtons/New Game。
// 说明运行时这个节点的名字跟序列化时不一致，按名字匹配不可靠。
//
// 所以改成走序列化字段：StartMenuScreen 有 private Selectable newGameButton
// （StartMenuScreen.cs:37），NewGameBox 有 private Button createGameButton。
// 这两个是 Unity 直接序列化的引用，不受运行时改名影响。字段拿不到才退回
// 按名字扫（Trim + 去空格比较），并把前 40 个 Button 的名字 dump 到日志。
using System;
using System.Collections;
using System.Reflection;
using UnityEngine;
using UnityEngine.UI;
using UnityEngine.EventSystems;
using System.Collections.Generic;

public class PortMenuFix : MonoBehaviour
{
    static bool s_openBound;
    static bool s_createBound;
    static int s_dumped;
    static int s_clickAt;
    static bool s_diagDone;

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
            var b0 = FindBox();
            if (b0 != null && b0.gameObject.activeInHierarchy)
            {
                FillName(b0);
                var cb0 = GetField(b0, "createGameButton") as Button;
                if (cb0 != null && !cb0.interactable)
                {
                    var f0 = GetField(b0, "inputfield_GameName") as InputField;
                    if (f0 != null && !string.IsNullOrEmpty(f0.text)) { cb0.interactable = true; }
                }
            }
            if (k < 12) PortLog.Stage("MENUFIX tick " + k + " box=" + (FindBox() == null ? "NULL" : "OK")
                + " open=" + s_openBound + " create=" + s_createBound
                + " es=" + (EventSystem.current == null ? "NULL" : "OK"));
            // 点开弹层后 60 帧做一次射线诊断：把每个 active Button 中心的
            // RaycastAll 首位打出来，能直接看出 Create 是否被遮罩挡住。
            if (s_clickAt > 0 && !s_diagDone && Time.frameCount > s_clickAt + 60)
            {
                s_diagDone = true;
                Diag();
            }
        }
    }

    static NewGameBox FindBox()
    {
        var boxes = Resources.FindObjectsOfTypeAll<NewGameBox>();
        if (boxes == null || boxes.Length == 0) return null;
        // 优先取场景实例（scene.IsValid），跳过 prefab 资产，
        // 否则可能在 prefab 模板上 Open，达不到真实 UI。
        for (int i = 0; i < boxes.Length; i++)
        {
            if (boxes[i] == null || boxes[i].gameObject == null) continue;
            if (boxes[i].gameObject.scene.IsValid()) return boxes[i];
        }
        for (int i = 0; i < boxes.Length; i++)
            if (boxes[i] != null && boxes[i].gameObject != null) return boxes[i];
        return boxes[0];
    }

    static StartMenuScreen FindMenu()
    {
        var list = Resources.FindObjectsOfTypeAll<StartMenuScreen>();
        if (list == null || list.Length == 0) return null;
        for (int i = 0; i < list.Length; i++)
            if (list[i] != null && list[i].gameObject != null && list[i].gameObject.activeInHierarchy) return list[i];
        for (int i = 0; i < list.Length; i++)
            if (list[i] != null) return list[i];
        return null;
    }

    static object GetField(object obj, string name)
    {
        if (obj == null) return null;
        var fi = obj.GetType().GetField(name, BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
        return fi == null ? null : fi.GetValue(obj);
    }

    static bool NameHit(string n, string want)
    {
        if (string.IsNullOrEmpty(n)) return false;
        string a = n.Trim().Replace(" ", "");
        string b = want.Replace(" ", "");
        return a == b || a == b + "(Clone)";
    }

    static void Bind()
    {
        var box = FindBox();
        if (box == null) return;

        if (!s_openBound)
        {
            var menu = FindMenu();
            var field = GetField(menu, "newGameButton") as Selectable;
            PortLog.Stage("MENUFIX newGameField=" + (field == null ? "NULL" : ("OK'" + field.gameObject.name + "'"))
                + " menu=" + (menu == null ? "NULL" : "OK"));

            Button btn = field as Button;
            if (btn == null)
            {
                var allBtn = Resources.FindObjectsOfTypeAll<Button>();
                if (s_dumped < 2 && allBtn != null)
                {
                    s_dumped++;
                    var sb = new System.Text.StringBuilder();
                    int lim = Mathf.Min(allBtn.Length, 40);
                    for (int i = 0; i < lim; i++)
                        if (allBtn[i] != null) sb.Append("['").Append(allBtn[i].gameObject.name.Trim()).Append("']");
                    PortLog.Stage("MENUFIX btnNames total=" + allBtn.Length + " " + sb.ToString());
                }
                for (int i = 0; i < allBtn.Length; i++)
                {
                    var b = allBtn[i];
                    if (b == null) continue;
                    if (NameHit(b.gameObject.name, "New Game")) { btn = b; break; }
                }
            }
            if (btn == null) return;

            s_openBound = true;
            btn.onClick.RemoveAllListeners();
            btn.onClick.AddListener(() =>
            {
                PortLog.Stage("MENUFIX click NEW_GAME");
                s_clickAt = Time.frameCount;
                try
                {
                    box.gameObject.SetActive(true);
                    PortLog.Stage("MENUFIX box activeSelf=" + box.gameObject.activeSelf
                        + " inHierarchy=" + box.gameObject.activeInHierarchy);
                    // NewGameBox.Update() 每帧看 inputfield_GameName.text，空就把
                    // createGameButton.interactable 设 false（NewGameBox.cs:73-77）。
                    // r115 真机里 3.24s 我设 true，5.77s 又变 false —— 就是这个
                    // Update 在跑。原版语义本来就是「有合法名字才能创建」，所以
                    // 这里替玩家填一个默认名字，让 Update 自己把按钮打开。
                    FillName(box);
                    box.Open();
                }
                catch (Exception e)
                {
                    PortLog.Stage("MENUFIX open err " + e.GetType().Name + ": " + e.Message);
                }
                PortLog.Stage("MENUFIX after open activeSelf=" + box.gameObject.activeSelf
                    + " inHierarchy=" + box.gameObject.activeInHierarchy);
            });
            PortLog.Stage("MENUFIX bound NEW_GAME via " + (field != null ? "field" : "name"));
        }

        if (!s_createBound)
        {
            var fieldCreate = GetField(box, "createGameButton") as Button;
            Button cb = fieldCreate;
            if (cb == null)
            {
                var btns = Resources.FindObjectsOfTypeAll<Button>();
                foreach (var b in btns)
                {
                    if (b == null) continue;
                    if (!NameHit(b.gameObject.name, "CreateGameButton")) continue;
                    cb = b;
                    break;
                }
            }
            if (cb == null) return;

            s_createBound = true;
            bool was = cb.interactable;
            cb.interactable = true;
            PortLog.Stage("MENUFIX create via " + (fieldCreate != null ? "field" : "name")
                + " interactable " + was + " -> True");

            cb.onClick.RemoveAllListeners();
            cb.onClick.AddListener(() =>
            {
                string nm = "UNKNOWN";
                try
                {
                    var fld = (InputField)GetField(box, "inputfield_GameName");
                    nm = fld == null ? "NULLFIELD" : "'" + fld.text + "'";
                    if (fld != null && string.IsNullOrEmpty(fld.text))
                    {
                        fld.text = "World";
                        PortLog.Stage("MENUFIX filled default name 'World'");
                    }
                }
                catch (Exception e) { nm = "ERR " + e.GetType().Name; }
                PortLog.Stage("MENUFIX click CREATE name=" + nm);

                // New Game Box 的 m_IsActive = 0，NewGameBox 的 Awake/Start 从没跑过，
                // L58 的 network = ComponentManager<Raft_Network>.Value 恒为 null，
                // 原方法 L219 network.HostGame(...) 必然空引用。这里自己走一遍。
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
        }
    }

    static void FillName(NewGameBox box)
    {
        var fld = GetField(box, "inputfield_GameName") as InputField;
        if (fld != null && string.IsNullOrEmpty(fld.text))
        {
            fld.text = "World";
            PortLog.Stage("MENUFIX fill name 'World'");
        }
    }

    static void Diag()
    {
        var es = EventSystem.current;
        PortLog.Stage("MENUFIX diag es=" + (es == null ? "NULL" : es.name)
            + " rcs=" + UnityEngine.Object.FindObjectsOfType<GraphicRaycaster>().Length);
        var box = FindBox();
        var cbtn = GetField(box, "createGameButton") as Button;
        if (cbtn != null)
        {
            var crt = cbtn.GetComponent<RectTransform>();
            var fld0 = GetField(box, "inputfield_GameName") as InputField;
            PortLog.Stage("MENUFIX ray CREATE interact=" + cbtn.interactable
                + " activeInHier=" + cbtn.gameObject.activeInHierarchy
                + " name='" + (fld0 == null ? "NULL" : fld0.text) + "'"
                + " size=" + (crt == null ? "?" : crt.rect.width + "x" + crt.rect.height));
        }
        var btns = Resources.FindObjectsOfTypeAll<Button>();
        int shown = 0;
        foreach (var b in btns)
        {
            if (b == null || !b.gameObject.activeInHierarchy) continue;
            var rt = b.GetComponent<RectTransform>();
            if (rt == null) continue;
            var canvas = b.GetComponentInParent<Canvas>();
            Camera cam = (canvas != null && canvas.renderMode != RenderMode.ScreenSpaceOverlay) ? canvas.worldCamera : null;
            Vector2 sp = RectTransformUtility.WorldToScreenPoint(cam, rt.position);
            string top = "NO_ES";
            if (es != null)
            {
                var pd = new PointerEventData(es);
                pd.position = sp;
                var res = new List<RaycastResult>();
                es.RaycastAll(pd, res);
                top = res.Count == 0 ? "MISS" : ("'" + res[0].gameObject.name + "'/img=" + (res[0].gameObject.GetComponent<Image>() != null));
            }
            PortLog.Stage("MENUFIX ray btn='" + b.gameObject.name + "' interact=" + b.interactable
                + " size=" + rt.rect.width + "x" + rt.rect.height
                + " scr=" + (int)sp.x + "," + (int)sp.y + " top=" + top);
            if (++shown >= 12) break;
        }
    }
}
