using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// 统一日志：同时写 Debug.Log（logcat）和 Application.persistentDataPath/logs/raft.log。
    /// 真机路径：/sdcard/Android/data/com.redbeet.raft.port/files/logs/raft.log
    ///
    /// P4.1：通过 Application.logMessageReceivedThreaded 把引擎/第三方脚本的
    /// Debug.Log / LogWarning / LogError / Exception / Assert 全部落到同一文件，
    /// 标记为 [UI]（Unity Info）/ [UW]（Warning）/ [UE]（Error/Exception/Assert）。
    /// 这样脚本异常、缺失脚本、Shader 报错等都能随 raft.log 一起回传。
    /// </summary>
    public static class PortLog
    {
        const string Tag = "RaftPort";
        const int MaxConditionChars = 4000;
        const int MaxStackChars = 1200;
        const int MaxManagedFrames = 3;
        static string _path;
        static bool _inited;
        static bool _hooked;
        static readonly object Gate = new object();
        [ThreadStatic] static bool _inWrite;

        public static string LogPath { get { return _path; } }

        public static void Init()
        {
            if (_inited) return;
            _inited = true;
            try
            {
                string dir = Path.Combine(Application.persistentDataPath, "logs");
                Directory.CreateDirectory(dir);
                _path = Path.Combine(dir, "raft.log");
                try
                {
                    // P4.3.6: 每次启动把上一次运行的日志转成 raft.prev.log（单份备份），
                    // 避免多次运行累积；当前会话从干净文件开始。
                    if (File.Exists(_path))
                    {
                        string prev = Path.Combine(dir, "raft.prev.log");
                        if (File.Exists(prev)) File.Delete(prev);
                        File.Move(_path, prev);
                    }
                }
                catch { /* 轮转失败不影响写 */ }
            }
            catch (Exception e)
            {
                Debug.LogWarning("[" + Tag + "] PortLog init failed: " + e.Message);
            }

            if (!_hooked)
            {
                _hooked = true;
                try { Application.logMessageReceivedThreaded += OnUnityLog; }
                catch { /* ignore */ }
            }
        }

        public static void Info(string msg) { Write("I", msg); }
        public static void Warn(string msg) { Write("W", msg); }
        public static void Error(string msg) { Write("E", msg); }

        public static void Stage(string stage, string detail)
        {
            Write("S", "## STAGE " + stage + " " + (detail ?? string.Empty));
        }

        static readonly Dictionary<string, int> _lastMs = new Dictionary<string, int>();
        static readonly Dictionary<string, int> _foldCount = new Dictionary<string, int>();
        const int SameLogIntervalMs = 5000; // 相同消息 2 秒内只记 1 条，其余折叠计数（防刷屏写爆日志/卡顿）

        // P5 占位 shader / 计算着色器类报错：首现消息即可，不带堆栈（堆栈几乎全是原生 so 地址帧）。
        static readonly string[] ShaderMarkers =
        {
            "Invalid pass number", "kernelIndex", "RenderingCommandBuffer", "Unknown material",
            "subshader", "UltimateWater", "BilateralBlur", "VolumetricLight", "Spectrum",
            "Foam/Global", "Depth Copy", "Subsurface", "Water Spectrum",
        };

        static bool IsShaderIssue(string condition)
        {
            if (string.IsNullOrEmpty(condition)) return false;
            foreach (var m in ShaderMarkers)
            {
                if (condition.IndexOf(m, StringComparison.OrdinalIgnoreCase) >= 0) return true;
            }
            return false;
        }

        static string SanitizeStack(string condition, string stack)
        {
            if (string.IsNullOrEmpty(stack)) return string.Empty;
            if (IsShaderIssue(condition)) return string.Empty;
            var kept = new List<string>();
            int frames = 0;
            foreach (var raw in stack.Split('\n'))
            {
                string ln = raw.Trim();
                if (ln.Length == 0) continue;
                if (ln.StartsWith("#") && ln.Contains("0x")) continue; // 原生 so 地址帧
                if (ln.Contains(".so")) continue;
                kept.Add(ln);
                if (++frames >= MaxManagedFrames) break;
            }
            string s = string.Join("\n", kept);
            if (s.Length > MaxStackChars) s = s.Substring(0, MaxStackChars) + "…(truncated)";
            return s;
        }

        static void OnUnityLog(string condition, string stackTrace, LogType type)
        {
            try
            {
                if (_inWrite) return; // PortLog 自己调到 Debug.Log*，不重复记、不递归
                if (condition != null && condition.IndexOf("[RaftPort]", StringComparison.Ordinal) >= 0) return;
                string lvl;
                int prio; // 0=info 1=warn 2=error
                switch (type)
                {
                    case LogType.Error:
                    case LogType.Exception:
                    case LogType.Assert:
                        lvl = "UE"; prio = 2; break;
                    case LogType.Warning:
                        lvl = "UW"; prio = 1; break;
                    default:
                        lvl = "UI"; prio = 0; break;
                }
                string c0 = condition ?? "(null)";
                string key = lvl + "|" + (c0.Length > 160 ? c0.Substring(0, 160) : c0);
                int nowMs = Environment.TickCount;
                int folded;
                int last;
                bool firstOrExpired;
                lock (Gate)
                {
                    if (_lastMs.Count > 600) { _lastMs.Clear(); _foldCount.Clear(); }
                    if (!_lastMs.TryGetValue(key, out last)) { firstOrExpired = true; }
                    else
                    {
                        int dt = unchecked(nowMs - last);
                        firstOrExpired = dt < 0 || dt >= SameLogIntervalMs;
                    }
                    if (firstOrExpired)
                    {
                        _foldCount.TryGetValue(key, out folded);
                        _lastMs[key] = nowMs;
                        _foldCount[key] = 0;
                    }
                    else
                    {
                        _foldCount.TryGetValue(key, out folded);
                        _foldCount[key] = folded + 1;
                        return; // 折叠：不写盘
                    }
                }
                string c = c0;
                if (c.Length > MaxConditionChars) c = c.Substring(0, MaxConditionChars) + "…(truncated)";
                string s = SanitizeStack(c0, stackTrace ?? string.Empty);
                string suffix = folded > 0 ? " (同类消息折叠了 " + folded + " 次)" : string.Empty;
                Append(lvl, prio, c + suffix + (s.Length > 0 ? "\n" + s : string.Empty));
            }
            catch { /* 日志钩子永不抛 */ }
        }

        static void Write(string level, string msg)
        {
            string line = DateTime.Now.ToString("HH:mm:ss.fff") + " [" + level + "][" + Tag + "] " + msg;
            if (_inWrite)
            {
                // 正在从 Debug.Log 的回调里重入：只写文件，不再调 Debug
                AppendPlain(line);
                return;
            }
            _inWrite = true;
            try
            {
                if (level == "E") Debug.LogError(line);
                else if (level == "W") Debug.LogWarning(line);
                else Debug.Log(line);
            }
            catch { }
            finally { _inWrite = false; }

            if (!_inited) Init();
            AppendPlain(line);
        }

        static void AppendPlain(string line)
        {
            if (!_inited) Init();
            if (string.IsNullOrEmpty(_path)) return;
            lock (Gate)
            {
                try { File.AppendAllText(_path, line + "\n", Encoding.UTF8); }
                catch { /* 忽略磁盘写失败，logcat 仍有 */ }
            }
        }

        static void Append(string level, int prio, string body)
        {
            if (!_inited) Init();
            if (string.IsNullOrEmpty(_path)) return;
            string head = DateTime.Now.ToString("HH:mm:ss.fff") + " [" + level + "][" + Tag + "] ";
            // 多行缩进，方便人看/机器切
            StringBuilder sb = new StringBuilder();
            sb.Append(head).Append(body.Replace("\r", "").Replace("\n", "\n    ")).Append("\n");
            lock (Gate)
            {
                try
                {
                    if (File.Exists(_path) && new FileInfo(_path).Length > 4 * 1024 * 1024) return; // 不在这里轮转，避免打断关键现场
                    File.AppendAllText(_path, sb.ToString(), Encoding.UTF8);
                }
                catch { }
            }
            if (prio >= 2 && !_inWrite)
            {
                _inWrite = true;
                try { Debug.LogError(head + "(unity) " + body); } catch { }
                finally { _inWrite = false; }
            }
        }
    }
}