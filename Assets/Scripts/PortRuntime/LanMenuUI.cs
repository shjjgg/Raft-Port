using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

namespace RaftPort
{
    // Native-styled LAN (local Wi-Fi / hotspot offline multiplayer) menu.
    // Entry points:
    //  - Main menu: "局域网联机" button placed below/above native menuButtons (never overlapping native buttons).
    //  - In game: small compact "LAN" pill at top-right (opens room / shows status / close room).
    public class LanMenuUI : MonoBehaviour
    {
        public static LanMenuUI Instance { get; private set; }

        private Canvas _canvas;
        private RectTransform _canvasRt;
        private Font _font;

        private Button _entryMainBtn;
        private RectTransform _entryMainRt;
        private Text _entryMainTxt;
        private float _nextEntryLayoutCheck;

        private Button _entryGameBtn;
        private Text _entryGameTxt;

        private GameObject _panelRoot;
        private Text _statusText;
        private Text _ipText;
        private RectTransform _roomListContent;
        private InputField _ipInput;
        private InputField _roomInput;
        private GameObject _joinSection;
        private GameObject _hostCreateSection;
        private GameObject _runningSection;
        private Text _runningInfoText;

        private readonly List<GameObject> _roomRows = new List<GameObject>();
        private string _selectedRoomIp = "";
        private float _nextRoomListRefresh;
        private string _manualStatus = "";
        private float _statusHoldUntil;
        private bool _pendingJoinAfterLeave;
        private string _pendingJoinIp = "";
        private float _pendingJoinDeadline;

        private static readonly Color ColBg = new Color(0.075f, 0.125f, 0.155f, 0.96f);
        private static readonly Color ColPanel2 = new Color(0.11f, 0.175f, 0.21f, 0.96f);
        private static readonly Color ColBtn = new Color(0.17f, 0.26f, 0.30f, 0.98f);
        private static readonly Color ColBtnHover = new Color(0.25f, 0.36f, 0.40f, 1f);
        private static readonly Color ColGold = new Color(0.88f, 0.78f, 0.55f, 0.95f);
        private static readonly Color ColIvory = new Color(0.96f, 0.94f, 0.88f, 1f);
        private static readonly Color ColSub = new Color(0.76f, 0.80f, 0.80f, 1f);

        void Awake()
        {
            Instance = this;
            try
            {
                _font = FindCjkFont();
                BuildCanvasAndWidgets();
            }
            catch (Exception e)
            {
                PortLog.Error("LAN_UI_BUILD_FAIL " + e);
            }
        }

        static Font FindCjkFont()
        {
            try
            {
                Text[] texts = Resources.FindObjectsOfTypeAll<Text>();
                foreach (var t in texts)
                {
                    if (t == null || t.font == null) continue;
                    if (t.font.HasCharacter('\u5c40') && t.font.HasCharacter('\u57df')) return t.font;
                }
            }
            catch { }
            return Resources.GetBuiltinResource<Font>("Arial.ttf");
        }

