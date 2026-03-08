# OpenClaw 配置备份

## Git 仓库
- **地址**: https://github.com/yansh1314/OpenClawConfig
- **推送时间**: 2026-03-08

## 恢复方法
```bash
# 克隆配置到 OpenClaw 目录
git clone https://github.com/yansh1314/OpenClawConfig.git ~/.openclaw
```

## 当前配置
- 模型: MiniMax-M2.1
- Telegram: 已配置
- 代理: HTTP_PROXY=http://127.0.0.1:7897

## 启动命令
```bash
cd ~/.openclaw && HTTP_PROXY=http://127.0.0.1:7897 HTTPS_PROXY=http://127.0.0.1:7897 npx openclaw gateway
```
