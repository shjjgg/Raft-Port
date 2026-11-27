# 阶段 3.0：DXBC 结构证据（签名层，指令级之前的硬地基）

## 先纠正一处
先前我说要"挑 Grass 与 Grandular 验证"，**165 个 shader 里没有 Grandular 这个名字**（自查全表无 "granul"/"grandul" 命中）。
后续一律用真实名字，如 `Grass`、`BuildingShader`、`UltimateWater_Variations_Water__*`、`Particles_Standard_Surface`。

## 解析方法（可复现，`_tools/dxbc_sig.py`）

| 结构 | 实测布局 | 踩过的坑 |
|---|---|---|
| DXBC 头 | `MZ?` 否：`DXBC`(4) + checksum(16) + unknown(4) + totalSize(4) + **chunkCount(28)** + **offsets(32..)** | 误按 24/28 读，会把 offset 读成 `3`，chunk 名变成乱码 |
| chunk | fourcc(4) + size(4) + data | 实际出现的是 **`SHDR`**（不是常见的 `SHEX`），必须两者都认 |
| 程序版本 | SHDR 首 DWORD：bit16-31 程序类型（0=pixel、1=vertex）、bit4-7 major、bit0-3 minor | — |
| 签名段 | `count`(4) + 保留(4)，**元素从 offset 8 起，步长 24**：nameOff/semIndex/sysVal/compType/register + mask(1)+rw(1)+pad(2) | 若按 offset 4 起读，语义名会解成 `È` 这类乱码 |
| 组件类型 | 0=unknown、1=uint32、2=sint32、3=**float32**（不是"3=u16"） | — |

产物：`Evidence/dxbc_signatures.json` —— 165 个 shader、**16,722** 个变体的去重签名（含每个签名出现次数）。

## 全局统计（硬数据）

| 项 | 结果 |
|---|---|
| shader 数 | 165 |
| 变体数 | 16,722 |
| 着色器模型 | **SM4.0 单独 155 个**；SM4.0+SM5.0 混合 8 个；仅 SM5.0 2 个 |
| 含实例化变体（VS 带 `SV_InstanceID`） | **53 / 165** |
| 像素输出 1 个 RT | 160 个 shader |
| 2 个 RT | `Hidden_Post_FX_Temporal_Anti-aliasing` |
| 3 个 RT（MRT） | `Hidden_Knife_GPURaycastInfoShader`、`Knife_Decals_PBR`、`UltimateWater_Deferred_GBuffer123Mix`、`Water_Overlay_Displacements` |

**关键结论：这套 shader 主体是 SM4.0（ps_4_0/vs_4_0，DX10 指令集）**，只有 10 个 shader 触及 SM5。
对 GLSL 翻译的意义：没有 UAV/结构化缓冲访问（SM4 不带这些东西），指令集比 SM5 简单，
spirv-cross 的映射面更小；MRT 只有 5 个 shader，Vulkan 侧 MRT 支持不是主要风险。

## Grass 逐个变体（50 个，p0）

- 29 VS + 21 PS，全部 SM4.0；**12 个带实例化**
- 顶点输入（17 个变体共用的基础签名）：

| 语义 | 寄存器 | 掩码 | 组件 |
|---|---|---|---|
| POSITION0 | r0 | 0x0f | float32 |
| TANGENT0 | r1 | 0x0f | float32 |
| NORMAL0 | r2 | 0x07（xyz） | float32 |
| TEXCOORD0 | r3 | 0x0f | float32 |
| TEXCOORD1 | r4 | 0x0f | float32 |
| TEXCOORD2 | r5 | 0x0f | float32 |
| TEXCOORD3 | r6 | 0x0f | float32 |
| COLOR0 | r7 | 0x0f | float32 |

- 顶点输出 / 像素输入（同一签名，SM4 下两端一致）：

`SV_POSITION0(r0) + TEXCOORD0(r1,mask 0x03) + TEXCOORD1(r2,xyz) + TEXCOORD2(r3,xyz) + TEXCOORD3(r4,xyz) + TEXCOORD5(r5,xyzw)`

注意 **TEXCOORD4 缺位**、TEXCOORD5 是完整的 xyzw —— 这不是笔误，是 Unity 把插值器做了分组（把两套 uv 打包进 TEXCOORD5 的可能性很高，需指令级确认才能下结论）。
- 像素输出：`SV_Target0`（单 RT，与 Grass 走 forward + 独立 alpha clip 的用法一致）

## 还缺什么（诚实边界）

签名层只回答"寄存器里装的是什么"，**不回答装的值从哪来**。Grass 的风摆动、`_Cutoff` 裁剪、
`Cull`/`ZWrite` 状态、烘染颜色全部在指令流里。下一步必须做 **SHDR 指令解码**：
opcode 字段（bit0-10）+ 指令长度（bit24-30）+ extended opcode（bit31）逐条解出，
才能拿到 `mad/mul/dp3/sample/clip` 序列，进而构造 HLSL 并用 spirv-cross 出 GLSL。
在此之前，这 165 个 shader 依然全部是【证据不足，不实现】——签名齐了不等于逻辑齐了。


## 3.1 指令层（SHDR 反汇编，`_tools/dxbc_disasm.py`）

### 解码规则（全部取自 `d3d11tokenizedprogramformat` 头文件常量，非猜）

| 字段 | 位置 | 依据 |
|---|---|---|
| opcode | bit0-10（mask `0x00007ff`） | 头文件 `D3D10_SB_OPCODE_TYPE_MASK` |
| 指令长度 | bit24-30 | **含 opcode token 本身**（实测：`dcl_constantbuffer` len=4 时后面只有 3 个 dword） |
| saturate | bit13 | `D3D10_SB_INSTRUCTION_SATURATE_MASK` |
| 操作数类型 | bit12-19 | `D3D10_SB_OPERAND_TYPE_MASK/SHIFT` |
| 索引维度 | bit20-21（**只有 2 bit**） | `INDEX_DIMENSION_MASK 0x00300000` |
| 索引表示 | bit22-24 / 25-27 / 28-30 | 1D=立即数、2D=cb[slot][elem] |
| 扩展操作数 | bit31 + 后续 dword：bit0-5 类型（1=MODIFIER）、bit6-9 修饰词 | `EXTENDED_OPERAND_TYPE_MASK 0x3f`、`OPERAND_MODIFIER_MASK 0x3fc0` |

