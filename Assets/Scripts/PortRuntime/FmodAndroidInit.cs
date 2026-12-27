using System;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// P4.3.2：补 FMOD Android Java 侧初始化。
    /// 游戏自带的 FMODUnity.dll 是 PC 构建产物，RuntimeManager.Initialize() 里的
    /// #if UNITY_ANDROID 代码块没有编译进去，因此从未调用 org.fmod.FMOD.init(activity)。
    /// 而 FMOD 的 Android 平台 GetBankFolder() 返回 "file:///android_asset"，
    /// 该路径必须依赖 Java 层注册的 AssetManager 才能读取 APK 内的 bank，
    /// 否则 native 侧找不到文件（BankLoadException: ERR_FILE_NOTFOUND）。
    /// 这里在触发 RuntimeManager 懒初始化之前手动完成同样的 Java 初始化。
    /// </summary>
    public static class FmodAndroidInit
    {
        public static void TryInit()
        {
#if UNITY_ANDROID && !UNITY_EDITOR
            try
            {
                using (AndroidJavaClass player = new AndroidJavaClass("com.unity3d.player.UnityPlayer"))
                {
                    AndroidJavaObject activity = player.GetStatic<AndroidJavaObject>("currentActivity");
                    if (activity == null)
                    {
                        PortLog.Warn("FMOD_JAVA_INIT no activity");
                        return;
                    }
                    using (AndroidJavaClass fmod = new AndroidJavaClass("org.fmod.FMOD"))
                    {
                        fmod.CallStatic("init", activity);
                    }
                }
                PortLog.Info("FMOD_JAVA_INIT ok");
            }
            catch (Exception e)
            {
                PortLog.Warn("FMOD_JAVA_INIT_FAIL " + e.GetType().Name + ": " + e.Message);
            }
#endif
        }
    }
}