using System.Collections;
using UnityEngine;

// Port: 真机崩溃栈 #00 在 libfmodstudio.so（SIGSEGV fault addr 0x20），
// 上溯到 il2cpp 的 FMODUnity.RuntimeManager 调用链。
// 原因：FMODStudioSettings 没导出，RuntimeManager.Initialize 抛
// SystemNotInitializedException 后退到半初始化状态，但场景里的
// StudioEventEmitter 每帧仍在 tick StudioSystem，最终在 native 里空指针。
//
// 处理：删掉工程里的 libfmod.so / libfmodstudio.so（native 调用改抛
// DllNotFoundException，是 managed 异常而不是 SIGSEGV），
// 并在运行时把所有 FMOD 播放组件统一关掉。
public class PortAudioKill : MonoBehaviour
{
    static bool _inited;

    [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
    static void Boot()
    {
        if (_inited) return;
        _inited = true;
        var go = new GameObject("PortAudioKill");
        Object.DontDestroyOnLoad(go);
        go.AddComponent<PortAudioKill>();
        PortLog.Stage("AUDIO_KILL installed");
    }

    IEnumerator Start()
    {
        while (true)
        {
            Kill();
            yield return new WaitForSeconds(1f);
        }
    }

    void Kill()
    {
        int n = 0;
        var emitters = Object.FindObjectsOfType<FMODUnity.StudioEventEmitter>();
        for (int i = 0; i < emitters.Length; i++)
            if (emitters[i].enabled) { emitters[i].enabled = false; n++; }

        var listeners = Object.FindObjectsOfType<FMODUnity.StudioListener>();
        for (int i = 0; i < listeners.Length; i++)
            if (listeners[i].enabled) { listeners[i].enabled = false; n++; }

        if (n > 0) PortLog.Stage("AUDIO_KILL disabled=" + n);
    }
}
