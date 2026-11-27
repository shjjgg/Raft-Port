# Raft-Port

Raft（Unity 2021.3.45f2 / Mono / D3D11 PC 版）→ **Android IL2CPP** 的 1:1 保真逆向移植工程。

与原版二进制逐指令对齐，**任何缺少逆向证据的数值一律标【证据不足，不实现】**，不脑补、不做视觉近似。

## 仓库结构

```
（工程根即 Unity 工程，与 Stacklands-Port 同布局，GameCI 的 projectPath 为 "."）
  Assets/Scripts/       Assembly-CSharp 反编译产物（2397 个 .cs）
  Assets/Shaders/Reconstructed/  逐条对齐重建的 HLSL
  Assets/Plugins/       Steam/Party/lz4 托管桩程序集
  Assets/Editor/PortBuild.cs     StrictBuild 入口：引擎/场景/link.xml/设置回读/shader 全量编译/产物 六道门
  Assets/Plugins/link.xml        IL2CPP 裁剪保留白名单
  .github/workflows/unity-android-il2cpp.yml  静态分析 → 前置探测 → 严格构建 → 日志/产物双审计
tools/                  自写工具链（DXBC 反汇编/虚拟机、孪生比对、覆盖矩阵、门禁）
Evidence/               165 个 shader 的 cbuffer 元数据、Grass 全变体反汇编
Inventory/              资产与 DLL 盘点、材质/贴图、变体矩阵与逐变体验证结果
docs/                   报告：组装与证据清单、DLL 分类、Shader 结构证据、回归测试层
```

## 进度

| 层 | 状态 |
|---|---|
| 包解压与引擎取证 | ✓ 131 文件 / 7,527,139,775 B，EOTD 校验一致；Unity 2021.3.45f2、D3D11、Mono、Linear |
| 脚本反编译 | ✓ 2394 .cs / 2625 类型，Roslyn 编回 3.57 MB 程序集 |
| DLL 分类 | ✓ 162 个 .dll = 151 .NET + 11 Windows x64 原生（PE 数据目录 #14 判据） |
| 原生依赖桩接 | ✓ Steamworks 955 个 DllImport、Party 152、lz4 3 全部托管化 |
| Grass 顶点着色器 | ✓ **29/29 变体**，逐变体 200 例零差异 |
| Grass 片元着色器 | ◐ 13 类主体中 1 类（182 条指令）已过 1000 例零差异 |
| 其余 144 个 shader | ✗ 未开始（须走同一证据链） |
| 游戏资产导入 | ✗ 未开始（逐文件导出可行，整包导出 OOM） |
| APK | ✗ 未产出 |

## 构建

```bash
# C# + shader 编译门禁（无需 Unity）
sh AndroidPort/tools/compile_check.sh

# 覆盖矩阵与逐变体数值比对
python3 tools/vs_variant_matrix.py
python3 tools/verify_all_variants.py 200

# shader bench（GLSLANG 环境变量或 PATH 里的 glslangValidator）
python3 tools/shader_bench.py

# 前置探测：当前 verdict
python3 tools/preflight_project.py --root . --summary
```

CI 走 GameCI（`game-ci/unity-builder@v4`），需要 `UNITY_LICENSE`（原版 ulf XML，Personal 版只能用文件不能序列号）、
`UNITY_EMAIL` / `UNITY_PASSWORD`，Release 另需 `KEYSTORE_*` 四件套。

`PortBuild.StrictBuild` 的退出码：2=前置不满足、3=设置回读/shader 失败、4=产物不合格，CI 分开判读。
构建任务仅在**许可就绪 + 场景资产已导入**时才启动 —— 前置探测会把 `verdict: blocked:assets_imported,license` 写进 Step Summary。

## 硬约束

- 不复用 PC 编译好的 shader 变体二进制（D3D11 与 Vulkan 不可互换）
- 不为视觉近似编造 cbuffer 颜色/阈值/SDF 参数
- 不把 Mono JIT 动态逻辑强搬进 IL2CPP
