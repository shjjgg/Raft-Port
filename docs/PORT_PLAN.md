> **【历史归档声明 · 当前不生效】** 本文描述的“资产与代码分离、CI 只编代码、美术走离线有损 AssetBundle”路线已被现行 `offline-full` 分支方案取代。现行硬要求为：**40 个场景与完整原版资产全部内嵌进单个完全离线 APK，安装后零网络下载，保留原贴图分辨率**，详见根目录 `README.md` 与 `.github/workflows/offline-full-apk.yml`。以下内容仅保留作架构演进背景，请勿按此方案改包或拆包。

# 【已归档】Raft → Android 移植方案 v2（推翻重建版）

版本：v2 · 2026-12-26
基线资源：`Raft.rar`（本轮上传的「资源2」，25 个分卷拼合后解压）
状态：**推翻旧工程重来**。新仓库 `shjjgg/Raft-Port`（旧仓库已不存在），旧方案文档与本方案冲突处一律以本方案为准。

---

## 1. 为什么推翻，以及新的效率原则

旧工程（IL2CPP 线，跑了 100+ 轮构建）的教训有三条：

1. **把 7.3GB 美术资产全塞进 Unity 工程**：991 张纹理、3000+ 材质、40 个场景每次 CI 都要重新导入/压缩，首轮构建 60–75 分钟，迭代成本极高。
2. **拿 CI 当调试器**：每改一行就推一次，等 1 小时看结果。
3. **全靠手工重建与台账**：YAML/材质/Shader 逐条补，问题越滚越多，自动化程度低。

新方案的四条硬原则：

| 原则 | 做法 |
|---|---|
| **资产与代码分离** | CI 只编译代码（分钟级）；美术/场景/材质/Shader 离线打成 Android AssetBundle，产物走 GitHub Release |
| **本地先验证再推** | 本地有同版本 Unity 2021.3.45f2（`/home/user/unityci2021` 镜像 rootfs，可 chroot）；CI 只做验证过的提交 |
| **构建自带体检** | 每次构建产出 `Evidence/*.json` + 运行日志，随 artifact 上传，减少来回问日志 |
| **有损编码控体积** | 纹理 ASTC（有损）、音频 Vorbis（有损）、能降分辨率的降分辨率；不追求无损搬运 PC 原始资产 |

---

## 2. 资源基线（本轮实测）

| 项 | 值 |
|---|---|
| 压缩包 | 分卷 ZIP 25 卷（`z01`–`z24` + `.zip`，共 2.57GB）→ `Raft.rar`（2.57GB）→ 解压 **7.77GB / 357 文件** |
| 游戏 | Raft（Redbeet Interactive，Steam appid `648800`，版本号 `1.1.01`） |
| 引擎 | **Unity 2021.3.45f2**（`globalgamemanagers` 实测），官方版，**非团结** |
| 脚本后端 | PC 原版是 **Mono x64**（`MonoBleedingEdge` 8.9MB + `Raft_Data/Managed` 151 个 DLL；`Assembly-CSharp.dll` 3.21MB） |
| 场景 | `level0`–`level39` 共 **40 个** + `sharedassets0`–`sharedassets36` |
| StreamingAssets | 150MB：`Data.rgd`（物品/配方数据）、`MasterBank.bank`、`MasterBank.strings.bank`、`VO_*.bank` ×3、`Haptics/` |
| 体积大头 | `sharedassets0.assets.resS` 1.7GB、`sharedassets35/36` ~700MB、`resources.assets.resS` 514MB |
| 与旧副本比对 | `Raft.exe`、`Assembly-CSharp.dll`、`globalgamemanagers`、`app.info`、`Data.rgd` 的 MD5 **完全一致** → 同一版本 |

> 解包工具链备注：分卷 ZIP 需按 `z01..z24+.zip` 顺序拼接后解压；该 RAR5 只有 7-Zip 25.01 能解（已装 `/home/user/tools/7z/7zz`），系统自带 `unar 1.10.1` 和 `libarchive 3.6` 均报错。
> 解压位置：`/home/user/RaftRes2/extract/Raft`。

---

## 3. 技术架构

```
┌────────── 资产层（离线做，低频） ───────────────────────────┐
│ PC 原始数据 7.3GB                                           │
│   ├─ AssetRipper 导出工程（已有 /home/user/arproj，7.6GB）    │
│   ├─ 2394 个反编译 .cs 源码（Assembly-CSharp）               │
│   ├─ 场景 240 / 材质 3054 / 纹理 7800 / Mesh 9416 / Shader 214│
│   ├─ 纹理 → ASTC 有损；音频 → Vorbis 有损；丢弃无关/LOD 资产   │
│   └─ Unity 2021.3.45f2 -batchmode -buildTarget Android       │
│          └→ raft_core.bundle + raft_level1..39.bundle        │
│             → GitHub Release（assets-v1 分卷）                 │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌────────── APK 层（GameCI，每次提交，5–20 分钟） ────────────┐
│ 仓库 shjjgg/Raft-Port：只有代码 + 配置 + 工具（<100MB）        │
│  game-ci/unity-builder@v4 · unityVersion: 2021.3.45f2        │
│  反编译游戏脚本 + PortRuntime 移植层 + RaftBuilder            │
│   → IL2CPP / ARM64 / Vulkan-only / minSdk 26 / targetSdk 33  │
│   → build/Android/Raft.apk + Evidence/build_report.json      │
└─────────────────────────────────────────────────────────────┘
                          ↓
运行时：APK 启动 → RaftBoot 解析 bundle 目录（OBB 或 app 私有目录）→ 加载 bundle → 进 level0/level1
```