        void BuildCanvasAndWidgets()
        {
            GameObject cgo = new GameObject("PortLanCanvas", typeof(RectTransform), typeof(Canvas), typeof(CanvasScaler), typeof(GraphicRaycaster));
            cgo.transform.SetParent(transform, false);
            _canvas = cgo.GetComponent<Canvas>();
            _canvas.renderMode = RenderMode.ScreenSpaceOverlay;
            _canvas.sortingOrder = 32500; // above HUD/touch display, clean modal when open
            CanvasScaler cs = cgo.GetComponent<CanvasScaler>();
            cs.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
            cs.referenceResolution = new Vector2(1920f, 1080f);
            cs.matchWidthOrHeight = 0.5f;
            _canvasRt = cgo.GetComponent<RectTransform>();

            // 1) Main menu entry button
            _entryMainBtn = MakeButton(_canvasRt, "MainMenuLanEntry", "局域网联机", new Vector2(0.5f, 0f), new Vector2(0f, 52f), new Vector2(360f, 74f), OpenPanel, 28);
            _entryMainRt = _entryMainBtn.GetComponent<RectTransform>();
            _entryMainTxt = _entryMainBtn.GetComponentInChildren<Text>();

            // 2) In-game compact LAN pill (top-right)
            _entryGameBtn = MakeButton(_canvasRt, "InGameLanEntry", "联机", new Vector2(0f, 1f), new Vector2(378f, -58f), new Vector2(108f, 58f), OpenPanel, 24);
            var igr = _entryGameBtn.GetComponent<RectTransform>();
            igr.anchorMin = igr.anchorMax = new Vector2(0f, 1f);
            igr.pivot = new Vector2(0.5f, 0.5f);
            igr.anchoredPosition = new Vector2(378f, -58f);
            _entryGameTxt = _entryGameBtn.GetComponentInChildren<Text>();

            // 3) Modal LAN panel
            _panelRoot = new GameObject("LanPanelRoot", typeof(RectTransform), typeof(Image));
            _panelRoot.transform.SetParent(_canvasRt, false);
            var prt = _panelRoot.GetComponent<RectTransform>();
            prt.anchorMin = Vector2.zero; prt.anchorMax = Vector2.one; prt.sizeDelta = Vector2.zero;
            _panelRoot.GetComponent<Image>().color = new Color(0f, 0f, 0f, 0.52f); // dim background + block clicks through

            var box = MakeBox(prt, "LanPanelBox", new Vector2(0.5f, 0.5f), Vector2.zero, new Vector2(1120f, 780f), ColBg, true);
            MakeText(box.transform, "Title", "局域网联机  ·  LAN (同一 Wi-Fi / 热点离线直连)", new Vector2(0f, 1f), new Vector2(32f, -20f), new Vector2(900f, 50f), 28, TextAnchor.MiddleLeft, ColIvory, new Vector2(0f, 1f));
            Button closeBtn = MakeButton(box.transform, "CloseBtn", "×", new Vector2(1f, 1f), new Vector2(-58f, -34f), new Vector2(76f, 60f), ClosePanel, 32);
            var cbrt = closeBtn.GetComponent<RectTransform>();
            cbrt.anchorMin = cbrt.anchorMax = new Vector2(1f, 1f);
            cbrt.anchoredPosition = new Vector2(-32f, -50f);

            _ipText = MakeText(box.transform, "IpLine", "", new Vector2(0f, 1f), new Vector2(32f, -82f), new Vector2(1040f, 34f), 20, TextAnchor.MiddleLeft, ColGold, new Vector2(0f, 1f));
            _statusText = MakeText(box.transform, "StatusLine", "", new Vector2(0f, 1f), new Vector2(32f, -118f), new Vector2(1040f, 34f), 20, TextAnchor.MiddleLeft, ColSub, new Vector2(0f, 1f));

            // Left column: join LAN rooms (main menu flow)
            _joinSection = new GameObject("JoinSection", typeof(RectTransform));
            _joinSection.transform.SetParent(box.transform, false);
            var jsrt = _joinSection.GetComponent<RectTransform>();
            jsrt.anchorMin = new Vector2(0f, 0f); jsrt.anchorMax = new Vector2(0.54f, 1f);
            jsrt.offsetMin = new Vector2(28f, 24f); jsrt.offsetMax = new Vector2(0f, -166f);

            MakeText(_joinSection.transform, "JoinTitle", "1. 查找并加入局域网房间（自动搜索同网段房间）", new Vector2(0f, 1f), new Vector2(0f, 0f), new Vector2(560f, 36f), 22, TextAnchor.MiddleLeft, ColIvory, new Vector2(0f, 1f));

            var listBg = MakeBox(_joinSection.transform, "RoomListBg", new Vector2(0f, 1f), new Vector2(0f, -232f), new Vector2(560f, 240f), ColPanel2, false);
            var lrt = listBg.GetComponent<RectTransform>();
            lrt.anchorMin = lrt.anchorMax = new Vector2(0f, 1f);
            lrt.pivot = new Vector2(0f, 1f);
            lrt.anchoredPosition = new Vector2(0f, -44f);

            var contentGo = new GameObject("Content", typeof(RectTransform), typeof(VerticalLayoutGroup), typeof(ContentSizeFitter));
            contentGo.transform.SetParent(listBg.transform, false);
            _roomListContent = contentGo.GetComponent<RectTransform>();
            _roomListContent.anchorMin = new Vector2(0f, 1f); _roomListContent.anchorMax = new Vector2(1f, 1f);
            _roomListContent.pivot = new Vector2(0.5f, 1f);
            _roomListContent.sizeDelta = new Vector2(0f, 0f);
            var vlg = contentGo.GetComponent<VerticalLayoutGroup>();
            vlg.spacing = 8f; vlg.padding = new RectOffset(10, 10, 10, 10);
            vlg.childControlHeight = true; vlg.childForceExpandHeight = false;
            vlg.childControlWidth = true; vlg.childForceExpandWidth = true;
            contentGo.GetComponent<ContentSizeFitter>().verticalFit = ContentSizeFitter.FitMode.PreferredSize;

            // Manual IP row
            _ipInput = MakeInputField(_joinSection.transform, "IpInput", "输入房主 IP（如 192.168.43.1）", new Vector2(0f, 1f), new Vector2(0f, -308f), new Vector2(360f, 62f), 21);
            MakeButton(_joinSection.transform, "JoinBtn", "加入", new Vector2(1f, 1f), new Vector2(-108f, -308f), new Vector2(186f, 62f), OnClickJoinManualOrSelected, 24);

            MakeText(_joinSection.transform, "Tip", "提示：房主先进入世界并点右上角“联机”开房；你点“加入”时会先保存并退出当前世界，再连接房主。\n两台手机连接同一个 Wi-Fi 或热点即可，无需互联网。", new Vector2(0f, 1f), new Vector2(0f, -382f), new Vector2(560f, 80f), 19, TextAnchor.UpperLeft, ColSub, new Vector2(0f, 1f));

            // Right column: open room on current world + running status
            _hostCreateSection = new GameObject("HostCreateSection", typeof(RectTransform));
            _hostCreateSection.transform.SetParent(box.transform, false);
            var hsrt = _hostCreateSection.GetComponent<RectTransform>();
            hsrt.anchorMin = new Vector2(0.55f, 0f); hsrt.anchorMax = new Vector2(1f, 1f);
            hsrt.offsetMin = new Vector2(12f, 24f); hsrt.offsetMax = new Vector2(-28f, -166f);

            MakeText(_hostCreateSection.transform, "HostTitle", "2. 开启局域网房间", new Vector2(0f, 1f), new Vector2(0f, 0f), new Vector2(440f, 36f), 22, TextAnchor.MiddleLeft, ColIvory, new Vector2(0f, 1f));
            MakeText(_hostCreateSection.transform, "HostHint", "先把世界当单机正常开起来（新世界或读档），再在这里一键开放给局域网好友。不会改动你的世界生成与存档逻辑。", new Vector2(0f, 1f), new Vector2(0f, -46f), new Vector2(430f, 96f), 20, TextAnchor.UpperLeft, ColSub, new Vector2(0f, 1f));
            _roomInput = MakeInputField(_hostCreateSection.transform, "RoomInput", "房间名称", new Vector2(0f, 1f), new Vector2(0f, -168f), new Vector2(430f, 62f), 22);
            _roomInput.text = "Raft LAN";
            MakeButton(_hostCreateSection.transform, "OpenHostBtn", "将当前世界开为局域网房间", new Vector2(0f, 1f), new Vector2(0f, -252f), new Vector2(430f, 74f), OnClickOpenHost, 24);
            MakeText(_hostCreateSection.transform, "HostNote", "开房后此面板会自动收起，点右上角“LAN 房间”可随时查看已连接人数或关闭房间。", new Vector2(0f, 1f), new Vector2(0f, -344f), new Vector2(430f, 90f), 19, TextAnchor.UpperLeft, ColSub, new Vector2(0f, 1f));

            _runningSection = new GameObject("RunningSection", typeof(RectTransform));
            _runningSection.transform.SetParent(box.transform, false);
            var rrt = _runningSection.GetComponent<RectTransform>();
            rrt.anchorMin = new Vector2(0.55f, 0f); rrt.anchorMax = new Vector2(1f, 1f);
            rrt.offsetMin = new Vector2(12f, 24f); rrt.offsetMax = new Vector2(-28f, -166f);

            MakeText(_runningSection.transform, "RunTitle", "局域网状态", new Vector2(0f, 1f), new Vector2(0f, 0f), new Vector2(440f, 36f), 22, TextAnchor.MiddleLeft, ColIvory, new Vector2(0f, 1f));
            _runningInfoText = MakeText(_runningSection.transform, "RunInfo", "", new Vector2(0f, 1f), new Vector2(0f, -48f), new Vector2(430f, 220f), 22, TextAnchor.UpperLeft, ColIvory, new Vector2(0f, 1f));
            MakeButton(_runningSection.transform, "CloseRoomBtn", "关闭连接并返回主菜单", new Vector2(0f, 1f), new Vector2(0f, -310f), new Vector2(430f, 74f), OnClickLeaveSession, 24);
            MakeButton(_runningSection.transform, "HideBtn", "收起面板（回到游戏）", new Vector2(0f, 1f), new Vector2(0f, -404f), new Vector2(430f, 66f), ClosePanel, 22);

            _panelRoot.SetActive(false);
        }

