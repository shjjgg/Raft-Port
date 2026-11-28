# FMOD Android 原生库（Studio 2.02.15）

## 为什么必须有
Raft 的音频层是 FMOD Studio，不是 Unity AudioSource。缺 arm64-v8a 的
`libfmodstudio.so` / `libfmod.so`，`FMODUnity` 初始化会 `DllNotFoundException`，
表现是全静音（不是崩溃，因为 StudioSystem 初始化有兜底日志）。

## 版本硬约束
`Assets/Plugins/FMODUnity.dll` 是 Studio **2.02.15**（PE 版本资源 2.2.15 实测）。
`FMOD_System_GetVersion` 返回值与 C# 侧常量不等就会拒绝初始化，**不能跨版本混用**。

## 落位
    Assets/Plugins/Android/libs/arm64-v8a/libfmod.so
    Assets/Plugins/Android/libs/arm64-v8a/libfmodstudio.so

Unity 会把这两项打进 `lib/arm64-v8a/`。

## 已验证的坑
- 网上流通的 Unity-FMOD 仓库多数是 **armeabi-v7a（32 位）**，装进 arm64 构建会
  直接 MissingNativeLibrary，不能替代。
- FMOD 官网下载需登录账号，无公开直链；`cdn.fmod.com` 走代理直接 502。

## 备选获取路径（按优先级）
1. 有 FMOD 账号：fmod.com/download → FMOD for Unity 2.02.15 → 解包
   `Assets/Plugins/FMOD/lib/android/arm64-v8a/`
2. 任意 Android 手游 APK（FMOD 2.02.x）：`unzip -j game.apk 'lib/arm64-v8a/libfmod*.so'`
3. 官方 Programmers API for Android（同版本号）

## 兜底（不阻塞主线）
在 so 到位前，构建仍可出包；启动时 FMOD 初始化失败进静音降级，
其余玩法不受影响。so 落位后无需改代码，重编即恢复全音频。