**为什么 APK 不直接装资产**：APK 里只有代码 + IL2CPP 运行时，预计 100–200MB；美术放 bundle / OBB，更新资产不用重编 IL2CPP，也不用重装 APK。

**为什么仍是 IL2CPP**：Unity 官方 Android ARM64 没有 Mono 播放器（Mono 只有 32 位 armeabi-v7a，现代设备基本淘汰）。GameCI 只能出 IL2CPP → 走 IL2CPP + ARM64 + Vulkan-only。

---

## 4. GitHub GameCI 流水线

- 仓库：`shjjgg/Raft-Port`（新建，public）
- Unity 版本：`2021.3.45f2`，已确认 Docker Hub 存在镜像 `unityci/editor:ubuntu-2021.3.45f2-android-3`
- 需要在新仓库 **Settings → Secrets → Actions** 添加：

| Secret | 说明 |
|---|---|
| `UNITY_LICENSE` | Unity 个人版 `.ulf` 内容（必须含 2021.3.45f2 授权） |
| `UNITY_EMAIL` | Unity 账号邮箱 |
| `UNITY_PASSWORD` | Unity 账号密码 |

  > GitHub 的 secret 不能跨仓库读取；`Stacklands-Port` 里 2026-11-20 设过同名 secret，需要在新仓库重新填一次。

- Workflow：`.github/workflows/android-apk.yml`
  - 触发：`push main` + `workflow_dispatch`；同分支并发取消旧任务
  - `game-ci/unity-builder@v4` → `buildMethod: RaftPort.EditorTools.RaftBuilder.Build`
  - 参数：`targetPlatform: Android`、`androidExportType: androidPackage`、`buildsPath: build`、`buildName: Raft`
  - 缓存 `Library`（key 含 Unity 版本 + Assets/Packages/ProjectSettings 哈希）
  - timeout 120 分钟；上传 `build/**/*.apk` + `Evidence/**`
  - 失败即退出码 1（RaftBuilder 里 `EditorApplication.Exit(1)`，不出现假绿）

- 第二个 workflow（P3 阶段加）：`android-bundles.yml`，仅手动触发，用同版本 Unity 打 AssetBundle → 上传 Release，不占日常构建时间。

---

## 5. 资产「有损编码」口径

| 类型 | 处理 | 说明 |
|---|---|---|
| 纹理（7800 张 / 3.6GB） | **ASTC 6x6**（按需 8x8） | 有损块压缩，GPU 直接采样，安卓原生支持；UI/字体图集可 ASTC 4x4 保清晰 |
| 贴图降分辨率 | 非核心 ≤ 1024，超大场景贴图 2048 上限 | 先按引用数/尺寸分级，不一律死压 |
| 音频（4 个 FMOD bank + VO） | **Vorbis q4–q5**（有损） | VO 可降采样到 32–44.1k；bank 里未压缩 PCM 转 Vorbis |
| Mesh（9416 个 / 2GB） | 顶点属性精简 + 量化（Low 压缩） | 不走有损形态破坏，只压数值精度 |
| 场景/材质/Shader | 不压缩，文本/二进制原样 | Shader 需反编译重建后再进 bundle |
| 动画 | 关键帧精度从 1e-5 降到 1e-3（可选项） | 按收益决定 |

目标体积：APK ≤ 300MB（代码+il2cpp+主菜单资源），bundle/OBB 分卷 ≤ 1.2GB。

---

## 6. 移植层改动清单（最小侵入）

| 模块 | 改动 |
|---|---|
| Steamworks.NET | Android 下全桩：`SteamManager` 短路、`GetSteamID` 返回 Nil、成就/统计 no-op、`steam_appid` 不读 |
| FMOD | 放 `libfmod.so` / `libfmodstudio.so`（arm64）进 `Assets/Plugins/Android`；bank 从 StreamingAssets 读取 |
| 存档/路径 | 统一走 `Application.persistentDataPath`（`/sdcard/Android/data/com.redbeet.raft.port/files`） |
| 触摸输入 | `PortInput`：虚拟鼠标 + UGUI raycast（沿用 `activeInputHandler: 2`） |
| 日志 | `PortLog` 双写 logcat + `files/logs/raft.log`，`## STAGE` 打点，超 4MB 轮转（已落地） |
| TMP 字体 | 从 PC 包直导 LiberationSans SDF 等资产，手写兼容 shader（旧经验） |
| Shader 分级 | A 档核心 1:1（水面/地形/天空/植被/后处理）；B 档近似；C 档替身（不粉红、不报错） |
| Manifest | 按需网络（Steam 桩掉后可关）、应用私有目录存储；横屏锁定 |

