using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace RaftPort
{
    // 在 Android 上把真实手指触摸直接转换为 UGUI pointerDown/pointerUp/pointerClick。
    // 绕过 PlayerInput 设备配对与虚拟鼠标劫持，确保主菜单/弹窗 Button.onClick 稳定触发。
    [DefaultExecutionOrder(10000)]
    public class TouchUiClickBridge : MonoBehaviour
    {
        class Track
        {
            public Vector2 startPos;
            public Vector2 lastPos;
            public float startTime;
            public GameObject pressGo;
            public GameObject downHandlerGo;
            public GameObject upHandlerGo;
            public GameObject clickHandlerGo;
            public bool started;
        }

        readonly Dictionary<int, Track> _tracks = new Dictionary<int, Track>();
        readonly HashSet<int> _seen = new HashSet<int>();
        readonly List<RaycastResult> _results = new List<RaycastResult>(64);
        readonly List<EventSystem> _esCache = new List<EventSystem>(4);
        float _nextEsRefresh;

        void Awake()
        {
            // 保持覆盖层在场景里长期存活
        }

        EventSystem FindEs()
        {
            if (EventSystem.current != null && EventSystem.current.isActiveAndEnabled) return EventSystem.current;
            if (Time.unscaledTime >= _nextEsRefresh)
            {
                _nextEsRefresh = Time.unscaledTime + 1f;
                _esCache.Clear();
                _esCache.AddRange(Object.FindObjectsOfType<EventSystem>(false));
            }
            for (int i = 0; i < _esCache.Count; i++)
                if (_esCache[i] != null && _esCache[i].isActiveAndEnabled) return _esCache[i];
            return null;
        }

        bool RaycastFirst(EventSystem es, Vector2 pos, int pointerId, out RaycastResult first)
        {
            first = new RaycastResult();
            _results.Clear();
            var ped = new PointerEventData(es)
            {
                position = pos,
                pressPosition = pos,
                pointerId = pointerId,
                button = PointerEventData.InputButton.Left
            };
            es.RaycastAll(ped, _results);
            for (int i = 0; i < _results.Count; i++)
            {
                var r = _results[i];
                if (r.gameObject != null && r.gameObject.activeInHierarchy)
                {
                    first = r;
                    return true;
                }
            }
            return false;
        }

        PointerEventData MakePed(EventSystem es, Vector2 pos, Vector2 startPos, int pid, RaycastResult rr)
        {
            var ped = new PointerEventData(es)
            {
                position = pos,
                pressPosition = startPos,
                delta = pos - startPos,
                pointerId = pid,
                button = PointerEventData.InputButton.Left,
                clickCount = 1,
                eligibleForClick = true,
                pointerCurrentRaycast = rr,
                pointerPressRaycast = rr
            };
            return ped;
        }

        void Update()
        {
            if (Application.platform != RuntimePlatform.Android) return;
            int tc = Input.touchCount;
            if (tc == 0)
            {
                if (_tracks.Count > 0) _tracks.Clear();
                return;
            }

            _seen.Clear();
            for (int i = 0; i < tc; i++)
            {
                Touch t = Input.GetTouch(i);
                int fid = t.fingerId;
                _seen.Add(fid);

                if (t.phase == TouchPhase.Began)
                {
                    // 覆盖层自身的虚拟按键/摇杆手指不派发菜单点击
                    var ov = TouchControlsOverlay.Instance;
                    if (ov != null)
                    {
                        bool skip = false;
                        try { skip = ov.IsEditingLayout || ov.IsOverlayOwnedFinger(fid); } catch { }
                        if (skip) continue;
                    }

                    var tr = new Track { startPos = t.position, lastPos = t.position, startTime = Time.unscaledTime };
                    var es = FindEs();
                    if (es != null && RaycastFirst(es, t.position, fid, out var rr))
                    {
                        tr.pressGo = rr.gameObject;
                        tr.started = true;
                        tr.downHandlerGo = ExecuteEvents.GetEventHandler<IPointerDownHandler>(rr.gameObject);
                        tr.upHandlerGo = ExecuteEvents.GetEventHandler<IPointerUpHandler>(rr.gameObject);
                        tr.clickHandlerGo = ExecuteEvents.GetEventHandler<IPointerClickHandler>(rr.gameObject);
                        var ped = MakePed(es, t.position, t.position, fid, rr);
                        if (tr.downHandlerGo != null)
                        {
                            try { ExecuteEvents.Execute(tr.downHandlerGo, ped, ExecuteEvents.pointerDownHandler); }
                            catch (System.Exception e) { PortLog.Warn("TOUCH_CLICK down err: " + e.Message); }
                        }
                        try { es.SetSelectedGameObject(tr.downHandlerGo != null ? tr.downHandlerGo : tr.pressGo, ped); } catch { }
                    }
                    _tracks[fid] = tr;
                }
                else if (t.phase == TouchPhase.Moved || t.phase == TouchPhase.Stationary)
                {
                    if (_tracks.TryGetValue(fid, out var tr) && t.position.sqrMagnitude > 1f)
                        tr.lastPos = t.position;
                }
                else if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                {
                    Track tr;
                    if (!_tracks.TryGetValue(fid, out tr)) continue;
                    _tracks.Remove(fid);

                    Vector2 pos = t.position.sqrMagnitude > 1f ? t.position : tr.lastPos;
                    float dur = Time.unscaledTime - tr.startTime;
                    float dist = Vector2.Distance(tr.startPos, pos);
                    var es = FindEs();

                    if (tr.started && es != null)
                    {
                        bool upOk = RaycastFirst(es, pos, fid, out var rrUp);
                        if (!upOk) rrUp = new RaycastResult { gameObject = tr.pressGo };
                        var ped = MakePed(es, pos, tr.startPos, fid, rrUp);
                        if (tr.upHandlerGo != null)
                        {
                            try { ExecuteEvents.Execute(tr.upHandlerGo, ped, ExecuteEvents.pointerUpHandler); }
                            catch (System.Exception e) { PortLog.Warn("TOUCH_CLICK up err: " + e.Message); }
                        }

                        bool allowClick = t.phase == TouchPhase.Ended && tr.clickHandlerGo != null && (dist <= 75f || tr.pressGo == rrUp.gameObject || dur < 0.45f);
                        string clickName = tr.clickHandlerGo != null ? tr.clickHandlerGo.name : "null";
                        string btnLabel = "";
                        if (tr.clickHandlerGo != null)
                        {
                            var btn = tr.clickHandlerGo.GetComponent<Button>();
                            if (btn != null) btnLabel = btn.name + "(Button)";
                        }

                        if (allowClick)
                        {
                            try { ExecuteEvents.Execute(tr.clickHandlerGo, ped, ExecuteEvents.pointerClickHandler); }
                            catch (System.Exception e) { PortLog.Warn("TOUCH_CLICK click err: " + e.Message); }
                        }
                        PortLog.Stage("TOUCH_CLICK", "pos=(" + pos.x.ToString("F0") + "," + pos.y.ToString("F0") + ") hit="
                            + (tr.pressGo != null ? tr.pressGo.name : "null") + " clickGo=" + clickName + " btn=" + btnLabel
                            + " dur=" + dur.ToString("F2") + " d=" + dist.ToString("F0") + " fired=" + allowClick);
                    }
                }
            }

            if (_tracks.Count > 0)
            {
                var dead = new List<int>();
                foreach (var kv in _tracks) if (!_seen.Contains(kv.Key)) dead.Add(kv.Key);
                foreach (int k in dead)
                {
                    // 极端情况下系统丢失 Ended 事件，补发 pointerUp 防止按钮卡在按下态
                    var tr = _tracks[k];
                    if (tr.upHandlerGo != null)
                    {
                        var es = FindEs();
                        if (es != null)
                        {
                            try { ExecuteEvents.Execute(tr.upHandlerGo, MakePed(es, tr.lastPos, tr.startPos, k, new RaycastResult { gameObject = tr.pressGo }), ExecuteEvents.pointerUpHandler); } catch { }
                        }
                    }
                    _tracks.Remove(k);
                }
            }
        }
    }
}
