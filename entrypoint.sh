#!/bin/sh
set -e
PORT="${PORT:-8080}"
UUID="${XRAY_UUID:?missing}"
mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOF
{
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": $PORT,
      "protocol": "vless",
      "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
      "streamSettings": {"network": "ws", "wsSettings": {"path": "/$UUID"}}
    }
  ],
  "log": {"loglevel": "warning"},
  "outbounds": [{"protocol": "freedom", "settings": {}}]
}
EOF
exec xray -config /etc/xray/config.json
