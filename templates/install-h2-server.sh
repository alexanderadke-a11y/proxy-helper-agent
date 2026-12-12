#!/bin/bash
# Установка sing-box + Hysteria2 (UDP 443) — второй канал, устойчивый к DPI.
# Запуск на Ubuntu от root:  bash install-h2-server.sh <ПАРОЛЬ> [SNI]
set -euo pipefail

H2PASS="${1:?Укажи пароль hysteria2 первым аргументом}"
SNI="${2:-www.apple.com}"

export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq curl wget openssl ufw >/dev/null

TAG=$(curl -s --max-time 20 https://api.github.com/repos/SagerNet/sing-box/releases/latest | python3 -c "import sys,json;print(json.load(sys.stdin)['tag_name'])")
VER=${TAG#v}
echo "SINGBOX_VERSION=$VER"
URL="https://github.com/SagerNet/sing-box/releases/download/${TAG}/sing-box_${VER}_linux_amd64.deb"
if ! command -v sing-box >/dev/null 2>&1; then
  wget -q -O /tmp/sing-box.deb "$URL" || curl -sL -o /tmp/sing-box.deb "$URL"
  dpkg -i /tmp/sing-box.deb >/dev/null || apt-get install -y -f >/dev/null
fi
sing-box version | head -1

mkdir -p /etc/sing-box
if [ ! -f /etc/sing-box/cert.pem ]; then
  openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -days 3650 -nodes \
    -keyout /etc/sing-box/key.pem -out /etc/sing-box/cert.pem -subj "/CN=$SNI" 2>/dev/null
fi

cat > /etc/sing-box/config.json <<EOF
{
  "log": { "level": "warn" },
  "inbounds": [
    {
      "type": "hysteria2",
      "listen": "::",
      "listen_port": 443,
      "users": [ { "password": "$H2PASS" } ],
      "obfs": { "type": "salamander", "password": "$H2PASS" },
      "tls": {
        "enabled": true,
        "server_name": "$SNI",
        "certificate_path": "/etc/sing-box/cert.pem",
        "key_path": "/etc/sing-box/key.pem"
      }
    }
  ],
  "outbounds": [ { "type": "direct" } ]
}
EOF

sing-box check -c /etc/sing-box/config.json
ufw allow 443/udp >/dev/null
systemctl enable sing-box
systemctl restart sing-box
sleep 2
systemctl is-active sing-box
ss -lnup | grep ":443 " | head -2
echo "H2_SERVER_OK"
