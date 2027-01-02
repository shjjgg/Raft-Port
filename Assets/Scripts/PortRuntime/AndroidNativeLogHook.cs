using System;
using System.IO;
using System.Runtime.InteropServices;
using System.Globalization;
using System.Text;
using System.Threading;
using AOT;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// Android 11+ liblog 进程内回调。仅用于无 adb 时保留 SIGABRT/JNI FATAL 前的原生日志；
    /// 不改变游戏逻辑，也不拦截或吞掉系统默认 logd/aborter 行为。
    /// </summary>
    internal static class AndroidNativeLogHook
    {
        const int AndroidLogWarn = 5;
        const int AndroidLogError = 6;
        const int AndroidLogFatal = 7;
        const long MaxFileBytes = 3L * 1024 * 1024;

        static readonly object FileGate = new object();
        static int _installed;
        static string _path;
        static string _backtracePath;
        static string _shaderPath;
        static long _writtenBytes;
        static long _shaderWrittenBytes;
        static readonly object ShaderGate = new object();
        const long MaxShaderLogBytes = 16L * 1024 * 1024;
        static LoggerCallback _loggerCallback;
        static AborterCallback _aborterCallback;

        [StructLayout(LayoutKind.Sequential)]
        struct AndroidLogMessage
        {
            public IntPtr StructSize;
            public int BufferId;
            public int Priority;
            public IntPtr Tag;
            public IntPtr File;
            public uint Line;
            public IntPtr Message;
        }

        [UnmanagedFunctionPointer(CallingConvention.Cdecl)]
        delegate void LoggerCallback(ref AndroidLogMessage message);

        [UnmanagedFunctionPointer(CallingConvention.Cdecl)]
        delegate void AborterCallback(IntPtr message);

        [DllImport("log", CallingConvention = CallingConvention.Cdecl)]
        static extern void __android_log_set_logger(LoggerCallback logger);

        [DllImport("log", CallingConvention = CallingConvention.Cdecl)]
        static extern void __android_log_set_aborter(AborterCallback aborter);

        [DllImport("log", CallingConvention = CallingConvention.Cdecl)]
        static extern void __android_log_logd_logger(ref AndroidLogMessage message);

        [DllImport("log", CallingConvention = CallingConvention.Cdecl)]
        static extern void __android_log_default_aborter(IntPtr abortMessage);

        [DllImport("raftabortdiag", CallingConvention = CallingConvention.Cdecl)]
        static extern void raft_abort_capture_backtrace([MarshalAs(UnmanagedType.LPStr)] string path);

        public static string LogPath { get { return _path; } }

        public static void Install()
        {
            if (Interlocked.Exchange(ref _installed, 1) != 0) return;
            if (Application.platform != RuntimePlatform.Android) return;

            try
            {
                string dir = Path.Combine(Application.persistentDataPath, "logs");
                Directory.CreateDirectory(dir);
                _path = Path.Combine(dir, "android-native.log");
                _backtracePath = Path.Combine(dir, "abort-backtrace.log");
                _shaderPath = Path.Combine(dir, "shader-upload.log");

                TryWrite("=== AndroidNativeLogHook install " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff") + " ===");
                TryWriteShader("=== shader-upload capture install " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.fff") + " ===");

                _loggerCallback = OnLogMessage;
                _aborterCallback = OnAborter;
                __android_log_set_logger(_loggerCallback);
                __android_log_set_aborter(_aborterCallback);

                TryWrite("logger and aborter callbacks installed");
            }
            catch (Exception e)
            {
                TryWrite("INSTALL_FAIL " + e.GetType().FullName + ": " + e.Message);
            }
        }

        [MonoPInvokeCallback(typeof(LoggerCallback))]
        static void OnLogMessage(ref AndroidLogMessage message)
        {
            // Preserve normal logcat behavior first. Our file capture must never break logging.
            try { __android_log_logd_logger(ref message); } catch { }

            try
            {
                int priority = message.Priority;
                string tag = ReadUtf8(message.Tag);
                string text = ReadUtf8(message.Message);

                if (IsShaderDiagnostic(priority, tag, text))
                {
                    TryWriteShader(DateTime.Now.ToString("HH:mm:ss.fff") + " [" + PriorityName(priority) + "] " + tag + ": " + text);
                }

                if (!ShouldPersist(priority, tag, text)) return;

                string sourceFile = ReadUtf8(message.File);
                string location = string.IsNullOrEmpty(sourceFile)
                    ? string.Empty
                    : " (" + sourceFile + ":" + message.Line + ")";

                string line = DateTime.Now.ToString("HH:mm:ss.fff")
                    + " [" + PriorityName(priority) + "] "
                    + tag + location + " " + text;
                TryWrite(line);
            }
            catch
            {
                // Logging code must not throw into native callers.
            }
        }

        [MonoPInvokeCallback(typeof(AborterCallback))]
        static void OnAborter(IntPtr abortMessage)
        {
            string message = string.Empty;
            try
            {
                message = ReadUtf8(abortMessage);
                TryWrite("ANDROID_ABORTER: " + message);
            }
            catch { }

            try
            {
                if (!string.IsNullOrEmpty(_backtracePath))
                {
                    string managedStack;
                    try { managedStack = Environment.StackTrace; }
                    catch (Exception stackEx) { managedStack = "<stack unavailable: " + stackEx.GetType().Name + ">"; }

                    File.AppendAllText(_backtracePath,
                        DateTime.Now.ToString("HH:mm:ss.fff") + " ANDROID_ABORTER: " + message + "\n"
                        + "=== MANAGED_STACK_BEGIN ===\n" + managedStack
                        + "\n=== MANAGED_STACK_END ===\n",
                        Encoding.UTF8);
                    raft_abort_capture_backtrace(_backtracePath);
                }
            }
            catch (Exception e)
            {
                TryWrite("BACKTRACE_CAPTURE_FAIL " + e.GetType().FullName + ": " + e.Message);
            }

            // Continue with Android's normal abort path so tombstone generation remains unchanged.
            try { __android_log_default_aborter(abortMessage); } catch { }
        }

        static bool IsShaderDiagnostic(int priority, string tag, string text)
        {
            // Unity logs the shader variant it uploads to the GPU driver at Debug level when
            // Project Settings > Graphics > Log Shader Compilation is enabled. The last line
            // written before vkCreateGraphicsPipelines usually names the crashing shader.
            if (priority < 3) return false;
            if (string.IsNullOrEmpty(text)) return false;

            if (text.IndexOf("Uploaded shader variant", StringComparison.OrdinalIgnoreCase) >= 0) return true;
            if (text.IndexOf("GPU driver", StringComparison.OrdinalIgnoreCase) >= 0) return true;
            if (text.IndexOf("shader", StringComparison.OrdinalIgnoreCase) >= 0 &&
                (priority >= AndroidLogWarn || (!string.IsNullOrEmpty(tag) && tag.IndexOf("Unity", StringComparison.OrdinalIgnoreCase) >= 0)))
                return true;
            if (text.IndexOf("vkCreate", StringComparison.OrdinalIgnoreCase) >= 0) return true;
            if (text.IndexOf("vulkan", StringComparison.OrdinalIgnoreCase) >= 0 && priority >= AndroidLogWarn) return true;
            return false;
        }

        static void TryWriteShader(string line)
        {
            if (string.IsNullOrEmpty(_shaderPath) || string.IsNullOrEmpty(line)) return;

            lock (ShaderGate)
            {
                try
                {
                    if (_shaderWrittenBytes >= MaxShaderLogBytes) return;
                    string payload = line.Replace("\r", " ").Replace("\n", "\\n") + "\n";
                    byte[] bytes = Encoding.UTF8.GetBytes(payload);
                    if (_shaderWrittenBytes + bytes.Length > MaxShaderLogBytes) return;
                    // Open/append/close synchronously so the line survives an immediate SIGSEGV
                    // in the GPU driver after the upload log call.
                    File.AppendAllText(_shaderPath, payload, Encoding.UTF8);
                    _shaderWrittenBytes += bytes.Length;
                }
                catch
                {
                    // Never affect rendering because of diagnostic file I/O.
                }
            }
        }

        static bool ShouldPersist(int priority, string tag, string text)
        {
            if (priority >= AndroidLogError) return true;
            if (priority < AndroidLogWarn) return false;

            if (string.IsNullOrEmpty(tag)) tag = string.Empty;
            if (string.IsNullOrEmpty(text)) text = string.Empty;

            if (tag.IndexOf("Unity", StringComparison.OrdinalIgnoreCase) >= 0 ||
                tag.IndexOf("ART", StringComparison.OrdinalIgnoreCase) >= 0 ||
                tag.IndexOf("AndroidRuntime", StringComparison.OrdinalIgnoreCase) >= 0 ||
                tag.IndexOf("DEBUG", StringComparison.OrdinalIgnoreCase) >= 0 ||
                tag.IndexOf("libc", StringComparison.OrdinalIgnoreCase) >= 0 ||
                tag.IndexOf("Raft", StringComparison.OrdinalIgnoreCase) >= 0)
                return true;

            return text.IndexOf("JNI", StringComparison.OrdinalIgnoreCase) >= 0 ||
                   text.IndexOf("abort", StringComparison.OrdinalIgnoreCase) >= 0 ||
                   text.IndexOf("SIGABRT", StringComparison.OrdinalIgnoreCase) >= 0 ||
                   text.IndexOf("FATAL", StringComparison.OrdinalIgnoreCase) >= 0 ||
                   text.IndexOf("exception", StringComparison.OrdinalIgnoreCase) >= 0;
        }

        static string PriorityName(int priority)
        {
            switch (priority)
            {
                case 2: return "V";
                case 3: return "D";
                case 4: return "I";
                case 5: return "W";
                case 6: return "E";
                case 7: return "F";
                default: return priority.ToString(CultureInfo.InvariantCulture);
            }
        }

        static string ReadUtf8(IntPtr pointer)
        {
            if (pointer == IntPtr.Zero) return string.Empty;

            int length = 0;
            while (length < 16384 && Marshal.ReadByte(pointer, length) != 0) length++;
            if (length == 0) return string.Empty;

            byte[] buffer = new byte[length];
            Marshal.Copy(pointer, buffer, 0, length);
            return Encoding.UTF8.GetString(buffer);
        }

        static void TryWrite(string line)
        {
            if (string.IsNullOrEmpty(_path) || string.IsNullOrEmpty(line)) return;

            lock (FileGate)
            {
                try
                {
                    if (_writtenBytes >= MaxFileBytes) return;

                    string payload = line.Replace("\r", " ").Replace("\n", "\\n") + "\n";
                    byte[] bytes = Encoding.UTF8.GetBytes(payload);
                    if (_writtenBytes + bytes.Length > MaxFileBytes) return;

                    File.AppendAllText(_path, payload, Encoding.UTF8);
                    _writtenBytes += bytes.Length;
                }
                catch
                {
                    // Never affect game startup because of diagnostic file I/O.
                }
            }
        }
    }
}
