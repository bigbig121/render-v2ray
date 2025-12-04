FROM v2fly/v2fly-core:latest

# 复制配置文件
COPY config.json /etc/v2ray/config.json

# Render会自动映射端口10000
EXPOSE 10000

# 启动 V2Ray
CMD ["v2ray", "run", "-c", "/etc/v2ray/config.json"]
