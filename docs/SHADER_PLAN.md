> **【路线更新声明】** 本文是早期规划文档，记录的是当时的 Shader 路线背景。其中提到的 `wine64`、`cmd_Decompiler.exe` 等 Windows/wine 反编译路线**已废弃且严格禁用**（本项目硬约束：全程不使用 wine）。当前生效的直译链为纯 Python 解析 + `HlslDecompiler`（.NET 反汇编交叉核验）+ Microsoft `dxc`（SPIR-V 编译验证）+ Khronos `spirv-val`（SPIR-V 规范验证），详见 **`docs/SHADER_AUDIT.md`** 与 `tools/shader_direct_v3/`。

# Shader 保真方案：直译（decompile）与意译（replace/rewrite）

背景：AssetRipper 导出的 107 个 `Assets/Shader/*.shader` 全部是 `//DummyShaderTextExporter` 单 pass 占位（只保留 Properties/Pass 骨架），直接跑会 `Shader.Find` 为空或渲染错误；P4.2 先把它们全部塞进 Always Included 止住缺 shader 报错，真正实现分两条线补。

## 0. 分类与路线（107 个占位 + 25 个已处理）
| 类别 | 数量 | 路线 | 说明 |
|---|---|---|---|
| PostProcessing v1（Bloom/Uber/DOF…） | 14 | **意译·已完成** | 官方 v1 源码替换（P4.2），另带 14 cginc + EyeHistogram.compute |
| TextMeshPro 3.0.6 | 11 | **意译·已完成** | 官方 essential resources 替换（P4.2） |
| 自研/其它（BlockPaint、BuildingShader、Grass、Sandbox/VolumetricLight、Hidden/BlitAdd、Water_Overlay_* …） | 38 | **直译（优先）** | 无公开源码，只能从原始 DXBC 反编译 |
| UltimateWater（33）+ AzureSky（10）+ MicroSplat（8） | 51 | **直译（闭源商店包）** | 无法取得源码；UltimateWater/AzureSky 可选特性 23 个强依赖项按需降级 |
| Amplify（7）/ Shader Forge（3）/ Particle（4）/ Graphy（4） | 18 | **直译，可退意译** | Amplify/Shader Forge 生成的 HLSL 结构规整，反编译成功率高；Graphy 调试图表可退化为纯色意译 |
| ripples - depth/simulation/velocity、translate | 4 | **直译** | Resources/shaders 下仍是占位 |

## 1. 直译链（机器可读优先，保真 1:1）
已验证前提：
- 原始 PC 包 `/home/user/RaftRes2/extract/Raft/Raft_Data/sharedassets*.assets` 中 Shader 对象完整保留 `compressedBlob`（LZ4 子程序表）+ `m_ParsedForm`（Properties、Pass render state、Tags、keyword 名）。UnityPy 1.25.4 可读取（实测 sharedassets0 有 58 个 Shader，`BlockPaint` 4 pass；`platforms=[4]` 即 D3D11，blob 以 DXBC 打包）。
- `HLSLDecompiler/HLSLDecompiler/cmd_Decompiler.exe`（3Dmigoto，PE32）已在本地，wine64 6.0.3 已装可跑；`glslang`/`spirv-tools` 已安装可做 Vulkan 离线编译校验。

步骤（P5 实施，脚本 `tools/shader_direct/`）：
1. **抽取**：UnityPy 扫 `Raft_Data/*.assets` 收集全部 Shader（按 `m_ParsedForm.m_Name` 对齐 107 个导出名）→ 保存每个 shader 的 `m_ParsedForm`（YAML/JSON）+ `compressedBlob` + `compressedLengths/decompressedLengths/offsets/stageCounts`。
2. **解子程序**：按 Unity 2021 Shader blob 表解 LZ4 块 → 按 pass/stage 切出 DXBC（vs/fs/gs/hs/ds 与 multi_compile variant）。
3. **反编译**：DXBC → `cmd_Decompiler.exe`（wine）→ HLSL；失败时用 DXBC 反汇编做手工语义映射（tex2D/sample→SAMPLE_TEXTURE2D、cbuffer `$Globals` 字段名取自 m_ParsedForm 的 m_PropInfo）。
4. **回填 ShaderLab**：以 AssetRipper 占位文件为骨架（Properties、SubShader/Pass/Blend/ZTest/Cull/Tags/Stencil 全保留），把 HLSL 填进 `CGPROGRAM/HLSLPROGRAM`，补 `#pragma multi_compile`（keyword 列表从 `m_ParsedForm` 的 m_ShaderParams/m_Keywords 读），`#include "UnityCG.cginc"` / `HLSLSupport.cginc`，`$Globals` cbuffer 用 Unity 自动生成（保留 `CBUFFER_START(UnityPerMaterial)` 结构或直接声明 uniform 与 Properties 同名即可被材质属性块绑定）。
5. **验收**：① 离线编译（glslangValidator -V 或 Unity batch 导出一个空场景编译）0 error；② 真机截屏与 PC 原版逐像素/局部区域对照（水体/天空/建筑漆面/粒子各取 1 帧），逐条核对合批、`_MainTex_ST` 等属性块纹理是否绑定；③ 每完成 5~8 个 shader 一提交，不要一次全换。

