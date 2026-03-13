#!/bin/bash
# OpenClaw Gateway 启动脚本

cd ~/.openclaw

# 清除所有代理设置
unset HTTP_PROXY HTTPS_PROXY http_proxy https_proxy all_proxy

# 启动 Gateway
npx openclaw gateway
