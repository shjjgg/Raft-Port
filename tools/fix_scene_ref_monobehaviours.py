#!/usr/bin/env python3
"""修复 AssetRipper 导出的 .asset 引用了场景对象（type: 2 + 场景 guid）导致 Unity 2021.3 导入死循环。

现象：NativeFormatImporter::EndImport → PersistentManager::ReadAndActivateObjectThreaded
      → "Do not use ReadObjectThreaded on scene objects!" 无限刷屏（日志 ~10MB/min）。
原因：主菜单闭包里 88 个 Assets/MonoBehaviour/MonoBehaviour_*.asset 是
      I2.Loc.LocalizeTarget_UnityUI_Text 的 ScriptableObject 实例，字段 mTarget 指向
      MainMenuScene.unity 里的 UI Text。
修法：把 mTarget 置为 {fileID: 0}。运行时 I2 的 LocalizeTarget<T>.IsValid() 会
      `mTarget = cmp.GetComponent<T>()` 自动重新绑定到同 GameObject 上的 Text，行为不变。
用法：python3 tools/fix_scene_ref_monobehaviours.py <core_v1 资产目录>
"""
import glob, os, re, sys

SCENE_GUID = "9b6f4f900d7b51146aef21a68a04e44a"  # Assets/_Scenes/Semih/Latest/MainMenuScene.unity
PAT = re.compile(r"^(\s*mTarget: )\{fileID: \d+, guid: " + SCENE_GUID + r", type: 2\}\s*$", re.M)


def main(root):
    n = 0
    for p in sorted(glob.glob(os.path.join(root, "MonoBehaviour", "MonoBehaviour_*.asset"))):
        t = open(p, errors="ignore").read()
        if SCENE_GUID not in t:
            continue
        new, c = PAT.subn(r"\1{fileID: 0}", t)
        if c != 1 or SCENE_GUID in new:
            raise SystemExit("unexpected pattern in " + p)
        open(p, "w").write(new)
        n += 1
    print("patched", n)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else ".")