## 2. 意译链（标准/可替代 shader）
- **已做**：PostFX v1、TMP 3.0.6 官方替换。
- **缺失 23 个 UltimateWater 可选 shader**（Caustics/Particles/Raindrops/Spray/Refraction 等）：游戏场景若不启用对应功能则无需实现，保持“找不到”分支（先确认 `Shader.Find` 为空处有判空，否则给 tiny 占位 shader 同名兜底）。
- **Graphy / 调试类**（4 个）：简化为 Unlit 纯色/透明图即可。
- **Hidden/BlitAdd、Hidden/BilateralBlur、Sandbox/VolumetricLight**：只有 1~3 pass，直接用可读 HLSL 重写（VolumetricLight 是体积光，重写时按原 cbuffer 名称/公式对齐，保证属性块一致）。

## 3. 优先级
1. P4.2 真机日志验收（先确认 log 折叠、横屏、FMOD、steam 桩、缺失 shader 报错消失）。
2. 先直译主菜单/海面可见的 8 个高频 shader：BlockPaint、BuildingShader、Grass、Sandbox/VolumetricLight、UltimateWater Variations（2 个实测变体）+ Spectrum/Water Spectrum、Hidden/BlitAdd。
3. 其余按真机缺失/粉色材质清单逐个推进。

