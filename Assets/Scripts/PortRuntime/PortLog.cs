using System;
using System.IO;
using System.Text;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// 统一日志：同时写 Debug.Log（logcat）和 Application.persistentDataPath/logs/raft.log。
    /// 真机路径：/sdcard/Android/data/com.redbeet.raft.port/files/logs/raft.log
    /// </summary>
    public static class PortLog
    {
        const string Tag = "RaftPort";
        static string _path;
        static bool _inited;
        static readonly object Gate = new object();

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
                    if (File.Exists(_path) && new FileInfo(_path).Length > 4 * 1024 * 1024)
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
        }

        public static void Info(string msg) { Write("I", msg); }
        public static void Warn(string msg) { Write("W", msg); }
        public static void Error(string msg) { Write("E", msg); }

        public static void Stage(string stage, string detail)
        {
            Write("S", "## STAGE " + stage + " " + (detail ?? string.Empty));
        }

        static void Write(string level, string msg)
        {
            string line = DateTime.Now.ToString("HH:mm:ss.fff") + " [" + level + "][" + Tag + "] " + msg;
            if (level == "E") Debug.LogError(line);
            else if (level == "W") Debug.LogWarning(line);
            else Debug.Log(line);

            if (!_inited) Init();
            if (string.IsNullOrEmpty(_path)) return;
            lock (Gate)
            {
                try { File.AppendAllText(_path, line + "\n", Encoding.UTF8); }
                catch { /* 忽略磁盘写失败，logcat 仍有 */ }
            }
        }
    }
}