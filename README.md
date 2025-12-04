# Railway V2Ray 部署模板

这是一个用于在 Railway.app 上一键部署 V2Ray 的模板仓库。

## 🚀 快速开始

### 1. Fork 本仓库

点击右上角的 "Fork" 按钮，将此仓库复制到你的 GitHub 账号下。

### 2. 修改配置

编辑 `config.json` 文件：

1. 生成 UUID
   - 访问 https://www.uuidgenerator.net/
   - 或运行命令：`cat /proc/sys/kernel/random/uuid`
   
2. 替换 `config.json` 中的 UUID
   ```json
   "id": "你的UUID"
   ```

3. （可选）修改 WebSocket 路径
   ```json
   "path": "/v2ray"
   ```

### 3. 部署到 Railway

1. 访问 [Railway.app](https://railway.app/)
2. 使用 GitHub 登录
3. 点击 "New Project"
4. 选择 "Deploy from GitHub repo"
5. 选择你 Fork 的仓库
6. 等待部署完成

### 4. 配置域名

1. 进入 Railway 项目
2. 点击 "Settings" → "Networking"
3. 点击 "Generate Domain"
4. 记录生成的域名（如：xxx.railway.app）

### 5. 连接信息

```
地址: xxx.railway.app
端口: 443
UUID: [你的UUID]
传输协议: WebSocket
路径: /v2ray
TLS: 开启
```

## 📱 客户端配置

### Clash 配置示例

参见 `clash-config-template.yaml` 文件

### V2RayN (Windows)

```
服务器地址：xxx.railway.app
端口：443
用户ID：你的UUID
额外ID：0
加密方式：auto
传输协议：ws
路径：/v2ray
TLS：开启
```

## 📊 监控

在 Railway 控制台可以查看：
- 实时日志
- 资源使用情况
- 每月额度消耗

## ⚠️ 注意事项

1. **免费额度**：每月5美元，约100GB流量
2. **性能**：共享资源，适合个人轻度使用
3. **安全**：定期更换 UUID
4. **合规**：仅供学习研究使用

## 🔧 进阶配置

### 修改端口

编辑 `config.json` 中的端口号（需同时修改 Dockerfile 的 EXPOSE）

### 启用日志

```json
{
  "log": {
    "loglevel": "warning",
    "access": "/tmp/access.log",
    "error": "/tmp/error.log"
  }
}
```

### 添加多个用户

```json
{
  "clients": [
    {"id": "UUID1", "alterId": 0},
    {"id": "UUID2", "alterId": 0}
  ]
}
```

## 📖 相关文档

- [Railway部署V2Ray完整方案](../Railway部署V2Ray完整方案.md)
- [Clash订阅节点自建指南](../Clash订阅节点自建指南.md)

## 🆘 常见问题

**Q: 连接不上？**
- 检查 Railway 服务状态
- 确认 UUID 配置正确
- 查看 Railway 日志

**Q: 速度慢？**
- Railway 免费版共享资源
- 可以升级付费计划
- 或尝试其他时间段

**Q: 如何更新配置？**
- 修改文件后提交到 GitHub
- Railway 会自动重新部署

## 📝 许可

MIT License

## ⚠️ 免责声明

本项目仅供学习和技术研究使用，请遵守当地法律法规。
