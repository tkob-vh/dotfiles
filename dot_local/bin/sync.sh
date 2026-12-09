#!/bin/bash

# 定义变量
LOCAL_DIR="${HOME}/ASC25-RNAm5C"
REMOTE_USER="yyx"
REMOTE_HOST="shenwei"
REMOTE_DIR="/home/yyx"

# 执行同步
rsync -avzP \
  --exclude='.git' \
  --exclude='target' \
  "$LOCAL_DIR" \
  "$REMOTE_USER@$REMOTE_HOST:$REMOTE_DIR"

echo "Sync completed!"
