#!/usr/bin/env bash
# Lab M5 : tests à lancer depuis le poste (10.10.10.50), après installation de la CA et du proxy
# Usage : ./tests-poste.sh
SWG="http://10.10.20.30:8080"
ok=0; ko=0
verif() { # description, commande, code attendu (0 = succès attendu, 1 = échec attendu)
  if eval "$2" >/dev/null 2>&1; then r=0; else r=1; fi
  if [ "$r" = "$3" ]; then echo "[OK] $1"; ok=$((ok+1)); else echo "[KO] $1"; ko=$((ko+1)); fi
}
verif "Intranet joignable en direct (10.10.20.10:80)" "curl -s -m 5 http://10.10.20.10" 0
verif "Gestion Proxmox bloquée (10.10.20.2:8006)" "curl -sk -m 5 https://10.10.20.2:8006" 1
verif "Web direct bloqué sans proxy" "curl -s -m 5 --noproxy '*' https://example.com" 1
verif "Web autorisé via le SWG" "curl -s -m 10 -x $SWG https://example.com" 0
verif "Certificat signé par la CA SRC Corp" "curl -sv -m 10 -x $SWG https://example.com 2>&1 | grep -q 'CA interne SRC Corp'" 0
verif "Domaine interdit bloqué par le SWG (403)" "[ \"\$(curl -s -o /dev/null -w '%{http_code}' -m 10 -x $SWG https://example.net)\" = 403 ]" 0
echo "Résultat : $ok réussis, $ko en échec"
