# Shader 多工具交叉核验与根因台账（offline-full）

本文记录 107 个仓库直译 Shader（`Assets/Shader/*.shader`，318 个 `CGPROGRAM` Pass，636 个 `vert`/`frag` 入口）使用的核验工具链、已确认的编译/画质根因、防复发规则以及已探明的死路。

## 1. 工具链与核验层次

| 层次 | 工具 | 作用与覆盖范围 |
|---|---|---|
| 反汇编/指令解码交叉验证 | 独立 C# `HlslDecompiler`（.NET） | 对原版 639 个 `.dxbc` 做独立解码：`--asm` 639/639 成功、`--instructions` 627/639 成功；提供独立于 Python 解析器的槽位与采样方法序列事实源 |
| HLSL → SPIR-V 编译 | 微软 `dxc -HV 2018 -spirv -fspv-target-env=vulkan1.1`（`vs_6_0` / `ps_6_0`） | 检验每个 Pass 的 `vert`/`frag` 入口在 Vulkan 规则下的语法、类型、纹理维度与标识符完整性 |
| SPIR-V 规范验证 | Khronos `spirv-val --target-env vulkan1.1`（由 SPIRV-Tools 源码构建） | 校验 `dxc` 输出的 SPIR-V 模块是否满足 Vulkan 1.1 合法性（描述符、装饰、指令操作数） |
| CI 前置静态预检 | `tools/shader_direct_v3/audit_shaders.py --static` | 纯 Python 标准库、约 2 秒完成，接入 GitHub Actions Checkout 之后第一步，拦截内置变量重定义、守卫缺失与 Cube/3D 纹理退化为 2D |
| 生成器回归单测 | `tools/shader_direct_v3/test_gen_shaders_v3.py`（stdlib `unittest`） | 用临时目录模拟 `meta.json` 独立导入 `gen_shaders_v3`，不依赖 Unity 工程资产，锁定 3 类根因修复 |

### 复现命令

```bash
# 1. CI 同款静态预检（仓库内直接可跑）
python3 tools/shader_direct_v3/audit_shaders.py --shader-dir Assets/Shader --static

# 2. 单元测试
python3 -m unittest discover -s tools/shader_direct_v3 -p 'test_*.py' -v

# 3. SPIR-V 全量验证（需本机或 CI 自备 dxc 与 spirv-val，不在构建机本地另跑 Unity）
python3 tools/shader_direct_v3/audit_shaders.py --shader-dir Assets/Shader --spirv-check \
  --dxc /path/to/dxc --spirv-val /path/to/spirv-val --dxc-lib-dir /path/to/dxc/lib
```

## 2. 根因 A：Unity 自动注入内置全局变量的重定义（708 → 3 → 76 批次的真相）

Unity 编译器并不是“每出现一个错误就立即写进日志流”，而是按 ShaderCompiler 作业批次**集中刷出错误**；同时一个 Pass 的前几个重定义先报、或特定变体后端才触发。历史教训：只拉前 3 分钟日志（当时只看到 3 条 `glcore` 错误）就以为清理完了，后续批次编译完才暴露其余名字。

### 2.1 无条件删除顶层声明的内置全局（10 个，Unity 在所有相关后端提供）

以下变量在 `CGPROGRAM` 内 HLSL 花括号深度为 0 的**全局 uniform 声明一律不写进生成的 `.shader`**，由 Unity 内建 prelude 直接提供（引用它们不受影响）：

`_ProjectionParams`、`_Time`、`_WorldSpaceLightPos0`、`_SinTime`、`unity_CameraWorldClipPlanes`、`unity_MatrixVP`、`unity_ObjectToWorld`、`unity_WorldToObject`、`unity_SpecCube0`、`unity_SpecCube1`。

> 注：Unity 报错文本中的 `at line N` 在剥离后 Pass 缓冲区计数，实测在本项目直译 Shader 上对应**源 `.shader` 文件行号 `N - 2`**（用 `_SinTime`、`_WorldSpace` 系列、`unity_SpecCube1` 等多处交叉核对一致）。