---

## 7. 阶段与验收（里程碑）

| 阶段 | 内容 | 验收标准 | 状态 |
|---|---|---|---|
| P0 资源核验 | 解包、比对、解包工具链 | 版本/校验通过（§2） | ✅ 本轮完成 |
| P1 空壳流水线 | 新仓库 + GameCI workflow + 空壳 APK（RaftBoot 打日志） | Actions 绿，APK 可装，启动后 `raft.log` 出现 `## STAGE BOOT` | ✅ 完成（首次构建 7m41s，APK 15.0MB） |
| P2 代码合入 | 导入 2393 个反编译脚本 + 原 managed DLL 作引用（FMOD/Steamworks/PlayFab/Netcode/TMP/InputSystem 等）+ 编译通过 | 0 error；APK 体积 < 250MB；CI 缓存命中后 ≤ 15 分钟 | ✅ 完成（run 51964116354，CI 0 error/3 warning，APK 34.4MB，il2cpp.so 65MB，metadata 13MB） |
| P3 资产 bundle | 离线构建 core + level0/1 bundle（ASTC 有损） | 主菜单有图有字可点 | ⏳ core bundle 已产出（见 §10），待 P4 读入验证 |
| P4 level1 | 读 bundle 进世界 | `SCENE_LOADED=level1`，海水+岛屿可见，30 分钟不崩 | ⬜ |
| P5 全量 + 瘦身 | level2–39、全部 Shader 分级、OBB/分卷 | 全关卡可进，APK ≤ 300MB，bundle 分卷可下载 | ⬜ |

每轮固定动作：
1. 改动 → 本地/CI 构建 → 看 `Evidence/build_report.json`
2. 真机装 APK → 取 `raft.log`（无需用户手动回传，日志在 app 私有目录）
3. 确认一个断点修掉才进下一轮；**不做没验证的提交**

---

## 8. 风险与预案（来自旧账，不重踩）

| 风险 | 预案 |
|---|---|
| 反编译脚本引用的第三方库（FMODUnity、Steamworks、Sirenix、PlayFab 等）缺桩 | 只做编译所需的最薄桩；优先查原 DLL 是否可作 managed 插件直接引用 |
| Shader 是 D3D11 编译产物、没有 ShaderLab 源码 | 按引用数分级：只对 A 档做 HLSL 反编译 1:1，其余用替身 —— 不再追求 2898 材质全量手工重建 |
| CI 首次构建慢 | 资产不进 APK 工程，Library 小；缓存命中后 5–20 分钟 |
| Unity 许可证失效 | 三个 secret 填入后首轮验证；若 `.ulf` 过期需重新激活 |
| 资产 bundle 与脚本类名绑定失败 | 脚本与 bundle 同一次 commit 生成、同一 `assets-v1` 标签绑定，禁止跨版本混用 |
| 有损压缩导致画面偏差 | ASTC 6x6 + 关键 UI 4x4，与 PC 对照抽检 |

---

## 9. 本轮交付与下一步

- 新仓库已建：`shjjgg/Raft-Port`（public）。P1 已完成：GameCI 首次构建成功，secret 三个就位（许可证自 `Stacklands-Port` 复用，临时分支导出后已删除）。
- P2 已落地：`Assets/Scripts/Game/`（2393 个反编译 .cs，含 Party/UltimateWater/I2/MeshCombine/Knife/EZCameraShake/Graphy 等自带命名空间）+ `Assets/Plugins/`（61 个原 managed DLL 作编译引用；x86_64 原生 DLL 不带入）。
  - 本地 Roslyn（unsafe）编译 **0 error**，2855 warning（hiding/obsolete/未赋值字段，不阻断）。
  - 已修：`Raft_Network.cs` 的 `System.Web.HttpUtility` → `System.Net.WebUtility`；删除 `Properties/AssemblyInfo.cs`。
  - 运行时桩（Steam 短路、FMOD arm64 so、Party/PlayFab 断网）留到 P3/P4 接资产时再补，P2 只保证编译链路。
- 日志落点：`Application.persistentDataPath/logs/raft.log`（即 `/sdcard/Android/data/com.redbeet.raft.port/files/logs/raft.log`），4MB 轮转。
---

## 10. P3 进展记录（原生库 / 声音 / bundle）

### 原生库与声音（FMOD 2.02.15）
- 来源：fmod.com 账号登录后下载官方 `fmodstudio20215.unitypackage`（2.02.15 Unity Verified，与游戏 `fmodstudio.dll` 版本串 `2.2.15 (build 134211)` 一致）。
- 已入库（`Assets/Plugins/FMOD/platforms/android/lib/`，均带原 PluginImporter meta，Android ARM64）：
  `arm64-v8a/libfmod.so`（1.16MB）、`arm64-v8a/libfmodstudio.so`（1.11MB）、`arm64-v8a/libresonanceaudio.so`（0.83MB）、`fmod.jar`（10KB）。
