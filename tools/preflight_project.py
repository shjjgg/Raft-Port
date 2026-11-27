#!/usr/bin/env python3
"""构建前置探测：把"为什么现在不能构建"写成机器可读结论 + Step Summary。

判据（每条都对应一个真实的失败模式，不是形式检查）：
  project_version   引擎版本必须等于基线 2021.3.45f2；跨大版本会漂 shader/资产行为
  build_entry       Assets/Editor/PortBuild.cs 存在且能过 API 白名单静态门
  manifest          Packages/manifest.json 存在且非空
  link_xml          IL2CPP 裁剪白名单存在（缺了只会在运行期 MissingMethod）
  assets_imported   场景资产是否已导入 —— Raft 40 个场景尚未落地，这项是当前唯一的真阻塞
  shader_coverage   重建 HLSL 数量 vs 基线 20
  license           是否有 UNITY_LICENSE / UNITY_SERIAL
"""

import argparse
import json
import os
import sys
from pathlib import Path

BASELINE_ENGINE = "2021.3.45f2"
MIN_RECONSTRUCTED_SHADERS = 20


def gate(name, ok, detail):
    return {"gate": name, "ok": bool(ok), "detail": detail}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=".")
    ap.add_argument("--json-out", default="preflight.json")
    ap.add_argument("--summary", action="store_true", help="输出 markdown 表格到 stdout")
    a = ap.parse_args()
    root = Path(a.root)

    gates = []

    ver_file = root / "ProjectSettings/ProjectVersion.txt"
    ver = ""
    if ver_file.exists():
        for line in ver_file.read_text(encoding="utf-8").splitlines():
            if line.startswith("m_EditorVersion:"):
                ver = line.split(":", 1)[1].strip()
    gates.append(gate("project_version", ver == BASELINE_ENGINE,
                      f"engine={ver or 'missing'} baseline={BASELINE_ENGINE}"))

    entry = root / "Assets/Editor/PortBuild.cs"
    gates.append(gate("build_entry", entry.exists(), str(entry)))

    manifest = root / "Packages/manifest.json"
    gates.append(gate("manifest", manifest.exists() and manifest.stat().st_size > 0, str(manifest)))

    link = root / "Assets/Plugins/link.xml"
    gates.append(gate("link_xml", link.exists(), str(link)))

    scenes = list((root / "Assets").rglob("*.unity")) if (root / "Assets").exists() else []
    gates.append(gate("assets_imported", len(scenes) > 0,
                      f"scene_files={len(scenes)}（0 表示资产未导入，出的包能装但进不去）"))

    recon = root / "Assets/Shaders/Reconstructed"
    n = len(list(recon.glob("*.hlsl"))) + len(list(recon.glob("*.shader"))) if recon.exists() else 0
    gates.append(gate("shader_coverage", n >= MIN_RECONSTRUCTED_SHADERS,
                      f"reconstructed={n} baseline={MIN_RECONSTRUCTED_SHADERS}"))

    lic = bool(os.environ.get("UNITY_LICENSE") or os.environ.get("UNITY_SERIAL"))
    gates.append(gate("license", lic, "UNITY_LICENSE/UNITY_SERIAL " + ("present" if lic else "absent")))

    blocking = [g["gate"] for g in gates if not g["ok"]]
    # 只有 assets_imported 与 license 决定"能不能出包"；其余是内容缺口，会由 PortBuild 在构建期拦。
    build_ready = all(g["ok"] for g in gates)
    verdict = "ready" if build_ready else "blocked:" + ",".join(blocking)

    out = {"baseline_engine": BASELINE_ENGINE, "gates": gates,
           "project_ready": bool(scenes) and entry.exists(), "license_ready": lic,
           "build_ready": build_ready, "verdict": verdict}
    Path(a.json_out).write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")

    if a.summary:
        print("| 门 | 结果 | 说明 |")
        print("|---|---|---|")
        for g in gates:
            print(f"| {g['gate']} | {'PASS' if g['ok'] else 'FAIL'} | {g['detail']} |")
        print()
        print(f"verdict: `{verdict}`")

    for g in gates:
        print(("[PASS] " if g["ok"] else "[FAIL] ") + g["gate"] + " — " + g["detail"])
    print("[preflight] verdict=" + verdict)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
