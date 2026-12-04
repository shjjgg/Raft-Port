"""把 Assets/Shaders/Port 下所有装配不完整的 shader 用最新 HLSL 重建。

先跑 tools/decompile_all.py --all 把 Evidence/HLSL_all 补满，
再跑本脚本，装配完整度会从当前分布提升到满配。

用法：python3 tools/assemble_all_port.py [--only-stem STEM]
"""
import json, re, subprocess, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PORT = ROOT / "Assets/Shaders/Port"
STATE = ROOT / "Evidence/Shaders_STATE"

NAME_RE = re.compile(r'Shader\s+"([^"]+)"')


def read_name(path):
    try:
        for line in path.read_text(encoding="utf-8", errors="ignore").splitlines():
            m = NAME_RE.search(line)
            if m:
                return m.group(1)
    except Exception:
        pass
    return None


def completeness(path):
    """返回 (已装配, 总 pass) 之和。"""
    done = total = 0
    try:
        for line in path.read_text(encoding="utf-8", errors="ignore").splitlines():
            m = re.search(r"装配 (\d+)/(\d+) 个 pass", line)
            if m:
                done += int(m.group(1))
                total += int(m.group(2))
    except Exception:
        pass
    return done, total


def main():
    only = None
    args = sys.argv[1:]
    if args[:1] == ["--only-stem"]:
        only = args[1]

    files = sorted(PORT.glob("*.shader"))
    before_full = before_partial = before_total = 0
    changed = []
    skipped = []
    for f in files:
        stem = f.stem
        if only and stem != only:
            continue
        if not (STATE / (stem + ".json")).exists():
            skipped.append((stem, "no state"))
            continue
        name = read_name(f)
        if not name:
            skipped.append((stem, "no shader name"))
            continue
        d0, t0 = completeness(f)
        tmp = f.with_suffix(".shader.new")
        r = subprocess.run([sys.executable, str(ROOT / "tools/assemble_shader.py"),
                            "--stem", stem, "--name", name.split("/")[-1],
                            "--fullname", name, "--out", str(tmp)],
                           capture_output=True, text=True)
        if r.returncode != 0 or not tmp.exists():
            skipped.append((stem, "assemble fail: " + (r.stderr or r.stdout)[-160:]))
            if tmp.exists():
                tmp.unlink()
            continue
        d1, t1 = completeness(tmp)
        before_total += 1
        if d0 >= t0 and t0 > 0:
            before_full += 1
        else:
            before_partial += 1
        if d1 > d0 or (d0 == 0 and d1 > 0):
            tmp.replace(f)
            changed.append((stem, d0, t0, d1, t1))
        else:
            tmp.unlink()

    print("shaders=%d 装配前满配=%d 不完整=%d 重建有改善=%d 跳过=%d"
          % (before_total, before_full, before_partial, len(changed), len(skipped)))
    for it in changed:
        print("  + %-48s %d/%d -> %d/%d" % it)
    for it in skipped[:20]:
        print("  ! %-48s %s" % it)


if __name__ == "__main__":
    main()
