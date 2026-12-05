using System;
using System.Collections;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.UI;

// Port: level0 的 _SC_Input（GO &4593）上 EventSystem(&19558) /
// InputSystemUIInputModule(&23823) / PlayerInput(&19604) 在导出的 YAML 里都是
// m_Script:{fileID:0} 的空壳（dll 内 MonoScript 的 localFileID 不可知，回填不了 guid）。
// 构建前的 prebuild_fix_refs 能按 m_EditorClassIdentifier 补回 EventSystem 和 PlayerInput
// 的 guid，但 InputSystemUIInputModule 不在 script_guids 里，只能运行时补。
//
// 同时，PlayerInput 即使组件存在，m_Actions 也是空的（骨架没字段），
// 而 Raft 全程是轮询式读输入：PlayerInput.GetPlayerByIndex(0).actions["Move"].ReadValue<Vector2>()，
// 所以只要把 RaftInputActions 资产塞回 pi.actions，移动/交互就活了。
public class PortInputFix : MonoBehaviour
{
    static bool _logged;
    static InputActionAsset _asset;

    void Start() { StartCoroutine(Loop()); }

    IEnumerator Loop()
    {
        int tick = 0;
        while (true)
        {
            tick++;
            // r114: 原来是 while (!_done) + 第一轮成功就 _done=true，结果真机日志
            // UI_AUDIT ray skipped es= raycaster=null —— 7.2s 点 New World 时
            // EventSystem 还在，8.6s 就没了，之后所有点击全部失效。改成常驻守护：
            // 每 30 帧检查一次 EventSystem.current，缺了就补/唤醒。
            if (tick % 30 == 1) TryFix();
            yield return null;
        }
    }

    static InputActionAsset LoadAsset()
    {
        if (_asset != null) return _asset;
        // Port: 工程里没有 com.unity.inputsystem 包（只有 Assets/Plugins/ManagedDeps 下的
        // dll），所以 .inputactions 的 ScriptedImporter 不存在、资产导不进来。
        // 改用 TextAsset + InputActionAsset.FromJson 走纯运行时路径。
        try
        {
            var ta = Resources.Load<TextAsset>("RaftInputActions");
            if (ta != null) _asset = InputActionAsset.FromJson(ta.text);
        }
        catch (Exception e) { PortLog.Stage("INPUT_FIX FromJson failed " + e.GetType().Name + ": " + e.Message); }
        if (_asset != null) PortLog.Stage("INPUT_FIX asset=RaftInputActions maps=" + _asset.actionMaps.Count);
        else PortLog.Stage("INPUT_FIX asset MISSING: RaftInputActions");
        return _asset;
    }

    static InputActionReference Ref(InputActionAsset a, string map, string act)
    {
        if (a == null) return null;
        var m = a.FindActionMap(map, false);
        if (m == null) return null;
        var x = m.FindAction(act, false);
        return x == null ? null : InputActionReference.Create(x);
    }

    static void BindUiModule(InputSystemUIInputModule m, InputActionAsset a)
    {
        // Port: PC 版 UI map 的 Point/Click 只绑了 <Mouse>，安卓触摸屏没有鼠标，
        // 这两个 action 永远无边值，整屏按钮全部点不动（真机日志里
        // raycaster=1 active=1 esActive=True 却零响应）。
        // 运行时补触屏绑定，双击/长按走 primaryTouch。
        try
        {
            var ui = a.FindActionMap("UI", false);
            if (ui != null)
            {
                var pt = ui.FindAction("Point", false);
                if (pt != null) pt.AddBinding("<Touchscreen>/primaryTouch/position");
                var ck = ui.FindAction("Click", false);
                if (ck != null) ck.AddBinding("<Touchscreen>/primaryTouch/press");
                PortLog.Stage("INPUT_FIX touch bindings added");
            }
        }
        catch (Exception e) { PortLog.Stage("INPUT_FIX touch bind " + e.GetType().Name); }

        m.actionsAsset = a;
        m.point = Ref(a, "UI", "Point");
        m.leftClick = Ref(a, "UI", "Click");
        m.middleClick = Ref(a, "UI", "MiddleClick");
        m.rightClick = Ref(a, "UI", "RightClick");
        m.scrollWheel = Ref(a, "UI", "ScrollWheel");
        m.move = Ref(a, "UI", "Navigate");
        m.submit = Ref(a, "UI", "Submit");
        m.cancel = Ref(a, "UI", "Cancel");
    }

    static void TryFix()
    {
        var a = LoadAsset();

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
                try
                {
                    if (a != null) BindUiModule(m, a);
                    else m.AssignDefaultActions();
                }
                catch (Exception e) { PortLog.Stage("INPUT_FIX bind ui actions " + e.GetType().Name); }
                PortLog.Stage("INPUT_FIX module=InputSystemUIInputModule go='" + es.gameObject.name + "' created=" + created + " asset=" + (a != null));
            }
            catch (Exception e)
            {
                PortLog.Stage("INPUT_FIX addInputSystemUIModule failed " + e.GetType().Name + ": " + e.Message);
                try { es.gameObject.AddComponent<StandaloneInputModule>(); PortLog.Stage("INPUT_FIX module=StandaloneInputModule fallback"); }
                catch (Exception e2) { PortLog.Stage("INPUT_FIX fallback failed " + e2.GetType().Name); }
            }
        }
        else if (!_logged) PortLog.Stage("INPUT_FIX existing module=" + mod.GetType().Name + " go='" + es.gameObject.name + "'");

        // PlayerInput：组件可能已由 prebuild 补回 guid，但 actions 是空的
        PlayerInput pi = UnityEngine.Object.FindObjectOfType<PlayerInput>();
        if (pi == null)
        {
            var cic = UnityEngine.Object.FindObjectOfType<CustomInputConfig>();
            if (cic != null)
            {
                try { pi = cic.gameObject.AddComponent<PlayerInput>(); PortLog.Stage("INPUT_FIX playerInput=added"); }
                catch (Exception e) { PortLog.Stage("INPUT_FIX add PlayerInput failed " + e.GetType().Name); }
            }
        }
        if (pi != null && pi.actions == null && a != null)
        {
            try
            {
                pi.actions = a;
                // Port: 赋完 actions 后 currentActionMap 仍是 null（PlayerInput 的
                // m_DefaultActionMap 字段在骨架里丢了），必须显式切一次。
                try { pi.SwitchCurrentActionMap("UI"); }
                catch (Exception e) { PortLog.Stage("INPUT_FIX switch map failed " + e.GetType().Name); }
                PortLog.Stage("INPUT_FIX playerInput.actions=RaftInputActions map=" + (pi.currentActionMap != null ? pi.currentActionMap.name : "null"));
            }
            catch (Exception e) { PortLog.Stage("INPUT_FIX bind playerInput " + e.GetType().Name + ": " + e.Message); }
        }

        // 常驻守护：EventSystem 被别的脚本 SetActive(false) 或销毁后要能自愈
        if (es != null && !es.gameObject.activeSelf) es.gameObject.SetActive(true);
        if (es != null && !es.enabled) es.enabled = true;

        if (!_logged)
        {
            var rc = UnityEngine.Object.FindObjectsOfType<GraphicRaycaster>();
            int rcOn = 0;
            for (int i = 0; i < rc.Length; i++) if (rc[i].isActiveAndEnabled) rcOn++;
            PortLog.Stage("INPUT_FIX raycaster=" + rc.Length + " active=" + rcOn + " esActive=" + es.isActiveAndEnabled + " playerInput=" + (pi != null));
            _logged = true;
        }
    }
}
