"""构建前引用回填：在 Unity 之前把跨文件引用写成真实 guid/localId。

为什么必须在 Unity 启动前做：
Unity 2021.3 的 ModelImporter 给 obj 子资产分配的是 (名字+classID) 的 64 位哈希，
外部 dll 里组件的 MonoScript guid 也由 Unity 导入 dll 时分配 —— 两者都只能在
编辑器里读出来。而"在 Build 方法里改写源文件 + ImportAsset"实测无效（大场景重导
异步，Build 读到 Library 旧序列化，1275 个 MeshFilter 仍空），只有源文件在 Unity
启动前就已正确才会生效。

映射来源：
  Evidence/asset_localids.json   guid -> localId（Probe 产出）
  Evidence/script_guids.json     类名 -> MonoScript guid（Probe 产出）
两者都是上一轮 CI 的产物，提交进仓库后下一轮生效。
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SE = ROOT / "Assets/ScenesExport"
LOCAL = ROOT / "Evidence/asset_localids.json"
SCRIPTS = ROOT / "Evidence/script_guids.json"


def load(p):
    if not p.exists():
        return {}
    try:
        d = json.loads(p.read_text(encoding="utf-8"))
    except Exception:
        return {}
    return {k: v for k, v in d.items() if not k.startswith("_")}


def fix_localids(txt, mp):
    pat = re.compile(r"\{fileID: (\d+), guid: ([0-9a-f]{32}), type: 3\}")

    def rep(m):
        g = m.group(2)
        lid = mp.get(g)
        if lid is None:
            return m.group(0)
        if int(m.group(1)) == lid:
            return m.group(0)
        return "{fileID: %d, guid: %s, type: 3}" % (lid, g)

    return pat.subn(rep, txt)


DOC = re.compile(r"(?m)^--- !u!(\d+) &(\d+)$")


def fix_scripts(txt, mp):
    """按文档块回填 m_Script：块内 m_Script 为 0 且 m_EditorClassIdentifier 有类名时替换。"""
    if not mp:
        return txt, 0
    parts = []
    last = 0
    n = 0
    for m in DOC.finditer(txt):
        parts.append(txt[last:m.start()])
        last = m.start()
    parts.append(txt[last:])
    out = []
    for blk in parts:
        if blk.startswith("--- !u!114 "):
            cls = re.search(r"(?m)^  m_EditorClassIdentifier: *(\S+)\s*$", blk)
            if cls and cls.group(1) in mp:
                ent = mp[cls.group(1)]
                if isinstance(ent, dict):
                    g, lid = ent.get("g", ""), int(ent.get("i", 11500000) or 11500000)
                else:
                    g, lid = ent, 11500000
                if not g:
                    continue
                nb, cnt = re.subn(r"^  m_Script: \{fileID: 0\}$|^  m_Script: \{fileID: \d+\}$",
                                  "  m_Script: {fileID: %d, guid: %s, type: 3}" % (lid, g), blk, count=1, flags=re.M)
                if cnt:
                    n += 1
                    blk = nb
        out.append(blk)
    return "".join(out), n


FMOD_BLOCK = re.compile(r"(--- !u!114 &\d+\nMonoBehaviour:\n(?:  .*\n)*?  m_EditorClassIdentifier: "
                        r"(?:StudioListener|StudioEventEmitter|StudioGlobalParameter)\n)")


def disable_fmod(txt):
    """Android 上没有 FMOD 运行时，这些组件的 Start/Update 会每帧抛 NRE。
    直接把块里的 m_Enabled 置 0，避免 47 次/秒的异常构造开销。"""
    n = 0
    def _rep(m):
        nonlocal n
        blk = m.group(1)
        nb, c = re.subn(r"(?m)^  m_Enabled: 1$", "  m_Enabled: 0", blk, count=1)
        if c:
            n += 1
            return nb
        return blk
    return FMOD_BLOCK.sub(_rep, txt), n


def main():
    lmap = load(LOCAL)
    smap = {k: v for k, v in load(SCRIPTS).items() if not k.startswith("_")}
    if not lmap and not smap:
        print("no mapping, skip")
        return 0
    # 只处理本轮要编的关卡：core=level0/1/2，其它情况按 probe_scenes.txt 里列出的 levelN。
    # 40 关合计 1.1GB YAML，全量正则扫描要几分钟，没必要。
    want = None
    sel = ROOT / "probe_scenes.txt"
    if sel.exists():
        raw = sel.read_text(encoding="utf-8", errors="ignore").strip()
        if raw in ("", "core"):
            want = {"level0", "level1", "level2"}
        elif raw != "all":
            want = set(re.findall(r"level\d+", raw))
    def keep(p):
        return want is None or p.parent.name in want
    files = [p for p in sorted(SE.glob("level*/*.unity")) + sorted(SE.glob("level*/Materials/*.mat")) if keep(p)]
    tot_l = tot_s = touched = tot_f = 0
    for f in files:
        try:
            txt = f.read_text(encoding="utf-8", errors="replace")
        except Exception:
            continue
        nb, n1 = fix_localids(txt, lmap)
        nb, n2 = fix_scripts(nb, smap)
        nb, n3 = disable_fmod(nb)
        if nb != txt:
            f.write_text(nb, encoding="utf-8")
            touched += 1
            tot_l += n1
            tot_s += n2
            tot_f += n3
    print(f"prebuild_fix_refs: levels={len(list(SE.glob('level*/*.unity')))} files_touched={touched} "
          f"localid={tot_l} script={tot_s} fmod_off={tot_f} lmap={len(lmap)} smap={len(smap)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
