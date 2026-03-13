#!/bin/bash
# OpenClaw Gateway 启动脚本
# 支持代理/无代理自动切换

cd ~/.openclaw

# 清除可能存在的代理变量
unset HTTP_PROXY HTTPS_PROXY http_proxy https_proxy all_proxy npm_config_proxy

# 检查代理是否可用（SOCKS5）
if curl -s --socks5 127.0.0.1:7897 -o /dev/null -w "%{http_code}" "https://api.jina.ai/v1/models" 2>/dev/null | grep -q "200"; then
    echo "使用 SOCKS5 代理..."
    export all_proxy=socks5://127.0.0.1:7897
else
    echo "代理不可用，使用直连..."
fi

# 启动 Gateway
npx openclaw gateway