- 设置资产：从导出工程 `Assets/Resources/` 取回 `FMODStudioSettings.asset` + 15 个 `FMODStudioSettingsPlatform*.asset`（Resources.Load 按名加载，GUID 闭包扫不到）。
  其中 `FMODStudioSettingsPlatform.asset`（identifier `2fea114e74ecf3c4f920e1d5cc1c4c40` = FMOD `PlatformAndroid`）`active: 0 → 1`，其余继承 `default`。
  `BanksToLoad` = MasterBank, MasterBank.strings, VO_logs_english, VO_npc_english, VO_olof_english。
- bank：`MasterBank.bank` 97MB + VO×3 21MB + `MasterBank.strings.bank` + `Data.rgd` 打包 121MB → GitHub Release **audio-v1**（`fmod_banks.tar.gz`），APK workflow 构建前拉到 `Assets/StreamingAssets/`（`versioning: None` 关掉 unity-builder 的脏树版本校验）。Haptics/*.wav 32MB 暂不带。

### 其他 PC x86_64 原生 DLL 处置
| DLL | 处置 |
|---|---|
| steam_api64.dll | `SteamManager.Awake` 加 `#if UNITY_ANDROID && !UNITY_EDITOR` 短路（离线运行，不 Quit） |
| lz4unity.dll | `LZ4Unity.cs` 改为纯托管标准 LZ4 block 编解码（API 不变），本地往返 + 与参考 lz4 双向互操作通过 |
| PartyWin32.dll / PartyXboxLiveWin32.dll | 仅进多人 PlayFab 网络路径，单机不触发；缺库时仅在这些调用处 DllNotFound，后续按需做 `PlayFabMultiplayerManager` 断网桩 |
| gvraudio.dll / resonanceaudio.dll | 由 FMOD 包 `libresonanceaudio.so` 覆盖（FMODUnityResonance.dll 走 `resonanceaudio`） |
| lib_burst_generated.dll | Unity Burst 在 IL2CPP 构建时自生成，不需要 |

### bundle 构建（android-bundles.yml）
- 资产：`assets-v1` Release 分卷 `core_v1.tar.gz.part-aa/ab`（主菜单闭包 5416 文件 / 1774MB）→ 解包到 `Assets/`。
- 镜像 `unityci/editor:ubuntu-2021.3.45f2-android-3` 内：从 `UNITY_LICENSE` 提取序列号 → `unity-editor -serial … -projectPath /tmp/BlankProject` 激活 → `Unity -batchmode -nographics -projectPath … -executeMethod RaftPort.EditorTools.RaftBundleBuilder.BuildCore`（`timeout 5400`，日志 `tail -F` 实时流出）。
- 产物：`build/Android/bundles/raft_core.bundle` + `Evidence/bundle_report.json` → artifact `raft-core-bundle`。
- 状态：run 51976011070（commit 9d95920）构建中（ASTC 压缩 1114 张贴图耗时较长）。

### bundle 卡死根因与修复（2026-12-27）
- 现象：run 51976011070 的 Build 步骤 46 分钟不出结果，实时日志已涨到 ~490MB。
- 读进行中日志的方法：`gh api repos/<o>/<r>/actions/jobs/<job_id>/logs -H "Range: bytes=<off>-<end>"`。
- 根因：Unity 2021.3 导入 `Assets/MonoBehaviour/MonoBehaviour_102.asset` 时进入死循环：
  `NativeFormatImporter::EndImport → PersistentManager::ReadAndActivateObjectThreaded → "Do not use ReadObjectThreaded on scene objects!"`
  这类资产共 88 个（全是 `I2.Loc.LocalizeTarget_UnityUI_Text` 的 ScriptableObject 实例），`mTarget` 指向 `MainMenuScene.unity` 里的 UI Text。
- 修法：`tools/fix_scene_ref_monobehaviours.py` 把 88 个资产的 `mTarget` 改 `{fileID: 0}`；运行时 I2 `LocalizeTarget<T>.IsValid()` 会 `GetComponent<T>()` 自动重绑，行为不变。
- 资产分卷已重打包并覆盖上传到 Release `assets-v1`（part-aa 524,288,000 / part-ab 410,491,541），重新触发 bundle 构建。

### bundle 首次成功（2026-12-27，run 51983422398 · commit 91e7568）
- Build 步骤：激活 40s → 工程导入 ~8min（1114 贴图 ASTC 6x6 + 344 动画）→ `BuildAssetBundles` 3m13s → exit 0。
- 产物：`build/Android/bundles/raft_core.bundle` **610,301,736 字节**（582MB）+ `.manifest`（38KB）+ `Evidence/bundle_report.json`（`{"name":"raft_core.bundle","size":610301736,"deps":[]}`），artifact `raft-core-bundle`（580MB）。
- 日志中 `BuildReporting::LogRecordedErrorsToConsole` 记录到若干 `NullReferenceException`（Bundle 构建内记录型错误，不阻断产出）；后续进 P4 读入时按缺失/粉红材质逐项修。
- 下一步（P4）：APK 端把 `raft_core.bundle` 作为 OBB/外置资产下载（不进 APK，APK 保持 ~152MB）；`RaftBoot`/`SceneLoader` 从 bundle 载入 `MainMenuScene` 并做 `SCENE_LOADED=MainMenu` 日志打点。

### P4 首版（2026-12-27，commit fb53f4e · run 51989378576）
- 仓库改动：
  - `Assets/Scripts/PortRuntime/RaftBundleBootstrap.cs`：启动后检查 `persistentDataPath/bundles/raft_core.bundle`（期望 610,301,736 字节）→ 缺失/不完整用 UnityWebRequest + Range 断点续传下载（CDN 优先 `aka.doubaocdn.com/s/rHKnEklNm0`，GitHub Release `bundles-v1` 回退；服务端忽略 Range 返回 200 时清分片重下）→ `AssetBundle.LoadFromFile` → `SceneManager.LoadSceneAsync("Assets/_Scenes/Semih/Latest/MainMenuScene.unity")`；打点 `BUNDLE_CHECK/BUNDLE_DL/BUNDLE_DL_PROGRESS/BUNDLE_READY/BUNDLE_LOADED/SCENE_LOADING/SCENE_LOADED`。
  - 游戏完整 `Resources/`（23MB / 2140 资产：TMP Settings、I2Languages、TMP shader、fonts & materials、iitems、dialoguedata…）合入仓库 `Assets/Resources/` → 进 APK 的 resources（Resources.Load 才能命中）。
  - `Assets/link.xml`：Assembly-CSharp + 61 个插件 DLL 全部 `preserve="all"`（APK 里没有场景直接引用游戏脚本，否则 IL2CPP 会裁剪 MonoBehaviour 类）。
  - `RaftBuilder`：`forceInternetPermission = true`（首次启动要下 bundle）。
  - 预检：MainMenuScene 里 128 个 m_Script GUID 全部能在仓库脚本/插件 meta 中解析。
- bundle 产物已上传 Release **bundles-v1**（raft_core.bundle 610,301,736 + manifest + bundle_report.json + SHA256SUMS；sha256 `bb30c82f…`），并上传豆包 CDN。
- APK：`Raft-Port-P4-bundle-load.apk`（163,436,700 字节）：libfmod/libfmodstudio/libresonanceaudio + 5 个 bank + FMODStudioSettings + TMP Settings/I2Languages 均在包内；libil2cpp 67.7MB（link.xml 生效后变大 ~2.6MB）。
- 待真机验证：`raft.log` 中 `## STAGE BUNDLE_DL_PROGRESS` → `BUNDLE_READY` → `BUNDLE_LOADED` → `SCENE_LOADED`；缺失 shader 的材质预计粉红，按 P5 Shader 分级处理。

### P4.1 真机日志（vivo V2571A / Adreno 735 / Vulkan）分析与修复
- 用户上传 `raft.zip`（`files/logs/raft.log`）显示：BOOT 正常 → BUNDLE_CHECK 不存在 → CDN 下载 610,301,736 字节约 25s → BUNDLE_READY → BUNDLE_LOADED assets=0 → SCENE_LOADED MainMenuScene active=MainMenuScene roots=6 → 心跳 40fps → 用户 13s 后 APP_PAUSE。日志里没有任何报错。
- 诊断：`assets=0` 是 `GetAllAssetNames()` 不返回场景资产（改为记录 `GetAllScenePaths()` 并用其返回值作首选加载路径）；roots=6（原场景 14 个根）是 Settings/SteamManager/Raft_Network 等单例 Awake 里 `DontDestroyOnLoad` 把自己挪出活动场景，属预期，快照会打出根对象名单确认；无报错是因为 PortLog 之前只记显式打点，没接 `Application.logMessageReceivedThreaded`，引擎/脚本异常、缺失脚本、Shader 报错全部丢失。
- 修复（本版）：
  1. `PortLog`：接入 `Application.logMessageReceivedThreaded`，`[UI]/[UW]/[UE]` 把 Unity 全量日志+堆栈落进 `raft.log`（防递归、单条截断、4MB 不截断现场）。
  2. `RaftBundleBootstrap`：记录 `scenes=/scenePath0=`；场景候选路径 `bundle 返回路径 → Assets/_Scenes/... → MainMenuScene`；`SCENE_LOADED` 后跑 `PostSceneDiagnostics`：t0/t1.5/t5/t8/t20 快照（场景 rootNames、sceneCount、Camera.main 状态/clearFlags/背景/cullingMask、Canvas 列表 renderMode/order/cam、GraphicRaycaster、EventSystem），并在 8s、20s `ScreenCapture.CaptureScreenshot` 到 `files/screens/menu_t8s.png`、`menu_t20s.png`。
  3. `tools/compile_check.sh`：本地 Roslyn 编译检查 PortRuntime。
- 待下一步：装新 APK 后再传 `logs/raft.log` + `screens/menu_t8s.png`。

### P4.2 修复 log 与横屏（2026-12-27，commit 待定）
依据用户回传 P4.1 两轮日志（07:57 竖屏 1080x2244、07:58 横屏 2250x1080 共 7.8MB）：
1. **日志刷屏 / 10 秒 76k 行**：`PortLog.OnUnityLog` 增加同 key 5 秒折叠限流（`Dictionary<string,int> _lastMs/_foldCount`，key=级别+消息前 160 字，被折叠条数附在下次输出后，字典 >600 清空）。
2. **强制横屏**：`RaftBuilder.Configure()` 设 `defaultInterfaceOrientation=AutoRotation`，仅允许 LandscapeLeft/Right；`RaftBoot.Awake()` 再设 `Screen.autorotateToPortrait=false` 等并 `Screen.orientation=AutoRotation`（失败打 `ORIENT_FAIL`），BOOT 行打印 `orient= screen=WxH`。
3. **`Invalid pass number (n) for Graphics.Blit` ×~9000**：AssetRipper 导出的 `Assets/Resources/shaders/` 全部是 `DummyShaderTextExporter` 单 pass 占位。用官方 PostProcessing v1 源码（GitHub）替换 14 个 PostFX shader + 14 个 cginc + `EyeHistogram.compute`；用 TextMeshPro 3.0.6 essential resources 替换 11 个 TMP shader + 4 个 `TMPro*.cginc`（正确大小写）。`tools/restore_real_shaders.py` 可重放。
4. **FMOD `NullReferenceException` ×436 + `RuntimeManager.Start` NRE**：`Settings.PopulatePlatformsFromAsset()` 用 `Resources.LoadAll<Platform>("FMODStudioSettings")` 找子资产，AssetRipper 把它们拆成独立文件且 Android 平台 `active: 0` → `FindCurrentPlatform()` 返回 null。`tools/merge_fmod_settings.py` 合并为 `FMODStudioSettings.asset` 内 16 个 `!u!114` 子文档，Android `active=1`、LiveUpdate off、SpeakerMode 3、VC 128、RC 32、AUTODETECT；删除 15 个 `FMODStudioSettingsPlatform*.asset(.meta)`。
5. **`DllNotFoundException: steam_api64` ×220**：`tools/gen_steam_stub.py` 从 `com.rlabrecque.steamworks.net.dll` 提取 935 个 `SteamAPI_*/SteamInternal_*` 符号生成 C 桩，NDK 27 `aarch64-linux-android26-clang` 编译为 `Assets/Plugins/AndroidSteam/libs/arm64-v8a/libsteam_api64.so`（Android ARM64 启用）。
6. **`DllNotFoundException: PartyWin32` ×1**：`PlayFabMultiplayerManager.InitializeImpl()` 开头 `#if UNITY_ANDROID && !UNITY_EDITOR` 早退保持 NotInitialized。
7. **`shader is missing / Shader.Find null`（Hidden/BlitAdd、Sandbox/VolumetricLight、UltimateWater/Spectrum/Water Spectrum 等）**：`Assets/Shader/` 从完整导出拷入 107 个 `.shader`+meta；`RaftBuilder.EnsureAlwaysIncludedShaders()` 在 `Configure()` 里通过 SerializedObject 把 `Assets/Shader` 下全部 shader 追加进 `GraphicsSettings.m_AlwaysIncludedShaders`（去重、失败只 Warn）。
8. 已知遗留：`ripples - depth/simulation/velocity.shader`、`translate.shader` 仍为占位；23 个 UltimateWater 可选特性 shader（Caustics/Particles/Spray/Raindrops 等）不在导出中，按需在 P5 处理；TMP/PostFX 官方版本与游戏 DLL 的一致性待真机验证。
- 同步改 `android-bundles.yml`：解包资产包后再 `git checkout -- Assets/Resources/shaders Assets/Shader`，确保 bundle 用仓库内真实 shader 而非资产包内的占位版。

