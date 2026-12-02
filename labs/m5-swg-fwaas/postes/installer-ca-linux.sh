#!/usr/bin/env bash
# Lab M5 : installer la CA de SRC Corp et le proxy sur un poste Ubuntu ou Debian
# Usage : sudo ./installer-ca-linux.sh ca-src-corp.crt 10.10.20.30
set -euo pipefail
CERT="${1:?chemin du certificat ca-src-corp.crt manquant}"
PROXY="http://${2:-10.10.20.30}:8080"
cp "$CERT" /usr/local/share/ca-certificates/ca-src-corp.crt
update-ca-certificates
cat > /etc/profile.d/proxy-src-corp.sh <<EOP
export http_proxy=$PROXY
export https_proxy=$PROXY
export no_proxy=localhost,127.0.0.1,10.10.0.0/16
EOP
echo "CA installée et proxy $PROXY configuré (ouvrir une nouvelle session)."