        void Update()
        {
            if (_canvas == null) return;

            // Refresh entry button visibility & main-menu placement
            bool inGame = false;
            try
            {
                inGame = LoadSceneManager.IsGameSceneLoaded
                         && UnityEngine.SceneManagement.SceneManager.GetActiveScene().name != "MainMenuScene";
            }
            catch { }

            if (Time.unscaledTime >= _nextEntryLayoutCheck)
            {
                _nextEntryLayoutCheck = Time.unscaledTime + 0.5f;
                RefreshEntryButtons(inGame);
            }

            // In-game join first leaves the current solo world (saving it) and waits for MainMenuScene,
            // then performs the LAN connect. Main menu has no floating LAN entry (user requirement), so this
            // is the only entry point for a client to join a host.
            if (_pendingJoinAfterLeave)
            {
                if (Time.unscaledTime > _pendingJoinDeadline)
                {
                    _pendingJoinAfterLeave = false;
                    string timeoutIp = _pendingJoinIp;
                    _pendingJoinIp = "";
                    PortLog.Warn("LAN_JOIN_AFTER_LEAVE_TIMEOUT ip=" + timeoutIp);
                    OpenPanel();
                    SetManualStatus("退出当前世界超时，未能连接房主 " + timeoutIp, 15f);
                }
                else
                {
                    bool atMenu = false;
                    try
                    {
                        atMenu = UnityEngine.SceneManagement.SceneManager.GetActiveScene().name == Raft_Network.MenuSceneName
                                 && !LoadSceneManager.IsLoadingScene && !GameManager.IsLeavingGame;
                    }
                    catch { }
                    if (atMenu)
                    {
                        _pendingJoinAfterLeave = false;
                        string ip = _pendingJoinIp;
                        _pendingJoinIp = "";
                        Raft_Network pendingNet = FindObjectOfType<Raft_Network>();
                        if (pendingNet != null)
                        {
                            BeginLanJoin(pendingNet, ip);
                        }
                        else
                        {
                            OpenPanel();
                            SetManualStatus("加入失败：未找到网络管理器", 15f);
                        }
                    }
                }
            }

            // Feed discovery rooms into list when panel open in join section
            if (_panelRoot != null && _panelRoot.activeSelf)
            {
                RefreshPanelStatus(inGame);
                if (_joinSection != null && _joinSection.activeSelf && Time.unscaledTime >= _nextRoomListRefresh)
                {
                    _nextRoomListRefresh = Time.unscaledTime + 1.0f;
                    RebuildRoomList();
                }
            }
        }

