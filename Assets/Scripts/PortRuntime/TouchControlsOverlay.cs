using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.LowLevel;
using UnityEngine.UI;
using UnityEngine.SceneManagement;
using Object = UnityEngine.Object;
using TouchPhase = UnityEngine.TouchPhase;

namespace RaftPort
{
    [DefaultExecutionOrder(10000)]
    public class TouchControlsOverlay : MonoBehaviour
    {
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Bootstrap()
        {
            try
            {
                if (Application.platform != RuntimePlatform.Android) return;
                var go = new GameObject("RaftTouchUI");
                DontDestroyOnLoad(go);
                go.AddComponent<TouchControlsOverlay>();
            }
            catch (Exception e)
            {
                Debug.LogError("[TouchUI] bootstrap failed: " + e);
            }
        }

        enum ActKind
        {
            HoldId, TapId, LmbHold, RmbHold, LmbThrowCast, RmbTap, RmbOrCancel,
            BookToggle, PauseToggle, SprintToggle, CollapseToggle, JumpHold, DiveDownHold,
            ViewSwitch, BlockPickTap, MenuRmbMode
        }

        class Btn
        {
            public string key;
            public string groupKey;
            public string label;
            public string iconKey;
            public string id;
            public string inputAction;
            public KeyCode keyCode = KeyCode.None;
            public ActKind kind;

            public Vector2 anchor;
            public Vector2 defaultPos;
            public Vector2 size;
            public float scaleMul = 1f;
            public bool accent;

            public RectTransform rt;
            public Image rimImg;
            public Image bgFill;
            public Image iconImg;
            public Text text;
            public CanvasGroup group;

            public int fingerId = -1;
            public bool toggledOn;
            public bool isShown;
        }

        static readonly Color ColRim = new Color(0.91f, 0.84f, 0.66f, 0.96f);
        static readonly Color ColAccentRim = new Color(1.00f, 0.74f, 0.30f, 1.00f);
        static readonly Color ColPanel = new Color(0.08f, 0.12f, 0.16f, 0.93f);
        static readonly Color ColPanelAccent = new Color(0.14f, 0.13f, 0.08f, 0.95f);
        static readonly Color ColPressed = new Color(0.85f, 0.65f, 0.30f, 0.98f);
        static readonly Color ColIvory = new Color(0.98f, 0.96f, 0.90f, 1.00f);
        static readonly Color ColDark = new Color(0.09f, 0.12f, 0.16f, 1.00f);
        static readonly Color ColJoyBase = new Color(0.07f, 0.11f, 0.15f, 0.85f);
        static readonly Color ColJoyKnob = new Color(0.92f, 0.87f, 0.73f, 0.97f);

        const string LayoutPrefsKey = "RaftTouchLayout_V6";
        const float JoyRadiusRef = 120f;

        public static TouchControlsOverlay Instance { get; private set; }
        public bool IsEditingLayout { get { return _editMode; } }

        Canvas _canvas;
        RectTransform _canvasRt;
        GameObject _playRoot;
        GameObject _joyObj, _joyKnobObj;
        RectTransform _joyBaseRt, _joyKnobRt;

        Font _font;
        Sprite _circleSprite, _ringSprite, _roundRectSprite;
        readonly Dictionary<string, Sprite> _icons = new Dictionary<string, Sprite>();
        readonly List<Btn> _btns = new List<Btn>();
        Btn _bJump, _bFish, _bHide, _bMenuRmb, _bSprint;

        Keyboard _vKeyboard;
        Mouse _vMouse;
        Mouse _uiMouse;
        int _uiFingerId = -1;
        Vector2 _uiLastPos = Vector2.zero;
        Vector2 _uiPrevPos = Vector2.zero;
        float _uiHoldTimer = 0f;
        readonly HashSet<Key> _vAllKeys = new HashSet<Key>();
        readonly Dictionary<Key, float> _vPulseTimers = new Dictionary<Key, float>();
        readonly List<Key> _vPulseKeysTmp = new List<Key>(64);
        readonly List<Hook> _hookListTmp = new List<Hook>(16);
        readonly List<FishingRod> _rodListTmp = new List<FishingRod>(8);
        readonly List<Hammer> _hammerListTmp = new List<Hammer>(8);
        readonly List<BlockCreator> _bcListTmp = new List<BlockCreator>(8);
        readonly List<Slot> _slotListTmp = new List<Slot>(64);
        readonly Vector3[] _cornersTmp = new Vector3[4];
        Key[] _lastSentKeys = new Key[0];
        int _lastSentKeyCount = -1;
        int _lastSentKeyHash;
        bool _lastMouseL, _lastMouseR;
        bool _mouseLeftHeld, _mouseRightHeld;
        float _lmbPulseTimer, _rmbPulseTimer;
        readonly Dictionary<string, Key> _actionKeyCache = new Dictionary<string, Key>();

        bool _wasInGame;
        float _ctxTimer;
        Network_Player _localPlayer;
        float _nextPlayerSearch;
        bool _inWater, _hookOut, _rodHeld, _buildHeld, _collapsed, _menuRmbArmed;
        bool _fishInWater;

        int _joyFinger = -1;
        Vector2 _joyCenterScreen, _joyAxis;
        int _lookFinger = -1;
        Vector2 _lookLastPos;
        readonly HashSet<int> _activeTouchIds = new HashSet<int>();
        readonly HashSet<int> _ignoredTouchIds = new HashSet<int>();
        readonly HashSet<string> _activeActionNames = new HashSet<string>();

        bool _editMode;
        GameObject _editorRoot;
        readonly List<EditorBtn> _editorBtns = new List<EditorBtn>();
        Btn _dragBtn;
        Vector2 _dragLastScreen;
        Btn _selectedBtn;
        readonly Dictionary<string, LayoutEntry> _preEditSnapshot = new Dictionary<string, LayoutEntry>();

        class EditorBtn
        {
            public string action;
            public RectTransform rt;
            public Image bg;
            public Text text;
        }

        [Serializable]
        public class LayoutEntry { public string key; public float ax, ay, x, y, scale; }
        [Serializable]
        public class LayoutData { public LayoutEntry[] items; }

        void Awake()
        {
            try
            {
                Instance = this;
                BuildAssets();
                BuildCanvas();
                BuildPlayUI();
                BuildEditorUI();
                LoadLayout();
                gameObject.AddComponent<TouchSettingsInjector>();
                try { _vKeyboard = InputSystem.AddDevice<Keyboard>("RaftTouchKeyboard"); } catch { }
                // Do NOT create a second always-idle Mouse device here; its default (0,0) state events hijack Pointer.current.
                // UI touch mouse is maintained solely by FeedUiPointer() in LateUpdate with real finger coordinates.
                _playRoot.SetActive(false);
                PortLog.Info("TOUCH_UI_V5 init buttons=" + _btns.Count);
            }
            catch (Exception e)
            {
                Debug.LogError("[TouchUI] Awake exception: " + e);
            }
        }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            TouchInputState.ResetAllInput();
        }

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
            string[] kinds = { "crosshair", "jump", "crouch", "view", "rotate", "bag", "drop", "run", "pause", "chat", "rbtn", "sliders", "book", "del", "mirror", "pick" };
            foreach (var k in kinds) _icons[k] = MakeIcon(k);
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


        void BuildCanvas()
        {
            var go = new GameObject("TouchCanvas", typeof(Canvas), typeof(CanvasScaler));
            go.transform.SetParent(transform, false);
            _canvas = go.GetComponent<Canvas>();
            _canvas.renderMode = RenderMode.ScreenSpaceOverlay;
            _canvas.sortingOrder = 31000;
            var scaler = go.GetComponent<CanvasScaler>();
            scaler.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
            scaler.referenceResolution = new Vector2(1920, 1080);
            scaler.screenMatchMode = CanvasScaler.ScreenMatchMode.MatchWidthOrHeight;
            scaler.matchWidthOrHeight = 0.5f;
            _canvasRt = go.GetComponent<RectTransform>();
        }

