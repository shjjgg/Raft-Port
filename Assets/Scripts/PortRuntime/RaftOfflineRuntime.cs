using System;
using System.Collections;
using System.Collections.Generic;
using System.Threading;
using UnityEngine;
using UnityEngine.LowLevel;
using UnityEngine.Profiling;
using UnityEngine.SceneManagement;

namespace RaftPort
{
    public class RaftOfflineRuntime : MonoBehaviour
    {
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Init()
        {
            try
            {
                var go = new GameObject("RaftOfflineRuntime");
                DontDestroyOnLoad(go);
                go.AddComponent<RaftOfflineRuntime>();
            }
            catch (Exception e)
            {
                Debug.LogError("[RaftOffline] Init failed: " + e);
            }
        }

        float _orientTimer;
        float _perfAccumTime;
        int _perfFrames;
        float _perfWorstDelta;
        long _lastGcMem;
        float _peakRssMb;
        float _maintCooldown = 30f;
        float _sceneCleanDelay = -1f;
        bool _lowMemPending;
        bool _sceneCleanPending;
        bool _maintRunning;
        int _deviceRamMb;
        float _rssSoftLimitMb = 1200f;

        // Boot diagnostics: low-cost hooks + background watchdog so a main-thread stall is still visible in raft.log.
        volatile int _probeFrame;
        volatile int _probeLateFrame;
        volatile int _probeUpdateTicks;
        volatile int _probePreCullCalls;
        volatile int _probePreRenderCalls;
        volatile int _probePostRenderCalls;
        volatile int _probeCanvasCalls;
        volatile bool _probeSplashFinished;
        volatile bool _probeStop;
        int _probeLateLogs;
        int _probeTickLogs;
        static int _probeFirstChance;
        float _probeTickAccum;
        Thread _probeWatchdog;
        static readonly List<PlayerLoopSystem.UpdateFunction> _loopProbeDelegates = new List<PlayerLoopSystem.UpdateFunction>();
        struct BootProbeMarker { }

        void Awake()
        {
            DontDestroyOnLoad(gameObject);
            Screen.sleepTimeout = SleepTimeout.NeverSleep;
            PortLog.Init();
            try
            {
                AndroidNativeLogHook.Install();
                PortLog.Stage("NATIVE_LOG_HOOK", "path=" + AndroidNativeLogHook.LogPath);
            }
            catch (Exception e) { PortLog.Warn("NATIVE_LOG_HOOK_INSTALL_FAIL " + e.Message); }
            StartBootProbes();
            InitMemoryPolicy();
            Application.lowMemory += OnLowMemory;
            EnforceLandscape();
            ApplyPerformanceTuning();

            try { FmodAndroidInit.TryInit(); }
            catch (Exception e) { PortLog.Warn("FMOD_INIT_FAIL " + e.Message); }

            AppDomain.CurrentDomain.UnhandledException += (s, e) =>
            {
                try { PortLog.Error("UNHANDLED " + e.ExceptionObject); } catch { }
            };
            AppDomain.CurrentDomain.FirstChanceException += (s, e) =>
            {
                try
                {
                    int n = Interlocked.Increment(ref _probeFirstChance);
                    if (n <= 40)
                        PortLog.Warn("PROBE_FIRSTCHANCE #" + n + " " + e.Exception.GetType().FullName + ": " + e.Exception.Message);
                }
                catch { }
            };

            // LAN UI & offline socket discovery (inert until user opens LAN panel).
            try
            {
                if (GetComponent<LanMenuUI>() == null)
                    gameObject.AddComponent<LanMenuUI>();
            }
            catch (Exception e) { PortLog.Error("LAN_UI_INIT_FAIL " + e); }

            SceneManager.sceneUnloaded += (scene) =>
            {
                _sceneCleanPending = true;
                _sceneCleanDelay = 6f;
            };
            try { Application.quitting += OnAppQuit; } catch { }

            try { if (GetComponent<TouchUiClickBridge>() == null) gameObject.AddComponent<TouchUiClickBridge>(); }
            catch (Exception e) { PortLog.Error("TOUCH_CLICK_BRIDGE_ADD_FAIL " + e.Message); }

            try { if (GetComponent<MenuLightingProbe>() == null) gameObject.AddComponent<MenuLightingProbe>(); }
            catch (Exception e) { PortLog.Warn("LIGHT_PROBE_ADD_FAIL " + e.Message); }

            SceneManager.sceneLoaded += (scene, mode) =>
            {
                try
                {
                    PortLog.Stage("SCENE_LOADED", scene.name + " mode=" + mode + " buildIndex=" + scene.buildIndex
                        + " totalInBuild=" + SceneManager.sceneCountInBuildSettings);
                }
                catch { }
            };

            PortLog.Stage("OFFLINE_FULL_BOOT", "scenesInBuildSettings=" + SceneManager.sceneCountInBuildSettings
                + " activeScene=" + SceneManager.GetActiveScene().name
                + " persistent=" + Application.persistentDataPath);
        }

