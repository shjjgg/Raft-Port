# Shader 反编译链（纯 Linux，不碰 wine）

## 结论先行

Linux 侧可以直接跑通 Unity 的 DXBC 反编译，前提是补三处：

1. **换掉 Windows 版 HLSLDecompiler** —— 用 `AndresTraks/HlslDecompiler`（.NET，`dotnet build -c Release` 在 Linux 直接出 dll）。
   本机没有 net8 运行时，用 `DOTNET_ROLL_FORWARD=LatestMajor` 在 dotnet 10 上跑。
2. **Unity 的 DXBC 没有 RDEF chunk**。74/74 个容器只有 `ISGN`+`OSGN`+`SHDR` 三个 chunk —— 资源绑定信息被引擎
   挪进了 Shader 对象自己的 `m_ConstantBuffers`。缺 RDEF 时反编译器在 `ReadShader` 里
   `majorVersion.Value` 直接抛 `Nullable object must have a value`（报错文本完全指向不到真因）。
3. **RDEF 要我们自己合成**（`tools/rdef_synth.py`）：cbuffer 名、字节偏移、维度、槽位全部取自 Unity 元数据，
   不是猜的。合成后按 `DxbcReader` 的字段序逐条对齐，双方互证。

## 已跑通的样本

| 阶段 | 反编译结果 | 行数 | 有 main |
|---|---|---|---|
| `BlockPaint` Vertex | `Evidence/HLSL/BlockPaint_VS_sample.hlsl` | 71 | 是 |
| `BlockPaint` Fragment | `Evidence/HLSL/BlockPaint_PS_sample.hlsl` | 100 | 是 |

输出样式（节选）：

```hlsl
float _XMultiplier;
float _YMultiplier;
cbuffer UnityPerCamera : register(b1) { float _Time : packoffset(c0); };
```

## 两个必须知道的反编译器补丁

- `DxbcReader.ReadShader`：RDEF 缺失时从环境变量取 `DEC_SM_MAJOR/MINOR/TYPE`（类型码：Vertex=`0xFFFE`、Pixel=`0xFFFF`）。
- `RegisterState.GetRegisterName`：`FindConstant` 命中不到时退化为 `_uCB{slot}_{offset}`，否则 `declaration.TypeInfo` 空引用。
  退化命名只是占位，最终按 Unity 的 `m_ConstantBuffers` 偏移回填真名 —— 偏移是硬数据，名字是标签。

## 还没解决的

- 148 个 DXBC 容器里，`ISGN` 全部一致（都是 `POSITION/TANGENT/NORMAL/TEXCOORD×4/COLOR`），说明
  **我抽到的 74 个容器属于同一段 stage 流**，不是"VS+PS 各 74"。要按 `compressedLengths` 的第二层正确切分
  stage 流，否则批量反编译会把 VS 当 PS 解。这是当前批次 82/148 这个数字不可信的原因，暂时只看两个样本。

## 批量结果（修正后）

第一次批量得到的「82/148」不成立，原因是阶段判定写错：我按指令形态猜 VS/PS，结果 148 个容器全判成 Fragment。
判定必须用**输入签名的语义名**：

```
POSITION/TANGENT/NORMAL/TEXCOORD…  → Vertex（51 个）
SV_Position + TEXCOORD…            → Fragment（23 个）
```

改对之后又暴露第二个卡点：PS 里的 `sample` 指令让反编译器 `CreateTextureLoadOutputNode` 抛空引用，
因为 RDEF 里只有 cbuffer、没有 sampler/texture 绑定。补上 16 组 `_s{i}` / `_t{i}` 绑定后：

**148/148 全部反编译成功**，产出 `Evidence/HLSL/`（150 个文件，824 KB）。

## 输出里已知的脏东西（下一步要清洗）

- `Texture2D<float> $Globals;` 这类行：cbuffer 名字被同时当成贴图声明，是合成 RDEF 的副作用。
- 贴图名是占位 `_t3` / `_t4`，不是真名 —— Unity 的 `m_TextureParams` 我这边读出来是空的，
  真名要从 Shader 的 `m_PropInfo` + 材质属性表反推，暂不编造。
- `_pad` 垫底变量会出现在 cbuffer 里，汇编成 ShaderLab 前必须删掉（它只是为了让反编译器不崩）。

## 11. ShaderLab 装配在新一轮实测中修掉的四个硬点（2026-11-28）

1. **RDEF 里 cbuffer 的 `ShaderInputType` 写错会把常量表当成贴图**。合成 RDEF 时 `INPUT_CBUF` 曾写成 `2`，而枚举是 `CBuffer=0 / TBuffer=1 / Texture=2 / Sampler=3`。后果不是报错，而是反编译体的采样指令匹配到 `$Globals`，产出 `$Globals.Sample(_s2, t13)` 这种非法的“cbuffer 当贴图”。改回 `0` 后 74/74 重新反编译，采样指令落到 `_t*`。
2. **前导段不能按 `struct` 切**。反编译输出的顺序是 `cbuffer → SamplerState/Texture2D → struct → main`，按 `struct ` 切会把贴图/采样器声明整段丢掉。正确做法是按 `<返回类型> main(` 定位，前导段取该位置之前。
3. **PS 前导段需要合并但不能重复**。PS 独有的 `SamplerState _s*`/`Texture2D`/`struct PS_IN` 必须补进 ShaderLab，但 PS 的 cbuffer 块与 VS 同名，一律剔除；判定“已在 VS 出现”用词边界匹配，避免 `_t1` 与 `_t12` 互相误判。
4. **垫底 pad 数组必须从 cbuffer 里摘出来**。元数据给的 pad 长度（如 `float4 _pad_cb2[11]`)是真实 cbuffer 大小，但反编译体按 dword 偏移索引会取到 `[46]`，直接越界报错。处理是把 `_pad(_cbN)?[n] : packoffset(...)` 全部删除，在全局统一声明 `float4 <pad>[64]`。

另外 SRV 返回类型在 Unity 元数据里不存在，合成 RDEF 时只能填 `float`，于是出现 `_t0.Sample(...).xyw` 这种对标量取 swizzle 的非法写法；装配时把 `Texture2D<float>` 复位为 `Texture2D`（4 分量），这是按使用处反推的最小修正，不是猜类型。

结果：`BlockPaint`（35 props）与 `Vegetation`（16 props）各一对 VS/PS，**四份 stage 全部通过 `glslangValidator -D -V`**（`Evidence/PortCheck/*.hlsl`）。这只证明语法/接口合法，不证明 Unity 语义正确；`ShaderUtil.GetShaderMessages` 在 batchmode 下仍返回 `programs:0`，真编译验证要等出包（GLES3）阶段。