        Image MakeImg(Transform parent, Vector2 pos, Vector2 size, Sprite sprite, Color col, bool sliced)
        {
            var go = new GameObject("Img", typeof(RectTransform), typeof(Image));
            var rt = go.GetComponent<RectTransform>();
            rt.SetParent(parent, false);
            rt.anchorMin = rt.anchorMax = new Vector2(0.5f, 0.5f);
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

        Text MakeText(Transform parent, Vector2 pos, Vector2 size, string content, int fontSize)
        {
            var go = new GameObject("Txt", typeof(RectTransform), typeof(Text));
            var rt = go.GetComponent<RectTransform>();
            rt.SetParent(parent, false);
            rt.anchorMin = rt.anchorMax = new Vector2(0.5f, 0.5f);
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.anchoredPosition = pos;
            rt.sizeDelta = size;
            var t = go.GetComponent<Text>();
            t.font = _font;
            t.text = content;
            t.fontSize = fontSize;
            t.fontStyle = FontStyle.Bold;
            t.alignment = TextAnchor.MiddleCenter;
            t.color = ColIvory;
            t.raycastTarget = false;
            t.horizontalOverflow = HorizontalWrapMode.Overflow;
            t.verticalOverflow = VerticalWrapMode.Overflow;
            return t;
        }

        Btn AddBtn(string key, string groupKey, string label, string iconKey, Vector2 anchor, Vector2 pos, Vector2 size,
                   ActKind kind, string id = null, string inputAction = null, KeyCode keyCode = KeyCode.None, bool accent = false, bool circle = false)
        {
            Sprite spr = circle ? _circleSprite : _roundRectSprite;
            bool sliced = !circle;

            var rimGo = new GameObject("Btn_" + key, typeof(RectTransform), typeof(Image));
            var rt = rimGo.GetComponent<RectTransform>();
            rt.SetParent(_playRoot.transform, false);
            rt.anchorMin = rt.anchorMax = anchor;
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.anchoredPosition = pos;
            rt.sizeDelta = size;
            var rimImg = rimGo.GetComponent<Image>();
            rimImg.sprite = spr;
            if (sliced) rimImg.type = Image.Type.Sliced;
            rimImg.color = accent ? ColAccentRim : ColRim;
            rimImg.raycastTarget = false;

            Image bgFill = MakeImg(rt, Vector2.zero, size - new Vector2(9f, 9f), spr, accent ? ColPanelAccent : ColPanel, sliced);

            Image iconImg = null;
            Text txt = null;
            if (!string.IsNullOrEmpty(iconKey) && _icons.ContainsKey(iconKey))
            {
                if (circle)
                {
                    iconImg = MakeImg(rt, new Vector2(0f, size.y * 0.12f), new Vector2(size.x * 0.44f, size.y * 0.44f), _icons[iconKey], ColIvory, false);
                    txt = MakeText(rt, new Vector2(0f, -size.y * 0.27f), new Vector2(size.x, 30f), label, 21);
                }
                else
                {
                    iconImg = MakeImg(rt, Vector2.zero, new Vector2(size.x * 0.56f, size.y * 0.56f), _icons[iconKey], ColIvory, false);
                }
            }
            else if (!string.IsNullOrEmpty(label))
            {
                int fs = label.Length >= 5 ? 21 : (label.Length == 4 ? 24 : 26);
                if (size.y < 62f) fs = label.Length >= 4 ? 22 : 25;
                txt = MakeText(rt, Vector2.zero, new Vector2(size.x, size.y), label, fs);
            }

            var cg = rimGo.AddComponent<CanvasGroup>();
            cg.blocksRaycasts = false;
            cg.interactable = false;

            var b = new Btn
            {
                key = key, groupKey = groupKey, label = label, iconKey = iconKey,
                id = id, inputAction = inputAction, keyCode = keyCode, kind = kind,
                anchor = anchor, defaultPos = pos, size = size, accent = accent,
                rt = rt, rimImg = rimImg, bgFill = bgFill, iconImg = iconImg, text = txt, group = cg
            };
            _btns.Add(b);
            return b;
        }

        void BuildPlayUI()
        {
            _playRoot = new GameObject("PlayUI", typeof(RectTransform));
            var prt = _playRoot.GetComponent<RectTransform>();
            prt.SetParent(_canvasRt, false);
            prt.anchorMin = Vector2.zero;
            prt.anchorMax = Vector2.one;
            prt.offsetMin = prt.offsetMax = Vector2.zero;

            // 左下摇杆：固定家位 + 左下区域浮空跟手
            _joyObj = new GameObject("JoyBase", typeof(RectTransform), typeof(Image));
            _joyBaseRt = _joyObj.GetComponent<RectTransform>();
            _joyBaseRt.SetParent(_playRoot.transform, false);
            _joyBaseRt.anchorMin = _joyBaseRt.anchorMax = new Vector2(0f, 0f);
            _joyBaseRt.anchoredPosition = new Vector2(205f, 205f);
            _joyBaseRt.sizeDelta = new Vector2(JoyRadiusRef * 2f, JoyRadiusRef * 2f);
            var jbImg = _joyObj.GetComponent<Image>();
            jbImg.sprite = _circleSprite;
            jbImg.color = ColJoyBase;
            jbImg.raycastTarget = false;
            MakeImg(_joyBaseRt, Vector2.zero, new Vector2(JoyRadiusRef * 2f, JoyRadiusRef * 2f), _ringSprite, ColRim, false);
            MakeImg(_joyBaseRt, Vector2.zero, new Vector2(JoyRadiusRef * 1.05f, JoyRadiusRef * 1.05f), _ringSprite, new Color(0.91f, 0.84f, 0.66f, 0.42f), false);

            _joyKnobObj = new GameObject("JoyKnob", typeof(RectTransform), typeof(Image));
            _joyKnobRt = _joyKnobObj.GetComponent<RectTransform>();
            _joyKnobRt.SetParent(_playRoot.transform, false);
            _joyKnobRt.anchorMin = _joyKnobRt.anchorMax = new Vector2(0f, 0f);
            _joyKnobRt.anchoredPosition = new Vector2(205f, 205f);
            _joyKnobRt.sizeDelta = new Vector2(102f, 102f);
            var jkImg = _joyKnobObj.GetComponent<Image>();
            jkImg.sprite = _circleSprite;
            jkImg.color = ColJoyKnob;
            jkImg.raycastTarget = false;
            MakeImg(_joyKnobRt, Vector2.zero, new Vector2(102f, 102f), _ringSprite, ColDark, false);

            Vector2 aBR = new Vector2(1f, 0f);
            AddBtn("use", "core", "使用", "crosshair", aBR, new Vector2(-180f, 182f), new Vector2(162f, 162f), ActKind.LmbHold, "LMB", "Fire", KeyCode.None, false, true);
            _bJump = AddBtn("jump", "core", "跳跃", "jump", aBR, new Vector2(-366f, 172f), new Vector2(130f, 130f), ActKind.JumpHold, "Jump", "Jump", KeyCode.Space, false, true);
            AddBtn("interact", "core", "互动", null, aBR, new Vector2(-176f, 382f), new Vector2(118f, 118f), ActKind.HoldId, "Interact", "Interact", KeyCode.E, true, true);
            AddBtn("alt", "core", "副用", null, aBR, new Vector2(-352f, 344f), new Vector2(108f, 108f), ActKind.RmbHold, "RMB", null, KeyCode.None, false, true);

            // 情境按钮：平时隐藏，进入对应情境才出现在右侧上方，整齐不重叠
            Vector2 aR = new Vector2(1f, 0f);
            AddBtn("diveUp", "swim", "上浮", null, aR, new Vector2(-180f, 538f), new Vector2(142f, 66f), ActKind.JumpHold, "Jump", "Jump", KeyCode.Space, true, false);
            AddBtn("diveDown", "swim", "下潜", null, aR, new Vector2(-336f, 538f), new Vector2(142f, 66f), ActKind.DiveDownHold, "LeftControl", null, KeyCode.LeftControl, true, false);

            AddBtn("hookPull", "hook", "收物", null, aR, new Vector2(-230f, 630f), new Vector2(160f, 66f), ActKind.LmbHold, "LMB", "Fire", KeyCode.None, true, false);
            AddBtn("hookRecall", "hook", "收钩", null, aR, new Vector2(-366f, 630f), new Vector2(112f, 66f), ActKind.RmbTap, "RMB", null, KeyCode.None, false, false);

            _bFish = AddBtn("fishAct", "fish", "抛竿", null, aR, new Vector2(-222f, 630f), new Vector2(198f, 66f), ActKind.LmbThrowCast, "LMB", "Fire", KeyCode.None, true, false);
            AddBtn("fishBait", "fish", "鱼饵", null, aR, new Vector2(-380f, 630f), new Vector2(120f, 66f), ActKind.RmbTap, "RMB", null, KeyCode.None, false, false);

            Vector2 aBC = new Vector2(0.5f, 0f);
            AddBtn("bRot", "build", "旋转", null, aBC, new Vector2(-240f, 248f), new Vector2(110f, 62f), ActKind.TapId, "Rotate", "Rotate", KeyCode.R, false, false);
            AddBtn("bMir", "build", "镜像", null, aBC, new Vector2(-120f, 248f), new Vector2(110f, 62f), ActKind.TapId, "Mirror", null, KeyCode.None, false, false);
            AddBtn("bDel", "build", "拆除", null, aBC, new Vector2(0f, 248f), new Vector2(110f, 62f), ActKind.HoldId, "Remove", "Remove", KeyCode.None, false, false);
            AddBtn("bPick", "build", "吸取", null, aBC, new Vector2(120f, 248f), new Vector2(110f, 62f), ActKind.BlockPickTap, "BlockPick", null, KeyCode.None, false, false);
            AddBtn("bCancel", "build", "取消", null, aBC, new Vector2(240f, 248f), new Vector2(110f, 62f), ActKind.RmbOrCancel, "RMB", null, KeyCode.None, true, false);

            // 左上工具排（避开 LAN 入口 x=378±54，从 x=508 起排）
            Vector2 aTL = new Vector2(0f, 1f);
            AddBtn("bag", "top", "背包", null, aTL, new Vector2(508f, -50f), new Vector2(86f, 58f), ActKind.TapId, "Inventory", "Inventory", KeyCode.Tab, false, false);
            AddBtn("book", "top", "手册", null, aTL, new Vector2(606f, -50f), new Vector2(86f, 58f), ActKind.BookToggle, "NoteBookToggle", null, KeyCode.None, false, false);
            _bSprint = AddBtn("sprint", "top", "疾跑", null, aTL, new Vector2(704f, -50f), new Vector2(86f, 58f), ActKind.SprintToggle, "Sprint", "Sprint", KeyCode.LeftShift, false, false);
            _bHide = AddBtn("hide", "top", "收起", null, aTL, new Vector2(802f, -50f), new Vector2(86f, 58f), ActKind.CollapseToggle, null, null, KeyCode.None, false, false);

            Vector2 aTR = new Vector2(1f, 1f);
            _bMenuRmb = AddBtn("menuRmb", "menuOnly", "右键", null, aTR, new Vector2(-292f, -50f), new Vector2(90f, 58f), ActKind.MenuRmbMode, null, null, KeyCode.None, true, false);
            AddBtn("view", "top", "视角", null, aTR, new Vector2(-190f, -50f), new Vector2(86f, 58f), ActKind.ViewSwitch, "Thirdperson", null, KeyCode.None, false, false);
            AddBtn("pause", "top", "菜单", null, aTR, new Vector2(-90f, -50f), new Vector2(86f, 58f), ActKind.PauseToggle, null, null, KeyCode.Escape, false, false);
        }


        void RefreshContext()
        {
            _inWater = false;
            _hookOut = false;
            _rodHeld = false;
            _buildHeld = false;
            _fishInWater = false;
            try
            {
                if (_localPlayer == null || !_localPlayer.IsLocalPlayer)
                {
                    if (Time.unscaledTime >= _nextPlayerSearch)
                    {
                        _nextPlayerSearch = Time.unscaledTime + 1.5f;
                        _localPlayer = null;
                        var players = Object.FindObjectsOfType<Network_Player>();
                        foreach (var p in players)
                        {
                            if (p != null && p.IsLocalPlayer) { _localPlayer = p; break; }
                        }
                    }
                }
                if (_localPlayer == null) return;

                PersonController pc = _localPlayer.PersonController;
                if (pc == null) pc = _localPlayer.GetComponentInChildren<PersonController>();
                if (pc != null)
                {
                    _inWater = (pc.controllerType == ControllerType.Water) || (pc.SubmersionState != UltimateWater.SubmersionState.None);
                }

                // non-alloc list scan (reuses _hookListTmp)
                _hookListTmp.Clear();
                _localPlayer.GetComponentsInChildren<Hook>(false, _hookListTmp);
                for (int hi = 0; hi < _hookListTmp.Count; hi++)
                {
                    Hook h = _hookListTmp[hi];
                    if (h != null && h.isActiveAndEnabled && h.throwable != null && !h.throwable.InHand)
                    {
                        _hookOut = true;
                        break;
                    }
                }

                _rodListTmp.Clear();
                _localPlayer.GetComponentsInChildren<FishingRod>(false, _rodListTmp);
                _rodHeld = _rodListTmp.Count > 0;
                if (_rodHeld)
                {
                    for (int ri = 0; ri < _rodListTmp.Count; ri++)
                    {
                        FishingRod rod = _rodListTmp[ri];
                        if (rod == null) continue;
                        Throwable th = rod.GetComponent<Throwable>();
                        if (th != null && !th.InHand) _fishInWater = true;
                    }
                }

                _hammerListTmp.Clear();
                _localPlayer.GetComponentsInChildren<Hammer>(false, _hammerListTmp);
                _bcListTmp.Clear();
                try { _localPlayer.GetComponentsInChildren<BlockCreator>(false, _bcListTmp); } catch { }
                _buildHeld = _hammerListTmp.Count > 0 || _bcListTmp.Count > 0;
            }
            catch { }

            try
            {
                if (_bJump != null && _bJump.text != null)
                {
                    string s = _inWater ? "上浮" : "跳跃";
                    if (_bJump.text.text != s) _bJump.text.text = s;
                }
                if (_bFish != null && _bFish.text != null)
                {
                    string s = _fishInWater ? "收竿" : "抛竿";
                    if (_bFish.text.text != s) _bFish.text.text = s;
                }
            }
            catch { }
        }

        bool ComputeVisible(Btn b, bool menuOpen, bool buildMenu)
        {
            if (_editMode) return b.groupKey != "menuOnly";
            switch (b.groupKey)
            {
                case "top":
                    if (b.key == "view" || b.key == "sprint") return !menuOpen && !_collapsed;
                    return true;
                case "menuOnly":
                    return menuOpen && !buildMenu;
                case "core":
                    if (menuOpen) return buildMenu && (b.key == "use" || b.key == "alt" || b.key == "jump");
                    return !_collapsed;
                case "swim": return _inWater && !menuOpen && !_collapsed;
                case "hook": return _hookOut && !menuOpen && !_collapsed;
                case "fish": return _rodHeld && !menuOpen && !_collapsed;
                case "build": return (buildMenu || (_buildHeld && !menuOpen)) && !_collapsed;
            }
            return false;
        }

        void ApplyVisual(Btn b, bool active)
        {
            Color fill = active ? ColPressed : (b.accent ? ColPanelAccent : ColPanel);
            Color fg = active ? ColDark : ColIvory;
            if (b.bgFill != null && b.bgFill.color != fill) b.bgFill.color = fill;
            if (b.iconImg != null && b.iconImg.color != fg) b.iconImg.color = fg;
            if (b.text != null && b.text.color != fg) b.text.color = fg;
        }

        void UpdateVisibility(bool menuOpen, bool buildMenu)
        {
            foreach (var b in _btns)
            {
                bool show = ComputeVisible(b, menuOpen, buildMenu);
                b.isShown = show;
                if (b.rt.gameObject.activeSelf != show)
                {
                    b.rt.gameObject.SetActive(show);
                    if (!show) ReleaseIfHeld(b);
                }
                bool toggledVisual = (b == _bSprint && b.toggledOn) || (b == _bMenuRmb && _menuRmbArmed) || b.fingerId >= 0;
                ApplyVisual(b, toggledVisual);
            }
            bool joyShow = _editMode || (!menuOpen && !_collapsed);
            if (_joyObj.activeSelf != joyShow)
            {
                _joyObj.SetActive(joyShow);
                _joyKnobObj.SetActive(joyShow);
                if (!joyShow)
                {
                    _joyFinger = -1;
                    _joyAxis = Vector2.zero;
                    TouchInputState.MoveAxis = Vector2.zero;
                    ResetJoystickVisual();
                }
            }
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

        bool IsMenuOpen()
        {
            try { return CanvasHelper.ActiveMenu != MenuType.None; }
            catch { return false; }
        }

        bool IsBuildPreviewMenu()
        {
            try { return CanvasHelper.ActiveMenu == MenuType.BuildMenu || CanvasHelper.ActiveMenu == MenuType.PaintMenu; }
            catch { return false; }
        }

        void LeaveGameWorld()
        {
            _mouseLeftHeld = false;
            _mouseRightHeld = false;
            _lmbPulseTimer = 0f;
            _rmbPulseTimer = 0f;
            _joyFinger = -1;
            _lookFinger = -1;
            _joyAxis = Vector2.zero;
            _collapsed = false;
            _menuRmbArmed = false;
            _ignoredTouchIds.Clear();
            foreach (var b in _btns)
            {
                b.fingerId = -1;
                b.toggledOn = false;
                b.rt.gameObject.SetActive(false);
            }
            if (_joyObj.activeSelf) _joyObj.SetActive(false);
            if (_joyKnobObj.activeSelf) _joyKnobObj.SetActive(false);
            TouchInputState.ResetAllInput();
            UpdateVirtualDevices();
            PortLog.Info("TOUCH_UI_V5 hidden (not in game world)");
        }

        void Update()
        {
            float dt = Time.unscaledDeltaTime;
            if (dt > 0.25f) dt = 0.25f;
            try
            {
                // 先清上一帧边沿（游戏 Update 已在前面读过），再衰减本帧脉冲计时器
                TouchInputState.EndFrame();
                TouchInputState.TickPulses(dt);
                if (_lmbPulseTimer > 0f) _lmbPulseTimer = Mathf.Max(0f, _lmbPulseTimer - dt);
                if (_rmbPulseTimer > 0f) _rmbPulseTimer = Mathf.Max(0f, _rmbPulseTimer - dt);
                if (_vPulseTimers.Count > 0)
                {
                    _vPulseKeysTmp.Clear();
                    _vPulseKeysTmp.AddRange(_vPulseTimers.Keys);
                    for (int pi = 0; pi < _vPulseKeysTmp.Count; pi++)
                    {
                        Key k = _vPulseKeysTmp[pi];
                        float r = _vPulseTimers[k] - dt;
                        if (r <= 0f) _vPulseTimers.Remove(k);
                        else _vPulseTimers[k] = r;
                    }
                }

                if (_editMode)
                {
                    try { Input.simulateMouseWithTouches = false; } catch { }
                    if (!_playRoot.activeSelf) _playRoot.SetActive(true);
                    if (!_editorRoot.activeSelf) _editorRoot.SetActive(true);
                    UpdateVisibility(false, false);
                    HandleEditorInput();
                    UpdateJoystickVisual(dt);
                    _mouseLeftHeld = false;
                    _mouseRightHeld = false;
                    UpdateVirtualDevices();
                    return;
                }
                if (_editorRoot.activeSelf) _editorRoot.SetActive(false);

                bool inGame = IsInGameWorld();
                if (!inGame)
                {
                    if (_wasInGame) LeaveGameWorld();
                    _wasInGame = false;
                    if (_playRoot.activeSelf) _playRoot.SetActive(false);
                    try { Input.simulateMouseWithTouches = true; } catch { }
                    UpdateVirtualDevices();
                    return;
                }

                // The LAN modal panel is a full-screen UGUI modal above the touch canvas. Hide the
                // play HUD while it is open and reset held inputs, otherwise touches on the LAN panel
                // (same screen positions as jump/use/joystick) are consumed by this direct-hit layer.
                bool lanPanelOpen = false;
                try { lanPanelOpen = LanMenuUI.Instance != null && LanMenuUI.Instance.IsPanelOpen; } catch { }
                if (lanPanelOpen)
                {
                    if (_playRoot.activeSelf)
                    {
                        foreach (var b in _btns) { ReleaseIfHeld(b); }
                        _playRoot.SetActive(false);
                        _joyFinger = -1;
                        _lookFinger = -1;
                        _joyAxis = Vector2.zero;
                        _mouseLeftHeld = false;
                        _mouseRightHeld = false;
                        _lmbPulseTimer = 0f;
                        _rmbPulseTimer = 0f;
                        _ignoredTouchIds.Clear();
                        TouchInputState.ResetAllInput();
                    }
                    UpdateVirtualDevices();
                    return;
                }

                if (!_wasInGame || !_playRoot.activeSelf)
                {
                    if (!_wasInGame) PortLog.Info("TOUCH_UI_V5 shown (game world)");
                    _wasInGame = true;
                    _playRoot.SetActive(true);
                }

                _ctxTimer -= dt;
                if (_ctxTimer <= 0f)
                {
                    _ctxTimer = 0.25f;
                    RefreshContext();
                }

                bool menuOpen = IsMenuOpen();
                bool buildMenu = IsBuildPreviewMenu();
                try { Input.simulateMouseWithTouches = menuOpen && !_menuRmbArmed; } catch { }

                UpdateVisibility(menuOpen, buildMenu);
                UpdateTouchRouting(menuOpen, buildMenu);
                UpdateJoystickVisual(dt);
                UpdateStaticJoyVJump(menuOpen);
                UpdateVirtualDevices();
            }
            catch (Exception e)
            {
                Debug.LogWarning("[TouchUI] Update err: " + e.Message);
            }
        }

        void LateUpdate()
        {
            // UGUI 菜单点击改由 TouchUiClickBridge 直接走 EventSystem 射线派发。
            // 不再每帧向 _uiMouse 注入状态，避免未配对的虚拟鼠标劫持 Pointer.current 导致真实触摸失效。
        }

        public bool IsOverlayOwnedFinger(int fid)
        {
            if (fid < 0) return false;
            if (_joyFinger == fid) return true;
            for (int i = 0; i < _btns.Count; i++)
            {
                var b = _btns[i];
                if (b != null && b.rt != null && b.rt.gameObject.activeInHierarchy && b.fingerId == fid) return true;
            }
            return false;
        }

        void FeedUiPointer()
        {
            // CustomInputConfig uses InputSystemUIInputModule + PlayerInput (activeInputHandler=Both, simulateMouseWithTouches toggled false).
            // Drive ONE Mouse device with real finger position + guaranteed multi-frame left-button press so UI bindings
            // (<Mouse>/leftButton, <Pointer>/press, <Pointer>/position) always receive accurate touch clicks.
            if (_uiMouse == null || !_uiMouse.added)
            {
                try { _uiMouse = InputSystem.AddDevice<Mouse>("RaftUiPointerMouse"); } catch { _uiMouse = null; return; }
                _uiFingerId = -1;
            }

            bool inGame = IsInGameWorld();
            bool menuOpen = inGame && IsMenuOpen();

            bool fingerAlive = false;
            Vector2 fingerPos = _uiLastPos;
            if (_uiFingerId >= 0)
            {
                for (int i = 0; i < Input.touchCount; i++)
                {
                    Touch t = Input.GetTouch(i);
                    if (t.fingerId != _uiFingerId) continue;
                    if (t.phase != TouchPhase.Ended && t.phase != TouchPhase.Canceled && !IsOverlayOwnedFinger(t.fingerId))
                    {
                        fingerAlive = true;
                        if (t.position.sqrMagnitude > 1f) fingerPos = t.position;
                    }
                    break;
                }
                if (!fingerAlive) _uiFingerId = -1;
            }
            if (_uiFingerId < 0)
            {
                for (int i = 0; i < Input.touchCount; i++)
                {
                    Touch t = Input.GetTouch(i);
                    if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled) continue;
                    if (IsOverlayOwnedFinger(t.fingerId)) continue;
                    _uiFingerId = t.fingerId;
                    fingerAlive = true;
                    if (t.position.sqrMagnitude > 1f) fingerPos = t.position;
                    break;
                }
            }

            bool press = false;
            if (fingerAlive && !_editMode)
            {
                press = !inGame || menuOpen;
                if (press) _uiHoldTimer = 0.08f;
            }
            else if (_uiHoldTimer > 0f)
            {
                _uiHoldTimer -= Time.unscaledDeltaTime;
                press = _uiHoldTimer > 0f;
            }

            Vector2 delta = fingerPos - _uiPrevPos;
            _uiPrevPos = fingerPos;
            _uiLastPos = fingerPos;

            var st = new MouseState { position = fingerPos, delta = delta };
            st = st.WithButton(MouseButton.Left, press);
            st = st.WithButton(MouseButton.Right, false);
            InputState.Change(_uiMouse, st);
        }

        void UpdateStaticJoyVJump(bool menuOpen)
        {
            // 菜单打开时不让摇杆残留移动输入
            if (menuOpen && _joyFinger < 0 && TouchInputState.MoveAxis != Vector2.zero)
            {
                TouchInputState.MoveAxis = Vector2.zero;
                _joyAxis = Vector2.zero;
            }
        }

        static bool HitRect(RectTransform rt, Vector2 screenPos, float pad = 1.06f)
        {
            Vector3[] c = new Vector3[4];
            rt.GetWorldCorners(c);
            float minX = c[0].x, maxX = c[2].x, minY = c[0].y, maxY = c[2].y;
            float cx = (minX + maxX) * 0.5f, cy = (minY + maxY) * 0.5f;
            float hw = (maxX - minX) * 0.5f * pad, hh = (maxY - minY) * 0.5f * pad;
            return Mathf.Abs(screenPos.x - cx) <= hw && Mathf.Abs(screenPos.y - cy) <= hh;
        }


        void UpdateTouchRouting(bool menuOpen, bool buildMenu)
        {
            _activeTouchIds.Clear();
            for (int i = 0; i < Input.touchCount; i++) _activeTouchIds.Add(Input.GetTouch(i).fingerId);

            if (_joyFinger >= 0 && !_activeTouchIds.Contains(_joyFinger))
            {
                _joyFinger = -1;
                _joyAxis = Vector2.zero;
                TouchInputState.MoveAxis = Vector2.zero;
            }
            if (_lookFinger >= 0 && !_activeTouchIds.Contains(_lookFinger)) _lookFinger = -1;
            foreach (int id in new List<int>(_ignoredTouchIds))
            {
                if (!_activeTouchIds.Contains(id)) _ignoredTouchIds.Remove(id);
            }

            foreach (var b in _btns)
            {
                if (b.fingerId >= 0 && (!_activeTouchIds.Contains(b.fingerId) || !b.isShown))
                {
                    b.fingerId = -1;
                    ReleaseBtn(b);
                }
            }

            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                Vector2 p = t.position;
                bool ended = t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled;

                bool owned = false;
                foreach (var b in _btns)
                {
                    if (b.isShown && b.fingerId == t.fingerId)
                    {
                        owned = true;
                        if (ended) { b.fingerId = -1; ReleaseBtn(b); }
                        break;
                    }
                }
                if (owned) continue;

                if (_ignoredTouchIds.Contains(t.fingerId))
                {
                    if (ended) _ignoredTouchIds.Remove(t.fingerId);
                    continue;
                }

                if (t.phase == TouchPhase.Began)
                {
                    foreach (var b in _btns)
                    {
                        if (b.isShown && HitRect(b.rt, p, 1.06f))
                        {
                            b.fingerId = t.fingerId;
                            PressBtn(b);
                            owned = true;
                            break;
                        }
                    }
                    if (owned) continue;
                }

                if (menuOpen && _menuRmbArmed)
                {
                    if (t.phase == TouchPhase.Began) TryMenuRightClick(p);
                    _ignoredTouchIds.Add(t.fingerId);
                    continue;
                }

                if (menuOpen) continue;

                if (t.phase == TouchPhase.Began)
                {
                    int hi = HitOriginalHotbar(p);
                    if (hi >= 0)
                    {
                        _ignoredTouchIds.Add(t.fingerId);
                        TouchInputState.PulseId("Hotbar" + hi, 0.15f);
                        continue;
                    }
                }

                if (p.x < Screen.width * 0.36f && p.y < Screen.height * 0.62f)
                {
                    if (t.phase == TouchPhase.Began && _joyFinger < 0)
                    {
                        _joyFinger = t.fingerId;
                        _joyCenterScreen = p;
                        _joyBaseRt.position = new Vector3(p.x, p.y, _joyBaseRt.position.z);
                        _joyKnobRt.position = _joyBaseRt.position;
                        _joyAxis = Vector2.zero;
                        TouchInputState.MoveAxis = Vector2.zero;
                    }
                    else if (t.fingerId == _joyFinger)
                    {
                        if (ended)
                        {
                            _joyFinger = -1;
                            _joyAxis = Vector2.zero;
                            TouchInputState.MoveAxis = Vector2.zero;
                        }
                        else
                        {
                            float radPx = JoyRadiusRef * _canvas.scaleFactor;
                            Vector2 n = (p - _joyCenterScreen) / Mathf.Max(20f, radPx);
                            if (n.magnitude < 0.14f) n = Vector2.zero;
                            else n = Vector2.ClampMagnitude(n, 1f);
                            _joyAxis = n;
                            TouchInputState.MoveAxis = n;
                        }
                    }
                    continue;
                }

                if (t.fingerId == _lookFinger)
                {
                    if (ended) _lookFinger = -1;
                    else
                    {
                        Vector2 delta = (p - _lookLastPos) / Mathf.Max(0.2f, _canvas.scaleFactor);
                        _lookLastPos = p;
                        TouchInputState.AddLook(delta.x * 0.85f, delta.y * 0.85f);
                    }
                }
                else if (t.phase == TouchPhase.Began && _lookFinger < 0)
                {
                    _lookFinger = t.fingerId;
                    _lookLastPos = p;
                }
            }
        }

