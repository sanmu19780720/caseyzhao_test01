# Machines

本文档记录四台机器在 AI 协作开发平台中的角色与职责。

> 安全约定：**不要在本文件写入真实 Tailscale IP、真实内网地址、SSH 私钥或任何设备敏感信息。**
> 真实机器信息（Hostname、Tailscale IP、macOS 用户名等）请放在本地文件，例如 `local/machines.local.md`。
> `local/` 目录已被 `.gitignore` 忽略，不会提交到 GitHub。

## control-air

- 设备：MacBook Air
- 角色：总控节点（控制平面，人类操作者使用）
- SSH 别名：无（Air 是发起端）
- 职责：
  - 需求分析
  - 任务拆解
  - 任务分发
  - PR 审核
  - 合并决策
  - 部署决策

## backend-agent

- 设备：Mac mini
- 角色：后端执行节点
- SSH 别名：`backend-agent`
- Tailscale IP：不在仓库中记录，真实信息放本地 `local/` 目录
- 职责：
  - 后端接口
  - 数据库
  - 业务逻辑
  - 后端测试

## frontend-agent

- 设备：Mac mini
- 角色：前端执行节点
- SSH 别名：`frontend-agent`
- Tailscale IP：不在仓库中记录，真实信息放本地 `local/` 目录
- 职责：
  - 前端页面
  - 前端交互
  - 接口联调
  - 页面截图
  - 前端测试

## qa-agent

- 设备：Mac mini
- 角色：测试与质量验证节点
- SSH 别名：`qa-agent`
- Tailscale IP：不在仓库中记录，真实信息放本地 `local/` 目录
- 职责：
  - 测试数据
  - 接口测试
  - E2E 测试
  - PR 验证
  - dev 融合测试
  - 测试报告

## 本地真实信息存放约定

真实机器信息建议放在本地 `local/machines.local.md`，结构示例（仅示例，不要把真实文件提交到仓库）：

```text
control-air:
  Hostname:
  Tailscale IP:
  macOS User:

backend-agent:
  Hostname:
  Tailscale IP:
  SSH Alias: backend-agent
  macOS User:

frontend-agent:
  Hostname:
  Tailscale IP:
  SSH Alias: frontend-agent
  macOS User:

qa-agent:
  Hostname:
  Tailscale IP:
  SSH Alias: qa-agent
  macOS User:
```

SSH 别名（`backend-agent` / `frontend-agent` / `qa-agent`）需要在 Air 的 `~/.ssh/config` 中配置，指向各 mini 的 Tailscale 地址。