### 2.2 按后端 / 变体条件保留本地声明的 4 个内置（不得全局粗暴删，否则 `undeclared identifier`）

Unity 对不同后端（SPIR-V 的 `cbuffer` 与 GLSL 全局 uniform 命名空间规则不同）和不同硬件档位（`UNITY_HARDWARE_TIER1` 触发 `UNITY_NO_FULL_STANDARD_SHADER` 精简管线）注入的位置不同。已用真实 Unity 报错平台矩阵确认的守卫条件如下：

| 变量 | 本地声明守卫 `#if` | 机制依据（实测报错分布） |
|---|---|---|
| `glstate_lightmodel_ambient` | `!defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL) && !defined(UNITY_NO_FULL_STANDARD_SHADER)` | 在 `glcore` 报错 3 次；在 Vulkan 的 29 次报错**全部出现在带 `UNITY_HARDWARE_TIER1` / `UNITY_NO_FULL_STANDARD_SHADER` 的变体 defines 中**（GLCore 与 TIER1 时 Unity 自行注入，故本地声明避开） |
| `glstate_matrix_projection` | `!defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)` | 仅排除 GL（与上一轮一致，实测 0 报错） |
| `unity_AmbientSky` | `!defined(SHADER_API_GLCORE) && !defined(SHADER_API_GL)` | 实测 7 次碰撞全在 `glcore`，`vulkan` 为 0 → 非 GL 保留本地声明，零 `undeclared` 风险 |
| `unity_ShadowSplitSpheres` | `defined(SHADER_API_GLCORE) || defined(SHADER_API_GL)` | 实测 3 次碰撞全在 `vulkan`，`glcore` 为 0 → 仅 GL 保留本地声明，零 `undeclared` 风险 |

`gen_shaders_v3.py` 中的 `BUILTIN_GUARD_CONDITIONS` 字典统一维护上述守卫，`audit_shaders.py` 会拒绝任何违反上述条件的裸声明。

## 3. 根因 B：纹理维度静默错配（编译不报错但画质错误的隐形杀手）

HLSL 对 `Texture2D` 用三维坐标 `.xyz` 采样时编译器**静默截断为二维**，Unity 构建日志不会报 `Shader error`，但画面（反射探针、星空、体积探针）会与原版不符。

### 3.1 已确认的 5 个真实类型与代码铁证

| 属性名 | 正确 HLSL 类型 | 原版槽位与依据 |
|---|---|---|
| `unity_SpecCube1` | `TextureCube`（现由 Unity 注入，见 2.1） | 第二反射探针立方体贴图 |
| `_Azure_StarNoiseTexture` | `TextureCube` | 星空噪声立方体贴图，`Shader.SetGlobalTexture` 赋值 |
| `_Azure_StarfieldTexture` | `TextureCube` | `Assets/Scripts/Game/UnityEngine/AzureSky/AzureSkyController.cs` 字段声明为 `public Cubemap starfieldTexture;`，第 1263–1264 行经 **`Shader.SetGlobalTexture` 全局纹理槽**赋值（不走材质 `Properties`） |
| `unity_ProbeVolumeSH` | `Texture3D` | 光照探针代理 3D 体积 |
| `_DitherMaskLOD` | `Texture3D` | LOD 抖动 3D 遮罩 |

这解释了为什么生成器会在 `Properties` 里找不到它们而兜底成 `Texture2D`——它们通过全局纹理接口设置。

### 3.2 生成器层面的 3 个根因与修复