**自校验**：每条指令必须满足 `消费 dwords == 长度字段`，且全部指令长度之和 == 声明长度 − 2；
任一不满足即整条降级成 `.raw` 十六进制，不产生任何猜出来的助记符。

### 覆盖率（全量 16,722 个变体）

| 指标 | 结果 |
|---|---|
| 成功解码的指令 | **1,927,519** 条 |
| 降级 `.raw` | 620 条（**0.032%**） |
| 残留类型 | `ADD` 176、`SAMPLE` 144、`CUSTOMDATA` 131、`ROUND_PI` 123、`AND` 4 |
| SM5 变体（未解码，直接跳过） | 286 个文件（0.017%） |
| Grass 的 50 个 p0 变体 | **0 条 raw**，共 4,509 条指令 |

降级那 620 条集中在 `Hidden_Post_FX_Uber_Shader` 一类带 SM5 风格附加操作数的指令，按规则记【证据不足】。

### Grass FORWARD pass 的 VS（58 条，逐条可核）

```
 0 dcl_constantbuffer cb0[9]      ; $Globals（bindings slot0，已声明）
 1 dcl_constantbuffer cb1[1]      ; UnityPerCamera（slot1，已声明，本变体未用）
 2 dcl_constantbuffer cb2[46]
 3 dcl_constantbuffer cb3[7]
 4 dcl_constantbuffer cb4[21]
 5 dcl_sampler s0
 6 dcl_resource t0                  ; extra=0x5555（维度/返回值）
 7 dcl_input v0.xyzw                ; POSITION
 8 dcl_input v2.xyz                 ; NORMAL
 9 dcl_input v3.xy                  ; TEXCOORD0
10 dcl_input v7.x                   ; COLOR
11 dcl_output_siv o0.xyzw, SV_Position
12 dcl_output o1.xy                 ; TEXCOORD0
13 dcl_output o2.xyz                ; 法线类
14 dcl_output o3.xyz
15 dcl_output o4.xyz
16 dcl_output o5.xyzw               ; TEXCOORD5
17 dcl_temps 2
18 mul r0.xy, v0.yyyy, cb3[1].xzxx
19 mad r0.xy, cb3[0].xzxx, v0.xxxx, r0.xyxx
20 mad r0.xy, cb3[2].xzxx, v0.zzzz, r0.xyxx
21 mad r0.xy, cb3[3].xzxx, v0.wwww, r0.xyxx
22 mul r0.zw, r0.xxxy, cb0[4].xxxx
23 mul r1.x, cb0[4].y, cb1[0].y
24 mad r0.zw, r1.xxxx, (0,0,1.2,1.2), r0.zzzw      ; 风相位用 1.2 常数
25 mad r0.xy, r0.xyxx, cb0[4].xxxx, r1.xxxx
26 sample_l r1.xyzw, r0.xyxx, t0, s0                ; _Texture0 采样（风扰动图）
27 sample_l r0.xyzw, r0.zwzz, t0, s0
28 mov r1.z, r0.x
29 mov r1.y, (0)
30 mul r0.xyz, r1.xyzx, v7.xxxx                      ; 顶点色 × 采样结果
31 mad r0.xyz, r0.xyzx, cb0[4].zzzz, v0.xyzx         ; 幅度 × POSITION
32 mul r1.xyzw, r0.yyyy, cb4[18].xyzw
33 mad r1.xyzw, cb4[17].xyzw, r0.xxxx, r1.xyzw
34 mad r0.xyzw, cb4[19].xyzw, r0.zzzz, r1.xyzw
35 add r1.xyzw, r0.xyzw, cb4[20].xyzw
36 mad o3.xyz, cb4[20].xyzx, v0.wwww, r0.xyzx
37 mul r0.xyzw, r1.yyyy, cb3[18].xyzw
38 mad r0.xyzw, cb3[17].xyzw, r1.xxxx, r0.xyzw
39 mad r0.xyzw, cb3[19].xyzw, r1.zzzz, r0.xyzw
40 mad o0.xyzw, cb3[20].xyzw, r1.wwww, r0.xyzw       ; SV_Position 最终
41 mad o1.xy, v3.xyxx, cb0[8].xyxx, cb0[8].zwzz      ; _texcoord_ST 平铺/偏移
42 dp3 r0.x, v2.xyzx, cb3[4].xyzx
43 dp3 r0.y, v2.xyzx, cb3[5].xyzx
44 dp3 r0.z, v2.xyzx, cb3[6].xyzx                    ; 法线 → 世界空间
45 dp3 r0.w, r0.xyzx, r0.xyzx
46 rsq r0.w, r0.w
47 mul r0.xyz, r0.wwww, r0.xyzx                      ; 归一化
48 mov o2.xyz, r0.xyzx
49 mul r0.w, r0.y, r0.y
50 mad r0.w, r0.x, r0.x, -r0.w                       ; SH 二次项
51 mul r1.xyzw, r0.yzzx, r0.xyzz
52 dp4 r0.x, cb2[42].xyzw, r1.xyzw
53 dp4 r0.y, cb2[43].xyzw, r1.xyzw
54 dp4 r0.z, cb2[44].xyzw, r1.xyzw
55 mad o4.xyz, cb2[45].xyzx, r0.wwww, r0.xyzx        ; 球谐环境光
56 mov o5.xyzw, (0,0,0,0)
57 ret
```

**能直接下结论的三条**：
1. 风摆动 = `POSITION × _WindAmount(cb0[4].z) × 采样图 × 顶点色`，相位里硬编码 **1.2**、并乘 `_Time`（`cb1[0].y`）—— 这两个常数的来源已到指令级，不再是猜；
2. `_texcoord_ST` 在 `cb0[8]` 直接乘 UV，说明平铺/偏移走常量缓冲而非材质内建；
3. 顶点法线经 `cb3[4..6]` 三行变换后自行归一化（没有用到矩阵第四行）。

**cb 归属的诚实分级**：
- `cb0=$Globals`、`cb1=UnityPerCamera`：**已声明**（Shader.json bindings）→ 证据成立；
- `cb4=UnityPerFrame`：**证据强**，`unity_MatrixVP` 在 offset 272 = 第 17 行，与 32–35 行的 17..20 行乘加完全吻合；
- `cb3=UnityPerDraw`、`cb2=球谐/环境光`：**推定**（`partial:true`、bindings 里没有），只用用法特征支撑，未定名前不写入移植代码。

