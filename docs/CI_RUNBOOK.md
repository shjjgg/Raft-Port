# GitHub Actions 构建运维手册（offline-full）

适用分支：`offline-full`，工作流：`.github/workflows/offline-full-apk.yml`。所有 Unity 编译、打包与测试均在此 CI 上执行。

## 1. 触发与并发红线

```bash
gh workflow run offline-full-apk.yml \
  -R shjjgg/Raft-Port --ref offline-full -f asset_tag=assets-full-v1
```

- 向 `offline-full` 分支 **push commit 不会自动触发全量构建**（工作流仅 `workflow_dispatch` 触发），也**不会取消或干扰**正在运行的构建（运行中的任务使用其起跑 commit 中的 YAML 与工作区代码）。
- **严禁同时并发跑两个全量构建**：两个容器都会争抢 10 GiB 缓存写入配额、API 速率与运行资源，还会互相覆盖 `_live` 镜像分支。触发前先用：
  `gh run list -R shjjgg/Raft-Port --workflow offline-full-apk.yml --status in_progress`

## 2. 实时监控的三种途径与已知陷阱

### 2.1 实时镜像 `LIVE.txt`（20–90 秒级新鲜度，首选）

```bash
SHA=$(gh api 'repos/shjjgg/Raft-Port/commits?sha=ci-live-status&per_page=1' --jq '.[0].sha')
gh api "repos/shjjgg/Raft-Port/contents/LIVE.txt?ref=$SHA" -H 'Accept: application/vnd.github.raw'
```

注意必须带上最新 commit SHA 查询（绕过 CDN 缓存）。

新版镜像 `tools/ci/mirror_unity_log.sh` 头部字段：

- `updated_utc` / `runner_host_utc_epoch`：镜像自身更新时间（判断镜像是否卡死）。
- `container_id`：GameCI 容器 ID。
- `ReadObjectThreaded_warnings_total`：资源导入死循环告警计数（连续增长达到阈值会触发看门狗自动取消当前 Run）。
- `library_size`：`Library` 目录大小（冷导入进度直观指标，本轮实测冷导入 1.8G 约 17.5 分钟，进入 Shader 阶段后持续增长到 4.5G+）。
- `shader_errors_total` / `oom_killed_total` / `last_compiling_shader`：
  - `shader_errors_total`：从 Unity 日志文件（`-logFile <path>`）或完整 `docker logs` 流累计统计的 `Shader error` 数（打破旧版只看尾部 60 行、看不到累计错误的盲区）。
  - `oom_killed_total`：正则 `(^|[^A-Za-z])Killed([^A-Za-z]|$)|exit code 137`。**注意词边界**：任务数据资产名 `QD_MamaBearKilled.asset`、`QD_Utopia_LarsKilled.asset` 自带 “Killed” 字符串，简单的 `grep Killed` 会把资产导入日志误报为 OOM！

### 2.2 GitHub 全量 Job 日志（累计错误最权威，但有落盘滞后）

```bash
gh api repos/shjjgg/Raft-Port/actions/jobs/<JOB_ID>/logs > /tmp/job.log
```

已实测踩坑记录：

1. Step 刚启动的前 10–15 分钟常返回 HTTP 404（`BlobNotFound`），此时日志尚未刷到 Azure AppendBlob，改用 `LIVE.txt` 观察。
2. **不要加 `-H 'Accept: application/vnd.github.raw'`** 请求 `/logs`（实测加了反而拿不到正常内容）。
3. 文件体积可达 8–30 MB，下载超时要给到 **150 秒以上**。
4. **Azure 日志 blob 分批刷盘滞后可达 10–15 分钟甚至更久**（曾出现 blob 停在 `17:20:03` 不动，而镜像里 Library 已从 2.2G 涨到 4.5G、Unity 正常在编后段 `Hidden/Internal-*` Shader）。所以“blob 末尾时间戳没动”**不等于 Unity 卡死**；判断活跃度看 `LIVE.txt` 的 `updated_utc`、`library_size` 与尾部新 Shader 名。

### 2.3 常见非故障日志识别

