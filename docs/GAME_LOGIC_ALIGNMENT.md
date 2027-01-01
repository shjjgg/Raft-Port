# 游戏逻辑对齐原版审计（PC 1.1.01 → Android）

基准：`4ded89d`（P2：2393 个原版反编译游戏脚本 + 61 个托管引用 DLL）。
审计命令：

```bash
git diff 4ded89d..HEAD -- Assets/Scripts/Game
git diff --name-status 4ded89d..HEAD | grep -v '^A'
```

结论：**原版场景、Prefab、资源、ProjectSettings 游戏参数均未改动**；`Assets/Scripts/Game` 下 30 个文件的差异全部属于下列 4 类"Android/IL2CPP 平台硬性最小适配"，没有新增/删改任何游戏玩法规则、数值、AI、存档格式或 UI 流程。本轮另外回退了 1 处非平台必需的引擎配置偏差（GC 模式）。

## 1. Game 脚本差异逐文件清单（30 个）

### A. Steam 离线守卫（Android 无 steam_api64，Steamworks 未初始化会抛异常/卡加载）

只把 `Steam*` 调用包在 `SteamManager.Initialized` 判断内或改用 `SteamManager.GetSteamID()` 的固定离线 ID `76561197000000001`，其余分支保持原版逻辑。

| 文件 | 改动 | 原因 |
|---|---|---|
| `SteamManager.cs` | 新增 `OfflineSteamID` / `GetSteamID()`；Android 下 `DontDestroyOnLoad` 后置 `m_bInitialized=false` 直接返回，不调 `SteamAPI_Init` | 无 Steam 原生库，避免启动即崩/退出 |
| `Achievement.cs` | `SteamUserStats.GetAchievement` 加 `Initialized` 守卫 | 同上 |
| `AchievementHandler.cs` | `StoreStats` / `ResetAllStats`+`RequestCurrentStats` / `SetAchievement` 加守卫（本地 `achieved` 状态与 `storeStats` 标志仍按原逻辑更新） | 同上 |
| `Settings.cs` | `SteamApps.GetAppBuildId()` 加守卫 | 同上 |
| `RGD_User.cs` / `RGD_Users.cs` / `ChatTextFieldController.cs` / `Cheat.cs` | `SteamUser.GetSteamID()` 改走 `SteamManager.GetSteamID()` 离线兜底 | 同上 |
| `RGD_Settings_Character.cs` | 离线时角色默认名回退 `"Player"`（在线仍 `SteamFriends.GetPersonaName()`） | 同上 |
| `SteamKeyJumper.cs` | 离线时不调 `GetPersonaName()` | 同上 |
| `Helper.cs` | 3 个 `Get*SteamAvatarFromID` 离线返回 `null` | 同上 |
| `JoinGameBoxConsole.cs` / `JoinGame_Selection.cs` / `Lobby.cs` | 好友数量/名称/富状态/头像/邀请/资料页等 Steam 好友接口离线短路 | 同上 |
| `BigPictureInputField.cs` / `TextWriterManager.cs` | `SteamUtils.IsSteamInBigPictureMode()` 前加守卫 | 同上 |
| `Raft_Network.cs` | `RequestCurrentStats` / `ClearRichPresence` / `SessionRequest` / `CloseP2PSessionWithUser` / `InitiateResultSteam` / `ReadP2P_Channel_Connecting` 等加守卫；离线主机/本地玩家 ID 用 `OfflineSteamID` | 同上 |
| `SaveAndLoad.cs` | 4 处 `SteamUser.GetSteamID()` 改走离线兜底；`SteamUserStats.StoreStats()` 加守卫 | 同上 |

### B. Android 文件系统 / 原生库替代（平台硬性）

