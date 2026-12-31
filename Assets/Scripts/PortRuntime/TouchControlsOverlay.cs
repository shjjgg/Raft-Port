using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.LowLevel;
using UnityEngine.UI;
using Object = UnityEngine.Object;
using TouchPhase = UnityEngine.TouchPhase;

namespace RaftPort
{
    /// <summary>
    /// Raft 风格全功能触屏 UI（海木暖色系 · 矢量线稿图标 · 圆角面板 · 菜单自动避让）。
    /// UI 纯显示（raycastTarget=false），由 Input.touches 直接做多点触控命中与 fingerId 跟踪。
    /// </summary>
    [DefaultExecutionOrder(10000)]
    public class TouchControlsOverlay : MonoBehaviour
    {
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Bootstrap()
        {
            try
            {
                if (Application.platform != RuntimePlatform.Android) return;
                var go = new GameObject("RaftTouchOverlay");
                DontDestroyOnLoad(go);
                go.AddComponent<TouchControlsOverlay>();
            }
            catch (Exception e) { Debug.LogError("[TouchOverlay] bootstrap fail: " + e); }
        }

        class Btn
        {
            public string label;          // 非空则显示文字；为空则显示线稿图标
            public string iconKey;        // 线稿图标键
            public string id;             // MyInput identifier
            public KeyCode keyCode = KeyCode.None;
            public string inputAction;    // 自动反查 InputAction 键盘绑定
            public int special;           // 0 普通, 1 左键鼠标, 2 右键鼠标, 3 暂停, 4 折叠开关, 5 疾跑开关, 6 下蹲/下潜, 7 快捷栏格, 8 换视角
            public int hotbarIndex = -1;  // special==7 时对应 Hotbar0..7
            public RectTransform rt;
            public Image bgFill;
            public Image iconImg;
            public Text text;
            public CanvasGroup group;
            public int fingerId = -1;
            public bool isToggle;
            public bool toggledOn;
            public bool pinned;           // 菜单打开时仍显示（暂停/收起按钮）
            public Vector2 basePos;
            public Vector2 curPos;        // 用于安全区偏移平滑跟随
            public bool isRoundedRect = true;
            public float scaleMul = 1f;
            public float userAlpha = 1f;
            public string saveKey;
            public Vector2 defaultSize;
        }

        Canvas _canvas;
        RectTransform _canvasRt;
        Font _font;
        Sprite _circleSprite, _ringSprite, _roundRectSprite;
        readonly Dictionary<string, Sprite> _icons = new Dictionary<string, Sprite>();

        readonly List<Btn> _allBtns = new List<Btn>();
        Btn _menuBtn, _hideBtn, _chatBtn;
        bool _menuRmbArmed;
        Btn _menuRmbBtn;

        RectTransform _joyAnchor, _joyBase, _joyKnob;
        Image _joyBaseFill, _joyKnobImg;
        CanvasGroup _joyBaseGroup, _joyKnobGroup;
        int _joyFinger = -1;
        Vector2 _joyAxis;
        Vector2 _joyScreenCenter;
        bool _joyFloating;

        int _lookFinger = -1;
        Vector2 _lookLastPos;
        int _hotbarFinger = -1;
        readonly HashSet<int> _uiTapFingers = new HashSet<int>();
        Hotbar _cachedHotbar;
        float _nextHotbarFind;
        readonly List<KeyValuePair<int, Rect>> _hotbarRects = new List<KeyValuePair<int, Rect>>();
        Btn _hotbarCurrent;

        Keyboard _vKeyboard;
        Mouse _vMouse;
        readonly HashSet<Key> _vKeys = new HashSet<Key>();
        Key[] _lastSentKeys = new Key[0];
        bool _lastMouseLeft, _lastMouseRight;
        bool _mouseLeftHeld, _mouseRightHeld;
        readonly Dictionary<string, Key> _actionKeyCache = new Dictionary<string, Key>();

        public static TouchControlsOverlay Instance { get; private set; }
        public bool IsEditingLayout { get { return _editMode; } }

        bool _editMode;
        UnityEngine.EventSystems.EventSystem _savedEventSystem;
        GameObject _editorRoot;
        RectTransform _selFrame;
        int _editDragFinger = -1;
        Btn _editDragBtn;
        bool _editDragJoy;
        Vector2 _editLastPos;
        Btn _selectedBtn;

        [Serializable]
        public class LayoutItem { public string key; public float x, y, scale, alpha; }
        [Serializable]
        public class LayoutFile { public LayoutItem[] items; public float joyX, joyY; }

        // 视觉配色：Raft 深海蓝黑 + 象牙白 + 暖沙金
        static readonly Color ColPanel = new Color(0.078f, 0.129f, 0.157f, 0.60f);
        static readonly Color ColRim = new Color(0.93f, 0.90f, 0.82f, 0.36f);
        static readonly Color ColIvory = new Color(0.96f, 0.94f, 0.88f, 0.94f);
        static readonly Color ColGold = new Color(0.88f, 0.78f, 0.55f, 0.88f);
        static readonly Color ColDarkIcon = new Color(0.10f, 0.14f, 0.17f, 0.96f);

        void Awake()
        {
            try
            {
                BuildAssets();
                Instance = this;
                BuildCanvas();
                BuildLayout();
                LoadSavedLayout();
                BuildEditorUI();
                gameObject.AddComponent<TouchSettingsInjector>();
                TouchInputState.MoveAxis = Vector2.zero;
                try { _vKeyboard = InputSystem.AddDevice<Keyboard>("TouchVirtualKeyboard"); } catch { }
                try { _vMouse = InputSystem.AddDevice<Mouse>("TouchVirtualMouse"); } catch { }
                PortLog.Info("TOUCH_OVERLAY_V2 init ok buttons=" + _allBtns.Count);
            }
            catch (Exception e)
            {
                Debug.LogError("[TouchOverlay] Awake error: " + e);
            }
        }

        #region Procedural Sprites & Vector Icons

        void BuildAssets()
        {
            try { _font = Resources.GetBuiltinResource<Font>("Arial.ttf"); } catch { }
            if (_font == null)
            {
                foreach (var tx in Resources.FindObjectsOfTypeAll<Text>())
                {
                    if (tx != null && tx.font != null) { _font = tx.font; break; }
                }
            }
            _circleSprite = MakeCircleSprite(false);
            _ringSprite = MakeCircleSprite(true);
            _roundRectSprite = MakeRoundRectSprite();

            _icons["crosshair"] = MakeIcon("crosshair");
            _icons["jump"] = MakeIcon("jump");
            _icons["crouch"] = MakeIcon("crouch");
            _icons["view"] = MakeIcon("view");
            _icons["rotate"] = MakeIcon("rotate");
            _icons["bag"] = MakeIcon("bag");
            _icons["drop"] = MakeIcon("drop");
            _icons["run"] = MakeIcon("run");
            _icons["pause"] = MakeIcon("pause");
            _icons["chat"] = MakeIcon("chat");
            _icons["rbtn"] = MakeIcon("rbtn");
            _icons["sliders"] = MakeIcon("sliders");
            _icons["book"] = MakeIcon("book");
            _icons["del"] = MakeIcon("del");
            _icons["mirror"] = MakeIcon("mirror");
            _icons["pick"] = MakeIcon("pick");
        }

