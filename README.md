# Raft-Port · Raft → Android（Unity 2021.3.45f2 · GameCI）

PC 版 Raft（Unity **2021.3.45f2**，Mono x64，Steam appid 648800）→ Android 移植。
**推翻旧工程重建**：资产与代码分离，CI 只编代码，美术走离线 AssetBundle（有损编码），GameCI 构建。

## 目标规格

| 项 | 值 |
|---|---|
| Unity | 2021.3.45f2（官方版，同资源版本） |
| 脚本后端 | IL2CPP |
| 架构 | ARM64 only |
| 图形 API | Vulkan only |
| SDK | minSdk 26 / targetSdk 33 |
| 包名 | `com.redbeet.raft.port` |
| 构建 | GitHub Actions + `game-ci/unity-builder@v4` |
| 资产编码 | 纹理 ASTC（有损）、音频 Vorbis（有损）、Mesh 量化 |

## 流水线

- `.github/workflows/android-apk.yml` — push `main` 或手动触发，构建 APK（`build/Android/Raft.apk`）+ `Evidence/build_report.json`
- 资产 bundle workflow 在 P3 阶段加入（手动触发，只随资产变更跑）

### 需要的 Secrets（Settings → Secrets → Actions）

`UNITY_LICENSE`（个人版 .ulf 内容）、`UNITY_EMAIL`、`UNITY_PASSWORD`

### 构建入口

`Assets/Editor/RaftBuilder.cs` → `RaftPort.EditorTools.RaftBuilder.Build`
- 自动配置 PlayerSettings（IL2CPP / ARM64 / Vulkan-only / minSdk 26 / targetSdk 33）
- 自动生成 `Assets/Scenes/Boot.unity`（挂 `RaftBoot`）
- 失败写 `Evidence/build_error.txt` 并 `EditorApplication.Exit(1)`

## 目录

```
Assets/
  Editor/RaftBuilder.cs          构建入口
  Scripts/PortRuntime/           PortLog（日志落盘）、RaftBoot（启动打点）
  Scenes/Boot.unity              构建时自动生成（不入库）
ProjectSettings/                 Unity 2021.3.45f2
Packages/manifest.json
.github/workflows/android-apk.yml
docs/PORT_PLAN.md                完整移植方案 v2
```

## 当前阶段

P0 资源核验 ✅ → **P1 空壳流水线**（等 Secrets 后首轮构建）→ P2 脚本合入 → P3 资产 bundle → P4 level1 → P5 全量

完整方案见 [docs/PORT_PLAN.md](docs/PORT_PLAN.md)。
