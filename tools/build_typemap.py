"""扫描 Raft_Data/Managed 下所有 .NET 程序集，建立「短类名 -> [(程序集, 全名)]」映射。

用途：gen_scene_yaml.py 的 read_mono 只能从 m_EditorClassIdentifier 拿到短类名
（AzureSkyController / InputSystemUIInputModule 这种），而 TypeTreeGenerator 的
get_nodes_up 必须要 (程序集, 命名空间.类名)。没有映射就只能盲试 Assembly-CSharp，
凡是带命名空间的 dll 内组件一律读不出 typetree，退化成 m_Script:{fileID:0} 的空骨架。
"""
import os, json, sys
import dnfile

DATA = os.environ.get("DATA", "../Raft/Game/Raft_Data")
OUT = "Evidence/typemap.json"

def asm_name(path):
    n = os.path.basename(path)
    return n[:-4] if n.lower().endswith(".dll") else n

def main():
    root = os.path.join(DATA, "Managed")
    out = {}
    # dup 必须跨文件累积。原来放在文件循环内部，后扫到的程序集写同名短类时
    # 会整体覆盖前一个程序集的候选，导致 Image/Button/Toggle/Slider 只剩
    # UnityEngine.UIElements 的同名类，真 UnityEngine.UI 类被挤掉，
    # read_mono 拿到结构不匹配的 typetree -> 读回 4 字段空壳。
    dup = {}
    files = sorted(f for f in os.listdir(root) if f.lower().endswith(".dll"))
    for f in files:
        p = os.path.join(root, f)
        asm = asm_name(p)
        try:
            pe = dnfile.dnPE(p)
        except Exception:
            continue
        try:
            td = pe.net.mdtables.TypeDef
        except Exception:
            continue
        if td is None:
            continue
        for t in td:
            ns = str(t.TypeNamespace or "").strip()
            nm = str(t.TypeName or "").strip()
            if not nm or nm.startswith("<"):
                continue
            full = (ns + "." + nm) if ns else nm
            short = nm
            dup.setdefault(short, []).append([asm, full])
            out[short] = dup[short]
        print(f"{f}: {len(td)} typedefs", file=sys.stderr)
    os.makedirs("Evidence", exist_ok=True)
    with open(OUT, "w", encoding="utf-8") as fh:
        json.dump(out, fh, ensure_ascii=False)
    n_inner = sum(1 for k, v in out.items() if len(v) > 1)
    print(f"typemap: short={len(out)} ambiguous={n_inner}")

if __name__ == "__main__":
    main()
