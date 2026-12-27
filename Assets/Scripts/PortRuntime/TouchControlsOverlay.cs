using System;
using System.Collections.Generic;
using System.Globalization;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.LowLevel;
using UnityEngine.UI;

namespace RaftPort
{
    /// <summary>
    /// 原版风格极简触屏控制层（半透明暗底 + 细描边圆形/圆角感按钮 + 简洁键位短标签）。
    /// - UI 纯显示（raycastTarget=false），直接通过 Input.touches 做多点触控命中与 fingerId 跟踪，
    ///   不依赖游戏 EventSystem / InputSystemUIInputModule 配置，支持多指同时摇杆+滑视角+按键。
    /// - 菜单打开时自动开启 simulateMouseWithTouches（原版 UGUI 按钮/输入框可直接点按并唤起系统软键盘）；
    ///   回到游戏后自动关闭，防止拖动摇杆/视角触发误攻击。
    /// - 三路输入同时注入：MyInput identifier、CustomInputConfig KeyCode、以及从游戏自身绑定反查 Key 的 InputSystem 虚拟键盘/鼠标。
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

        class TouchBtn
        {
            public string label;
            public string id;             // MyInput identifier
            public KeyCode keyCode = KeyCode.None; // 附加 KeyCode 脉冲（用于菜单开关等）
            public string inputAction;    // 用于自动反查键盘绑定的 InputAction 名
            public int special;           // 0 普通, 1 左键鼠标, 2 右键鼠标, 3 暂停, 4 收起/展开切换, 5 AutoRun 开关
            public RectTransform rt;
            public Image fill;
            public Text text;
            public int fingerId = -1;
            public bool isToggle;
            public bool toggledOn;
            public float w, h;            // 参考分辨率尺寸
        }

        Canvas _canvas;
        RectTransform _canvasRt;
        Font _font;
        Sprite _circleSprite;
        Sprite _ringSprite;

        RectTransform _joyBase;
        RectTransform _joyKnob;
        Image _joyBaseImg;
        int _joyFinger = -1;
        Vector2 _joyAxis;

        RectTransform _lookArea;
        int _lookFinger = -1;
        Vector2 _lookLastPos;

        readonly List<TouchBtn> _buttons = new List<TouchBtn>();
        readonly List<TouchBtn> _collapsible = new List<TouchBtn>();
        TouchBtn _hideBtn;
        bool _collapsed;

        Keyboard _vKeyboard;
        Mouse _vMouse;
        readonly HashSet<Key> _vKeys = new HashSet<Key>();
        Key[] _lastSentKeys = new Key[0];
        bool _lastMouseLeft, _lastMouseRight;
        bool _mouseLeftHeld, _mouseRightHeld;
        readonly Dictionary<string, Key> _actionKeyCache = new Dictionary<string, Key>();

        static readonly Color ColBg = new Color(0.08f, 0.11f, 0.14f, 0.52f);
        static readonly Color ColBgActive = new Color(0.78f, 0.86f, 0.88f, 0.72f);
        static readonly Color ColText = new Color(0.95f, 0.96f, 0.94f, 0.92f);
        static readonly Color ColTextActive = new Color(0.06f, 0.09f, 0.12f, 0.95f);

        void Awake()
        {
            try
            {
                BuildSpritesAndFont();
                BuildCanvas();
                BuildLayout();
                TouchInputState.MoveAxis = Vector2.zero;
                try { _vKeyboard = InputSystem.AddDevice<Keyboard>("TouchVirtualKeyboard"); } catch { }
                try { _vMouse = InputSystem.AddDevice<Mouse>("TouchVirtualMouse"); } catch { }
                PortLog.Info("TOUCH_OVERLAY init ok buttons=" + _buttons.Count);
            }
            catch (Exception e)
            {
                Debug.LogError("[TouchOverlay] Awake error: " + e);
            }
        }