### P4.3 真机二轮日志修复（2026-12-27，commit 待定）
依据用户回传 P4.2 日志（`files/logs/raft.log` 26.8KB，横屏 2250x1080）：
- 已验证：横屏生效（`orient=Landscape`）、日志折叠生效（26.8KB vs 上轮 3.6MB）、FMOD NRE 消失、`steam_api64`/`PartyWin32` DllNotFound 消失、PostFX/TMP 占位 shader 不再刷屏。
- 残留问题与处理：
  1. **`InvalidOperationException: Steamworks is not initialized`（折叠 166/222 次）**：SteamManager 安卓短路只置 `m_bInitialized=false`，但游戏脚本仍直接访问 `SteamUser.GetSteamID()`/`SteamNetworking.IsP2PPacketAvailable()`，被 `InteropHelp.TestIfAvailableClient` 抛异常。`SteamManager` 新增 `OfflineSteamID` 常量与 `GetSteamID()` 离线兜底；`SaveAndLoad`/`RGD_User`/`RGD_Users` 的 SteamID 改走兜底；`Raft_Network.ReadP2P_Channel_Connecting()` 未初始化时早退；`PlayFabManager.GetSteamAuthTicket()` 未初始化返回空串。
  2. **`Called to quick or not logged on`**：来自 `PlayFabManager.Start()` 的 else 分支 `Debug.LogError`，离线时改为普通 Info 日志（跳过 Steam 登录路径）。
  3. **FMOD `EventNotFoundException`（3 次）**：`RuntimeManager.IsInitialized` 已正常、bank 列表含 5 个 bank；新增 `FmodProbe`（反射调 `RuntimeManager.HasBankLoaded`）在启动 4s 上报 `FMOD_PROBE initialized=... MasterBank=loaded/missing ...`，下一轮据此区分“bank 未加载”还是“事件 GUID 不匹配”。
  4. **`Invalid pass number` 残留**：`Sandbox/VolumetricLight` pass 4、`Hidden/BilateralBlur` pass 2/3/12、Unknown material pass 4 —— 均为占位 1-pass 自定义 shader，按 `docs/SHADER_PLAN.md` 走 P5 直译链。
