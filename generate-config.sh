#!/bin/bash

# Генерация UUID
UUID=$(cat /proc/sys/kernel/random/uuid 2>/dev/null || openssl rand -hex 16)

echo "✅ Генерация конфигурации Xray..."

# Создаем config.json
cat > config.json << CONFIG
{
  "log": {
    "loglevel": "warning"
  },
  "inbounds": [
    {
      "port": 8080,
      "protocol": "vless",
      "settings": {
        "clients": [
          {
            "id": "$UUID",
            "flow": ""
          }
        ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {
          "path": "/ray"
        }
      },
      "sniffing": {
        "enabled": true,
        "destOverride": ["http", "tls"]
      }
    }
  ],
  "outbounds": [
    {
      "protocol": "freedom",
      "tag": "direct"
    },
    {
      "protocol": "blackhole",
      "tag": "blocked"
    }
  ]
}
CONFIG

echo "✅ config.json создан!"
echo ""
echo "=== ДАННЫЕ ДЛЯ ПОДКЛЮЧЕНИЯ ==="
echo "Протокол: VLESS + WebSocket"
echo "UUID: $UUID"
echo "Путь: /ray"
echo "Порт: 8080"
echo ""
echo "После деплоя замените 'your-app.onrender.com' на ваш домен:"
echo ""
echo "=== VLESS строка ==="
echo "vless://$UUID@your-app.onrender.com:443?encryption=none&security=none&type=ws&path=%2Fray#Render-Xray"
echo ""
echo "=== QR-код (для приложений) ==="
echo "https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=vless://$UUID@your-app.onrender.com:443?encryption=none&security=none&type=ws&path=%2Fray#Render-Xray"
