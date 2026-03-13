#!/bin/bash
# OpenClaw Gateway 启动脚本

cd ~/.openclaw

# 清除代理（如果需要访问外网 API，可以手动设置）
unset HTTP_PROXY HTTPS_PROXY http_proxy https_proxy

# 启动 Gateway
npx openclaw gateway