- 尾部偶发 `Destroy may not be called from edit mode! Use DestroyImmediate instead.` 加几十行 `GetStacktrace` / `BuildPipeline.BuildPlayer`：是场景备份还原阶段某脚本在编辑模式调了 `Destroy` 的**警告栈，不是崩溃**。
- Bee `profiler0` / `profiler1` 的 `ExitCode: 4`：Unity 增量构建任务图前端重载的正常现象，不是 C++ 编译错误。
- `Killed` → 真实进程 exit 137 才是 OOM（先用 2.1 的词边界正则排除资产文件名）。

## 3. Library 与 ShaderCache 缓存结构（应对 10 GiB 上限）

历史失败：旧版把 `Library/Artifacts` 打成单个超过 **14 GB** 的缓存（ID `13026591061`），超过 GitHub **10 GiB** 单缓存上限，`actions/cache/save` 报错被 `continue-on-error: true` 吞掉，恢复时永远恢复不到，导致每轮 0 缓存冷导入 3900+ 张贴图（多花 20–30 分钟）。超大缓存 `13026591061` 已删除。

现行方案（5 桶硬链接 `cp -al` 零拷贝分桶）：

| 缓存桶 | 内容 |
|---|---|
| `bdb` | `Library/Artifacts` 外的数据库文件（`ArtifactDB*`、`SourceAssetDB*`、`ScriptMapper*`） |
| `b0` | `Library/Artifacts` 下目录名首字符 `0*`–`3*` |
| `b1` | `4*`–`7*` |
| `b2` | `8*`–`b*` |
| `b3` | 其余（`c*`–`f*`） |
| `LibShader` | `Library/ShaderCache` |

关键规则：

- 所有保存步骤 `if: always()`，带 `has_db == '1'` 守卫（确认 `Library/Artifacts` 非空才保存 Library 桶，防止空目录污染缓存键），并配置 `restore-keys` 前缀回退。
- 尾部 `Prune superseded caches` 同样 `if: always()`，清理同前缀旧缓存保护仓库总配额。
- **首轮无缓存时耗时区间（实测参考）**：冷导入到 1.8G 约 17.5–25 分钟；Shader 变体编译 + IL2CPP + APK 打包通常再需 20–40 分钟（视缓存命中率与变体数而定）。有暖缓存后会显著缩短，但 ETA 必须以当轮实测日志为准，不可套公式虚报。

## 4. IL2CPP OOM（exit 137）防护原理

容器被 GameCI 限制 `--cpus=4 --memory=14915m --shm-size=1025m`（4 核 / 14.6 GiB）。Bee `profiler2` 并发 `clang++` 编译大 C++ Lump 时，若编辑器常驻内存已占 9–10 GB，内核 OOM Killer 会杀掉编译进程（exit 137）。

`RaftOfflineFullBuilder.cs` 在不改游戏配置与 IL2CPP Release 的前提下采取纯构建期手段：

1. BuildPlayer 前 `Resources.UnloadUnusedAssets()` + 两轮 GC；
2. 构建期间把当前 Unity 进程 `ProcessorAffinity` 设为 `0x3`（2 个逻辑核），在 `finally` 块恢复原亲和度（构建结束后游戏内 CPU 调度完全不受影响）；
3. Workflow 层准备 12GB swap、Unity 参数 `-job-worker-count 2`。

## 5. 产物、Evidence 与发布安全

- `Inspect APK contents & manifest permissions`、`Upload APK to Release offline-full-apk`、`Upload Evidence & APK artifact` 均为 **`if: success()`**——失败时不会把坏 APK 上传覆盖 `offline-full-apk` Release。
- 失败时 `Upload failure diagnostics (Evidence + crash tail)`（`if: failure()`）会上传 `Evidence/`（含 `build_report.json`、`editor_log_tail.txt` 等）供直接下载定位。
- 实测更正（Run 53003655711）：非开发版（BuildOptions.None）下 Shader 变体编译报 `Shader error`（如重定义）**不会**让 Unity `BuildPlayer` 返回 Failed，包照样 success 并上传，但失效的 Pass 会在 Android 运行时变成 `with 1 passes`。因此必须在 CI 上传前把 `Shader error` 总数卡到 0 或人工确认相关 Shader 已清干净，不能只看绿勾。
