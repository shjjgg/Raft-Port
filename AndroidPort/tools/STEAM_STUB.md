# Steamworks.NET 平台桩接（Android 实测版）

## 结论
Android 没有 `steam_api64` 原生库。做法不是改 161 个调用点，而是**只替换原生绑定层**：
保留 Steamworks.NET 的全部托管包装（`SteamUserStats`、`SteamApps`、回调派发等），把
`Steamworks/NativeMethods.cs` 里 955 个 `[DllImport]` 入口改成返回失败默认值的桩，
重新编译同名程序集 `com.rlabrecque.steamworks.net.dll`。

语义：**所有 Steam 调用失败**（`SteamAPI_Init()=false`、查询返回 0/null、`out` 参数置 default），
`SteamStub.Log` 对每个 API 只打印一次日志，便于在设备 logcat 里核对哪些功能被降级。
不伪造成功、不返回假数据 —— 上层必须走 "Steam 不可用" 分支。

## 产物
| 文件 | 说明 |
|---|---|
| `AndroidPort/Assets/Plugins/com.rlabrecque.steamworks.net.dll` | 489 KB，同程序集名，替换原版 381 KB dll |
| `Raft/SteamStubSrc/` | 459 个 .cs（ILSpy 反编译原 dll + 桩化后的 NativeMethods.cs） |
| `Raft/SteamStubSrc/Steamworks/SteamStub.cs` | 一次性日志器 |

`SteamStubSrc/` 放在 `Assets/` 之外，避免 Unity 重复编译；Unity 只吃 `Assets/Plugins` 下的 dll。

## 生成步骤（可复现）
```bash
# 1. 反编译原 dll
dotnet ilspycmd.dll -p -o SteamStubSrc Game/Raft_Data/Managed/com.rlabrecque.steamworks.net.dll
# 2. NativeMethods.cs：955 个 extern 全部桩化（void/bool/数值/IntPtr/struct 返回默认，
#    121 个 out 参数补 default 赋值），删除 [DllImport]
# 3. 用 Roslyn csc 直接编译（无需 dotnet SDK，toolset 4.8.0 + .NET 8 runtime 即可）
dotnet csc.dll -nostdlib -target:library -unsafe+ \
  -r:Managed/mscorlib.dll -r:Managed/System.dll -r:Managed/System.Core.dll -r:Managed/netstandard.dll \
  -r:Managed/UnityEngine.dll -r:Managed/UnityEngine.CoreModule.dll \
  $(find SteamStubSrc -name '*.cs') -out:com.rlabrecque.steamworks.net.dll
```

## 仍需处理的同类原生依赖
- `DllImport` 155 处 / 3 文件（`platform_risks.json`）：FMOD 已由 Unity 内置音频替代路线待定；
  其余为 Windows-only 系统库（`kernel32`/`user32` 类），Android 编译期会直接报错，由 preflight 拦。
- `Assembly-CSharp` 里对 Steamworks 的 233 处调用**未改一行**，靠桩层统一降级。

## 验证
- 程序集同名、公开类型签名与原 dll 一致（仅方法体替换），因此调用点零改动。
- `preflight.py` 现在额外校验 `Assets/Plugins/com.rlabrecque.steamworks.net.dll` 存在。