        void RefreshEntryButtons(bool inGame)
        {
            bool lanActive = LanTransport.SessionActive;

            // Main menu entry visible when not in game (and layout editor is not running)
            bool layoutEditing = false;
            try { if (TouchControlsOverlay.Instance != null && TouchControlsOverlay.Instance.IsEditingLayout) layoutEditing = true; } catch { }

            bool showMain = false; // 用户要求：主菜单不显示局域网联机按钮，进入游戏后再显示
            if (_entryMainBtn.gameObject.activeSelf != showMain) _entryMainBtn.gameObject.SetActive(showMain);
            if (showMain)
            {
                PositionMainMenuEntry();
            }

            // In-game compact LAN pill: hide while modal panel open to avoid visual overlap
            bool showGame = inGame && (_panelRoot == null || !_panelRoot.activeSelf) && !layoutEditing;
            if (_entryGameBtn.gameObject.activeSelf != showGame) _entryGameBtn.gameObject.SetActive(showGame);
            if (showGame && _entryGameTxt != null)
            {
                _entryGameTxt.text = lanActive ? "联机中" : "联机";
                _entryGameTxt.color = lanActive ? ColGold : ColIvory;
            }
        }

        void PositionMainMenuEntry()
        {
            try
            {
                StartMenuScreen sms = FindObjectOfType<StartMenuScreen>();
                if (sms == null) return;
                var f = typeof(StartMenuScreen).GetField("menuButtons", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance);
                GameObject menuButtons = f != null ? f.GetValue(sms) as GameObject : null;
                if (menuButtons == null || !menuButtons.gameObject.activeInHierarchy)
                {
                    _entryMainRt.anchorMin = _entryMainRt.anchorMax = new Vector2(0.5f, 0f);
                    _entryMainRt.pivot = new Vector2(0.5f, 0.5f);
                    _entryMainRt.anchoredPosition = new Vector2(0f, 56f);
                    return;
                }
                // Find lowest active RectTransform inside menuButtons and place our button below it if room allows
                RectTransform[] rts = menuButtons.GetComponentsInChildren<RectTransform>(false);
                Vector3[] corners = new Vector3[4];
                float minY = float.MaxValue, maxY = float.MinValue;
                bool found = false;
                foreach (var rt in rts)
                {
                    if (rt == null || rt == menuButtons.transform) continue;
                    rt.GetWorldCorners(corners);
                    minY = Mathf.Min(minY, corners[0].y);
                    maxY = Mathf.Max(maxY, corners[1].y);
                    found = true;
                }
                _entryMainRt.anchorMin = _entryMainRt.anchorMax = new Vector2(0.5f, 0f);
                _entryMainRt.pivot = new Vector2(0.5f, 0.5f);
                if (found)
                {
                    // Convert minY/maxY (screen space) to canvas local y via scale factor
                    float scale = _canvasRt.localScale.y <= 0.0001f ? 1f : _canvasRt.localScale.y;
                    float topLocalFromBottom = maxY / scale;
                    // position below menu bottom (local y from bottom edge of screen)
                    float belowY = minY / scale - 50f;
                    if (belowY > 90f)
                    {
                        // pivot center so bottomY - 50 center
                        _entryMainRt.anchoredPosition = new Vector2(0f, belowY);
                    }
                    else
                    {
                        // place above top-most button (measure from top of screen)
                        _entryMainRt.anchorMin = _entryMainRt.anchorMax = new Vector2(0.5f, 1f);
                        float aboveFromTop = (Screen.height - maxY) / scale + 50f;
                        _entryMainRt.anchoredPosition = new Vector2(0f, -aboveFromTop);
                    }
                }
                else
                {
                    _entryMainRt.anchoredPosition = new Vector2(0f, 56f);
                }
            }
            catch { }
        }