## 4. 风险
- Raft PC 仅导出 D3D11 DXBC（无 SPIR-V/GLES 变体）：Unity Android 用 HLSL→SPIR-V 编译，反编译 HLSL 里 D3D11 专有指令（如 `Texture2DArray.Sample`、`clip`）需保持 HLSL 写法不要转 GLSL。
- `m_SubProgramBlob` 的 LZ4 分块格式与 Unity 版本相关，需按 2021.3.45f2 的 `decompressedLengths` 表解析；失败回退用 AssetStudio/AssetRipper ShaderDecompiler 直接导出。
- UltimateWater/AzureSky 的 keyword 组合多（Variations/* 是运行时拼名字），直译要按每个 variation 独立回填，工作量最大，排最后。

## 5. P5 摸底（2026-12-27，raft7 之后）
- 原版 `Raft_Data` 扫描（UnityPy 1.25.4，`tools/shader_direct/inventory_original.py`）：148 个唯一 Shader，`platforms=[4]`（D3D11 DXBC），`compressedBlob` 完整；另有 8 个 ComputeShader（DX11 FFT / ConvertDepthToArray / Blurs / RenderTextureToBuffer / Gauss / Ripples×3 / EyeHistogram）。
- 107 个占位 shader 按规范化名对齐：**84 个可在原版 DXBC 找回**，23 个不在原版数据（AzureSky×10、Hidden/BilateralBlur、Hidden/BlitAdd、Sandbox/VolumetricLight、MicroSplat 重复项、UltimateWater Volumes×3、Refraction/Collect Light、Utilities/Blur (Subsurface)、Vegetation、Water_Overlay×3）——这些需走意译/内置兜底，或在其它资源文件里再找。
- 真机 raft7 残留报错对应：UltimateWater Depth Copy / Foam Global / Spectrum / Utilities Blur / FFT 计算着色器（DX11 FFT .asset 占位 0 kernel，kernelIndex 6<0）；BilateralBlur / VolumetricLight / Unknown material 属 23 个未对齐项。
- core_v1 暂存集计算着色器缺 7 个（仅 DX11 FFT 在场），属资产闭包缺口，需随 P5 一并补回 bundle。

## 6. 无 wine 方案（2026-12-27，用户确认不走 wine）
- 切 DXBC：`tools/shader_direct/extract_dxbc.py`（纯 Python + UnityPy + lz4，已跑通：Depth Copy 3208B raw → 7 段 DXBC，SM4 SHDR）。
- 本地已装原生 Linux 工具（aliyun 镜像）：`spirv-cross` / `glslangValidator` / `spirv-tools`，用于 HLSL/GLSL 离线编译与 SPIR-V 合法性校验。
- 反汇编：自写纯 Python SM4/SM5 DXBC 反汇编器（`tools/shader_direct/dxbc_disasm.py`）读 SHDR/SHEX + RDEF/ISGN/OSGN 签名还原寄存器/常量缓冲名 → 输出伪 HLSL，再整理为 ShaderLab Pass。
- 编译验收：本地 Unity 2021.3.45f2（/home/user/Unity2021）batchmode 编译校验，不依赖真机。

## 7. 纯 Python 反汇编器已跑通（2026-12-27）
- `tools/shader_direct/sm4_tables.py`：从 Windows SDK `d3d11TokenizedProgramFormat.hpp` 生成的 SM4 opcode / operand type 映射（108 opcodes、41 operand types）。
- `tools/shader_direct/dxbc_disasm.py`：解析 DXBC chunk（RDEF/ISGN/OSGN/SHDR），按位域解 operand（num_components / mask / swizzle / type / index_dim / index_rep / extended），按 SM4 指令长度字段顺序切指令。
- 实测 `UltimateWater/Depth/Depth Copy`：7 段 DXBC 全部正确还原 —— 1 个 VS（`mov o0.xyz,v0.xyzx; mov o0.w,1; mov o1.xy,v1.xy`）+ 6 个 PS 变体（`sample r0,v1,t0,s0; sample r1,v1,t1,s1; max o0/oDepth,r0,r1`，4 个输出 SV_Target（单/双源取 max），3 个输出 SV_Depth）。
- 下一步：按 Pass 顺序（VS+PS 成对）写回 `Assets/Shader/UltimateWater_Depth_Depth Copy.shader` 并本地 Unity 编译校验。

## 8. 第 1 个直译回填：UltimateWater/Depth/Depth Copy（2026-12-27）
- 原版结构（UnityPy）：2 个 SubShader；SubShader0 6 个 pass（zWrite 0/0/0/1/1/1），SubShader1 3 个 pass（zWrite 0）；全部 Cull Off、ZTest Always、Blend Off、ZClip On、Lighting Off，Properties 为空。
- DXBC 7 段子程序与 pass 一一对应：`__0`=共享 VS（顶点直通：`o0=float4(v0.xyz,1)`、`o1.xy=v1.xy`，不读任何常量缓冲）；`__1..__6` = pass0..5 的 PS。
  - pass0 `__1` 单纹理→SV_Target（tex2D 全 4 通道）；pass1 `__2` 双纹理 max→4 通道广播；pass2 `__3` 同 pass1（sampler 对调）；pass3 `__4` 单纹理→SV_Depth；pass4 `__5` 双纹理 max→SV_Depth；pass5 `__6` 同 pass4。
- 调用侧（DepthModule.Process / DepthModule2 / WaterCamera 延迟混合）用 `DrawMesh(mesh, I, new Material(shader), 0, passIndex)` 直接指定 passIndex 0/1/2/3/4/5，且 `new Material` 不设任何属性 → 纹理只能来自全局：`t0=_CameraDepthTexture`，`t1=_WaterDepthTexture`（UWS 运行时 GetTemporaryRT/SetGlobalTexture 注册）。
- 回填文件：`Assets/Shader/UltimateWater_Depth_Depth Copy.shader`（保留原 .meta/guid）。`CGINCLUDE` 共享 `vert_depthcopy` + 4 个片元入口；SubShader0 6 pass 完整，SubShader1 3 pass 镜像颜色输出（原 blob 无对应子程序）。
- 校验：`glslangValidator -D -V` 对 5 个入口（vert/frag_copy_color/frag_copy_depth/frag_max_color/frag_max_depth）全部生成 SPIR-V 0 error 0 warning。本机 Unity 只带 LinuxStandalone 模块，Android 变体编译由 CI 验证。

## 9. 重大更正：之前判定"原版没有"的 23 个 shader 全部找得到（2026-12-27）
- 之前只扫了 `sharedassets0.assets + resources.assets`（148 个 Shader）。实际全量扫 `Raft_Data/*.assets` 共 **163 个唯一 Shader**，多出的 58 个分布在 `globalgamemanagers.assets` 与 `sharedassets1..36.assets`。
- 其中正是之前"未对齐 23 个"里的 15 个：`globalgamemanagers.assets` 里躺着 `Hidden/BilateralBlur`、`Hidden/BlitAdd`、`Sandbox/VolumetricLight`、`UltimateWater/Refraction/Collect Light`、`UltimateWater/Utilities/Blur (Subsurface Scattering)` 以及 Azure[Sky] ×10（另有 MicroSplat/Terrain 在 sharedassets1/29/35）。
- 结论：**107/107 占位 shader 均有原版 DXBC 可直译**，不需要意译兜底。`tools/shader_direct/extract_dxbc.py` 已改为遍历全部 `*.assets`；新增 `tools/shader_direct/dump_parsed.py`（打印 SubShader/Pass/State/Keywords/Props + 切 DXBC）。

## 10. 反汇编器修正（2026-12-27）
- `DCL_CONSTANT_BUFFER`：SM4 无单独的 size dword（cb[slot][size] 都在操作数里），之前多读一个 dword 造成后续错位；cb 打印为 `cb0[4].xyzw`。
- 循环边界改为 `2 + programLength`；`parse_sig` 寄存器字段改为 32 位。
- `CUSTOMDATA` = 立即常量表（ICB）：`dwords[start]` 为总长（含 token 自身），不是"后续长度"。
- `IMMEDIATE_CONSTANT_BUFFER` 操作数不再多读 4 个 dword（数据在 ICB 块中，操作数只为偏移/相对寄存器）。
- 回归结果：`Hidden/BilateralBlur` 14 段（1 VS + 13 PS，最大 187 行伪汇编）0 个未知 opcode；`UltimateWater/Utilities/Blur (Subsurface Scattering)` pass1 的 `loop/breakc/endloop + icb 相对偏移 + 22 次迭代` 完整还原；`UltimateWater/Foam/Global`、`UltimateWater/Spectrum/Water Spectrum`(18 段) 全部可解。
- 待做：把"伪汇编 → HLSL 语句"的 lifter 做出来（含 mask/swizzle/ICB/if/loop 结构化），再把 cb0[k]/t# 映射回 Unity uniform 名（Blur Subsurface：cb0[2]≈模糊强度参数、cb0[3]=衰减/颜色权重、ICB=22 tap 偏移表；BilateralBlur 13 pass；Foam/Global：cb0[6]/cb0[7]/cb0[9]）。

## 11. 资产与 GUID 审计（2026-12-27）
- core_v1 内部 GUID 闭包扫描（4240 个 prefab/mat/asset/controller/anim/unity 文件、16168 条 guid 引用）：悬空仅 2 个，均为 Unity 内置 `0000000000000000e000000000000000`(45 次)/`...f000...`(135 次)，**没有缺失的外部资产引用**。
- 真机上"Can't find sprite from soCharacter / CharacterBox.RefreshOutfitSprites" 的根因仍是 **bundle 集合缺口**：core_v1 未含 291 个 prefab（含 6 个 `Character_*.prefab`），`Assets/Resources/so_character/*.asset` 的 `modelPrefab` 因此断连；这些 prefab 都在 arproj（`Assets/GameObject/`），补齐需把其依赖闭包一并打进 `core_v2`（assets-v2 tarball → android-bundles workflow → 新 bundle → APK）。

## 12. DXBC→HLSL 自动 lifter（2026-12-27）
- 新增 `tools/shader_direct/lift_hlsl.py`：把 `dxbc_disasm` 的结构化指令流（Op.base/sel4/write/imm/raw/idx）提升为可编译 HLSL —— 完整处理 dst mask / src swizzle、立即数按 bit 精确（`asfloat(0x..u)`）、整数域运算（iadd/imad/ige/icmp…）、比较结果按 DXBC 语义产出位掩码、`and/or/xor/not` 用 `asuint` 位运算、dp2/3/4、movc、sincos、sample/ld、if/else/endif、loop/breakc/endloop、ret/discard、ICB 立即常量表（`icb[(int)(r0.w)]`）。
- 反汇编器再修 1 处：opcode token bit31（extended token，如 saturate 修饰）后要多跳 1 个 dword；不跳会把 extended token 误当第一个操作数（BilateralBlur 的 SM5 式 sample）。
- 已 lift + glslangValidator 生成 SPIR-V 通过（0 unknown）：`Depth Copy` 7/7、`Blur (Subsurface Scattering)` 4/4、`Hidden/BilateralBlur` 14/14（最大 187 条指令的 PS）、`UltimateWater/Spectrum/Water Spectrum` 18/18、`UltimateWater/Foam/Global` 4/4。
- 待办：cb0[k]/t# 仍需按调用侧（Blur Subsurface：cb0[2]=采样半径/强度、cb0[3]=颜色衰减、ICB=22 tap 偏移表；Foam/Global：cb0[6]/[7]/[9]）映射回 Unity uniform 名并写成 ShaderLab；全量 163 个原版 shader 的批量 lift 统计在跑（`lift_hlsl.py --all`）。