        void StartBootProbes()
        {
            try
            {
                Camera.onPreCull += ProbePreCull;
                Camera.onPreRender += ProbePreRender;
                Camera.onPostRender += ProbePostRender;
                Canvas.preWillRenderCanvases += ProbeWillRenderCanvases;
                PortLog.Stage("PROBE_HOOKS", "camera+canvas hooks installed");
            }
            catch (Exception e) { PortLog.Warn("PROBE_HOOK_FAIL " + e.Message); }
            InstallPlayerLoopProbes();
            try
            {
                _probeWatchdog = new Thread(ProbeWatchdogLoop)
                {
                    IsBackground = true,
                    Name = "RaftBootWatchdog",
                    Priority = System.Threading.ThreadPriority.Normal
                };
                _probeWatchdog.Start();
                PortLog.Stage("PROBE_WATCHDOG", "started");
            }
            catch (Exception e) { PortLog.Warn("PROBE_WATCHDOG_START_FAIL " + e.Message); }
        }

        void ProbePreCull(Camera cam)
        {
            int n = _probePreCullCalls + 1;
            _probePreCullCalls = n;
            if (n <= 12)
                PortLog.Stage("PROBE_CAM_PRECULL", "#" + n + " cam=" + (cam != null ? cam.name : "null") + " frame=" + Time.frameCount);
        }

        void ProbePreRender(Camera cam)
        {
            int n = _probePreRenderCalls + 1;
            _probePreRenderCalls = n;
            if (n <= 12)
                PortLog.Stage("PROBE_CAM_PRERENDER", "#" + n + " cam=" + (cam != null ? cam.name : "null") + " frame=" + Time.frameCount);
        }

        void ProbePostRender(Camera cam)
        {
            int n = _probePostRenderCalls + 1;
            _probePostRenderCalls = n;
            if (n <= 12)
                PortLog.Stage("PROBE_CAM_POSTRENDER", "#" + n + " cam=" + (cam != null ? cam.name : "null") + " frame=" + Time.frameCount);
        }

        void ProbeWillRenderCanvases()
        {
            int n = _probeCanvasCalls + 1;
            _probeCanvasCalls = n;
            if (n <= 12)
                PortLog.Stage("PROBE_CANVAS_RENDER", "#" + n + " frame=" + Time.frameCount);
        }

