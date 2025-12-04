FROM v2fly/v2fly-core:latest

# 复制启动脚本
COPY start.sh /start.sh
RUN chmod +x /start.sh

# 暴露端口（Railway会自动映射）
EXPOSE 8080

# 启动脚本（会读取PORT环境变量）
CMD ["/start.sh"]