        Sprite MakeCircleSprite(bool ring)
        {
            const int S = 96;
            var tex = new Texture2D(S, S, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
            var px = new Color[S * S];
            Vector2 c = new Vector2(S * 0.5f - 0.5f, S * 0.5f - 0.5f);
            float r = S * 0.5f - 1.5f;
            for (int y = 0; y < S; y++)
                for (int x = 0; x < S; x++)
                {
                    float d = Vector2.Distance(new Vector2(x, y), c);
                    float outer = Mathf.Clamp01(r - d + 0.6f);
                    float a = ring ? outer * Mathf.Clamp01(d - (r - 3.2f) + 0.6f) : outer;
                    px[y * S + x] = new Color(1, 1, 1, a);
                }
            tex.SetPixels(px); tex.Apply();
            return Sprite.Create(tex, new Rect(0, 0, S, S), new Vector2(0.5f, 0.5f));
        }

        Sprite MakeRoundRectSprite()
        {
            const int S = 64;
            float rad = 20f;
            var tex = new Texture2D(S, S, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
            var px = new Color[S * S];
            for (int y = 0; y < S; y++)
                for (int x = 0; x < S; x++)
                {
                    float qx = Mathf.Abs(x + 0.5f - S * 0.5f) - (S * 0.5f - rad);
                    float qy = Mathf.Abs(y + 0.5f - S * 0.5f) - (S * 0.5f - rad);
                    float dist = Vector2.Max(new Vector2(qx, qy), Vector2.zero).magnitude + Mathf.Min(Mathf.Max(qx, qy), 0f) - rad;
                    float a = Mathf.Clamp01(0.5f - dist);
                    px[y * S + x] = new Color(1, 1, 1, a);
                }
            tex.SetPixels(px); tex.Apply();
            return Sprite.Create(tex, new Rect(0, 0, S, S), new Vector2(0.5f, 0.5f), 100f, 0, SpriteMeshType.FullRect, new Vector4(22, 22, 22, 22));
        }

        static float SegDist(Vector2 p, Vector2 a, Vector2 b)
        {
            Vector2 pa = p - a, ba = b - a;
            float h = Mathf.Clamp01(Vector2.Dot(pa, ba) / Mathf.Max(0.0001f, Vector2.Dot(ba, ba)));
            return (pa - ba * h).magnitude;
        }

        static void DrawSeg(Color[] px, int size, Vector2 a, Vector2 b, float halfThick)
        {
            int x0 = Mathf.Max(0, Mathf.FloorToInt(Mathf.Min(a.x, b.x) - halfThick - 3));
            int x1 = Mathf.Min(size - 1, Mathf.CeilToInt(Mathf.Max(a.x, b.x) + halfThick + 3));
            int y0 = Mathf.Max(0, Mathf.FloorToInt(Mathf.Min(a.y, b.y) - halfThick - 3));
            int y1 = Mathf.Min(size - 1, Mathf.CeilToInt(Mathf.Max(a.y, b.y) + halfThick + 3));
            for (int y = y0; y <= y1; y++)
                for (int x = x0; x <= x1; x++)
                {
                    float d = SegDist(new Vector2(x + 0.5f, y + 0.5f), a, b);
                    float cov = Mathf.Clamp01(halfThick + 0.6f - d);
                    int i = y * size + x;
                    float na = Mathf.Max(px[i].a, cov);
                    px[i] = new Color(1, 1, 1, na);
                }
        }

        static void DrawArc(Color[] px, int size, Vector2 center, float radius, float degStart, float degEnd, float halfThick)
        {
            int steps = Mathf.Max(8, Mathf.CeilToInt(Mathf.Abs(degEnd - degStart) / 3f));
            Vector2 prev = center + new Vector2(Mathf.Cos(degStart * Mathf.Deg2Rad), Mathf.Sin(degStart * Mathf.Deg2Rad)) * radius;
            for (int i = 1; i <= steps; i++)
            {
                float ang = Mathf.Lerp(degStart, degEnd, (float)i / steps) * Mathf.Deg2Rad;
                Vector2 cur = center + new Vector2(Mathf.Cos(ang), Mathf.Sin(ang)) * radius;
                DrawSeg(px, size, prev, cur, halfThick);
                prev = cur;
            }
        }

        Sprite MakeIcon(string kind)
        {
            const int S = 128;
            var px = new Color[S * S];
            float ht = 3.6f; // 圆头线段半粗
            Vector2 c = new Vector2(64, 64);

            switch (kind)
            {
                case "crosshair":
                    DrawArc(px, S, c, 34, 0, 360, 2.8f);
                    DrawSeg(px, S, new Vector2(64, 94), new Vector2(64, 110), 2.8f);
                    DrawSeg(px, S, new Vector2(64, 34), new Vector2(64, 18), 2.8f);
                    DrawSeg(px, S, new Vector2(34, 64), new Vector2(18, 64), 2.8f);
                    DrawSeg(px, S, new Vector2(94, 64), new Vector2(110, 64), 2.8f);
                    DrawArc(px, S, c, 4.5f, 0, 360, 3.6f);
                    break;
                case "jump":
                    DrawSeg(px, S, new Vector2(64, 24), new Vector2(64, 100), ht + 0.4f);
                    DrawSeg(px, S, new Vector2(64, 100), new Vector2(38, 74), ht + 0.4f);
                    DrawSeg(px, S, new Vector2(64, 100), new Vector2(90, 74), ht + 0.4f);
                    break;
                case "crouch":
                    DrawSeg(px, S, new Vector2(64, 98), new Vector2(64, 40), ht + 0.4f);
                    DrawSeg(px, S, new Vector2(64, 40), new Vector2(40, 64), ht + 0.4f);
                    DrawSeg(px, S, new Vector2(64, 40), new Vector2(88, 64), ht + 0.4f);
                    DrawSeg(px, S, new Vector2(30, 24), new Vector2(98, 24), ht);
                    break;
                case "view":
                    // 四角取景框 + 中心圆
                    float l = 22, m = 28, M = 100;
                    DrawSeg(px, S, new Vector2(m, M), new Vector2(m + l, M), ht);
                    DrawSeg(px, S, new Vector2(m, M), new Vector2(m, M - l), ht);
                    DrawSeg(px, S, new Vector2(M, M), new Vector2(M - l, M), ht);
                    DrawSeg(px, S, new Vector2(M, M), new Vector2(M, M - l), ht);
                    DrawSeg(px, S, new Vector2(m, m), new Vector2(m + l, m), ht);
                    DrawSeg(px, S, new Vector2(m, m), new Vector2(m, m + l), ht);
                    DrawSeg(px, S, new Vector2(M, m), new Vector2(M - l, m), ht);
                    DrawSeg(px, S, new Vector2(M, m), new Vector2(M, m + l), ht);
                    DrawArc(px, S, c, 13, 0, 360, 3f);
                    break;
                case "rotate":
                    DrawArc(px, S, c, 34, -35, 225, 3.4f);
                    float endAng = 225 * Mathf.Deg2Rad;
                    Vector2 tip = c + new Vector2(Mathf.Cos(endAng), Mathf.Sin(endAng)) * 34;
                    Vector2 dir = new Vector2(-Mathf.Sin(endAng), Mathf.Cos(endAng));
                    Vector2 nrm = new Vector2(Mathf.Cos(endAng), Mathf.Sin(endAng));
                    DrawSeg(px, S, tip, tip - dir * 18 + nrm * 12, 3.2f);
                    DrawSeg(px, S, tip, tip - dir * 6 - nrm * 18, 3.2f);
                    break;
                case "bag":
                    // 圆角几何背包：包身 + 提手 + 前袋横线
                    DrawSeg(px, S, new Vector2(36, 30), new Vector2(36, 86), 3.2f);
                    DrawSeg(px, S, new Vector2(92, 30), new Vector2(92, 86), 3.2f);
                    DrawSeg(px, S, new Vector2(36, 30), new Vector2(92, 30), 3.2f);
                    DrawSeg(px, S, new Vector2(36, 86), new Vector2(92, 86), 3.2f);
                    DrawSeg(px, S, new Vector2(48, 86), new Vector2(48, 100), 3f);
                    DrawSeg(px, S, new Vector2(80, 86), new Vector2(80, 100), 3f);
                    DrawSeg(px, S, new Vector2(48, 100), new Vector2(80, 100), 3f);
                    DrawSeg(px, S, new Vector2(48, 56), new Vector2(80, 56), 2.8f);
                    DrawSeg(px, S, new Vector2(48, 44), new Vector2(48, 56), 2.6f);
                    DrawSeg(px, S, new Vector2(80, 44), new Vector2(80, 56), 2.6f);
                    DrawSeg(px, S, new Vector2(48, 44), new Vector2(80, 44), 2.6f);
                    break;
                case "drop":
                    DrawSeg(px, S, new Vector2(42, 98), new Vector2(84, 52), 4f);
                    DrawSeg(px, S, new Vector2(84, 52), new Vector2(56, 54), 4f);
                    DrawSeg(px, S, new Vector2(84, 52), new Vector2(82, 80), 4f);
                    DrawSeg(px, S, new Vector2(30, 28), new Vector2(72, 28), 3.2f);
                    break;
                case "run":
                    DrawSeg(px, S, new Vector2(28, 38), new Vector2(52, 64), 4f);
                    DrawSeg(px, S, new Vector2(52, 64), new Vector2(28, 90), 4f);
                    DrawSeg(px, S, new Vector2(64, 38), new Vector2(88, 64), 4f);
                    DrawSeg(px, S, new Vector2(88, 64), new Vector2(64, 90), 4f);
                    break;
                case "pause":
                    DrawSeg(px, S, new Vector2(48, 30), new Vector2(48, 98), 6.2f);
                    DrawSeg(px, S, new Vector2(80, 30), new Vector2(80, 98), 6.2f);
                    break;
                case "chat":
                    DrawSeg(px, S, new Vector2(28, 44), new Vector2(100, 44), 2.8f);
                    DrawSeg(px, S, new Vector2(28, 96), new Vector2(100, 96), 2.8f);
                    DrawSeg(px, S, new Vector2(28, 44), new Vector2(28, 96), 2.8f);
                    DrawSeg(px, S, new Vector2(100, 44), new Vector2(100, 96), 2.8f);
                    DrawSeg(px, S, new Vector2(44, 44), new Vector2(36, 26), 3f);
                    DrawSeg(px, S, new Vector2(36, 26), new Vector2(62, 44), 3f);
                    DrawSeg(px, S, new Vector2(44, 78), new Vector2(84, 78), 2.6f);
                    DrawSeg(px, S, new Vector2(44, 62), new Vector2(70, 62), 2.6f);
                    break;
                case "sliders":
                    DrawSeg(px, S, new Vector2(28, 88), new Vector2(100, 88), 2.8f);
                    DrawSeg(px, S, new Vector2(28, 64), new Vector2(100, 64), 2.8f);
                    DrawSeg(px, S, new Vector2(28, 40), new Vector2(100, 40), 2.8f);
                    DrawSeg(px, S, new Vector2(74, 88), new Vector2(74, 88), 7f);
                    DrawSeg(px, S, new Vector2(44, 64), new Vector2(44, 64), 7f);
                    DrawSeg(px, S, new Vector2(80, 40), new Vector2(80, 40), 7f);
                    break;
                case "rbtn":
                    DrawArc(px, S, c, 26, 0, 360, 3.6f);
                    DrawArc(px, S, c, 4f, 0, 360, 4f);
                    break;
                case "book":
                    DrawSeg(px, S, new Vector2(64, 92), new Vector2(34, 84), 3.2f);
                    DrawSeg(px, S, new Vector2(34, 84), new Vector2(34, 38), 3.2f);
                    DrawSeg(px, S, new Vector2(34, 38), new Vector2(64, 46), 3.2f);
                    DrawSeg(px, S, new Vector2(64, 46), new Vector2(94, 38), 3.2f);
                    DrawSeg(px, S, new Vector2(94, 38), new Vector2(94, 84), 3.2f);
                    DrawSeg(px, S, new Vector2(94, 84), new Vector2(64, 92), 3.2f);
                    DrawSeg(px, S, new Vector2(64, 92), new Vector2(64, 46), 3f);
                    break;
                case "del":
                    DrawArc(px, S, c, 35, 0, 360, 3.2f);
                    DrawSeg(px, S, new Vector2(48, 48), new Vector2(80, 80), 3.8f);
                    DrawSeg(px, S, new Vector2(80, 48), new Vector2(48, 80), 3.8f);
                    break;
                case "mirror":
                    DrawSeg(px, S, new Vector2(64, 28), new Vector2(64, 100), 2.6f);
                    DrawSeg(px, S, new Vector2(26, 42), new Vector2(48, 42), 3.2f);
                    DrawSeg(px, S, new Vector2(26, 42), new Vector2(26, 86), 3.2f);
                    DrawSeg(px, S, new Vector2(26, 86), new Vector2(48, 64), 3.2f);
                    DrawSeg(px, S, new Vector2(48, 64), new Vector2(48, 42), 3.2f);
                    DrawSeg(px, S, new Vector2(102, 42), new Vector2(80, 42), 3.2f);
                    DrawSeg(px, S, new Vector2(102, 42), new Vector2(102, 86), 3.2f);
                    DrawSeg(px, S, new Vector2(102, 86), new Vector2(80, 64), 3.2f);
                    DrawSeg(px, S, new Vector2(80, 64), new Vector2(80, 42), 3.2f);
                    break;
                case "pick":
                    DrawSeg(px, S, new Vector2(42, 34), new Vector2(82, 34), 3.4f);
                    DrawSeg(px, S, new Vector2(82, 34), new Vector2(82, 74), 3.4f);
                    DrawSeg(px, S, new Vector2(82, 74), new Vector2(42, 74), 3.4f);
                    DrawSeg(px, S, new Vector2(42, 74), new Vector2(42, 34), 3.4f);
                    DrawSeg(px, S, new Vector2(54, 92), new Vector2(72, 102), 4.2f);
                    DrawSeg(px, S, new Vector2(62, 74), new Vector2(62, 90), 3f);
                    break;
            }

            var tex = new Texture2D(S, S, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
            tex.SetPixels(px); tex.Apply();
            return Sprite.Create(tex, new Rect(0, 0, S, S), new Vector2(0.5f, 0.5f));
        }

        #endregion

        void BuildCanvas()
        {
            var go = new GameObject("TouchCanvas");
            go.transform.SetParent(transform, false);
            _canvas = go.AddComponent<Canvas>();
            _canvas.renderMode = RenderMode.ScreenSpaceOverlay;
            _canvas.sortingOrder = 31000;
            var scaler = go.AddComponent<CanvasScaler>();
            scaler.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
            scaler.referenceResolution = new Vector2(1920, 1080);
            scaler.screenMatchMode = CanvasScaler.ScreenMatchMode.MatchWidthOrHeight;
            scaler.matchWidthOrHeight = 0.5f;
            _canvasRt = go.GetComponent<RectTransform>();
        }

        Image MakeImgObj(string name, Transform parent, Vector2 pos, Vector2 size, Sprite sprite, Color col, bool sliced = false)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Image));
            var rt = go.GetComponent<RectTransform>();
            rt.SetParent(parent, false);
            rt.anchorMin = rt.anchorMax = new Vector2(0, 0);
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.anchoredPosition = pos;
            rt.sizeDelta = size;
            var img = go.GetComponent<Image>();
            img.sprite = sprite;
            if (sliced && sprite == _roundRectSprite) img.type = Image.Type.Sliced;
            img.color = col;
            img.raycastTarget = false;
            return img;
        }

