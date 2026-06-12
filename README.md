# AI Collaboration Platform (caseyzhao_test01)

本仓库是 **AI 协作平台控制仓库**，不是 RFID 业务系统代码仓库。

它用于搭建一套由 **一台 MacBook Air + 三台 Mac mini** 组成的 AI 协作开发平台，并以 GitHub 作为协作中心，保存平台规则、Agent 身份、任务模板、Issue/PR 模板、分支约定、测试策略和协作记录。

当前阶段只搭建 AI 协作平台的规则与治理结构，**不写 RFID 业务代码，也不创建 backend/、frontend/、database/ 等业务目录**。

## 平台组成

- **control-air**：MacBook Air，总控节点（人类操作者使用）。
- **backend-agent**：Mac mini，后端执行节点。
- **frontend-agent**：Mac mini，前端执行节点。
- **qa-agent**：Mac mini，测试与质量验证节点。

control-air 是总控节点，拥有最终决策权。backend-agent / frontend-agent / qa-agent 是执行节点，不能直接合并代码、不能直接提交 main/dev、不能自行修改身份文件和全局规则。

## 协作中心

GitHub 用于管理：

- 协作规则（AGENTS.md）
- Agent 身份文件（docs/agents/）
- 任务模板（tasks/templates/）
- Issue 模板与 PR 模板（.github/）
- 分支
- PR
- 测试结果与协作记录

远程连接方式：**Tailscale + SSH**，由 Air 远程控制三台 mini。

## 当前阶段目标

先跑通这条协作闭环：

```text
需求 → 任务 → 分支 → PR → QA 验证 → Air 审核 → dev → main
```

即：需求进入 control-air，拆分为任务并记录到 GitHub Issue，Agent 在任务分支开发并提交 PR，qa-agent 验证后由 control-air 审核合并到 dev，dev 融合测试通过后再决定是否合并 main。

## 分支约定

- `main`：稳定版本。
- `dev`：协作平台集成版本。
- `chore/*`：平台配置、文档、脚本类修改。
- `agent-backend/*`：后端 Agent 任务分支。
- `agent-frontend/*`：前端 Agent 任务分支。
- `agent-qa/*`：测试 Agent 任务分支。

## 仓库结构

```text
caseyzhao_test01/
  README.md
  AGENTS.md
  .gitignore
  docs/
    overview.md
    machines.md
    workflow.md
    testing.md
    agents/
      control-air.md
      backend-agent.md
      frontend-agent.md
      qa-agent.md
  tasks/
    templates/
      backend-task.md
      frontend-task.md
      qa-task.md
      contract-task.md
      test-report.md
  scripts/
    air/
      check_workers.sh
      pull_all_workers.sh
    worker/
      worker_bootstrap.sh
  .github/
    ISSUE_TEMPLATE/
      backend_task.md
      frontend_task.md
      qa_task.md
      contract_task.md
    pull_request_template.md
```

## 核心原则

Air 管决策，mini 管执行，GitHub 管协作记录。

## 安全提示

不要把真实 Tailscale IP、SSH 私钥、GitHub Token、OpenAI/Claude API Key、生产数据或任何敏感信息提交到本仓库。真实机器信息和密钥请放在本地 `local/` 目录（已被 `.gitignore` 忽略）。
