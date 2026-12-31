using System.Collections.Generic;
using UnityEngine;

namespace RaftPort
{
    /// <summary>
    /// 触屏虚拟输入状态中心。由 TouchControlsOverlay 写入，由 MyInput / CustomInputConfig / MouseLook 读取。
    /// 不替代键鼠，只做 OR 叠加，插键鼠/手柄时互不干扰。
    /// </summary>
    public static class TouchInputState
    {
        public static Vector2 MoveAxis; // x = Strafe (右为正), y = Walk (前为正)

        static readonly HashSet<string> HeldIds = new HashSet<string>();
        static readonly HashSet<string> DownIds = new HashSet<string>();
        static readonly HashSet<string> UpIds = new HashSet<string>();
        static readonly Dictionary<string, float> IdPulseTimers = new Dictionary<string, float>();

        static readonly HashSet<KeyCode> HeldKeys = new HashSet<KeyCode>();
        static readonly HashSet<KeyCode> DownKeys = new HashSet<KeyCode>();
        static readonly HashSet<KeyCode> UpKeys = new HashSet<KeyCode>();
        static readonly Dictionary<KeyCode, float> KeyPulseTimers = new Dictionary<KeyCode, float>();

        static float _lookX;
        static float _lookY;

        public static void ResetAllInput()
        {
            HeldIds.Clear(); DownIds.Clear(); UpIds.Clear(); IdPulseTimers.Clear();
            HeldKeys.Clear(); DownKeys.Clear(); UpKeys.Clear(); KeyPulseTimers.Clear();
            MoveAxis = Vector2.zero;
            _lookX = 0f; _lookY = 0f;
        }

        public static void SetIdHeld(string id, bool held)
        {
            if (string.IsNullOrEmpty(id)) return;
            if (held)
            {
                if (HeldIds.Add(id)) DownIds.Add(id);
            }
            else if (HeldIds.Remove(id))
            {
                UpIds.Add(id);
            }
        }

        public static void PulseId(string id, float duration = 0.14f)
        {
            if (string.IsNullOrEmpty(id)) return;
            SetIdHeld(id, true);
            IdPulseTimers[id] = duration;
        }

        public static void SetKeyHeld(KeyCode k, bool held)
        {
            if (held)
            {
                if (HeldKeys.Add(k)) DownKeys.Add(k);
            }
            else if (HeldKeys.Remove(k))
            {
                UpKeys.Add(k);
            }
        }

        public static void PulseKey(KeyCode k, float duration = 0.14f)
        {
            SetKeyHeld(k, true);
            KeyPulseTimers[k] = duration;
        }

        public static bool GetButtonDown(string id) { return DownIds.Contains(id); }
        public static bool GetButtonUp(string id) { return UpIds.Contains(id); }
        public static bool GetButton(string id) { return HeldIds.Contains(id); }

        public static float GetAxis(string id)
        {
            if (id == "Walk") return MoveAxis.y;
            if (id == "Strafe") return MoveAxis.x;
            return 0f;
        }

        public static bool RawGetKeyDown(KeyCode k) { return Input.GetKeyDown(k) || KeyDown(k); }
        public static bool KeyDown(KeyCode k) { return DownKeys.Contains(k); }
        public static bool KeyUp(KeyCode k) { return UpKeys.Contains(k); }
        public static bool KeyHeld(KeyCode k) { return HeldKeys.Contains(k); }

        public static void AddLook(float dx, float dy)
        {
            _lookX += dx;
            _lookY += dy;
        }

        public static float ConsumeLookX() { float v = _lookX; _lookX = 0f; return v; }
        public static float ConsumeLookY() { float v = _lookY; _lookY = 0f; return v; }

        public static void TickPulses(float dt)
        {
            if (IdPulseTimers.Count > 0)
            {
                var expired = new List<string>();
                var keys = new List<string>(IdPulseTimers.Keys);
                foreach (var k in keys)
                {
                    float rem = IdPulseTimers[k] - dt;
                    if (rem <= 0f) { expired.Add(k); IdPulseTimers.Remove(k); }
                    else IdPulseTimers[k] = rem;
                }
                foreach (var k in expired) SetIdHeld(k, false);
            }
            if (KeyPulseTimers.Count > 0)
            {
                var expired = new List<KeyCode>();
                var keys = new List<KeyCode>(KeyPulseTimers.Keys);
                foreach (var k in keys)
                {
                    float rem = KeyPulseTimers[k] - dt;
                    if (rem <= 0f) { expired.Add(k); KeyPulseTimers.Remove(k); }
                    else KeyPulseTimers[k] = rem;
                }
                foreach (var k in expired) SetKeyHeld(k, false);
            }
        }

        public static void EndFrame()
        {
            DownIds.Clear();
            UpIds.Clear();
            DownKeys.Clear();
            UpKeys.Clear();
        }
    }
}