        void InstallPlayerLoopProbes()
        {
            try
            {
                PlayerLoopSystem loop = PlayerLoop.GetCurrentPlayerLoop();
                if (loop.subSystemList == null) return;
                int installed = 0;
                for (int i = 0; i < loop.subSystemList.Length; i++)
                {
                    PlayerLoopSystem stage = loop.subSystemList[i];
                    if (stage.subSystemList == null || stage.subSystemList.Length == 0) continue;
                    string stageName = stage.type != null ? stage.type.Name : ("stage" + i);
                    var systems = new List<PlayerLoopSystem>(stage.subSystemList.Length + 2);
                    var beginSys = new PlayerLoopSystem
                    {
                        type = typeof(BootProbeMarker),
                        updateDelegate = () =>
                        {
                            try { if (Time.frameCount <= 2) PortLog.Stage("PROBE_LOOP_BEGIN", stageName + " frame=" + Time.frameCount); }
                            catch { }
                        }
                    };
                    var endSys = new PlayerLoopSystem
                    {
                        type = typeof(BootProbeMarker),
                        updateDelegate = () =>
                        {
                            try { if (Time.frameCount <= 2) PortLog.Stage("PROBE_LOOP_END", stageName + " frame=" + Time.frameCount); }
                            catch { }
                        }
                    };
                    _loopProbeDelegates.Add(beginSys.updateDelegate);
                    _loopProbeDelegates.Add(endSys.updateDelegate);
                    systems.Add(beginSys);
                    for (int j = 0; j < stage.subSystemList.Length; j++)
                    {
                        PlayerLoopSystem sys = stage.subSystemList[j];
                        string sysName = sys.type != null ? sys.type.Name : ("sys" + j);
                        string label = stageName + "." + sysName;
                        var subBegin = new PlayerLoopSystem
                        {
                            type = typeof(BootProbeMarker),
                            updateDelegate = () =>
                            {
                                try { if (Time.frameCount <= 2) PortLog.Stage("PROBE_SYS_BEGIN", label + " frame=" + Time.frameCount); }
                                catch { }
                            }
                        };
                        var subEnd = new PlayerLoopSystem
                        {
                            type = typeof(BootProbeMarker),
                            updateDelegate = () =>
                            {
                                try { if (Time.frameCount <= 2) PortLog.Stage("PROBE_SYS_END", label + " frame=" + Time.frameCount); }
                                catch { }
                            }
                        };
                        _loopProbeDelegates.Add(subBegin.updateDelegate);
                        _loopProbeDelegates.Add(subEnd.updateDelegate);
                        systems.Add(subBegin);
                        systems.Add(sys);
                        systems.Add(subEnd);
                    }
                    systems.Add(endSys);
                    stage.subSystemList = systems.ToArray();
                    loop.subSystemList[i] = stage;
                    installed++;
                }
                PlayerLoop.SetPlayerLoop(loop);
                PortLog.Stage("PROBE_PLAYERLOOP_INSTALLED", "stages=" + installed);
            }
            catch (Exception e) { PortLog.Warn("PROBE_PLAYERLOOP_FAIL " + e.Message); }
        }

        static void ProbeMaps(out int total, out int kgsl, out int anon)
        {
            total = -1; kgsl = -1; anon = -1;
            try
            {
                int t = 0, k = 0, a = 0;
                using (var sr = new System.IO.StreamReader("/proc/self/maps"))
                {
                    string line;
                    while ((line = sr.ReadLine()) != null)
                    {
                        t++;
                        if (line.IndexOf("/kgsl-3d0", StringComparison.Ordinal) >= 0) k++;
                        else if (line.IndexOf("[anon:", StringComparison.Ordinal) >= 0 || line.IndexOf("[stack", StringComparison.Ordinal) >= 0) a++;
                    }
                }
                total = t; kgsl = k; anon = a;
            }
            catch { }
        }

        static string ProbeReadSmall(string path, int maxLen)
        {
            try
            {
                if (!System.IO.File.Exists(path)) return "NA";
                string s = System.IO.File.ReadAllText(path).Trim();
                if (s.Length > maxLen) s = s.Substring(0, maxLen);
                return s.Replace('\n', ' ').Replace('\r', ' ');
            }
            catch (Exception e) { return "ERR:" + e.GetType().Name; }
        }

