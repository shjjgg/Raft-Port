// Port: 非常严格的 UI 审计日志。
//
// 目的只有一个：把「主菜单能看到文字但点不出东西 / 按钮区一片空白」这件事
// 拆成可以离线判定的数据，而不是继续靠猜。启动 1s / 3s / 6s 各扫一次，把
// 下面这些一次性写进 raft.log：
//
//   1. Canvas 层：renderMode / sortingOrder / scaleFactor / referenceResolution /
//      pixelRect / worldCamera / planeDistance
//   2. EventSystem 层：当前 EventSystem、输入模块类型、GraphicRaycaster 数量、
//      raycastResult 实际命中的对象
//   3. Image 层：name / spriteName / color / raycastTarget / rect 世界坐标 ——
//      sprite 为 null 的 Image 在 Unity 里根本不绘制，这一列能直接看出
//      「按钮区为什么是空的」
//   4. Text 层：name / 文本前 24 字 / fontName / fontSize / rect
//   5. I2 Localization 层：LocalizationManager.Sources 数量、当前语言、
//      Localize 组件数量、前若干个 Localize 的 Term 与解析结果（这是
//      Image.sprite 的真正来源，LocalizeTarget_UnityUI_Image.DoLocalize ->
//      cmp.FindTranslatedObject<Sprite>(mainTranslation)）
//   6. 手动 raycast：从屏幕中心、中心偏左、中心偏下、左 1/4 处各打一条射线，
//      看命中的 GameObject 名字，判断「点击到底打到了谁」
using System;
using System.Collections;
using System.Collections.Generic;
using System.Reflection;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

public class PortUiAudit : MonoBehaviour
{
    static bool s_booted;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
    static void Boot()
    {
        if (s_booted) return;
        s_booted = true;
        var go = new GameObject("PortUiAudit");
        UnityEngine.Object.DontDestroyOnLoad(go);
        go.AddComponent<PortUiAudit>();
    }

    void Start() { StartCoroutine(Run()); }

    IEnumerator Run()
    {
        yield return new WaitForSeconds(1.0f);
        Dump("t1.0");
        yield return new WaitForSeconds(2.0f);
        Dump("t3.0");
        yield return new WaitForSeconds(3.0f);
        Dump("t6.0");
    }

    static string N(UnityEngine.Object o)
    {
        if (o == null) return "null";
        return o.name;
    }

    static string Rect(Component c)
    {
        var rt = c == null ? null : c.transform as RectTransform;
        if (rt == null) return "noRect";
        var wp = rt.position;
        return string.Format("size={0:F0}x{1:F0} pos={2:F0},{3:F0} anchorMin={4:F2},{5:F2} anchorMax={6:F2},{7:F2}",
            rt.rect.width, rt.rect.height, wp.x, wp.y,
            rt.anchorMin.x, rt.anchorMin.y, rt.anchorMax.x, rt.anchorMax.y);
    }