        void BuildSpritesAndFont()
        {
            _font = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf");
            if (_font == null) _font = Resources.GetBuiltinResource<Font>("Arial.ttf");

            const int S = 96;
            // 实心圆（带抗锯齿边缘）
            var texC = new Texture2D(S, S, TextureFormat.RGBA32, false);
            texC.wrapMode = TextureWrapMode.Clamp;
            var px = new Color[S * S];
            float r = S * 0.5f - 1f;
            Vector2 c = new Vector2(S * 0.5f - 0.5f, S * 0.5f - 0.5f);
            for (int y = 0; y < S; y++)
                for (int x = 0; x < S; x++)
                {
                    float d = Vector2.Distance(new Vector2(x, y), c);
                    float a = Mathf.Clamp01(r - d + 0.5f);
                    px[y * S + x] = new Color(1, 1, 1, a);
                }
            texC.SetPixels(px); texC.Apply();
            _circleSprite = Sprite.Create(texC, new Rect(0, 0, S, S), new Vector2(0.5f, 0.5f));

            // 细描边圆环
            var texR = new Texture2D(S, S, TextureFormat.RGBA32, false);
            texR.wrapMode = TextureWrapMode.Clamp;
            for (int y = 0; y < S; y++)
                for (int x = 0; x < S; x++)
                {
                    float d = Vector2.Distance(new Vector2(x, y), c);
                    float a = Mathf.Clamp01(r - d + 0.5f) * Mathf.Clamp01(d - (r - 3f) + 0.5f);
                    px[y * S + x] = new Color(1, 1, 1, a);
                }
            texR.SetPixels(px); texR.Apply();
            _ringSprite = Sprite.Create(texR, new Rect(0, 0, S, S), new Vector2(0.5f, 0.5f));
        }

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

