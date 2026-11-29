using System;
using System.Collections;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using UnityEngine.InputSystem.UI;

// Port: level0 的 _SC_Input 上，EventSystem(&19558) / InputSystemUIInputModule(&23823) /
// PlayerInput(&19604) 三块在导出的 YAML 里都是 m_Script:{fileID:0} 的空壳（dll 内
// MonoScript 的 localFileID 不可知，无法靠回填 guid 修）。结果 EventSystem.current 恒 null，
// 主菜单按钮完全点不动 —— 这是"跑十几秒就暂停、永远进不了 level1"的直接原因。
// 这里在运行时补一个 EventSystem + InputSystemUIInputModule（含默认 UI actions），
// 并打印当前场景的 GraphicRaycaster 数量用于确认 Canvas 可被射线命中。
public class PortInputFix : MonoBehaviour
{
    static bool _done;
    static bool _logged;

    void Start() { StartCoroutine(Loop()); }

    IEnumerator Loop()
    {
        int tick = 0;
        while (!_done)
        {
            tick++;
            if (tick % 20 == 1) TryFix();
            yield return null;
        }
    }

    static void TryFix()
    {
        EventSystem es = EventSystem.current;
        if (es == null) es = UnityEngine.Object.FindObjectOfType<EventSystem>();

        bool created = false;
        if (es == null)
        {
            var go = new GameObject("PortEventSystem");
            UnityEngine.Object.DontDestroyOnLoad(go);
            es = go.AddComponent<EventSystem>();
            created = true;
        }

        var mod = es.GetComponent<BaseInputModule>();
        if (mod == null)
        {
            try
            {
                var m = es.gameObject.AddComponent<InputSystemUIInputModule>();
                try { m.AssignDefaultActions(); }
                catch (Exception e) { PortLog.Stage("INPUT_FIX assignDefaultActions " + e.GetType().Name); }
                PortLog.Stage("INPUT_FIX module=InputSystemUIInputModule go='" + es.gameObject.name + "' created=" + created);
            }
            catch (Exception e)
            {
                PortLog.Stage("INPUT_FIX addInputSystemUIModule failed " + e.GetType().Name + ": " + e.Message);
                try
                {
                    es.gameObject.AddComponent<StandaloneInputModule>();
                    PortLog.Stage("INPUT_FIX module=StandaloneInputModule fallback");
                }
                catch (Exception e2) { PortLog.Stage("INPUT_FIX fallback failed " + e2.GetType().Name); }
            }
        }
        else if (!_logged)
        {
            PortLog.Stage("INPUT_FIX existing module=" + mod.GetType().Name + " go='" + es.gameObject.name + "'");
        }

        if (!_logged)
        {
            var rc = UnityEngine.Object.FindObjectsOfType<GraphicRaycaster>();
            int rcOn = 0;
            for (int i = 0; i < rc.Length; i++) if (rc[i].isActiveAndEnabled) rcOn++;
            PortLog.Stage("INPUT_FIX raycaster=" + rc.Length + " active=" + rcOn + " esActive=" + es.isActiveAndEnabled);
            _logged = true;
        }
        _done = true;
    }
}
