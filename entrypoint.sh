#!/bin/sh
set -e
PORT="${PORT:-8080}"
UUID="${VLESS_UUID:-}"
if [ -z "$UUID" ]; then echo "VLESS_UUID is not set" >&2; exit 1; fi
WS_PATH="${WS_PATH:-/vless}"
mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": $PORT,
      "protocol": "vless",
      "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
      "streamSettings": {"network": "ws", "wsSettings": {"path": "$WS_PATH"}}
    }
  ],
  "outbounds": [{"protocol": "freedom"}]
}
EOF
exec /usr/local/bin/xray -c /etc/xray/config.json