        static void ProbeTaskInfo(string taskDir, out string comm, out string state, out long utime, out long stime)
        {
            comm = "?"; state = "?"; utime = -1; stime = -1;
            try
            {
                comm = System.IO.File.ReadAllText(taskDir + "/comm").Trim();
                string stat = System.IO.File.ReadAllText(taskDir + "/stat");
                int rp = stat.LastIndexOf(')');
                if (rp > 0 && rp + 2 < stat.Length)
                {
                    string[] f = stat.Substring(rp + 2).Split(' ');
                    // After "pid (comm) ": field index 0=state(3), 11=utime(14), 12=stime(15)
                    if (f.Length > 12)
                    {
                        state = f[0];
                        long.TryParse(f[11], out utime);
                        long.TryParse(f[12], out stime);
                    }
                }
            }
            catch { }
        }

        static string ProbeProcSnapshot()
        {
            try
            {
                string mainTid = "0", mainInfo = "NA", gfxInfo = "NA", gfxTid = "0";
                int threadCount = 0;
                var names = new System.Text.StringBuilder(256);
                string[] dirs = null;
                try { dirs = System.IO.Directory.GetDirectories("/proc/self/task"); } catch { dirs = new string[0]; }
                foreach (string d in dirs)
                {
                    threadCount++;
                    string comm, st; long ut, stt;
                    ProbeTaskInfo(d, out comm, out st, out ut, out stt);
                    string tid = d.Substring(d.LastIndexOf('/') + 1);
                    if (comm == "UnityMain")
                    {
                        mainTid = tid;
                        string sys = ProbeReadSmall(d + "/syscall", 100);
                        string wchan = ProbeReadSmall(d + "/wchan", 60);
                        mainInfo = "tid=" + tid + " st=" + st + " cpu=" + (ut + stt) + " wchan=" + wchan + " sys=" + sys;
                    }
                    if (comm != null && comm.IndexOf("Gfx", StringComparison.OrdinalIgnoreCase) >= 0)
                    {
                        gfxTid = tid;
                        gfxInfo = "tid=" + tid + " name=" + comm + " st=" + st + " cpu=" + (ut + stt);
                    }
                    if (names.Length < 240 && comm != "RaftPortLogIO")
                    {
                        if (names.Length > 0) names.Append(',');
                        names.Append(comm).Append(':').Append(st);
                    }
                }
                int fds = -1;
                try { fds = System.IO.Directory.GetFiles("/proc/self/fd").Length; } catch { }
                string vmSize = "?", vmRss = "?", rssAnon = "?", rssFile = "?", thInStatus = "?";
                try
                {
                    string status = System.IO.File.ReadAllText("/proc/self/status");
                    foreach (string ln in status.Split('\n'))
                    {
                        if (ln.StartsWith("VmSize:", StringComparison.Ordinal)) vmSize = ln.Trim();
                        else if (ln.StartsWith("VmRSS:", StringComparison.Ordinal)) vmRss = ln.Trim();
                        else if (ln.StartsWith("RssAnon:", StringComparison.Ordinal)) rssAnon = ln.Trim();
                        else if (ln.StartsWith("RssFile:", StringComparison.Ordinal)) rssFile = ln.Trim();
                        else if (ln.StartsWith("Threads:", StringComparison.Ordinal)) thInStatus = ln.Trim();
                    }
                }
                catch { }
                int maps = -1, kgsl = -1, anon = -1;
                ProbeMaps(out maps, out kgsl, out anon);
                return "main{" + mainInfo + "} gfx{" + gfxInfo + "} th=" + threadCount + " fds=" + fds
                    + " " + vmSize + " " + vmRss + " " + rssAnon + " " + rssFile + " " + thInStatus
                    + " maps=" + maps + " kgsl=" + kgsl + " anon=" + anon
                    + " tasks=[" + names + "]";
            }
            catch (Exception e) { return "PROC_ERR:" + e.GetType().Name + ":" + e.Message; }
        }