- bundle 重建（run 52029463120，18m37s）：内嵌官方 PostFX/TMP 真实 shader，新 bundle **610,371,114 字节**（sha256 `403872c0…`），Release **bundles-v2** + 豆包 CDN `DJjUqegL0t`；`RaftBundleBootstrap.BundleSize` 与 `BundleUrls` 已切到 v2。

### P4.3 二轮日志跟进（2026-12-27，commit 待定）
依据 P4.3 真机日志（52.5KB）：
- `FMOD_PROBE initialized=False` 且 5 个 bank 全 missing：探针当时未触发 RuntimeManager 懒初始化；已改为反射访问 `StudioSystem` 强制初始化，4s/12s 各打一条并捕获初始化异常。
- 二进制核对：3 个失败事件 GUID 都在 `MasterBank.bank` 内（多种字节序），即事件本身存在，运行时没加载到 MasterBank。`Settings.LoggingLevel=0(NONE)` 会把 `DebugLogException/Error/Warning` 全部静默，bank 加载失败的异常被吞掉；已置 `LoggingLevel=1(ERROR)`，下一轮日志应能看到 `BankLoadException` 的 bankPath 与 RESULT。
- 残留 Steam 异常：`Settings.Start() → SteamApps.GetAppBuildId()`，已按 `SteamManager.Initialized` 短路。
- 仍待 P5：UltimateWater 占位 shader 报错（`Depth Copy` pass index、`Utilities/Blur (Subsurface Scattering)`、`Foam/Global`、`Spectrum/Water Spectrum`、`Invalid kernelIndex 6 < 0` 即 compute shader 缺失）、`Sandbox/VolumetricLight`、`Hidden/BilateralBlur`、Unknown material。