1. **解析出了真实类型 `ttypes` 却没使用**：`stage_info` 从 AST HLSL 头部解析出 `ttypes['tN']`（如 `'TextureCube'`），旧代码却只查 `prop_dims.get(prop)`（Properties 常默认 2D）或 `tmap` 经验码（`4→2D`、`6→3D`、`8→Cube`、`10→2DArray`）。现改为 **`ttypes`（DXBC 反汇编头部真实维度）优先**，其次 `tmap` 非 2D 经验码，最后才是 `prop_dims`。
2. **`leftover_slots` 兜底循环降级已设对的类型**：现统一用 `tex_decl.setdefault(...)`，绝不把已经判为 `TextureCube`/`Texture3D` 的变量覆盖回 `Texture2D`。
3. **本地 DXC 测试前导缺失导致“自动补声明”机制把重定义写回 Shader**：`run_v3.py` 的 `validate_code` 旧实现直接编译裸代码，发现 Unity 内置全局报 `undeclared` 后，自动修复循环就往输出代码里**补回全局声明**——这正是 1111 行内置变量重定义在生成链上诞生的机制！现已拆分为 `TEST_ONLY_UNITY_PRELUDE`（只拼到临时测试 `.hlsl` 文件里，测试文件改用 `tempfile.mkstemp` 避免多进程同路径覆盖，绝不写进 `.shader`），并修正了测试前导中 `unity_ObjectToWorld` 被误写成 `float4`（应为 `float4x4`）的笔误。

### 3.3 槽位映射核验方法论

- 玩家版 DXBC 无 RDEF，不能靠反射拿纹理名，真实属性名来自 Unity 序列化的 `m_TextureParams`（`param_tex_map`）。
- **VS 与 PS 的 `t0` 是独立寄存器空间**，禁止跨 stage 合并统计；否则会制造虚假的“一槽多名/一名多槽”误报。
- 采用“采样方法调用序列 100% 精确且数量相等”的阶段做位置对齐（341 个采样函数中 316 个精确唯一匹配，16 个多候选不确定跳过），匹配部分槽位合并/一名多槽确定性异常为 **0**。

## 4. 已探明的死路（不要重复浪费时间）

1. **玩家 DXBC 无 RDEF**：二进制 chunk 只有 `ISGN`、`OSGN`、`SHDR`（Unity 打包已剥离 RDEF），`rdef_all.json` 几乎为空。
2. **`dxbc_disasm.py` 的 `parse_rdef` 步长错误**：按 32 字节解析 `D3D11_SHADER_INPUT_BIND_DESC`，而 x64 下含 64 位指针的结构实际为 **40 字节**（`Type` 在偏移 8、`BindPoint` 在 12、`Dimension` 在 28），且玩家 DXBC 本身无 RDEF，此路不通。
3. **`dxc -dumpbin` 反汇编 SM5 DXBC**：报错 `DXIL container is missing DXIL part`，dxc 只认 SM6 DXIL；原版 SM5 反汇编用独立 `HlslDecompiler --asm` 或 `dxbc_disasm`。
4. **vkd3d 编译路线**：本机因缺 `flex` 在 `./configure` 失败，且 `archive.ubuntu.com` apt 源返回 HTTP 503，已弃用。
5. **CB 越界误报**：早期脚本报的 CB 越界是因为检查脚本没剥注释、混淆了 VS/PS 函数局部同名 `cb0` 变量。**仓库不存在 CB 越界问题，不要据此去改 CB 数组尺寸。**
6. **`Properties` 声明的贴图未出现在 Pass uniform**：17 个 shader 存在此情况（如 UltimateWater `_MainTex`、MicroSplat `_TerrainNormalmapTexture`），属于 Unity 正常的条件编译/变体裁剪，材质会自动忽略未用属性，**保持现状即可**。

## 5. 静态 / SPIR-V 通过与真机 1:1 的关系

通过静态审计与 `spirv-val` 只证明 Shader 结构完整、无编译期重定义、SPIR-V 合法、纹理维度与原版槽位一致；最终“视觉 1:1 对标 PC 原版”仍以 Android 真机截图与 PC 原版逐像素对照验收为准（特别关注 AzureSky 星空/大气、UltimateWater 海面反射折射与泡沫、MicroSplat 地形混合、反射探针 `unity_SpecCube0/1` 等场景）。