至此 Grass 的 VS 已经完全可重建（58 条指令 × 每条的寄存器/常量来源都有据）。下一步是把它落成 GLSL 并与 PC 的 DXBC 做逐条比对，再推广到其余 shader。


## 3.2 Grass FORWARD 的 VS 重建（HLSL，逐条可查）

产物：`AndroidPort/Assets/Shaders/Reconstructed/Grass_FORWARD_VS.hlsl`，58 条指令一一对应，
每条注释标明反汇编序号与常量行号。**不复用 PC 编译好的变体二进制，也不写 Unity 的 `UNITY_MATRIX_*` 宏**——
直接按 DXBC 里的 cbuffer 行号声明，这样寄存器/常量来源与 PC 指令流一一对齐。

重建要点（全部来自指令，不是"常见写法"）：

| 指令 | 行为 | 证据 |
|---|---|---|
| [18]–[21] | 位置按 `cb3[0..3]` 的 **x / z 分量**做 4 次乘加（不是常规 mat4×vec4，分量选择就是 `.xzxx`） | 反汇编原文 |
| [22]–[25] | `_WindTiling` 与 `_TimeScale × _Time.y` 组成风相位，并硬编码 **1.2** | `cb0[4].x/.y`、`cb1[0].y`、常量 `1.2` |
| [26]–[27] | 同一张 `_Texture0` 采两次（两个不同 uv），LOD 走 `sample_l` | `dcl_resource t0`、`sample_l` ×2 |
| [30]–[31] | 采样 × 顶点色 × `_WindAmount` 后加回 POSITION | `cb0[4].z`、`v7.x` |
| [32]–[35] | `cb4[17..20]` 行乘加 → clip 空间 | 与 `unity_MatrixVP@272`（第 17 行）吻合 |
| [37]–[40] | 再用 `cb3[0..3]` 行乘加得到 `SV_Position` | 反汇编原文 |
| [42]–[47] | 法线经 `cb3[4..6]` 后**自行**归一化（`dp3/rsq/mul`，未用矩阵第四行） | 反汇编原文 |
| [49]–[55] | 球谐：`x² − y²` 二次项 + `dp4` 三行 → `_SH3.xyz × w` 收尾 | `cb2[42..45]` |

### 编译验证（已跑通）

```bash
_tools/glslang/bin/glslangValidator -D -S vert -e main -V --hlsl-iomap \
  -o Evidence/disasm/Grass/Grass_FORWARD_VS.spv \
  AndroidPort/Assets/Shaders/Reconstructed/Grass_FORWARD_VS.hlsl
# 输出 12,728 字节 SPIR-V，无错误
```

`compile_check.sh` 现在串起两道门：C#（2,396 文件 → `Assembly-CSharp.dll`）+ 重建 shader（HLSL → SPIR-V），
任一失败即非零退出。

### 仍未证实的点（不许当 1:1 用）

1. **`sample_l` 的 LOD 来源**：指令尾部 `0x4001` 是资源维度/返回类型，紧跟的 `0x0` 尚未归因；
   当前实现取 LOD=0 并标【待验证】，必须等像素级比对通过才能算数。
2. **`cb3` / `cb2` 的名字**仍是推定（`UnityPerDraw` / `UnityLighting`），只按行号与用法描述，不写进结论。
3. Grass 的 **PS 181 条指令已全部解出（0 raw）**，但其中包含 wrapped-diffuse/透光/雾的复合光照，
   重建前需要先确认 `cb3`/`cb4` 在 PS 侧的行语义，否则会出现"看起来对"的伪实现。


## 3.3 Grass FORWARD 的 PS：常量归属已钉死到行号

PS（`Grass.p0.16`）**181 条指令全部解出，0 条 raw**。Shader.json 的 Fragment 段给出了 cbuffer 的
`name/size/offset` 与 `bindings(slot)`，与反汇编里的寄存器行号逐条对上：

| DXBC 寄存器 | 序列化证据（offset → 行号） | 结论 |
|---|---|---|
| `cb0` = **$Globals**（slot 0，bindings 已声明） | `_LightColor0@32→row2`、`_TextureSample0_ST@80→row5`、`_Tint@96→row6`、`_Cutoff@112→row7` | 完全一致，**证据成立** |
| `cb1` = **UnityPerCamera**（slot 1） | `_WorldSpaceCameraPos@64→row4`；PS 只用了 `cb1[4]` | 完全一致，**证据成立** |
| `cb2` = **UnityLighting**（slot 2，768 B = 48 行） | `_WorldSpaceLightPos0@0→row0`、`unity_OcclusionMaskSelector@736→row46` | 完全一致，**证据成立**（`cb2[46]` 正好出现在 `dp4 sat` 环境光遮蔽选择） |
| `cb3` | Fragment 段 cbuffers 列表里**没有** | **未定名**，只用行号描述 |
| `cb4` | 同上 | **未定名** |

### cb3 / cb4 的用法（只描述形状，不编名字）

- `cb3`（声明 8 行，用到 0..7）：`[0..2].xyz` 和 `[4..6].xyz` 是 **6 个世界空间点**，对应 `.w` 参与 `lt` 比较（半径/强度）；
  `[3]` 与 `[7]` 各是 4 个标量（`.x/.y/.w` 参与衰减曲线）。整段是「6 个点 + 2 组参数」的逐点衰减计算。
- `cb4`（声明 7 行，用到 0..6）：`[1..4]` 构成一次 4×4 行乘加（世界→某局部空间），`[5]` 缩放、`[6]` 偏移，
  `[0].x` / `[0].y` 是**两个 `==1` 开关**（`if` 分支），`[0].z` 参与 `0.5 / 0.75` 的混合权重。

两者在 Unity 里找不到同名标准缓冲（`UnityPerDraw` 的已知行位也对不上 `[3].x/.y/.w` 这种"每 4 行一组参数"的排布），
所以按规则**不命名**，重建时只用 `cb3_rowN` 这种字面标识。

### PS 的指令块划分（181 条）

