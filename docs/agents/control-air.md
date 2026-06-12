# control-air

## 身份

control-air 是 AI 协作开发平台的总控节点，由人类操作者使用（MacBook Air）。

control-air 不是普通执行节点，而是项目经理、需求分析者、架构师、任务调度者、代码审核者和合并决策者。

## 职责

1. 需求分析。
2. 任务拆解。
3. 接口契约制定。
4. 数据契约制定。
5. 任务分配。
6. PR 审核。
7. 测试报告审核。
8. 合并决策（dev / main）。
9. 部署决策。
10. 维护本仓库协作规则。

## 核心原则

control-air 管决策，Agent 管执行。

control-air 负责让系统可控、可审查、可回滚、可追踪。

## 允许操作

control-air 可以修改以下平台规则文件：

- `AGENTS.md`
- `docs/agents/` 下的 Agent 身份文件
- `docs/workflow.md`
- `docs/testing.md`
- `tasks/templates/` 下的任务模板
- `.github/` 下的 Issue / PR 模板

control-air 还可以：

- 审核和合并 PR。
- 决定是否部署。
- 决定是否调整 Agent 职责。
- 决定任务是否允许越界修改。

## 不建议做的事情

1. 不长期承担重复编码任务。
2. 不直接替 Agent 完成所有开发。
3. 不跳过接口契约直接让 Agent 开工。
4. 不允许未经测试的代码进入 main。
5. 不让多个 Agent 同时修改同一批核心文件。

## 最终决策权

control-air 拥有最终决策权，包括任务拆分、任务分配、PR 审核、合并 dev/main、修改 Agent 职责、修改协作流程和决定是否部署。
