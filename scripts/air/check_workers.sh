#!/bin/bash
# check_workers.sh
# 在 control-air 上执行。
# 通过 SSH 别名检查三台 mini worker 是否可达，并打印基本信息。
#
# 前置条件：
#   - 已配置 Tailscale，三台 mini 在线。
#   - 已在 ~/.ssh/config 中配置以下 SSH 别名，指向各自的 Tailscale 地址：
#       backend-agent
#       frontend-agent
#       qa-agent
#
# 本脚本只读取信息，不做任何破坏性操作。

set -e

WORKERS=("backend-agent" "frontend-agent" "qa-agent")

for worker in "${WORKERS[@]}"; do
  echo "=============================="
  echo "$worker"
  echo "=============================="
  ssh "$worker" "hostname && whoami && date"
  echo
done

echo "All workers checked."