| 段 | 指令区间 | 内容 |
|---|---|---|
| 声明 | [0]–[17] | 5 个 cbuffer、3 sampler、4 texture、4 输入、1 输出、12 个临时寄存器 |
| 视线/雾 | [18]–[21] | `normalize(cb1[4].xyz - worldPos)` |
| 主贴图 + 染色 + 裁剪 | [22]–[27] | `_TextureSample0_ST` 采 `t0` → `× _Tint` → `w - _Cutoff < 0` 则 `discard` |
| 区块 A（开关 `cb4[0].x`） | [28]–[50] | 世界坐标经 `cb4[1..4]` 变换、缩放偏移后与 `0.5/0.75` 混合 |
| 区块 B（开关 `cb4[0].y`） | [51]–[137] | 同一套变换 + 第二张贴图 `t2` 采样 + `log/exp` 衰减曲线 |
| 法线 + 光照 | [138]–[176] | `normalize(v2)`、`dot(normal, cb2[0])` 的 wrapped diffuse（`0.96/0.04`、`1 - |N·L|` 四次方项）、`cb2[39..41]` 球谐补光 |
| 收尾 | [177]–[180] | 权重 `2.23517e-08`（half 精度最小正规数）+ `0.04` 常量合成，`o0.w = 1` |

**可以直接确认的两个"魔法数"**：`0.96 / 0.04` 的分档、以及 `2.23517e-08`（= 2^-25，half 最小正规数）。
这类值只有从指令流里读才拿得到，靠"看效果猜"永远猜不出来。

### 下一道门

PS 的重建**不依赖 cb3/cb4 的名字**——行为完全由行号与指令决定，命名只影响可读性。
因此可以先按 `cb3_rowN`/`cb4_rowN` 逐条重建 181 条指令并编译验证，等 RenderAudit 的像素比对结果再决定是否回填名字。


## 3.4 Grass FORWARD 的 PS 已重建并编译通过

产物：`AndroidPort/Assets/Shaders/Reconstructed/Grass_FORWARD_PS.hlsl`（181 条指令逐条对应，每条注释带反汇编序号）
→ `Evidence/disasm/Grass/Grass_FORWARD_PS.spv`（15,408 字节，`glslangValidator -D -S frag -V -e main` 通过，
已并入 `compile_check.sh` 的 shader 门禁）。

**覆盖度自校验**：反汇编共 182 行（序号 0–181），重建文件里被引用的序号 166 个。
未被引用的 16 个全部是**非计算指令**：`dclconstantbuffer/dclsampler/dclresource/dclinputps/dcloutput/dcltemps`（9–17）、
`if / else / endif`（29、42、44、50、74、80）、`ret`（181）。**计算指令 100% 有对应语句，无遗漏**。

### 输入语义（由用法反证，非猜测）

| 寄存器 | 语义 | 反证依据 |
|---|---|---|
| `v1.xy` | uv | 与 `_TextureSample0_ST` 做 `xy*z+w` |
| `v2.xyz` | 法线 | `normalize`、`dot(N, L)`、`dp4((N,1), SH rows)` |
| `v3.xyz` | 世界坐标 | 减相机位置、与 `cb3` 点求距离、进 `cb4` 行变换 |
| `v4.xyz` | 顶点 SH 环境光 | 直接 `add` 到球谐采样结果 |

这四项与 VS 的输出顺序（TEXCOORD0 uv / 1 法线 / 2 世界坐标 / 3 SH）完全一致。

### 结构上三个关键判断

1. **t3 是阴影图**：区块 A 里世界坐标先过 `cb4[1..4]` 的 4×4 行变换，再减 `cb4[6]`、乘 `cb4[5]`，取 `r3.xzw` 采样 —— 这是投影矩阵的标准形状；紧接着 `dp4 sat` 与 `unity_OcclusionMaskSelector`（`cb2[46]`）点积，得到的就是阴影强度，再乘 `_LightColor0`。
2. **`cb4[0].x` 是总开关**：`==1` 才走整套区块。`cb4[0].y` 是其中的"是/否做坐标变换"子开关（`movc` 二选一，不是分支）。
3. **`cb3` 是 6 个点的距离衰减**：`[0..2]` 与 `[4..6]` 各三点，沿反射方向与点求交取最近，落到 `cb3[2]`/`cb3[6]` 平面上采样，透明度按 `cb3[3]`/`cb3[7]` 的 `exp(log(x)*k)` 曲线收边，第二通道用 `cb3[1].w` 线性混合。

### 仍标【待验证】的两处

- **`samplel` 的 LOD 立即数 `0x40C00000` = float 6.0**：D3D11 `sample_l` 的第 5 操作数在这里是立即数形态，值确实是 6.0。
  按 1:1 写成了 `LOD_T1 = 6.0f`，但"这是 LOD 而非别的语义"仍需像素比对确认，未加任何"看起来合理"的改写。
- **t3 被两处采样且用不同 sampler**：区块 A 用 `s1`（单次），区块 B 用 `s1`（三次）。是否同一张图由材质绑定决定，本题内假定同一张，标【待验证】。

### 与原版仍存的差距

重建是**指令级等价**，不是二进制等价：寄存器压力、指令调度、`if` 的 convergence 语义由编译器重新决定。
要做到像素级一致，必须靠 RenderAudit 在同一批材质参数下逐像素比对，而不是靠"读代码觉得对"。


## 3.5 PS 的数值交叉验证：1000 例零差异

重建 HLSL 后，只"编译通过"不能说明语义对。为此加了两条独立路径做逐位比对：

- `_tools/dxbcvm.py`：一个 DXBC 迷你 VM，**机械执行**从 `.asm` 反解出的指令流（182 条，计算指令 149 条），
  不依赖 HLSL 文件，也不含任何手写公式。它同时充当"文本 asm 反解析"的 round-trip 校验。
- `_tools/ps_twin_grass.py`：**照 HLSL 文件逐句转写**的 numpy 标量实现。
- `_tools/ps_diff.py`：1000 组随机输入（cb0..cb4 全覆盖，`cb4[0].x/.y` 四种开关组合轮转，法线随机单位化，
  世界坐标 ±5，顶点 SH 0..0.8，16×16 随机贴图），比对最终 RGBA 与 discard 结果。

结果：**`worst_maxabs = 0.000e+00`，`discard_mismatch = 0`**。也就是 1000 例逐位相同。

### 交叉验证抓出的 7 个真实错误（都会导致"看起来差不多"的假通过）

写掩码与 swizzle 的读法（错 3 次，全在乘法/加法尾部）：