        Btn MakeBtn(string label, string iconKey, Vector2 pos, Vector2 size, string id = null, int special = 0,
            string inputAction = null, bool collapsible = true, KeyCode keyCode = KeyCode.None, bool toggle = false, bool rounded = false)
        {
            Sprite bgSprite = rounded ? _roundRectSprite : _circleSprite;
            var rimImg = MakeImgObj("BtnRim_" + (label ?? iconKey), _canvasRt, pos, size, bgSprite, ColRim, rounded);
            var bgImg = MakeImgObj("Bg", rimImg.transform, Vector2.zero, size - new Vector2(3.2f, 3.2f), bgSprite, ColPanel, rounded);
            var rt = rimImg.rectTransform;
            var cg = rimImg.gameObject.AddComponent<CanvasGroup>();
            cg.blocksRaycasts = false; cg.interactable = false;

            Image iconImg = null;
            Text txt = null;
            if (!string.IsNullOrEmpty(iconKey))
            {
                iconImg = MakeImgObj("Icon", rt, Vector2.zero, size * 0.58f, _icons[iconKey], ColIvory);
            }
            else if (!string.IsNullOrEmpty(label))
            {
                var go = new GameObject("Txt", typeof(RectTransform), typeof(Text));
                var trt = go.GetComponent<RectTransform>();
                trt.SetParent(rt, false);
                trt.anchorMin = trt.anchorMax = new Vector2(0.5f, 0.5f);
                trt.pivot = new Vector2(0.5f, 0.5f);
                trt.anchoredPosition = Vector2.zero;
                trt.sizeDelta = size;
                txt = go.GetComponent<Text>();
                txt.font = _font;
                txt.text = label;
                txt.fontSize = label.Length >= 4 ? Mathf.RoundToInt(Mathf.Min(size.x, size.y) * 0.24f) : Mathf.RoundToInt(Mathf.Min(size.x, size.y) * 0.34f);
                txt.fontStyle = FontStyle.Bold;
                txt.alignment = TextAnchor.MiddleCenter;
                txt.color = ColIvory;
                txt.raycastTarget = false;
                txt.horizontalOverflow = HorizontalWrapMode.Overflow;
                txt.verticalOverflow = VerticalWrapMode.Overflow;
            }

            var b = new Btn
            {
                label = label, iconKey = iconKey, id = id, special = special, inputAction = inputAction,
                keyCode = keyCode, rt = rt, bgFill = bgImg, iconImg = iconImg, text = txt, group = cg,
                isToggle = toggle, isRoundedRect = rounded, pinned = !collapsible, basePos = pos, curPos = pos
            };
            if (special == 7 && id != null && id.StartsWith("Hotbar") && int.TryParse(id.Substring(6), out int hi)) b.hotbarIndex = hi;
            b.saveKey = "b" + _allBtns.Count;
            b.defaultSize = size;

            _allBtns.Add(b);
            return b;
        }