        RectTransform MakeCircleImg(string name, Transform parent, Vector2 pos, Vector2 size, Color color, bool ring)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Image));
            var rt = go.GetComponent<RectTransform>();
            rt.SetParent(parent, false);
            rt.anchorMin = rt.anchorMax = new Vector2(0, 0);
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.anchoredPosition = pos;
            rt.sizeDelta = size;
            var img = go.GetComponent<Image>();
            img.sprite = ring ? _ringSprite : _circleSprite;
            img.color = color;
            img.raycastTarget = false;
            return rt;
        }

        RectTransform MakeLabel(string name, Transform parent, Vector2 pos, Vector2 size, string content, int fontSize)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Text));
            var rt = go.GetComponent<RectTransform>();
            rt.SetParent(parent, false);
            rt.anchorMin = rt.anchorMax = new Vector2(0, 0);
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.anchoredPosition = pos;
            rt.sizeDelta = size;
            var t = go.GetComponent<Text>();
            t.font = _font;
            t.text = content;
            t.fontSize = fontSize;
            t.fontStyle = FontStyle.Bold;
            t.alignment = TextAnchor.MiddleCenter;
            t.color = ColText;
            t.raycastTarget = false;
            t.horizontalOverflow = HorizontalWrapMode.Overflow;
            t.verticalOverflow = VerticalWrapMode.Overflow;
            return rt;
        }

        void MakeBtn(string label, Vector2 pos, Vector2 size, string id = null, int special = 0, string inputAction = null, bool collapsible = true, KeyCode keyCode = KeyCode.None, bool toggle = false)
        {
            var rt = MakeCircleImg("Btn_" + label, _canvasRt, pos, size, ColBg, false);
            MakeCircleImg("Rim", rt, Vector2.zero, size, new Color(0.9f, 0.95f, 0.95f, 0.38f), true);
            var txtRt = MakeLabel("Txt", rt, Vector2.zero, size, label, Mathf.RoundToInt(Mathf.Min(size.x, size.y) * 0.30f));
            var b = new TouchBtn
            {
                label = label, id = id, special = special, inputAction = inputAction, keyCode = keyCode,
                rt = rt, fill = rt.GetComponent<Image>(), text = txtRt.GetComponent<Text>(),
                w = size.x, h = size.y, isToggle = toggle
            };
            _buttons.Add(b);
            if (collapsible) _collapsible.Add(b);
        }

        void BuildLayout()
        {
            // 左下虚拟摇杆（圆心 210,205，半径 128）
            _joyBase = MakeCircleImg("JoyBase", _canvasRt, new Vector2(210, 205), new Vector2(256, 256), ColBg, false);
            _joyBaseImg = _joyBase.GetComponent<Image>();
            MakeCircleImg("JoyRim", _joyBase, Vector2.zero, new Vector2(256, 256), new Color(0.92f, 0.95f, 0.95f, 0.35f), true);
            _joyKnob = MakeCircleImg("JoyKnob", _canvasRt, new Vector2(210, 205), new Vector2(100, 100), new Color(0.9f, 0.94f, 0.95f, 0.55f), false);

            // 右半屏透明滑视角区域（位置放最底层，仅作坐标参考不依赖射线）
            var lookGo = new GameObject("LookZone", typeof(RectTransform));
            _lookArea = lookGo.GetComponent<RectTransform>();
            _lookArea.SetParent(_canvasRt, false);
            _lookArea.anchorMin = _lookArea.anchorMax = new Vector2(0, 0);
            _lookArea.pivot = new Vector2(0.5f, 0.5f);
            _lookArea.anchoredPosition = new Vector2(1920f * 0.72f, 540);
            _lookArea.sizeDelta = new Vector2(1920f * 0.56f, 1080);

            // 右下主操作区（简洁字母标签，贴合原版键位命名）
            MakeBtn("E", new Vector2(1760, 220), new Vector2(166, 166), "Interact", 0, "Interact");       // 交互
            MakeBtn("LMB", new Vector2(1550, 195), new Vector2(154, 154), null, 1, null);                   // 左键：使用/攻击/放置
            MakeBtn("RMB", new Vector2(1760, 420), new Vector2(134, 134), "RMB", 2, null);                  // 右键：取消/副手
            MakeBtn("JMP", new Vector2(1545, 385), new Vector2(138, 118), "Jump", 0, "Jump");               // 跳跃
            MakeBtn("TAB", new Vector2(1345, 175), new Vector2(122, 100), "Inventory", 0, "Inventory");     // 背包
            MakeBtn("DROP", new Vector2(1355, 318), new Vector2(112, 92), "Drop", 0, null);                 // 丢弃
            MakeBtn("RUN", new Vector2(1355, 452), new Vector2(112, 92), "AutoRun", 5, null, true, KeyCode.None, true); // 疾跑开关

            // 底部快捷栏 1-8（对应 MyInput Hotbar0..Hotbar7）
            for (int i = 0; i < 8; i++)
            {
                string actionName = "Hotbar" + i;
                MakeBtn((i + 1).ToString(), new Vector2(560 + i * 94, 50), new Vector2(84, 66), actionName, 0, null, true, KeyCode.None, false);
            }

            // 顶角常驻按钮：收起/展开、聊天、暂停（暂停键不折叠，保证随时可暂停）
            _hideBtn = CreateStandaloneBtn("HIDE", new Vector2(100, 1022), new Vector2(130, 62));
            MakeBtn("CHAT", new Vector2(1645, 1020), new Vector2(130, 62), "Chat", 0, null, false);
            MakeBtn("MENU", new Vector2(1835, 1020), new Vector2(148, 68), null, 3, null, false);
        }

        TouchBtn CreateStandaloneBtn(string label, Vector2 pos, Vector2 size)
        {
            var rt = MakeCircleImg("Btn_" + label, _canvasRt, pos, size, ColBg, false);
            MakeCircleImg("Rim", rt, Vector2.zero, size, new Color(0.9f, 0.95f, 0.95f, 0.38f), true);
            var txtRt = MakeLabel("Txt", rt, Vector2.zero, size, label, 24);
            return new TouchBtn { label = label, rt = rt, fill = rt.GetComponent<Image>(), text = txtRt.GetComponent<Text>(), w = size.x, h = size.y };
        }

        static bool HitCircle(RectTransform rt, Vector2 screenPos, float padding = 1.0f)
        {
            var c = new Vector3[4];
            rt.GetWorldCorners(c);
            float cx = (c[0].x + c[2].x) * 0.5f;
            float cy = (c[0].y + c[2].y) * 0.5f;
            float r = Mathf.Max(c[2].x - c[0].x, c[2].y - c[0].y) * 0.5f * padding;
            float dx = screenPos.x - cx, dy = screenPos.y - cy;
            return dx * dx + dy * dy <= r * r;
        }

        bool IsMenuOpen()
        {
            try { return CanvasHelper.ActiveMenu != MenuType.None; }
            catch { return false; }
        }

        void Update()
        {
            // 清理上一帧的边沿事件：本脚本执行顺序 10000（在游戏普通 Update 之后），
            // 在这里清能保证游戏的下一次 Update（order 0）已经完整消费过上一帧的按下/抬起事件。
            TouchInputState.EndFrame();

            try { Input.simulateMouseWithTouches = IsMenuOpen(); } catch { }
            TouchInputState.TickPulses(Time.unscaledDeltaTime);

            // 清理已结束手指的占用
            var activeIds = new HashSet<int>();
            for (int i = 0; i < Input.touchCount; i++) activeIds.Add(Input.GetTouch(i).fingerId);
            if (!activeIds.Contains(_joyFinger)) _joyFinger = -1;
            if (!activeIds.Contains(_lookFinger)) _lookFinger = -1;
            foreach (var b in _buttons) if (!activeIds.Contains(b.fingerId)) { if (!b.isToggle) OnBtnRelease(b); b.fingerId = -1; }
            if (!activeIds.Contains(_hideBtn.fingerId)) { _hideBtn.fingerId = -1; }

            bool menuOpen = IsMenuOpen();

            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                Vector2 p = t.position;

                // 常驻折叠/展开按钮
                if (t.phase == TouchPhase.Began && _hideBtn.fingerId < 0 && HitCircle(_hideBtn.rt, p, 1.15f))
                {
                    _hideBtn.fingerId = t.fingerId;
                    ToggleCollapse();
                    continue;
                }
                if (t.fingerId == _hideBtn.fingerId) continue;

                // 按钮优先判定（游玩和菜单中都可按，例如菜单中点 MENU 关闭暂停）
                bool consumed = false;
                foreach (var b in _buttons)
                {
                    if (!b.rt.gameObject.activeSelf) continue;
                    if (t.phase == TouchPhase.Began && b.fingerId < 0 && HitCircle(b.rt, p, 1.05f))
                    {
                        b.fingerId = t.fingerId;
                        OnBtnPress(b);
                        consumed = true;
                        break;
                    }
                    if (t.fingerId == b.fingerId)
                    {
                        consumed = true;
                        if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                        {
                            b.fingerId = -1;
                            if (!b.isToggle) OnBtnRelease(b);
                        }
                        break;
                    }
                }
                if (consumed) continue;

                if (menuOpen) continue; // 菜单期间剩余触摸交给游戏原生 UI（模拟鼠标）

                // 左下摇杆判定
                if (!menuOpen && _joyBase.gameObject.activeSelf)
                {
                    var jc = new Vector3[4];
                    _joyBase.GetWorldCorners(jc);
                    Vector2 center = new Vector2((jc[0].x + jc[2].x) * 0.5f, (jc[0].y + jc[2].y) * 0.5f);
                    float baseR = (jc[2].x - jc[0].x) * 0.5f;
                    float joyR = baseR * 1.35f;
                    if (t.phase == TouchPhase.Began && _joyFinger < 0 && Vector2.Distance(p, center) <= joyR)
                    {
                        _joyFinger = t.fingerId;
                    }
                    if (t.fingerId == _joyFinger)
                    {
                        if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                        {
                            _joyFinger = -1;
                            _joyAxis = Vector2.zero;
                        }
                        else
                        {
                            Vector2 d = p - center;
                            float maxR = baseR * 0.76f;
                            if (d.magnitude > maxR) d = d.normalized * maxR;
                            _joyAxis = new Vector2(d.x / maxR, d.y / maxR);
                        }
                        _joyKnob.anchoredPosition = new Vector2(210f, 205f) + _joyAxis * 98f;
                        continue;
                    }

                    // 右半屏滑动视角
                    if (p.x >= Screen.width * 0.36f)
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
                                TouchInputState.AddLook(delta.x * 0.55f * (1080f / Screen.height), delta.y * 0.55f * (1080f / Screen.height));
                            }
                        }
                    }
                }
            }

            if (_joyFinger < 0 || menuOpen)
            {
                _joyAxis = Vector2.Lerp(_joyAxis, Vector2.zero, 0.6f);
                if (_joyAxis.sqrMagnitude < 0.0004f) _joyAxis = Vector2.zero;
                _joyKnob.anchoredPosition = new Vector2(210f, 205f) + _joyAxis * 98f;
            }

            TouchInputState.MoveAxis = menuOpen ? Vector2.zero : _joyAxis;
            UpdateVirtualDevices();
        }

        void ToggleCollapse()
        {
            _collapsed = !_collapsed;
            foreach (var b in _collapsible) b.rt.gameObject.SetActive(!_collapsed);
            _joyBase.gameObject.SetActive(!_collapsed);
            _joyKnob.gameObject.SetActive(!_collapsed);
            if (_collapsed)
            {
                _joyAxis = Vector2.zero; TouchInputState.MoveAxis = Vector2.zero;
                foreach (var b in _collapsible) { OnBtnRelease(b); b.fingerId = -1; }
            }
            _hideBtn.text.text = _collapsed ? "UI" : "HIDE";
        }

        void OnBtnPress(TouchBtn b)
        {
            b.fill.color = ColBgActive;
            b.text.color = ColTextActive;
            switch (b.special)
            {
                case 1: _mouseLeftHeld = true; return;
                case 2: _mouseRightHeld = true; return;
                case 3: // 暂停/菜单开关
                    if (!IsMenuOpen()) { TouchInputState.PulseId("UIState"); TouchInputState.PulseKey(KeyCode.Escape); }
                    else { TouchInputState.PulseId("Cancel"); TouchInputState.PulseKey(KeyCode.Escape); }
                    return;
                case 4: return;
                case 5: // AutoRun 开关切换
                    b.toggledOn = !b.toggledOn;
                    TouchInputState.SetIdHeld(b.id, b.toggledOn);
                    return;
            }
            if (!string.IsNullOrEmpty(b.id)) TouchInputState.SetIdHeld(b.id, true);
            if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, true);
            if (b.inputAction != null)
            {
                var k = ResolveActionKey(b.inputAction);
                if (k.HasValue) { b.keyCode = MapToLegacyKeyCode(k.Value); if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, true); }
            }
        }

        void OnBtnRelease(TouchBtn b)
        {
            b.fill.color = ColBg;
            b.text.color = ColText;
            switch (b.special)
            {
                case 1: _mouseLeftHeld = false; return;
                case 2: _mouseRightHeld = false; return;
                case 5: return;
            }
            if (!string.IsNullOrEmpty(b.id)) TouchInputState.SetIdHeld(b.id, false);
            if (b.keyCode != KeyCode.None) TouchInputState.SetKeyHeld(b.keyCode, false);
            // 释放虚拟键盘按键缓存状态
            Key k = ResolveActionKey(b.inputAction);
            if (k.HasValue) _vKeys.Remove(k.Value);
            KeyCode fromId = ResolveKeyCodeForId(b.id);
            if (fromId != KeyCode.None) TouchInputState.SetKeyHeld(fromId, false);
        }

        void UpdateVirtualDevices()
        {
            // 从游戏自身 InputAction 绑定解析当前按住的动作对应的键盘键
            _vKeys.Clear();
            foreach (var b in _buttons)
            {
                bool active = b.isToggle ? b.toggledOn : (b.fingerId >= 0);
                if (!active) continue;
                string actName = b.inputAction;
                if (string.IsNullOrEmpty(actName))
                {
                    if (b.id == "Jump") actName = "Jump";
                    else if (b.id == "Interact") actName = "Interact";
                    else if (b.id == "Inventory") actName = "Inventory";
                }
                if (!string.IsNullOrEmpty(actName))
                {
                    var k = ResolveActionKey(actName);
                    if (k.HasValue) _vKeys.Add(k.Value);
                }
            }
            // 数字键快捷栏同时喂 Digit1..Digit8 给 InputAction 路径
            for (int i = 0; i < 8; i++)
            {
                var hb = _buttons.Find(x => x.label == (i + 1).ToString());
                if (hb != null && hb.fingerId >= 0) _vKeys.Add((Key)((int)Key.Digit1 + i));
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

        static KeyCode MapToLegacyKeyCode(Key k)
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
                case Key.F: return KeyCode.F;
            }
            return KeyCode.None;
        }

        KeyCode ResolveKeyCodeForId(string id)
        {
            switch (id)
            {
                case "Interact": return KeyCode.E;
                case "Inventory": return KeyCode.Tab;
                case "Jump": return KeyCode.Space;
            }
            return KeyCode.None;
        }

        void OnDestroy()
        {
            try { Input.simulateMouseWithTouches = true; } catch { }
            try { if (_vKeyboard != null) InputSystem.RemoveDevice(_vKeyboard); } catch { }
            try { if (_vMouse != null) InputSystem.RemoveDevice(_vMouse); } catch { }
        }
    }
}
