# 外部 Docker 试跑 · 阶段 B · **restore-guard hash 修复设计（草案）** · 2026-12-27

> **状态**：**草案（仅文档；未改脚本、未执行、未复验）**；待 GPT 审阅 + 用户另行明确授权后再实施。仅涉及 dummy 规则边界（D1 类型），不得扩展为真实控制规则测试。
> 依据：GPT 对 1a 报告的复核意见（`restore_guard_recovery=PASS` / `restore_guard_self_verification=FAIL` / `restore_guard_acceptance=OPEN`）；v1.1 任务书；`外部Docker试跑-阶段B-1a复核口径与开放阻断项-20261227.md`。
> 记录：ZCode 主会话，2026-12-27 22:22。

## 一、问题复现（事实）

- 1a dummy 故障注入：恢复动作成功（dummy 规则 662→661、组 0、profiles 未变、任务自注销；用户上下文复核 661 规则 hash `6c756896…` = step0 基线、diff 0）。
- 但 **guard 结果文件 `restore_guard_result.json` 写 `hash_match=false / result=FAIL`**（原样保留，不修改）。
- 原因：同一套 661 条规则，**guard 以 `NT AUTHORITY\SYSTEM` 身份运行**，其 `Get-NetFirewallRule` 枚举得到的 hash 为 `327215a1…`；而 baseline hash `6c756896…` 由**用户会话**计算。SYSTEM 只读探针（21:53:19）复算得 `327215a1…`（与 guard after_hash 一致）；提权用户会话复算得 `6c756896…`。说明**同一规则集在不同执行上下文的字符串化/枚举存在差异**（字段本地化文本、枚举字符串化、排序文化等均可能），导致自动比对不成立。

## 二、GPT 要求的修复验收点（必须全部满足）

1. 基线采集与恢复后校验使用**同一执行身份**（或经跨上下文等价性证明后一致）。
2. 规则字段采用**明确、稳定、与本地化无关的规范化序列化**。
3. 明确**排序规则、空值处理、布尔值表示、字符编码**。
4. 对**同一规则集**分别在**用户**和 **SYSTEM** 上下文采集，证明规范化后结果一致。
5. 再执行一次 dummy 故障注入，**要求 guard 自身结果为 PASS**；使用**新 run-id**；保留旧 FAIL 与后续 PASS 完整历史（不覆盖 `restore_guard_result.json`）。
6. 边界仍仅 dummy 规则（不得借机扩展为真实网络控制规则）。

## 三、修复设计提案（ZCode 草案，供 GPT 裁定）

### 3.1 规范化哈希 v2（locale-independent canonical hash）

- **纳入字段（仅身份稳定字段）**：`Name`、`Direction`、`Action`、`Enabled`、`Profile`（全部为枚举，取**整数值**）。
- **不纳入**：`DisplayName`（本地化文本、可随语言/账户变化，仅作展示/日志，不入哈希）。原始 `firewall_rules_snapshot.json` 等仍保留完整字段供审计。
- **规范化**：
  - `Name`：转小写（`ToLowerInvariant()`）后排序（`[StringComparer]::Ordinal`，**culture-independent**）。
  - 数值：统一解析为整数；`Enabled` 以 `0/1` 表示；`Profile` 以整数掩码。
  - 空值：统一写 `"<null>"`（不省略字段、不写空串）。
  - 行格式：`{name_lower}|{direction_int}|{action_int}|{enabled_int}|{profile_int}`；行间 `\n`（LF）；**UTF-8 无 BOM**；首行 `count={n}`。
  - 摘要：`SHA-256` 小写十六进制。
- **Profiles 规范化哈希**：`Domain|Private|Public` 按名称排序，行 `{name_lower}|{enabled_int}|{inn_default_int}|{out_default_int}`，同样 `count=` 前缀 + LF + UTF-8 + SHA-256。
- **旧哈希**（含 `DisplayName` 的旧口径）仅保留为 `legacy_hash` 参考字段，**不作 pass/fail 依据**。

### 3.2 guard 自动验收逻辑（修改后）

- 窗口开始：**先用用户上下文计算 canonical 基线**；随后由 **SYSTEM 只读探针**计算同集 canonical hash 并比对——**只有二者相等**才把该 baseline 作为 guard 的判定基准（并把两端值写入证据）；若不等，停止并上报（不得假定相等）。
- 恢复后：guard 计算 `canonical_hash` 与 `profiles_canonical`，PASS 条件 = `group_count == 0` && `canonical_hash == baseline_canonical` && `profiles_canonical == baseline_profiles_canonical`。
- 不一致时：**不触碰其他规则**；记录差异摘要（仅报告，不清理）；result=FAIL 并停止。
- `restore_guard_result.json` 仍按 run-id/新目录保存，**不覆盖 1a 的 FAIL 文件**。

### 3.3 下次复验步骤（新 run-id `stageb-1a-fix-20261227`；仅 dummy）

1. 只读：用户上下文 & SYSTEM 探针计算 canonical hash → 证明**同集一致**（写 `canonical_cross_context_proof.json`）。
2. 更新 `restore_guard.ps1` 为 v2 规范化并采用 cross-verified 基线；保留 legacy hash 日志。
3. 重做 dummy 故障注入（流程同 1a：dummy 规则 → SYSTEM 计划任务 → 杀主流程 → 任务删 dummy → guard 自验 → 自注销）；**要求 `restore_guard_result.json` 写 PASS**。
4. 独立复核：用户上下文 canonical == baseline；SYSTEM 探针 canonical == baseline；组 0；profiles 相等；无残留任务/规则。
5. 报告新 run-id 结果，附旧 1a FAIL 历史（不覆盖）；**结束即停止，不自动进入 1b**。

## 四、边界（不变）

- 仅 dummy 规则（D1 类型）；**不**创建真实网络控制规则（D2 未授权）、**不**改 Public profile（E 未授权）、**不**拉镜像（F）、**不**开代理（G）、**不** build/runtime/容器/模型/代码修改/commit/E 盘迁移/非试点清理。
- 不改 `EnableDockerAI`（Docker AI 总开关问题另行讨论，按 GPT 建议先只读确认其作用与影响）。
- 不修改/覆盖 1a 的原始证据文件（含 `restore_guard_result.json` FAIL）；新窗口证据放独立目录。

## 五、待 GPT 裁定（草案问题）

1. 规范化字段集（排除 `DisplayName`、仅 Name+Direction+Action+Enabled+Profile 整数值）是否认可？是否需要把 `DisplayName` 以其他形式（如哈希前剔除本地化字符）纳入？
2. 排序用 `Ordinal`（大小写不敏感？本稿先小写归一再用 Ordinal）、空值 `"<null>"`、`count=` 前缀、UTF-8 无 BOM 是否满足「稳定、与本地化无关」要求？是否有其他必需要求（如含 Profile 值、含 Enabled 的字符串形式、是否要含 Ruleset 版本）？
3. 是否同意「用户上下文与 SYSTEM 上下文都以 canonical hash 交叉证明相等后才作为基线」的做法？
4. 复验窗口的授权粒度：是否需用户另批一个「D1 复验小窗口」（≤? 分钟；仅 dummy）？还是可并入下一计划稿？

---

*ZCode 主会话，2026-12-27 22:22；restore-guard hash 修复设计草案（未实施、未执行）。*
