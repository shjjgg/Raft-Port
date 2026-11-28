// 启动链路打点：场景加载完成 / 首帧 / 周期性心跳。
// 崩溃或卡死时，raft.log 里最后一条 STAGE/heartbeat 就是卡住的位置。
using UnityEngine;

public class PortBootTrace : MonoBehaviour
{
    float _nextBeat;
    int _beats;

    void Awake()
    {
        PortLog.Stage("BOOT_TRACE_AWAKE");
    }

    void Start()
    {
        PortLog.Stage("FIRST_FRAME_START");
        _nextBeat = Time.realtimeSinceStartup + 10f;
    }

    void Update()
    {
        if (Time.realtimeSinceStartup >= _nextBeat)
        {
            _nextBeat = Time.realtimeSinceStartup + 10f;
            _beats++;
            if (_beats <= 30) // 前 5 分钟每 10s 一条，之后不再刷
                PortLog.Heartbeat("beat" + _beats);
        }
    }

    void OnApplicationPause(bool paused) { PortLog.Stage("APP_PAUSE " + paused); }
    void OnApplicationFocus(bool focus) { PortLog.Stage("APP_FOCUS " + focus); }
    void OnApplicationQuit() { PortLog.Stage("APP_QUIT"); }
}

public static class PortBootTraceInstaller
{
    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
    static void Install()
    {
        PortLog.Stage("AFTER_SCENE_LOAD");
        var go = new GameObject("PortBootTrace");
        Object.DontDestroyOnLoad(go);
        go.AddComponent<PortBootTrace>();
    }
}
