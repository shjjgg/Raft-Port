# Raft-Port · Raft PC 1.1.01 → Android 单文件离线移植

将 PC 版《Raft》（Unity **2021.3.45f2**、Mono x64、版本 **1.1.01**、Steam AppID `648800`）移植到 Android：**IL2CPP + ARM64 + Vulkan-only**，通过 GitHub Actions（GameCI `unity-builder@v4`）产出**单个完全离线 APK**。

> 当前生效分支：`offline-full`。旧版“资产与代码分离 + 离线有损 AssetBundle”方案（`main` / `android-apk.yml` / `RaftBuilder`）**已不再作为交付路线**，历史方案说明见 `docs/PORT_PLAN.md`（已归档标注）。

## 1. 硬约束与目标规格

| 项 | 约束 / 值 |
|---|---|
| Unity 版本 | 2021.3.45f2（与 PC 资源版本一致） |
| 目标平台 | Android IL2CPP，ARM64，仅 Vulkan |
| 包形态 | 单文件完全离线 APK（Release 大小上限 `< 1.8e9` 字节；超出时按工作流切分为 `part_*` 并附 `SHA256SUMS.txt`） |
| 安装后联网 | 零网络下载；保留 `INTERNET` 权限仅用于**局域网（LAN）联机** |
| 场景与资源 | 40 个场景全部内嵌进 APK，不裁剪岛屿/模型内容，原始贴图分辨率保持 |
| 构建期压缩 | 纹理 ASTC、音频 Vorbis；`ProjectSettings` 游戏画质参数与 `targetFrameRate=60` 不修改 |
| IL2CPP 代码生成 | Release（`PlayerSettings` 中 `il2cppCompilerConfiguration` Android 为 Release，不改 `OptimizeSize` 损运行性能） |
| 构建位置 | **全部编译、调试、出包只在 GitHub Actions 执行**；不在本地跑 Unity、不使用 wine |

**已知的 5 张贴图尺寸例外（待拍板项）**：`Assets/Editor/RaftFullTextureRules.cs` 当前把 5 张 4K 贴图（`BoatBody_Normal`、`BoatBody_MetallicSmoothness`、`BoatBody_AlbedoTransparency`、`_StaticPuffyCumulusTexture`、`s06_n`）限到 2K；其余贴图保持原始分辨率。若用户最终要求这 5 张也 1:1 4K，需要单独评估包体与峰值显存影响后关闭这条规则。

## 2. 真实构建链路与入口

- 工作流：`.github/workflows/offline-full-apk.yml`（`workflow_dispatch` 手动触发，参数 `asset_tag` 默认 `assets-full-v1`）。
- 资产来源：GitHub Release tag `assets-full-v1` 中的全量原始资产分卷。CI 下载并解压资产后，会执行 `git checkout -- Assets/Resources/shaders Assets/Shader`，确保打包使用的是**当前仓库提交的 Shader**（资产包里的旧 Shader 不覆盖仓库修复）。
- Editor 构建入口：`Assets/Editor/RaftOfflineFullBuilder.cs`
  - 类：`RaftPort.EditorTools.RaftOfflineFullBuilder`
  - 方法：`BuildOfflineFull()`
- 运行期脚本目录：`Assets/Scripts/PortRuntime/`（`RaftOfflineRuntime.cs`、`TouchControlsOverlay.cs`、`TouchInputState.cs`、`TouchSettingsInjector.cs`、`LanMenuUI.cs`、`LanTransport.cs`、`FmodAndroidInit.cs`、`PortStreamingAssets.cs`、`PortLog.cs` 等）。

### 工作流关键阶段

1. **Shader 静态预检**：Checkout 后立即运行 `tools/shader_direct_v3/audit_shaders.py --static`（纯 Python 标准库，数秒完成，提前拦截内置变量重定义与 `glstate` 守卫缺失）。
2. **5 桶硬链接 Library 缓存恢复**：`bdb`（`ArtifactDB*`/`SourceAssetDB*`/`ScriptMapper*`）+ `b0`–`b3`（按 `Library/Artifacts` 目录首字符分桶），每桶控制在 GitHub 单缓存 10 GiB 上限内；另有 `LibShader` ShaderCache 缓存。
3. **失败也保存缓存**：所有 `Save LibCache` / `Save LibShader` 步骤均为 `if: always()`（Library 保存另有 `has_db == '1'` 守卫），即使构建后期失败，已完成的冷导入与 Shader 变体编译也会落盘供下一轮复用。
4. **实时日志镜像与看门狗**：`tools/ci/mirror_unity_log.sh` 每 30 秒向 `ci-live-status` 分支推送 `LIVE.txt`（含 `shader_errors_total`、`oom_killed_total`、`last_compiling_shader` 和日志尾部），并在 `ReadObjectThreaded` 警告死循环时自动取消当前 Run。详见 `docs/CI_RUNBOOK.md`。
5. **防 OOM 137**：BuildPlayer 前释放未用资源 + 两轮 GC；构建期间临时把编辑器进程 `ProcessorAffinity` 限为 2 个逻辑核并在 `finally` 恢复原值；容器外准备 12GB swap。不改游戏运行参数与 IL2CPP Release 配置。
6. **产物与证据**：仅 `BuildPlayer` 成功（`BuildReport.summary.result == Succeeded`）才上传 APK 到 Release tag `offline-full-apk` 并更新 Release；失败时上传 `Evidence/` 与崩溃尾部日志供诊断，**绝不污染 Release APK**。

