"""用 Unity 资产的精确 pass→blob 映射，重新装配 Assets/Shaders/Port 下全部 shader。

相比 assemble_all_port.py（按 stage 跳变猜 pass），本工具从 Unity Shader 的
m_PlayerSubPrograms[slot][vi].m_BlobIndex 直接读出每个 pass 用的 VS/FS，
能正确还原「多个 pass 共享同一组 blob」的情况（水系统 shader 尤其如此）。

只有装配 pass 数变多才覆盖原文件。
"""
import json, os, re, subprocess, sys, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PORT = ROOT / "Assets/Shaders/Port"
PY = sys.executable
NAME_RE = re.compile(r'Shader\s+"([^"]+)"')


def completeness(p):
    txt = p.read_text(encoding="utf-8", errors="ignore")
    best = None
    for m in re.finditer(r"装配 (\d+)/(\d+) 个 pass", txt):
        a, b = int(m.group(1)), int(m.group(2))
        best = (a, b) if best is None else (best[0] + a, best[1] + b)
    return best or (0, 0)


def main():
    only = None
    if "--only-stem" in sys.argv:
        only = sys.argv[sys.argv.index("--only-stem") + 1]
    files = sorted(PORT.glob("*.shader"))
    if only:
        files = [f for f in files if f.stem == only]
    stat = {"shaders": 0, "before_full": 0, "incomplete": 0, "improved": 0,
            "skip_no_meta": 0, "skip_no_blob": 0, "same": 0}
    rows = []
    for f in files:
        stem = f.stem
        txt = f.read_text(encoding="utf-8", errors="ignore")
        m = NAME_RE.search(txt)
        if not m:
            continue
        fullname = m.group(1)
        if not (ROOT / "Evidence/Shaders_STATE" / f"{stem}.json").exists():
            stat["skip_no_meta"] += 1
            continue
        stat["shaders"] += 1
        before = completeness(f)
        if before[1] and before[0] == before[1]:
            stat["before_full"] += 1
        pm = ROOT / "Evidence/passmaps" / f"{stem}.json"
        if not pm.exists():
            stat["skip_no_blob"] += 1
            rows.append((stem, before, before, "no-blobmap"))
            continue
        pmd = json.loads(pm.read_text(encoding="utf-8"))
        if not pmd.get("passes"):
            stat["skip_no_blob"] += 1
            rows.append((stem, before, before, "no-blobmap"))
            continue
        tmp = str(ROOT / f".tmp_{stem}.shader")
        name_part = fullname.split("/")[-1]
        r2 = subprocess.run([PY, str(ROOT / "tools/assemble_shader.py"),
                             "--stem", stem, "--name", name_part,
                             "--fullname", fullname, "--passmap", pm, "--out", tmp],
                            cwd=str(ROOT), capture_output=True, text=True, timeout=900)
        if r2.returncode != 0 or not Path(tmp).exists():
            stat["same"] += 1
            rows.append((stem, before, before, "assemble-fail"))
            continue
        after = completeness(Path(tmp))
        if after[0] >= before[0] and os.environ.get("FORCE") == "1":
            Path(tmp).replace(f)
            stat["improved"] += 1
            rows.append((stem, before, after, "forced"))
        elif after[0] > before[0]:
            Path(tmp).replace(f)
            stat["improved"] += 1
            rows.append((stem, before, after, "improved"))
        else:
            Path(tmp).unlink()
            stat["same"] += 1
            if before[1] and before[0] < before[1]:
                stat["incomplete"] += 1
            rows.append((stem, before, after, "kept"))
        # 预计算映射保留复用，不再删除
    print(json.dumps(stat, ensure_ascii=False))
    for s, b, a, tag in rows:
        if tag in ("improved", "assemble-fail"):
            print(f"{s}: {b[0]}/{b[1]} -> {a[0]}/{a[1]} [{tag}]")


main()
