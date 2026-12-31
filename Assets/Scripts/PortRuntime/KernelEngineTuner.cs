using System;
using System.Collections;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// Kernel & GC runtime tuning (runtime-only, zero ProjectSettings / QualitySettings / asset changes):
    /// 1) Best-effort Android thread priority request for main thread via android.os.Process (EPERM safe, never throws).
    /// 2) Gentle non-blocking gen-0 GC when managed heap drifts above 420 MB, preventing Boehm heap water-mark creep.
    /// </summary>
    public class KernelEngineTuner : MonoBehaviour
    {
        const long HeapGuardThreshold = 420L * 1024L * 1024L;

        void Start()
        {
            try { ApplyMainThreadPriority(); } catch { }
            StartCoroutine(HeapGuardLoop());
        }

        static void ApplyMainThreadPriority()
        {
            if (Application.platform != RuntimePlatform.Android) return;
            int pid = 0;
            try
            {
                using (var proc = new AndroidJavaClass("android.os.Process"))
                {
                    pid = proc.CallStatic<int>("myTid");
                    // THREAD_PRIORITY_DEFAULT=0; small boost (-4) best-effort. Android native ignores EPERM safely.
                    proc.CallStatic("setThreadPriority", pid, -4);
                }
                PortLog.Stage("KERNEL_TUNING", "android_setThreadPriority attempted tid=" + pid + " requestedNice=-4");
            }
            catch (Exception e)
            {
                PortLog.Stage("KERNEL_TUNING", "setThreadPriority skipped (" + e.GetType().Name + ") tid=" + pid);
            }
        }

        IEnumerator HeapGuardLoop()
        {
            yield return new WaitForSecondsRealtime(25f);
            while (true)
            {
                try
                {
                    long managedBytes = GC.GetTotalMemory(false);
                    if (managedBytes > HeapGuardThreshold)
                    {
                        GC.Collect(0);
                        long after = GC.GetTotalMemory(false);
                        PortLog.Info("GC_HEAP_GUARD collected non-blocking mbBefore=" + (managedBytes / 1048576L)
                            + " mbAfter=" + (after / 1048576L));
                    }
                }
                catch { }
                yield return new WaitForSecondsRealtime(15f);
            }
        }
    }
}