    static void Dump(string tag)
    {
        try
        {
            PortLog.Stage("UI_AUDIT " + tag + " screen=" + Screen.width + "x" + Screen.height);

            // ---- 1. Canvas
            var canvases = Resources.FindObjectsOfTypeAll<Canvas>();
            PortLog.Stage("UI_AUDIT canvases=" + canvases.Length);
            foreach (var c in canvases)
            {
                if (c == null || !c.gameObject.activeInHierarchy) continue;
                var sc = c.GetComponent<CanvasScaler>();
                string scaler = "noScaler";
                if (sc != null)
                {
                    scaler = string.Format("mode={0} scaleFactor={1:F2} refRes={2:F0}x{3:F0} match={4:F2}",
                        sc.uiScaleMode, sc.scaleFactor, sc.referenceResolution.x, sc.referenceResolution.y,
                        sc.matchWidthOrHeight);
                }
                PortLog.Stage(string.Format(
                    "UI_AUDIT canvas '{0}' root={1} renderMode={2} sortingOrder={3} scaleFactor={4:F2} pixelRect={5} cam={6} {7}",
                    N(c), c.transform.parent == null ? "(root)" : c.transform.parent.name,
                    c.renderMode, c.sortingOrder, c.scaleFactor,
                    c.pixelRect.ToString(), c.worldCamera == null ? "NULL" : N(c.worldCamera), scaler));
            }

            // ---- 2. EventSystem
            var ess = Resources.FindObjectsOfTypeAll<EventSystem>();
            PortLog.Stage("UI_AUDIT eventSystems=" + ess.Length + " current=" + N(EventSystem.current));
            foreach (var es in ess)
            {
                if (es == null) continue;
                var mods = es.GetComponents<MonoBehaviour>();
                string mt = "";
                foreach (var m in mods) if (m != null) mt += N(m) + "(" + m.GetType().Name + ") ";
                PortLog.Stage("UI_AUDIT es '" + N(es) + "' active=" + es.gameObject.activeInHierarchy
                    + " enabled=" + es.enabled + " modules=[" + mt + "]");
            }
            var rayc = Resources.FindObjectsOfTypeAll<GraphicRaycaster>();
            PortLog.Stage("UI_AUDIT graphicRaycasters=" + rayc.Length);

            // ---- 3. Image
            var images = Resources.FindObjectsOfTypeAll<Image>();
            int imgActive = 0, imgNoSprite = 0, imgRaycast = 0;
            int shown = 0;
            foreach (var img in images)
            {
                if (img == null || !img.gameObject.activeInHierarchy) continue;
                imgActive++;
                if (img.sprite == null) imgNoSprite++;
                if (img.raycastTarget) imgRaycast++;
                if (shown < 40)
                {
                    PortLog.Stage("UI_AUDIT img '" + N(img) + "' sprite="
                        + (img.sprite == null ? "NULL" : img.sprite.name)
                        + " color=" + img.color.ToString() + " raycast=" + img.raycastTarget
                        + " parent=" + (img.transform.parent == null ? "-" : img.transform.parent.name)
                        + " " + Rect(img));
                    shown++;
                }
            }
            PortLog.Stage("UI_AUDIT images total=" + images.Length + " activeInHierarchy=" + imgActive
                + " spriteNull=" + imgNoSprite + " raycastOn=" + imgRaycast);

            // ---- 4. Text
            var texts = Resources.FindObjectsOfTypeAll<Text>();
            int txtActive = 0, txtNoFont = 0;
            shown = 0;
            foreach (var t in texts)
            {
                if (t == null || !t.gameObject.activeInHierarchy) continue;
                txtActive++;
                if (t.font == null) txtNoFont++;
                if (shown < 30)
                {
                    string body = t.text == null ? "" : t.text.Replace("\n", " ");
                    if (body.Length > 24) body = body.Substring(0, 24);
                    PortLog.Stage("UI_AUDIT txt '" + N(t) + "' font="
                        + (t.font == null ? "NULL" : t.font.name) + " size=" + t.fontSize
                        + " color=" + t.color.ToString() + " raycast=" + t.raycastTarget
                        + " text='" + body + "' " + Rect(t));
                    shown++;
                }
            }
            PortLog.Stage("UI_AUDIT texts total=" + texts.Length + " activeInHierarchy=" + txtActive
                + " fontNull=" + txtNoFont);

            // ---- 5. Button
            var buttons = Resources.FindObjectsOfTypeAll<Button>();
            int btnActive = 0, btnInteract = 0;
            shown = 0;
            foreach (var b in buttons)
            {
                if (b == null || !b.gameObject.activeInHierarchy) continue;
                btnActive++;
                if (b.interactable) btnInteract++;
                if (shown < 30)
                {
                    var g = b.targetGraphic;
                    PortLog.Stage("UI_AUDIT btn '" + N(b) + "' interactable=" + b.interactable
                        + " targetGraphic=" + (g == null ? "NULL" : N(g) + "(" + g.GetType().Name + ")")
                        + " listeners=" + CountPersistent(b)
                        + " parent=" + (b.transform.parent == null ? "-" : b.transform.parent.name)
                        + " " + Rect(b));
                    shown++;
                }
            }
            PortLog.Stage("UI_AUDIT buttons total=" + buttons.Length + " activeInHierarchy=" + btnActive
                + " interactable=" + btnInteract);

            // ---- 6. I2 Localization
            DumpI2();

            // ---- 7. 手动 raycast
            var esCur = EventSystem.current;
            var gr = esCur == null ? null : esCur.GetComponent<GraphicRaycaster>();
            if (esCur != null && gr != null)
            {
                var pts = new[] {
                    new Vector2(Screen.width * 0.5f, Screen.height * 0.5f),
                    new Vector2(Screen.width * 0.35f, Screen.height * 0.45f),
                    new Vector2(Screen.width * 0.5f, Screen.height * 0.25f),
                    new Vector2(Screen.width * 0.25f, Screen.height * 0.5f),
                };
                foreach (var p in pts)
                {
                    var ped = new PointerEventData(esCur) { position = p };
                    var res = new List<RaycastResult>();
                    gr.Raycast(ped, res);
                    string hit = res.Count == 0 ? "(none)" : "";
                    if (res.Count > 0)
                    {
                        for (int i = 0; i < res.Count && i < 4; i++)
                            hit += N(res[i].gameObject) + "@" + res[i].gameObject.layer + " ";
                    }
                    PortLog.Stage(string.Format("UI_AUDIT ray ({0:F0},{1:F0}) hits={2} -> {3}",
                        p.x, p.y, res.Count, hit));
                }
            }
            else
            {
                PortLog.Stage("UI_AUDIT ray skipped es=" + N(esCur) + " raycaster=" + N(gr));
            }
        }
        catch (Exception e)
        {
            PortLog.Stage("UI_AUDIT err " + e.GetType().Name + ": " + e.Message);
        }
    }

