using System;
using System.Reflection;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// P4.3 诊断探针：强制触发 FMOD RuntimeManager 初始化，上报初始化状态与各 bank 是否加载。
    /// 通过反射调用 FMODUnity.RuntimeManager，避免在离线编译时硬依赖 FMODUnity.dll。
    /// 分别在启动后 4s、12s 各打一条，用于区分“初始化失败 / bank 未加载 / 事件 GUID 不匹配”。
    /// </summary>
    public class FmodProbe : MonoBehaviour
    {
        static readonly string[] Banks =
        {
            "MasterBank", "MasterBank.strings",
            "VO_logs_english", "VO_npc_english", "VO_olof_english",
        };

        float _t;
        int _round;

        void Update()
        {
            float[] marks = { 4f, 12f };
            if (_round >= marks.Length) return;
            _t += Time.unscaledDeltaTime;
            if (_t < marks[_round]) return;
            _round++;
            Probe("t" + marks[_round - 1].ToString("0"));
        }

        void Probe(string tag)
        {
            try
            {
                Type t = Type.GetType("FMODUnity.RuntimeManager, FMODUnity");
                if (t == null)
                {
                    PortLog.Warn("FMOD_PROBE[" + tag + "] RuntimeManager type not found");
                    return;
                }

                // 触发 Instance 懒初始化（StudioSystem 的 getter 会访问 Instance）；初始化失败在此抛出。
                string initErr = "";
                try
                {
                    PropertyInfo studioProp = t.GetProperty("StudioSystem", BindingFlags.Public | BindingFlags.Static);
                    if (studioProp != null) studioProp.GetValue(null);
                }
                catch (Exception e)
                {
                    initErr = " initErr=" + e.GetType().Name + ":" + e.Message;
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
                PortLog.Info("FMOD_PROBE[" + tag + "] initialized=" + initialized + " " + bankState.Trim() + initErr);
            }
            catch (Exception e)
            {
                PortLog.Warn("FMOD_PROBE[" + tag + "]_FAIL " + e.Message);
            }
        }
    }
}