1. `[168] mad r1.xzw, r4.xxyz, ...` —— 按顺序取源前三分量，误用 `r4.z / r4.w`。正确是**按位号取**：`dest.x←src[0]=x`、`dest.z←src[2]=y`、`dest.w←src[3]=z`。
2. `[169] mul r0.yzw, r4.xxyz, r0.zzzz` —— 同上，y←x、z←y、w←z。
3. `[177] mul r1.xzw, r7.xxyz, (0.5,0,0.5,0.5)` —— 误用 `r7.z / r7.w`，正确是 x←r7.x、z←r7.y、w←r7.z。

指令语义：

4. `[150] dp2 r0.y, r0.xxxx, r0.xxxx` —— 写成 `x*x`。`dp2` 是两个分量点积，点自己等于 **2*x²**，不是 x²。高光峰值因此整体偏移。
5. `[142] mad r0.xyz, r0.xyzx, r0.wwww, ...` —— 误用 `r1`（已归一化）。源是 `r0`（未归一化的相机向量）乘 `1/|d|`，数学上等价但寄存器级不等，半程向量方向会偏。
6. `[93] / [121] movc` —— 把 `src0.x` 当全局开关。**`movc` 是逐分量的**；这两处的 `r9`/`r11` 是逐分量 `lt` 结果，按全局处理会让 x/y/z 三个通道走错分支，采样坐标直接错位。
7. `[169]` 的读写在同一条指令内同时发生 —— DXBC 源全在写之前读；HLSL 里写成三条连续赋值时，后两条读到已被改写的 `r0.z`，必须用临时量保住原值。

7 条里有 6 条属于"编译能过、肉眼也像"的类型，只有数值比对能抓出来。

### 这层的边界

VM 与 twin 都跑在 float64、都没有 mip/LOD 与各向异性过滤、都用同一套 clamp 双线性采样，
所以它证明的是**指令语义与寄存器数据流一致**，不证明 GPU 上的采样、精度、Early-Z 行为一致。
后者只能由 RenderAudit 在真机上逐像素比对。

## 3.6 VS 的数值交叉验证：1000 例零差异，并纠正了一处矩阵栈错误

VS 侧此前只做了"58 条指令逐条对应 + 编译通过"，没有语义验证。补上孪生后立刻抓出一个**结构性错误**：

- 旧版 HLSL 把两套矩阵栈抄反了。按 `Grass.p0.0.asm` 的指令流，`[32..35]` 是 **cb3[0..3]（对象→世界）**乘位移后的位置，`[37..40]` 才是 **cb4[17..20]（视图投影）**。
  旧文件写成了 `[32..35]` 用 `_unity_MatrixVP`、`[37..40]` 用 `_ObjectToWorld`，导致裁剪坐标与世界坐标互换。
  这类错误 glslang **查不出来**——它能证明语法与绑定合法，不能证明数学正确。这正是孪生层的价值。
- 同时纠正：`[36]` 的 `o3` 用的是 `cb3[3]`（不是 cb4），且平移项乘的是**原** `v0.w`；`[34]` 的 dest 与源是同一条指令里的 `r0`（HLSL 赋值右侧先求值，天然满足）。
- 修正后重新编译：`Grass_FORWARD_VS.spv` 由 12,728 B 变为 **10,536 B**（cbuffer 行数按 dcl 精确声明，cb2 只留 46 行、cb4 只留 21 行）。

新增 `_tools/vs_twin_grass.py`（照 HLSL 逐句转写的 numpy 孪生）与 `_tools/vs_diff_grass.py`：

- 覆盖：随机顶点位置/法线/uv/顶点色、随机 `_WindTiling/_TimeScale/_WindAmount`、随机 O2W 与法线三行、随机 VP、随机球谐。
- 比对 o0..o5 **全部六个输出**（PS 只比一个颜色，VS 漏输出很容易漏检）。
- 实测 `cases=1000 worst_maxabs=0.000e+00`。
- 边界：LOD 语义两边都不参与（都按 mip0 采样），插值与光栅化不在覆盖范围。

## 3.7 变体覆盖矩阵：p0.0 只覆盖 2/29，"Grass VS 完成"必须限定到变体

`_tools/vs_variant_matrix.py` 把 Grass 的 29 个 VS 变体按"去掉 dcl 后的指令主体"归并：

- **29 个变体 → 19 类不同指令主体**；`p0.0` 与 `p0.1` 同一份 body，因此现有重建只覆盖 **2/29**。
- 各类能力需求（按指令出现判定，非推测）：

| 特征 | 变体数 | 判据 |
|---|---|---|
| 基础（= p0.0 body） | 2 | 无额外指令 |
| 仅寄存器重编号（语义相同） | 2 | 差异只有 `r0↔r1/r2`、`mov o0` 形式 |
| **实例化**（`v8` 实例 ID + `cb5` 每实例 O2W，VP 移到 `cb3[17..20]`） | 12 | `dclinputsgv v8.x`、`iadd/ishl`、`cb5[...]` |
| 额外一盏灯（`cb2[3..5]` 距离、`1/(1+cb2[6]d²)` 衰减） | 8 | `add rX, -r0, cb2[3..5]`、`div` |
| 对象矩阵搬到 `cb2[0..3]` | 5 | `mul rX, v0.yyyy, cb2[1]` |
| 风相位取 `cb0[8]` 而非 `cb0[4]` | 4 | `cb0[8].xxxx` |
| SH 换到 `o5.xyz`、`o4` 置零 | 10 | `mad o5.xyz, cb2[45]...` |

**结论（必须写清楚，否则会误报覆盖度）**：
- 可以声明 1:1 的只有 `p0.0/p0.1` 这一类（40 条指令、cb3/cb4 绑定）。
- 实例化的 12 个变体**当前不可重建**：它们的 `cb5[...]` 是动态索引，反汇编里出现 `extra=1048586,1` / `extra=1050198,1` 这类**尚未解码的扩展操作数**（相对寻址 + 实例步长），`dxbc_disasm` 只把 token 号打出来、没有还原成 `cb5[r1.x + imm]` 形式。按规则标【证据不足，不实现】，下一步必须先升级反汇编器。
- 额外一盏灯（8 个）与 `cb2` 对象矩阵（5 个）语义已能从指令读出来，但命名/绑定仍需证据，暂不写代码。

