#!/bin/bash
# OpenClaw Gateway 启动脚本

cd ~/.openclaw

# 代理设置（使用 SOCKS5 代理）
export all_proxy=socks5://127.0.0.1:7897

# 启动 Gateway
npx openclaw gateway
