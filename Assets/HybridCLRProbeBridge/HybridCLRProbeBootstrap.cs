using System;
using System.IO;
using System.Reflection;
using HybridCLR;
using UnityEngine;
using UnityEngine.Scripting;

namespace RaftPort.HybridCLRProbe
{
    // AOT-side bootstrap for the isolated HybridCLR spike. It intentionally touches no Raft game code.
    public static class HybridCLRProbeBootstrap
    {
        const string Tag = "[HybridCLRProbe]";

        [Preserve]
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Run()
        {
            try
            {
                TextAsset asset = Resources.Load<TextAsset>("HybridCLRProbe");
                if (asset == null)
                {
                    Debug.LogError(Tag + " BYTES_MISSING resource=HybridCLRProbe");
                    return;
                }

                byte[] dll = asset.bytes;
                Debug.Log(Tag + " BYTES_LOADED size=" + dll.Length);

                int cacheOption = -1;
                try
                {
                    cacheOption = RuntimeApi.GetRuntimeOption(RuntimeOptionId.MaxMethodBodyCacheSize);
                }
                catch (Exception e)
                {
                    Debug.LogWarning(Tag + " RUNTIME_OPTION_EX " + e.GetType().Name + ": " + e.Message);
                }

                Assembly assembly = Assembly.Load(dll);
                Type type = assembly.GetType("RaftPort.HybridProbe.Probe", false);
                if (type == null)
                {
                    Debug.LogError(Tag + " TYPE_NULL assembly=" + assembly.FullName);
                    return;
                }

                MethodInfo method = type.GetMethod("Run", BindingFlags.Public | BindingFlags.Static);
                if (method == null)
                {
                    Debug.LogError(Tag + " METHOD_NULL type=" + type.FullName);
                    return;
                }

                string result = (string)method.Invoke(null, null);
                string line = result + " optionCache=" + cacheOption + " assembly=" + assembly.FullName;
                Debug.Log(Tag + " RESULT " + line);
                try
                {
                    File.WriteAllText(Path.Combine(Application.persistentDataPath, "hybridclr-probe.log"), line + "\n");
                }
                catch { }
            }
            catch (Exception e)
            {
                Debug.LogError(Tag + " EX " + e);
            }
        }
    }
}