        void BuildLayout()
        {
            // 左下摇杆锚点与视觉（外圈 248，细描边；摇杆球 96）
            var anc = new GameObject("JoyAnchor", typeof(RectTransform)).GetComponent<RectTransform>();
            anc.SetParent(_canvasRt, false);
            anc.anchorMin = anc.anchorMax = new Vector2(0, 0);
            anc.anchoredPosition = new Vector2(210, 210);
            _joyAnchor = anc;

            _joyBase = MakeImgObj("JoyBase", _canvasRt, new Vector2(210, 210), new Vector2(248, 248), _circleSprite, ColPanel).rectTransform;
            _joyBaseGroup = _joyBase.gameObject.AddComponent<CanvasGroup>(); _joyBaseGroup.blocksRaycasts = false;
            _joyBaseFill = _joyBase.GetComponent<Image>();
            MakeImgObj("JoyOuterRing", _joyBase, Vector2.zero, new Vector2(248, 248), _ringSprite, ColRim);
            MakeImgObj("JoyInnerRing", _joyBase, Vector2.zero, new Vector2(132, 132), _ringSprite, new Color(0.93f, 0.90f, 0.82f, 0.18f));
            _joyKnob = MakeImgObj("JoyKnob", _canvasRt, new Vector2(210, 210), new Vector2(96, 96), _circleSprite, new Color(0.94f, 0.91f, 0.84f, 0.62f)).rectTransform;
            _joyKnobGroup = _joyKnob.gameObject.AddComponent<CanvasGroup>(); _joyKnobGroup.blocksRaycasts = false;
            _joyKnobImg = _joyKnob.GetComponent<Image>();

            // 右下主操作区（准星主用最大；E 交互圆徽；跳跃箭头；副用 RMB 小圆钮）
            MakeBtn(null, "crosshair", new Vector2(1770, 200), new Vector2(162, 162), null, 1);
            MakeBtn("E", null, new Vector2(1765, 408), new Vector2(118, 118), "Interact", 0, "Interact");
            MakeBtn(null, "jump", new Vector2(1558, 180), new Vector2(138, 138), "Jump", 0, "Jump");
            MakeBtn(null, "rbtn", new Vector2(1565, 345), new Vector2(104, 104), "RMB", 2);

            // 右中工具条：整齐一排 6 个圆角小方钮（下蹲/下潜、换视角、建造旋转、背包、丢弃、疾跑开关）
            float tx = 1060f, ty = 612f, gap = 102f;
            MakeBtn(null, "crouch", new Vector2(tx + 0 * gap, ty), new Vector2(90, 90), "Crouch", 6, "Crouch", true, KeyCode.None, false, true);
            MakeBtn(null, "view", new Vector2(tx + 1 * gap, ty), new Vector2(90, 90), "Thirdperson", 8, null, true, KeyCode.None, false, true);
            MakeBtn(null, "rotate", new Vector2(tx + 2 * gap, ty), new Vector2(90, 90), "Rotate", 0, "Rotate", true, KeyCode.None, false, true);
            MakeBtn(null, "bag", new Vector2(tx + 3 * gap, ty), new Vector2(90, 90), "Inventory", 0, "Inventory", true, KeyCode.None, false, true);
            MakeBtn(null, "drop", new Vector2(tx + 4 * gap, ty), new Vector2(90, 90), "Drop", 0, null, true, KeyCode.None, false, true);
            MakeBtn(null, "run", new Vector2(tx + 5 * gap, ty), new Vector2(90, 90), "AutoRun", 5, null, true, KeyCode.None, true, true);

            // 快捷栏直接复用游戏原版 10 格 Hotbar：手指直接点原版物品槽切格，不再自绘遮挡

            // 常驻顶角按钮：左上收起、右上聊天气泡、右上暂停双竖条
            _hideBtn = MakeBtn("HIDE", null, new Vector2(98, 1022), new Vector2(116, 58), null, 4, null, false, KeyCode.None, false, true);
            MakeBtn(null, "sliders", new Vector2(200, 1022), new Vector2(58, 58), null, 9, null, false, KeyCode.None, false, false);
            _chatBtn = MakeBtn(null, "chat", new Vector2(1630, 1020), new Vector2(66, 66), "Chat", 0, null, false);
            _menuBtn = MakeBtn(null, "pause", new Vector2(1838, 1022), new Vector2(76, 76), null, 3, null, false, KeyCode.None, false, true);
            // 新增实用准确按钮（追加在末尾，保持原有 b0..b13 布局存档索引不变）
            Vector2 szNew = new Vector2(90, 90);
            MakeBtn(null, "book", new Vector2(1111, 712), szNew, "NoteBookToggle", 0, null, true, KeyCode.None, false, true);
            MakeBtn(null, "del", new Vector2(1213, 712), szNew, "Remove", 0, null, true, KeyCode.None, false, true);
            MakeBtn(null, "mirror", new Vector2(1315, 712), szNew, "Mirror", 0, null, true, KeyCode.None, false, true);
            MakeBtn(null, "pick", new Vector2(1417, 712), szNew, null, 11, null, true, KeyCode.None, false, true);
            MakeBtn("1S", null, new Vector2(1519, 712), szNew, "PaintOneSide", 0, null, true, KeyCode.None, false, true);
            MakeBtn("ESC", null, new Vector2(1745, 1022), new Vector2(66, 66), null, 10, null, false, KeyCode.None, false, true);
            _menuRmbBtn = MakeBtn("R2", null, new Vector2(285, 1022), new Vector2(62, 62), null, 12, null, false, KeyCode.None, false, true);
        }

        bool IsMenuOpen()
        {
            try { return CanvasHelper.ActiveMenu != MenuType.None; }
            catch { return false; }
        }

        static bool HitRect(Btn b, Vector2 p, float scale = 1.05f)
        {
            Vector3[] c = new Vector3[4];
            b.rt.GetWorldCorners(c);
            float minX = c[0].x, maxX = c[2].x, minY = c[0].y, maxY = c[2].y;
            float cx = (minX + maxX) * 0.5f, cy = (minY + maxY) * 0.5f;
            float hw = (maxX - minX) * 0.5f * scale, hh = (maxY - minY) * 0.5f * scale;
            return Mathf.Abs(p.x - cx) <= hw && Mathf.Abs(p.y - cy) <= hh;
        }

        void LateUpdate()
        {
            TouchInputState.EndFrame();
        }

        bool IsInGameWorld()
        {
            try
            {
                if (UnityEngine.SceneManagement.SceneManager.GetActiveScene().name == "MainMenuScene") return false;
                return LoadSceneManager.IsGameSceneLoaded;
            }
            catch { return false; }
        }

        void Update()
        {
            if (_editMode)
            {
                try { Input.simulateMouseWithTouches = false; } catch { }
                TouchInputState.MoveAxis = Vector2.zero;
                HandleEditorUpdate();
                return;
            }

            if (!IsInGameWorld())
            {
                // 主菜单/非世界场景：隐藏全部触屏游戏按钮，触摸完整交还原版 UI
                try { Input.simulateMouseWithTouches = true; } catch { }
                _joyAxis = Vector2.zero; _joyFinger = -1; _lookFinger = -1; _hotbarFinger = -1;
                _mouseLeftHeld = false; _mouseRightHeld = false;
                _joyFloating = false;
                _menuRmbArmed = false;
                TouchInputState.ResetAllInput();
                foreach (var b in _allBtns)
                {
                    if (b.fingerId >= 0) { b.fingerId = -1; if (!b.isToggle) OnBtnRelease(b); }
                    b.group.alpha = 0f;
                }
                _joyBaseGroup.alpha = 0f; _joyKnobGroup.alpha = 0f;
                UpdateVirtualDevices();
                return;
            }

            bool menuOpen = IsMenuOpen();
            try { Input.simulateMouseWithTouches = menuOpen && !_menuRmbArmed; } catch { }
            TouchInputState.TickPulses(Time.unscaledDeltaTime);

            UpdateSafeAreaOffsets();

            // 清理失效手指绑定
            var active = new HashSet<int>();
            for (int i = 0; i < Input.touchCount; i++) active.Add(Input.GetTouch(i).fingerId);
            if (_joyFinger >= 0 && !active.Contains(_joyFinger)) { _joyFinger = -1; _joyAxis = Vector2.zero; _joyFloating = false; }
            if (_lookFinger >= 0 && !active.Contains(_lookFinger)) _lookFinger = -1;
            if (_hotbarFinger >= 0 && !active.Contains(_hotbarFinger)) { _hotbarFinger = -1; SetHotbarVisual(null); }
            _uiTapFingers.RemoveWhere(fid => !active.Contains(fid));
            foreach (var b in _allBtns)
            {
                if (b.fingerId >= 0 && (!active.Contains(b.fingerId) || (menuOpen && !b.pinned && !CanUseBtnNow(b, menuOpen))))
                {
                    b.fingerId = -1;
                    if (!b.isToggle && b.special != 6 && b.special != 7) OnBtnRelease(b);
                    if (b.special == 6) OnCrouchRelease();
                }
            }

            // 菜单自动平滑淡出 / 游玩淡入
            float targetA = menuOpen ? 0f : 1f;
            float dt = Time.unscaledDeltaTime;
            foreach (var b in _allBtns)
            {
                bool pinnedAlways = b.pinned && (b == _menuBtn || b == _hideBtn || b.special == 10 || b.special == 12);
                float t = pinnedAlways ? 0.92f : (b.pinned ? (menuOpen ? 0f : 0.92f) : (menuOpen ? (IsBuildAllowedInMenu(b) && IsBuildPreviewMenu() ? 0.9f : 0f) : targetA));
                b.group.alpha = Mathf.MoveTowards(b.group.alpha, t * b.userAlpha, dt * 6f);
                // 按压弹性缩放反馈
                bool pressed = b.fingerId >= 0 || b.toggledOn;
                Vector3 want = Vector3.one * (pressed ? 0.93f : 1f) * b.scaleMul;
                b.rt.localScale = Vector3.Lerp(b.rt.localScale, want, Mathf.Clamp01(dt * 18f));
            }
            _joyBaseGroup.alpha = Mathf.MoveTowards(_joyBaseGroup.alpha, menuOpen ? 0f : 1f, dt * 6f);
            _joyKnobGroup.alpha = _joyBaseGroup.alpha;

            // 非浮空时摇杆底座平滑回位
            if (!_joyFloating)
            {
                Vector3 home = _joyAnchor.position;
                _joyBase.position = Vector3.Lerp(_joyBase.position, home, Mathf.Clamp01(dt * 14f));
                _joyKnob.position = _joyBase.position;
            }

            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                Vector2 p = t.position;

                // 常驻 MENU / HIDE 按钮优先
                bool hitPinned = false;
                foreach (var b in _allBtns)
                {
                    if (!b.pinned || b.group.alpha < 0.3f) continue;
                    if (t.phase == TouchPhase.Began && b.fingerId < 0 && HitRect(b, p, 1.1f))
                    {
                        b.fingerId = t.fingerId;
                        OnBtnPress(b);
                        hitPinned = true;
                        break;
                    }
                    if (t.fingerId == b.fingerId)
                    {
                        hitPinned = true;
                        if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                        {
                            b.fingerId = -1;
                            OnBtnRelease(b);
                        }
                        break;
                    }
                }
                if (hitPinned) continue;

                if (_menuRmbArmed && menuOpen)
                {
                    if (t.phase == TouchPhase.Began)
                    {
                        _uiTapFingers.Add(t.fingerId);
                        _menuRmbArmed = false;
                        if (_menuRmbBtn != null) SetBtnVisual(_menuRmbBtn, false);
                        TryMenuRightClick(p);
                    }
                    continue;
                }

                if (menuOpen && !IsBuildPreviewMenu()) continue; // 纯菜单期间其余触摸交还原版 UI（建造/刷漆预览放行左键/RMB/旋转/跳）

                // 已命中原版快捷栏的手指全程占用，避免后续帧滑出格子触发转视角
                if (_uiTapFingers.Contains(t.fingerId))
                {
                    if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled) _uiTapFingers.Remove(t.fingerId);
                    continue;
                }
                // 直接点击原版快捷栏图标切格（走原版 Hotbar0..Hotbar9 路径）
                if (!menuOpen && t.phase == TouchPhase.Began)
                {
                    int hIdx = HitOriginalHotbar(p);
                    if (hIdx >= 0)
                    {
                        _uiTapFingers.Add(t.fingerId);
                        TouchInputState.PulseId("Hotbar" + hIdx, 0.14f);
                        continue;
                    }
                }

