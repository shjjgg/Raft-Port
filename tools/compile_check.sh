#!/bin/sh
# 本地 C# 编译门禁（不依赖 Unity）：用 Roslyn csc + 原版 Managed 引用，
# 把 Assets/Scripts 下 2395 个 .cs 编成 Assembly-CSharp.dll，报错即 exit 1。
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
# 原版二进制与工具链不入库：用 RAFT_TOOLROOT 指向本地数据目录（含 _tools / Game/Raft_Data/Managed）
RAFT=${RAFT_TOOLROOT:-$(cd "$ROOT/.." && pwd)}
if [ ! -x "$RAFT/_tools/dotnet" ]; then
  echo "[compile] 跳过：找不到 $RAFT/_tools/dotnet（设置 RAFT_TOOLROOT 指向本地数据目录）"
  exit 0
fi
export DOTNET_ROOT="$RAFT/_tools"
export PATH="$RAFT/_tools:$PATH"
CSC="$RAFT/_tools/roslyn/tasks/netcore/bincore/csc.dll"
MAN="$RAFT/Game/Raft_Data/Managed"
OUT="${1:-/tmp/Assembly-CSharp.dll}"

REFS=$(ls "$MAN"/*.dll | grep -v "Assembly-CSharp.dll" | sed 's/^/-r:/' | tr '\n' ' ')
REFS="$REFS -r:$ROOT/Assets/Plugins/com.rlabrecque.steamworks.net.dll"

"$RAFT/_tools/dotnet" "$CSC" -nologo -nostdlib -target:library -langversion:latest -unsafe+ \
  -nowarn:1701,1702,0169,0414,0649,0067,0108,0219 \
  $REFS -out:"$OUT" $(find "$ROOT/Assets/Scripts" -name "*.cs" | tr '\n' ' ')
for sh in "$ROOT"/Assets/Shaders/Reconstructed/*.hlsl; do
  [ -e "$sh" ] || continue
  case "$(basename "$sh")" in
    *_VS.hlsl) stage=vert ;; *_PS.hlsl) stage=frag ;; *) stage=vert ;;
  esac
  "$RAFT/_tools/glslang/bin/glslangValidator" -D -S "$stage" -e main -V --hlsl-iomap -o /dev/null "$sh" >/dev/null \
    || { echo "[compile] SHADER FAIL: $sh"; exit 1; }
done
echo "[compile] shaders OK"
echo "[compile] OK -> $OUT"
