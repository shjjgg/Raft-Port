"""汇总 IL2CPP 兼容风险处置台账 Evidence/risk_shim_plan.json。

数据源：Evidence/risk_scan.json（反编译全集扫描）+ 仓库现状核对。
状态口径：
  mitigated  仓库已完成替换/桩接（#17 构建已通过编译）
  covered    靠 link.xml 白名单/IL2CPP 内置支持覆盖，运行期复核即可
  review     语义可用但需逐处核对（结构布局/封送）
  open       尚未处置
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCAN = ROOT / "Evidence/risk_scan.json"
OUT = ROOT / "Evidence/risk_shim_plan.json"

PLAN = {
    "dllimport": {
        "status": "mitigated",
        "items": [
            {
                "library": "lz4unity",
                "verdict": "managed_replace",
                "detail": "3 个 extern 已改为纯托管 LZ4Block（LZ4Unity.cs），IntPtr 经 Marshal.Copy 中转",
            },
            {
                "library": "PartyWin32 / PartyXboxLiveWin32",
                "verdict": "stub_online",
                "detail": "152 个 Party 原生 extern 已去 DllImport，函数体返回 PartyError.UnsupportedPartyOption，"
                           "经 PartyStub 一次性日志；联机语音/派对层在 Android 整体不可用",
            },
            {
                "library": "steam_api64（托管包装内 DllImport）",
                "verdict": "stub_online",
                "detail": "Steamworks.NET 包装保留，NativeMethods 955 个入口桩化重编成同名 dll（见 tools/STEAM_STUB.md），"
                           "所有 Steam 调用走失败分支，不伪造成功",
            },
        ],
    },
    "marshal": {
        "status": "review",
        "items": [
            {
                "apis": "Marshal.Copy / PtrToStructure / StructureToPtr / SizeOf / AllocHGlobal / FreeHGlobal / ReadByte",
                "detail": "均为 IL2CPP Android 支持的封送 API；需核对 PtrToStructure 所用 struct 显式布局与字段对齐，"
                          "Allocate/FreeHGlobal 成对释放，避免 native 内存泄漏",
            }
        ],
    },
    "unsafe": {
        "status": "covered",
        "items": [
            {"detail": "45 处 unsafe（9 文件）IL2CPP 原生支持；#17 Release 构建已通过编译，"
                       "复核指针运算不越界即可"}
        ],
    },
    "reflection": {
        "status": "covered",
        "items": [
            {"detail": "Helper.cs 泛型字段反射 + SO_Buff 按类型名实例化；link.xml 已对 Assembly-CSharp preserve=all，"
                       "裁剪期不会丢类型；运行期仍需复核 Type.GetType 按名解析的程序集限定名"},
            {"detail": "Helper.cs:1227 引用 UnityEditor.LogEntries，属编辑器代码，不进 Player 包"},
        ],
    },
    "activator": {
        "status": "covered",
        "items": [
            {"detail": "SO_Buff.cs CreateInstance(Type.GetType(...))；随 Assembly-CSharp 整体保留，"
                       "需在 link.xml 或调用图上确认 Buff 子类未被 strip"},
        ],
    },
    "dynamic": {
        "status": "mitigated",
        "items": [
            {"detail": "扫描命中均为注释/Tooltip 文案里的单词 dynamic，无 dynamic 类型变量；无需去动态化"}
        ],
    },
}


def main() -> None:
    scan = json.loads(SCAN.read_text(encoding="utf-8"))
    summary = scan["summary"]
    plan = {"scan_summary": summary, "categories": PLAN}
    OUT.write_text(json.dumps(plan, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps({k: v["status"] for k, v in PLAN.items()}, ensure_ascii=False))
    print(f"manifest={OUT}")


if __name__ == "__main__":
    main()