                // 可折叠游戏按钮命中
                bool hitBtn = false;
                foreach (var b in _allBtns)
                {
                    if (b.pinned || !b.rt.gameObject.activeSelf || b.group.alpha < 0.5f) continue;
                    if (!CanUseBtnNow(b, menuOpen)) continue;
                    if (t.phase == TouchPhase.Began && b.fingerId < 0 && HitRect(b, p, 1.02f))
                    {
                        b.fingerId = t.fingerId;
                        if (b.special == 7) { _hotbarFinger = t.fingerId; OnHotbarEnter(b); }
                        else OnBtnPress(b);
                        hitBtn = true;
                        break;
                    }
                    if (t.fingerId == b.fingerId)
                    {
                        hitBtn = true;
                        if (b.special == 7)
                        {
                            // 快捷栏手指滑动切格：找离手指最近的格子
                            Btn near = FindNearestHotbar(p);
                            if (near != _hotbarCurrent && near != null) OnHotbarEnter(near);
                            if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                            {
                                b.fingerId = -1;
                                _hotbarFinger = -1;
                                SetHotbarVisual(_hotbarCurrent);
                            }
                        }
                        else
                        {
                            if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                            {
                                b.fingerId = -1;
                                if (b.special == 6) OnCrouchRelease();
                                else if (!b.isToggle) OnBtnRelease(b);
                            }
                        }
                        break;
                    }
                }
                if (hitBtn) continue;
                if (menuOpen) continue; // 建造/刷漆菜单空白处交还原版菜单 UI，不转视角不切格

                // 左下浮动摇杆区域（左 34% 宽、下 62% 高）
                if (p.x < Screen.width * 0.34f && p.y < Screen.height * 0.62f)
                {
                    if (t.phase == TouchPhase.Began && _joyFinger < 0)
                    {
                        _joyFinger = t.fingerId;
                        _joyFloating = true;
                        Vector3[] bc = new Vector3[4];
                        _joyBase.GetWorldCorners(bc);
                        float br = (bc[2].x - bc[0].x) * 0.5f;
                        _joyScreenCenter = p;
                        _joyBase.position = new Vector3(p.x, p.y, _joyBase.position.z);
                        _joyKnob.position = new Vector3(p.x, p.y, _joyKnob.position.z);
                    }
                    if (t.fingerId == _joyFinger)
                    {
                        if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                        {
                            _joyFinger = -1;
                            _joyAxis = Vector2.zero;
                            _joyFloating = false;
                            _joyKnob.position = _joyBase.position;
                        }
                        else
                        {
                            Vector2 d = p - _joyScreenCenter;
                            Vector3[] bc = new Vector3[4];
                            _joyBase.GetWorldCorners(bc);
                            float maxR = (bc[2].x - bc[0].x) * 0.36f;
                            if (d.magnitude > maxR) d = d.normalized * maxR;
                            _joyAxis = new Vector2(d.x / maxR, d.y / maxR);
                            _joyKnob.position = new Vector3(_joyScreenCenter.x + _joyAxis.x * maxR, _joyScreenCenter.y + _joyAxis.y * maxR, _joyKnob.position.z);
                        }
                        continue;
                    }
                }

