# MEMORY.md

## 用户偏好
- 开发框架：Drupal 10

## 约定
- 用户说「记住」的内容 → 自动保存到 memory-lancedb-pro 插件数据库

## 2026-03-10

### Gateway Token 问题修复

**问题**：今天启动 Gateway 后，Control UI 需要 token 才能访问，报错 `unauthorized: gateway token missing`

**原因**：`~/.openclaw/openclaw.json` 中 gateway 配置了 `auth.mode: "token"`

**修复**：将 `auth.mode` 从 `"token"` 改为 `"none"`，然后重启 Gateway

```json
"gateway": {
  "auth": {
    "mode": "none"
  }
}
```

**注意**：本地 loopback 绑定本来就很安全，不需要额外认证。
