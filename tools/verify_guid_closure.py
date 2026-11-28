"""核验场景资产引用闭合：每个 guid 唯一、每个场景引用都能落到一个 .meta。

判定三类问题：
  dup     —— 同一 guid 被多个 .meta 使用（Unity 导入会逐组重分配，构建卡死的元凶）
  dangling—— 场景引用了 guid，但没有任何 .meta 提供它（运行时紫红 / 资产丢失）
  empty   —— 场景里还有 {fileID: 0}（说明材质回填或引用解析漏了）

用法：python3 tools/verify_guid_closure.py [--levels level0 level2 ...] [--strict]
"""
import argparse, glob, json, os, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EXP = ROOT / "Assets/ScenesExport"
GUID_RE = re.compile(r"^guid:\s*([0-9a-f]{32})", re.M)
REF_RE = re.compile(r"\{fileID: \d+, guid: ([0-9a-f]{32}), type: \d+\}")


GLOBAL_GUIDS = set()
for _g in glob.glob(str(ROOT / "Assets/Scripts/**/*.meta"), recursive=True) + \
          glob.glob(str(ROOT / "Assets/Shaders/**/*.meta"), recursive=True) + \
          glob.glob(str(ROOT / "Assets/Plugins/**/*.meta"), recursive=True):
    _m = GUID_RE.search(Path(_g).read_text(encoding="utf-8", errors="ignore"))
    if _m:
        GLOBAL_GUIDS.add(_m.group(1))


def scan_level(lv: str) -> dict:
    d = EXP / lv
    metas = glob.glob(f"{d}/**/*.meta", recursive=True)
    by_guid = {}
    for f in metas:
        m = GUID_RE.search(Path(f).read_text(encoding="utf-8", errors="ignore"))
        if m:
            by_guid.setdefault(m.group(1), []).append(os.path.relpath(f, d))

    scenes = [p for p in glob.glob(f"{d}/*.unity")]
    refs, zeros = set(), 0
    for sc in scenes:
        txt = Path(sc).read_text(encoding="utf-8", errors="ignore")
        refs |= set(REF_RE.findall(txt))
        zeros += txt.count("{fileID: 0}")

    builtin = {"0000000000000000f000000000000000", "0000000000000000e000000000000000",
               "0000000000000000d000000000000000"}
    # 全局资产（脚本 / shader / 插件）的 meta 不在关卡目录下，不能算悬空
    builtin |= GLOBAL_GUIDS
    dup = {g: fs for g, fs in by_guid.items() if len(fs) > 1}
    dangling = sorted(g for g in refs if g not in by_guid and g not in builtin)
    return {
        "metas": len(metas), "uniq_guid": len(by_guid),
        "dup_groups": len(dup), "dup_files": sum(len(v) for v in dup.values()),
        "refs": len(refs), "dangling": len(dangling), "zeros": zeros,
        "dup_sample": {k: v[:3] for k, v in list(dup.items())[:5]},
        "dangling_sample": [(g, by_guid.get(g)) for g in dangling[:5]],
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--levels", nargs="*", default=None)
    ap.add_argument("--strict", action="store_true", help="有任何 dup/dangling 就返回码 1")
    ap.add_argument("--skip-dangling", action="store_true",
                    help="只查 guid 唯一性（资产未注入时 .unity 引用不可判）")
    ap.add_argument("--out", default="Evidence/guid_closure.json")
    a = ap.parse_args()
    levels = a.levels or sorted(p.name for p in EXP.iterdir() if p.is_dir() and p.name.startswith("level"))
    rep, bad = {}, 0
    for lv in levels:
        r = scan_level(lv)
        rep[lv] = r
        bad_lv = r["dup_groups"] != 0 or (not a.skip_dangling and r["dangling"] != 0)
        flag = "BAD" if bad_lv else "OK "
        if flag == "BAD":
            bad += 1
        print(f"[{flag}] {lv:9s} meta={r['metas']:5d} uniq={r['uniq_guid']:5d} "
              f"dup={r['dup_groups']:3d}({r['dup_files']:4d}文件) "
              f"refs={r['refs']:5d} dangling={r['dangling']:4d} zero={r['zeros']}")
    tot = {k: sum(v[k] for v in rep.values()) for k in ("metas", "uniq_guid", "dup_groups", "dup_files", "refs", "dangling", "zeros")}
    print(f"\n合计 meta={tot['metas']} uniq={tot['uniq_guid']} dup组={tot['dup_groups']} "
          f"dup文件={tot['dup_files']} refs={tot['refs']} dangling={tot['dangling']} zero={tot['zeros']}")
    print(f"关卡达标 {len(levels) - bad}/{len(levels)}")
    out = ROOT / a.out
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(rep, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"台账 {out}")
    if a.strict and bad:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
