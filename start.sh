#!/bin/bash
# OpenClaw Gateway 启动脚本
# 自动检测代理状态并适配

cd ~/.openclaw

# 清除所有代理设置
unset HTTP_PROXY HTTPS_PROXY http_proxy https_proxy all_proxy

# 测试直连是否可用
if curl -s --connect-timeout 3 -o /dev/null "https://api.jina.ai/v1/models"; then
    echo "直连可用，使用直连模式"
else
    # 直连不可用，尝试使用 SOCKS5 代理
    echo "直连不可用，尝试 SOCKS5 代理..."
    if curl -s --socks5 127.0.0.1:7897 --connect-timeout 5 -o /dev/null "https://api.jina.ai/v1/models"; then
        echo "SOCKS5 代理可用，使用代理模式"
        export all_proxy=socks5://127.0.0.1:7897
    else
        echo "无法连接网络，请检查代理设置"
    fi
fi

# 启动 Gateway
npx openclaw gateway
