"""续跑单级后续步骤：gen_scene_yaml → gen_materials → patch_scene_materials。
用于 closure/export 已完成、但场景 YAML 阶段失败过的 level。
用法：python3 tools/finish_level.py level0 level3 ...
"""
import json, subprocess, sys, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = "../Raft/Game/Raft_Data"
OUT = ROOT / "Assets/ScenesExport"
LOGS = ROOT / "logs"
SP = LOGS / "finish_level.json"


def run(args, log):
    t0 = time.time()
    with open(log, "a", encoding="utf-8") as f:
        f.write("\n$ " + " ".join(str(a) for a in args) + "\n")
        r = subprocess.run(args, cwd=ROOT, stdout=f, stderr=subprocess.STDOUT, text=True)
    return r.returncode, round(time.time() - t0, 1)


def one(level):
    d = OUT / level
    log = LOGS / f"{level}.log"
    # 清掉早期错误留下的嵌套目录（<out>/<level>/<level>/）
    stray = d / level
    if stray.is_dir():
        import shutil
        shutil.rmtree(stray, ignore_errors=True)
    steps = {}
    code, sec = run([sys.executable, "tools/gen_scene_yaml.py", "--data", DATA, "--level", level,
                     "--out", str(OUT), "--name", level, "--pptr-type", "3",
                     "--typetree-dir", "../Raft/Game/Raft_Data/Managed",
                     "--scripts", "Assets/Scripts/Assembly-CSharp"], log)
    steps["yaml"] = {"code": code, "s": sec}
    # 兼容无扩展名产物
    noext = d / level
    if noext.is_file() and not (d / f"{level}.unity").exists():
        noext.rename(d / f"{level}.unity")
    code, sec = run([sys.executable, "tools/gen_materials.py", "--dir", str(d)], log)
    steps["materials"] = {"code": code, "s": sec}
    code, sec = run([sys.executable, "tools/patch_scene_materials.py",
                     "--scene", str(d / f"{level}.unity"), "--refs", str(d / "refs_intended.json")], log)
    steps["patch"] = {"code": code, "s": sec}
    # GO 段必须在所有写 YAML 的步骤之后跑：gen_scene_yaml 写出的 GameObject 段是
    # UnityPy 的简化老格式（m_Tag / 缺 serializedVersion），Unity 2021 导入时会把
    # m_Name 读空。这一步把它重写成标准格式，幂等。
    code, sec = run([sys.executable, "tools/fix_go_sections.py",
                     str(d / f"{level}.unity")], log)
    steps["go_fix"] = {"code": code, "s": sec}
    # 孤儿组件回填：components 的 m_GameObject 被写成 0 时（typetree 读不出），
    # 按宿主 GO 的 m_Component 反推回去；SkyManager.skyController 这类指针全靠它
    code, sec = run([sys.executable, "tools/fix_orphans.py", str(d / f"{level}.unity")], log)
    steps["orphans"] = {"code": code, "s": sec}
    # 主菜单字体：原版主菜单标题是 ChineseRocks（艺术字），移植版全退化成 Arial，
    # 观感直接不对。按 GameObject 层级路径把原版字体指回去。
    if level == "level0":
        code, sec = run([sys.executable, "tools/apply_l0_font.py", str(d / f"{level}.unity")], log)
        steps["font"] = {"code": code, "s": sec}
        code, sec = run([sys.executable, "tools/apply_l0_sprite.py", str(d / f"{level}.unity")], log)
        steps["sprite"] = {"code": code, "s": sec}
    # level1 的外部引用：m_FileID>=2 的 PPtr（sharedassets0/1、resources）在
    # m_Script 之外全被写成 0，导致 SO_ObjectSpawner/Effect/Item_Base 全是 null。
    if level == "level1":
        code, sec = run([sys.executable, "tools/apply_l1_refs.py", str(d / f"{level}.unity")], log)
        steps["extrefs"] = {"code": code, "s": sec}
    steps["done"] = all(v.get("code") == 0 for v in steps.values())
    return steps


def main():
    levels = sys.argv[1:]
    summary = json.loads(SP.read_text(encoding="utf-8")) if SP.exists() else {}
    for lv in levels:
        print(f"[finish] {lv} start", flush=True)
        summary[lv] = one(lv)
        SP.write_text(json.dumps(summary, ensure_ascii=False, indent=1), encoding="utf-8")
        print(f"[finish] {lv} -> {summary[lv]}", flush=True)


if __name__ == "__main__":
    main()
