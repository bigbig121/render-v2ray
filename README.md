# Render V2Ray 部署模板

✅ **Render.com 是真正无需信用卡的永久免费平台！**

## 🚀 快速开始

### 准备工作

1. **GitHub 账号**
2. **Render 账号**（使用GitHub登录，无需信用卡）

### 部署步骤

#### 1. 修改UUID

编辑 `config.json`，替换UUID：

```json
"id": "你的UUID"
```

**生成UUID：**
```bash
# Windows PowerShell
[guid]::NewGuid()

# Linux/Mac
cat /proc/sys/kernel/random/uuid

# 在线生成
https://www.uuidgenerator.net/
```

#### 2. 推送到GitHub

```bash
# 初始化仓库
git init
git add .
git commit -m "Initial Render V2Ray setup"

# 连接GitHub
git remote add origin https://github.com/你的用户名/render-v2ray.git
git branch -M main
git push -u origin main
```

#### 3. 在Render部署

1. 访问 https://dashboard.render.com/
2. 点击 "New +" → "Web Service"
3. 连接GitHub仓库
4. 配置：
   ```
   Name: v2ray-node
   Region: Singapore (推荐)
   Branch: main
   Instance Type: Free  ← 重要！选择Free
   ```
5. 点击 "Create Web Service"
6. 等待部署完成（2-5分钟）

#### 4. 获取访问地址

部署成功后：
- 地址：`https://你的服务名.onrender.com`
- 端口：443
- UUID：你设置的UUID
- 路径：/v2ray
- TLS：开启

### 📱 Clash 配置

```yaml
proxies:
  - name: "Render-V2Ray"
    type: vmess
    server: 你的服务名.onrender.com
    port: 443
    uuid: 你的UUID
    alterId: 0
    cipher: auto
    tls: true
    network: ws
    ws-opts:
      path: /v2ray
```

## 💰 免费额度

- ✅ 750小时/月运行时间
- ✅ 100GB流量/月
- ✅ 完全免费，无需信用卡
- ✅ 永久有效

## ⚠️ 重要提示

### 选择Free Instance

部署时**必须选择 Instance Type: Free**，否则会产生费用！

### 防止休眠

Render免费版15分钟无活动会休眠，解决方案：

**使用 UptimeRobot（推荐）**
1. 注册 https://uptimerobot.com/
2. 添加监控
3. URL: `https://你的服务名.onrender.com/v2ray`
4. 间隔：5分钟

这样服务会保持活跃，不会休眠。

## 🔧 常用操作

### 查看日志
在Render控制台点击 "Logs"

### 重新部署
```bash
# 修改代码后
git add .
git commit -m "Update"
git push

# Render自动重新部署
```

### 暂停服务
在Render控制台点击 "Suspend"

### 删除服务
在Render控制台点击 "Delete Service"

## 📊 监控流量

在Render Dashboard的Metrics中查看：
- Bandwidth（带宽使用）
- Requests（请求次数）

确保每月不超过100GB流量。

## 🔒 安全建议

1. **定期更换UUID**
2. **使用随机路径**（不用 /v2ray）
3. **监控流量使用**
4. **不要分享配置**

## 📖 完整文档

详见：[Render部署V2Ray完整方案.md](../Render部署V2Ray完整方案.md)

## 🎯 多节点部署

可以在Render部署多个服务：
- v2ray-sg（新加坡）
- v2ray-us（美国）
- v2ray-eu（欧洲）

实现负载均衡和备份。

## ⚠️ 免责声明

本项目仅供学习和技术研究使用，请遵守当地法律法规。
