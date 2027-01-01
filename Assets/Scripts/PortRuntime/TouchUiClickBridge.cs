using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace RaftPort
{
    // Converts real Android touches into UGUI pointer/down/up/click events on the Button root object
    // (mirrors PointerInputModule press semantics), bypassing PlayerInput action-map focus quirks.
    // Purely additive to input, includes debounce and rich diagnostics to raft.log.
    [DefaultExecutionOrder(10000)]
    public class TouchUiClickBridge : MonoBehaviour
    {
        class Track
        {
            public Vector2 startPos;
            public Vector2 lastPos;
            public float startTime;
            public GameObject rawGo;        // raw raycast hit (rawPointerPress)
            public GameObject downGo;       // IPointerDownHandler target
            public GameObject clickGo;      // IPointerClickHandler target (Button root)
            public bool started;
        }

        readonly Dictionary<int, Track> _tracks = new Dictionary<int, Track>();
        readonly HashSet<int> _seen = new HashSet<int>();
        readonly List<RaycastResult> _results = new List<RaycastResult>(64);
        readonly Dictionary<int, float> _lastClickById = new Dictionary<int, float>();
        readonly List<int> _deadKeys = new List<int>(16);

        static void ExecDown(GameObject go, BaseEventData ped) { ExecuteEvents.Execute(go, ped, ExecuteEvents.pointerDownHandler); }
        static void ExecUp(GameObject go, BaseEventData ped) { ExecuteEvents.Execute(go, ped, ExecuteEvents.pointerUpHandler); }
        static void ExecClick(GameObject go, BaseEventData ped) { ExecuteEvents.Execute(go, ped, ExecuteEvents.pointerClickHandler); }

        EventSystem FindEs()
        {
            if (EventSystem.current != null && EventSystem.current.isActiveAndEnabled) return EventSystem.current;
            var all = Object.FindObjectsOfType<EventSystem>(false);
            foreach (var e in all)
                if (e != null && e.isActiveAndEnabled) return e;
            return null;
        }

        bool RaycastTop(EventSystem es, Vector2 pos, int pid, out RaycastResult first, out string topHits)
        {
            first = new RaycastResult();
            _results.Clear();
            var ped = new PointerEventData(es) { position = pos, pressPosition = pos, pointerId = pid, button = PointerEventData.InputButton.Left };
            es.RaycastAll(ped, _results);
            int taken = 0;
            string summary = "";
            for (int i = 0; i < _results.Count; i++)
            {
                var r = _results[i];
                if (r.gameObject == null || !r.gameObject.activeInHierarchy) continue;
                if (taken == 0) first = r;
                if (taken < 4) summary += (taken > 0 ? ">" : "") + r.gameObject.name;
                taken++;
            }
            topHits = taken == 0 ? "(none)" : summary;
            return taken > 0;
        }

        PointerEventData MakePed(EventSystem es, Vector2 pos, Vector2 startPos, int pid, RaycastResult rr, GameObject pressGo, GameObject rawGo)
        {
            return new PointerEventData(es)
            {
                position = pos,
                pressPosition = startPos,
                delta = pos - startPos,
                pointerId = pid,
                button = PointerEventData.InputButton.Left,
                clickCount = 1,
                eligibleForClick = true,
                pointerCurrentRaycast = rr,
                pointerPressRaycast = rr,
                pointerPress = pressGo,
                rawPointerPress = rawGo
            };
        }

        void ReleaseTrack(int fid, Track tr, TouchPhase phase)
        {
            Vector2 pos = tr.lastPos;
            if (phase == TouchPhase.Ended || phase == TouchPhase.Canceled)
            {
                foreach (var t in Input.touches)
                    if (t.fingerId == fid) { pos = t.position; break; }
            }
            float dur = Time.unscaledTime - tr.startTime;
            float dist = Vector2.Distance(tr.startPos, pos);
            var es = FindEs();
            if (!tr.started || es == null)
            {
                _tracks.Remove(fid);
                return;
            }

            RaycastResult rrUp;
            string topHits;
            bool upOk = RaycastTop(es, pos, fid, out rrUp, out topHits);
            if (!upOk) rrUp = new RaycastResult { gameObject = tr.rawGo };

            var ped = MakePed(es, pos, tr.startPos, fid, rrUp, tr.clickGo, tr.rawGo);
            if (tr.downGo != null)
            {
                try { ExecUp(tr.downGo, ped); } catch (System.Exception e) { PortLog.Warn("TOUCH_CLICK up err: " + e.Message); }
            }

            bool isClick = phase == TouchPhase.Ended && tr.clickGo != null && (dist <= 90f || dur < 0.45f);
            bool fired = false;
            string extraInfo = "";
            if (isClick && tr.clickGo != null)
            {
                int cid = tr.clickGo.GetInstanceID();
                float lastT;
                if (_lastClickById.TryGetValue(cid, out lastT) && Time.unscaledTime - lastT < 0.25f)
                {
                    extraInfo = " (debounced)";
                }
                else
                {
                    _lastClickById[cid] = Time.unscaledTime;
                    try
                    {
                        ExecClick(tr.clickGo, ped);
                        fired = true;
                    }
                    catch (System.Exception e)
                    {
                        PortLog.Warn("TOUCH_CLICK click err: " + e.Message);
                        extraInfo = " err=" + e.Message;
                    }
                    var btn = tr.clickGo.GetComponent<Button>();
                    var gr = tr.clickGo.GetComponentInParent<GraphicRaycaster>();
                    extraInfo += " onClickListeners=" + (btn != null ? btn.onClick.GetPersistentEventCount() : -1)
                        + " interactable=" + (btn != null && btn.IsInteractable())
                        + " grEnabled=" + (gr != null && gr.enabled);
                }
            }
            extraInfo += " es=" + es.name + " inputModule=" + (es.currentInputModule != null ? es.currentInputModule.GetType().Name : "null")
                + " isLoading=" + LoadSceneManager.IsLoadingScene;

            PortLog.Stage("TOUCH_CLICK", "pos=(" + pos.x.ToString("F0") + "," + pos.y.ToString("F0") + ") top=" + topHits
                + " hit=" + (tr.rawGo != null ? tr.rawGo.name : "null")
                + " clickGo=" + (tr.clickGo != null ? tr.clickGo.name : "null")
                + " dur=" + dur.ToString("F2") + " d=" + dist.ToString("F0")
                + " fired=" + fired + extraInfo + (phase != TouchPhase.Ended ? " phase=" + phase : ""));
            _tracks.Remove(fid);
        }

        void Update()
        {
            if (Application.platform != RuntimePlatform.Android) return;

            _seen.Clear();
            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                int fid = t.fingerId;
                _seen.Add(fid);

                if (t.phase == TouchPhase.Began)
                {
                    var ov = TouchControlsOverlay.Instance;
                    if (ov != null)
                    {
                        bool skip = false;
                        try { skip = ov.IsEditingLayout || ov.IsOverlayOwnedFinger(fid); } catch { }
                        if (skip) continue;
                    }

                    var tr = new Track { startPos = t.position, lastPos = t.position, startTime = Time.unscaledTime };
                    var es = FindEs();
                    if (es != null && RaycastTop(es, t.position, fid, out var rr, out _))
                    {
                        tr.rawGo = rr.gameObject;
                        tr.downGo = ExecuteEvents.GetEventHandler<IPointerDownHandler>(rr.gameObject);
                        tr.clickGo = ExecuteEvents.GetEventHandler<IPointerClickHandler>(rr.gameObject);
                        tr.started = true;
                        var ped = MakePed(es, t.position, t.position, fid, rr, tr.clickGo, tr.rawGo);
                        if (tr.downGo != null)
                        {
                            try { ExecDown(tr.downGo, ped); }
                            catch (System.Exception e) { PortLog.Warn("TOUCH_CLICK down err: " + e.Message); }
                        }
                    }
                    _tracks[fid] = tr;
                }
                else if (t.phase == TouchPhase.Moved || t.phase == TouchPhase.Stationary)
                {
                    Track tr;
                    if (_tracks.TryGetValue(fid, out tr)) tr.lastPos = t.position;
                }
                else if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled)
                {
                    Track tr;
                    if (_tracks.TryGetValue(fid, out tr)) ReleaseTrack(fid, tr, t.phase);
                }
            }

            // Safety: if Android delivered no Ended for a finger, release it instead of dropping silently.
            if (_tracks.Count > 0)
            {
                _deadKeys.Clear();
                foreach (var kv in _tracks)
                    if (!_seen.Contains(kv.Key) || Time.unscaledTime - kv.Value.startTime > 8f)
                        _deadKeys.Add(kv.Key);
                foreach (int k in _deadKeys)
                    if (_tracks.TryGetValue(k, out var tr)) ReleaseTrack(k, tr, TouchPhase.Canceled);
            }
        }
    }
}
