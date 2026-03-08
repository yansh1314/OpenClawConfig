# OpenClaw 配置备份

## Git 仓库
- **地址**: https://github.com/yansh1314/OpenClawConfig

## 恢复方法
```bash
git clone https://github.com/yansh1314/OpenClawConfig.git ~/.openclaw
```

## VPN 打开后大模型无法连接的解决方法

**问题**：开VPN后，Telegram 和大模型都无法访问

**解决**：
1. Telegram 配置中添加 proxy：
```json
"channels": {
  "telegram": {
    "proxy": "http://127.0.0.1:7897"
  }
}
```

2. 启动 Gateway 时设置环境变量：
```bash
cd ~/.openclaw
HTTP_PROXY=http://127.0.0.1:7897 HTTPS_PROXY=http://127.0.0.1:7897 npx openclaw gateway
```

## 当前配置
- 模型: MiniMax-M2.1
- Telegram: 已配置 + proxy
