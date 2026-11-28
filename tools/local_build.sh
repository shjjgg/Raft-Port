#!/usr/bin/env bash
# 本地无头构建（基线 2021.3.45f2，走 unityci 官方编辑器，与 CI 同源）
#
# 前置（本机事实，见 docs/17）：
#   UNITY2021=/home/user/unityci2021/opt/unity/Editor/Unity   # 2021.3.45f2 (88f88f591b2e)
#   LIBSSL11=/home/user/libssl11                              # libssl.so.1.1 / libcrypto.so.1.1（宿主机只有 3.x）
#   SDK=/home/user/android-sdk  NDK=$SDK/ndk/26.1.10909125  JDK=/home/user/jdk17
#
# 为什么不直接跑编辑器：Bee 后端链接 libssl 1.1，宿主机只有 3.x 时直接
# "No usable version of libssl was found / Aborted"，表现为 "Scripts have compiler errors"，
# 极易误判成脚本错误。
set -eu
ROOT=${PROJECT_PATH:-$(cd "$(dirname "$0")/.." && pwd)}
UNITY=${UNITY2021:-/home/user/unityci2021/opt/unity/Editor/Unity}
LIBSSL=${LIBSSL11:-/home/user/libssl11}
SDK=${ANDROID_SDK_ROOT:-/home/user/android-sdk}
NDK=${ANDROID_NDK_ROOT:-$SDK/ndk/26.1.10909125}
JDK=${JAVA_HOME:-/home/user/jdk17}
LOG=${BUILD_LOG:-$ROOT/local_build.log}

[ -x "$UNITY" ] || { echo "[local] 找不到编辑器 $UNITY"; exit 1; }
[ -e "$LIBSSL/libssl.so.1.1" ] || echo "[local] 警告：$LIBSSL 缺 libssl.so.1.1，Bee 后端会 abort"

# 想放宽引擎版本必须显式给两个变量（缺理由仍然判死）
DRIFT_ARGS=()
if [ "${ALLOW_ENGINE_DRIFT:-0}" = "1" ]; then
  : "${ENGINE_DRIFT_REASON:?ALLOW_ENGINE_DRIFT=1 必须给 ENGINE_DRIFT_REASON}"
fi

LD_LIBRARY_PATH="$LIBSSL${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" \
"$UNITY" -batchmode -nographics -quit \
  -projectPath "$ROOT" \
  -androidSdkPath "$SDK" -androidNdkPath "$NDK" -jdkPath "$JDK" \
  -executeMethod PortBuild.StrictBuild \
  -buildPath "${BUILD_PATH:-builds/android}" \
  -logFile "$LOG"
rc=$?
echo "[local] unity exit=$rc (2=前置不满足 3=设置/shader 失败 4=产物不合格)"
exit $rc
