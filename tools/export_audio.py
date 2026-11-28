"""导出音频持管资产到 AudioHolding/StreamingAssets（二进制不入库，manifest 入仓）。

源：Raft/Game/Raft_Data/StreamingAssets
  · MasterBank.bank / MasterBank.strings.bank / VO_*_english.bank —— FMOD runtime bank
  · Haptics/*.wav —— HapticAudio.cs 直接 ReadAllBytes(StreamingAssets/Haptics/<f>.wav)

目标路径保持原版目录结构，后续 CI 注入通道确定后整体回包到 Assets/StreamingAssets。
Android 侧缺口：PC 包只带 Windows fmodstudio.dll，libfmod.so / libfmodstudio.so
需按 FMODUnity 版本另取 NDK 预编译库，台账记 Evidence/audio_export.json。

用法：python3 tools/export_audio.py
"""
import hashlib
import json
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT.parent / "Raft/Game/Raft_Data/StreamingAssets"
DST = ROOT / "AudioHolding/StreamingAssets"
MANIFEST = ROOT / "Evidence/audio_export.json"

BANK_GLOB = ["*.bank"]
HAPTIC_DIR = "Haptics"


def sha1(p: Path) -> str:
    h = hashlib.sha1()
    with p.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def main() -> None:
    if not SRC.is_dir():
        raise SystemExit(f"源目录不存在: {SRC}")
    DST.mkdir(parents=True, exist_ok=True)

    entries = []
    # FMOD banks（StreamingAssets 根）
    for pat in BANK_GLOB:
        for p in sorted(SRC.glob(pat)):
            rel = p.relative_to(SRC)
            out = DST / rel
            out.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(p, out)
            entries.append({
                "kind": "fmod_bank",
                "source": str(rel),
                "target": str(Path("StreamingAssets") / rel),
                "bytes": out.stat().st_size,
                "sha1": sha1(out),
            })

    # Haptics wav
    haptic_src = SRC / HAPTIC_DIR
    if haptic_src.is_dir():
        for p in sorted(haptic_src.glob("*.wav")):
            rel = p.relative_to(SRC)
            out = DST / rel
            out.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(p, out)
            entries.append({
                "kind": "haptic_wav",
                "source": str(rel),
                "target": str(Path("StreamingAssets") / rel),
                "bytes": out.stat().st_size,
                "sha1": sha1(out),
            })

    manifest = {
        "note": "二进制持管，不入库；CI 注入通道确定后回包 Assets/StreamingAssets",
        "source_root": str(SRC),
        "android_gaps": [
            "FMOD Android 原生库缺失：PC 包仅有 Plugins/x86_64/fmodstudio.dll；"
            "需补 libfmod.so / libfmodstudio.so（arm64-v8a，版本对齐 FMODUnity.dll）",
            "HapticAudio 读 wav 字节流做手柄震动波形；Android 无对应手柄 rumble 通道时需桩接",
        ],
        "entries": entries,
    }
    MANIFEST.parent.mkdir(parents=True, exist_ok=True)
    MANIFEST.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")

    banks = sum(e["bytes"] for e in entries if e["kind"] == "fmod_bank")
    wavs = [e for e in entries if e["kind"] == "haptic_wav"]
    print(f"banks={len(entries) - len(wavs)} bytes={banks}")
    print(f"haptic_wav={len(wavs)} bytes={sum(e['bytes'] for e in wavs)}")
    print(f"manifest={MANIFEST}")


if __name__ == "__main__":
    main()