        void ProbeWatchdogLoop()
        {
            int tick = 0;
            DateTime start = DateTime.UtcNow;
            while (!_probeStop && tick < 180)
            {
                try { Thread.Sleep(1000); } catch { break; }
                tick++;
                try
                {
                    double t = (DateTime.UtcNow - start).TotalSeconds;
                    int maps = -1, kgsl = -1;
                    // Sample VMA count every 2s: Android max_map_count (~65530) exhaustion in the
                    // Adreno driver was the direct cause of the vulkan.adreno.so null-deref crash.
                    if ((tick & 1) == 1) { int anon = -1; ProbeMaps(out maps, out kgsl, out anon); }
                    string proc = ProbeProcSnapshot();
                    PortLog.Watchdog("tick=" + tick + " t=" + t.ToString("F1")
                        + " frame=" + _probeFrame
                        + " late=" + _probeLateFrame
                        + " upd=" + _probeUpdateTicks
                        + " preCull=" + _probePreCullCalls
                        + " preRender=" + _probePreRenderCalls
                        + " postRender=" + _probePostRenderCalls
                        + " canvas=" + _probeCanvasCalls
                        + " maps=" + maps + " kgsl=" + kgsl
                        + " splashFinished=" + (_probeSplashFinished ? "1" : "0")
                        + " " + proc);
                    PortLog.Flush();
                }
                catch { }
            }
        }

