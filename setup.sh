#!/bin/bash

# Railway V2Ray 配置生成脚本

echo "================================"
echo "Railway V2Ray 快速配置工具"
echo "================================"
echo ""

# 检查是否安装了uuidgen
if ! command -v uuidgen &> /dev/null; then
    echo "⚠️  未找到 uuidgen 命令"
    echo "正在使用替代方法生成UUID..."
    UUID=$(cat /proc/sys/kernel/random/uuid 2>/dev/null || python3 -c 'import uuid; print(uuid.uuid4())')
else
    UUID=$(uuidgen)
fi

echo "✅ 生成的UUID: $UUID"
echo ""

# 询问是否要自定义WebSocket路径
read -p "是否自定义WebSocket路径? (y/n, 默认为 /v2ray): " customize_path

if [[ $customize_path == "y" || $customize_path == "Y" ]]; then
    read -p "请输入自定义路径 (如 /api/v2): " ws_path
else
    ws_path="/v2ray"
fi

echo "✅ WebSocket路径: $ws_path"
echo ""

# 生成config.json
cat > config.json <<EOF
{
  "log": {
    "loglevel": "warning"
  },
  "inbounds": [{
    "port": 8080,
    "protocol": "vmess",
    "settings": {
      "clients": [{
        "id": "$UUID",
        "alterId": 0
      }]
    },
    "streamSettings": {
      "network": "ws",
      "wsSettings": {
        "path": "$ws_path"
      }
    }
  }],
  "outbounds": [{
    "protocol": "freedom",
    "settings": {}
  }]
}
EOF

echo "✅ config.json 已生成"
echo ""

# 询问Railway域名
read -p "请输入Railway分配的域名 (如 xxx.railway.app): " railway_domain

if [ -n "$railway_domain" ]; then
    # 生成Clash配置
    cat > clash-config.yaml <<EOF
port: 7890
socks-port: 7891
allow-lan: false
mode: Rule
log-level: info

proxies:
  - name: "Railway-V2Ray"
    type: vmess
    server: $railway_domain
    port: 443
    uuid: $UUID
    alterId: 0
    cipher: auto
    tls: true
    network: ws
    ws-opts:
      path: $ws_path
      headers:
        Host: $railway_domain

proxy-groups:
  - name: "🚀 节点选择"
    type: select
    proxies:
      - "Railway-V2Ray"
      - DIRECT

  - name: "🎯 全球直连"
    type: select
    proxies:
      - DIRECT
      - "🚀 节点选择"

rules:
  - DOMAIN-SUFFIX,google.com,🚀 节点选择
  - DOMAIN-SUFFIX,youtube.com,🚀 节点选择
  - DOMAIN-SUFFIX,github.com,🚀 节点选择
  - GEOIP,CN,🎯 全球直连
  - MATCH,🚀 节点选择
EOF

    echo "✅ clash-config.yaml 已生成"
    echo ""
fi

# 显示连接信息
echo "================================"
echo "📋 连接信息"
echo "================================"
echo "地址: ${railway_domain:-[等待Railway生成]}"
echo "端口: 443"
echo "UUID: $UUID"
echo "传输协议: WebSocket"
echo "路径: $ws_path"
echo "TLS: 开启"
echo "================================"
echo ""

echo "✅ 配置完成！"
echo ""
echo "下一步："
echo "1. 将代码推送到GitHub"
echo "2. 在Railway中部署"
echo "3. 生成域名后更新Clash配置"
echo "4. 导入Clash使用"
echo ""

# 询问是否初始化git
read -p "是否初始化Git仓库? (y/n): " init_git

if [[ $init_git == "y" || $init_git == "Y" ]]; then
    git init
    git add .
    git commit -m "Initial Railway V2Ray setup"
    echo "✅ Git仓库已初始化"
    echo ""
    echo "请执行以下命令推送到GitHub:"
    echo "git remote add origin https://github.com/你的用户名/仓库名.git"
    echo "git branch -M main"
    echo "git push -u origin main"
fi

echo ""
echo "🎉 完成！"
