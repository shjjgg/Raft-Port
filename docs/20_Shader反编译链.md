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