        void ResetJoystickVisual()
        {
            float scale = _canvas != null ? _canvas.scaleFactor : 1f;
            float cx = 205f * scale;
            float cy = 205f * scale;
            _joyBaseRt.position = new Vector3(cx, cy, _joyBaseRt.position.z);
            _joyKnobRt.position = _joyBaseRt.position;
        }

        void UpdateJoystickVisual(float dt)
        {
            float scale = _canvas != null ? _canvas.scaleFactor : 1f;
            Vector2 target;
            if (_joyFinger >= 0)
            {
                target = _joyCenterScreen + Vector2.ClampMagnitude(_joyAxis * JoyRadiusRef * scale, JoyRadiusRef * scale);
                _joyKnobRt.position = target;
            }
            else
            {
                _joyKnobRt.position = Vector3.Lerp(_joyKnobRt.position, _joyBaseRt.position, Mathf.Clamp01(dt * 18f));
            }
        }


        Hotbar _cachedHotbar;
        float _nextHotbarFind;
        readonly List<KeyValuePair<int, Rect>> _hotbarRects = new List<KeyValuePair<int, Rect>>();
        bool _syncL, _syncR, _syncJump, _syncDive;

        void PressBtn(Btn b)
        {
            ApplyVisual(b, true);
            switch (b.kind)
            {
                case ActKind.HoldId:
                    if (!string.IsNullOrEmpty(b.id)) TouchInputState.SetIdHeld(b.id, true);
                    if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, true);
                    break;
                case ActKind.TapId:
                    if (!string.IsNullOrEmpty(b.id)) TouchInputState.PulseId(b.id, 0.16f);
                    if (b.keyCode != KeyCode.None) TouchInputState.PulseKey(b.keyCode, 0.16f);
                    PulseActionKey(b.inputAction, 0.16f);
                    break;
                case ActKind.LmbThrowCast:
                    _lmbPulseTimer = Mathf.Max(_lmbPulseTimer, 0.32f);
                    break;
                case ActKind.RmbTap:
                    _rmbPulseTimer = Mathf.Max(_rmbPulseTimer, 0.16f);
                    break;
                case ActKind.RmbOrCancel:
                    _rmbPulseTimer = Mathf.Max(_rmbPulseTimer, 0.16f);
                    TouchInputState.PulseId("Cancel", 0.16f);
                    break;
                case ActKind.BookToggle:
                    ToggleBook();
                    break;
                case ActKind.PauseToggle:
                    if (!IsMenuOpen())
                    {
                        TouchInputState.PulseId("UIState", 0.16f);
                        TouchInputState.PulseKey(KeyCode.Escape, 0.16f);
                    }
                    else
                    {
                        TouchInputState.PulseId("Cancel", 0.16f);
                        TouchInputState.PulseKey(KeyCode.Escape, 0.16f);
                    }
                    break;
                case ActKind.SprintToggle:
                    b.toggledOn = !b.toggledOn;
                    TouchInputState.SetIdHeld("Sprint", b.toggledOn);
                    TouchInputState.SetKeyHeld(KeyCode.LeftShift, b.toggledOn);
                    break;
                case ActKind.CollapseToggle:
                    _collapsed = !_collapsed;
                    if (_bHide != null && _bHide.text != null) _bHide.text.text = _collapsed ? "展开" : "收起";
                    if (_collapsed) ReleaseGameClusterButtons();
                    break;
                case ActKind.ViewSwitch:
                    TouchInputState.PulseId("Thirdperson", 0.16f);
                    break;
                case ActKind.BlockPickTap:
                    TouchInputState.PulseId("BlockPick", 0.16f);
                    TouchInputState.PulseId("MMB", 0.16f);
                    break;
                case ActKind.MenuRmbMode:
                    _menuRmbArmed = !_menuRmbArmed;
                    if (_bMenuRmb != null && _bMenuRmb.text != null)
                    {
                        _bMenuRmb.text.text = _menuRmbArmed ? "右键开" : "右键";
                        _bMenuRmb.text.fontSize = 20;
                    }
                    break;
            }
        }


        void ReleaseBtn(Btn b)
        {
            bool toggledActive = (b == _bSprint && b.toggledOn) || (b == _bMenuRmb && _menuRmbArmed);
            ApplyVisual(b, toggledActive);
            switch (b.kind)
            {
                case ActKind.HoldId:
                    if (!string.IsNullOrEmpty(b.id)) TouchInputState.SetIdHeld(b.id, false);
                    if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, false);
                    break;
            }
        }

        void ReleaseIfHeld(Btn b)
        {
            if (b.fingerId >= 0)
            {
                b.fingerId = -1;
                ReleaseBtn(b);
            }
            if (b.kind == ActKind.HoldId)
            {
                if (!string.IsNullOrEmpty(b.id)) TouchInputState.SetIdHeld(b.id, false);
                if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, false);
            }
        }

        void ReleaseGameClusterButtons()
        {
            foreach (var b in _btns)
            {
                if (b.groupKey == "core" || b.groupKey == "swim" || b.groupKey == "hook" || b.groupKey == "fish" || b.groupKey == "build")
                {
                    b.fingerId = -1;
                    ReleaseBtn(b);
                    b.bgFill.color = b.accent ? ColPanelAccent : ColPanel;
                }
            }
        }

        void ToggleBook()
        {
            try
            {
                Network_Player np = _localPlayer;
                if (np == null || !np.IsLocalPlayer)
                {
                    np = null;
                    foreach (var p in Object.FindObjectsOfType<Network_Player>())
                    {
                        if (p != null && p.IsLocalPlayer) { np = p; break; }
                    }
                }
                if (np != null && np.NoteBookUI != null)
                {
                    var nb = np.NoteBookUI;
                    nb.ToggleBookActivity();
                    PortLog.Info("TOUCH_BOOK_TOGGLE active=" + nb.isDisplayed);
                    return;
                }
            }
            catch (Exception e)
            {
                PortLog.Warn("TOUCH_BOOK_TOGGLE_EX " + e.Message);
            }
            TouchInputState.PulseId("NoteBookToggle", 0.16f);
        }

        void PulseActionKey(string actionName, float duration)
        {
            if (string.IsNullOrEmpty(actionName)) return;
            Key? uk = ResolveActionKey(actionName);
            if (!uk.HasValue) return;
            KeyCode lk = MapUnityKeyToLegacy(uk.Value);
            if (lk != KeyCode.None) TouchInputState.PulseKey(lk, duration);
            _vPulseTimers[uk.Value] = Mathf.Max(_vPulseTimers.ContainsKey(uk.Value) ? _vPulseTimers[uk.Value] : 0f, duration);
        }

        Key? ResolveActionKey(string actionName)
        {
            if (string.IsNullOrEmpty(actionName)) return null;
            Key cached;
            if (_actionKeyCache.TryGetValue(actionName, out cached))
                return cached == Key.None ? (Key?)null : cached;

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
                            string p = string.IsNullOrEmpty(bind.effectivePath) ? bind.path : bind.effectivePath;
                            if (p == null || p.IndexOf("Keyboard", StringComparison.OrdinalIgnoreCase) < 0) continue;
                            int slash = p.LastIndexOf('/');
                            string tok = slash >= 0 ? p.Substring(slash + 1) : p;
                            tok = tok.Trim('<', '>', ' ');
                            Key k;
                            if (TryParseKey(tok, out k)) { found = k; break; }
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
                key = tok[0] == '0' ? Key.Digit0 : (Key)((int)Key.Digit1 + (tok[0] - '1'));
                return true;
            }
            if (Enum.TryParse<Key>(tok, true, out key)) return true;
            return Enum.TryParse<Key>("Digit" + tok, true, out key);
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
                case Key.LeftShift: return KeyCode.LeftShift;
                case Key.C: return KeyCode.C;
                case Key.B: return KeyCode.B;
            }
            return KeyCode.None;
        }


        static bool SameKeys(Key[] a, Key[] b)
        {
            if (a.Length != b.Length) return false;
            for (int i = 0; i < a.Length; i++) if (Array.IndexOf(b, a[i]) < 0) return false;
            return true;
        }

        void UpdateVirtualDevices()
        {
            bool wantL = _lmbPulseTimer > 0f;
            bool wantR = _rmbPulseTimer > 0f;
            bool wantJump = false;
            bool wantDive = false;
            _vAllKeys.Clear();
            foreach (var k in _vPulseTimers.Keys) _vAllKeys.Add(k);

            foreach (var b in _btns)
            {
                if (b.fingerId < 0) continue;
                if (b.kind == ActKind.LmbHold) wantL = true;
                if (b.kind == ActKind.RmbHold) wantR = true;
                if (b.kind == ActKind.JumpHold) wantJump = true;
                if (b.kind == ActKind.DiveDownHold) wantDive = true;
                if (b.kind == ActKind.HoldId || b.kind == ActKind.JumpHold)
                {
                    Key? k = ResolveActionKey(b.inputAction);
                    if (k.HasValue) _vAllKeys.Add(k.Value);
                }
            }
            if (wantDive) _vAllKeys.Add(Key.LeftCtrl);

            if (wantL != _syncL)
            {
                TouchInputState.SetIdHeld("LMB", wantL);
                TouchInputState.SetKeyHeld(KeyCode.Mouse0, wantL);
                _syncL = wantL;
            }
            if (wantR != _syncR)
            {
                TouchInputState.SetIdHeld("RMB", wantR);
                TouchInputState.SetKeyHeld(KeyCode.Mouse1, wantR);
                _syncR = wantR;
            }
            if (wantJump != _syncJump)
            {
                TouchInputState.SetIdHeld("Jump", wantJump);
                TouchInputState.SetKeyHeld(KeyCode.Space, wantJump);
                _syncJump = wantJump;
            }
            if (wantDive != _syncDive)
            {
                TouchInputState.SetIdHeld("LeftControl", wantDive);
                TouchInputState.SetKeyHeld(KeyCode.LeftControl, wantDive);
                _syncDive = wantDive;
            }

            try
            {
                if (_vKeyboard != null)
                {
                    int kc = _vAllKeys.Count;
                    int kh = 17;
                    foreach (var kk in _vAllKeys) kh = unchecked(kh * 31 + (int)kk);
                    if (kc != _lastSentKeyCount || kh != _lastSentKeyHash)
                    {
                        _lastSentKeyCount = kc;
                        _lastSentKeyHash = kh;
                        var arr = new Key[kc];
                        _vAllKeys.CopyTo(arr);
                        _lastSentKeys = arr;
                        InputSystem.QueueStateEvent(_vKeyboard, new KeyboardState(arr));
                    }
                }
            }
            catch { }

            _mouseLeftHeld = wantL;
            _mouseRightHeld = wantR;
            try
            {
                if (_vMouse != null && (_mouseLeftHeld != _lastMouseL || _mouseRightHeld != _lastMouseR))
                {
                    var st = new MouseState().WithButton(MouseButton.Left, _mouseLeftHeld).WithButton(MouseButton.Right, _mouseRightHeld);
                    InputSystem.QueueStateEvent(_vMouse, st);
                    _lastMouseL = _mouseLeftHeld;
                    _lastMouseR = _mouseRightHeld;
                }
            }
            catch { }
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

                _slotListTmp.Clear();
                _cachedHotbar.GetComponentsInChildren<Slot>(false, _slotListTmp);
                _hotbarRects.Clear();
                foreach (var sl in _slotListTmp)
                {
                    if (sl == null || !sl.gameObject.activeInHierarchy) continue;
                    if (!_cachedHotbar.ContainsSlot(sl)) continue;
                    var rt = sl.transform as RectTransform;
                    if (rt == null) continue;
                    var cv = rt.GetComponentInParent<Canvas>();
                    Canvas rc = cv != null ? cv.rootCanvas : null;
                    Camera cam = (rc != null && rc.renderMode != RenderMode.ScreenSpaceOverlay) ? rc.worldCamera : null;
                    Vector3[] c = _cornersTmp;
                    rt.GetWorldCorners(c);
                    Vector2 min = RectTransformUtility.WorldToScreenPoint(cam, c[0]);
                    Vector2 max = RectTransformUtility.WorldToScreenPoint(cam, c[2]);
                    if (max.x - min.x < 2f) continue;
                    _hotbarRects.Add(new KeyValuePair<int, Rect>(_hotbarRects.Count, Rect.MinMaxRect(min.x, min.y, max.x, max.y)));
                }
                if (_hotbarRects.Count == 0) return -1;
                _hotbarRects.Sort((a, b) => a.Value.center.x.CompareTo(b.Value.center.x));
                for (int i = 0; i < _hotbarRects.Count && i < 10; i++)
                {
                    if (_hotbarRects[i].Value.Contains(screenPos)) return i;
                }
            }
            catch { }
            return -1;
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
                    PortLog.Info("MENU_RMB_CLICK on " + go.name);
                    return;
                }
            }
            catch (Exception ex) { PortLog.Warn("MENU_RMB_CLICK fail " + ex.Message); }
        }


        void CaptureSnapshot(Dictionary<string, LayoutEntry> dst)
        {
            dst.Clear();
            foreach (var b in _btns)
            {
                dst[b.key] = new LayoutEntry
                {
                    key = b.key, ax = b.anchor.x, ay = b.anchor.y,
                    x = b.rt.anchoredPosition.x, y = b.rt.anchoredPosition.y, scale = b.scaleMul
                };
            }
        }

        void ApplySnapshot(Dictionary<string, LayoutEntry> src)
        {
            foreach (var b in _btns)
            {
                LayoutEntry e;
                if (!src.TryGetValue(b.key, out e)) continue;
                ApplyEntry(b, e);
            }
        }

        void ApplyEntry(Btn b, LayoutEntry e)
        {
            b.rt.anchorMin = b.anchor;
            b.rt.anchorMax = b.anchor;
            b.rt.anchoredPosition = new Vector2(e.x, e.y);
            b.scaleMul = e.scale > 0.4f && e.scale < 2.5f ? e.scale : 1f;
            b.rt.localScale = new Vector3(b.scaleMul, b.scaleMul, 1f);
        }

        void SaveLayoutToPrefs()
        {
            var list = new List<LayoutEntry>();
            foreach (var b in _btns)
            {
                list.Add(new LayoutEntry
                {
                    key = b.key, ax = b.anchor.x, ay = b.anchor.y,
                    x = b.rt.anchoredPosition.x, y = b.rt.anchoredPosition.y, scale = b.scaleMul
                });
            }
            var data = new LayoutData { items = list.ToArray() };
            try
            {
                PlayerPrefs.SetString(LayoutPrefsKey, JsonUtility.ToJson(data));
                PlayerPrefs.Save();
            }
            catch (Exception e) { PortLog.Warn("TOUCH_LAYOUT_SAVE_FAIL " + e.Message); }
        }

        void LoadLayout()
        {
            try
            {
                string json = PlayerPrefs.GetString(LayoutPrefsKey, "");
                if (string.IsNullOrEmpty(json)) return;
                var data = JsonUtility.FromJson<LayoutData>(json);
                if (data == null || data.items == null) return;
                var map = new Dictionary<string, LayoutEntry>();
                foreach (var e in data.items) if (e != null && !string.IsNullOrEmpty(e.key)) map[e.key] = e;
                ApplySnapshot(map);
            }
            catch (Exception e) { PortLog.Warn("TOUCH_LAYOUT_LOAD_FAIL " + e.Message); }
        }

        void ResetToDefaultLayout()
        {
            foreach (var b in _btns)
            {
                b.rt.anchorMin = b.anchor;
                b.rt.anchorMax = b.anchor;
                b.rt.anchoredPosition = b.defaultPos;
                b.scaleMul = 1f;
                b.rt.localScale = Vector3.one;
            }
            try { PlayerPrefs.DeleteKey(LayoutPrefsKey); PlayerPrefs.Save(); } catch { }
        }

        public void EnterLayoutEditor()
        {
            if (_editMode) return;
            _editMode = true;
            CaptureSnapshot(_preEditSnapshot);
            _mouseLeftHeld = false;
            _mouseRightHeld = false;
            _lmbPulseTimer = 0f;
            _rmbPulseTimer = 0f;
            _joyFinger = -1;
            _lookFinger = -1;
            TouchInputState.ResetAllInput();
            _selectedBtn = null;
            if (_editorRoot != null) _editorRoot.SetActive(true);
            PortLog.Info("TOUCH_LAYOUT_EDITOR open");
        }

        void ExitLayoutEditor(bool saveChanges)
        {
            if (!_editMode) return;
            if (saveChanges) SaveLayoutToPrefs();
            else ApplySnapshot(_preEditSnapshot);
            _editMode = false;
            _dragBtn = null;
            _selectedBtn = null;
            if (_editorRoot != null) _editorRoot.SetActive(false);
            RefreshContext();
            PortLog.Info("TOUCH_LAYOUT_EDITOR close saved=" + saveChanges);
        }


        int _dragFinger = -1;

        void BuildEditorUI()
        {
            _editorRoot = new GameObject("TouchEditorUI", typeof(RectTransform));
            var ert = _editorRoot.GetComponent<RectTransform>();
            ert.SetParent(_canvasRt, false);
            ert.anchorMin = Vector2.zero;
            ert.anchorMax = Vector2.one;
            ert.offsetMin = ert.offsetMax = Vector2.zero;

            var dimGo = new GameObject("Dim", typeof(RectTransform), typeof(Image));
            var drt = dimGo.GetComponent<RectTransform>();
            drt.SetParent(ert, false);
            drt.anchorMin = Vector2.zero;
            drt.anchorMax = Vector2.one;
            drt.offsetMin = drt.offsetMax = Vector2.zero;
            var dimg = dimGo.GetComponent<Image>();
            dimg.sprite = _roundRectSprite;
            dimg.color = new Color(0f, 0f, 0f, 0.30f);
            dimg.raycastTarget = false;
            // 层级：Dim(0) < PlayUI(1) < TouchEditorUI(2)，游戏按钮永远画在半透明遮罩之上
            drt.SetParent(_canvasRt, false);
            drt.SetAsFirstSibling();

            MakeTextHint(ert);

            MakeEditorPanelBtn(ert, "save", "保存布局", new Vector2(-330f, 92f), new Vector2(150f, 70f), true);
            MakeEditorPanelBtn(ert, "cancel", "取消", new Vector2(-160f, 92f), new Vector2(130f, 70f), false);
            MakeEditorPanelBtn(ert, "reset", "恢复默认", new Vector2(10f, 92f), new Vector2(150f, 70f), false);
            MakeEditorPanelBtn(ert, "bigger", "放大", new Vector2(180f, 92f), new Vector2(130f, 70f), false);
            MakeEditorPanelBtn(ert, "smaller", "缩小", new Vector2(350f, 92f), new Vector2(130f, 70f), false);

            _editorRoot.SetActive(false);
        }

        void MakeTextHint(Transform parent)
        {
            Text hint = MakeText(parent, Vector2.zero, new Vector2(1200f, 46f), "拖动按钮摆位置 · 选中后可放大缩小 · 摆好点【保存布局】", 25);
            var hrt = hint.rectTransform;
            hrt.anchorMin = hrt.anchorMax = new Vector2(0.5f, 1f);
            hrt.anchoredPosition = new Vector2(0f, -30f);
        }

        void MakeEditorPanelBtn(Transform parent, string action, string label, Vector2 pos, Vector2 size, bool gold)
        {
            Vector2 aBC = new Vector2(0.5f, 0f);
            var go = new GameObject("Ed_" + action, typeof(RectTransform), typeof(Image));
            var rt = go.GetComponent<RectTransform>();
            rt.SetParent(parent, false);
            rt.anchorMin = rt.anchorMax = aBC;
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.anchoredPosition = pos;
            rt.sizeDelta = size;
            var img = go.GetComponent<Image>();
            img.sprite = _roundRectSprite;
            img.type = Image.Type.Sliced;
            img.color = gold ? ColPressed : ColPanel;
            img.raycastTarget = false;
            Text t = MakeText(rt, Vector2.zero, size, label, 25);
            if (gold) t.color = ColDark;
            _editorBtns.Add(new EditorBtn { action = action, rt = rt, bg = img, text = t });
        }

        void HandleEditorInput()
        {
            foreach (var b in _btns)
            {
                b.rimImg.color = (b == _selectedBtn) ? ColPressed : (b.accent ? ColAccentRim : ColRim);
                b.rt.localScale = Vector3.one * b.scaleMul;
            }

            bool dragAlive = false;
            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                Vector2 p = t.position;
                if (_dragBtn != null && t.fingerId == _dragFinger)
                {
                    if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                    {
                        _dragBtn = null;
                        _dragFinger = -1;
                    }
                    else
                    {
                        dragAlive = true;
                        Vector2 delta = (p - _dragLastScreen) / Mathf.Max(0.2f, _canvas.scaleFactor);
                        _dragLastScreen = p;
                        _dragBtn.rt.anchoredPosition += delta;
                    }
                }

                if (t.phase == TouchPhase.Began)
                {
                    bool hitEd = false;
                    foreach (var eb in _editorBtns)
                    {
                        if (HitRect(eb.rt, p, 1.06f))
                        {
                            RunEditorAction(eb.action);
                            hitEd = true;
                            break;
                        }
                    }
                    if (hitEd || _editMode == false) continue;

                    foreach (var b in _btns)
                    {
                        if (b.isShown && HitRect(b.rt, p, 1.04f))
                        {
                            _dragBtn = b;
                            _dragFinger = t.fingerId;
                            _dragLastScreen = p;
                            _selectedBtn = b;
                            break;
                        }
                    }
                }
            }
            if (!dragAlive && Input.touchCount == 0) { _dragBtn = null; _dragFinger = -1; }
        }

        void RunEditorAction(string action)
        {
            switch (action)
            {
                case "save": ExitLayoutEditor(true); break;
                case "cancel": ExitLayoutEditor(false); break;
                case "reset": ResetToDefaultLayout(); break;
                case "bigger":
                    if (_selectedBtn != null)
                    {
                        _selectedBtn.scaleMul = Mathf.Clamp(_selectedBtn.scaleMul * 1.1f, 0.6f, 2.0f);
                        _selectedBtn.rt.localScale = Vector3.one * _selectedBtn.scaleMul;
                    }
                    break;
                case "smaller":
                    if (_selectedBtn != null)
                    {
                        _selectedBtn.scaleMul = Mathf.Clamp(_selectedBtn.scaleMul * 0.9f, 0.6f, 2.0f);
                        _selectedBtn.rt.localScale = Vector3.one * _selectedBtn.scaleMul;
                    }
                    break;
            }
        }
    }
}