        static bool ProbeSplashFinished()
        {
            try
            {
                System.Type t = System.Type.GetType("UnityEngine.SplashScreen, UnityEngine.CoreModule");
                if (t == null) t = System.Type.GetType("UnityEngine.SplashScreen");
                if (t == null) return false;
                var p = t.GetProperty("isFinished", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
                if (p == null) return false;
                object v = p.GetValue(null);
                return v is bool && (bool)v;
            }
            catch { return false; }
        }

        void Start()
        {
            try
            {
                bool sf = ProbeSplashFinished();
                PortLog.Stage("PROBE_START", "frame=" + Time.frameCount + " splashFinished=" + sf);
                StartCoroutine(ProbeCoroutine());
            }
            catch (Exception e) { PortLog.Warn("PROBE_START_FAIL " + e.Message); }
        }

        IEnumerator ProbeCoroutine()
        {
            yield return null;
            PortLog.Stage("PROBE_COROUTINE_NULL", "frame=" + Time.frameCount + " splashFinished=" + ProbeSplashFinished());
            yield return new WaitForEndOfFrame();
            PortLog.Stage("PROBE_COROUTINE_EOF", "frame=" + Time.frameCount + " splashFinished=" + ProbeSplashFinished());
            yield return new WaitForSecondsRealtime(1f);
            PortLog.Stage("PROBE_COROUTINE_1S", "frame=" + Time.frameCount + " splashFinished=" + ProbeSplashFinished());
            yield return new WaitForSecondsRealtime(3f);
            PortLog.Stage("PROBE_COROUTINE_4S", "frame=" + Time.frameCount + " splashFinished=" + ProbeSplashFinished());
        }

        void LateUpdate()
        {
            _probeLateFrame = Time.frameCount;
            if (_probeLateLogs < 6)
            {
                _probeLateLogs++;
                PortLog.Stage("PROBE_LATEUPDATE", "n=" + _probeLateLogs + " frame=" + Time.frameCount);
            }
        }

        void OnDisable()
        {
            _probeStop = true;
        }

        void InitMemoryPolicy()
        {
            // Android-only memory pressure policy (no gameplay/quality changes).
            // Unity systemMemorySize reports total device RAM (MB). Trigger async cleanup at 30%
            // of total RAM, capped at 2000 MB, so low-RAM devices clean earlier than the old fixed 1650 MB.
            try { _deviceRamMb = SystemInfo.systemMemorySize; } catch { _deviceRamMb = 0; }
            if (_deviceRamMb > 0)
                _rssSoftLimitMb = Mathf.Clamp(_deviceRamMb * 0.30f, 512f, 2000f);
            else
                _rssSoftLimitMb = 1200f;
            PortLog.Stage("MEM_POLICY", "deviceRamMb=" + _deviceRamMb
                + " rssSoftLimitMb=" + _rssSoftLimitMb.ToString("F0")
                + " gfxMemMb=" + SystemInfo.graphicsMemorySize);
        }

        static void ApplyPerformanceTuning()
        {
            // Strict original fidelity: do not override vSync, targetFrameRate, backgroundLoadingPriority, or GC settings.
            PortLog.Stage("PERF_OBSERVE", "observeOnly vSync=" + QualitySettings.vSyncCount + " targetFps=" + Application.targetFrameRate + " bgLoadPrio=" + Application.backgroundLoadingPriority);

            PortLog.Stage("PERF_TUNING", "vSync=" + QualitySettings.vSyncCount + " targetFps=" + Application.targetFrameRate
                + " reuseCollisionCb=" + Physics.reuseCollisionCallbacks + " bgLoadPrio=" + Application.backgroundLoadingPriority);
        }

        void EnforceLandscape()
        {
            try
            {
                Screen.autorotateToPortrait = false;
                Screen.autorotateToPortraitUpsideDown = false;
                Screen.autorotateToLandscapeLeft = true;
                Screen.autorotateToLandscapeRight = true;
                // 只在处于竖屏时纠正方向，避免每 0.5s 重写 Screen.orientation 触发 Surface 横竖屏重建抖动。
                if (Screen.orientation != ScreenOrientation.LandscapeLeft && Screen.orientation != ScreenOrientation.LandscapeRight)
                    Screen.orientation = ScreenOrientation.LandscapeLeft;
            }
            catch (Exception e) { PortLog.Warn("ORIENT_FAIL " + e.Message); }
        }

        static float ReadProcessRssMb()
        {
            try
            {
                if (System.IO.File.Exists("/proc/self/status"))
                {
                    foreach (string line in System.IO.File.ReadLines("/proc/self/status"))
                    {
                        if (line.StartsWith("VmRSS:"))
                        {
                            long kb;
                            if (long.TryParse(line.Substring(6).Replace("kB", "").Trim(), out kb)) return kb / 1024f;
                        }
                    }
                }
            }
            catch { }
            return 0f;
        }

        static long ReadMemAvailableMb()
        {
            try
            {
                if (System.IO.File.Exists("/proc/meminfo"))
                {
                    using (var sr = new System.IO.StreamReader("/proc/meminfo"))
                    {
                        string line;
                        while ((line = sr.ReadLine()) != null)
                        {
                            if (line.StartsWith("MemAvailable:"))
                            {
                                string v = line.Substring(13).Trim();
                                int sp = v.IndexOf(' ');
                                if (sp > 0) v = v.Substring(0, sp);
                                long kb;
                                if (long.TryParse(v, out kb)) return kb / 1024L;
                                return -1;
                            }
                        }
                    }
                }
            }
            catch { }
            return -1;
        }

        static void OnAppQuit() { try { PortLog.Flush(); } catch { } }

        void OnApplicationPause(bool paused)
        {
            if (paused) { try { PortLog.Flush(); } catch { } }
        }

        static float ReadPeakRssMb()
        {
            try
            {
                if (System.IO.File.Exists("/proc/self/status"))
                {
                    foreach (string line in System.IO.File.ReadLines("/proc/self/status"))
                    {
                        if (line.StartsWith("VmHWM:"))
                        {
                            long kb;
                            if (long.TryParse(line.Substring(6).Replace("kB", "").Trim(), out kb)) return kb / 1024f;
                        }
                    }
                }
            }
            catch { }
            return 0f;
        }

        void OnLowMemory()
        {
            // Never run UnloadUnusedAssets / GC synchronously inside OS low-memory callback (causes frame freeze).
            // Flag it and let Update start maintenance on the next frame without waiting for the 10s poll timer.
            _lowMemPending = true;
            _maintCooldown = 0f;
            try { PortLog.Warn("LOW_MEMORY_CALLBACK queued immediate async maintenance"); } catch { }
        }

        void StartMaintenance(string reason)
        {
            if (_maintRunning) return;
            try { StartCoroutine(MaintenanceRoutine(reason)); }
            catch { _maintRunning = false; }
        }

        IEnumerator MaintenanceRoutine(string reason)
        {
            _maintRunning = true;
            _lowMemPending = false;
            _sceneCleanPending = false;
            _maintCooldown = reason == "low_memory" ? 15f
                : reason == "sys_pressure" ? 20f : 45f;
            yield return null;

            float rssBefore = ReadProcessRssMb();
            long monoBefore = 0, monoAfter = 0;
            long unityAllocBefore = 0, unityAllocAfter = 0;
            long unityReservedBefore = 0, unityReservedAfter = 0;
            long availBefore = ReadMemAvailableMb();
            try { monoBefore = Profiler.GetMonoUsedSizeLong(); } catch { }
            try { unityAllocBefore = Profiler.GetTotalAllocatedMemoryLong(); unityReservedBefore = Profiler.GetTotalReservedMemoryLong(); } catch { }

            // Full managed collection BEFORE UnloadUnusedAssets so managed references released by GC
            // can actually be reclaimed by Unity's native unloader. This is triggered only by scene unload,
            // OS low-memory, system pressure or RSS threshold; a brief pause is accepted to avoid Android OOM kill.
            try { GC.Collect(); } catch { }
            yield return null;

            AsyncOperation op = null;
            try { op = Resources.UnloadUnusedAssets(); } catch { }
            if (op != null) yield return op;

            // Second collection cleans managed wrappers created during UnloadUnusedAssets.
            try { GC.Collect(); } catch { }
            yield return null;

            float rssAfter = ReadProcessRssMb();
            long availAfter = ReadMemAvailableMb();
            try { monoAfter = Profiler.GetMonoUsedSizeLong(); } catch { }
            try { unityAllocAfter = Profiler.GetTotalAllocatedMemoryLong(); unityReservedAfter = Profiler.GetTotalReservedMemoryLong(); } catch { }
            PortLog.Stage("MEM_CLEANUP_ASYNC",
                "reason=" + reason
                + " rssBeforeMb=" + rssBefore.ToString("F0") + " rssAfterMb=" + rssAfter.ToString("F0")
                + " monoBeforeMb=" + (monoBefore / 1048576L) + " monoAfterMb=" + (monoAfter / 1048576L)
                + " unityAllocBeforeMb=" + (unityAllocBefore / 1048576L) + " unityAllocAfterMb=" + (unityAllocAfter / 1048576L)
                + " unityReservedBeforeMb=" + (unityReservedBefore / 1048576L) + " unityReservedAfterMb=" + (unityReservedAfter / 1048576L)
                + " sysAvailBeforeMb=" + availBefore + " sysAvailAfterMb=" + availAfter);
            _maintRunning = false;
        }

        float _memCleanAccum;

        void Update()
        {
            int updateTick = _probeUpdateTicks + 1;
            _probeUpdateTicks = updateTick;
            _probeFrame = Time.frameCount;
            try { _probeSplashFinished = ProbeSplashFinished(); } catch { }
            if (updateTick <= 8)
            {
                PortLog.Stage("PROBE_UPDATE", "tick=" + updateTick + " frame=" + Time.frameCount
                    + " realtime=" + Time.realtimeSinceStartup.ToString("F2")
                    + " dt=" + Time.unscaledDeltaTime.ToString("F3")
                    + " splashFinished=" + _probeSplashFinished);
            }
            _probeTickAccum += Time.unscaledDeltaTime;
            if (_probeTickAccum >= 1f && _probeTickLogs < 20)
            {
                _probeTickLogs++;
                _probeTickAccum = 0f;
                PortLog.Stage("PROBE_TICK", "frame=" + Time.frameCount + " realtime=" + Time.realtimeSinceStartup.ToString("F2")
                    + " fpsFrames=" + _probeUpdateTicks + " splashFinished=" + _probeSplashFinished
                    + " preCull=" + _probePreCullCalls + " preRender=" + _probePreRenderCalls + " postRender=" + _probePostRenderCalls);
            }

            _memCleanAccum += Time.unscaledDeltaTime;
            if (_maintCooldown > 0f) _maintCooldown -= Time.unscaledDeltaTime;
            if (_sceneCleanDelay > 0f)
            {
                _sceneCleanDelay -= Time.unscaledDeltaTime;
                if (_sceneCleanDelay <= 0f && _sceneCleanPending && _maintCooldown <= 0f)
                    StartMaintenance("scene_unload");
            }
            // Respond to OS low-memory callback on the very next frame instead of waiting up to 10s.
            if (_lowMemPending && !_maintRunning && _maintCooldown <= 0f)
                StartMaintenance("low_memory");

            if (_memCleanAccum >= 10f)
            {
                _memCleanAccum = 0f;
                if (_maintCooldown <= 0f && !_maintRunning)
                {
                    float rssNow = ReadProcessRssMb();
                    long availNow = ReadMemAvailableMb();
                    bool sysPressure = availNow >= 0 && (availNow < 400L
                        || (_deviceRamMb > 0 && availNow < _deviceRamMb * 0.08f));
                    if (_lowMemPending) StartMaintenance("low_memory");
                    else if (sysPressure) StartMaintenance("sys_pressure");
                    else if (_sceneCleanPending) StartMaintenance("scene_unload");
                    else if (rssNow > _rssSoftLimitMb) StartMaintenance("rss_threshold");
                }
            }
            _orientTimer += Time.unscaledDeltaTime;
            if (_orientTimer >= 0.5f)
            {
                _orientTimer = 0f;
                EnforceLandscape();
                // do not force re-apply quality overrides
            }

            float dt = Time.unscaledDeltaTime;
            if (dt > 0f && dt < 1f)
            {
                _perfAccumTime += dt;
                _perfFrames++;
                if (dt > _perfWorstDelta) _perfWorstDelta = dt;
            }
            if (_perfAccumTime >= 20f)
            {
                try
                {
                    float avgFps = _perfFrames / _perfAccumTime;
                    float worstMs = _perfWorstDelta * 1000f;
                    long mem = GC.GetTotalMemory(false);
                    long memDeltaMb = _lastGcMem != 0 ? (mem - _lastGcMem) / (1024 * 1024) : 0;
                    _lastGcMem = mem;
                    float rssMb = ReadProcessRssMb();
                    if (rssMb > _peakRssMb) _peakRssMb = rssMb;
                    string qname = "";
                    try { qname = QualitySettings.names[QualitySettings.GetQualityLevel()]; } catch { }
                    float hwmMb = ReadPeakRssMb();
                    long monoUsedMb = 0, nativeReservedMb = 0, unityAllocMb = 0;
                    try { monoUsedMb = Profiler.GetMonoUsedSizeLong() / 1048576L; nativeReservedMb = Profiler.GetTotalReservedMemoryLong() / 1048576L; unityAllocMb = Profiler.GetTotalAllocatedMemoryLong() / 1048576L; } catch { }
                    long availMb = ReadMemAvailableMb();
                    PortLog.Stage("FPS_STAT", "avgFps=" + avgFps.ToString("F1") + " worstFrameMs=" + worstMs.ToString("F1")
                        + " rssMb=" + rssMb.ToString("F0") + " peakRssMb=" + _peakRssMb.ToString("F0")
                        + " hwmRssMb=" + hwmMb.ToString("F0") + " rssLimitMb=" + _rssSoftLimitMb.ToString("F0")
                        + " sysAvailMb=" + availMb
                        + " scenes=" + SceneManager.sceneCount
                        + " monoHeapMb=" + (mem / (1024 * 1024)) + " monoUsedMb=" + monoUsedMb
                        + " unityAllocMb=" + unityAllocMb
                        + " nativeReservedMb=" + nativeReservedMb + " memDeltaMb=" + memDeltaMb
                        + " quality=" + qname);
                }
                catch { }
                _perfAccumTime = 0f;
                _perfFrames = 0;
                _perfWorstDelta = 0f;
            }
        }
    }
}