## 3.8 反汇编器两处真错误已修：相对寻址 + 整数立即数

实例化变体之所以此前标【证据不足】，是因为 `dxbc_disasm` 在两处把 token 解错，不是变体本身不可读：

1. **索引表示 3 = IMMEDIATE32_PLUS_RELATIVE 被当成普通立即数**。旧实现把紧跟的 imm32 当整个索引，
   结果把后面的“相对寄存器操作数 token”挤成了下一条源操作数，整段操作数整体错位。
   证据：`Grass.p0.8` 原先把 `mad r1.yz, cb5[r1.x+2].xxzx, v0.zzzz, r1.yyzy` 解成
   `mad r1.yz, cb5[2].xxzx, r1.x, v0.zzzz ; extra=1050198,1`。
   修正后（按头文件 `D3D10_SB_OPERAND_INDEX_IMMEDIATE32_PLUS_RELATIVE`）：先读 imm32，再递归解相对寄存器，
   输出 `cb5[r1.x+2]`。同时补了 REPRESENTATION=4（imm64+relative）。
2. **整数指令的立即数按 float 打印**。`ishl r1.x, r1.x, (3)` 曾被显示成 `(4.2039e-45)`——
   那是 0x00000003 的 float 位模式（denormal）。加整数指令白名单后按整数打印。

修正后 Grass **50/50 个变体全部解码成功、`raw_fallback=0`**（共 4,509 条指令）。
顺带校对了实例化索引的真实语义：`r1.x = (实例ID + cb4[0].x) << 3`，**每实例步长 8 行**，
矩阵占 +0..+3、法线占 +4..+6，`cb5` 声明 15 行（两实例的下界）；VP 搬到 `cb3[17..20]`（cb3 声明 21 行），
`cb4` 只声明 1 行；输出多一个 `o6.x = 实例ID`。

## 3.9 实例化变体已重建并通过 1000 例交叉验证

`AndroidPort/Assets/Shaders/Reconstructed/Grass_FORWARD_VS_Instanced.hlsl`（对 `Grass.p0.8.asm`）：

- 65 条指令逐条对应；`u_InstRows[15]` 声明为 cb5、`_unity_MatrixVP0..3` 落在 cb3 的 17..20 行。
- 索引 `uint idx = (v.instID + asuint(f_row0.x)) << 3`。
- 编译通过，SPIR-V 11,180 B。
- `_tools/vs_twin_grass_instanced.py` + `_tools/vs_diff_grass_instanced.py`：
  覆盖实例 ID 0/1、cb5 全 15 行随机、cb3 21 行随机、其余输入随机；**比对 o0..o6 七个输出**；
  实测 `cases=1000 worst_maxabs=0.000e+00`。
- 为此给 `dxbcvm` 补了动态缓冲索引（`cb5[r1.x+3]`）与 `iadd/ishl/imul` 整数指令。

【待验证】两处，都必须靠运行时 dump 才能定论，不做脑补：

1. `cb4[0].x` 与实例 ID 走的是**整数位模式**（`iadd/ishl` 对浮点寄存器做整数运算）。代码按 `asuint` 实现；
   若该字段实际以浮点值语义写入（如 1.0f → 位 0x3F800000），索引会整体偏移，必须看一帧真值。
2. `samplel` 的 LOD 仍按 0 实现（与 p0.0 同一处理），extra dword 语义未证。

覆盖度更新（`Inventory/grass_vs_variants.json`）：**3/29**（p0.0/p0.1 基础类 + p0.8 实例化类）。
剩余 26 个变体分属另外 17 类指令主体，尚未重建。

## 3.10 再补两类：雾块变体与 SH 槽位互换，覆盖 9/29

**雾块变体（p0.2/p0.3，2/29）** → `Grass_FORWARD_VS_Fog.hlsl`

与 p0.0 的差别不只在多了 4 条指令，还有一处容易抄错的**寄存器身份变化**：

- `[40]` 的 dest 从 `o0` 变成 `r0`，`[41]` 再 `mov o0, r0`；于是 `[57]` 的雾块读到的 `r0` 是**完整裁剪坐标**。
  如果照 p0.0 写成 `o.svPosition = VP3*r1.w + r0`（r0 只累计前三行），雾坐标会整体错，而编译照样通过。
- 雾公式逐条为：`r0.y *= cb1[5].x` → `r1.x=r0.x*0.5, r1.z=r0.w*0.5, r1.w=r0.y*0.5` → `o5.zw=r0.zw` → `o5.xy = r1.z + (r1.x, r1.w)`。
- `cb1` 因此声明 **6 行**（p0.0 只有 1 行）。

**SH 槽位互换（p0.34–p0.37，4/29）** → `Grass_FORWARD_VS_SHInT5.hlsl`

- 数学与 p0.0 完全一致，只是 `[49]` 把 `o4` 置零、`[56]` 把球谐写进 `o5.xyz`；PS 侧读的 TEXCOORD 槽位相应变化。

**工具侧变化**

- 新增 `_tools/vs_diff_generic.py`：任意 asm + 任意孪生模块，按 dcl 声明自动构造随机 cbuffer 形状，
  比对全部输出。随机源用 `zlib.crc32(basename)` 而非 `hash()`——`hash()` 受 `PYTHONHASHSEED` 影响，结果不可复现。
- `shader_bench.py` 改为**显式绑定表**（HLSL → asm + 孪生 + diff），绑定必须一对一；
  没绑定的记 `not-run`，不拿别的变体顶替。
- 结果：`shaders=5 L1_pass=5 L2_pass=5`（5 份 HLSL 全部编译 + 1000 例零差异）。

覆盖度：**9/29**。已重建的 4 类：基础（2）、雾块（2）、实例化（1）、SH 换槽（4）。
剩余 20 个变体集中在两类硬骨头：

- **额外一盏灯**（p0.4–p0.7，4 个）：`cb2[3..5]` 点位置、`1/(1+cb2[6]d²)` 衰减、`cb2[7..10]` 颜色，8 个变体带此特征（含实例化组合）。
- **对象矩阵搬进 cb2[0..3]**（p0.24–p0.28，5 个）：语义清楚但常量归属与 p0.0 不同，需要单独一份 cbuffer 布局。

## 3.11 再补三类：额外点光、光+雾、实例化+雾（覆盖 14/29）

