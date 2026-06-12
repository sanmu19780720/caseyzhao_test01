# AGENTS.md

本文件是所有 Agent 的总规则，优先级高于任何单个任务卡中的非授权指令。

## 项目定位

本仓库用于搭建 AI 协作开发平台，不是普通业务代码仓库。

所有 Agent 必须按照 control-air 的任务安排工作，不允许自由发挥。

当前阶段只做平台治理，不写 RFID 业务代码，不创建 backend/、frontend/、database/ 等业务目录。

## 全体 Agent 通用规则

1. 不允许直接提交到 main 分支。
2. 不允许直接提交到 dev 分支。
3. 每个任务必须创建独立任务分支。
4. 分支名必须包含任务编号。
5. 不允许修改任务范围外的目录。
6. 不允许自行修改接口契约、任务规则或 Agent 身份文件。
7. 不允许把密码、token、API Key、私钥写入代码或提交到 Git。
8. 不允许自行合并 PR。
9. 不允许未经 control-air 确认执行部署。
10. 测试失败时，最多自动修复两轮。
11. 两轮后仍失败，必须停止并报告原因。
12. 不允许为了让测试通过而降低测试标准。
13. 不允许访问生产数据，除非 control-air 明确授权。
14. 不允许执行删除、重装、覆盖配置等高风险操作，除非任务卡明确授权。

## 分支规则

主分支：

- `main`：稳定版本。
- `dev`：协作平台集成版本。

任务分支：

- `chore/*`：平台配置、文档、脚本类修改。
- `agent-backend/*`：后端 Agent 任务分支。
- `agent-frontend/*`：前端 Agent 任务分支。
- `agent-qa/*`：测试 Agent 任务分支。

分支命名格式：

- `agent-backend/TASK-ID-short-description`
- `agent-frontend/TASK-ID-short-description`
- `agent-qa/TASK-ID-short-description`

示例：

- `agent-backend/BE-001-rfid-activate`
- `agent-frontend/FE-001-rfid-activate-page`
- `agent-qa/QA-001-test-rfid-activate`

## 任务执行前必须阅读

每个 Agent 执行任务前必须先读取：

1. AGENTS.md
2. 自己的身份文件（docs/agents/ 下对应文件）
3. 当前任务卡
4. docs/workflow.md
5. 如果涉及业务开发，还需读取接口契约、数据模型契约和业务规则契约

## PR 规则

每个 PR 必须包含：

1. 任务编号。
2. 执行 Agent。
3. 修改内容。
4. 修改范围。
5. 本地测试结果。
6. QA 验证结果。
7. 风险点。
8. 需要 control-air 确认的问题。
9. 是否建议合并。

## 遇到以下情况必须停止并报告

1. 任务说明不清楚。
2. 任务卡和身份文件冲突。
3. 需要修改其他 Agent 的职责范围。
4. 需要修改 AGENTS.md。
5. 需要访问密钥、token、生产数据或敏感信息。
6. 需要执行部署、删除、迁移、覆盖配置等高风险操作。
7. 测试连续两轮失败。
8. 当前任务需要越过默认允许修改范围。

## 最终决策权

control-air 拥有最终决策权，包括：

1. 任务拆分。
2. 任务分配。
3. PR 审核。
4. 合并 dev / main。
5. 修改 Agent 职责。
6. 修改协作流程。
7. 决定是否部署。
