"""IL2CPP 兼容风险扫描：反编译源码 → 分类台账 Evidence/risk_scan.json。

扫描根：Raft/Decompiled/Assembly-CSharp（2394 个反编译 .cs，权威全集；
仓库 Assets/Scripts/Assembly-CSharp 是已入仓子集）。

分类与处置口径：
  dllimport   原生 P/Invoke。lib 名判定：
                lz4unity        → managed_replace（托管 LZ4 替换）
                Party*Win32/*  → stub_online（联机 Party 层整层桩接，不编 native）
  unsafe      IL2CPP 支持 unsafe；核对默认程序集放开 unsafe，指针/字节操作保留。
  marshal     Marshal.* 非托管封送；联机/互操作路径随桩接层一并去掉。
  reflection  GetProperty/GetField/GetMethod/Invoke → link.xml 保留目标类型，运行期复核。
  activator   Activator.CreateInstance → link.xml 保留构造器，运行期复核。
  dynamic     dynamic 关键字 → IL2CPP 动态代码生成受限，需去 dynamic 改强类型。

用法：python3 tools/scan_risks.py
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT.parent / "Raft/Decompiled/Assembly-CSharp"
OUT = ROOT / "Evidence/risk_scan.json"

PATTERNS = {
    "dllimport": re.compile(r'\[DllImport\("([^"]+)"'),
    "marshal": re.compile(r"\bMarshal\."),
    "reflection": re.compile(r"\.Get(Property|Field|Method)\("),
    "activator": re.compile(r"Activator\.CreateInstance"),
    "dynamic": re.compile(r"\bdynamic\s+[A-Za-z_]"),
    "unsafe": re.compile(r"\bunsafe\b"),
}


def classify_dll(lib: str) -> str:
    if lib.lower().startswith("party") or "win32" in lib.lower() or "xbl" in lib.lower():
        return "stub_online"
    if "lz4" in lib.lower():
        return "managed_replace"
    return "review"


def strip_noise(line: str) -> str:
    """去掉字符串字面量与行注释，避免把文案里的 dynamic 误判成 dynamic 类型。"""
    out = re.sub(r'"(?:\\.|[^"\\])*"', '""', line)
    out = re.sub(r"//.*", "", out)
    return out


def main() -> None:
    buckets = {k: [] for k in PATTERNS}
    for cs in sorted(SRC.rglob("*.cs")):
        rel = cs.relative_to(SRC).as_posix()
        try:
            lines = cs.read_text(encoding="utf-8", errors="replace").splitlines()
        except OSError:
            continue
        for i, line in enumerate(lines, 1):
            clean = strip_noise(line)
            for cat, rx in PATTERNS.items():
                m = rx.search(clean if cat == "dynamic" else line)
                if not m:
                    continue
                entry = {"file": rel, "line": i, "code": line.strip()[:160]}
                if "UnityEditor" in line or "EditorApplication" in line:
                    entry["editor_only"] = True
                if cat == "dllimport":
                    entry["library"] = m.group(1)
                    entry["verdict"] = classify_dll(m.group(1))
                elif cat == "unsafe":
                    entry["verdict"] = "il2cpp_supported"
                elif cat == "reflection":
                    entry["verdict"] = "link_xml_preserve"
                elif cat == "activator":
                    entry["verdict"] = "link_xml_preserve"
                elif cat == "dynamic":
                    entry["verdict"] = "remove_dynamic"
                else:
                    entry["verdict"] = "review"
                buckets[cat].append(entry)

    summary = {
        cat: {
            "hits": len(rows),
            "files": len({r["file"] for r in rows}),
            "verdicts": sorted({r["verdict"] for r in rows}),
        }
        for cat, rows in buckets.items()
    }
    manifest = {"source_root": str(SRC), "summary": summary, "entries": buckets}
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=2))
    print(f"manifest={OUT}")


if __name__ == "__main__":
    main()
