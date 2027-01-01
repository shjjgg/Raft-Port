#!/bin/bash
# Live Unity build heartbeat mirror -> pushes LIVE.txt to orphan branch ci-live-status.
# Keeps original fields (updated_utc, library_size, ReadObjectThreaded warnings, Editor.log/docker tails)
# and adds cumulative shader_errors_total, oom_killed_total, last_compiling_shader.
# Required env: GH_TOKEN, GH_REPO, GH_RUN_ID.
# Optional env: GITHUB_WORKSPACE, MIRROR_WORK_DIR, MIRROR_STOP_FILE, MIRROR_MAX_LOOPS (for tests).
set -u
export GIT_TERMINAL_PROMPT=0
REPO_URL="https://x-access-token:${GH_TOKEN}@github.com/${GH_REPO}.git"
WORK="${MIRROR_WORK_DIR:-/tmp/live-log-work}"
STOP_FILE="${MIRROR_STOP_FILE:-/tmp/stop_unity_log_mirror}"
ROOT_DIR="${GITHUB_WORKSPACE:-.}"
MAX_LOOPS="${MIRROR_MAX_LOOPS:-0}"

rm -rf "$WORK"
if ! timeout 30 git clone --depth 1 --branch ci-live-status "$REPO_URL" "$WORK" 2>/dev/null; then
  mkdir -p "$WORK"
  (cd "$WORK" && git init -q && git remote add origin "$REPO_URL" && git checkout -q --orphan ci-live-status)
fi
cd "$WORK" || exit 1
git config user.name "ci-live-mirror"
git config user.email "ci@users.noreply.github.com"
git config http.lowSpeedLimit 1000
git config http.lowSpeedTime 15

STREAK=0
PREV_WARNS=0
LOOP=0

while [ ! -f "$STOP_FILE" ]; do
  LOOP=$((LOOP + 1))
  NOW=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
  NOW_E=$(date -u +%s)
  CID=$(timeout 5 docker ps -q 2>/dev/null | head -1)
  TAIL_LINES=""
  DLOG=""
  WARNS=0
  SHADER_ERRS=0
  OOM_KILLS=0
  CUR_SHADER=""

  if [ -n "$CID" ]; then
    LF=$(timeout 8 docker exec "$CID" sh -c 'for p in $(pidof Unity 2>/dev/null); do L=$(tr "\000" "\n" < /proc/$p/cmdline 2>/dev/null | grep -A1 -- "-logFile" | tail -1); if [ -n "$L" ] && [ "$L" != "-" ] && [ -f "$L" ]; then echo "$L"; break; fi; done' 2>/dev/null | head -1)
    if [ -n "$LF" ]; then
      TAIL_LINES=$(timeout 10 docker exec "$CID" tail -n 120 "$LF" 2>/dev/null | tr -cd '\11\12\15\40-\176' | cut -c1-260)
      WARNS=$(timeout 8 docker exec "$CID" grep -c "Do not use ReadObjectThreaded" "$LF" 2>/dev/null || echo 0)
      SHADER_ERRS=$(timeout 8 docker exec "$CID" grep -c "Shader error" "$LF" 2>/dev/null || echo 0)
      OOM_KILLS=$(timeout 8 docker exec "$CID" grep -E -c '(^|[^A-Za-z])Killed([^A-Za-z]|$)|exit code 137' "$LF" 2>/dev/null || echo 0)
      CUR_SHADER=$(timeout 8 docker exec "$CID" grep "Compiling shader" "$LF" 2>/dev/null | tail -n 1 | cut -c1-140)
    else
      # Bound docker logs read so we never buffer hundreds of MB in bash or stall host I/O
      FULL_STREAM=$(timeout 12 docker logs --tail 8000 "$CID" 2>&1 || true)
      WARNS=$(printf '%s\n' "$FULL_STREAM" | grep -c 'Do not use ReadObjectThreaded' || true)
      SHADER_ERRS=$(printf '%s\n' "$FULL_STREAM" | grep -c 'Shader error' || true)
      OOM_KILLS=$(printf '%s\n' "$FULL_STREAM" | grep -E -c '(^|[^A-Za-z])Killed([^A-Za-z]|$)|exit code 137' || true)
      CUR_SHADER=$(printf '%s\n' "$FULL_STREAM" | grep 'Compiling shader' | tail -n 1 | cut -c1-140)
      TAIL_LINES=""
    fi
    DLOG=$(timeout 10 docker logs --tail 60 "$CID" 2>&1 | tr -cd '\11\12\15\40-\176' | cut -c1-260)
  fi

  WARNS=${WARNS:-0}; SHADER_ERRS=${SHADER_ERRS:-0}; OOM_KILLS=${OOM_KILLS:-0}
  if [ "${WARNS}" -gt 1000 ] 2>/dev/null && [ "${WARNS}" -gt "${PREV_WARNS}" ] 2>/dev/null; then
    STREAK=$((STREAK + 1))
  else
    STREAK=0
  fi
  PREV_WARNS=${WARNS}

  if [ $((LOOP % 10)) -eq 1 ] || [ -z "${LIB_SIZE_CACHE:-}" ]; then
    LIB_SIZE_CACHE=$(timeout 12 du -sh "$ROOT_DIR/Library" 2>/dev/null | cut -f1 || echo "?")
  fi
  LIB_SIZE="$LIB_SIZE_CACHE"
  {
    echo "updated_utc: $NOW"
    echo "runner_host_utc_epoch: $NOW_E"
    echo "container_id: $CID"
    echo "ReadObjectThreaded_warnings_total: $WARNS (livelock_streak=$STREAK)"
    echo "shader_errors_total: $SHADER_ERRS"
    echo "oom_killed_total: $OOM_KILLS"
    echo "last_compiling_shader: $CUR_SHADER"
    echo "library_size: ${LIB_SIZE:-0}"
    echo "===== unity Editor.log tail ====="
    echo "$TAIL_LINES"
    echo "===== docker logs tail ====="
    echo "$DLOG"
  } > LIVE.txt.tmp
  mv LIVE.txt.tmp LIVE.txt

  if [ $((LOOP % 2)) -eq 1 ] || [ "$LOOP" -eq 1 ]; then
    git add LIVE.txt 2>/dev/null || true
    timeout 15 git commit -q -m "live $NOW" 2>/dev/null || true
    timeout 15 git push -q origin HEAD:ci-live-status 2>/dev/null || timeout 15 git push -q -f origin HEAD:ci-live-status 2>/dev/null || true
  fi

  if [ "$STREAK" -ge 4 ]; then
    timeout 15 curl -s -X POST -H "Authorization: token ${GH_TOKEN}" \
      -H "Accept: application/vnd.github+json" \
      "https://api.github.com/repos/${GH_REPO}/actions/runs/${GH_RUN_ID}/cancel" >/dev/null 2>&1 || true
    touch "$STOP_FILE"
  fi
  if [ "$MAX_LOOPS" -gt 0 ] 2>/dev/null && [ "$LOOP" -ge "$MAX_LOOPS" ]; then
    break
  fi
  sleep 30
done
