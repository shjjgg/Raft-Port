using System;
using System.Reflection;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// P4.3 诊断探针：场景加载后周期性上报 FMOD 初始化状态与各 bank 是否加载，
    /// 用于定位 “EventNotFoundException: Event not found” 是 bank 未加载还是事件 GUID 不匹配。
    /// 通过反射调用 FMODUnity.RuntimeManager，避免在离线编译时硬依赖 FMODUnity.dll。
    /// </summary>
    public class FmodProbe : MonoBehaviour
    {
        static readonly string[] Banks =
        {
            "MasterBank", "MasterBank.strings",
            "VO_logs_english", "VO_npc_english", "VO_olof_english",
        };

        float _t;
        bool _loggedOnce;

        void Update()
        {
            _t += Time.unscaledDeltaTime;
            if (_loggedOnce) return;
            if (_t < 4f) return;
            _loggedOnce = true;
            try
            {
                Type t = Type.GetType("FMODUnity.RuntimeManager, FMODUnity");
                if (t == null)
                {
                    PortLog.Warn("FMOD_PROBE RuntimeManager type not found");
                    return;
                }

                PropertyInfo initProp = t.GetProperty("IsInitialized", BindingFlags.Public | BindingFlags.Static);
                bool initialized = initProp != null && (bool)initProp.GetValue(null);
                MethodInfo hasBank = t.GetMethod("HasBankLoaded", BindingFlags.Public | BindingFlags.Static);

                string bankState = "";
                foreach (string bank in Banks)
                {
                    bool loaded = hasBank != null && (bool)hasBank.Invoke(null, new object[] { bank });
                    bankState += bank + "=" + (loaded ? "loaded" : "missing") + " ";
                }
                PortLog.Info("FMOD_PROBE initialized=" + initialized + " " + bankState.Trim());
            }
            catch (Exception e)
            {
                PortLog.Warn("FMOD_PROBE_FAIL " + e.Message);
            }
        }
    }
}
