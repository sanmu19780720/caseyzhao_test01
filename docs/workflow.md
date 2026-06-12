# Workflow

## 完整工作流

```text
需求进入 control-air
  ↓
control-air 生成需求说明
  ↓
control-air 定义接口契约和数据契约
  ↓
control-air 拆分任务
  ↓
GitHub Issue 记录任务
  ↓
Agent 创建任务分支
  ↓
Agent 本地开发
  ↓
Agent 运行本地单元测试
  ↓
Agent 提交 PR 到 dev
  ↓
qa-agent 拉取 PR 分支做 PR 验证
  ↓
control-air 审核 PR
  ↓
合并到 dev
  ↓
qa-agent 对 dev 做融合测试
  ↓
dev 融合测试通过
  ↓
control-air 决定是否合并 main
```

## 三道测试门槛

1. **本地单元测试**是 Agent 提交 PR 前的门槛。
2. **PR 验证测试**是合并 dev 前的门槛。
3. **dev 融合测试**是合并 main 前的门槛。

（四级测试的详细定义见 `docs/testing.md`。）

## 工作原则

1. 没有本地测试结果，不允许提交 PR。
2. 没有 qa-agent PR 验证，不允许合并 dev。
3. 没有 dev 融合测试，不允许合并 main。
4. Agent 不允许直接推送 main / dev。
5. Agent 只能推送自己的任务分支并提交 PR。
6. 所有任务必须有任务编号，并记录在 GitHub Issue 或任务卡中。
7. 所有 Agent 必须从 dev 创建任务分支。
8. 所有 PR 必须关联任务编号并包含测试结果。
9. control-air 拥有最终合并权。

## 任务编号规则

- `REQ-xxx`：需求任务
- `CONTRACT-xxx`：接口契约或数据契约任务
- `BE-xxx`：后端任务
- `FE-xxx`：前端任务
- `QA-xxx`：测试任务
- `OPS-xxx`：运维或环境任务
- `DOC-xxx`：文档任务
- `CHORE-xxx`：平台配置任务

## 标准开发流程

### 1. 需求整理

control-air 负责理解需求，并整理为需求说明（REQ-xxx）。

### 2. 契约定义

如果任务涉及业务系统开发，control-air 必须先定义（CONTRACT-xxx）：

- 数据模型契约
- API 接口契约
- 业务规则契约

契约未确认前，不允许 backend-agent、frontend-agent、qa-agent 开始业务实现。

### 3. 任务拆分

control-air 将需求拆分为后端任务、前端任务、测试任务、契约任务、文档任务等，并在 GitHub Issue 中登记。

### 4. Agent 执行

Agent 根据任务卡从 dev 创建任务分支并执行：本地开发 → 本地单元测试（L1）。本地测试未通过不允许提交 PR。

### 5. PR 提交

Agent 完成任务并通过本地测试后，向 dev 提交 PR。PR 必须包含任务编号、执行 Agent、修改内容、修改范围、本地测试结果、QA 验证结果（待填）、风险点、是否建议合并、需要 control-air 确认的问题。

### 6. PR 验证（L2）

qa-agent 拉取 PR 分支进行验证，输出测试报告，并给出是否建议合并。PR 验证未通过不允许合并 dev。

### 7. Air 审核

control-air 审核：是否符合任务目标、是否符合 Agent 身份边界、是否符合接口契约、是否通过测试、是否存在风险。

### 8. 合并到 dev 与融合测试（L3）

通过审核后，control-air 合并到 dev。合并后 qa-agent 对 dev 做融合测试，验证多个模块协作是否正常。dev 融合测试未通过不允许合并 main。

### 9. 合并到 main（L4 回归）

dev 融合测试通过后，结合 main 回归测试结果，由 control-air 决定是否合并到 main。main 始终保持稳定、可演示、可部署。