                // 右半屏滑动视角（第一与第三人称通用）
                if (p.x >= Screen.width * 0.34f)
                {
                    if (t.phase == TouchPhase.Began && _lookFinger < 0)
                    {
                        _lookFinger = t.fingerId;
                        _lookLastPos = p;
                    }
                    else if (t.fingerId == _lookFinger)
                    {
                        if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled) _lookFinger = -1;
                        else
                        {
                            Vector2 delta = p - _lookLastPos;
                            _lookLastPos = p;
                            TouchInputState.AddLook(delta.x * 0.5f * (1080f / Screen.height), delta.y * 0.5f * (1080f / Screen.height));
                        }
                    }
                }
            }

            TouchInputState.MoveAxis = menuOpen ? Vector2.zero : _joyAxis;
            UpdateVirtualDevices();
        }

        void UpdateSafeAreaOffsets()
        {
            float scale = _canvasRt.localScale.x;
            if (scale <= 0.001f) return;
            float padL = (Screen.width - Screen.safeArea.xMax) > 0 ? 0 : 0;
            Rect sa = Screen.safeArea;
            float insetLeft = sa.xMin / scale;
            float insetRight = (Screen.width - sa.xMax) / scale;
            float insetBottom = sa.yMin / scale;
            float insetTop = (Screen.height - sa.yMax) / scale;
            if (insetLeft < 1f) insetLeft = 0f;
            if (insetRight < 1f) insetRight = 0f;
            if (insetBottom < 1f) insetBottom = 0f;
            if (insetTop < 1f) insetTop = 0f;

            foreach (var b in _allBtns)
            {
                Vector2 target = b.basePos;
                // 靠边按钮按安全区内缩
                if (b.basePos.x < 250) target.x += insetLeft;
                if (b.basePos.x > 1700) target.x -= insetRight;
                if (b.basePos.y < 180) target.y += insetBottom;
                if (b.basePos.y > 970) target.y -= insetTop;
                if (Vector2.Distance(target, b.rt.anchoredPosition) > 0.5f)
                    b.rt.anchoredPosition = Vector2.Lerp(b.rt.anchoredPosition, target, Time.unscaledDeltaTime * 10f);
            }
            Vector2 ancTarget = new Vector2(210 + insetLeft, 210 + insetBottom);
            _joyAnchor.anchoredPosition = ancTarget;
        }

        int HitOriginalHotbar(Vector2 screenPos)
        {
            try
            {
                if (_cachedHotbar == null || Time.unscaledTime >= _nextHotbarFind)
                {
                    _nextHotbarFind = Time.unscaledTime + 2f;
                    if (_cachedHotbar == null) _cachedHotbar = Object.FindObjectOfType<Hotbar>();
                }
                if (_cachedHotbar == null || !_cachedHotbar.isActiveAndEnabled) return -1;

                Slot[] slots = _cachedHotbar.GetComponentsInChildren<Slot>(false);
                _hotbarRects.Clear();
                foreach (var sl in slots)
                {
                    if (sl == null || !sl.gameObject.activeInHierarchy) continue;
                    if (!_cachedHotbar.ContainsSlot(sl)) continue;
                    var rt = sl.transform as RectTransform;
                    if (rt == null) continue;
                    var canvas = rt.GetComponentInParent<Canvas>();
                    Canvas rc = canvas != null ? canvas.rootCanvas : null;
                    Camera cam = (rc != null && rc.renderMode != RenderMode.ScreenSpaceOverlay) ? rc.worldCamera : null;
                    Vector3[] c = new Vector3[4];
                    rt.GetWorldCorners(c);
                    Vector2 min = RectTransformUtility.WorldToScreenPoint(cam, c[0]);
                    Vector2 max = RectTransformUtility.WorldToScreenPoint(cam, c[2]);
                    if (max.x - min.x < 2f) continue;
                    Rect r = Rect.MinMaxRect(min.x, min.y, max.x, max.y);
                    _hotbarRects.Add(new KeyValuePair<int, Rect>(_hotbarRects.Count, r));
                }
                if (_hotbarRects.Count == 0) return -1;
                // 按屏幕横向从左到右排序，对应原版 Hotbar0（第1格）..Hotbar9（第10格）
                _hotbarRects.Sort((a, b) => a.Value.center.x.CompareTo(b.Value.center.x));
                for (int i = 0; i < _hotbarRects.Count && i < 10; i++)
                {
                    if (_hotbarRects[i].Value.Contains(screenPos)) return i;
                }
            }
            catch { }
            return -1;
        }

        bool IsBuildPreviewMenu()
        {
            try { return CanvasHelper.ActiveMenu == MenuType.BuildMenu || CanvasHelper.ActiveMenu == MenuType.PaintMenu; }
            catch { return false; }
        }

        bool IsBuildAllowedInMenu(Btn b)
        {
            return b.special == 1 || b.special == 2 || b.id == "Rotate" || b.id == "Jump";
        }

        bool CanUseBtnNow(Btn b, bool menuOpen)
        {
            if (!menuOpen) return true;
            return IsBuildPreviewMenu() && IsBuildAllowedInMenu(b);
        }

        void TryMenuRightClick(Vector2 screenPos)
        {
            try
            {
                var es = UnityEngine.EventSystems.EventSystem.current;
                if (es == null) return;
                var ped = new UnityEngine.EventSystems.PointerEventData(es)
                {
                    position = screenPos,
                    button = UnityEngine.EventSystems.PointerEventData.InputButton.Right
                };
                var results = new List<UnityEngine.EventSystems.RaycastResult>();
                es.RaycastAll(ped, results);
                foreach (var r in results)
                {
                    if (r.gameObject == null) continue;
                    var go = UnityEngine.EventSystems.ExecuteEvents.GetEventHandler<UnityEngine.EventSystems.IPointerDownHandler>(r.gameObject);
                    if (go == null) continue;
                    UnityEngine.EventSystems.ExecuteEvents.Execute(go, ped, UnityEngine.EventSystems.ExecuteEvents.pointerDownHandler);
                    UnityEngine.EventSystems.ExecuteEvents.Execute(go, ped, UnityEngine.EventSystems.ExecuteEvents.pointerUpHandler);
                    PortLog.Info("MENU_RMB_CLICK on " + go.name + " at " + screenPos);
                    return;
                }
            }
            catch (Exception ex) { PortLog.Warn("MENU_RMB_CLICK fail " + ex.Message); }
        }

        void OnHotbarEnter(Btn b)
        {
            if (b == _hotbarCurrent && _hotbarFinger == b.fingerId) return;
            _hotbarCurrent = b;
            // 快捷栏点按切格同时解除疾跑（贴近手游直觉）
            TouchInputState.PulseId("Hotbar" + Mathf.Clamp(b.hotbarIndex, 0, 9), 0.14f);
            if (b.hotbarIndex >= 0) TouchInputState.PulseKey(KeyCode.Alpha0 + b.hotbarIndex, 0.14f);
            SetHotbarVisual(b);
        }

        Btn FindNearestHotbar(Vector2 p)
        {
            Btn best = null; float bestD = float.MaxValue;
            foreach (var b in _allBtns)
            {
                if (b.special != 7) continue;
                float d = Mathf.Abs(b.rt.position.x - p.x);
                if (d < bestD) { bestD = d; best = b; }
            }
            return best;
        }

        void SetHotbarVisual(Btn active)
        {
            foreach (var b in _allBtns)
            {
                if (b.special != 7) continue;
                bool on = (b == active);
                b.bgFill.color = on ? ColGold : ColPanel;
                if (b.text != null) b.text.color = on ? ColDarkIcon : ColIvory;
            }
        }

        void OnBtnPress(Btn b)
        {
            SetBtnVisual(b, true);
            switch (b.special)
            {
                case 1: _mouseLeftHeld = true; TouchInputState.SetIdHeld("LMB", true); TouchInputState.SetKeyHeld(KeyCode.Mouse0, true); return;
                case 2: _mouseRightHeld = true; TouchInputState.SetIdHeld("RMB", true); TouchInputState.SetKeyHeld(KeyCode.Mouse1, true); return;
                case 10: // 通用 ESC/取消（取消建造放置、关背包/手册/菜单）
                    TouchInputState.PulseId("Cancel", 0.14f);
                    TouchInputState.PulseKey(KeyCode.Escape, 0.14f);
                    return;
                case 11: // 吸取方块（同时覆盖 BlockPick 与 Hammer MMB）
                    TouchInputState.PulseId("BlockPick", 0.14f);
                    TouchInputState.PulseId("MMB", 0.14f);
                    return;
                case 12: // 菜单右键模式：开启后下一次点击格子执行右键存取
                    _menuRmbArmed = !_menuRmbArmed;
                    SetBtnVisual(b, _menuRmbArmed);
                    return;
                case 3: // 暂停菜单开/关
                    if (!IsMenuOpen()) { TouchInputState.PulseId("UIState"); TouchInputState.PulseKey(KeyCode.Escape); }
                    else { TouchInputState.PulseId("Cancel"); TouchInputState.PulseKey(KeyCode.Escape); }
                    return;
                case 4: // 收起/展开
                    ToggleCollapse();
                    return;
                case 9: // 打开自定义按键布局编辑器
                    EnterLayoutEditor();
                    return;
                case 5: // 疾跑开关
                    b.toggledOn = !b.toggledOn;
                    TouchInputState.SetIdHeld(b.id, b.toggledOn);
                    SetBtnVisual(b, b.toggledOn);
                    return;
                case 6: // 下蹲/下潜（自适应 CrouchToggle 设置）
                    if (IsCrouchToggleSetting())
                    {
                        TouchInputState.PulseId("Crouch");
                        TouchInputState.PulseKey(KeyCode.LeftControl, 0.16f);
                    }
                    else
                    {
                        TouchInputState.SetIdHeld("Crouch", true);
                        TouchInputState.SetKeyHeld(KeyCode.LeftControl, true);
                    }
                    // 同时注入 Crouch 动作的键盘绑定键
                    InjectActionKeyHeld("Crouch", true);
                    return;
                case 8: // 第一/第三人称切换（原版 Player.cs:140 路径）
                    TouchInputState.PulseId("Thirdperson");
                    return;
            }
            if (!string.IsNullOrEmpty(b.id)) TouchInputState.SetIdHeld(b.id, true);
            if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, true);
        }

        void OnBtnRelease(Btn b)
        {
            if (b.isToggle) return;
            if (b.special == 12) { SetBtnVisual(b, _menuRmbArmed); return; }
            SetBtnVisual(b, false);
            switch (b.special)
            {
                case 1: _mouseLeftHeld = false; TouchInputState.SetIdHeld("LMB", false); TouchInputState.SetKeyHeld(KeyCode.Mouse0, false); return;
                case 2: _mouseRightHeld = false; TouchInputState.SetIdHeld("RMB", false); TouchInputState.SetKeyHeld(KeyCode.Mouse1, false); return;
                case 4: case 3: case 8: case 10: case 11: return;
            }
            if (!string.IsNullOrEmpty(b.id)) TouchInputState.SetIdHeld(b.id, false);
            if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, false);
            KeyCode map = MapIdToKeyCode(b.id);
            if (map != KeyCode.None) TouchInputState.SetKeyHeld(map, false);
        }

        void OnCrouchRelease()
        {
            if (!IsCrouchToggleSetting())
            {
                TouchInputState.SetIdHeld("Crouch", false);
                TouchInputState.SetKeyHeld(KeyCode.LeftControl, false);
                InjectActionKeyHeld("Crouch", false);
            }
        }

        void InjectActionKeyHeld(string actionName, bool held)
        {
            var k = ResolveActionKey(actionName);
            if (!k.HasValue) return;
            KeyCode lk = MapUnityKeyToLegacy(k.Value);
            if (lk != KeyCode.None) TouchInputState.SetKeyHeld(lk, held);
        }

        bool IsCrouchToggleSetting()
        {
            try { return ComponentManager<Settings>.Value.controls.CrouchToggle; }
            catch { return false; }
        }

        void SetBtnVisual(Btn b, bool active)
        {
            Color fill = active ? ColGold : ColPanel;
            Color fg = active ? ColDarkIcon : ColIvory;
            b.bgFill.color = fill;
            if (b.iconImg != null) b.iconImg.color = fg;
            if (b.text != null) b.text.color = fg;
        }

        void ToggleCollapse()
        {
            foreach (var b in _allBtns)
            {
                if (!b.pinned) b.group.gameObject.SetActive(_hideBtn.text.text == "UI");
            }
            bool toExpand = _hideBtn.text.text == "UI";
            _joyBase.gameObject.SetActive(toExpand);
            _joyKnob.gameObject.SetActive(toExpand);
            _joyAxis = Vector2.zero;
            TouchInputState.MoveAxis = Vector2.zero;
            _joyFloating = false;
            _joyFinger = -1;
            if (!toExpand)
            {
                foreach (var b in _allBtns) if (!b.pinned && !b.isToggle) { b.fingerId = -1; OnBtnRelease(b); }
                _mouseLeftHeld = false; _mouseRightHeld = false;
            }
            _hideBtn.text.text = toExpand ? "HIDE" : "UI";
            _hideBtn.text.fontSize = toExpand ? 20 : 24;
        }

        void UpdateVirtualDevices()
        {
            _vKeys.Clear();
            foreach (var b in _allBtns)
            {
                bool active = b.special == 6 ? false : (b.isToggle ? b.toggledOn : (b.fingerId >= 0));
                if (!active) continue;
                string act = b.inputAction;
                if (string.IsNullOrEmpty(act) && b.id == "Jump") act = "Jump";
                if (string.IsNullOrEmpty(act) && b.id == "Interact") act = "Interact";
                if (!string.IsNullOrEmpty(act))
                {
                    var k = ResolveActionKey(act);
                    if (k.HasValue) _vKeys.Add(k.Value);
                }
            }

            try
            {
                if (_vKeyboard != null)
                {
                    var arr = new Key[_vKeys.Count];
                    _vKeys.CopyTo(arr);
                    if (!SameKeys(arr, _lastSentKeys))
                    {
                        InputSystem.QueueStateEvent(_vKeyboard, new KeyboardState(arr));
                        _lastSentKeys = arr;
                    }
                }
            }
            catch { }

            try
            {
                if (_vMouse != null && (_mouseLeftHeld != _lastMouseLeft || _mouseRightHeld != _lastMouseRight))
                {
                    var st = new MouseState().WithButton(MouseButton.Left, _mouseLeftHeld).WithButton(MouseButton.Right, _mouseRightHeld);
                    InputSystem.QueueStateEvent(_vMouse, st);
                    _lastMouseLeft = _mouseLeftHeld;
                    _lastMouseRight = _mouseRightHeld;
                }
            }
            catch { }
        }

        static bool SameKeys(Key[] a, Key[] b)
        {
            if (a.Length != b.Length) return false;
            for (int i = 0; i < a.Length; i++) if (Array.IndexOf(b, a[i]) < 0) return false;
            return true;
        }

        Key? ResolveActionKey(string actionName)
        {
            if (_actionKeyCache.TryGetValue(actionName, out var cached)) return cached == Key.None ? (Key?)null : cached;
            Key found = Key.None;
            try
            {
                var pi = PlayerInput.GetPlayerByIndex(0);
                if (pi != null && pi.actions != null)
                {
                    var act = pi.actions.FindAction(actionName, false);
                    if (act != null)
                    {
                        foreach (var bind in act.bindings)
                        {
                            string p = bind.effectivePath;
                            if (string.IsNullOrEmpty(p)) p = bind.path;
                            if (p != null && p.IndexOf("Keyboard", StringComparison.OrdinalIgnoreCase) >= 0)
                            {
                                int slash = p.LastIndexOf('/');
                                string tok = slash >= 0 ? p.Substring(slash + 1) : p;
                                tok = tok.Trim('<', '>', ' ');
                                if (TryParseKey(tok, out found)) break;
                            }
                        }
                    }
                }
            }
            catch { }
            _actionKeyCache[actionName] = found;
            return found == Key.None ? (Key?)null : found;
        }

        static bool TryParseKey(string tok, out Key key)
        {
            if (tok.Length == 1 && char.IsDigit(tok[0]))
            {
                key = (tok[0] == '0') ? Key.Digit0 : (Key)((int)Key.Digit1 + (tok[0] - '1'));
                return true;
            }
            if (Enum.TryParse<Key>(tok, true, out key)) return true;
            if (Enum.TryParse<Key>("Digit" + tok, true, out key)) return true;
            return false;
        }

        static KeyCode MapUnityKeyToLegacy(Key k)
        {
            if (k >= Key.Digit0 && k <= Key.Digit9) return KeyCode.Alpha0 + ((int)k - (int)Key.Digit0);
            switch (k)
            {
                case Key.Space: return KeyCode.Space;
                case Key.E: return KeyCode.E;
                case Key.Q: return KeyCode.Q;
                case Key.R: return KeyCode.R;
                case Key.Tab: return KeyCode.Tab;
                case Key.Escape: return KeyCode.Escape;
                case Key.LeftCtrl: return KeyCode.LeftControl;
                case Key.C: return KeyCode.C;
            }
            return KeyCode.None;
        }

        static KeyCode MapIdToKeyCode(string id)
        {
            switch (id)
            {
                case "Interact": return KeyCode.E;
                case "Inventory": return KeyCode.Tab;
                case "Jump": return KeyCode.Space;
                case "Rotate": return KeyCode.R;
            }
            return KeyCode.None;
        }

        #region Custom Layout Editor & Persistence

        string LayoutFilePath { get { return System.IO.Path.Combine(Application.persistentDataPath, "touch_layout.json"); } }

        void MakeEditorBtn(string label, Vector2 pos, Vector2 size, int special)
        {
            var rimImg = MakeImgObj("EdBtnRim", _editorRoot.transform, pos, size, _roundRectSprite, ColRim, true);
            var bgImg = MakeImgObj("Bg", rimImg.transform, Vector2.zero, size - new Vector2(3f, 3f), _roundRectSprite, ColPanel, true);
            var go = new GameObject("Txt", typeof(RectTransform), typeof(Text));
            var trt = go.GetComponent<RectTransform>();
            trt.SetParent(rimImg.rectTransform, false);
            trt.anchorMin = trt.anchorMax = new Vector2(0.5f, 0.5f);
            trt.pivot = new Vector2(0.5f, 0.5f);
            trt.anchoredPosition = Vector2.zero;
            trt.sizeDelta = size;
            var t = go.GetComponent<Text>();
            t.font = _font; t.text = label; t.fontSize = 22; t.fontStyle = FontStyle.Bold;
            t.alignment = TextAnchor.MiddleCenter; t.color = ColIvory; t.raycastTarget = false;
            var b = new Btn { label = label, special = special, rt = rimImg.rectTransform, bgFill = bgImg, text = t, pinned = true };
            _editorBtns.Add(b);
        }

        readonly List<Btn> _editorBtns = new List<Btn>();
        Text _edTitleText;

        void BuildEditorUI()
        {
            _editorRoot = new GameObject("LayoutEditorRoot", typeof(RectTransform));
            _editorRoot.transform.SetParent(_canvasRt, false);
            var rootRt = _editorRoot.GetComponent<RectTransform>();
            rootRt.anchorMin = rootRt.anchorMax = new Vector2(0, 0);
            rootRt.anchoredPosition = Vector2.zero;
            rootRt.sizeDelta = new Vector2(1920, 1080);

            MakeImgObj("Dim", rootRt, new Vector2(960, 540), new Vector2(3000, 3000), _circleSprite, new Color(0, 0, 0, 0.35f));

            // 顶栏提示
            var top = MakeImgObj("EdTop", rootRt, new Vector2(960, 995), new Vector2(1180, 74), _roundRectSprite, ColPanel, true).rectTransform;
            MakeImgObj("Rim", top, Vector2.zero, new Vector2(1180, 74), _roundRectSprite, ColRim, true).transform.SetAsFirstSibling();
            var tgo = new GameObject("Txt", typeof(RectTransform), typeof(Text));
            var trt = tgo.GetComponent<RectTransform>(); trt.SetParent(top, false);
            trt.anchorMin = trt.anchorMax = new Vector2(0.5f, 0.5f); trt.sizeDelta = new Vector2(1150, 70);
            _edTitleText = tgo.GetComponent<Text>();
            _edTitleText.font = _font; _edTitleText.fontSize = 22; _edTitleText.color = ColIvory; _edTitleText.alignment = TextAnchor.MiddleCenter; _edTitleText.raycastTarget = false;
            _edTitleText.text = "Custom Layout: drag buttons / joystick to move, tap to select";

            // 底栏按钮
            float[] xs = { 390, 620, 850, 1080, 1310, 1540 };
            string[] labels = { "Size -", "Size +", "Alpha -", "Alpha +", "Reset", "Save" };
            int[] specials = { 100, 101, 102, 103, 104, 105 };
            for (int i = 0; i < 6; i++) MakeEditorBtn(labels[i], new Vector2(xs[i], 68), new Vector2(206, 76), specials[i]);

            // 选中框（细金框）
            var selGo = new GameObject("SelFrame", typeof(RectTransform), typeof(Image));
            _selFrame = selGo.GetComponent<RectTransform>();
            _selFrame.SetParent(_canvasRt, false);
            _selFrame.anchorMin = _selFrame.anchorMax = new Vector2(0, 0);
            _selFrame.pivot = new Vector2(0.5f, 0.5f);
            var si = selGo.GetComponent<Image>();
            si.sprite = _ringSprite; si.color = ColGold; si.raycastTarget = false;
            selGo.SetActive(false);

            _editorRoot.SetActive(false);
        }

        public void EnterLayoutEditor()
        {
            if (_editMode) return;
            _editMode = true;
            try
            {
                _savedEventSystem = UnityEngine.EventSystems.EventSystem.current;
                if (_savedEventSystem != null) _savedEventSystem.enabled = false;
            }
            catch { }
            _joyAxis = Vector2.zero; TouchInputState.MoveAxis = Vector2.zero;
            _mouseLeftHeld = false; _mouseRightHeld = false;
            _joyFinger = -1; _lookFinger = -1; _editDragFinger = -1;
            foreach (var b in _allBtns)
            {
                b.fingerId = -1;
                if (!b.isToggle) OnBtnRelease(b);
                b.rt.gameObject.SetActive(true);
                b.group.alpha = 0.95f;
            }
            _joyBase.gameObject.SetActive(true); _joyKnob.gameObject.SetActive(true);
            _joyBaseGroup.alpha = 1f; _joyKnobGroup.alpha = 1f;
            _editorRoot.SetActive(true);
            if (_selectedBtn == null) _selectedBtn = _menuBtn;
            UpdateSelFrame();
        }

        void ExitLayoutEditor(bool save)
        {
            if (save) SaveLayout();
            _editMode = false;
            try { if (_savedEventSystem != null) { _savedEventSystem.enabled = true; _savedEventSystem = null; } } catch { }
            _editDragFinger = -1; _editDragBtn = null; _editDragJoy = false;
            _editorRoot.SetActive(false);
            _selFrame.gameObject.SetActive(false);
            // 恢复折叠状态可见性
            ToggleCollapse(); ToggleCollapse();
        }

        void UpdateSelFrame()
        {
            if (_selectedBtn == null || _editDragJoy) { _selFrame.gameObject.SetActive(false); return; }
            if (_selectedBtn == _menuBtn || _selectedBtn.group.gameObject.activeSelf)
            {
                _selFrame.gameObject.SetActive(true);
                Vector3[] c = new Vector3[4];
                _selectedBtn.rt.GetWorldCorners(c);
                Vector3 center = (_selectedBtn.rt.position);
                _selFrame.position = center;
                float w = (c[2].x - c[0].x) + 14f;
                float h = (c[2].y - c[0].y) + 14f;
                _selFrame.sizeDelta = new Vector2(w / _canvasRt.localScale.x, h / _canvasRt.localScale.y);
            }
        }

        void HandleEditorUpdate()
        {
            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                Vector2 p = t.position;
                if (t.phase == TouchPhase.Began && _editDragFinger < 0)
                {
                    // 先判底栏编辑器按钮
                    bool hitEdBtn = false;
                    foreach (var eb in _editorBtns)
                    {
                        if (HitRect(eb, p, 1.02f))
                        {
                            eb.fingerId = t.fingerId;
                            OnEditorBtn(eb.special);
                            hitEdBtn = true;
                            break;
                        }
                    }
                    if (hitEdBtn) continue;

                    // 再判摇杆底座（拖动摇杆默认锚点）
                    Vector2 joyCenter = new Vector2(_joyBase.position.x, _joyBase.position.y);
                    if (Vector2.Distance(p, joyCenter) < (100f * (_canvasRt.localScale.x)))
                    {
                        _editDragFinger = t.fingerId; _editDragJoy = true; _editLastPos = p;
                        _selectedBtn = null; _selFrame.gameObject.SetActive(false);
                        continue;
                    }

                    // 选中并拖动按钮
                    Btn hit = null;
                    foreach (var b in _allBtns)
                    {
                        if (b == _hideBtn) continue;
                        if (HitRect(b, p, 1.08f)) hit = b;
                    }
                    if (hit != null)
                    {
                        _selectedBtn = hit;
                        _editDragFinger = t.fingerId; _editDragBtn = hit; _editDragJoy = false; _editLastPos = p;
                        UpdateSelFrame();
                    }
                }
                else if (t.fingerId == _editDragFinger)
                {
                    if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                    {
                        _editDragFinger = -1; _editDragBtn = null; _editDragJoy = false;
                    }
                    else
                    {
                        Vector2 dScreen = p - _editLastPos;
                        _editLastPos = p;
                        Vector2 dLocal = new Vector2(dScreen.x / _canvasRt.localScale.x, dScreen.y / _canvasRt.localScale.y);
                        if (_editDragJoy)
                        {
                            _joyAnchor.anchoredPosition += dLocal;
                            _joyBase.position = _joyAnchor.position;
                            _joyKnob.position = _joyAnchor.position;
                        }
                        else if (_editDragBtn != null)
                        {
                            _editDragBtn.basePos += dLocal;
                            _editDragBtn.rt.anchoredPosition = _editDragBtn.basePos;
                            UpdateSelFrame();
                        }
                    }
                }
            }

            // 编辑态按钮手指抬起清理
            foreach (var eb in _editorBtns) if (eb.fingerId >= 0 && eb.fingerId != _editDragFinger) eb.fingerId = -1;
            if (_selectedBtn != null) UpdateSelFrame();
        }

        void OnEditorBtn(int special)
        {
            switch (special)
            {
                case 100: if (_selectedBtn != null) { _selectedBtn.scaleMul = Mathf.Clamp(_selectedBtn.scaleMul - 0.08f, 0.6f, 1.8f); } break;
                case 101: if (_selectedBtn != null) { _selectedBtn.scaleMul = Mathf.Clamp(_selectedBtn.scaleMul + 0.08f, 0.6f, 1.8f); } break;
                case 102: if (_selectedBtn != null) { _selectedBtn.userAlpha = Mathf.Clamp(_selectedBtn.userAlpha - 0.1f, 0.25f, 1f); _selectedBtn.group.alpha = _selectedBtn.userAlpha; } break;
                case 103: if (_selectedBtn != null) { _selectedBtn.userAlpha = Mathf.Clamp(_selectedBtn.userAlpha + 0.1f, 0.25f, 1f); _selectedBtn.group.alpha = _selectedBtn.userAlpha; } break;
                case 104: ResetLayoutToDefault(); break;
                case 105: ExitLayoutEditor(true); break;
            }
            UpdateSelFrame();
        }

        void ResetLayoutToDefault()
        {
            try { if (System.IO.File.Exists(LayoutFilePath)) System.IO.File.Delete(LayoutFilePath); } catch { }
            // 恢复初始默认位置：重建一次默认坐标表（从 build 时的常量重新赋）
            BuildDefaultPositionTable();
            foreach (var b in _allBtns)
            {
                b.scaleMul = 1f; b.userAlpha = 1f; b.group.alpha = 0.95f;
                b.rt.anchoredPosition = b.basePos;
            }
            _joyAnchor.anchoredPosition = new Vector2(210, 210);
            _joyBase.position = _joyAnchor.position; _joyKnob.position = _joyAnchor.position;
        }

        void BuildDefaultPositionTable()
        {
            var defs = DefaultPositions();
            foreach (var kv in defs) foreach (var b in _allBtns) if (b.saveKey == kv.Key) b.basePos = kv.Value;
        }

        Dictionary<string, Vector2> DefaultPositions()
        {
            // 与 BuildLayout 初始顺序严格对应的默认位置
            Vector2[] arr = {
                new Vector2(1770,200), new Vector2(1765,408), new Vector2(1558,180), new Vector2(1565,345),
                new Vector2(1060,612), new Vector2(1162,612), new Vector2(1264,612), new Vector2(1366,612), new Vector2(1468,612), new Vector2(1570,612),
                new Vector2(98,1022), new Vector2(200,1022), new Vector2(1630,1020), new Vector2(1838,1022),
                new Vector2(1111,712), new Vector2(1213,712), new Vector2(1315,712), new Vector2(1417,712), new Vector2(1519,712),
                new Vector2(1745,1022), new Vector2(285,1022)
            };
            var d = new Dictionary<string, Vector2>();
            for (int i = 0; i < arr.Length && i < _allBtns.Count; i++) d[_allBtns[i].saveKey] = arr[i];
            return d;
        }

        void SaveLayout()
        {
            try
            {
                var list = new List<LayoutItem>();
                foreach (var b in _allBtns)
                {
                    list.Add(new LayoutItem { key = b.saveKey, x = b.basePos.x, y = b.basePos.y, scale = b.scaleMul, alpha = b.userAlpha });
                }
                var f = new LayoutFile { items = list.ToArray(), joyX = _joyAnchor.anchoredPosition.x, joyY = _joyAnchor.anchoredPosition.y };
                System.IO.File.WriteAllText(LayoutFilePath, JsonUtility.ToJson(f));
                PortLog.Info("TOUCH_LAYOUT saved");
            }
            catch (Exception e) { PortLog.Warn("TOUCH_LAYOUT save fail " + e.Message); }
        }

        void LoadSavedLayout()
        {
            try
            {
                if (!System.IO.File.Exists(LayoutFilePath)) return;
                string json = System.IO.File.ReadAllText(LayoutFilePath);
                var f = JsonUtility.FromJson<LayoutFile>(json);
                if (f == null || f.items == null) return;
                foreach (var item in f.items)
                {
                    foreach (var b in _allBtns)
                    {
                        if (b.saveKey == item.key)
                        {
                            b.basePos = new Vector2(item.x, item.y);
                            b.scaleMul = item.scale <= 0.1f ? 1f : item.scale;
                            b.userAlpha = item.alpha <= 0.05f ? 1f : item.alpha;
                            b.rt.anchoredPosition = b.basePos;
                            break;
                        }
                    }
                }
                if (f.joyX > 0 && f.joyY > 0) _joyAnchor.anchoredPosition = new Vector2(f.joyX, f.joyY);
                PortLog.Info("TOUCH_LAYOUT loaded items=" + f.items.Length);
            }
            catch (Exception e) { PortLog.Warn("TOUCH_LAYOUT load fail " + e.Message); }
        }

        #endregion

        void OnDestroy()
        {
            Instance = null;
            try { Input.simulateMouseWithTouches = true; } catch { }
            try { if (_vKeyboard != null) InputSystem.RemoveDevice(_vKeyboard); } catch { }
            try { if (_vMouse != null) InputSystem.RemoveDevice(_vMouse); } catch { }
        }
    }
}
