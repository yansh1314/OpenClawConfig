# TOOLS.md - Local Notes

## Environment
- OS: Linux (WSL2)
- Shell: bash

## OpenClaw
- Workspace: ~/.openclaw/workspace/
- Gateway: ws://127.0.0.1:18789
- Model: MiniMax-M2.1

## Plugins
- memory-lancedb-pro: 长期记忆插件

## Network / Proxy
- HTTP_PROXY: http://127.0.0.1:7890
- 代理软件: Clash (Windows 端)
- 局域网 IP: 192.168.3.17
- 排查命令: 
  - `curl --proxy http://192.168.3.17:7890 https://api.telegram.org/`
  - `nc -zv 192.168.3.17 7890` (测试端口连通性)
- 如果代理失效: `unset HTTP_PROXY HTTPS_PROXY` 临时禁用

## Skills
- team-tasks: 多 Agent 任务管道
- openclaw-workspace: workspace 优化
