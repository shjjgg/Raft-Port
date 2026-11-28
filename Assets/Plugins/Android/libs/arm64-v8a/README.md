# FMOD Android 原生库落位目录

Raft 的音频全部走 FMOD Studio（5 个 bank + Haptics 振动波形），
PC 包里只有 `Plugins/x86_64/fmodstudio.dll`，Android 必须补同版本 arm64-v8a 动态库：

    libfmodstudio.so   （Studio API，必须）
    libfmod.so         （Core API，Studio 依赖它）

版本必须与 `Assets/Plugins/FMODUnity.dll`（Studio **2.02.15**）严格一致，
否则初始化时 `FMOD_System_GetVersion` 校验失败，直接静音。

来源与落位规则见 `tools/FMOD_ANDROID.md`。
