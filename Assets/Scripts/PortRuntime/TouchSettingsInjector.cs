using System;
using UnityEngine;
using UnityEngine.UI;
using Object = UnityEngine.Object;

namespace RaftPort
{
    // 在原生“按键设置”面板（ControlsSettingsBox）内注入“自定义按键布局”按钮。
    // 按钮直接克隆面板内已有的原生 Button，因此配色、字体、边框样式与游戏原版完全一致。
    public class TouchSettingsInjector : MonoBehaviour
    {
        float _nextPoll;
        const string MarkerName = "PortTouchLayoutSettingsButton";

        void Update()
        {
            if (Time.unscaledTime < _nextPoll) return;
            _nextPoll = Time.unscaledTime + 0.5f;

            ControlsSettingsBox[] boxes = Object.FindObjectsOfType<ControlsSettingsBox>();
            foreach (var box in boxes)
            {
                if (box == null) continue;
                Transform existing = box.transform.Find(MarkerName);
                if (existing != null) continue;
                InjectButton(box);
            }
        }

        void InjectButton(ControlsSettingsBox box)
        {
            try
            {
                GameObject clone = null;
                Button[] buttons = box.GetComponentsInChildren<Button>(true);
                foreach (var b in buttons)
                {
                    if (b == null || b.gameObject.name == MarkerName) continue;
                    clone = Instantiate(b.gameObject, box.transform, false);
                    break;
                }

                Button btn;
                if (clone != null)
                {
                    clone.name = MarkerName;
                    var le = clone.GetComponent<LayoutElement>();
                    if (le != null) Destroy(le);
                    btn = clone.GetComponent<Button>();
                    // 剥离 I2 本地化组件，避免克隆按钮的文本在 Localize 事件时被覆盖回原文案
                    var locs = clone.GetComponentsInChildren<I2.Loc.Localize>(true);
                    foreach (var l in locs) if (l != null) Destroy(l);
                    btn.onClick.RemoveAllListeners();
                    btn.interactable = true;

                    // 清理克隆按钮上继承来的其他点击脚本监听（保留视觉与文本组件）
                    Text label = clone.GetComponentInChildren<Text>(true);
                    if (label != null)
                    {
                        label.text = (label.font != null && label.font.HasCharacter('\u81ea')) ? "\u81ea\u5b9a\u4e49\u6309\u952e\u5e03\u5c40" : "Custom Touch Layout";
                        label.fontSize = Mathf.Max(18, Mathf.Min(label.fontSize, 24));
                    }
                    else
                    {
                        // 原按钮用 TMP 文本时补一个传统 Text 覆盖标注
                        var tgo = new GameObject("LabelFallback", typeof(RectTransform), typeof(Text));
                        tgo.transform.SetParent(clone.transform, false);
                        var trt = tgo.GetComponent<RectTransform>();
                        trt.anchorMin = Vector2.zero; trt.anchorMax = Vector2.one; trt.sizeDelta = Vector2.zero;
                        label = tgo.GetComponent<Text>();
                        label.font = Resources.GetBuiltinResource<Font>("Arial.ttf");
                        label.text = "Touch Layout"; label.fontSize = 20; label.alignment = TextAnchor.MiddleCenter;
                        label.color = Color.white;
                    }
                }
                else
                {
                    var go = new GameObject(MarkerName, typeof(RectTransform), typeof(Image), typeof(Button));
                    go.transform.SetParent(box.transform, false);
                    var im = go.GetComponent<Image>();
                    im.color = new Color(0.2f, 0.3f, 0.36f, 0.95f);
                    btn = go.GetComponent<Button>();
                    var tgo = new GameObject("Txt", typeof(RectTransform), typeof(Text));
                    tgo.transform.SetParent(go.transform, false);
                    var trt = tgo.GetComponent<RectTransform>();
                    trt.anchorMin = Vector2.zero; trt.anchorMax = Vector2.one; trt.sizeDelta = Vector2.zero;
                    var t = tgo.GetComponent<Text>();
                    t.font = Resources.GetBuiltinResource<Font>("Arial.ttf");
                    t.text = "Touch Layout"; t.fontSize = 20; t.alignment = TextAnchor.MiddleCenter; t.color = Color.white;
                }

                // 固定挂在设置面板右下角，不放进 contentBox，不受 SetFocus 改 contentBox 高度影响
                var rt = btn.GetComponent<RectTransform>();
                rt.localScale = Vector3.one;
                rt.localRotation = Quaternion.identity;
                rt.anchorMin = new Vector2(1f, 0f);
                rt.anchorMax = new Vector2(1f, 0f);
                rt.pivot = new Vector2(1f, 0f);
                rt.sizeDelta = new Vector2(280f, 72f);
                rt.anchoredPosition = new Vector2(-24f, 24f);
                rt.SetAsLastSibling();

                btn.onClick.AddListener(OnOpenTouchLayout);
                PortLog.Info("TOUCH_SETTINGS_BTN injected into " + box.gameObject.name);
            }
            catch (Exception ex)
            {
                PortLog.Warn("TOUCH_SETTINGS_BTN inject fail: " + ex.Message);
            }
        }

        static void OnOpenTouchLayout()
        {
            if (TouchControlsOverlay.Instance != null)
                TouchControlsOverlay.Instance.EnterLayoutEditor();
        }
    }
}
