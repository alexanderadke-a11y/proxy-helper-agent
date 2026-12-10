#!/bin/bash
# Xray + VLESS-Reality для Ubuntu/Debian. Запуск от root:
#   bash xray-server-setup.sh
# Можно передать свои значения через переменные окружения:
#   UUID=... PRIV=... PUB=... SHORTID=... TARGET=www.apple.com PORT=443 bash xray-server-setup.sh
set -euo pipefail

UUID="${UUID:-$(cat /proc/sys/kernel/random/uuid)}"
TARGET="${TARGET:-www.apple.com}"
PORT="${PORT:-443}"
SHORTID="${SHORTID:-}"
PRIV="${PRIV:-}"
PUB="${PUB:-}"

export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq curl unzip ufw >/dev/null

[ -n "$SHORTID" ] || SHORTID=$(head -c8 /dev/urandom | xxd -p)

if ! command -v xray >/dev/null 2>&1; then
  bash -c "$(curl -sL https://github.com/XTLS/Xray-install/raw/main/install-release.sh)" @ install
fi

if [ -z "$PRIV" ] || [ -z "$PUB" ]; then
  KP=$(xray x25519)
  PRIV=$(echo "$KP" | awk -F': ' '/Private/{print $2}')
  PUB=$(echo "$KP" | awk -F': ' '/Public/{print $2}')
fi

mkdir -p /usr/local/etc/xray
cat > /usr/local/etc/xray/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": $PORT,
      "protocol": "vless",
      "settings": {
        "clients": [ { "id": "$UUID", "flow": "xtls-rprx-vision" } ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "tcp",
        "security": "reality",
        "realitySettings": {
          "dest": "$TARGET:443",
          "serverNames": [ "$TARGET" ],
          "privateKey": "$PRIV",
          "shortIds": [ "$SHORTID" ]
        }
      },
      "sniffing": { "enabled": true, "destOverride": ["http", "tls", "quic"] }
    }
  ],
  "outbounds": [
    { "protocol": "freedom", "tag": "direct" },
    { "protocol": "blackhole", "tag": "block" }
  ],
  "routing": {
    "rules": [ { "type": "field", "ip": ["geoip:private"], "outboundTag": "block" } ]
  }
}
EOF

ufw allow 22/tcp >/dev/null
ufw allow "$PORT"/tcp >/dev/null
ufw --force enable >/dev/null

systemctl enable xray
systemctl restart xray
sleep 2
systemctl is-active xray

IP=$(curl -s --max-time 10 https://ifconfig.me || echo "IP_UNKNOWN")
echo "SERVER_OK"
echo "vless://$UUID@$IP:$PORT?encryption=none&security=reality&sni=$TARGET&fp=chrome&pbk=$PUB&sid=$SHORTID&type=tcp&flow=xtls-rprx-vision#MyServer"