| 文件 | 改动 | 原因 |
|---|---|---|
| `SaveAndLoad.cs` | 路径分隔符 `"\\"` 改为 `Path.DirectorySeparatorChar`（Android 为 `/`） | Android/Linux 下 `\` 是普通文件名字符，原样拼接会建出字面 `User\User_xxx\Player\` 目录导致存档不可用 |
| `LZ4Unity.cs` | 去掉 `DllImport("lz4unity")`，用纯托管标准 LZ4 block 编解码实现同签名 `Compress/Decompress/CompressBound` | PC 的 `lz4unity.dll` 是 Windows x86_64 原生库，Android ARM64 不存在；格式与标准 LZ4 block 完全互通（已互测，见 §4） |
| `HapticAudio.cs` | WAV 读取从 `File.ReadAllBytes(StreamingAssets/...)` 改为 `PortStreamingAssets.ReadAllBytes(...)`（APK 内走 AssetManager）；读不到时置空样本并 `frequencey=1` | Android StreamingAssets 在 APK 内，不是可直接 File 读取的目录；原版后续解析逻辑保持不变 |
| `GraphicsSettingsBox.cs` | `ApplyCurrentResolutionAndFullscreenMode()` 在 `UNITY_ANDROID && !UNITY_EDITOR` 下直接 `return` | 移动端由系统/全屏表面控制分辨率，PC 分辨率表在手机上调用 `Screen.SetResolution` 会把横屏表面切成竖屏尺寸 |
| `PlayFabMultiplayerManager.cs` | `InitializeImpl()` Android 早退，保持 `NotInitialized` | 无 `PartyWin32` 原生库 |

### C. 触屏输入接入（全部为 OR 叠加，不替换原键鼠/手柄逻辑）

所有改动均保留原 `Input.GetKey*` / 原键位查询作为第一条件，触屏状态只做附加判定。

| 文件 | 改动 |
|---|---|
| `MyInput.cs` | `GetButtonDown/Up/GetButton` 在 Identifier 级追加 `TouchInputState.GetButton*`，键位判定追加 `TouchInputState.KeyDown/KeyUp/KeyHeld` 的 OR；`GetAxis` 在触屏虚拟摇杆有输入时返回模拟量轴（Walk/Strafe），否则完全走原版键位逻辑 |
| `CustomInputConfig.cs` | `Input.GetKeyDown/GetKey` 后 OR `TouchInputState.KeyDown/KeyHeld` |
| `MouseLook.cs` / `ThirdPerson.cs` | 鼠标轴向量加 `TouchInputState.ConsumeLookX/Y()`（触屏划屏视角） |
| `MenuBox.cs` / `NoteBookUI.cs` / `CharacterBox.cs` / `SelectedRecipeBox.cs` | `Input.GetKeyDown(...)` 换成 `TouchInputState.RawGetKeyDown(...)`（内部仍是 `Input.GetKeyDown(k) || 触屏脉冲`） |
| `ChatTextFieldController.cs` / `TextWriterManager.cs` | Escape / KeypadEnter / Return 同样换成 `RawGetKeyDown`（触屏快捷键与软键盘回车） |

### D. 局域网联机（Steam P2P 替代，用户需求）

| 文件 | 改动 | 说明 |
|---|---|---|
| `Raft_Network.cs` | 增加 `lanSessionActive` 路径：`LanOpenRoomOnCurrentWorld` / `LanJoinGame` / `LanSendOne` / `LanBroadcastMessage` / `LanStopSession` 与 `LanTransport.IEventSink` 回调；`SendP2P/RPC/RPCExclude/Platform_LeaveGame/Platform_Shutdown/Update` 仅在 `lanSessionActive` 时走局域网分支；`ParseRemoteMessage` 拆出 `ParseRemoteMessageFromId`，原 PlayFab 调用参数语义不变；`SendWorld` 仅 LAN 会话等待地标加载；LAN 单消息序列化上限 32MB（与 TCP 帧上限一致） | Android 无 Steam 网络；非 LAN 会话（单机/PlayFab）完全按原路径执行 |
| `PortRuntime/LanMenuUI.cs` | 游戏内 LAN 面板同时显示“加入房间”和“开房”；单人世界点“加入”先 `SaveGame` 并 `LeaveGame(..., Lobby, true, force:true)`，等主菜单场景完成加载后再 `LanJoinGame`；失败/超时会重新打开面板并提示 | 主菜单仍不显示 LAN 入口（用户要求）；客户端入口放在进入世界后的 LAN 面板 |
| `PortRuntime/LanTransport.cs` | UDP 游戏包格式改为 `[0x42][senderId][targetId][excludeId][lz4Len][lz4Bytes]`；主机校验发送者后本地投递，并把广播/定向包中继给其他已连接客户端（排除 sender/exclude） | 修复 3 人及以上联机时不可靠消息（移动/同步）无法被主机转发到其他客户端 |
| `PortRuntime/TouchControlsOverlay.cs` | LAN 模态面板打开时隐藏游戏触屏 HUD 并释放/清空全部触屏输入状态，面板关闭后恢复 | 避免 LAN 面板与跳/用/摇杆等屏幕位置重叠时触屏直触层抢占点击导致 UI 点不到或误触发游戏动作 |
| `GameManager.cs` / `GeneralSettingsBox.cs` | `Cursor.SetCursor` 调用加 `Application.platform != RuntimePlatform.Android` 守卫 | Android 无硬件光标，Unity 对非 RGBA32 光标贴图每次调用都报错并产生日志/主线程开销；PC 分支保持原样 |
| `Hotbar.cs` | `ReselectCurrentSlot` 在 `playerNetwork == null || playerNetwork.Inventory == null` 时直接返回 | 真机旧日志显示 `NoteBookUI.SetBookHiddenLate -> Hotbar.ReselectCurrentSlot` 在进入世界初始化阶段抛一次 NRE；仅为加载时序空引用保护，不改变正常流程行为 |

## 2. 原版工程其它部分

- `Assets/Scenes`、Prefab、材质、贴图、音频、`ProjectSettings` 画质/分辨率/帧率参数：未修改（对 `4ded89d` 无 M/D 记录）。
- 新增的 `Assets/Scripts/PortRuntime/*` 为独立移植层（不修改原版脚本）：
  - `RaftOfflineRuntime.cs`：仅日志、横屏锁定（仅在竖屏时纠正，不循环重设）、异步内存维护；**不覆写 vSync / targetFrameRate / backgroundLoadingPriority / QualitySettings**（`ApplyPerformanceTuning` 只打日志）。
  - `TouchControlsOverlay.cs` / `TouchInputState.cs` / `TouchUiClickBridge.cs` / `TouchSettingsInjector.cs`：触屏摇杆、按钮、原版 Hotbar 槽位直触（不重绘快捷栏）、软键盘、按键设置内"自定义按键布局"入口。
  - `LanMenuUI.cs` / `LanTransport.cs`：局域网房间 UI 与 TCP 传输。
  - `FmodAndroidInit.cs` / `PortStreamingAssets.cs`：补调 `org.fmod.FMOD.init(activity)` 注册 Android AssetManager、APK 内 StreamingAssets 读取。
  - `PortLog.cs` / `FmodProbe.cs` / `MenuLightingProbe.cs`：纯观测日志探针（`ApplyMainMenuLightingGuard` 为 `observeOnly`，不修改光照/天空盒/材质参数）。

## 3. 本轮回退的非必要偏差

| 项 | 原值 | 曾改为 | 现恢复 | 原因 |
|---|---|---|---|---|
| `ProjectSettings/ProjectSettings.asset` `gcIncremental` | `0` | `1` | `0` | PC 原版为非增量 GC；Android 运行并不要求改成增量 GC，属于引擎 GC 模式偏差，按"仅最小平台适配"原则回退 |
| `Assets/Editor/RaftBuilder.cs` `PlayerSettings.gcIncremental` | 基线无此行（默认 `false`） | `true`（4cf9096 加入） | `false` | 同上，防止旧构建入口重新写回 |

之前已由 `cdde24d` / `f0475ae` 回退的项（供追溯）：7 个自改游戏脚本恢复原版字节一致、运行时 vSync/targetFrameRate/backgroundLoadingPriority/GC/线程优先级覆写、`KernelEngineTuner`、第三方 Shader/Compute 替换等。

## 4. LZ4 托管替代验证

`LZ4Unity.cs` 的托管 `ManagedCompress/ManagedDecompress` 与 Python `lz4.block` 互测通过：6 组样本（3B 极小、100B 重复、115KB 高重复、200KB 全零、70KB 随机、150KB 低熵混合）——
- 托管压缩 → 托管解压：逐字节一致；
- 托管压缩 → Python `lz4.block.decompress`：逐字节一致；
- Python `lz4.block.compress(store_size=False)` → 托管解压：逐字节一致；
- `CompressBound = input + input/255 + 16` 与原 `LZ4_compressBound` 一致。
