#!/usr/bin/env bash
# Lab M5 : création de la CA interne de SRC Corp utilisée par le SWG (mitmproxy)
# Usage : ./creer-ca.sh
# Produit dans ca/sortie/ :
#   ca-src-corp.key      clé privée de la CA (secrète, jamais publiée)
#   ca-src-corp.crt      certificat à installer sur les postes
#   mitmproxy-ca.pem     clé + certificat, au format attendu par mitmproxy
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p sortie
openssl genrsa -out sortie/ca-src-corp.key 4096
openssl req -x509 -new -nodes -key sortie/ca-src-corp.key -sha256 -days 825 \
  -subj "/C=FR/O=SRC Corp/OU=DSI/CN=CA interne SRC Corp" \
  -addext "basicConstraints=critical,CA:TRUE" \
  -addext "keyUsage=critical,keyCertSign,cRLSign" \
  -out sortie/ca-src-corp.crt
cat sortie/ca-src-corp.key sortie/ca-src-corp.crt > sortie/mitmproxy-ca.pem
chmod 600 sortie/ca-src-corp.key sortie/mitmproxy-ca.pem
cp sortie/mitmproxy-ca.pem ../swg/conf/mitmproxy-ca.pem
echo "CA créée. Certificat à distribuer aux postes : ca/sortie/ca-src-corp.crt"
openssl x509 -noout -subject -dates -in sortie/ca-src-corp.crt