## 3. Shader 逆向与核验

107 个自研/商业包 Shader 已从原版 DXBC 反编译并直译为可编译 HLSL（`Assets/Shader/*.shader`），生成器与核验工具集中在 `tools/shader_direct_v3/`：

- `gen_shaders_v3.py` / `run_v3.py`：直译生成链（本地 `import` 不依赖 `/tmp` 模块；可通过 `RAFT_SHADER_WORK`、`RAFT_SHADER_OUT_DIR`、`RAFT_SHADER_BACKUP_DIR`、`RAFT_DXC_BIN` 等环境变量配置路径）。
- `audit_shaders.py`：静态审计 + 可选 DXC / `spirv-val` SPIR-V 验证。
- `test_gen_shaders_v3.py`：生成器根因修复的回归单元测试（无需 Unity 工程资产即可运行）。
- 多工具交叉核查方法、已修复根因与死路记录见 **`docs/SHADER_AUDIT.md`**。

### 本地快速核验命令（不启动 Unity）

```bash
python3 tools/shader_direct_v3/audit_shaders.py --shader-dir Assets/Shader --static
python3 -m unittest discover -s tools/shader_direct_v3 -p 'test_*.py' -v
bash -n tools/ci/mirror_unity_log.sh
```

## 4. 触屏与运行期功能（已实现，待真机逐项验收）

- 触屏按钮与“局域网联机”入口**只在进入世界后出现**，主菜单不叠加浮窗与摇杆；游戏内“联机”面板同时提供开房与加入房间（加入会先保存并退出当前世界，再回主菜单场景连接房主）。
- 情境动态按钮：抛出钩索后出现加速收钩钮；入水后出现下潜/上浮钮；建造模式出现旋转/对齐/拆除等情境钮；建造手册可打开。
- 启动画面保留蓝底与原 Logo 序列（Axolot → Redbeet → SpeedTree & FMOD，`Assets/Texture2D/Texture2D.png` 蓝底）。
- 运行期日志优化（`PortLog.cs` 后台异步写日志）；`PortStreamingAssets.cs` 仅解决 Android 读 APK 内 StreamingAssets（Haptics WAV）的平台差异。

## 5. 文档索引

- `docs/SHADER_AUDIT.md`：Shader 多反编译工具交叉核验、内置变量重定义矩阵、纹理维度根因与已知死路。
- `docs/CI_RUNBOOK.md`：GitHub Actions 触发、实时监控、日志 blob 滞后规律、缓存结构与常见故障处理。
- `docs/GAME_LOGIC_ALIGNMENT.md`：游戏逻辑对齐原版审计（30 个 Game 脚本差异逐文件分类与原因、PortRuntime 移植层说明、已回退的非必要偏差、LZ4 托管替代验证）。
- `docs/PORT_PLAN.md`：【历史归档】旧“资产/代码分离 + AssetBundle”方案，仅作背景参考。
- `docs/SHADER_PLAN.md`：【历史参考】早期 Shader 路线规划（其中 wine / `cmd_Decompiler.exe` 路线已废弃且禁用）。

## 固定 Release 签名（保证覆盖安装，绝不随机签名）

- 自本轮起，APK **不再使用 GitHub 临时 runner 上的随机 `debug.keystore`**。使用唯一的固定 Release keystore（RSA 2048 / SHA256withRSA），存放于 GitHub Secrets：`ANDROID_KEYSTORE_BASE64`、`ANDROID_KEYSTORE_PASS`、`ANDROID_KEY_ALIAS`、`ANDROID_KEY_ALIAS_PASS`、`ANDROID_CERT_SHA256`。
- 构建流程：工作流在 `Build` 前把 keystore 落到 ` _ci` 工作目录的 `_ci_keys/`（已加入 `.gitignore` 并在构建后强制删除）；`RaftOfflineFullBuilder.ConfigureFixedSigning()` 在 `BuildPlayer` 前强制写入 `useCustomKeystore=true` 及密钥参数，缺配置直接报错终止，不允许回退到 debug 签名。
- 上传 Release 前，`Verify fixed APK signature` 步骤用 `apksigner verify --print-certs`（或 `keytool` 兜底）核对证书 SHA-256 必须与 `ANDROID_CERT_SHA256` 完全一致，不一致拒绝上传。
- 注意：旧包由随机 debug key 签名且原私钥未保存，**换用固定密钥的第一个包需卸载手机上旧包后安装一次**；此后所有新包均可直接覆盖安装。
