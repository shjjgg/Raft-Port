# 阶段 2.1：DLL 分类（.NET / 原生）与 Android 处置

扫描方法：自写 PE 解析（`_tools/dll_classify.py`），判定 `.dll` 是否为 .NET 的关键是
**可选头数据目录 #14（CLR Runtime Header）的 RVA/Size 是否非零** —— 只凭 `MZ`/`PE` 头会把所有托管程序集误判成原生。
扫描范围 `Game/` 全树，共 162 个 `.dll`；另有 0 个 `.so`。

## 总账

| 类别 | 数量 | 说明 |
|---|---|---|
| .NET 托管程序集 | **151** | 全部在 `Raft_Data/Managed/`，PE32+，带 CLR 头 |
| Windows 原生 DLL（x64 PE） | **11** | 无 CLR 头，`Machine=0x8664` |
| 合计 | 162 | |

原生 11 个逐个：

| 文件 | 位置 | Android 处置 |
|---|---|---|
| `UnityPlayer.dll` | Game/ | 引擎本体，Android 用 `libunity.so`，不移植 |
| `mono-2.0-bdwgc.dll` | MonoBleedingEdge/ | IL2CPP 后端不需要 Mono 运行时 |
| `MonoPosixHelper.dll` | MonoBleedingEdge/ | 同上，属 Mono 运行时组件 |
| `steam_api64.dll` | Raft_Data/Plugins/x86_64/ | **已桩接**：换成同名托管桩程序集，原生库删除 |
| `fmodstudio.dll` | Plugins/x86_64/ | 需 FMOD Android `.so`，或改走 Unity 内置音频（待决策） |
| `PartyWin32.dll` | Plugins/x86_64/ | PlayFab Party 联机，Android 无对应原生库 → 桩/裁剪 |
| `PartyXboxLiveWin32.dll` | Plugins/x86_64/ | XboxLive Party，同上 |
| `lz4unity.dll` | Plugins/x86_64/ | **存档压缩，必须在 Android 上等价替换**（见下） |
| `resonanceaudio.dll` | Plugins/x86_64/ | Unity Resonance Audio 包自带 Android `.so`，按包还原 |
| `gvraudio.dll` | Plugins/x86_64/ | GVR 已废弃（Google VR），需移除或替换 |
| `lib_burst_generated.dll` | Plugins/x86_64/ | Burst 编译产物，IL2CPP 构建时重生成，不移植 |

## 托管 151 个按职责分

| 分类 | 数量 | 处置 |
|---|---|---|
| `UnityEngine.*` / `UnityEditor.*` 引擎模块 | 81 | Android 由 Unity 自带等价模块替代 |
| BCL（`mscorlib`/`System.*`/`netstandard`） | 21 | 由 IL2CPP 提供，不移植 |
| 服务 / 联机（`Unity.Netcode.*`、`Unity.Services.*`、`Unity.Networking.Transport` 等） | 18 | 纯托管可编译；Android 是否保留为产品决策 |
| Unity 官方包（`Unity.Burst`、`Unity.Collections`、`Unity.TextMeshPro`、`Unity.Timeline`、`Unity.InputSystem`、`Unity.Formats.Fbx` 等） | 15 | 需在 `Packages/manifest.json` 还原同名包 |
| 第三方托管（`Newtonsoft.Json`、`Tayx.Graphy`、`PathCreator`、`NavMeshComponents`、`JBooth.MicroSplat.Core`、`Sirenix.OdinInspector.Attributes`、`MeshExtension`、`Autodesk.Fbx` 等） | 11 | 纯托管，随 IL2CPP 编译 |
| 平台 SDK（`com.rlabrecque.steamworks.net`、`PlayFab`、`FMODUnity`、`FMODUnityResonance`） | 4 | Steam 已桩；PlayFab 纯托管；FMOD 依赖 `.so` |
| 游戏逻辑 `Assembly-CSharp.dll` | 1 | 已反编译 2394 `.cs`，IL2CPP 重编译 |

## 关键结论：游戏逻辑真正缺的原生库只有两个

对 `Assembly-CSharp` 全量 `DllImport` 统计（**155 处 / 3 文件**，与 `platform_risks.json` 一致）：

| 原生库 | 调用处 | 所在文件 | 用途 | Android 处置 |
|---|---|---|---|---|
| `PartyWin32` | **131** | `PartyCSharpSDK.Interop/PFPInterop.cs` | PlayFab Party 联机（P2P/语音） | 单机可整体桩掉，返回错误码 |
| `PartyXboxLiveWin32` | **21** | `PartyXBLCSharpSDK.Interop/PartyXblInterop.cs` | XboxLive 身份/Party | 同上 |
| `lz4unity` | **3** | `LZ4Unity.cs` | `LZ4Unity_Compress/Decompress/CompressBound` | **必须真实现**，见下 |

注意：`System.dll`/`mscorlib` 里那些 `kernel32`/`user32` P/Invoke 不影响本项目 —— 它们属 BCL，Android 侧由 IL2CPP 的 BCL 替代，不随游戏一起打包。