### P4.3.2（2026-12-27，commit 待定）— FMOD bank 加载根因修复
依据 P4.3.1 真机日志（41KB）：`FMOD_PROBE initialized=True`，但 `BankLoadException: [FMOD] Could not load bank 'file:///android_asset/MasterBank.bank' : ERR_FILE_NOTFOUND`，随后 `VCANotFoundException: vca:/master`、EventNotFound 全是 bank 未加载的连带。
- 根因：`Assets/Plugins/FMODUnity.dll` 是 PC 构建产物（DLL 内无 `org.fmod`/`AndroidJavaClass`/`com.unity3d.player` 字符串），`RuntimeManager.Initialize()` 里的 `#if UNITY_ANDROID && !UNITY_EDITOR` 代码块（`org.fmod.FMOD.init(activity)` + EnforceLibraryOrder）**没有被编译进 DLL**。而 `PlatformAndroid.GetBankFolder()` 返回 `file:///android_asset`，该路径要靠 Java 层 `org.fmod.FMOD.gContext` 提供的 AssetManager 才能读 APK 内 bank；未初始化 → native 按普通文件打开失败。
- 修复：新增 `Assets/Scripts/PortRuntime/FmodAndroidInit.cs`，在 `RaftBoot.Awake()` 里用 `AndroidJavaClass` 取 `UnityPlayer.currentActivity` 并调用 `org.fmod.FMOD.init(activity)`（fmod.jar 内 `init(Context)` 只保存 gContext 并注册耳机广播，`getAssetManager()` 供 native 取 AssetManager），失败打 `FMOD_JAVA_INIT_FAIL`；成功打 `FMOD_JAVA_INIT ok`。`tools/compile_check.sh` 加 `-define:UNITY_ANDROID` + `UnityEngine.AndroidJNIModule.dll` 以本地编译校验该分支。
- 另修：`Raft_Network.Start()` 的 `SteamUserStats.RequestCurrentStats()` 按 `SteamManager.Initialized` 短路（上轮唯一 Steam 残留异常）。
- 待验证：`FMOD_JAVA_INIT ok`、`FMOD_PROBE[t4/t12]` 5 个 bank 全 loaded、EventNotFound / VCA / BankLoadException 消失。

