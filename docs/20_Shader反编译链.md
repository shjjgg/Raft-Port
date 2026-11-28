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
