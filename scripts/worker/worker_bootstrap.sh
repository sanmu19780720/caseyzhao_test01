#!/bin/bash
# worker_bootstrap.sh
# 在每台 mini worker 上执行一次，用于初始化工作目录并检查基础工具。
#
# 本脚本：
#   - 创建 ~/AI-Worker 下的标准目录。
#   - 检查 git 和 ssh 是否存在。
#   - 不安装大型软件。
#   - 不做任何破坏性操作。

set -e

echo "Worker bootstrap started."

mkdir -p "$HOME/AI-Worker/repos"
mkdir -p "$HOME/AI-Worker/tasks"
mkdir -p "$HOME/AI-Worker/reports"
mkdir -p "$HOME/AI-Worker/scripts"
mkdir -p "$HOME/AI-Worker/logs"
mkdir -p "$HOME/AI-Worker/tmp"

echo "Created ~/AI-Worker directories."

echo "Checking tools..."

if command -v git >/dev/null 2>&1; then
  git --version
else
  echo "git not found"
fi

if command -v ssh >/dev/null 2>&1; then
  ssh -V
else
  echo "ssh not found"
fi

echo "Worker bootstrap finished."