### lz4unity 为什么不能桩
- `SaveAndLoad.cs:695` 用 `CompressBound` + `Compress(byte[], ref byte[])` 写存档；
- `Raft_Network.cs:1805 / 1851` 用 `Decompress` / `Compress` 处理 netcode 载荷；
- 桩成失败返回值会直接导致**存档写坏**或读档失败。
因此需要纯 C# 的 LZ4 block 实现（compress/decompress/compressBound），并做跨实现校验。

**已解除（实测）**：`LZ4Block.cs` 纯托管实现，`LZ4Unity.API` 三个 extern 改为调用它，公开签名不变
（`Compress`/`Decompress`/`CompressBound` 及全部重载与调用点零改动）。

校验方式与结果（参考实现 `python-lz4 4.4.5`，其底层即官方 lz4 C 库）：

| 方向 | 用例 | 结果 |
|---|---|---|
| C# 压缩 → 参考实现解码 | 6 种数据形态（随机/周期/全零/半重复/全同字符/文本）× 13 种尺寸（0→10 MB） | **73/73 通过** |
| 参考实现压缩 → C# 解码 | 同上 73 例 | **73/73 通过** |
| C# 自身 round-trip | 同上 | **73/73 通过** |

压缩率取样：10 MB 文本 41,146 B（0.4%）、200 KB 101 KB 随机数据接近 1.0（不可压缩时正常回退到字面量）。
格式为 **LZ4 block（非 frame）**，与 `lz4_compress_default` 对齐；编码不追求逐字节等于原版，
只要格式合法，PC 版可用其原生 LZ4 解开 —— 存档互通以此为准。

注意两点：
1. `Compress` 失败返回 0、`Decompress` 失败返回负数，与原生语义一致；`SaveAndLoad.cs:690` 若拿到 0 会写空存档，因此不能返回 0。
2. IntPtr 重载内部按 `srcSize`/`dstCapacity` 各复制一份托管数组（单次分配），功能正确、非零拷贝；存档路径可接受，热路径（netcode）后续可换 `MemoryMarshal` 零拷贝版本。

## Party / PartyXbl 桩（已解除）

`PartyCSharpSDK.Interop/PFPInterop.cs` 131 处 + `PartyXBLCSharpSDK.Interop/PartyXblInterop.cs` 21 处，
共 **152 个 `extern uint`** 全部改为托管桩：

```csharp
internal static uint PartyXxx(...)
{
    global::PartyStub.Log("PartyXxx");
    <out 参数 = default>
    return PartyError.UnsupportedPartyOption;   // 4305，非 0 = 失败
}
```

**为什么返回 4305 而不是 0**：返回类型是 `uint` 错误码，`0` 在 Party SDK 里等于 `Success`。
若桩返回 0，`SDK.PartyInitialize` 会认为初始化成功并继续往下持有空 handle，后续状态机全部错乱。
`PartyError`（原版裁剪后只剩三个常量：`Success=0 / InvalidArg=4 / UnsupportedPartyOption=4305`）里
只有 `UnsupportedPartyOption` 是“不支持该能力”的语义，故选它。

**安全性证据**：全量 `PartyError.*` 使用点统计显示调用方只用 `PartyError.SUCCEEDED/FAILED` 做布尔判定
（`SDK.cs`、`MarshalHelpers.cs` 及各句柄的 `WrapAndReturnError`），没有任何地方比对具体错误码数值，
所以只要非 0 就一定走失败分支、不会误判。

`out` 参数必须显式赋值（C# 要求）：152 个方法共补 **121 处 `out ... = default`**，
其中 `out UTF8StringPtr[] keys` 这类数组出参曾被属性剥离正则误伤，已修正。

## 编译门禁（本地已跑通）

`tools/compile_check.sh`：用 Roslyn csc + 原版 `Raft_Data/Managed` 引用，把 `Assets/Scripts` 下
**2,396 个 .cs** 编成 `Assembly-CSharp.dll`，不需要 Unity：

```
[compile] OK -> /tmp/Assembly-CSharp.dll   （3.57 MB）
```
唯一输出是 1 条 `CS0618` 过时警告（`Spray.cs:544` 用 `ComputeBufferType.DrawIndirect`），不影响构建。
这一步等价于把 Unity 的编译错误提前到本地，是“编译错误前置拦截”的实际落地。

## preflight 已同步收紧

新增两条门禁（`tools/preflight.py`）：
1. `DllImport` 目标库白名单：`steam_api64` / `lz4unity` / `PartyWin32` / `PartyXboxLiveWin32` 视为已解除，其余直接 exit 1；
   另加一条「禁止残留 `static extern`」——桩必须是托管方法体；
2. `Assets/` 下的 `.dll` 若 **无 CLR 头** 即报「误放 Windows 原生库」（避免把 PE 原生库塞进 Unity 工程）。

当前实测输出（原生依赖已全部解除）：
```
[preflight] OK   （exit 0）
```
`Assets/Plugins/com.rlabrecque.steamworks.net.dll` 已确认带 CLR 头（.NET），不再误报。
