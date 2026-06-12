#!/bin/bash
# pull_all_workers.sh
# 在 control-air 上执行。
# 让三台 mini worker 在各自的本地仓库中拉取最新的 dev 分支。
#
# 前置条件：
#   - 已在 ~/.ssh/config 中配置 SSH 别名：backend-agent / frontend-agent / qa-agent
#   - 每台 worker 已将仓库克隆到 REPO_DIR 指定的路径。
#
# 本脚本只做 git checkout dev + git pull，不做任何破坏性操作。

set -e

WORKERS=("backend-agent" "frontend-agent" "qa-agent")
REPO_DIR="$HOME/AI-Worker/repos/caseyzhao_test01"

for worker in "${WORKERS[@]}"; do
  echo "=============================="
  echo "Pulling latest dev on $worker"
  echo "=============================="
  ssh "$worker" "cd $REPO_DIR && git checkout dev && git pull origin dev"
  echo
done

echo "All workers updated."
