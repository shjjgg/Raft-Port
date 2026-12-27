#!/bin/bash
# 本地 Roslyn 编译检查 Scripts/PortRuntime（不依赖 Unity 编辑器）
set -e
DOTNET=/home/user/dotnet10/dotnet
CSC=/home/user/dotnet10/sdk/10.0.404/Roslyn/bincore/csc.dll
REF=/home/user/dotnet10/packs/Microsoft.NETCore.App.Ref/10.0.15/ref/net10.0
UENG=/home/user/Unity2021/Editor/Data/Managed/UnityEngine
OUT=${1:-/tmp/portruntime_check.dll}
REFS=""
for f in $REF/*.dll; do case "$f" in *System.Private.CoreLib.dll) ;; *) REFS="$REFS -r:$f";; esac; done
for f in $UENG/UnityEngine.CoreModule.dll $UENG/UnityEngine.AndroidJNIModule.dll $UENG/UnityEngine.UnityWebRequestModule.dll $UENG/UnityEngine.UnityWebRequestTextureModule.dll $UENG/UnityEngine.ImageConversionModule.dll $UENG/UnityEngine.IMGUIModule.dll $UENG/UnityEngine.UIModule.dll $UENG/UnityEngine.UIElementsModule.dll $UENG/UnityEngine.InputLegacyModule.dll $UENG/UnityEngine.ScreenCaptureModule.dll $UENG/UnityEngine.AssetBundleModule.dll $UENG/UnityEngine.JSONSerializeModule.dll; do
  [ -f "$f" ] && REFS="$REFS -r:$f"
done
for f in Assets/Plugins/UnityEngine.UI.dll; do [ -f "$f" ] && REFS="$REFS -r:$f"; done
$DOTNET $CSC -nologo -unsafe -target:library -langversion:9.0 -define:UNITY_ANDROID -nowarn:0618,0169,0414,0219 $REFS -out:$OUT Assets/Scripts/PortRuntime/*.cs
echo "COMPILE_OK $OUT"
