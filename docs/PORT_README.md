# Raft Android IL2CPP 移植工程（阶段 2：骨架 + GameCI）

本目录是从原版 PC 包（Unity 2021.3.45f2 / Mono / D3D11）建起的 Android 移植工程骨架，所有配置项都有逆向证据，未写死的项一律留空并标注。

## 目录

```
ProjectSettings/ProjectVersion.txt   固定 2021.3.45f2（证据：BuildSettings.m_Version）
Packages/manifest.json               只列已确认存在的模块（ugui / textmeshpro / 全 modules）
Assets/Scripts/Assembly-CSharp/      2394 个 .cs（ILSpy 9.1 反编译原版）
Assets/Editor/BuildScript.cs         IL2CPP + ARM64 + Vulkan/GLES3 + Linear 构建入口
.github/workflows/android.yml        GameCI unity-builder@v4，先跑 preflight 再构建
tools/preflight.py                   构建前静态校验（已通过：0 拦截）
Assets/Plugins/com.rlabrecque.steamworks.net.dll  Steam 桩程序集（955 个原生入口返回失败）
tools/STEAM_STUB.md                  Steamworks.NET 桩接方案
```

## 已对齐的原版配置（证据）

| 配置 | 原版值 | 证据 |
|---|---|---|
| Unity | 2021.3.45f2 | `globalgamemanagers → BuildSettings.m_Version` |
| 公司/产品 | Redbeet Interactive / Raft | `PlayerSettings.companyName / productName` |
| 版本号 | 1.1.01 | `PlayerSettings.bundleVersion` |
| 色彩空间 | Linear | `PlayerSettings.m_ActiveColorSpace = 1` |
| PC 图形 API | D3D11（`[2]`） | `BuildSettings.m_GraphicsAPIs` |
| 场景 | 40 | `BuildSettings.scenes` |
| Steam AppID | 592380 | `Game/steam_appid.txt` |

Android 侧强制：IL2CPP、ARM64、Vulkan 优先 + GLES3 回退、Linear、minSdk 26 / targetSdk 33。

## 功能分档

- 【可直译（有逆向源码）】C# 逻辑 2394 个 .cs，可逐段按脚本 pathID 标注
- 【证据不足，暂不实现】165 个 shader 的源级逻辑（只有 DXBC，无 HLSL）；UGUI/TMP 的序列化字段（类型树顺序与原版不一致，见下）
- 【引擎边界，只能意译】内置 BRDF/UI-Default/TMP SDF/球谐光照

## 已解除的阻塞

- **Steam**：不再需要原生库。托管层保留，`NativeMethods` 955 个 `[DllImport]` 全部桩化为失败返回，
  重编译同名程序集放入 `Assets/Plugins/`，161 个调用文件零改动。详见 `tools/STEAM_STUB.md`。
- **dynamic 误报**：原 preflight 命中的 3 处是注释/字符串/`FormerlySerializedAs` 属性名，非关键字；
  校验已改为先去注释与字符串字面量再扫描，现为 0 拦截，`exit 0`。

## DLL 分类（已实测）
`Game/` 共 162 个 `.dll` = **151 个 .NET 托管**（全在 `Raft_Data/Managed/`）+ **11 个 Windows 原生 x64**。
判定依据是 PE 数据目录 #14（CLR 头），不是 MZ/PE 头。详见 `02_DLL分类与原生依赖.md`。

游戏逻辑自身只缺两个原生库：`PartyWin32`+`PartyXboxLiveWin32`（联机，待桩）。`lz4unity`（存档压缩）已用纯托管 `LZ4Block.cs` 替换，并与参考实现 lz4 C 库双向校验 73/73 通过。

## 已知阻塞

1. **shader**：0 个 HLSL 源文件可用，必须走 DXBC 反汇编取指令级证据后才能动手。
2. **UGUI/TMP 字段**：`UnityEngine.UI.Image` 等类型树经 TypeTreeGenerator 生成后字段顺序与原版资产不一致（`m_Maskable`/`m_OnCullStateChanged` 顺序不同，实测按该树读取会在 offset 116 处越界），已标【证据不足】，不据此写 UI 数值。
3. **原生依赖**：steam_api64（Windows）/ FMOD（需 Android .so）/ DllImport 155 处，需逐个桩接或换库。
4. **Netcode**：1933 处引用，联机在 Android 侧是否保留需产品决策（当前未改）。

## 用法

```bash
python3 tools/preflight.py            # 本地前置校验（exit 0）
sh tools/compile_check.sh             # 本地 C# 编译门禁（2396 个 .cs → Assembly-CSharp.dll）
git push                              # 触发 GameCI（需配置 UNITY_LICENSE/EMAIL/PASSWORD）
```

GameCI 需要 Unity 授权；本机未持有 license，因此**尚未产出 APK**，构建链路已验证到静态层。
