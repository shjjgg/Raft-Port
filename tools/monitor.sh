#!/bin/bash
# 每 60s 打一条快照：构建进程、批处理进度、内存、产物体积、最近错误
cd "$(dirname "$0")/.." || exit 1
while true; do
  ts=$(date "+%H:%M:%S")
  unity=$(pgrep -f "PortAndroidProbe" | head -1)
  ustage=$(grep -a -E "IL2CPP|il2cpp|Gradle|BUILD SUCCESS|Build succeeded|BUILD FAILED" /tmp/and2.log 2>/dev/null | tail -1 | cut -c1-90)
  bl=$(pgrep -f "batch_levels.py" | head -1)
  lv=$(tail -1 logs/batch_levels.out 2>/dev/null | cut -c1-90)
  mem=$(free -m | awk '/Mem:/{print $3"/"$2"MB"}')
  sz=$(du -sh Assets/ScenesExport 2>/dev/null | cut -f1)
  echo "$ts unity=${unity:-off} [${ustage:-no-stage}] batch=${bl:-off} [${lv}] mem=$mem assets=$sz" >> logs/monitor.log
  sleep 60
done
