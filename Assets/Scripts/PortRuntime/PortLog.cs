using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using System.Threading;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// 统一日志（内核/I/O 优化版）：写 Debug.Log（logcat）与 Application.persistentDataPath/logs/raft.log。
    /// 公开接口与旧版完全一致：LogPath / Init / Info / Warn / Error / Stage，另增 Flush 用于退后台或退出前保存现场。
    /// 优化点：
    /// 1) 调用方只把字符串放入内存队列（O(1) 入队），不在主线程做文件打开/关闭或磁盘 I/O，也不用 FileInfo 查大小；
    /// 2) 单个后台低优先级线程常驻一个 FileStream + 64KB StreamWriter 批量写，排空队列或每 250ms 刷到页缓存（不 fsync）；
    /// 3) 队列上限 5000 行，洪峰只计 dropped 数并在恢复时汇总写一行，防止日志撑爆内存；
    /// 4) 去掉旧版把引擎 UE 错误再调 Debug.LogError 的二次镜像（Unity 原生已写 logcat，旧逻辑会让错误在 logcat 写两遍）。
    /// </summary>
    public static class PortLog
    {
        const string Tag = "RaftPort";
        const int MaxConditionChars = 4000;
        const int MaxStackChars = 1200;
        const int MaxManagedFrames = 3;
        const long MaxLogBytes = 4L * 1024 * 1024;
        const int MaxQueueLines = 5000;
        const int SameLogIntervalMs = 5000;
        const string TimeFormat = "HH:mm:ss.fff";

        static string _path;
        static bool _inited;
        static bool _hooked;

        static readonly object IoGate = new object();
        static readonly Queue<string> Pending = new Queue<string>(512);
        static readonly StringBuilder BatchBuilder = new StringBuilder(16384);
        static readonly AutoResetEvent WakeSignal = new AutoResetEvent(false);

        static Thread _ioThread;
        static FileStream _fileStream;
        static StreamWriter _streamWriter;
        static bool _streamOpen;
        static long _fileBytes;
        static long _droppedCount;
        static DateTime _lastFlushUtc = DateTime.MinValue;

        static readonly object FoldGate = new object();
        static readonly Dictionary<string, int> LastLogMs = new Dictionary<string, int>();
        static readonly Dictionary<string, int> FoldCounter = new Dictionary<string, int>();

        [ThreadStatic] static bool _inPortLogCall;

        public static string LogPath { get { return _path; } }

        public static void Init()
        {
            lock (IoGate)
            {
                if (_inited) return;
                _inited = true;
                try
                {
                    string dir = Path.Combine(Application.persistentDataPath, "logs");
                    Directory.CreateDirectory(dir);
                    string p = Path.Combine(dir, "raft.log");
                    try
                    {
                        if (File.Exists(p))
                        {
                            string prev = Path.Combine(dir, "raft.prev.log");
                            if (File.Exists(prev)) File.Delete(prev);
                            File.Move(p, prev);
                        }
                    }
                    catch { }
                    _path = p;
                    _fileBytes = 0;
                }
                catch (Exception e)
                {
                    try { Debug.LogWarning("[" + Tag + "] PortLog init failed: " + e.Message); } catch { }
                }

                if (_ioThread == null)
                {
                    try
                    {
                        _ioThread = new Thread(IoLoop)
                        {
                            IsBackground = true,
                            Name = "RaftPortLogIO",
                            Priority = System.Threading.ThreadPriority.BelowNormal
                        };
                        _ioThread.Start();
                    }
                    catch { }
                }
            }

            if (!_hooked)
            {
                _hooked = true;
                try { Application.logMessageReceivedThreaded += OnUnityLog; } catch { }
                try { Application.quitting += Flush; } catch { }
            }
        }

        public static void Info(string msg) { Write("I", msg); }
        public static void Warn(string msg) { Write("W", msg); }
        public static void Error(string msg) { Write("E", msg); }

        public static void Stage(string stage, string detail)
        {
            Write("S", "## STAGE " + stage + " " + (detail ?? string.Empty));
        }

        // Thread-safe watchdog output: enqueue directly without touching Unity APIs.
        public static void Watchdog(string msg)
        {
            try
            {
                if (!_inited || string.IsNullOrEmpty(_path)) return;
                string line = DateTime.Now.ToString(TimeFormat, CultureInfo.InvariantCulture) + " [WD][" + Tag + "] " + msg;
                lock (IoGate)
                {
                    if (Pending.Count >= MaxQueueLines) return;
                    Pending.Enqueue(line);
                }
                WakeSignal.Set();
            }
            catch { }
        }

        public static void Flush()
        {
            try
            {
                lock (IoGate)
                {
                    if (!_inited) return;
                    for (int i = 0; i < 64; i++)
                    {
                        if (WriteBatchUnsafe(512) <= 0) break;
                    }
                    if (_streamOpen && _streamWriter != null)
                    {
                        try { _streamWriter.Flush(); _lastFlushUtc = DateTime.UtcNow; }
                        catch { CloseStreamUnsafe(); }
                    }
                }
            }
            catch { }
        }

        static void IoLoop()
        {
            while (true)
            {
                int written = 0;
                try
                {
                    lock (IoGate)
                    {
                        written = WriteBatchUnsafe(256);
                    }
                }
                catch { written = 0; }

                if (written < 256) WakeSignal.WaitOne(80);
                else Thread.Sleep(1);
            }
        }

        // 仅可在持有 IoGate 锁时调用
        static void EnsureStreamUnsafe()
        {
            if (_streamOpen && _streamWriter != null && _fileStream != null) return;
            if (string.IsNullOrEmpty(_path)) return;
            try
            {
                _fileStream = new FileStream(_path, FileMode.Append, FileAccess.Write, FileShare.ReadWrite, 65536);
                _streamWriter = new StreamWriter(_fileStream, new UTF8Encoding(false), 65536) { AutoFlush = false };
                long existing = _fileStream.Length;
                if (existing > _fileBytes) _fileBytes = existing;
                _lastFlushUtc = DateTime.UtcNow;
                _streamOpen = true;
            }
            catch
            {
                CloseStreamUnsafe();
            }
        }

        static void CloseStreamUnsafe()
        {
            try { if (_streamWriter != null) _streamWriter.Dispose(); } catch { }
            try { if (_fileStream != null) _fileStream.Dispose(); } catch { }
            _streamWriter = null;
            _fileStream = null;
            _streamOpen = false;
        }

        static int WriteBatchUnsafe(int maxLines)
        {
            if (!_inited || string.IsNullOrEmpty(_path)) return 0;
            EnsureStreamUnsafe();
            if (!_streamOpen || _streamWriter == null) return 0;

            if (_fileBytes >= MaxLogBytes)
            {
                Pending.Clear();
                _droppedCount = 0;
                return 0;
            }

            BatchBuilder.Length = 0;
            int count = 0;
            while (Pending.Count > 0 && count < maxLines)
            {
                string line = Pending.Dequeue();
                if (line == null) continue;
                BatchBuilder.Append(line).Append('\n');
                count++;
            }

            long dropped = _droppedCount;
            if (dropped > 0)
            {
                _droppedCount = 0;
                BatchBuilder.Append(DateTime.Now.ToString(TimeFormat, CultureInfo.InvariantCulture))
                             .Append(" [RaftPort] PortLog dropped burst lines=").Append(dropped).Append('\n');
            }

            if (BatchBuilder.Length == 0) return count;

            string payload = BatchBuilder.ToString();
            try
            {
                _streamWriter.Write(payload);
                _fileBytes += Encoding.UTF8.GetByteCount(payload);
                if (Pending.Count == 0 || (DateTime.UtcNow - _lastFlushUtc).TotalMilliseconds >= 250)
                {
                    _streamWriter.Flush();
                    _lastFlushUtc = DateTime.UtcNow;
                }
            }
            catch
            {
                CloseStreamUnsafe();
            }
            return count;
        }

        static void EnqueueLine(string rawWithTrailingNewline)
        {
            if (!_inited) Init();
            if (string.IsNullOrEmpty(_path)) return;
            lock (IoGate)
            {
                if (_fileBytes >= MaxLogBytes) return;
                if (Pending.Count >= MaxQueueLines) { _droppedCount++; return; }
                Pending.Enqueue(rawWithTrailingNewline);
            }
            WakeSignal.Set();
        }

        static readonly string[] ShaderMarkers =
        {
            "Invalid pass number", "kernelIndex", "RenderingCommandBuffer", "Unknown material",
            "subshader", "SubShader", "Shader error", "Shader warning", "UltimateWater", "BilateralBlur",
            "VolumetricLight", "Spectrum", "Foam/Global", "Depth Copy", "Subsurface", "Water Spectrum"
        };

        static bool IsShaderIssue(string condition)
        {
            if (string.IsNullOrEmpty(condition)) return false;
            for (int i = 0; i < ShaderMarkers.Length; i++)
            {
                if (condition.IndexOf(ShaderMarkers[i], StringComparison.OrdinalIgnoreCase) >= 0) return true;
            }
            return false;
        }

        static string SanitizeStack(string condition, string stack)
        {
            if (string.IsNullOrEmpty(stack)) return string.Empty;
            if (IsShaderIssue(condition)) return string.Empty;
            var sb = new StringBuilder(256);
            int frames = 0;
            string[] parts = stack.Split('\n');
            for (int i = 0; i < parts.Length && frames < MaxManagedFrames; i++)
            {
                string ln = parts[i].Trim();
                if (ln.Length == 0) continue;
                if (ln.StartsWith("#", StringComparison.Ordinal) && ln.Contains("0x")) continue;
                if (ln.Contains(".so") || ln.Contains("libunity")) continue;
                if (frames > 0) sb.Append('\n');
                sb.Append(ln);
                frames++;
            }
            string s = sb.ToString();
            if (s.Length > MaxStackChars) s = s.Substring(0, MaxStackChars) + "…(truncated)";
            return s;
        }

        static void OnUnityLog(string condition, string stackTrace, LogType type)
        {
            try
            {
                if (_inPortLogCall) return;
                if (condition != null && condition.IndexOf("[RaftPort]", StringComparison.Ordinal) >= 0) return;

                string lvl;
                switch (type)
                {
                    case LogType.Error:
                    case LogType.Exception:
                    case LogType.Assert:
                        lvl = "UE"; break;
                    case LogType.Warning:
                        lvl = "UW"; break;
                    default:
                        lvl = "UI"; break;
                }

                string c0 = condition ?? "(null)";
                string key = lvl + "|" + (c0.Length > 160 ? c0.Substring(0, 160) : c0);
                int nowMs = Environment.TickCount;
                int folded = 0;
                int last;
                bool firstOrExpired;
                lock (FoldGate)
                {
                    if (LastLogMs.Count > 600) { LastLogMs.Clear(); FoldCounter.Clear(); }
                    if (!LastLogMs.TryGetValue(key, out last)) firstOrExpired = true;
                    else
                    {
                        int dt = unchecked(nowMs - last);
                        firstOrExpired = dt < 0 || dt >= SameLogIntervalMs;
                    }

                    FoldCounter.TryGetValue(key, out folded);
                    if (firstOrExpired)
                    {
                        LastLogMs[key] = nowMs;
                        FoldCounter[key] = 0;
                    }
                    else
                    {
                        FoldCounter[key] = folded + 1;
                        return;
                    }
                }

                string c = c0.Length > MaxConditionChars ? c0.Substring(0, MaxConditionChars) + "…(truncated)" : c0;
                string s = SanitizeStack(c0, stackTrace ?? string.Empty);
                string suffix = folded > 0 ? " (同类消息折叠了 " + folded + " 次)" : string.Empty;
                string body = (c + suffix + (s.Length > 0 ? "\n" + s : string.Empty)).Replace("\r", "").Replace("\n", "\n    ");
                string head = DateTime.Now.ToString(TimeFormat, CultureInfo.InvariantCulture) + " [" + lvl + "][" + Tag + "] ";
                EnqueueLine(head + body);
            }
            catch { }
        }

        static void Write(string level, string msg)
        {
            string line = DateTime.Now.ToString(TimeFormat, CultureInfo.InvariantCulture) + " [" + level + "][" + Tag + "] " + msg;
            if (!_inited) Init();
            EnqueueLine(line);

            if (_inPortLogCall) return;
            _inPortLogCall = true;
            try
            {
                if (level == "E") Debug.LogError(line);
                else if (level == "W") Debug.LogWarning(line);
                else Debug.Log(line);
            }
            catch { }
            finally { _inPortLogCall = false; }
        }
    }
}
