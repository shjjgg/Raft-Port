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

## 已落地：2.03 库（临时，版本待对齐）

2026-11-28 已把 arm64-v8a 的 `libfmod.so` / `libfmodstudio.so` 放进
`Assets/Plugins/Android/libs/arm64-v8a/`，来自 GitHub `GDACollab/Well-Witches`
（Git-LFS，`media.githubusercontent.com` 才能取到真文件；`raw.githubusercontent` 拿到的是指针文本）。

实测属性：

- `ELF 64-bit LSB shared object, ARM aarch64, stripped`
- libfmod.so 1467600 B，SONAME `libfmod`；libfmodstudio.so 1285912 B，SONAME `libfmodstudio`，NEEDED 含 `libfmod.so`、`liblog/libm/libdl/libc` —— 依赖闭合成对，两个必须一起放
- 导出符号齐全：`FMOD_Studio_System_Create`(T) + 未定义 `FMOD_System_Create`（来自 libfmod）
- 该仓库 `Assets/Plugins/FMOD/README.txt` 指向 `fmod.com/docs/2.03/unity` → 这套是 **2.03.x**，而 Raft 的 `fmodstudio.dll` 是 **2.02.15**

版本不一致的后果：FMOD 的 bank 与 runtime 必须同版本，2.02 生成的 bank 在 2.03 runtime 上
`createSound`/`loadBank` 会返回 `FMOD_ERR_VERSION`。表现是**音频全静默但不崩**（Unity 集成把
bank 加载失败当成 warning，不抛异常）。这一步的价值是让 APK 能过 FMOD 初始化这一关，不卡启动。

对齐办法（任选其一，都不用改代码，同名覆盖即可）：

1. 找到 `fmodstudioapi20215android.tar.gz`（官方账号 → Download → FMOD Engine → 2.02.15 → Android），
   解包取 `api/studio/lib/android/arm64-v8a/` 下同名文件覆盖；
2. 从某个用 2.02.15 的 Android 游戏 APK（`lib/arm64-v8a/`）里提取，版本需一致；
3. 逐版本试 GitHub 上带 Android arm64 的 Unity 仓库（`README.txt` 指向 docs/2.02 的那些）。

判断某仓库是 2.02 还是 2.03，看 `Assets/Plugins/FMOD/README.txt` 里 docs 的版本号，比 strings 更靠谱 ——
这两个 so 都 strip 了，`strings` 里搜不到 `2.02.15`。
