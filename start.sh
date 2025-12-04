#!/bin/sh

# Railway使用PORT环境变量
PORT=${PORT:-8080}

# 生成配置文件
cat > /etc/v2ray/config.json <<EOF
{
  "log": {
    "loglevel": "warning"
  },
  "inbounds": [{
    "port": ${PORT},
    "protocol": "vmess",
    "settings": {
      "clients": [{
        "id": "21735adc-a8a4-4417-84e1-999a1ac89b82",
        "alterId": 0
      }]
    },
    "streamSettings": {
      "network": "ws",
      "wsSettings": {
        "path": "/v2ray"
      }
    }
  }],
  "outbounds": [{
    "protocol": "freedom",
    "settings": {}
  }]
}
EOF

echo "Starting V2Ray on port ${PORT}..."
v2ray run -c /etc/v2ray/config.json