### P4.3.3（2026-12-27，commit 待定）— 竖屏翻转兜底 + 菜单 Steam 名短路
依据 raft4.zip（P4.3.2 真机日志，36KB）：
- **FMOD 已修复**：`FMOD_JAVA_INIT ok`，两次探针 5 个 bank（MasterBank / strings / VO_logs / VO_npc / VO_olof）全部 `loaded`；EventNotFound、VCANotFound、BankLoadException 全部消失。
- 残留非渲染错误 1 条：`SteamFriends.GetPersonaName()`（`RGD_Settings_Character.get_Name` ← `CharacterBox.Open` ← `StartMenuScreen.LateStart`）未初始化抛 InvalidOperationException。
- 方向：t0 为 2250x1080 横屏，t1.5 / t5 被翻成 1260x2750 竖屏；manifest `screenOrientation=fullUser(11)`，运行时 AutoRotation 未挡住竖屏。
- 修复：
  1. `RGD_Settings_Character.Name` getter 与 `SteamKeyJumper.Start` 按 `SteamManager.Initialized` 短路，未初始化回退 "Player" / STEAMKEY。
  2. RaftBuilder `defaultInterfaceOrientation=LandscapeLeft`（manifest 锁定横屏）；RaftBoot 运行时 `Screen.orientation=LandscapeLeft`，Update 检测到竖屏/高>宽时再次拉回。
- 渲染残留（P5 直译链，非阻塞）：UltimateWater（Spectrum/Depth Copy/Utilities Blur/Foam Global）、Hidden/BilateralBlur、Sandbox/VolumetricLight、Unknown material、kernelIndex 6<0 计算着色器缺失。

### P4.3.4（2026-12-27，commit 待定）— 角色换装 NRE 判空 + 横屏定时再强制 + 版本号打点
依据 raft5.zip（P4.3.3 真机日志，36KB）：
- Steam 初始化异常已消失；FMOD 5 bank 保持 loaded。
-  latent NRE 暴露：上一版 Name getter 短路后，`CharacterBox.Open` 继续走到 `TabButton_ColorScheme.ApplyColorScheme()`，`characterFromIndex.modelPrefab` 断连（伴随 UI 警告 "Can't find sprite from soCharacter in character box"），访问 `.outfits` 抛 NullReferenceException。
- 方向：t0 2250x1080 横屏，t1.5/t5 仍报 1260x2750 竖屏（manifest 已锁 landscape=0，运行时单次兜底未挡住）。
- 修复：
  1. `ApplyColorScheme` 全链判空（characterBox / SO / modelPrefab / outfits / tabGroupCharacter / outfit 元素），try-catch 兜底。
  2. RaftBoot 每 0.5s 无条件再置 `Screen.orientation=LandscapeLeft`，并重关竖屏 autorotate。
  3. BOOT 日志补 `Application.version`，便于确认真机安装的是哪一版 APK。
- 待观察：角色 SO 的 modelPrefab 断连（角色预览/换装素材缺失），列入 P5 资产完整性审计；其余残留仍为 P5 shader 直译链。

### P4.3.5（2026-12-27，commit 待定）— 定位并修掉竖屏尺寸根因：Settings 启动时 SetResolution
依据 raft6.zip（P4.3.4 真机日志，36KB）：
- NRE 已消失；FMOD 5 bank loaded；`version=1.1.01` 确认装的是 P4.3.4。
- 方向：t0 2250x1080 横屏，t1.5/t5 仍被切成 1260x2750。
- **根因链路**：`Settings.Start()` → `StartBoxes()` → `GraphicsSettingsBox.Load(settings)` → `LoadResolutionAndFullscreenMode` → `ApplyCurrentResolutionAndFullscreenMode` → `Screen.SetResolution(...)`。移动端按 `Screen.resolutions` 选到竖屏原生分辨率，把表面切成竖屏尺寸。
- 修复：
  1. `GraphicsSettingsBox.ApplyCurrentResolutionAndFullscreenMode()` 在 `UNITY_ANDROID && !UNITY_EDITOR` 下直接 return，不再 SetResolution（下拉值还原仍保留，仅跳过表面重设）。
  2. DIAG 快照补 `orient=<enum>` 与 `curRes=w×h`，区分「方向枚举」与「表面尺寸」。
- P5 资产审计（已记录，非本轮阻塞）：core_v1 暂存集比 arproj 少 291 个 prefab（GameObject 目录）；6 个 `Character_*.prefab` 在内，导致 Resources/so_character 里 SO 的 `modelPrefab` 断连（"Can't find sprite from soCharacter"）。菜单角色预览/换装需要把这些 prefab（含 mesh/animator/material 依赖）纳入 bundle 闭包或 APK Resources。

### P4.3.6（2026-12-27，commit 待定）— 日志瘦身
依据 raft6 字节占比：36KB 单会话里 26.5KB（73%）是无前缀的堆栈行（C# 帧 + libunity/libil2cpp 原生地址帧）。
- 每次启动把上一次 raft.log 转 raft.prev.log（单份备份），当前会话从干净文件开始，不再跨运行累积。
- 堆栈清洗：丢弃 `#0 0x… *.so` 原生地址帧，最多保留 3 个托管帧，上限 1200 字符。
- P5 占位 shader / 计算着色器类报错（Invalid pass / kernelIndex / Unknown material / UltimateWater / BilateralBlur / VolumetricLight 等）首现消息记一条，不带堆栈。
