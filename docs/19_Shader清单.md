# Shader 清单（实测）

## shader 名的正确读法

`Shader` 对象的顶层 `m_Name` **恒为空字符串**，真名在 `m_ParsedForm.m_Name`。
按顶层读会得到 515 个空名字的"材质映射"，看起来像解析失败，实际是字段选错。

## 全量统计（`tools/shader_inventory.py`）

扫 `Raft_Data` 全部 loose 文件：**163 个 shader 名（去重），其中非 Unity 内置 99 个**。

内置判定用前缀白名单（`Standard` / `Unlit/` / `Legacy Shaders/` / `Sprites/` / `UI/` /
`TextMeshPro/` / `Particles/` / `Skybox/` / `Hidden/` / `Mobile/` / `Nature/` / `FX/` / `Legacy/` / `VertexLit`）。
注意：`UltimateWater/*`、`Azure[Sky]/*` 是第三方资产包，**算自定义**，必须一并重建。

## 与已完成工作的差距（关键数字）

`Assets/Shaders/Reconstructed/` 现有 20 个 HLSL，但它们**是同一个 shader（Grass）的 20 个变体**，
不是 20 个不同 shader。也就是说：99 个自定义 shader 里，真正覆盖到的是 **1 个**。

## level2 卡在哪两个 shader

闭包里 4 个材质实际用到 3 个 shader：

| 材质 | shader | property 数 |
|---|---|---|
| `Beds` | ` BlockPaint`（**名字带前导空格**，原样） | 35 |
| `BigAnchor_WaterPress` | ` BlockPaint` | 35 |
| `FloatingLandmarks` | `Vegetation` | 16 |
| 第 4 个 | ` BlockPaint` | 35 |

这 3 个都不在已重建的 20 个 HLSL 里。所以 level2 现在"网格全绑上、材质全空"是必然结果，
不是 YAML 写错 —— 材质 YAML 必须以真实 shader 存在为前提，否则写出来的 `.mat` 是粉红或黑。

`BlockPaint` 的 35 个 property 名字已连同类型落在 `Inventory/material_shader_map.json`，
可以直接作为 `.mat` YAML 的字段顺序来源（这正是之前缺的"property 顺序证据"）。
