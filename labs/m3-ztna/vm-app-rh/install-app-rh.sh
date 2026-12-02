#!/usr/bin/env bash
# TP Module 3 : VM "app-rh" : intranet RH factice + agent NetBird
# Usage : sudo ./install-app-rh.sh https://netbird.example.com <SETUP_KEY>
set -euo pipefail
MGMT_URL="${1:?URL du serveur NetBird manquante}"
SETUP_KEY="${2:?Cle (setup key) manquante}"

apt-get update -y
apt-get install -y nginx curl
cat > /var/www/html/index.html <<'HTML'
<!doctype html><html lang="fr"><meta charset="utf-8"><title>Intranet RH : SRC Corp</title>
<body style="font-family:sans-serif"><h1>Intranet RH : SRC Corp</h1>
<p>Si vous lisez cette page, la politique ZTNA "rh → srv-rh (TCP 80)" fonctionne.</p></body></html>
HTML
systemctl enable --now nginx

curl -fsSL https://pkgs.netbird.io/install.sh | sh
netbird up --management-url "$MGMT_URL" --setup-key "$SETUP_KEY"
sleep 3
netbird status
