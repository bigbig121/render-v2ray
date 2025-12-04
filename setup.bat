@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ================================
echo Railway V2Ray 快速配置工具
echo ================================
echo.

REM 生成UUID (使用PowerShell)
for /f %%i in ('powershell -command "[guid]::NewGuid().ToString()"') do set UUID=%%i

echo ✅ 生成的UUID: %UUID%
echo.

REM 询问WebSocket路径
set /p customize_path="是否自定义WebSocket路径? (y/n, 默认为 /v2ray): "

if /i "%customize_path%"=="y" (
    set /p ws_path="请输入自定义路径 (如 /api/v2): "
) else (
    set ws_path=/v2ray
)

echo ✅ WebSocket路径: %ws_path%
echo.

REM 生成config.json
(
echo {
echo   "log": {
echo     "loglevel": "warning"
echo   },
echo   "inbounds": [{
echo     "port": 8080,
echo     "protocol": "vmess",
echo     "settings": {
echo       "clients": [{
echo         "id": "%UUID%",
echo         "alterId": 0
echo       }]
echo     },
echo     "streamSettings": {
echo       "network": "ws",
echo       "wsSettings": {
echo         "path": "%ws_path%"
echo       }
echo     }
echo   }],
echo   "outbounds": [{
echo     "protocol": "freedom",
echo     "settings": {}
echo   }]
echo }
) > config.json

echo ✅ config.json 已生成
echo.

REM 询问Railway域名
set /p railway_domain="请输入Railway分配的域名 (如 xxx.railway.app, 可稍后填写): "

if not "%railway_domain%"=="" (
    REM 生成Clash配置
    (
    echo port: 7890
    echo socks-port: 7891
    echo allow-lan: false
    echo mode: Rule
    echo log-level: info
    echo.
    echo proxies:
    echo   - name: "Railway-V2Ray"
    echo     type: vmess
    echo     server: %railway_domain%
    echo     port: 443
    echo     uuid: %UUID%
    echo     alterId: 0
    echo     cipher: auto
    echo     tls: true
    echo     network: ws
    echo     ws-opts:
    echo       path: %ws_path%
    echo       headers:
    echo         Host: %railway_domain%
    echo.
    echo proxy-groups:
    echo   - name: "🚀 节点选择"
    echo     type: select
    echo     proxies:
    echo       - "Railway-V2Ray"
    echo       - DIRECT
    echo.
    echo rules:
    echo   - DOMAIN-SUFFIX,google.com,🚀 节点选择
    echo   - DOMAIN-SUFFIX,youtube.com,🚀 节点选择
    echo   - DOMAIN-SUFFIX,github.com,🚀 节点选择
    echo   - GEOIP,CN,DIRECT
    echo   - MATCH,🚀 节点选择
    ) > clash-config.yaml

    echo ✅ clash-config.yaml 已生成
    echo.
)

REM 显示连接信息
echo ================================
echo 📋 连接信息
echo ================================
if "%railway_domain%"=="" (
    echo 地址: [等待Railway生成]
) else (
    echo 地址: %railway_domain%
)
echo 端口: 443
echo UUID: %UUID%
echo 传输协议: WebSocket
echo 路径: %ws_path%
echo TLS: 开启
echo ================================
echo.

echo ✅ 配置完成！
echo.
echo 下一步：
echo 1. 将代码推送到GitHub
echo 2. 在Railway中部署
echo 3. 生成域名后运行此脚本更新Clash配置
echo 4. 导入Clash使用
echo.

REM 保存连接信息到文本文件
(
echo Railway V2Ray 连接信息
echo ======================
echo.
echo 地址: %railway_domain%
echo 端口: 443
echo UUID: %UUID%
echo 传输协议: WebSocket
echo 路径: %ws_path%
echo TLS: 开启
echo.
echo 生成时间: %date% %time%
) > connection-info.txt

echo ✅ 连接信息已保存到 connection-info.txt
echo.

pause