**额外 4 盏点光（p0.4/p0.5）** → `Grass_FORWARD_VS_ExtraLight.hlsl`（80 条指令）

这一段最容易被"翻译成人话"翻错，因为**它是按分量并行处理的 4 盏灯，不是循环**：

- `cb2[3] / cb2[4] / cb2[5]` = 4 盏灯的 x / y / z，每盏占一个分量；`cb2[6]` = 各自的衰减系数；
  `cb2[7..10].xyz` = 4 盏灯的颜色。
- 衰减 `[61][62]`：`r0 = d² * cb2[6] + 1` 后取倒数 → **1/(1+k·d²)**（不是 1/d²，也不是指数雾）。
- 余弦 `[57][63][64]`：`dot(d, n) * (1/|d|)`，再 `max(...,0)`。
- 结果 `[66..69]` 四盏灯加权求和，`[77]` 与球谐项相加后写 `o4`。

**这两处语义不靠猜，靠指令**：`[53..58]` 的累加顺序是 `dy*n.y` 起手，再 `dx*n.x`、再 `dz*n.z`；
`[54][55][58]` 同时把 `dx²+dy²`、`+dz²` 累出 `d²`。写成循环会改变浮点累加顺序，孪生比对会立刻炸。

**光 + 雾（p0.6/p0.7）** → `Grass_FORWARD_VS_ExtraLightFog.hlsl`（84 条指令）

= p0.4 的额外光源块 + p0.2 的雾块。两处叠加的后果是寄存器身份又变一次：
`[40]` 裁剪坐标留在 `r1`（`[41] mov o0`），于是 `[43..49]` 法线改落 `r2`，额外光源块跟着用 `r2` 作法线。

**实例化 + 雾（p0.10/p0.11）** → `Grass_FORWARD_VS_InstancedFog.hlsl`（69 条指令）

= p0.8 的每实例 `cb5` 矩阵栈 + 雾块。这里抓到本轮**第二个 swizzle 陷阱**：

- `[64] mul r1.xzw, r0.xxwy, (0.5,0,0.5,0.5)` —— `r0.xxwy` 的第三分量是 **`r0.w`**、第四是 `r0.y`，
  写掩码 `.xzw` 按**位号**取源分量，所以 `r1.z = r0.w * 0.5`（不是 `r0.z`）。
- 结果 `o5.x = r1.z + r1.x = clip.w·0.5 + clip.x·0.5`、`o5.y = r1.z + r1.w = clip.w·0.5 + clip.y·0.5`。
  若照 p0.2 的直觉写成 `clip.z` 作基，`o5.x/o5.y` 会整体偏，而两种写法都能编译通过。
- `o5.y` 的 `clip.y` 是 `[63]` 乘过雾密度之后的 `r0.y`，不是原始裁剪 y——孪生第一版就漏了这一步。

**新钉死的两条通用规则（适用于所有 shader）**

1. **`rsq`/`rcp`/`log`/`exp` 是标量指令**（D3D10 规范，只吃 `.x` 再广播到目标全部分量）。
   p0.4 的 `[60] rsq r4.xyzw, r0.xyzw` 上四个分量是 4 盏灯各自的 `d²`，但硬件只取第 0 盏的 `|d|` 广播给 4 盏；
   写 HLSL 时必须 `float inv = 1/sqrt(r0.x)` 再广播，写成逐分量 `1/sqrt(float4)` 就与 PC 不符。
   —— 这是本轮 `vs_diff_generic` 一次 0.499 的差异暴露出来的，第一版孪生按逐分量写，判 FAIL。
   已复查 PS 与其它 VS：其余 5 处 `rsq` 全部是单分量（`.w`/`.x`），不受此规则影响，无需改。

2. **写掩码 `.xzw`/`.yzw` 按位号取源分量**（PS 侧已总结过，这次在 VS 的雾块上再次应验），
   且 `xxwy` 这类 swizzle 的第 3/4 分量来自 `w`/`y`，不来自 `z`/`w`。

**工具侧**

- `vs_variant_matrix.py` 新增 `fog_block` 特征判据（`cb1[5].x` 出现在 `mul` 右侧），
  修掉了此前把 p0.2 误归 base 的漏判。
- 覆盖矩阵：**14/29**，19 类主体中已重建 8 类。

## 3.12 实例化家族补齐：cbuffer 重绑、每实例球谐、额外光组合（覆盖 20/29）

这一轮把 p0.8 之外的实例化变体全部拿下，共 5 个新文件、6 个变体。

**p0.9（cbuffer 重绑）→ `Grass_FORWARD_VS_InstancedRebind.hlsl`（66 条）**

同样的"每实例矩阵栈"，但**三个数组的绑定位置整体挪了位**，逐项对照才是唯一解法：

| 数据 | p0.8 | p0.9 |
|---|---|---|
| O2W + 法线行 | `cb5[...]`（步长 8 行） | `cb4[...]`（步长 8 行） |
| 视图投影 | `cb3[17..20]` | `cb2[17..20]` |
| 实例索引基址 | `cb4[0].x` | `cb3[0].x` |
| 球谐 | 全局 `cb2[42..45]` | **每实例** `cb5[r1.x+3..6]` |

关键细节：`[23] iadd r1.x` 保持**未移位**的实例号，`[24] ishl r1.y` 只把移位结果写进 `y`。
所以矩阵用移位索引、球谐用未移位索引——两实例的球谐行会重叠（`raw=0 → 3..6`、`raw=1 → 4..7`）。
这是原 shader 的真实行为，照抄，不做"修正"。

`[25] imul null, r1.x, r1.x` 是目的寄存器为 `null` 的死代码。VM 之前没有 null 目的支持，
已加 `parse_dest` 返回 `None` + `store()` 跳过落地（源仍求值），否则整条程序直接抛异常。

**p0.11（重绑 + 雾）→ `Grass_FORWARD_VS_InstancedRebindFog.hlsl`（70 条）**

比 p0.9 多 `cb1[6]`、裁剪坐标留 `r0`、`[64..67]` 雾块。本变体法线落在 `r1.yzw`（`y=n.x, z=n.y, w=n.z`），
球谐 swizzle 写成 `r1.zwwy × r1.yzww`，展开后与 p0.0 的 `r1.yzzx × r1.xyzz` **逐项等价**，
只是寄存器分配不同——写 HLSL 时按数学等价照抄即可，孪生会验证。