    static int CountPersistent(Button b)
    {
        try
        {
            var ev = b.onClick;
            var fi = typeof(UnityEngine.Events.UnityEvent).GetField("m_PersistentCalls",
                BindingFlags.Instance | BindingFlags.NonPublic);
            var pc = fi == null ? null : fi.GetValue(ev);
            if (pc == null) return -1;
            var ci = pc.GetType().GetField("m_Calls", BindingFlags.Instance | BindingFlags.NonPublic);
            var calls = ci == null ? null : ci.GetValue(pc) as IList;
            if (calls == null) return -1;
            return calls.Count;
        }
        catch (Exception) { return -1; }
    }

    static void DumpI2()
    {
        try
        {
            var asm = typeof(object).Assembly;
            var mgrType = Type.GetType("I2.Loc.LocalizationManager, Assembly-CSharp");
            if (mgrType == null)
            {
                PortLog.Stage("UI_AUDIT I2 LocalizationManager type NOT FOUND");
                return;
            }
            var sources = mgrType.GetField("Sources", BindingFlags.Public | BindingFlags.Static);
            var obj = sources == null ? null : sources.GetValue(null) as IList;
            PortLog.Stage("UI_AUDIT I2 Sources=" + (obj == null ? "NULL" : obj.Count.ToString()));
            var cur = mgrType.GetField("CurrentLanguage", BindingFlags.Public | BindingFlags.Static);
            PortLog.Stage("UI_AUDIT I2 CurrentLanguage=" + (cur == null ? "?" : (cur.GetValue(null) ?? "null").ToString()));
            if (obj != null)
            {
                foreach (var s in obj)
                {
                    if (s == null) continue;
                    var f = s.GetType().GetField("mTerms", BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
                    var terms = f == null ? null : f.GetValue(s) as IList;
                    PortLog.Stage("UI_AUDIT I2 source '" + N((UnityEngine.Object)s) + "' mTerms="
                        + (terms == null ? "NULL" : terms.Count.ToString()));
                    break;
                }
            }

            var locType = Type.GetType("I2.Loc.Localize, Assembly-CSharp");
            if (locType == null)
            {
                PortLog.Stage("UI_AUDIT I2 Localize type NOT FOUND");
                return;
            }
            var comps = Resources.FindObjectsOfTypeAll(locType);
            PortLog.Stage("UI_AUDIT I2 Localize components=" + comps.Length);
            int shown = 0, nullTerm = 0;
            var termField = locType.GetField("Term", BindingFlags.Public | BindingFlags.Instance);
            foreach (var c in comps)
            {
                if (c == null) continue;
                var mb = c as MonoBehaviour;
                if (mb == null || !mb.gameObject.activeInHierarchy) continue;
                string term = termField == null ? "?" : (termField.GetValue(c) ?? "null").ToString();
                if (string.IsNullOrEmpty(term) || term == "null") nullTerm++;
                if (shown < 25)
                {
                    var img = mb.GetComponent<Image>();
                    PortLog.Stage("UI_AUDIT I2 loc '" + N(mb) + "' term='" + term + "' imgSprite="
                        + (img == null ? "-" : (img.sprite == null ? "NULL" : img.sprite.name))
                        + " " + Rect(mb));
                    shown++;
                }
            }
            PortLog.Stage("UI_AUDIT I2 Localize emptyTerm=" + nullTerm);
        }
        catch (Exception e)
        {
            PortLog.Stage("UI_AUDIT I2 err " + e.GetType().Name + ": " + e.Message);
        }
    }
}
