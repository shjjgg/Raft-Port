using System;
using System.IO;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// Android 平台最小适配：APK 内 StreamingAssets 位于 jar:file:///.../base.apk!/assets，
    /// 无法用 File.ReadAllBytes 直接读取（原版 PC 代码依赖 File 读取 StreamingAssets）。
    /// 这里在 Android 上改走 AssetManager.open + JNI 字节数组分块读取；
    /// 其它平台保持原版 File.ReadAllBytes 行为。
    /// </summary>
    public static class PortStreamingAssets
    {
        public static byte[] ReadAllBytes(string relativePath)
        {
#if UNITY_ANDROID && !UNITY_EDITOR
            try
            {
                byte[] data = ReadViaAssetManager(relativePath);
                if (data != null)
                {
                    return data;
                }
                // 兼容个别打包布局：assets/StreamingAssets/...
                data = ReadViaAssetManager("StreamingAssets/" + relativePath);
                if (data != null)
                {
                    return data;
                }
                Debug.LogWarning("[RaftPort] StreamingAssets not found in APK assets: " + relativePath);
                return null;
            }
            catch (Exception e)
            {
                Debug.LogWarning("[RaftPort] StreamingAssets read failed: " + relativePath + " -> " + e.GetType().Name + ": " + e.Message);
                return null;
            }
#else
            return File.ReadAllBytes(Path.Combine(Application.streamingAssetsPath, relativePath));
#endif
        }

#if UNITY_ANDROID && !UNITY_EDITOR
        private static byte[] ReadViaAssetManager(string relativePath)
        {
            using (AndroidJavaClass player = new AndroidJavaClass("com.unity3d.player.UnityPlayer"))
            using (AndroidJavaObject activity = player.GetStatic<AndroidJavaObject>("currentActivity"))
            {
                if (activity == null)
                {
                    return null;
                }
                using (AndroidJavaObject assets = activity.Call<AndroidJavaObject>("getAssets"))
                {
                    AndroidJavaObject stream = null;
                    try
                    {
                        stream = assets.Call<AndroidJavaObject>("open", relativePath);
                    }
                    catch (Exception)
                    {
                        return null; // FileNotFoundException
                    }
                    using (stream)
                    {
                        if (stream == null)
                        {
                            return null;
                        }
                        IntPtr raw = stream.GetRawObject();
                        // GetMethodID needs the object's jclass, not the instance jobject.
                        IntPtr clazz = AndroidJNI.GetObjectClass(raw);
                        if (clazz == IntPtr.Zero)
                        {
                            return null;
                        }
                        IntPtr readMid;
                        try
                        {
                            readMid = AndroidJNIHelper.GetMethodID(clazz, "read", "([B)I", false);
                        }
                        finally
                        {
                            AndroidJNI.DeleteLocalRef(clazz);
                        }
                        int capacity = 0;
                        try { capacity = stream.Call<int>("available"); }
                        catch (Exception) { }
                        using (MemoryStream ms = new MemoryStream(Math.Max(capacity, 4096)))
                        {
                            const int CHUNK = 32768;
                            while (true)
                            {
                                IntPtr jarr = AndroidJNI.NewByteArray(CHUNK);
                                if (jarr == IntPtr.Zero)
                                {
                                    break;
                                }
                                jvalue[] args = new jvalue[1];
                                args[0].l = jarr;
                                int n = AndroidJNI.CallIntMethod(raw, readMid, args);
                                if (n <= 0)
                                {
                                    AndroidJNI.DeleteLocalRef(jarr);
                                    break;
                                }
                                byte[] buf = AndroidJNI.FromByteArray(jarr);
                                AndroidJNI.DeleteLocalRef(jarr);
                                ms.Write(buf, 0, n);
                            }
                            return ms.ToArray();
                        }
                    }
                }
            }
        }
#endif
    }
}