        public void OpenPanel()
        {
            try
            {
                if (_panelRoot == null) return;
                _prevSimMouse = Input.simulateMouseWithTouches;
                Input.simulateMouseWithTouches = true;
                _panelRoot.SetActive(true);
                _panelRoot.transform.SetAsLastSibling();
                RefreshPanelSections();
                RefreshPanelStatus(LoadSceneManager.IsGameSceneLoaded);
                RebuildRoomList();
            }
            catch (Exception e)
            {
                PortLog.Warn("LAN_UI_OPEN_FAIL " + e.Message);
            }
        }

        private bool _prevSimMouse;

        public void ClosePanel()
        {
            if (_panelRoot != null && _panelRoot.activeSelf)
            {
                _panelRoot.SetActive(false);
                Input.simulateMouseWithTouches = _prevSimMouse;
            }
        }

        public bool IsPanelOpen { get { return _panelRoot != null && _panelRoot.activeSelf; } }

        void RefreshPanelSections()
        {
            bool lanActive = LanTransport.SessionActive;

            _runningSection.SetActive(lanActive);
            _hostCreateSection.SetActive(!lanActive);
            _joinSection.SetActive(!lanActive);
            if (!lanActive)
            {
                // In-game panel now exposes BOTH join (leaves current solo world first) and open-room.
                _joinSection.GetComponent<RectTransform>().anchorMin = new Vector2(0f, 0f);
                _joinSection.GetComponent<RectTransform>().anchorMax = new Vector2(0.54f, 1f);
                _hostCreateSection.GetComponent<RectTransform>().anchorMin = new Vector2(0.55f, 0f);
                _hostCreateSection.GetComponent<RectTransform>().anchorMax = new Vector2(1f, 1f);
            }
        }

        void RefreshPanelStatus(bool inGame)
        {
            if (_ipText != null)
                _ipText.text = "本机局域网 IP：" + LanTransport.LocalIpAddress + "    |    TCP " + LanTransport.TcpPort + " / UDP " + LanTransport.DiscoveryPort + "," + LanTransport.HostUdpPort;

            string st;
            if (Time.unscaledTime < _statusHoldUntil && _manualStatus.Length > 0)
                st = _manualStatus;
            else if (LanTransport.SessionActive && LanTransport.IsHost)
                st = "状态：已开启局域网房间（" + LanTransport.LastRoomName + "），在线设备数：" + (LanTransport.ConnectedPeerCount + 1) + "/" + LanTransport.MaxPlayers;
            else if (LanTransport.SessionActive && !LanTransport.IsHost)
                st = "状态：已作为客户端加入局域网房间，同步已建立";
            else
                st = "状态：" + (string.IsNullOrEmpty(LanTransport.StatusText) ? "未连接（正在后台搜索局域网房间…）" : LanTransport.StatusText);

            if (_statusText != null) _statusText.text = st;

            if (_runningInfoText != null && LanTransport.SessionActive)
            {
                if (LanTransport.IsHost)
                {
                    _runningInfoText.text = "你是房主。\n房间名：" + LanTransport.LastRoomName + "\n本机 IP（告诉同一 Wi-Fi 下的好友）：" + LanTransport.LocalIpAddress + "\n已连接好友设备数：" + LanTransport.ConnectedPeerCount + "\n\n让好友在主菜单点“局域网联机”即可自动搜到你的房间；搜不到时可手动输入上面的 IP。";
                }
                else
                {
                    _runningInfoText.text = "你是客户端，已通过局域网直连房主。\n正在与房主实时同步世界与玩家数据（TCP 可靠同步 + UDP 移动同步）。\n若长时间未进入世界，可检查网络后点击左下按钮退出重连。";
                }
            }
        }

        void SetManualStatus(string msg, float seconds = 8f)
        {
            _manualStatus = msg;
            _statusHoldUntil = Time.unscaledTime + seconds;
            if (_statusText != null) _statusText.text = msg;
        }