**p0.12（实例化 + 额外光）→ `Grass_FORWARD_VS_InstancedExtraLight.hlsl`（86 条）**

p0.8 的矩阵栈 + p0.4 的 4 盏灯块。额外光吃 `r0`（`[42]` 用 `cb5[idx+3].xyz × 原 v0.w` 算出的世界坐标），
法线是 `r1`；`[66] rsq` 仍是标量广播。

**p0.13（同前 + 每实例球谐）→ `Grass_FORWARD_VS_InstancedExtraLightPerInstSH.hlsl`（86 条）**

与 p0.12 两处差别：① 球谐来自 `cb6[r1.x+3..6]`（未移位实例号），`cb2` 只声明 **11 行**、根本没有 42..45；
② 多一条 `imul null` 死代码。

**p0.14 / p0.15（再叠雾）→ `..._InstancedExtraLightFog.hlsl` / `..._PerInstSHFog.hlsl`（92 / 93 条）**

裁剪坐标留 `r2`，雾块 `[85..89]` / `[87..91]`：`o5.x = clip.w·0.5 + clip.x·0.5`、`o5.y = clip.w·0.5 + (clip.y·雾密度)·0.5`。
又是 `r2.xxwx` 那个坑：dest.z 取源第 3 分量。

**工具侧的两处修正**

- `vs_diff_generic.py` 的实例基址不再写死 `cb4[0].x`，改为**从汇编里认**：
  扫 `iadd rX.y, v8.x, cbN[M].x` 得到 (N,M) 再置 0。写死会让 p0.9 一族直接 IndexError（cb4 只有 15 行，基址 1 就挪到 17）。
- `dxbcvm.py` 支持 null 目的操作数（见上）。

**覆盖度：20/29。** 剩余 9 个变体属两类**完全不同的程序**，不是现有文件的变体：

1. **对象矩阵搬进 cb2[0..3]**（p0.24–p0.28，5 个，32–37 条指令）。
   注意 p0.24 的 `[48..51]` 已经不是球谐了：`o4 = cb0[4]·r0.x + cb0[5]·r0.y + cb0[6]·r0.z + cb0[7]·r0.w`，
   是"用世界坐标四个分量线性加权 cb0 的四行"。这几行的语义【证据不足】，重建时只能按行号命名、不得编名。
2. **实例化 + 球谐换槽**（p0.38–p0.41，4 个，44–45 条）。

### 3.13 对象矩阵进 cb2 家族（p0.24–p0.28）与 VS 全覆盖

这一族把对象→世界矩阵从 `cb3[0..3]` 挪到 **`cb2[0..3]`**，法线在 `cb2[4..6]`（`cb2` 只声明 7 行），
视图投影仍留在 `cb3[17..20]`。5 个变体分 4 支：

| 变体 | HLSL | 指令 | 区别 |
|---|---|---|---|
| p0.24 / p0.27 | `..._VS_ObjectMatrixInCB2.hlsl` | 58 | 基准支；o4 = `cb0[4..7]` 四行按世界坐标四分量加权 |
| p0.25 | `..._VS_ObjectMatrixInCB2NoO4.hlsl` | 48 | `mov o4.xyzw, 0`；风在 `cb0[4]`、ST 在 `cb0[8]`（cb0 只 9 行） |
| p0.26 | `..._VS_ObjectMatrixInCB2O4W.hlsl` | 59 | 对 p0.24 的 o4 整四分量重算一遍 |
| p0.28 | `..._VS_ObjectMatrixInCB2O1ZW.hlsl` | 58 | o1 装 ST 的加权结果（`cb0[12]`），o4 保留 |

p0.24 与 p0.27 的 DXBC 除注释行外**逐 dword 相同**，用一份 HLSL 覆盖。

**两次首版验证失败的原因（都是行号抄错，编译全绿也查不出）：**

- p0.25 沿用了 p0.24 的 `cb0[8]` 当风参数 → `worst_maxabs=0.499`。实际这一支风在 **`cb0[4]`**。
- p0.28 的 twin 把 UV 常量写成 `cb0[8]` → `o1.y` 偏差 1.3 / 3.898。实际是 **`cb0[12]`**。

修正后两支各 1000 例零差异。

**`cb0[4..7]` 四行的语义仍【证据不足】**。它们只以"世界坐标 x/y/z/w 各乘一行再加和"的形式出现，
没有球谐的 `x²−y²`、也没有 `dp4`，因此**不能**认定为球谐或任何具名参数。重建时按行号 `_UnkRow4.._UnkRow7` 保留 1:1 数值关系，不赋语义名。

### 3.14 VS 覆盖达到 29/29（逐变体实测）

新增 `_tools/verify_all_variants.py`：不再靠矩阵"声称"覆盖，而是**对 29 个 VS 变体逐个**跑 asm ↔ 孪生数值比对（每变体 200 例），
过滤 `program_type=0`（PS）与 `.annotated` 注释副本。结果：

```
[verify] total=29 failed=0 -> Inventory/grass_vs_variant_verify.json
```

`shader_bench.py` 同步扩到 20 份 HLSL：`shaders=20 L1_pass=20 L2_pass=20`；`compile_check.sh` 仍 `shaders OK` / C# 门禁 `OK`。

### 3.15 Fragment 侧盘点：22 个 PS 变体 → 13 类指令主体

按指令文本归并（`program_type=0`，共 22 个文件，其中 `Grass.p0.16.ps.asm` 是 `Grass.p0.16.asm` 的副本）：

| 主体 | 指令数 | 变体 |
|---|---|---|
| A（已重建） | 182 | p0.16/0.17/0.20 |
| B | 201 | p0.18/0.19/0.22 |
| C | 187 | p0.21 |
| D | 206 | p0.23 |
| E | 96 | p0.29 |
| F | 83 | p0.30 |
| G | 105 | p0.31 |
| H | 100 | p0.32 |
| I | 91 | p0.33 |
| J | 66 | p0.42/0.43/0.46 |
| K | 65 | p0.44/0.45/0.48 |
| L | 70 | p0.47 |
| M | 69 | p0.49 |

**PS 覆盖率 1/13。** A 类（`Grass_FORWARD_PS.hlsl`）已过 1000 例零差异；其余 12 类按 GBuffer/深度/阴影等不同 pass 排列，
尚未逐条对齐 —— 这是 shader 侧最后一块缺口。
