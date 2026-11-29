"""从 PC sharedassets0 里把 RaftInputActions（path_id 23169）导成 .inputactions JSON。

依赖 UnityPy 从 bundle 直读：MonoBehaviour 的 typetree 用 TypeTreeGenerator
对 Unity.InputSystem.dll 现场生成（get_nodes_up 返回 TypeTreeNode，可直接传给
read_typetree），因此拿到的是完整字段而不是 GUID 猜测。

输出 Assets/Resources/RaftInputActions.json（TextAsset），运行时用
InputActionAsset.FromJson 构造 —— 工程里没有 com.unity.inputsystem 包，
.inputactions 的 ScriptedImporter 不存在，无法作为资产导入。
"""
import json, os, argparse

import UnityPy
from UnityPy.helpers.TypeTreeGenerator import TypeTreeGenerator

T_ACTION = {0: "Value", 1: "Button", 2: "PassThrough"}


def dump(path_id, data, out):
    g = TypeTreeGenerator("2021.3.45f2")
    g.load_local_dll_folder(os.path.join(data, "Managed"))
    env = UnityPy.load(os.path.join(data, "sharedassets0.assets"))
    for o in env.objects:
        if o.path_id != path_id:
            continue
        node = g.get_nodes_up("Unity.InputSystem", "UnityEngine.InputSystem.InputActionAsset")
        tt = o.read_typetree(nodes=node, check_read=False)
        asset = {"name": tt["m_Name"], "maps": [], "controlSchemes": []}
        for m in tt["m_ActionMaps"]:
            mp = {"name": m["m_Name"], "id": m["m_Id"], "actions": [], "bindings": []}
            for a in m["m_Actions"]:
                mp["actions"].append({
                    "name": a["m_Name"],
                    "type": T_ACTION.get(a["m_Type"], "Button"),
                    "id": a["m_Id"],
                    "expectedControlType": a["m_ExpectedControlType"] or "",
                    "processors": a["m_Processors"] or "",
                    "interactions": a["m_Interactions"] or "",
                    "initialStateCheck": bool(a["m_Flags"] & 1),
                })
                for sb in (a.get("m_SingletonActionBindings") or []):
                    mp["bindings"].append(conv_binding(sb, a["m_Name"]))
            for b in (m["m_Bindings"] or []):
                mp["bindings"].append(conv_binding(b, b["m_Action"]))
            asset["maps"].append(mp)
        for cs in tt["m_ControlSchemes"]:
            devs = []
            for d in cs["m_DeviceRequirements"]:
                devs.append({"devicePath": d["m_ControlPath"],
                             "isOptional": bool(d["m_Flags"] & 1),
                             "isOR": bool(d["m_Flags"] & 2)})
            asset["controlSchemes"].append({"name": cs["m_Name"],
                                            "bindingGroup": cs["m_BindingGroup"],
                                            "devices": devs})
        os.makedirs(os.path.dirname(out), exist_ok=True)
        with open(out, "w", encoding="utf-8") as f:
            json.dump(asset, f, ensure_ascii=False, indent=4)
        nm = sum(len(m["actions"]) for m in asset["maps"])
        nb = sum(len(m["bindings"]) for m in asset["maps"])
        print(f"inputactions: maps={len(asset['maps'])} actions={nm} bindings={nb} -> {out}")


def conv_binding(b, action):
    return {
        "name": b["m_Name"] or "",
        "id": b["m_Id"],
        "path": b["m_Path"] or "",
        "interactions": b["m_Interactions"] or "",
        "processors": b["m_Processors"] or "",
        "groups": b["m_Groups"] or "",
        "action": action,
        "isComposite": bool(b["m_Flags"] & 1),
        "isPartOfComposite": bool(b["m_Flags"] & 2),
    }


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default="../Raft/Game/Raft_Data")
    ap.add_argument("--path-id", type=int, default=23169)
    ap.add_argument("--out", default="Assets/Resources/RaftInputActions.json")
    a = ap.parse_args()
    dump(a.path_id, a.data, a.out)