        string _lastRoomListSig;

        void RebuildRoomList()
        {
            if (_roomListContent == null) return;
            if (!LanTransport.DiscoveryRunning && !LanTransport.SessionActive) { try { LanTransport.StartDiscovery(); } catch { } }
            List<LanTransport.LanRoomInfo> rooms = LanTransport.GetRoomsSnapshot();

            var sigSb = new System.Text.StringBuilder(128);
            sigSb.Append(_selectedRoomIp ?? "").Append('#').Append(rooms.Count);
            for (int ri = 0; ri < rooms.Count; ri++)
            {
                var r0 = rooms[ri];
                sigSb.Append('|').Append(r0.Ip).Append(':').Append(r0.Name).Append(':').Append(r0.HostName)
                     .Append(':').Append(r0.Players).Append('/').Append(r0.MaxPlayers);
            }
            string sigNow = sigSb.ToString();
            if (sigNow == _lastRoomListSig) return;
            _lastRoomListSig = sigNow;

            foreach (var g in _roomRows) if (g != null) Destroy(g);
            _roomRows.Clear();

            if (rooms.Count == 0)
            {
                GameObject empty = MakeTextBox(_roomListContent, "EmptyRow", "正在搜索…（请确认另一台手机已进入世界并开启 LAN 房间）", 20, ColSub);
                _roomRows.Add(empty);
                return;
            }
            foreach (var r in rooms)
            {
                string ip = r.Ip;
                string label = r.Name + "  (" + r.HostName + ")\nIP: " + ip + "   人数 " + r.Players + "/" + r.MaxPlayers + (ip == _selectedRoomIp ? "  [已选]" : "");
                Button b = MakeButton(_roomListContent, "Room_" + ip, label, new Vector2(0f, 1f), Vector2.zero, new Vector2(520f, 84f), () =>
                {
                    _selectedRoomIp = ip;
                    if (_ipInput != null) _ipInput.text = ip;
                    SetManualStatus("已选中房间：" + r.Name + "（" + ip + "），点击“加入”连接", 5f);
                    RebuildRoomList();
                }, 20, TextAnchor.MiddleLeft);
                var le = b.gameObject.AddComponent<LayoutElement>();
                le.minHeight = 84f; le.preferredHeight = 84f;
                _roomRows.Add(b.gameObject);
            }
        }

        // ---------------- Button handlers ----------------
        void OnClickOpenHost()
        {
            try
            {
                Raft_Network net = FindObjectOfType<Raft_Network>();
                if (net == null) { SetManualStatus("未找到 Raft_Network 实例，请稍后再试"); return; }
                if (!Raft_Network.IsHost)
                {
                    SetManualStatus("当前不是世界主机，无法把世界开为房间（请以单机世界进入后再开房）");
                    return;
                }
                string roomName = _roomInput != null && !string.IsNullOrEmpty(_roomInput.text) ? _roomInput.text : "Raft LAN";
                bool ok = net.LanOpenRoomOnCurrentWorld(roomName);
                if (ok)
                {
                    PortLog.Stage("LAN_UI_HOST_OPENED", "room=" + roomName);
                    SetManualStatus("局域网房间已开启！点击“收起面板”回到游戏", 10f);
                    RefreshPanelSections();
                    RefreshPanelStatus(true);
                    RebuildRoomList();
                    ClosePanel(); // close automatically so host returns cleanly to game
                }
                else
                {
                    SetManualStatus("开启局域网失败，请查看日志（端口可能被占用）");
                }
            }
            catch (Exception e)
            {
                SetManualStatus("开房异常：" + e.Message, 12f);
                PortLog.Error("LAN_OPEN_HOST_FAIL " + e);
            }
        }

        void OnClickJoinManualOrSelected()
        {
            try
            {
                string ip = _ipInput != null && !string.IsNullOrEmpty(_ipInput.text.Trim()) ? _ipInput.text.Trim() : _selectedRoomIp;
                if (string.IsNullOrEmpty(ip))
                {
                    SetManualStatus("请先点选一个房间，或在输入框中填写房主 IP");
                    return;
                }
                Raft_Network net = FindObjectOfType<Raft_Network>();
                if (net == null) { SetManualStatus("未找到网络管理器"); return; }

                bool inWorld = false;
                try
                {
                    inWorld = LoadSceneManager.IsGameSceneLoaded
                              && UnityEngine.SceneManagement.SceneManager.GetActiveScene().name != Raft_Network.MenuSceneName;
                }
                catch { }
                if (inWorld)
                {
                    // Must unload the current solo world before hosting/joining another world; otherwise
                    // MainScene + 38 landmarks stay loaded and the host handshake is corrupted.
                    _pendingJoinAfterLeave = true;
                    _pendingJoinIp = ip;
                    _pendingJoinDeadline = Time.unscaledTime + 30f;
                    PortLog.Stage("LAN_UI_JOIN_AFTER_LEAVE", "ip=" + ip + " saveHost=" + Raft_Network.IsHost);
                    SetManualStatus("正在保存并退出当前世界，随后连接 " + ip + " …", 30f);
                    ClosePanel();
                    net.LeaveGame(DisconnectReason.SelfDisconnected, SceneName.Lobby, Raft_Network.IsHost, true);
                    return;
                }
                BeginLanJoin(net, ip);
            }
            catch (Exception e)
            {
                SetManualStatus("连接异常：" + e.Message, 12f);
            }
        }

