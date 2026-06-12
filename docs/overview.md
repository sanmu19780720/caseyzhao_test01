# 平台总览（Overview）

## 1. 为什么要搭建这个平台

我们希望用现有的硬件（一台 MacBook Air 和三台 Mac mini）组成一个可控、可追踪、可审核的 AI 协作开发平台。

目标不是让 AI 全自动写完所有代码，而是建立一套**半自动、可控、可追踪、可回滚、可审核**的协作流程：人类在 Air 上做决策，三台 mini 上的 AI Agent 负责执行，GitHub 记录全部协作过程。

## 2. 四台机器的整体分工

| 节点 | 设备 | 角色 | 主要职责 |
| --- | --- | --- | --- |
| control-air | MacBook Air | 总控（控制平面） | 需求分析、任务拆解、契约制定、任务分发、PR 审核、合并与部署决策 |
| backend-agent | Mac mini | 后端执行节点 | 后端接口、数据库、业务逻辑、后端测试 |
| frontend-agent | Mac mini | 前端执行节点 | 前端页面、交互、接口联调、截图、前端测试 |
| qa-agent | Mac mini | 测试与质量验证节点 | 测试数据、接口测试、E2E、PR 验证、dev 融合测试、测试报告 |

## 3. control-air 是控制平面

control-air 是整个平台的控制平面，由人类操作者使用。它负责所有决策类工作：需求理解、任务拆解、接口/数据契约定义、任务分发、PR 审核、测试报告审核、合并决策和部署决策。

## 4. 三台 mini 是执行节点

三台 Mac mini 是执行平面，分别承担后端、前端、测试三类执行任务。它们只能在自己的任务分支上工作，按任务卡和契约执行，不能越权决策、不能直接合并代码。

## 5. GitHub 是任务、规则、PR 和协作记录中心

GitHub 用于集中管理：

- 协作规则（AGENTS.md）
- Agent 身份文件
- 任务模板与 Issue
- 分支与 PR
- 测试结果与协作记录

所有任务、决策和代码变更都通过 GitHub 留痕，保证可追踪、可审核。

## 6. Tailscale 是安全网络连接层

Air 与三台 mini 之间通过 Tailscale 组成安全的私有网络，避免直接暴露在公网。真实 Tailscale IP 不写入仓库，只放在本地 `local/` 目录。

## 7. SSH 是远程执行通道

Air 通过 SSH（基于 Tailscale 网络，使用 SSH 别名）远程在三台 mini 上执行命令，例如检查节点状态、拉取最新 dev 代码等。

## 8. 当前目标

当前阶段的目标不是全自动开发，而是先建立并跑通一套**半自动、可控、可追踪、可回滚、可审核**的 AI 协作流程：

```text
control-air
  ↓ 需求分析 / 任务拆解 / 契约定义
GitHub Issues / Projects
  ↓ 任务分发
backend-agent / frontend-agent / qa-agent
  ↓ 任务分支开发 + PR
qa-agent PR 验证
  ↓
control-air 审核
  ↓
dev（合并后 qa-agent 做融合测试）
  ↓
main（稳定、可演示、可部署）
```

## 平台原则

1. Air 管决策，mini 管执行。
2. GitHub 管协作记录。
3. Tailscale 管安全连接。
4. SSH 管远程执行。
5. PR 管代码进入。
6. qa-agent 管质量验证。
7. control-air 管最终合并。