        void BeginLanJoin(Raft_Network net, string ip)
        {
            SetManualStatus("正在连接房主 " + ip + " …", 30f);
            net.LanJoinGame(ip, (ok, msg) =>
            {
                if (ok)
                {
                    SetManualStatus(msg, 15f);
                    ClosePanel();
                }
                else
                {
                    OpenPanel();
                    SetManualStatus("加入失败：" + msg, 15f);
                }
            });
        }

        void OnClickLeaveSession()
        {
            try
            {
                Raft_Network net = FindObjectOfType<Raft_Network>();
                ClosePanel();
                if (net != null)
                    net.LeaveGame(DisconnectReason.SelfDisconnected, SceneName.Lobby, Raft_Network.IsHost, true);
            }
            catch (Exception e)
            {
                PortLog.Error("LAN_LEAVE_FAIL " + e);
            }
        }

        // ---------------- UI factory helpers ----------------
        RectTransform MakeBox(Transform parent, string name, Vector2 anchor, Vector2 pos, Vector2 size, Color col, bool border)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Image));
            go.transform.SetParent(parent, false);
            var rt = go.GetComponent<RectTransform>();
            rt.anchorMin = rt.anchorMax = anchor;
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.sizeDelta = size;
            rt.anchoredPosition = pos;
            go.GetComponent<Image>().color = col;
            go.GetComponent<Image>().raycastTarget = true;
            if (border)
            {
                var outline = go.AddComponent<Outline>();
                outline.effectColor = new Color(0.88f, 0.78f, 0.55f, 0.35f);
                outline.effectDistance = new Vector2(2f, -2f);
            }
            return rt;
        }

        Text MakeText(Transform parent, string name, string content, Vector2 anchor, Vector2 pos, Vector2 size, int fontSize, TextAnchor align, Color col, Vector2 pivot)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Text));
            go.transform.SetParent(parent, false);
            var rt = go.GetComponent<RectTransform>();
            rt.anchorMin = rt.anchorMax = anchor;
            rt.pivot = pivot;
            rt.sizeDelta = size;
            rt.anchoredPosition = pos;
            var t = go.GetComponent<Text>();
            t.font = _font;
            t.text = content;
            t.fontSize = fontSize;
            t.alignment = align;
            t.color = col;
            t.raycastTarget = false;
            t.horizontalOverflow = HorizontalWrapMode.Wrap;
            t.verticalOverflow = VerticalWrapMode.Truncate;
            return t;
        }

        GameObject MakeTextBox(Transform parent, string name, string content, int fontSize, Color col)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Text), typeof(LayoutElement));
            go.transform.SetParent(parent, false);
            var t = go.GetComponent<Text>();
            t.font = _font; t.text = content; t.fontSize = fontSize; t.color = col; t.alignment = TextAnchor.MiddleLeft;
            t.raycastTarget = false;
            go.GetComponent<LayoutElement>().minHeight = 48f;
            return go;
        }

        Button MakeButton(Transform parent, string name, string label, Vector2 anchor, Vector2 pos, Vector2 size, UnityEngine.Events.UnityAction onClick, int fontSize = 24, TextAnchor align = TextAnchor.MiddleCenter)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Image), typeof(Button));
            go.transform.SetParent(parent, false);
            var rt = go.GetComponent<RectTransform>();
            rt.anchorMin = rt.anchorMax = anchor;
            rt.pivot = new Vector2(0.5f, 0.5f);
            rt.sizeDelta = size;
            rt.anchoredPosition = pos;

            var im = go.GetComponent<Image>();
            im.color = ColBtn;
            im.raycastTarget = true;
            im.sprite = GetRoundedSprite();
            im.type = Image.Type.Sliced;
            var outline = go.AddComponent<Outline>();
            outline.effectColor = new Color(0.88f, 0.78f, 0.55f, 0.32f);
            outline.effectDistance = new Vector2(1.5f, -1.5f);

            var b = go.GetComponent<Button>();
            b.targetGraphic = im;
            ColorBlock cb = b.colors;
            cb.normalColor = Color.white;
            cb.highlightedColor = new Color(1.22f, 1.22f, 1.22f, 1f);
            cb.pressedColor = new Color(0.85f, 0.85f, 0.85f, 1f);
            cb.selectedColor = Color.white;
            b.colors = cb;
            if (onClick != null) b.onClick.AddListener(onClick);

            var tgo = new GameObject("Label", typeof(RectTransform), typeof(Text));
            tgo.transform.SetParent(go.transform, false);
            var trt = tgo.GetComponent<RectTransform>();
            trt.anchorMin = Vector2.zero; trt.anchorMax = Vector2.one;
            trt.offsetMin = new Vector2(10f, 2f); trt.offsetMax = new Vector2(-10f, -2f);
            var t = tgo.GetComponent<Text>();
            t.font = _font != null ? _font : Resources.GetBuiltinResource<Font>("Arial.ttf");
            t.text = label; t.fontSize = fontSize; t.color = ColIvory; t.alignment = align;
            t.raycastTarget = false;
            t.horizontalOverflow = HorizontalWrapMode.Wrap;
            t.verticalOverflow = VerticalWrapMode.Truncate;
            return b;
        }

        InputField MakeInputField(Transform parent, string name, string placeholder, Vector2 anchor, Vector2 pos, Vector2 size, int fontSize)
        {
            var go = new GameObject(name, typeof(RectTransform), typeof(Image), typeof(InputField));
            go.transform.SetParent(parent, false);
            var rt = go.GetComponent<RectTransform>();
            rt.anchorMin = rt.anchorMax = anchor;
            rt.pivot = new Vector2(0f, 1f);
            rt.sizeDelta = size;
            rt.anchoredPosition = pos;
            var im = go.GetComponent<Image>();
            im.color = new Color(0.05f, 0.09f, 0.11f, 0.96f);
            im.sprite = GetRoundedSprite();
            im.type = Image.Type.Sliced;

            var textGo = new GameObject("Text", typeof(RectTransform), typeof(Text));
            textGo.transform.SetParent(go.transform, false);
            var trt = textGo.GetComponent<RectTransform>();
            trt.anchorMin = Vector2.zero; trt.anchorMax = Vector2.one;
            trt.offsetMin = new Vector2(14f, 6f); trt.offsetMax = new Vector2(-14f, -6f);
            var t = textGo.GetComponent<Text>();
            t.font = _font != null ? _font : Resources.GetBuiltinResource<Font>("Arial.ttf");
            t.fontSize = fontSize; t.color = ColIvory; t.alignment = TextAnchor.MiddleLeft; t.supportRichText = false;

            var phGo = new GameObject("Placeholder", typeof(RectTransform), typeof(Text));
            phGo.transform.SetParent(go.transform, false);
            var prt2 = phGo.GetComponent<RectTransform>();
            prt2.anchorMin = Vector2.zero; prt2.anchorMax = Vector2.one;
            prt2.offsetMin = new Vector2(14f, 6f); prt2.offsetMax = new Vector2(-14f, -6f);
            var ph = phGo.GetComponent<Text>();
            ph.font = t.font; ph.fontSize = fontSize; ph.fontStyle = FontStyle.Italic; ph.color = new Color(0.65f, 0.7f, 0.72f, 0.7f); ph.alignment = TextAnchor.MiddleLeft;

            var input = go.GetComponent<InputField>();
            input.textComponent = t;
            input.placeholder = ph;
            input.targetGraphic = im;
            input.characterLimit = 64;
            return input;
        }

        private static Sprite _roundedSprite;
        static Sprite GetRoundedSprite()
        {
            if (_roundedSprite != null) return _roundedSprite;
            const int size = 32, radius = 10;
            Texture2D tex = new Texture2D(size, size, TextureFormat.RGBA32, false);
            tex.wrapMode = TextureWrapMode.Clamp;
            Color[] px = new Color[size * size];
            for (int y = 0; y < size; y++)
            {
                for (int x = 0; x < size; x++)
                {
                    float dx = Mathf.Max(radius - x - 0.5f, 0f, x + 0.5f - (size - radius));
                    float dy = Mathf.Max(radius - y - 0.5f, 0f, y + 0.5f - (size - radius));
                    float dist = Mathf.Sqrt(dx * dx + dy * dy);
                    float a = Mathf.Clamp01(radius + 0.5f - dist);
                    px[y * size + x] = new Color(1f, 1f, 1f, a);
                }
            }
            tex.SetPixels(px);
            tex.Apply();
            _roundedSprite = Sprite.Create(tex, new Rect(0, 0, size, size), new Vector2(0.5f, 0.5f), 100f, 0, SpriteMeshType.FullRect, new Vector4(12f, 12f, 12f, 12f));
            return _roundedSprite;
        }
    }
}
